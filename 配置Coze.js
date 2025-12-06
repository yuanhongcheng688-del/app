// 快速配置 Coze API Key 和 Bot ID
// 在浏览器控制台运行此脚本，或直接使用应用设置页面

const cozeConfig = {
  apiKey: 'pat_rdGQEjl34fYrRQYubcXYIGnUCVpTqe93R1AXU9ezK49miCr1vpiClXteWhzJ5lpS',
  botId: '7578848624756080667',
  userId: 'default_user' // 可选，可以自定义
}

// 保存到 localStorage
localStorage.setItem('coze_config', JSON.stringify(cozeConfig))

console.log('✅ Coze 配置已保存！')
console.log('配置信息：', cozeConfig)
console.log('现在可以在应用中测试 Coze 智能体了！')

