Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798605582;
	b=MrmpNNReK5zNT3qmW49JKEj0qxDNRv9Rb+ZZ041AqFJdLUtMExN3BPeV5lSCRchLJWdZ
	 AjAGASp4JNi80Rg/0Nwzb6W8WC1w4B1BMmIdthOdWGt1rgKBo2S+LbgfRmcVukMY2v7tr
	 f6vLAODxlwG75+XHEo90IxBj0y/CGz7a8CiuQ30GF7AfTrxr8vgVK34V0Ns67HXOYUl7f
	 8edFZIjTgWDpb9L5M2zrrNE7ZAzshr2Z718GFzwlSvBXbZ2HPwHnstBMSsXqFc/e+EuB8
	 3p0k6lJ6auKtFSeXaGCXfLG+E/IY8VNM67WcUcdM4bVVHpciFs91uIW1RnWIWV+Cn1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798605582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dIyCZD95fP67Z/HT4S+wXUngXRBd/mcbRkzP+fw1bJM=;
	b=QMAfz+onATmHz/t26TVDEIuZTj6/swQiwwTiDBI/+PcBZaoRlyVLNbNzOrJm2cvrUk5j
	 RBBj5J4W/Wij0nqwFENZ9Rr3DKh8MlJ/zR1XVN/KsnrLKYBndwSVGEufIRCzAhpRVgDBE
	 4NLIJlDwNZm6BxsozeO3a2junvMeYZbl0HQyfpVNvHYDpKFS1UpqeItuu6eaK4yjC3xCV
	 aCHtsSMc5X/LFO4qrziJrdUagnDGmB/N8PKi5awbm8Qnl+wONdo/6aR+xNAr2nWmZDjov
	 p39pLPW/30aJ5HU0m0fKwvZ1QL5dh0T4wt/lapVCcLS+R073MsIv3WPG7+CuRym17Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X7dX0l45;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638D1606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 638D1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X7dX0l45
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f242854902so4793082b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798605582; x=1799210382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dIyCZD95fP67Z/HT4S+wXUngXRBd/mcbRkzP+fw1bJM=;
        b=X7dX0l45q1BqPt4+U9trYH0aRtzQIjWA524BY7zey9vZAVZOi7liZXZPGyzbhshcav
         jydjCsmZsoTP3w8AaW6rajZKF52iolKNS5Uvte00bdkVN8J+fRhGPYP8uk+ug1YFfgRM
         CaAv/QmTd79IiR79l/Ao9sw++tW8efbD+XjFZXWL7v6rFawSgD26SHt5t0oFvyyq8Co8
         gkJZoeZHj+g6Ojchtaljt6X54f3EZZ2i88GubPLLeAe3CtblWJtQ33IZTX89NQoxB6MO
         oBi1abTeMCNixSrGg1jDBFgJMDoJYQAGjaF+R6xxEgtrJwn4sxrYuMINR9fIurIbRjuP
         iGXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798605582; x=1799210382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dIyCZD95fP67Z/HT4S+wXUngXRBd/mcbRkzP+fw1bJM=;
        b=CpCX1xEYNyD/36czHHer72dQwyk4c68Ey5Ddt1vJTaulAdHra/Q5BOzSHC1qn5XM0M
         k340uSmP8QoVlu+lB4mxJ3Ke+MudzZP29rzS2SHvmNYWwGQNrgsbiKY6AlAuWj1kqR4P
         4NCar41IWiBV4cB7aS+NOldM5Vwq50JeIq8+TMJT8/Jyrnc3qQAlf8Am4tUvgxPoAtNC
         iPDZJ7sV9fqoGQkq3XmIrVt6woACqVcH/icR3Sb9luCbM8wW6mG1gPQ/lEd1dycfxube
         n+ssPqIM7jyhiAdEoiwK3nQ+e0ftkqFgOpqO5sX5vtSM0bmin1H5RUU1jlK2I/j4+PQ5
         lZ7A==
