Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015264;
	b=SgyaTi5mEBl8xISo5/nDQINJhY/Wyi8peboiK1aw1aw3KBc1JSbT/Q93oMOyyC2vWBb1
	 5H/lQLnw9+cMeXj1mRnS2+IG1qntLAWkzQ0P/mokxHC8/fcyOHlJfSBmske91uF9LbuoM
	 oi1en2E+jOH2SXVx4P8fzwY/RFXsPdsJqxfwHoKp6WLg3xPd7ujarj7lBHNlvcz4xjvia
	 VpVxXGmfw+VLBjGL5UO827tLCsFdsHMXMx5YgrGvyJa8D8rjh9pNTZCW39G5GcAl+o/i9
	 4rSudOqIoQiejpIPqovpY6V+q06B64we8NVQY4xfL75pAaV2xdP1F7Pl+gQmrt3bB3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zcbTTu75l5osXmPvjr4EZdQWusZL/7KPbijrDdhP9kY=;
	b=fBpz/lNZU38TU2zDb7N8jFVLQ8sfzKI7x63y3GRO3hgg2pPbOJApAHgiWrO/TS813N/A
	 ouoERvfn01xVxXrMawwGATvUlhjcptCFGmhRp0SKHVmXKaOzT7hEDFlBr0RPdBdAniyqe
	 fxtMA1YAZmDsHaweitkkWqGP1NpoNLDIZcpQbXX7pdAV9MVf9/Ey9VS7NdS+eTecD63A7
	 3+UNYuqlgdHKM3I5Sfb1up8G2DMNjn2wNGPEcqRMIOUItExvxM+PDgrdmAe2kI4OnlWUe
	 XPCaXcBHLb1gsmg3nron9RH+4vb3f2Ce2njFWIrDab5QsoH3m9UUOGbSWsJQJTWh0/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B3Or0Fu3;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EE8606A33F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3EE8606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B3Or0Fu3
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4e18369c8so58284337b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796015262; x=1796620062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zcbTTu75l5osXmPvjr4EZdQWusZL/7KPbijrDdhP9kY=;
        b=B3Or0Fu3btEyKxW8MX699s8U4F6O7NfbN0CTUx5TmiDwhlp9ekxCAshS4hkZqNDUfG
         XerOru3HLzCdBaqMr+ii+iblg/XWCoeVTxCCDAFzCeLQu9R1XtRNWbIfPyYJ0iSND2xW
         XkU0bEH4QjmGpWwPd4DJ6+6YOL8fVPxLMmhRGQMceIm6Ndp6qTCy+dAPCF5GgX/f16uZ
         2kwWalbw3Ss3JMhFskeSwTrG5jyu9PDra/2oXnb8HPUu7SysMQNRyAv16LE/6pPWgshv
         aQjva3BlhQvVP5qu24yuxkvPiqWh38IAyXeC8nnUzFJ1O5pFWFH1u5L6yQ6VAeNfjyLS
         PGbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015262; x=1796620062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zcbTTu75l5osXmPvjr4EZdQWusZL/7KPbijrDdhP9kY=;
        b=WJpIniVYbPYuXdhJacMQ+kHLkv0oENQMHwfDHA3tBy+kzySeJdzXFnVfXChb5k1nqU
         iNcVmGrrtGvnzBPnPlJDVdnHGa8FSasdVY9virr+NRtIjfbqkJjuUmvPzEcaMGXHJVg3
         Yzs3OwyETaLX87mwLgCwec8cGtuJIhZPg96Nv1i7h5aIf/04Et82r4aL0KD8nHfKQih+
         7iRnODQjK/Kx0b/NTZpUm0GVJOuhmy0+ie1/NyqIXCiCdi77i6CL3+GDwkGr84n9LpfQ
         X/GWxvpz+6kaKWc86nTkeU7qp5ewJm/cyuJPhTqQG4aFjklkj0uHZas/iZBK1O53K/uc
         lHmw==
