Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796888954;
	b=cQ5+bWy73HTZjajRxUzfHfLqW3A+5hBW/bYsHJtf3NZaIMwocXp4wj0pesdU7UdvuGyc
	 YZ5N2LGUVoR7tSKy6j09VooDe9STGpno+ggUqKxNv562uosZO/eKpDGYTTVCdtx5bigJU
	 SzNX89QURI7E1Vh2e6PUdx35UnEbPP3Z+Xg7Ty5fMM60UutuTglunmJvX9h48lmaXNlwb
	 0YarG46NQQ6b6Ieb9p0JlHqZqy2DK8lPWo4u5YkXv352gD7RSWs/WsdeJJr0agvl5qCYa
	 UmyaTGoqpvuUEtEzYhST9pOhY99lkz0vz264/zBEYoyH95Zs7EXPNduDcf6MeZcNoTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888954;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pHpMYN4warXjdLnn3PNboyxiFR1S++o04sV8q9kTJeE=;
	b=XudHiGwbyh+hjY1etPAONUKRu3fIM4HzY73g3V8fPPNuPBfASphnoLOEFjbsYWKHFybc
	 aqf8LQUXNWhOxo03Wit7iz9zCeXW70HQiFV9ToX3brX+NWDo7DUhD9OxHJV84Z+J9R6sl
	 YXC3cX5f7z82Fq74KAXwz6RF8xepgOkMWcKftDN7eE4hEfZ0DpevFDHdncHCLabZnChMr
	 KWmG/8hcywE5EZmOtGa/GLIFfUE106xW0PTwEDLNkJpvU0ZhyyDgv1wjTnRBIOD7hWL+C
	 SzwVRky93TilSZhwdyoEICtVyaAC0HJFCI69X2IiuZI4FnUhzs642t/bgIKr/grmPLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9OjlJHN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3DC2606A31A;
	Thu, 10 Dec 2026 07:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9OjlJHN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796888954;
	b=pjMDsx/KNAs0UhluF7kPB9USM87DjMu6/bRXbJt2sRYkf/tHe9f9VhDORimLaRED4GRX
	 VbK4WOg//t1NKcAEc2vbqdW0HHTmJ23T4yH/iGmzsc/xsuGpvvcTUECJW4NesMrzTXh0/
	 atyPtP2uYrQMrwsUAmME8AhEmpj8TQStjsRUo3Yu6ZEGR86/3MZAJDFdCVQdmJSwv1cze
	 J7UFbJNEWLtC23it3nwgBiYBd+hOjrn63nP2zCxtq134umDOeH7CmUFLt6yPRDX3woyjK
	 +5AC1NKeEA0S/fI2ieToStRnQH+vvSPRFk09X2Ziaf578q9xNQB1c1J00is5di17hhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796888954;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pHpMYN4warXjdLnn3PNboyxiFR1S++o04sV8q9kTJeE=;
	b=gGkgOTHgusVQdG4NsgaNuaf9Z2fjTQVj3ERLbbzA6ZG4sP78d+GQdvXo1gv9MqpNSMPj
	 kt+fdeGU/si1elulgHA6CeOpIDkNwKGEXU8XW/dsEMY3fgLJPdDFwLGBLq6rWmS9Lvafc
	 FctzYrpcWk7FayPraM2iBry9Vu5nUv68TyOXhw1YwahnV/1UGGYR2VD2z6COnmsP8LGTj
	 7yzZJJiRbRDpsziK8Pp2DmuiNCx9euOnKwtVgXkkBcMEgyyMOcmH/PRp65QXQtiF3ALJT
	 5Wc9ofvv+SlRvdGOn7QBzXkCHE9eH9DQBV1SA/qR9xkbjyOF92dICkJehbAeH4nan5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8663C1F00A07;
	Thu, 10 Dec 2026 07:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888954;
	bh=pHpMYN4warXjdLnn3PNboyxiFR1S++o04sV8q9kTJeE=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=l9OjlJHNMK81vAGW8j1LodzXs/Unx13+nmzhi6TOkzJmAMPsb64nRU5FJxFYVBoDQ
	 V/T5/d0xy1Z+3i3141kBpCQq/XEU410IysX0mmpBpYVGhrucB+MkZmGx8uVhKwixjI
	 KYQ91cTyKkeKaf7fFossjGHcVq+2T0E7FfKpAPyEaYcwsPXaaNcWnwfeOTO7NDFkAQ
	 Hpl9/qWa/Zp1h3ohYnxKD3W+mHeRNj6WtJcwdIefnyBOjUNLpNxA/oE8AuscungyQS
	 3dGjuEemV/2U2YvFCbPnVJl7sosRwo6N2sc0DCieNeMi3f7jXXyWRFGmkOLWC2pBHc
	 HQvataHAUoXlQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0DD6D51E80;
	Thu, 10 Dec 2026 07:49:13 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: James Chapman <jchapman@katalix.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH net] l2tp: hold module reference for session and netlink
 ops
