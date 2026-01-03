const ctx = document.getElementById('piechart').getContext('2d')
const piechart = new Chart(ctx, {
    type: 'doughnut',
    data : {
        labels: ['Strength', 'Skills', 'Health', 'Speed', 'Luck'],
        datasets:[
          {
            label: 'Points',
            backgroundColor: ['#3b7ddd', '#FCDC5A', '#FFC7D9', 'rgb(0, 227, 150)', '#E6E6E6'],
            data: [10, 20, 55, 30, 65]
          }
        ]
      }
})
  
  
  