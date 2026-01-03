

const hamBurger = document.querySelector(".toggle-btn");

hamBurger.addEventListener("click", function () {
  document.querySelector("#sidebar").classList.toggle("expand");
});

//bar chart scrit

// Bar chart
const data = {
  labels: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
  datasets: [
    {
      borderRadius: 2,
      maxBarThickness: 10,
      label: 'New',
      data: [200, 300, 290, 350, 150, 350, 300],
      backgroundColor: [
        '#3b7ddd',
      ],
      borderColor: [
        '#3b7ddd',
      ],
      borderWidth: 1
    },

    {
      maxBarThickness: 10,
      label: 'Overdue',
      data: [145, 230, 382, 204, 169, 290, 300],
      backgroundColor: [
        '#E6E6E6',
      ],
      borderColor: [
        '#E6E6E6',
      ],
      borderWidth: 1
    },
  ]
};

// config 
const config = {
  type: 'bar',
  data,
  options: {
    plugins:{
      legend:{
        labels:{
          font:{
            family:'Righteous'
          }
        }
      },
      title:{
        text: 'Monthly Expenses',
        align: 'start',
        display:true,
        font:{
          family:'Poppins',
          size: 18
        }
      }
    },
    maintainAspectRatio: false,
    scales: {
      y: {
        beginAtZero: true,
        min: 0,
        max: 400,
        ticks: {
          stepSize: 100
        },
        grid:{
          drawBorder:false
        }
      },
      x: {
        grid: {
          drawOnChartArea: false,
          display:true,
          drawBorder:false
        }
      },
      
    },
  }
};

const myChart = new Chart(
  document.getElementById('myChart'),
  config
);