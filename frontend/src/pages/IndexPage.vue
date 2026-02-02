<template>
  <q-page class="q-pa-lg flex flex-center">
    <q-card flat bordered style="width: 100%; max-width: 500px" class="bg-grey-1">
      <q-card-section class="bg-primary text-white">
        <div class="text-h6">Consulta Ciutadana</div>
      </q-card-section>

      <q-card-section v-if="loading" class="text-center q-pa-xl">
        <q-spinner-dots color="primary" size="40px" />
        <p>Connectant amb la Blockchain...</p>
      </q-card-section>

      <q-list v-else bordered separator class="bg-white">
        <q-item v-for="(p, index) in proposals" :key="index" class="q-py-md">
          <q-item-section>
            <q-item-label class="text-weight-bold text-subtitle1">{{ p.name }}</q-item-label>
            <q-item-label caption>Total vots acumulats: {{ p.voteCount }}</q-item-label>
          </q-item-section>

          <q-item-section side>
            <q-btn
              label="Votar"
              color="secondary"
              unelevated
              :disable="voted"
              @click="vote(index)"
            />
          </q-item-section>
        </q-item>
      </q-list>

      <q-banner v-if="voted" class="bg-positive text-white q-mt-md">
        Gràcies per participar! El teu vot s'ha registrat correctament.
      </q-banner>
    </q-card>
  </q-page>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { ethers } from 'ethers'

const loading = ref(true)
const voted = ref(false)
const proposals = ref([])

const contractAddress = '0x41272E5c6C9D20E3b295cCb7d7BE8E20E452E656'

const abi = [
  "function getProposals() public view returns (tuple(string name, uint256 voteCount)[])",
  "function vote(uint256 proposalIndex) public",
  "function hasVoted(address user) public view returns (bool)"
]

async function initBlockchain() {
  if (!window.ethereum) {
    alert("Instal·la MetaMask per utilitzar aquesta App!")
    return
  }

  try {
    const provider = new ethers.BrowserProvider(window.ethereum)
    const contract = new ethers.Contract(contractAddress, abi, provider)

    // Carreguem les propostes
    const rawProposals = await contract.getProposals()
    proposals.value = rawProposals.map(p => ({
      name: p.name,
      voteCount: p.voteCount.toString()
    }))

    // Mirem si l'usuari ja ha votat
    const signer = await provider.getSigner()
    voted.value = await contract.hasVoted(await signer.getAddress())

    loading.value = false
  } catch (error) {
    console.error("Error carregant dades:", error)
  }
}

async function vote(index) {
  try {
    const provider = new ethers.BrowserProvider(window.ethereum)
    const signer = await provider.getSigner()
    const contract = new ethers.Contract(contractAddress, abi, signer)

    const tx = await contract.vote(index)
    loading.value = true
    await tx.wait() // Esperem que la blockchain confirmi
    await initBlockchain() // Refresquem dades
  } catch (error) {
    alert("Error en votar: " + (error.reason || "Transacció cancel·lada"))
    loading.value = false
  }
}

onMounted(initBlockchain)
</script>