X-Forwarded-Encrypted: i=1; AL+hErGOw5Kvsyzjl5ORfEyZ1ziCUHLpcvltTl0qzWQx7ct6dOUyiOra26cD3/wnfkAzPCJ03ozHaUaCRq6q6M4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ICzmBtiQuDdfn7wt7oNOUFR2hpDb/VGwG9/SfwPUIM+nOWLan
	+jpaCgSTPK6KUe+uUteXdPOxN9uU47bFl+7CAPNmPOi1kmEkyzly3Kyo
X-Gm-Gg: AZFdTZcxV7Yw4tPMebqOkEy/cJ/vAzJ9doObq/MVW2AMoZHrX2blZaxxIVoTMERYdSd
	GGdDNbVz6TwwngIrMFVQhQM8PBKxlSu91bFeS6bygw1gyfc6GYrXlQV71ZfDsSsak2Se5l3fbBk
	ZoHFXrUeoRZUpT5S9mvbZYkH4EzU6bs4ywzp/XxBPPkK1SseQ5VjXuCwvadP2GcAeaZT6237rVv
	OwFxSwjQr+29xvrM+noro802Si2JhzGng1KjbBxksf2egyqGrwfxTWQyq66Iv81WFGogmZIAZ5o
	XY+nfEzeqkq9e2JPgRrC2D84d7kJA2RTyqnQTWxg8WWxqqM4XL6OvVs28508Ir7SAo4v6Dj90bL
	mdrGb6D8l9R4LasXcc4fmFiPeEWaYHM3Ynqp/txa8E0REIe3B07HkTBNYyxyhOw/4cidP41f+RR
	Fy8j8jOV9TCFwgK+b9JrePy/Y2lAj1Gywr8OL8TbicGN1PhVY44iVW1iXufiu4Ify54y0NHqdfK
	I+ABYwnz13/8WMe7R3DBX2jfiXu4qjkPRRpP2WVXkQ0motr4udlAdcv3Yf7kW6A9r/wpUP3wIH1
	Q9L3sg7kk2AVGcBKFkCeOSOH2JoBlKlFyDaC7uIyZduytcxSuCQd
X-Received: by 2002:a05:690c:68b:b0:8b5:9561:a327 with SMTP id 00721157ae682-8b59561a45fmr31130497b3.2.1796015262530;
        Sun, 29 Nov 2026 21:07:42 -0800 (PST)
Received: from VPN-156-19.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028c7f5sm126540357b3.12.2026.11.29.21.07.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 21:07:41 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: horms@kernel.org,
	kuniyu@google.com,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	shuah@kernel.org,
	tpluszz77@gmail.com,
	brauner@kernel.org,
	alice.kernel@fastmail.im,
	kylebot@openai.com,
	joe@dama.to,
	leitao@debian.org,
	xudu@redhat.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 2/3] udp: Ignore a connect()-set device in the bind conflict check
Date: Mon, 30 Nov 2026 00:07:28 -0500
Message-ID: <20261130050729.893-3-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130050729.893-1-juanagusnicco@gmail.com>
References: <20261130050729.893-1-juanagusnicco@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The bind conflict checks compare sk_bound_dev_if, which connect() also
writes, for a link-local or multicast IPv6 peer.

This is only safe if the device is the one that bind() reserved. A
socket bound with no device holds its port on every device, but while
it is connected to such a peer it looks bound to one device, so a bind
of the same port on another device is admitted.

As a result, an unprivileged user can bind a port that another user's
socket holds, and receive the datagrams that arrive on its device once
that socket disconnects:

  victim:   bind([::]:P), connect(fe80::1%eth0)
  attacker: SO_BINDTODEVICE(eth1), bind([::]:P)   /* should fail */
  victim:   connect(AF_UNSPEC)

Compare the device that bind() reserved instead: none for a socket
whose device connect() set, which SOCK_CONNECT_DEV records. A VRF
master that connect() narrowed to one of its interfaces does not get
the flag and is compared as before.

Note that the checks read the flag without the other socket's lock, so
it is ordered against the device with barriers: seeing the device
before the flag would trust a connect()-set device again.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
v2:
- Read the device of the socket being bound directly, and load the
  other socket's device once and pass it to udp_sk_reuseport_match()
  (Willem).