X-Forwarded-Encrypted: i=1; AL+hErGvUTYPBYxDavdXaYzEr0eCAnPcngXTk8YIK/F8kTyVFtSyiHDxO42fxYHuvzvTiUJfYX3Jc3efGXN/jJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSI7+t0uyY6VfyyYLO58QOpFGcPTFrLnvttJ/T9PfyOjDXEV5D
	vXx6H8qKI9PbvQorRuE6GsI2thud8nAXtpHNNCdMPaywPjK3kNQ33+c0
X-Gm-Gg: AZFdTZf3KhLFKVEngBjCgj/RGVhQwqwFrSu9JhUXcc7A/x2nIaczCnUbyx3SNpF7jNg
	7Qqsw+NOkDU8U+929GVIdt9MSyWvT3UG6Phx1zHg5XJVIuKAYpH8NdnNelDHQ3wtp9S7vlVshiL
	2rNNXC9/JnkDbeuNXQxnLFj7HNK50UTXjJxyoqgeF4uBEVm1rhsb1PGenYJVEjsumMu5C4VrQjP
	OTWwLdhwFjFz980Mnx1uz5Fbygq63hcIkOoqDxyTwVAO8dIjAoeAm3t8L8FS16BIZHPJ8z5ZMnj
	f4zOScqcWDA/Q1mSi8uATlhPwAFiDhQ0eZibzGceuqq425rB/mXV+G04kNlqtw6q67kYNGV/9GJ
	a0J3XOwc9E1eBPeP8Imqcuy3g1+Cn55dZHUBfzpqjwaDoxc0VDV4+lROmpVa8oUdDR6USUQWP9Z
	3cmqUs+HjkQqleqxklsoIVN+RovYzZTSVJ81Chk0ce6FxV1dzaFN6gWTgtMV+7wiG2DC27+ZYey
	TIlEn80CCqou3FlkcH15e9NSgRDf7C31p+bzFGTS8MpSlODT8M8yYx9XmiQ8JYJ0awDVWuidyXP
	/Cl5wAPxaH18D9x9JIUq66J3cHrmoubrUBYVlUKHWx3DQzTWRmstjjzF0q6wwElQtoYw/iVtfDO
	xyeelEF5cls8xFPgVoLiMs0Zh7u3bQU6lj7ezI9CRwdoYjhUeKeRhWK9kg0EGkktLSwT4sNjsyk
	w8MHkH/To7ouNUQtnD2noOWPCb0jRkcJLuVA7YA4QWZG7AZlCNL7xBU/v4VhmBpiFeghnfWLRcY
	ui6NWbhTh0277w8lI4GUM6dDQOaiFk=
X-Received: by 2002:a17:90b:55c8:b0:3b4:a63:d57a with SMTP id 98e67ed59e1d1-3bbbaebaed5mr18649738a91.1.1798605581536;
        Tue, 29 Dec 2026 20:39:41 -0800 (PST)
