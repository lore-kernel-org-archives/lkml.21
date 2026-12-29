Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798520059;
	b=yimVXkqJW+Fxgle1puhTREPoB7osgktvlxvBuH2B8UijUUpcM2FDibgomtqiS5Nn5oBQ
	 u0dCwnur9LvJzCAxoKW3zYURAL+rZm2wGMN+43kQExClLvmpZ8KFM0CbUY916EJ3MXXN9
	 5mvlt7IEQ8Vs+WNS8FApxk6n0BKrYEC3nmGOlMkrnIZaEmJdxhEok6PwuVhkvOWcRFfpZ
	 o3CYb0tCNOEWhhtBSoKO3wwbxOwgxumxD44YCmIBMp5eO+fNtCPRzwBOZzpZ4IwNVNHNZ
	 7pVAVB04EO6uGjqVNRXiiPtOIad4hHMzRKzxpFEK9QLmyhCEvBt8x9YriA8WEK9pKQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520059;
	h=Received:DKIM-Signature:Received:From:Date:Subject:To:Cc:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=dyRrJxbw4b0C2wJy6/aOaRiA5qYLj2mg3YwKWmdYUvM=;
	b=T32OkT82usXQUVTFY5laBIt14+rgcO3BXTYf8HWdPnQz03MZ3PURJyFQ3DF56nS0p6GS
	 iSSPIbiXpFd7iFCaDmL9M/KICEir2Jv3ZeA076PfZMXO74VE4bobatFvwHgcRD2oDyv5z
	 P+JKelUD7UlFgQWyOEQ3g17Rtf0fG9JICQX5FO/9206vetE8vj1MxhZFDsFvIZy9NSuKe
	 yL+HSrIgtLVudkLV9+QIKb4kYa3qgrim9oldAzfPQuG2PEOr8ol5Y5DD0U3hkOd7wdy8+
	 yV6/KNQU4pJz3MQTMZ0T20iDG2rp8poDRIaQ6bYbKa1bQ92yzX2AaIOpXFvGssAR/2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScTi8GUU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED78606A31F;
	Tue, 29 Dec 2026 04:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScTi8GUU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798520059;
	b=hZEcipkkGXgiFly3AcOaeuITuy8ojr/oGylym/qNa7g9aoibLOVSSvV8V83fW60MLsts
	 tCcuYVcchpNEpbRxT+wOWK61PiFJw5eh2S0R++UmeXvphtskRRS0tSZY1gxkSc1X3v9bB
	 rEm0LxbTbE9wmGv3NAcAqyTyjEx4cJJVfVxzPmk56hydKMYH2ndESQOMKw2MW1YTUZiU3
	 xeAbCA8AUz+KTNT8AsEAiMVKcneGcAqDSTQ4xDRt0lZhZBboymUU/uhFZyhoQ4swceN9u
	 i/vc42+yTQ7MT0DnZ+Ok6v42oQOwnLdaUWt8Uon4hSlVTHufICgvy/CGW45e0jevFtg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798520059;
	h=DKIM-Signature:Received:From:Date:Subject:To:Cc:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=dyRrJxbw4b0C2wJy6/aOaRiA5qYLj2mg3YwKWmdYUvM=;
	b=FlX577F9e2KoiOhncXm1VNj4aPh+gRv7uI0TEuvCZnZVEgfTjGiAzq9eZI/GaW/GDYI9
	 Knun4sEvKDJAyq7pSjgQIg3I/Gne8W/vDGKB1Wnh3/AIqsmIy4z0igqsElr2rr1snzPIV
	 JOGZ5auYe1GKyuSyDlu8rpcACzfBeQV8dXB/ZsSaDlZuOWVecbM2GQ69ByCfajsX9YTjd
	 RRW9hxDE62qMgqeKOJiP7dpnzyvDjptYJ9lG/ChG0o1eyb3kJ0hv9zJdFVXDgLgKC6xhs
	 gQhSff0Ayryuxc2HWH4XXp/0gArNCPdTjSYKEYIFLVPA759C49feNdMbl9Len3eDwpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9C8701F000DA;
	Tue, 29 Dec 2026 04:54:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798520059;
	bh=dyRrJxbw4b0C2wJy6/aOaRiA5qYLj2mg3YwKWmdYUvM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ScTi8GUUTbZQP2kS4AKT5AtRgRjhF58ZXNepuZ8aUeaxfV6ObD08cd3W+hmNxQjJ+
	 2Rxd6ohPFX4HzmEdOJipvrVfG9eO6R7QT9gJjaVWIb+nWzCqHFS2FcCIP9a3pm7z9Y
	 dX4znxk2Y1rmXD9JPSpnbOzNqnIJTwNBLFBnP4Vv/Y/Cy1TYYWN4a2pvrKVVXCrE4B
	 VOL7QhT7ik6JQQv7stulZLLNIuJD9k3nBeKtHTrcRZoArAsJJr6nSKXRXDyw7aBnxn
	 L0JkvJuXi8hQtXBCrTbP0BwIAe3fojERTA0LvGjdmPlU3Mu6g1gtgIhvnHZdpsZR8U
	 yrjR51rU0j4CQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 02CE35854C;
	Tue, 29 Dec 2026 04:54:18 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