- v1: https://lore.kernel.org/netdev/20261120174341.35873-4-juanagusnicco@gmail.com/

Notes:
- A connect() that sets the device and is undone again, both between
  the two reads of the flag, can still be seen as a bound device, so a
  conflicting bind can be admitted. Not fixed here because closing it
  needs a sequence count in struct sock, a larger change for a window
  that the other socket's owner has to open within two loads.
- connect() also narrows the local address of a wildcard-bound
  socket, which opens the same window through the address. It is not
  fixed here: connect() moves the socket to the secondary hash slot of
  the narrowed address, so a specific-address bind on a busy port never
  scans it. Closing that needs either a full scan on every bind or no
  rehash on connect, which slows down binds or lookups on busy ports,
  so I leave it for a separate patch.

 net/core/sock.c     |  2 ++
 net/ipv4/udp.c      | 42 ++++++++++++++++++++++++++++++++++--------
 net/ipv6/datagram.c | 12 ++++++++++--
 3 files changed, 46 insertions(+), 10 deletions(-)

diff --git a/net/core/sock.c b/net/core/sock.c
index 8d5ed878fab7..f55249f11da1 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -650,6 +650,8 @@ static int sock_bindtoindex_locked(struct sock *sk, int ifindex)
 
 	/* Paired with all READ_ONCE() done locklessly. */
 	WRITE_ONCE(sk->sk_bound_dev_if, ifindex);
+	/* Pairs with the first smp_rmb() in udp_bound_dev_if(). */
+	smp_wmb();
 	WRITE_ONCE(sk->sk_userlocks, sk->sk_userlocks & ~SOCK_CONNECT_DEV);
 
 	if (sk->sk_prot->rehash)
diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index ff4f4845f2d0..6807ce5f3e2e 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -131,11 +131,28 @@ EXPORT_PER_CPU_SYMBOL_GPL(udp_memory_per_cpu_fw_alloc);
 #define MAX_UDP_PORTS 65536
 #define PORTS_PER_CHAIN (MAX_UDP_PORTS / UDP_HTABLE_SIZE_MIN_PERNET)
 
-static bool udp_sk_reuseport_match(struct sock *sk, struct sock *sk2)
+static int udp_bound_dev_if(const struct sock *sk)
+{
+	int dif;
+
+	if (READ_ONCE(sk->sk_userlocks) & SOCK_CONNECT_DEV)
+		return 0;
+	/* Pairs with the smp_wmb() before SOCK_CONNECT_DEV is cleared. */
+	smp_rmb();
+	dif = READ_ONCE(sk->sk_bound_dev_if);
+	/* Pairs with the smp_wmb() after SOCK_CONNECT_DEV is set. */
+	smp_rmb();
+	if (READ_ONCE(sk->sk_userlocks) & SOCK_CONNECT_DEV)
+		return 0;
+	return dif;
+}
+
+static bool udp_sk_reuseport_match(struct sock *sk, struct sock *sk2,
+				   int dif2)
 {
 	return sk2->sk_family == sk->sk_family &&
 	       ipv6_only_sock(sk2) == ipv6_only_sock(sk) &&
-	       sk2->sk_bound_dev_if == sk->sk_bound_dev_if &&
+	       dif2 == sk->sk_bound_dev_if &&
 	       sk2->sk_reuse == sk->sk_reuse &&
 	       inet_rcv_saddr_equal(sk, sk2, false);
 }