Date: Thu, 10 Dec 2026 15:49:11 +0800
Message-ID: <20261210074911.501-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796888951; l=10124;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=JIiqNyAjkCLb+Dw+vCaG7ihd5b0vHov7N8W8x00+HgA=;
 b=+k+ezDgE6MJkw2ytkR1vPrKufZNwI8yFC+yopeDpcWfvFRD9r/WkgiaJXE+k/TzblDxkt5RGK
 oESKBvU/YIABJD24WmSMYnjNU8fTVZ0KmshGxUV+yvoYPhoEJnzXhkj
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

Pseudowire modules (l2tp_ppp, l2tp_eth) register callbacks in struct
l2tp_session (recv_skb, session_close, show) and in l2tp_nl_cmd_ops, but
their module lifetime is not properly pinned:

1. l2tp_ppp takes no module reference at all for sessions created via
   netlink (pppol2tp_session_create()) or during asynchronous
   l2tp_session_del_work() after a PPPoL2TP socket closes. Unloading
   l2tp_ppp while an L2TPv3 PPP session exists succeeds immediately; the
   next tunnel teardown, debugfs read, or received packet then jumps into
   unloaded module code and panics the kernel:

     Workqueue: l2tp l2tp_session_del_work [l2tp_core]
     RIP: 0010:0xffffffffc002b611
     Code: cc cc cc ... <cc> cc cc ...
     Modules linked in: l2tp_netlink l2tp_core [last unloaded: l2tp_ppp]

2. l2tp_eth_create() calls __module_get(THIS_MODULE) after rtnl_unlock()
   and after l2tp_session_register(), while l2tp_eth_delete() calls
   module_put(THIS_MODULE) from inside l2tp_eth itself. A concurrent
   tunnel close can run l2tp_eth_delete() and module_put() before
   __module_get() executes, underflowing the module refcount. Furthermore,
   l2tp_netlink invokes ops->session_create() without holding a module
   reference on the pseudowire module, so a concurrent rmmod l2tp_eth can
   transition the module to MODULE_STATE_GOING, block in l2tp_eth_exit()
   on genl_lock(), and unload l2tp_eth after l2tp_eth_create() calls
   __module_get() on the dying module, leaving a live session and
   net_device pointing into freed module text.

Fix both issues by tracking the owning pseudowire module directly:

- Add struct module *owner to struct l2tp_session, acquired via
  try_module_get(owner) in l2tp_session_create() and released via
  module_put(owner) in l2tp_session_free() (in l2tp_core) after
  session_close() and all session references have completed. Remove the
  racy __module_get()/module_put() calls from l2tp_eth.
- Add struct module *owner to struct l2tp_nl_cmd_ops and guard
  ops->session_create() and ops->session_delete() in l2tp_netlink with
  try_module_get()/module_put().

Fixes: fd558d186df2 ("l2tp: Split pppol2tp patch into separate l2tp and ppp parts")
Fixes: d9e31d17ceba ("l2tp: Add L2TP ethernet pseudowire support")
Fixes: 309795f4bec2 ("l2tp: Add netlink control API for L2TP")
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 net/l2tp/l2tp_core.c    | 15 +++++++++++++--
 net/l2tp/l2tp_core.h    |  6 +++++-
 net/l2tp/l2tp_eth.c     | 13 ++++---------
 net/l2tp/l2tp_netlink.c | 22 ++++++++++++++--------
 net/l2tp/l2tp_ppp.c     |  6 ++++--
 5 files changed, 40 insertions(+), 22 deletions(-)

diff --git a/net/l2tp/l2tp_core.c b/net/l2tp/l2tp_core.c
index 0cd3e38bf662..6202d9abb29c 100644
--- a/net/l2tp/l2tp_core.c
+++ b/net/l2tp/l2tp_core.c
@@ -168,10 +168,13 @@ static void l2tp_tunnel_free(struct l2tp_tunnel *tunnel)
 
 static void l2tp_session_free(struct l2tp_session *session)
 {
+	struct module *owner = session->owner;
+
 	trace_free_session(session);
 	if (session->tunnel)
 		l2tp_tunnel_put(session->tunnel);
 	kfree_rcu(session, rcu);
+	module_put(owner);
 }
 
 struct l2tp_tunnel *l2tp_sk_to_tunnel(const struct sock *sk)
