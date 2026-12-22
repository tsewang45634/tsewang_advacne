

// For now the app keeps its data here, in memory.
// Later (step 6) this data will come from the cloud database.

// ---------- Users ----------
import 'package:gharmanager_advance/models/booking.dart';
import 'package:gharmanager_advance/models/hotel.dart';
import 'package:gharmanager_advance/models/user.dart';

List<User> users = [
  User(
    name: "Tsewang Bista",
    email: "guest@ghar.com",
    phone: "9873635425",
    password: "123456",
    role: "Guest",
    paymentMethod: "esewa",
  ),
  User(
    name: "Nima Tamang",
    email: "owner@ghar.com",
    phone: "9801220014",
    password: "123456",
    role: "Hotel Owner",
    paymentMethod: "esewa",
  ),
  User(
    name: "Admin",
    email: "admin@ghar.com",
    phone: "9800000000",
    password: "123456",
    role: "Admin",
    paymentMethod: "esewa",
  ),
];

// The person who is logged in right now
User? currentUser;

// ---------- Hotels ----------
const Hotel annapurna = Hotel(
  name: "Hotel Annapurna",
  city: "Pokhara",
  floor: 1,
  price: "3,500",
  maxGuests: 2,
);

const Hotel boudhaStay = Hotel(
  name: "Boudha stay",
  city: "Kathmandu",
  floor: 1,
  price: "3,500",
  maxGuests: 2,
);

const Hotel himalayaRetreat = Hotel(
  name: "Himalaya Retreat",
  city: "Pokhara",
  floor: 1,
  price: "3,500",
  maxGuests: 2,
);

const Hotel lakesideInn = Hotel(
  name: "Lakeside inn",
  city: "Pokhara",
  floor: 1,
  price: "3,500",
  maxGuests: 2,
);

// ---------- Guest data ----------
List<Booking> bookings = [
  Booking(
    hotel: annapurna,
    checkIn: "Fri 20 Dec, 2pm",
    checkOut: "Fri 30 Dec, 11am",
    status: "Confirmed",
  ),
  Booking(
    hotel: boudhaStay,
    checkIn: "Mon 2 Dec, 2pm",
    checkOut: "Wed 4 Dec, 11am",
    status: "Completed",
  ),
  Booking(
    hotel: himalayaRetreat,
    checkIn: "Sat 9 Nov, 2pm",
    checkOut: "Tue 12 Nov, 11am",
    status: "Completed",
  ),
  Booking(
    hotel: lakesideInn,
    checkIn: "Thu 26 Dec, 2pm",
    checkOut: "Sun 29 Dec, 11am",
    status: "Pending",
  ),
];

List<Hotel> savedHotels = [
  lakesideInn,
  himalayaRetreat,
  boudhaStay,
];