Date: Tue, 29 Dec 2026 12:54:00 +0800
Subject: [PATCH net] net: phonet: protect GPRS socket callbacks with RCU
To: Remi Denis-Courmont <courmisch@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Message-ID: <179852005539.515.13262833247922613396.phonet-gprs-rcu-v1@b4>
X-Mailer: b4 0.16.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798520055; l=6624;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=hNzH81WSBTSFHQEop7OUtFLv9A8uKPYdUq/4kQcfkEk=;
 b=jgj9h1f/peNzwNquhaHibsRMFWrEM+FDRKrwSJPcZTBV2rcbIbWSJJvSpQ0XzaxjJXnfrO5xz
 ijwpjCOU21BC3Yq7++e4JgzON8Ftv2rQDw9xqGyF1D5SKBR5p6rmSN9
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Luo <luob87709@gmail.com>

gprs_attach() and gprs_detach() update sk->sk_user_data and the socket
callbacks under lock_sock(sk), while sock_wfree() invokes
sk->sk_write_space() (gprs_write_space()) without holding the socket
lock. When an outbound skb owned by the PEP socket is freed concurrently
with gprs_detach(), gprs_write_space() can dereference a NULL or freed
sk->sk_user_data pointer, causing a NULL pointer dereference or
use-after-free.

In addition, gprs_attach() took sock_hold(sk), logged dev->name, and
read dev->ifindex after releasing lock_sock(sk), while gprs_detach()
read sk->sk_user_data before taking lock_sock(sk) and pep_setsockopt()
updated pn->ifindex outside the socket lock.

Protect sk->sk_user_data with RCU in the GPRS socket callbacks (safe
because unregister_netdev() waits for an RCU grace period via
synchronize_net() before freeing the netdev private data), order
callback updates with rcu_assign_sk_user_data() and WRITE_ONCE(), and
keep pn->ifindex, sock_hold(), and the detach check under lock_sock(sk).

Found by static analysis and verified with a concurrent AF_PHONET
loopback reproducer under KASAN.

Fixes: 02a47617cdce ("Phonet: implement GPRS virtual interface over PEP socket")
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 net/phonet/pep-gprs.c | 82 ++++++++++++++++++++++++++++++-------------
 net/phonet/pep.c      | 13 +++----
 2 files changed, 62 insertions(+), 33 deletions(-)

diff --git a/net/phonet/pep-gprs.c b/net/phonet/pep-gprs.c
index 7f68d86..7680c52 100644
--- a/net/phonet/pep-gprs.c
+++ b/net/phonet/pep-gprs.c
@@ -18,6 +18,7 @@
 #include <linux/if_phonet.h>
 #include <net/tcp_states.h>
 #include <net/phonet/gprs.h>
+#include <net/phonet/pep.h>
 
 #include <trace/events/sock.h>
 
