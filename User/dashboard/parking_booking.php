<?php  
ob_start();   // ✅ output buffer सुरू केलं
include 'head_dashboard.php';

if (!isset($_SESSION)) {
    session_start();
}

include "../../database/database.php";

// ✅ Update logic
if (isset($_POST['update'])) {
    $b_id = $_POST['b_id'];
    $Ariving_time = $_POST['Ariving_time'];
    $Departure_time = $_POST['Departure_time'];

    // ✅ Update with arriving_time_updated
    $sql = "UPDATE parking_booking 
            SET Ariving_time='$Ariving_time',
                Departure_time='$Departure_time',
                Ariving_time_updated=1
            WHERE b_id='$b_id'";

    if (mysqli_query($conn, $sql)) {
        header("Location: " . $_SERVER['PHP_SELF'] . "?success=1");
        exit();
    } else {
        echo "Error: " . mysqli_error($conn);
    }
}
?>

<head>
  <style type="text/css">
    .input{ border: none; }
    .main{ background-image:url('photo.jpg'); background-size: 100% 100%; }
    .box{ border: none; }
  </style>
</head>

<main id="main" class="main">

    <div class="pagetitle">
      <h1>Dashboard</h1>
      <nav>
        <ol class="breadcrumb">
          <li class="breadcrumb-item"><a href="index.html">Home</a></li>
          <li class="breadcrumb-item active">My Bookings</li>
        </ol>
      </nav>
    </div>

    <section>
        <div class="container">
            <?php 
            if (isset($_SESSION['u_id'])) {
                $query="SELECT * from parking_booking WHERE u_id='".$_SESSION['u_id']."'";
                $fire=mysqli_query($conn,$query);
                while($row=mysqli_fetch_assoc($fire)){
            ?>
            <div class="row justify-content-center">
                <div class="card col-md-6">
                    <div class="card-header">
                        <h3 class="text-center">Booking</h3>
                    </div>

                    <div class="card-body">
                      <div class="row">
                        <div class="col-md-6">
                          <span>Name: </span>
                          <input type="text" value="<?=$_SESSION['u_name'];?>" class="input form-control" readonly>
                          <hr>
                        </div> 

                        <div class="col-md-6">
                          <span>Slot No: </span>
                          <input type="text" value="<?=$row['slot_no'];?>" class="input form-control" readonly>
                          <hr>
                        </div>

                        <div class="col-md-6">
                          <span>Charge: </span>
                          <input type="text" value="<?=$row['charge'];?>" class="input form-control" readonly>
                          <hr>
                        </div>

                        <div class="col-md-6">
                          <span>Vehicle No: </span>
                          <input type="text" value="<?=$row['Vehicle_No'];?>" class="input form-control" readonly>
                          <hr>
                        </div>

                        <div class="col-md-6">
                          <span>Booking Date: </span>
                          <input type="text" value="<?=$row['b_date'];?>" class="input form-control" readonly>
                          <hr>
                        </div>

                        <!-- ✅ Editable fields -->
                        <form method="POST" action="">
                          <input type="hidden" name="b_id" value="<?=$row['b_id'];?>">

                          <div class="col-md-6">
                            <span>Ariving time: </span>
                            <input type="text" name="Ariving_time" value="<?=$row['Ariving_time'];?>" class="form-control">
                            <hr>
                          </div>

                          <div class="col-md-12">
                            <span>Departure time: </span>
                            <input type="text" name="Departure_time" value="<?=$row['Departure_time'];?>" class="form-control">
                            <hr>
                          </div>

                          <div class="col-md-12">
                            <button type="submit" name="update" class="btn btn-primary">Update</button>
                          </div>
                        </form>

                        <div class="col-md-6">
                          <span>RC Book: </span>
                          <input type="text" value="<?=$row['RC'];?>" class="input form-control" readonly>
                          <img src="../../admin/assests/<?=$row['RC'];?>" style="width: 100px;height: 100px;">
                          <hr>
                        </div>

                        <div class="col-md-6">
                          <span>License: </span>
                          <input type="text" value="<?=$row['license'];?>" class="input form-control" readonly>
                          <img src="../../admin/assests/<?=$row['license'];?>" style="width: 100px;height: 100px;">
                          <hr>
                        </div>
                      </div>
                    </div>
                </div>
            </div>
            <?php } } ?>
        </div>
    </section>

    <?php if (isset($_GET['success'])) { ?>
      <p style="color:green; text-align:center;">✅ Booking updated successfully!</p>
    <?php } ?>

</main>

<?php ob_end_flush(); // ✅ output buffer end ?>