Received: from desktop-ukjw9at.dns (ec2-52-220-177-19.ap-southeast-1.compute.amazonaws.com. [52.220.177.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm23654944b3a.12.2026.12.29.20.39.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:39:41 -0800 (PST)
From: Bin Luo <luob87709@gmail.com>
To: Antonio Quartulli <antonio@openvpn.net>,
	Ralf Lici <ralf@mandelbit.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>
Cc: Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Simon Horman <horms@kernel.org>,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 2/2] ovpn: disallow TCP ULP stacking on ovpn sockets
Date: Wed, 30 Dec 2026 12:39:21 +0800
Message-ID: <20261230043921.479-3-luob87709@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230043921.479-1-luob87709@gmail.com>
References: <20261230043921.479-1-luob87709@gmail.com>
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

ovpn replaces sk->sk_prot on attached TCP sockets and unconditionally
restores the saved sk_prot on detach, which is incompatible with TCP
ULPs such as kTLS or espintcp that also install their own sk_prot and
cleanup callbacks.

Currently ovpn_socket_new() and ovpn_tcp_socket_attach() only check
sk->sk_user_data, which ULPs leave NULL, allowing a socket with a
pre-existing ULP (such as kTLS or espintcp) to be attached to ovpn, and
allowing kTLS to be installed on an already-attached ovpn TCP socket (so
kTLS and ovpn can be stacked in either order).  Installing kTLS after
ovpn not only clobbers sk->sk_prot back to tcp_prot on peer deletion
(bypassing tls_sk_proto_close(), leaking the TLS context, and triggering
WARN_ON_ONCE(sk->sk_forward_alloc) in inet_sock_destruct() when an open
TX record is present), it also causes tls_build_proto() to rebuild the
global tls_prots table from ovpn_tcp_prot/ovpn_tcp6_prot, exposing other
kTLS sockets of the same address family to ovpn callbacks and dangling
pointers if ovpn is unloaded.

Reject non-TCP/UDP sockets and TCP sockets that already have a ULP early
in ovpn_socket_new() under lock_sock(), and set/clear tcp_sk(sk)->no_ulp
in ovpn_tcp_socket_attach() and ovpn_tcp_socket_detach() so __tcp_set_ulp()
rejects subsequent ULP installation with -EBUSY before reaching
ulp_ops->init().

Fixes: 11851cbd60ea ("ovpn: implement TCP transport")
Suggested-by: Ralf Lici <ralf@mandelbit.com>
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/net/ovpn/socket.c | 12 ++++++++----
 drivers/net/ovpn/tcp.c    |  2 ++
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ovpn/socket.c b/drivers/net/ovpn/socket.c
index 4765f40..74c0c4c 100644
--- a/drivers/net/ovpn/socket.c
+++ b/drivers/net/ovpn/socket.c
@@ -10,6 +10,7 @@
 #include <linux/net.h>
 #include <linux/netdevice.h>
 #include <linux/udp.h>
+#include <net/inet_connection_sock.h>
 
 #include "ovpnpriv.h"
 #include "main.h"
@@ -116,9 +117,9 @@ static int ovpn_socket_attach(struct ovpn_socket *ovpn_sock,
 			      struct socket *sock,
 			      struct ovpn_peer *peer)
 {
-	if (sock->sk->sk_protocol == IPPROTO_UDP)
+	if (sk_is_udp(sock->sk))
 		return ovpn_udp_socket_attach(ovpn_sock, sock, peer->ovpn);
-	else if (sock->sk->sk_protocol == IPPROTO_TCP)
+	else if (sk_is_tcp(sock->sk))
 		return ovpn_tcp_socket_attach(ovpn_sock, peer);
 
 	return -EOPNOTSUPP;
@@ -139,12 +140,15 @@ struct ovpn_socket *ovpn_socket_new(struct socket *sock, struct ovpn_peer *peer)
 	struct sock *sk = sock->sk;
 	int ret;
 
+	if (!tcp && !udp)
+		return ERR_PTR(-EOPNOTSUPP);
+
 	lock_sock(sk);
 
 	/* a TCP socket can only be owned by a single peer, therefore there
-	 * can't be any other user
+	 * can't be any other user or TCP ULP
 	 */
-	if (tcp && sk->sk_user_data) {
+	if (tcp && (sk->sk_user_data || inet_csk_has_ulp(sk))) {
 		ovpn_sock = ERR_PTR(-EBUSY);
 		goto sock_release;
 	}
diff --git a/drivers/net/ovpn/tcp.c b/drivers/net/ovpn/tcp.c
index f6a64e0..8cfd72e 100644
--- a/drivers/net/ovpn/tcp.c
+++ b/drivers/net/ovpn/tcp.c
@@ -225,6 +225,7 @@ void ovpn_tcp_socket_detach(struct ovpn_socket *ovpn_sock)
 	write_unlock_bh(&sk->sk_callback_lock);
 
 	rcu_assign_sk_user_data(sk, NULL);
+	tcp_sk(sk)->no_ulp = false;
 }
 
 void ovpn_tcp_socket_wait_finish(struct ovpn_socket *sock)
@@ -601,6 +602,7 @@ int ovpn_tcp_socket_attach(struct ovpn_socket *ovpn_sock,
 	/* avoid using task_frag */
 	ovpn_sock->sk->sk_allocation = GFP_ATOMIC;
 	ovpn_sock->sk->sk_use_task_frag = false;
+	tcp_sk(ovpn_sock->sk)->no_ulp = true;
 
 	/* enqueue the RX worker */
 	strp_check_rcv(&peer->tcp.strp);
-- 
2.43.0

