# Adding a Protected Application

Use this process when adding an application that should be externally accessible but protected by Authentik.

A protected application follows this route:

```text
Internet
    ↓
Cloudflare Tunnel
    ↓
Nginx Proxy Manager
    ↓
Authentik Forward Authentication
    ↓
Application
```

The user accesses the application using its public HTTPS hostname. Nginx Proxy Manager handles the reverse proxy, while Authentik determines whether the user is allowed to continue to the application.

### 1. Confirm the Application Works Locally

Before configuring external access, verify that the application works directly over the local network.

### 2. Add the Tunnel Route

Open the Cloudflare tunnel configuration and add a new published application route.

Configure:

```text
Subdomain:
<New Unique word for new app, example: docs>

Domain:
<already filled out, kingcade.online>

Service URL:
<http://192.168.4.64:30021>

```

> The connection between Cloudflare and the local application can use HTTP while the public-facing connection uses HTTPS.

### 3. Create the Nginx Proxy Manager Proxy Host

Open Nginx Proxy Manager.

Navigate to Hosts → Proxy Hosts

Add Proxy Host

Under **Details**, configure:

```text
Domain Names:
<Subdomain>.<domain>

Scheme:
http

Forward Hostname / IP:
<TrueNAS-IP>

Forward Port:
<Authentik Port>
```

For example:

```text
Domain Names:
kuma.example.com

Scheme:
http

Forward Hostname / IP:
192.168.4.64

Forward Port:
30060
```

Enable the normal proxy options appropriate for the application, such as:

```text
Block Common Exploits:
ON

Websockets Support:
ON if required by the application
```

### 4. Create the Authentik Application

Navigate to:

```text
Applications → Applications
```

Create a new application.

Configure:

```text
Name:
<Application Name>

Slug:
<application-name>

Provider:
<Application Name> Provider

Launch URL:
https://<Subdomain>.<domain>

icon:
optional

publisher:
optional

Description:
optional
```

For example:

```text
Name:
Uptime Kuma

Slug:
uptime-kuma

Provider:
Uptime Kuma Provider

Launch URL:
https://kuma.kingcade.online
```

On the next page we setup the provider

```text
Provider Name:
use the default

Authorization Flow:
Implicit

External Host:
https://<Subdomain>.<domain>

Internal Host:
192.168.4.64:<application_port>

SSL Validation:
OFF
```

For example:

```text
Provider Name:
Provider for Kuma Uptime

Authorization Flow:
Implicit

External Host:
https://kuma.kingcade.online

Internal Host:
192.168.4.64:31050

SSL Validation:
OFF
```



### 5. Configure Application Access

Configure any Authentik policies, groups, or user bindings required for the application.

For a normal household application, access may be granted to all authenticated household users.

Administrative or sensitive applications should be restricted to the appropriate users or groups.

> Authentication and authorization are separate. A user being able to sign into Authentik does not automatically mean they should have access to every protected application.

### 6. Add new App to outpost
edit the authentik Embedded Outpost

Make sure the new application is in the Selected Applications list and not just the avalible applicaitons list

