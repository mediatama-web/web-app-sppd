@extends('tampilan.admin')

@section('title', 'Dashboard')

@section('admin')

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800;900&family=Roboto:wght@300;400;500;700;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="style.css">

</head>

<div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <div class="content-header">
        <div class="container-fluid">
            <div class="row mb-2">
                <div class="col-sm-6">
                    <h1 class="m-0 text-dark">Dashboard</h1>
                </div><!-- /.col -->
                <div class="col-sm-6">
                    <ol class="breadcrumb float-sm-right">
                        <li class="breadcrumb-item"><a href="#">Home</a></li>
                        <li class="breadcrumb-item active">Dashboard</li>
                    </ol>
                </div><!-- /.col -->
            </div><!-- /.row -->
        </div><!-- /.container-fluid -->
    </div>
    <!-- /.content-header -->

    <!-- Main content -->
    <section class="content">
        <div class="col-12">
            <div class="alert alert-danger" role="alert">
                <i class="fa fa-street-view"></i> &nbsp; Selamat Datang {{ Auth::user()->nama }}.<br> 
di Aplikasi Perjalanan Dinas - Provinsi Sulawesi Barat TA.2023  <br>
            </div>
        </div>

        <div class="container-fluid">
            <!-- Small boxes (Stat box) -->
            <div class="row">
                <div class="col-lg-3 col-6">
                    <!-- small box -->
                    <div class="small-box bg-light">
                        <div class="inner">
                            <h4><b>Rp. {{ number_format($dinas_dalam->jumlah_dinas_dalam, 0, ',', '.' ) }}</b></h4>

                            <p>Dinas Dalam Daerah</p>
                        </div>
                        <div class="icon">
                            <i class="fas fa-car text-danger"></i>
                        </div>

                    </div>
                </div>
                <!-- ./col -->
                <div class="col-lg-3 col-6">
                    <!-- small box -->
                    <div class="small-box bg-light">
                        <div class="inner">
                            <h4><b>Rp. {{ number_format($dinas_luar->jumlah_dinas_luar, 0, ',', '.') }}</b></h4>

                            <p>Dinas Luar Daerah</p>
                        </div>
                        <div class="icon">
                            <i class="fas fa-plane text-danger"></i>
                        </div>
                    </div>
                    
                </div>
<!-- 
                <body > -->
                    
                
                <div class="container">
                        <div class="search-box">
                            <i class="fa-solid fa-location-dot"></i>
                            <input type="text" placeholder="Lokasi Tujuan Anda">
                            <button class="fa-solid fa-magnifying-glass"></button>
                        </div>

                        <div class="not-found">
                            <img src="images/404.png">
                            <p>Maaf Lokasi Tidak Ada di dalam Prediksi !</p>
                        </div>

                        <div class="weather-box">
                            <img src="">
                            <p class="temperature"></p>
                            <p class="description"></p>
                        </div>

                        <div class="weather-details">
                            <div class="humidity">
                                <i class="fa-solid fa-water"></i>
                                <div class="text">
                                    <span></span>
                                    <p>Humidity</p>
                                </div>
                            </div>
                            <div class="wind">
                                <i class="fa-solid fa-wind"></i>
                                <div class="text">
                                    <span></span>
                                    <p>Wind Speed</p>
                                </div>
                            </div>
                        </div>
                    </div>
                <!-- </body> -->
            </div>
                
        </div>
    </section>   
</div>



<script>
    const container = document.querySelector('.container');
    const search = document.querySelector('.search-box button');
    const weatherBox = document.querySelector('.weather-box');
    const weatherDetails = document.querySelector('.weather-details');
    const error404 = document.querySelector('.not-found');

    search.addEventListener('click', () => {

        const APIKey = '5b4288c67e1e747aa3b6a94fc2e0fa03';
        const city = document.querySelector('.search-box input').value;

        if (city === '')
            return;

        fetch(`https://api.openweathermap.org/data/2.5/weather?q=${city}&units=metric&appid=${APIKey}`)

            .then(response => response.json())
            .then(json => {

                if (json.cod === '404') {
                    container.style.height = '300px';
                    weatherBox.style.display = 'none';
                    weatherDetails.style.display = 'none';
                    error404.style.display = 'block';
                    error404.classList.add('fadeIn1');
                    return;
                }

                error404.style.display = 'none';
                error404.classList.remove('fadeIn1');

                const image = document.querySelector('.weather-box img');
                const temperature = document.querySelector('.weather-box .temperature');
                const description = document.querySelector('.weather-box .description');
                const humidity = document.querySelector('.weather-details .humidity span');
                const wind = document.querySelector('.weather-details .wind span');

                switch (json.weather[0].main) {
                    case 'Clear':
                        image.src = 'images/clear.png';
                        break;

                    case 'Rain':
                        image.src = 'images/rain.png';
                        break;

                    case 'Snow':
                        image.src = 'images/snow.png';
                        break;

                    case 'Clouds':
                        image.src = 'images/cloud.png';
                        break;

                    case 'Haze':
                        image.src = 'images/mist.png';
                        break;

                    default:
                        image.src = '';
                }

                temperature.innerHTML = `${parseInt(json.main.temp)}<span>°C</span>`;
                description.innerHTML = `${json.weather[0].description}`;
                humidity.innerHTML = `${json.main.humidity}%`;
                wind.innerHTML = `${parseInt(json.wind.speed)}Km/h`;

                weatherBox.style.display = '';
                weatherDetails.style.display = '';
                weatherBox.classList.add('fadeIn1');
                weatherDetails.classList.add('fadeIn1');
                container.style.height = '345px';


            });
    });
</script>
<script src="https://kit.fontawesome.com/7c8801c017.js" crossorigin="anonymous"></script>


@endsection