@@ -1784,14 +1787,21 @@ static void l2tp_session_set_header_len(struct l2tp_session *session, int versio
 	}
 }
 
-struct l2tp_session *l2tp_session_create(int priv_size, struct l2tp_tunnel *tunnel, u32 session_id,
-					 u32 peer_session_id, struct l2tp_session_cfg *cfg)
+struct l2tp_session *l2tp_session_create(int priv_size,
+					 struct l2tp_tunnel *tunnel,
+					 u32 session_id, u32 peer_session_id,
+					 struct l2tp_session_cfg *cfg,
+					 struct module *owner)
 {
 	struct l2tp_session *session;
 
+	if (!try_module_get(owner))
+		return ERR_PTR(-ENODEV);
+
 	session = kzalloc(sizeof(*session) + priv_size, GFP_KERNEL);
 	if (session) {
 		session->magic = L2TP_SESSION_MAGIC;
+		session->owner = owner;
 
 		session->session_id = session_id;
 		session->peer_session_id = peer_session_id;
@@ -1837,6 +1847,7 @@ struct l2tp_session *l2tp_session_create(int priv_size, struct l2tp_tunnel *tunn
 		return session;
 	}
 
+	module_put(owner);
 	return ERR_PTR(-ENOMEM);
 }
 EXPORT_SYMBOL_GPL(l2tp_session_create);
diff --git a/net/l2tp/l2tp_core.h b/net/l2tp/l2tp_core.h
index 25ae4c25d3ef..3e6fccb27be9 100644
--- a/net/l2tp/l2tp_core.h
+++ b/net/l2tp/l2tp_core.h
@@ -18,6 +18,7 @@
 /* Random numbers used for internal consistency checks of tunnel and session structures */
 #define L2TP_SESSION_MAGIC	0x0C04EB7D
 
+struct module;
 struct sk_buff;
 
 struct l2tp_stats {
@@ -104,6 +105,7 @@ struct l2tp_session {
 	enum l2tp_pwtype	pwtype;
 	struct l2tp_stats	stats;
 	struct work_struct	del_work;
+	struct module		*owner;		/* pseudowire module owner */
 
 	/* Session receive handler for data packets.
 	 * Each pseudowire implementation should implement this callback in order to
@@ -185,6 +187,7 @@ struct l2tp_tunnel {
 
 /* Pseudowire ops callbacks for use with the l2tp genetlink interface */
 struct l2tp_nl_cmd_ops {
+	struct module *owner;
 	/* The pseudowire session create callback is responsible for creating a session
 	 * instance for a specific pseudowire type.
 	 * It must call l2tp_session_create and l2tp_session_register to register the
@@ -242,7 +245,8 @@ void l2tp_tunnel_delete(struct l2tp_tunnel *tunnel);
 struct l2tp_session *l2tp_session_create(int priv_size,
 					 struct l2tp_tunnel *tunnel,
 					 u32 session_id, u32 peer_session_id,
-					 struct l2tp_session_cfg *cfg);
+					 struct l2tp_session_cfg *cfg,
+					 struct module *owner);
 int l2tp_session_register(struct l2tp_session *session,
 			  struct l2tp_tunnel *tunnel);
 void l2tp_session_delete(struct l2tp_session *session);
diff --git a/net/l2tp/l2tp_eth.c b/net/l2tp/l2tp_eth.c
index a4956ef9574c..406031d8925d 100644
--- a/net/l2tp/l2tp_eth.c
+++ b/net/l2tp/l2tp_eth.c
@@ -153,13 +153,9 @@ static void l2tp_eth_delete(struct l2tp_session *session)
 
 		rtnl_lock();
 		dev = rtnl_dereference(spriv->dev);
-		if (dev) {
+		if (dev)
 			unregister_netdevice(dev);
-			rtnl_unlock();
-			module_put(THIS_MODULE);
-		} else {
-			rtnl_unlock();
-		}
+		rtnl_unlock();
 	}
 }
 
@@ -244,7 +240,7 @@ static int l2tp_eth_create(struct net *net, struct l2tp_tunnel *tunnel,
 	}
 
 	session = l2tp_session_create(sizeof(*spriv), tunnel, session_id,
-				      peer_session_id, cfg);
+				      peer_session_id, cfg, THIS_MODULE);
 	if (IS_ERR(session)) {
 		rc = PTR_ERR(session);
 		goto err;
@@ -303,8 +299,6 @@ static int l2tp_eth_create(struct net *net, struct l2tp_tunnel *tunnel,
 
 	l2tp_session_put(session);
 
-	__module_get(THIS_MODULE);
-
 	return 0;
 
 err_sess_dev:
@@ -317,6 +311,7 @@ err:
 }
 
 static const struct l2tp_nl_cmd_ops l2tp_eth_nl_cmd_ops = {
+	.owner		= THIS_MODULE,
 	.session_create	= l2tp_eth_create,
 	.session_delete	= l2tp_session_delete,
 };
diff --git a/net/l2tp/l2tp_netlink.c b/net/l2tp/l2tp_netlink.c
index a07009d4cb00..3ac777015ad7 100644
--- a/net/l2tp/l2tp_netlink.c
+++ b/net/l2tp/l2tp_netlink.c
@@ -536,6 +536,7 @@ static int l2tp_nl_cmd_session_create(struct sk_buff *skb, struct genl_info *inf
 	int ret = 0;
 	struct l2tp_tunnel *tunnel;
 	struct l2tp_session *session;
+	const struct l2tp_nl_cmd_ops *ops;
 	struct l2tp_session_cfg cfg = { 0, };
 	struct net *net = genl_info_net(info);
 
@@ -634,15 +635,15 @@ static int l2tp_nl_cmd_session_create(struct sk_buff *skb, struct genl_info *inf
 		genl_lock();
 	}
 #endif
-	if (!l2tp_nl_cmd_ops[cfg.pw_type] || !l2tp_nl_cmd_ops[cfg.pw_type]->session_create) {
+	ops = l2tp_nl_cmd_ops[cfg.pw_type];
+	if (!ops || !ops->session_create || !try_module_get(ops->owner)) {
 		ret = -EPROTONOSUPPORT;
 		goto out_tunnel;
 	}
 
-	ret = l2tp_nl_cmd_ops[cfg.pw_type]->session_create(net, tunnel,
-							   session_id,
-							   peer_session_id,
-							   &cfg);
+	ret = ops->session_create(net, tunnel, session_id, peer_session_id,
+				  &cfg);
+	module_put(ops->owner);
 
 	if (ret >= 0) {
 		session = l2tp_session_get(net, tunnel->sock, tunnel->version,
@@ -676,9 +677,14 @@ static int l2tp_nl_cmd_session_delete(struct sk_buff *skb, struct genl_info *inf
 			    session, L2TP_CMD_SESSION_DELETE);
 
 	pw_type = session->pwtype;
-	if (pw_type < __L2TP_PWTYPE_MAX)
-		if (l2tp_nl_cmd_ops[pw_type] && l2tp_nl_cmd_ops[pw_type]->session_delete)
-			l2tp_nl_cmd_ops[pw_type]->session_delete(session);
+	if (pw_type < __L2TP_PWTYPE_MAX) {
+		const struct l2tp_nl_cmd_ops *ops = l2tp_nl_cmd_ops[pw_type];
+
+		if (ops && ops->session_delete && try_module_get(ops->owner)) {
+			ops->session_delete(session);
+			module_put(ops->owner);
+		}
+	}
 
 	l2tp_session_put(session);
 
diff --git a/net/l2tp/l2tp_ppp.c b/net/l2tp/l2tp_ppp.c
index 4f311d473a64..27cea17cf223 100644
--- a/net/l2tp/l2tp_ppp.c
+++ b/net/l2tp/l2tp_ppp.c
@@ -755,7 +755,8 @@ static int pppol2tp_connect(struct socket *sock, struct sockaddr_unsized *userva
 
 		session = l2tp_session_create(sizeof(struct pppol2tp_session),
 					      tunnel, info.session_id,
-					      info.peer_session_id, &cfg);
+					      info.peer_session_id, &cfg,
+					      THIS_MODULE);
 		if (IS_ERR(session)) {
 			error = PTR_ERR(session);
 			goto end;
@@ -855,7 +856,7 @@ static int pppol2tp_session_create(struct net *net, struct l2tp_tunnel *tunnel,
 	/* Allocate and initialize a new session context. */
 	session = l2tp_session_create(sizeof(struct pppol2tp_session),
 				      tunnel, session_id,
-				      peer_session_id, cfg);
+				      peer_session_id, cfg, THIS_MODULE);
 	if (IS_ERR(session)) {
 		error = PTR_ERR(session);
 		goto err;
@@ -1713,6 +1714,7 @@ static const struct pppox_proto pppol2tp_proto = {
 #ifdef CONFIG_L2TP_V3
 
 static const struct l2tp_nl_cmd_ops pppol2tp_nl_cmd_ops = {
+	.owner		= THIS_MODULE,
 	.session_create	= pppol2tp_session_create,
 	.session_delete	= l2tp_session_delete,
 };
-- 
2.43.0