@@ -157,14 +174,18 @@ static int udp_lib_lport_inuse(struct net *net, __u16 num,
 		    sk2 != sk &&
 		    (bitmap || udp_sk(sk2)->udp_port_hash == num) &&
 		    (bitmap || !sk2->sk_reuse || !sk->sk_reuse) &&
-		    (!sk2->sk_bound_dev_if || !sk->sk_bound_dev_if ||
-		     sk2->sk_bound_dev_if == sk->sk_bound_dev_if) &&
 		    inet_rcv_saddr_equal(sk, sk2, true)) {
+			int dif2 = udp_bound_dev_if(sk2);
+
+			if (dif2 && sk->sk_bound_dev_if &&
+			    dif2 != sk->sk_bound_dev_if)
+				continue;
 			if (!bitmap) {
 				if (sk2->sk_reuseport && sk->sk_reuseport &&
 				    !rcu_access_pointer(sk->sk_reuseport_cb) &&
 				    uid_eq(uid, sk_uid(sk2))) {
-					if (udp_sk_reuseport_match(sk, sk2))
+					if (udp_sk_reuseport_match(sk, sk2,
+								   dif2))
 						return 0;
 					continue;
 				}
@@ -194,13 +215,16 @@ static int udp_lib_lport_inuse2(struct net *net, __u16 num,
 		    sk2 != sk &&
 		    (udp_sk(sk2)->udp_port_hash == num) &&
 		    (!sk2->sk_reuse || !sk->sk_reuse) &&
-		    (!sk2->sk_bound_dev_if || !sk->sk_bound_dev_if ||
-		     sk2->sk_bound_dev_if == sk->sk_bound_dev_if) &&
 		    inet_rcv_saddr_equal(sk, sk2, true)) {
+			int dif2 = udp_bound_dev_if(sk2);
+
+			if (dif2 && sk->sk_bound_dev_if &&
+			    dif2 != sk->sk_bound_dev_if)
+				continue;
 			if (sk2->sk_reuseport && sk->sk_reuseport &&
 			    !rcu_access_pointer(sk->sk_reuseport_cb) &&
 			    uid_eq(uid, sk_uid(sk2))) {
-				if (udp_sk_reuseport_match(sk, sk2)) {
+				if (udp_sk_reuseport_match(sk, sk2, dif2)) {
 					res = 0;
 					break;
 				}
@@ -2208,6 +2232,8 @@ int __udp_disconnect(struct sock *sk, int flags)
 	sock_rps_reset_rxhash(sk);
 	if (userlocks & SOCK_CONNECT_DEV) {
 		WRITE_ONCE(sk->sk_bound_dev_if, 0);
+		/* Pairs with the first smp_rmb() in udp_bound_dev_if(). */
+		smp_wmb();
 		WRITE_ONCE(sk->sk_userlocks,
 			   sk->sk_userlocks & ~SOCK_CONNECT_DEV);
 	}
diff --git a/net/ipv6/datagram.c b/net/ipv6/datagram.c
index 9fbb78aa9d68..89870e142835 100644
--- a/net/ipv6/datagram.c
+++ b/net/ipv6/datagram.c
@@ -142,9 +142,12 @@ EXPORT_SYMBOL_GPL(ip6_datagram_release_cb);
 
 static void ip6_datagram_connect_dev(struct sock *sk, int old_dif, int dif)
 {
-	if (!old_dif && dif)
+	if (!old_dif && dif) {
 		WRITE_ONCE(sk->sk_userlocks,
 			   sk->sk_userlocks | SOCK_CONNECT_DEV);
+		/* Pairs with the second smp_rmb() in udp_bound_dev_if(). */
+		smp_wmb();
+	}
 	WRITE_ONCE(sk->sk_bound_dev_if, dif);
 }
 
@@ -276,9 +279,14 @@ int __ip6_datagram_connect(struct sock *sk, struct sockaddr_unsized *uaddr,
 		np->flow_label = old_fl6_flowlabel;
 		inet->inet_dport = old_dport;
 		WRITE_ONCE(sk->sk_bound_dev_if, old_bound_dev_if);
-		if (!old_bound_dev_if)
+		if (!old_bound_dev_if) {
+			/* Pairs with the first smp_rmb() in
+			 * udp_bound_dev_if().
+			 */
+			smp_wmb();
 			WRITE_ONCE(sk->sk_userlocks,
 				   sk->sk_userlocks & ~SOCK_CONNECT_DEV);
+		}
 		goto out;
 	}
 
-- 
2.43.0

