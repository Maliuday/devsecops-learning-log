# Day 03 – Networking Commands

In this practical, I learned and used basic networking commands in Ubuntu WSL.

## 1. Check Current User

```bash
whoami
```
**Use:** Shows the currently logged-in username.

## 2. Check Network Interfaces

```bash
ip addr
```
**Use:** Displays network interfaces and their IP addresses.

## 3. Check IPv4 Addresses

```bash
ip -4 addr
```
**Use:** Displays only IPv4 address information.

## 4. Display System IP Addresses

```bash
hostname -I
```
**Use:** Shows IP addresses assigned to the system.

## 5. Check Routing Table

```bash
ip route
```
**Use:** Displays network routes and the default gateway.

## 6. Check Public IP

```bash
curl -s https://api.ipify.org
```
**Use:** Gets the public IP address from an external service.

## 7. DNS Lookup

```bash
getent hosts google.com
```
**Use:** Looks up the IP address associated with a hostname.

## 8. Check DNS Configuration

```bash
cat /etc/resolv.conf
```
**Use:** Displays the DNS resolver configuration.

## 9. DNS Query Using dig

```bash
dig google.com
```
**Use:** Displays DNS query information. Requires dig to be installed.

## 10. Test Network Connectivity

```bash
ping -c 4 1.1.1.1
```
**Use:** Sends four ICMP requests to test network reachability.

## 11. Test Domain Connectivity

```bash
ping -c 4 google.com
```
**Use:** Tests hostname resolution and ICMP connectivity.

## 12. Check Listening Ports

```bash
ss -tuln
```
**Use:** Displays listening TCP and UDP sockets.

Options:
- -t: TCP
- -u: UDP
- -l: Listening
- -n: Numeric output

## 13. Check HTTP Headers

```bash
curl -I http://example.com
```
**Use:** Displays HTTP response headers.

## 14. Check HTTPS Headers

```bash
curl -I https://example.com
```
**Use:** Displays HTTPS response headers.

## 15. Check TLS Connection

```bash
curl -Iv https://example.com
```
**Use:** Displays detailed connection and TLS certificate verification information.

## What I Learned

I learned how to check IP addresses, network interfaces, routing, DNS resolution, connectivity, listening ports and HTTP/HTTPS responses using Linux commands.
