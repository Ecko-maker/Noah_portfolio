# Data: Cereals

[`raw/Cereals.xlsx`](raw/) holds 76 cereals and 16 columns.

| Column | Meaning |
| --- | --- |
| `name` | Cereal name |
| `mfr` | Manufacturer: A = American Home Food Products, G = General Mills, K = Kelloggs, N = Nabisco, P = Post, Q = Quaker Oats, R = Ralston Purina |
| `type` | C = cold, H = hot |
| `calories` | Calories per serving |
| `protein`, `fat`, `fiber`, `carbo`, `sugars` | Grams per serving |
| `sodium`, `potass` | Milligrams per serving |
| `vitamins` | 0, 25 or 100 (% of the FDA recommendation) |
| `shelf` | Display shelf, 1 to 3, counting from the floor |
| `weight`, `cups` | Serving size in ounces and cups |
| `rating` | Health rating, where higher is better (**target**) |

Four values are missing, marked as `-1`: one in `carbo`, one in `sugars` and two in `potass`.

[Back to project](../README.md)
