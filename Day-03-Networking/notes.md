# Day 03 – Networking Fundamentals

## 1. What is Networking?

Networking means connecting two or more devices so they can communicate and share data.

For example, when I open Google on my laptop, my laptop sends a request through the network and Google's server sends a response.

**Simple example:**

My Laptop → Router → Internet → Google Server

### Basic networking terms

| Term | Meaning |
|---|---|
| IP Address | Address used to identify a device on a network |
| DNS | Converts domain names into IP addresses |
| Port | Identifies a service running on a device |
| Protocol | Rules used for communication |
| Server | A computer that provides services or data |
| Client | A device or application that requests a service |

## 2. What is an IP Address?

IP stands for Internet Protocol.

An IP address is a logical address used to identify a device on a network. It helps devices communicate with each other.

Example:

`192.168.1.10`

### Types of IP Addresses

**IPv4**

- Uses 32 bits.
- Written in four decimal parts.
- Each part ranges from 0 to 255.
- Example: `192.168.1.10`

**IPv6**

- Uses 128 bits.
- Written in hexadecimal format.
- Provides a much larger address space.
- Example: `2001:db8::1`

### IPv4 vs IPv6

| IPv4 | IPv6 |
|---|---|
| 32-bit address | 128-bit address |
| Four decimal sections | Hexadecimal format |
| Example: 192.168.1.1 | Example: 2001:db8::1 |
| Smaller address space | Much larger address space |

## 3. Private IP and Public IP

**Private IP:** Used inside local networks such as home, college or office networks. Private IP addresses are not directly routed over the public Internet.

Private IPv4 ranges:

- `10.0.0.0/8`
- `172.16.0.0/12`
- `192.168.0.0/16`

**Public IP:** A globally routable IP address used to communicate over the Internet. It is generally assigned by an Internet Service Provider or network provider.

### Private IP vs Public IP

| Private IP | Public IP |
|---|---|
| Used in local networks | Used for Internet communication |
| Not globally routable | Globally routable |
| Can be reused in different private networks | Must be globally unique at a given time |
| Example: 192.168.1.10 | Example: 8.8.8.8 |

## 4. Network Interfaces

A network interface connects a computer to a network.

Common Linux interfaces:

| Interface | Meaning |
|---|---|
| `lo` | Loopback interface |
| `eth0` | Ethernet or virtual network interface |
| `wlan0` | Wireless interface on some Linux systems |

**Loopback:** It is used by a computer to communicate with itself. Its common IPv4 address is `127.0.0.1`.

In my WSL Ubuntu environment, I can use `ip addr` to view network interfaces and their IP addresses.

## 5. Default Gateway and Routing

**Default Gateway:** It is the device or next-hop address used to forward traffic when there is no more specific route available.

In a normal home network, the router commonly works as the default gateway.

**Routing:** Routing is the process of selecting a path for network traffic to reach its destination.

Example:

My Laptop → Default Gateway/Router → Internet → Destination Server

The `ip route` command displays the routing table.

Example output:

`default via 192.168.1.1 dev eth0`

- `default` means default route.
- `via 192.168.1.1` means next-hop gateway.
- `dev eth0` means traffic uses this interface.

The actual gateway address depends on the network.

## 6. What is DNS?

DNS stands for Domain Name System.

DNS translates domain names into IP addresses so that users do not need to remember numerical IP addresses.

Example:

`google.com` → IP address returned by DNS

### How DNS works

1. I enter a website name in the browser.
2. The computer checks its available DNS cache and resolver configuration.
3. A DNS resolver finds the required IP address if it is not already cached.
4. The browser uses the IP address to connect to the website server.
5. The server sends a response.

### DNS Flow

```text
User enters google.com
          |
          v
     DNS Resolver
          |
          v
   Finds IP Address
          |
          v
   Browser connects
          |
          v
     Web Server
          |
          v
       Response
```

DNS commonly uses port 53. It can use UDP or TCP depending on the query and situation.

## 7. TCP and UDP

TCP and UDP are transport layer protocols.

### TCP – Transmission Control Protocol

- Connection-oriented protocol.
- Establishes a connection before sending application data.
- Provides reliable, ordered delivery.
- Uses acknowledgements and retransmission when required.
- Commonly used by HTTPS and SSH.

### UDP – User Datagram Protocol

- Connectionless protocol.
- Does not guarantee delivery or ordering.
- Has less protocol overhead than TCP.
- Useful where low delay is important.
- Commonly used for DNS queries and real-time applications.

### TCP vs UDP

| TCP | UDP |
|---|---|
| Connection-oriented | Connectionless |
| Reliable delivery | Delivery not guaranteed |
| Maintains data order | Ordering not guaranteed |
| More protocol overhead | Less protocol overhead |
| Example: SSH, HTTPS | Example: DNS queries, live media |

## 8. What are Ports?

A port identifies a particular service or application on a device.

An IP address identifies the destination device, while the port helps identify the destination service.

### Common ports

| Port | Service |
|---|---|
| 22 | SSH |
| 53 | DNS |
| 80 | HTTP |
| 443 | HTTPS |
| 3306 | MySQL |
| 5432 | PostgreSQL |

Example: When I open an HTTPS website, the connection commonly uses destination port 443.

## 9. HTTP and HTTPS

HTTP stands for Hypertext Transfer Protocol.

It is used for communication between web clients and web servers.

HTTPS means HTTP Secure. It uses TLS to protect communication.

### HTTP vs HTTPS

| HTTP | HTTPS |
|---|---|
| No built-in transport encryption | Uses TLS encryption |
| Commonly uses port 80 | Commonly uses port 443 |
| Data may be readable in transit | Data is encrypted in transit |
| Does not provide TLS certificate authentication | TLS can authenticate the server |

HTTPS provides confidentiality, integrity and server authentication when configured and verified correctly.

## 10. SSL and TLS

**SSL:** Secure Sockets Layer. It is an older security protocol and is now deprecated.

**TLS:** Transport Layer Security. It is the modern protocol used to secure network communication.

TLS helps provide:

- Encryption – Protects data from being read by others.
- Authentication – Helps verify the server's identity.
- Integrity – Helps detect changes to transmitted data.

A TLS certificate helps the client verify the identity of a website or server.

## 11. Network Troubleshooting

Network troubleshooting means finding and fixing network connection problems.

Some useful checks:

1. Check whether the network interface is available.
2. Check the IP address.
3. Check the routing table and default gateway.
4. Check DNS resolution.
5. Check whether the destination is reachable.
6. Check whether the website responds.
7. Check listening ports when investigating a local service.

### Basic troubleshooting flow

```text
Start
  |
  v
Check IP Address
  |
  v
Check Routing
  |
  v
Check DNS
  |
  v
Test Connectivity
  |
  v
Test Website
  |
  v
Check Ports
```

Note: Ping may fail because some networks block ICMP traffic. So a failed ping alone does not prove that the Internet is unavailable.

## 12. What I Learned

In this practical, I learned the basics of computer networking, IP addresses, network interfaces, private and public IP addresses, routing, DNS, TCP, UDP, ports, HTTP, HTTPS and TLS.

I also practised basic Linux networking commands in my WSL Ubuntu environment. These concepts are useful for Linux administration, cloud computing and DevSecOps.