@@ -64,14 +65,17 @@ static void gprs_writeable(struct gprs_dev *gp)
 
 static void gprs_state_change(struct sock *sk)
 {
-	struct gprs_dev *gp = sk->sk_user_data;
+	struct gprs_dev *gp;
 
-	if (sk->sk_state == TCP_CLOSE_WAIT) {
+	rcu_read_lock();
+	gp = rcu_dereference_sk_user_data(sk);
+	if (gp && sk->sk_state == TCP_CLOSE_WAIT) {
 		struct net_device *dev = gp->dev;
 
 		netif_stop_queue(dev);
 		netif_carrier_off(dev);
 	}
+	rcu_read_unlock();
 }
 
 static int gprs_recv(struct gprs_dev *gp, struct sk_buff *skb)
@@ -137,23 +141,41 @@ drop:
 
 static void gprs_data_ready(struct sock *sk)
 {
-	struct gprs_dev *gp = sk->sk_user_data;
+	struct gprs_dev *gp;
 	struct sk_buff *skb;
 
 	trace_sk_data_ready(sk);
 
-	while ((skb = pep_read(sk)) != NULL) {
-		skb_orphan(skb);
-		gprs_recv(gp, skb);
+	rcu_read_lock();
+	gp = rcu_dereference_sk_user_data(sk);
+	if (gp) {
+		while ((skb = pep_read(sk)) != NULL) {
+			skb_orphan(skb);
+			gprs_recv(gp, skb);
+		}
 	}
+	rcu_read_unlock();
 }
 
 static void gprs_write_space(struct sock *sk)
 {
-	struct gprs_dev *gp = sk->sk_user_data;
+	void (*write_space)(struct sock *sk) = NULL;
+	struct gprs_dev *gp;
 
-	if (netif_running(gp->dev))
-		gprs_writeable(gp);
+	rcu_read_lock();
+	gp = rcu_dereference_sk_user_data(sk);
+	if (gp) {
+		if (netif_running(gp->dev))
+			gprs_writeable(gp);
+	} else {
+		/* Pairs with rcu_assign_sk_user_data() in gprs_detach(). */
+		smp_rmb();
+		write_space = READ_ONCE(sk->sk_write_space);
+	}
+	rcu_read_unlock();
+
+	if (write_space && write_space != gprs_write_space)
+		write_space(sk);
 }
 
 /*
@@ -243,7 +265,7 @@ int gprs_attach(struct sock *sk)
 	static const char ifname[] = "gprs%d";
 	struct gprs_dev *gp;
 	struct net_device *dev;
-	int err;
+	int err, ifindex;
 
 	if (unlikely(sk->sk_type == SOCK_STREAM))
 		return -EINVAL; /* need packet boundaries */
@@ -273,18 +295,22 @@ int gprs_attach(struct sock *sk)
 		err = -EINVAL;
 		goto out_rel;
 	}
-	sk->sk_user_data	= gp;
+	sock_hold(sk);
 	gp->old_state_change	= sk->sk_state_change;
 	gp->old_data_ready	= sk->sk_data_ready;
 	gp->old_write_space	= sk->sk_write_space;
-	sk->sk_state_change	= gprs_state_change;
-	sk->sk_data_ready	= gprs_data_ready;
-	sk->sk_write_space	= gprs_write_space;
+	rcu_assign_sk_user_data(sk, gp);
+	/* Ensure sk_user_data is published before installing callbacks. */
+	smp_wmb();
+	WRITE_ONCE(sk->sk_state_change, gprs_state_change);
+	WRITE_ONCE(sk->sk_data_ready, gprs_data_ready);
+	WRITE_ONCE(sk->sk_write_space, gprs_write_space);
+
+	ifindex = dev->ifindex;
+	WRITE_ONCE(pep_sk(sk)->ifindex, ifindex);
+	netdev_dbg(dev, "attached\n");
 	release_sock(sk);
-	sock_hold(sk);
-
-	printk(KERN_DEBUG"%s: attached\n", dev->name);
-	return dev->ifindex;
+	return ifindex;
 
 out_rel:
 	release_sock(sk);
@@ -294,14 +320,22 @@ out_rel:
 
 void gprs_detach(struct sock *sk)
 {
-	struct gprs_dev *gp = sk->sk_user_data;
-	struct net_device *dev = gp->dev;
+	struct gprs_dev *gp;
+	struct net_device *dev;
 
 	lock_sock(sk);
-	sk->sk_user_data	= NULL;
-	sk->sk_state_change	= gp->old_state_change;
-	sk->sk_data_ready	= gp->old_data_ready;
-	sk->sk_write_space	= gp->old_write_space;
+	gp = sk->sk_user_data;
+	if (!gp) {
+		release_sock(sk);
+		return;
+	}
+	dev = gp->dev;
+
+	WRITE_ONCE(sk->sk_state_change, gp->old_state_change);
+	WRITE_ONCE(sk->sk_data_ready, gp->old_data_ready);
+	WRITE_ONCE(sk->sk_write_space, gp->old_write_space);
+	rcu_assign_sk_user_data(sk, NULL);
+	WRITE_ONCE(pep_sk(sk)->ifindex, 0);
 	release_sock(sk);
 
 	printk(KERN_DEBUG"%s: detached\n", dev->name);
diff --git a/net/phonet/pep.c b/net/phonet/pep.c
index bd1cdd0..b29ee9b 100644
--- a/net/phonet/pep.c
+++ b/net/phonet/pep.c
@@ -768,7 +768,6 @@ static void pep_sock_close(struct sock *sk, long timeout)
 	sk->sk_state = TCP_CLOSE;
 
 	ifindex = pn->ifindex;
-	pn->ifindex = 0;
 	release_sock(sk);
 
 	if (ifindex)
@@ -1044,16 +1043,12 @@ static int pep_setsockopt(struct sock *sk, int level, int optname,
 			err = -EPERM;
 			break;
 		}
+		release_sock(sk);
 		if (val) {
-			release_sock(sk);
 			err = gprs_attach(sk);
-			if (err > 0) {
-				pn->ifindex = err;
+			if (err > 0)
 				err = 0;
-			}
 		} else {
-			pn->ifindex = 0;
-			release_sock(sk);
 			gprs_detach(sk);
 			err = 0;
 		}
@@ -1087,11 +1082,11 @@ static int do_pep_getsockopt(struct sock *sk, int optname, sockopt_t *opt)
 
 	switch (optname) {
 	case PNPIPE_ENCAP:
-		val = pn->ifindex ? PNPIPE_ENCAP_IP : PNPIPE_ENCAP_NONE;
+		val = READ_ONCE(pn->ifindex) ? PNPIPE_ENCAP_IP : PNPIPE_ENCAP_NONE;
 		break;
 
 	case PNPIPE_IFINDEX:
-		val = pn->ifindex;
+		val = READ_ONCE(pn->ifindex);
 		break;
 
 	case PNPIPE_HANDLE:
-- 
2.43.0



