Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126560;
	b=1ykCdlCuQoBcruEeWwq8hdMIjmPBC/nQQnHGsPYZb7cgU1mn+YQrtGatwzidBNHUvMBd
	 pUJvsQK3piV2gX4DA7COCqGwjKqt0OKq04gAzRTRbsksnuVGRI/9BMxoiHT3dA56GfC2j
	 JSDonGKFJNfR7+nbJF12LHGwvY50RvWyGVXlluzE0X/YjRgrmsnAYtw1Q1zSuubUrpxk9
	 v9Z+yYdTW14pe51VyeHxG3JO8hhfb4vPxxOsnBlAAOWj560tIoXhDC+vtUPdjDuwRZzSs
	 49AtZ/V+UeCUbt1ZoxVZP6ka0lrnxcEK3cmdoWi+1KSt4F58qdA1eNqhvxUy93xtStA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CAX6WmPKAXp1Zk4LNY+tDuQpmBhO8OaDuEnWjt0nV6Q=;
	b=h1EJqse7M9Ax5IFFW00j3iEKzsiUqCzJ+2UYsEFDMEFsaIwv3wZGwzEmvT6Jf46nkC+V
	 LCElYhD0PPH0mNtwYJY9s+9vgROfNn+nZrfhQ3Ntu7eyJDoLw5W5Kg1YGRzU5z1D3vwCG
	 DH9hdF6mnXSD61O8wMqFe4uDeS+86+oSawpqw2TARYjeNSBkIehEQ4oZtA6ws8cwomZ3j
	 wKgJPObliGfwXpX5I3Eyu5YvE/Ls7d9kRUWxVpwrcPHEhACIZPdNLRoC3uWECFAq6JdFt
	 1Al4WuNpQInKkqi+e9ypphD8hTv0RS2RHnzjLnugZCHq3rNG09Eg10wFD/KT6bgcurA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UnB5zzTi;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818A6606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 818A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UnB5zzTi
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386d1859e1cso1724155eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797126559; x=1797731359; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CAX6WmPKAXp1Zk4LNY+tDuQpmBhO8OaDuEnWjt0nV6Q=;
        b=UnB5zzTi/fBlzyBQlewtvJIsbi/2icZ/Rk8bwPoGv11S1WfGfS2H8eGGln2m4KBG1n
         UEpuZQnuVt9TNwtegA8Pc0x1JA0Hfrx2PGPoFnbY4kGOjh4En9U5XmYyU+jmzBtfH8uF
         fFMWAN+An0+wURWIqtjd2MYq9qJMKkP5Fyi43qrpBCNkkOBtLUmHWRMuooc8LTsDutdx
         u6LyjTmGUgELPWZxzAcOj2ckcR7wdNFhTdZRl0pw8Oe0z9EF+LVsLVVtg2+rzRt1NT1v
         qTDY95JsGkoT4Iz8DVv1BcqvIObknl/l4z6zHaPmwdwN/2y1+EBo4H8zHNa6iItg0f8s
         acWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126559; x=1797731359;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CAX6WmPKAXp1Zk4LNY+tDuQpmBhO8OaDuEnWjt0nV6Q=;
        b=DFbDc1mByC7fjV+S4ihyhQPu/yr++I1aJRnuIZ8lpfIfOB7QcokY83PTn/P+PDmbo+
         MpSVcFNxvb+R1EVyRhWtbVjL/E5D734YvnvkFbe76F6Fo/W7xKnwNqWE8b8leQFXVWK1
         3vKI32jSapY+u3PKgfpQL1ojLRP9TEOvVaMW6jC/L6IS0d+7iIR9xVzKd1f6nzlPTlkM
         mKOm/SfVQqyzmbq/BX+2Unxwe2ZGaONi6TaDNgqcSwSVKOnkg9mv5SREqg1hYcYCyvzZ
         8saQYiH899+zb2G+U9yrM0b+CcjhvadqWTr8Jef/e86KnAQ5LPl/N5MfchnUWyrlp94S
         o8vA==
X-Forwarded-Encrypted: i=1; AL+hErFnRlcFpnBJllpTBbH12ZZx6a+OVXMVpD/tK1o0h5uCrUkz9chfCGtSnBzrkCP0Jn+Iki62uzjs8mpv+fI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDc8WRirAmo0Ltc/hyYrn5DG9hnOhr3atT980rE8r3u0GBbUm4
	WeYTOYOC1SbdOeDwW5YSMdSUUSSxF/17EytNmkaMaZkWiBtAiohdaVjw
X-Gm-Gg: AZFdTZcu/TU8RGZkmR23popv4hAvQ0oKvatG29GesRG2eg02JeTgpCR9h7fiYqgn4C5
	1Ul98PrC6AbpVPoIF6ZcCpFy6vzqvK2KFE5XymrjGH4UJoLFEQNKlhxM7Up/1K8nTJYUt3CC6Ck
	M2TwTAdsDoWIjDosa2eS1n1iTHlXj9ddF/3KgDk61Z83tLWTM09EgGtXI81fS2S+cuhmk4SnGxL
	wYfBGkivTzrtwhU7dAlrQpber/QBPTiVCSuiZ/Z+TVLTKjXQONC569jBpIS58OEWPlfLnc0Qjkn
	zudVCyb3mG30R4V3RibvyE0bi9l/b+0eUobQO3gjVKpqJkXILfaM3nVfM1mcY3rnFqsHjNSdOJx
	dnMASlOy3yVEYfWrja+g8K9c0aOwwl6EcAqlCmxt9tJpIF5A7Ttm4ImwxZZutBqCcJ4POWAFOV4
	nydMKDBnedJqLgr0+pRFveW7xUG/cqykN9Fz9sBOhDYZma6fOpjfqiNvRJ6/GwHSpXkUc8CFE74
	Q17dk+HtRqA7OuuHS1vpB6+BlD/Q7Ef9xq0kQfTjTLDajc7MDWFC6sNVsfELtIUZHGbR21p+/YL
	qs9NQ4iqqPMefdcnTfLTRaHJXhpQqRJzj7ul+3IKyVYQyhr3reNj2lLKtrrdc9G34A/+w9HJ6pZ
	KJ24tL8H8MeCKHQui+1dic4c=
X-Received: by 2002:a05:7301:da10:b0:386:6685:1492 with SMTP id 5a478bee46e88-389f48c11f5mr2905352eec.12.1797126558588;
        Sat, 12 Dec 2026 17:49:18 -0800 (PST)
Received: from DELL.taile6251f.ts.net ([61.39.199.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d1csm13270784eec.1.2026.12.12.17.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:49:18 -0800 (PST)
From: Beomseok Kim <dilddream31@gmail.com>
To: mic@digikod.net,
	edumazet@kernel.org
Cc: Beomseok Kim <dilddream31@gmail.com>,
	Matthieu Buffet <matthieu@buffet.re>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v1 1/2] landlock: Add socket_autobind LSM hook to fix UDP autobind race
Date: Sun, 13 Dec 2026 10:48:09 +0900
Message-ID: <20261213014811.637568-2-dilddream31@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213014811.637568-1-dilddream31@gmail.com>
References: <20261213014811.637568-1-dilddream31@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Landlock checks the right to bind an ephemeral local port (an implicit
bind(0)) for UDP sockets from its socket_connect and socket_sendmsg
hooks, by reading inet_num and, if it is still 0, requiring
LANDLOCK_ACCESS_NET_BIND_UDP on port 0.

This prediction is racy.  The permission check and the actual autobind
are not atomic: connect(AF_UNSPEC) is always allowed as a disconnect and,
on a socket whose local port was itself autobound (and therefore not
pinned by SOCK_BINDPORT_LOCK), __udp_disconnect() unhashes the socket and
clears inet_num.  A second task sharing the socket can therefore:

  1. let Landlock observe a non-zero inet_num at sendmsg time and skip the
     BIND_UDP check,
  2. clear the port with connect(AF_UNSPEC),
  3. so the send path then autobinds a fresh ephemeral port with no
     Landlock check at all,

bypassing a policy that does not allow binding to port 0.  The prediction
also misses the inet_splice_eof() path, which autobinds without ever
calling the socket_sendmsg hook.

Fix this the way it should be done: add a socket_autobind LSM hook and
call it from inet_autobind(), under the socket lock, immediately before
->get_port().  The permission check is then atomic with the bind and
covers every autobind path (sendmsg, connect to a remote peer, and
splice).  inet_autobind()'s callers are updated to propagate the hook's
error (e.g. -EACCES) instead of collapsing it to -EAGAIN, so that a denied
autobind keeps reporting -EACCES as the socket_sendmsg and socket_connect
hooks did before; -EAGAIN stays reserved for an actual port allocation
failure.

Landlock implements the new hook and drops the now-redundant (and racy)
autobind prediction from its socket_connect and socket_sendmsg hooks.
current_check_access_socket() is reworked to take a struct sock *, which
is what every call site, including the new hook, actually needs.

Suggested-by: Eric Dumazet <edumazet@kernel.org>
Fixes: e61247a2e694 ("landlock: Add UDP send+connect access control")
Signed-off-by: Beomseok Kim <dilddream31@gmail.com>
---
Cc: Matthieu Buffet <matthieu@buffet.re>
Cc: Günther Noack <gnoack@google.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: James Morris <jmorris@namei.org>
Cc: Serge E. Hallyn <serge@hallyn.com>
Cc: David S. Miller <davem@davemloft.net>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org
 include/linux/lsm_hook_defs.h |  1 +
 include/linux/security.h      |  6 ++++
 net/ipv4/af_inet.c            | 38 ++++++++++++++++-----
 security/landlock/net.c       | 62 ++++++++++++-----------------------
 security/security.c           | 15 +++++++++
 5 files changed, 73 insertions(+), 49 deletions(-)

diff --git a/include/linux/lsm_hook_defs.h b/include/linux/lsm_hook_defs.h
index 87d9d06..5ea3724 100644
--- a/include/linux/lsm_hook_defs.h
+++ b/include/linux/lsm_hook_defs.h
@@ -343,6 +343,7 @@ LSM_HOOK(int, 0, socket_bind, struct socket *sock, struct sockaddr *address,
 	 int addrlen)
 LSM_HOOK(int, 0, socket_connect, struct socket *sock, struct sockaddr *address,
 	 int addrlen)
+LSM_HOOK(int, 0, socket_autobind, struct sock *sk)
 LSM_HOOK(int, 0, socket_listen, struct socket *sock, int backlog)
 LSM_HOOK(int, 0, socket_accept, struct socket *sock, struct socket *newsock)
 LSM_HOOK(int, 0, socket_sendmsg, struct socket *sock, struct msghdr *msg,
diff --git a/include/linux/security.h b/include/linux/security.h
index 40831fa..547f11e 100644
--- a/include/linux/security.h
+++ b/include/linux/security.h
@@ -1701,6 +1701,7 @@ int security_socket_post_create(struct socket *sock, int family,
 int security_socket_socketpair(struct socket *socka, struct socket *sockb);
 int security_socket_bind(struct socket *sock, struct sockaddr *address, int addrlen);
 int security_socket_connect(struct socket *sock, struct sockaddr *address, int addrlen);
+int security_socket_autobind(struct sock *sk);
 int security_socket_listen(struct socket *sock, int backlog);
 int security_socket_accept(struct socket *sock, struct socket *newsock);
 int security_socket_sendmsg(struct socket *sock, struct msghdr *msg, int size);
@@ -1800,6 +1801,11 @@ static inline int security_socket_connect(struct socket *sock,
 	return 0;
 }
 
+static inline int security_socket_autobind(struct sock *sk)
+{
+	return 0;
+}
+
 static inline int security_socket_listen(struct socket *sock, int backlog)
 {
 	return 0;
diff --git a/net/ipv4/af_inet.c b/net/ipv4/af_inet.c
index 5d03a91..6946a08 100644
--- a/net/ipv4/af_inet.c
+++ b/net/ipv4/af_inet.c
@@ -76,6 +76,7 @@
 #include <linux/sockios.h>
 #include <linux/net.h>
 #include <linux/capability.h>
+#include <linux/security.h>
 #include <linux/fcntl.h>
 #include <linux/mm.h>
 #include <linux/interrupt.h>
@@ -181,10 +182,21 @@ EXPORT_SYMBOL(inet_sock_destruct);
 static int inet_autobind(struct sock *sk)
 {
 	struct inet_sock *inet;
+	int err;
+
 	/* We may need to bind the socket. */
 	lock_sock(sk);
 	inet = inet_sk(sk);
 	if (!inet->inet_num) {
+		/*
+		 * Checked under the socket lock, atomically with the
+		 * ->get_port() allocation below.
+		 */
+		err = security_socket_autobind(sk);
+		if (err) {
+			release_sock(sk);
+			return err;
+		}
 		if (sk->sk_prot->get_port(sk, 0)) {
 			release_sock(sk);
 			return -EAGAIN;
@@ -594,8 +606,12 @@ int inet_dgram_connect(struct socket *sock, struct sockaddr_unsized *uaddr,
 			return err;
 	}
 
-	if (data_race(!inet_sk(sk)->inet_num) && inet_autobind(sk))
-		return -EAGAIN;
+	/* Lockless peek; inet_autobind() rechecks inet_num under the lock. */
+	if (data_race(!inet_sk(sk)->inet_num)) {
+		err = inet_autobind(sk);
+		if (err)
+			return err;
+	}
 	return prot->connect(sk, uaddr, addr_len);
 }
 EXPORT_SYMBOL(inet_dgram_connect);
@@ -844,12 +860,16 @@ EXPORT_SYMBOL(inet_getname);
 
 int inet_send_prepare(struct sock *sk)
 {
+	int err;
+
 	sock_rps_record_flow(sk);
 
-	/* We may need to bind the socket. */
-	if (data_race(!inet_sk(sk)->inet_num) && !sk->sk_prot->no_autobind &&
-	    inet_autobind(sk))
-		return -EAGAIN;
+	/* Lockless peek; inet_autobind() rechecks inet_num under the lock. */
+	if (data_race(!inet_sk(sk)->inet_num) && !sk->sk_prot->no_autobind) {
+		err = inet_autobind(sk);
+		if (err)
+			return err;
+	}
 
 	return 0;
 }
@@ -858,9 +878,11 @@ int inet_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 {
 	struct sock *sk = sock->sk;
 	const struct proto *prot;
+	int err;
 
-	if (unlikely(inet_send_prepare(sk)))
-		return -EAGAIN;
+	err = inet_send_prepare(sk);
+	if (unlikely(err))
+		return err;
 
 	prot = READ_ONCE(sk->sk_prot);
 	return INDIRECT_CALL_2(prot->sendmsg, tcp_sendmsg, udp_sendmsg,
diff --git a/security/landlock/net.c b/security/landlock/net.c
index 8fd73cf..6df531a 100644
--- a/security/landlock/net.c
+++ b/security/landlock/net.c
@@ -70,7 +70,7 @@ static bool unmask_layers_net(const struct landlock_domain *const domain,
 	return ret;
 }
 
-static int current_check_access_socket(struct socket *const sock,
+static int current_check_access_socket(struct sock *const sk,
 				       struct sockaddr *const address,
 				       const int addrlen,
 				       access_mask_t access_request,
@@ -100,7 +100,7 @@ static int current_check_access_socket(struct socket *const sock,
 	 * The socket is not locked, so sk_family can change concurrently due to
 	 * e.g. setsockopt(IPV6_ADDRFORM).
 	 */
-	sock_family = READ_ONCE(sock->sk->sk_family);
+	sock_family = READ_ONCE(sk->sk_family);
 
 	switch (address->sa_family) {
 	case AF_UNSPEC:
@@ -132,7 +132,7 @@ static int current_check_access_socket(struct socket *const sock,
 				 * which would then treat AF_UNSPEC as AF_INET.
 				 */
 				audit_net.family = AF_UNSPEC;
-				audit_net.sk = sock->sk;
+				audit_net.sk = sk;
 				landlock_init_layer_masks(
 					subject->domain, access_request,
 					&layer_masks, LANDLOCK_KEY_NET_PORT);
@@ -286,7 +286,7 @@ static int current_check_access_socket(struct socket *const sock,
 		return 0;
 
 	audit_net.family = address->sa_family;
-	audit_net.sk = sock->sk;
+	audit_net.sk = sk;
 	landlock_log_denial(
 		subject, &(struct landlock_request){
 				 .type = LANDLOCK_REQUEST_NET_ACCESS,
@@ -306,41 +306,32 @@ static int current_check_access_socket(struct socket *const sock,
 	return -EACCES;
 }
 
-static int current_check_autobind_udp_socket(struct socket *const sock)
+/*
+ * A UDP autobind allocates an ephemeral local port, which is equivalent to an
+ * explicit bind() to port 0 and must be denied unless the domain allows
+ * %LANDLOCK_ACCESS_NET_BIND_UDP on port 0.
+ */
+static int hook_socket_autobind(struct sock *const sk)
 {
 	const struct access_masks bind_udp = {
 		.net = LANDLOCK_ACCESS_NET_BIND_UDP,
 	};
 	struct sockaddr_storage port0 = {};
-	unsigned short num;
-	bool slow;
 
-	/* Quick return for non-Landlocked tasks. */
-	if (!landlock_get_applicable_subject(current_cred(), bind_udp, NULL))
+	if (!sk_is_udp(sk))
 		return 0;
 
-	/*
-	 * On UDP sockets, if a local port has not already been bound, calling
-	 * connect() or sending a first datagram has the side effect of
-	 * autobinding an ephemeral port: we also have to check that the process
-	 * would have had the right to bind(0) explicitly.  Hold the socket lock
-	 * around the inet_num read to exclude udp_lib_get_port()'s transient
-	 * inet_num = snum write that is reverted to 0 on a failing reuseport
-	 * bind.
-	 */
-	slow = lock_sock_fast(sock->sk);
-	num = inet_sk(sock->sk)->inet_num;
-	unlock_sock_fast(sock->sk, slow);
-	if (num != 0)
+	/* Quick return for non-Landlocked tasks. */
+	if (!landlock_get_applicable_subject(current_cred(), bind_udp, NULL))
 		return 0;
 
 	/*
 	 * Construct a struct sockaddr* with port 0 to pretend the process tried
 	 * to bind() on that address.
 	 */
-	port0.ss_family = READ_ONCE(sock->sk->sk_family);
+	port0.ss_family = sk->sk_family;
 
-	return current_check_access_socket(sock, (struct sockaddr *)&port0,
+	return current_check_access_socket(sk, (struct sockaddr *)&port0,
 					   sizeof(port0), bind_udp.net, false);
 }
 
@@ -356,7 +347,7 @@ static int hook_socket_bind(struct socket *const sock,
 	else
 		return 0;
 
-	return current_check_access_socket(sock, address, addrlen,
+	return current_check_access_socket(sock->sk, address, addrlen,
 					   access_request, false);
 }
 
@@ -374,18 +365,9 @@ static int hook_socket_connect(struct socket *const sock,
 	else
 		return 0;
 
-	ret = current_check_access_socket(sock, address, addrlen,
+	ret = current_check_access_socket(sock->sk, address, addrlen,
 					  access_request, true);
 
-	/*
-	 * connect()ing to an AF_UNSPEC address does not trigger an autobind and
-	 * should never be restricted.
-	 */
-	if (ret == 0 && sk_is_udp(sock->sk) &&
-	    addrlen >= offsetofend(typeof(*address), sa_family) &&
-	    address->sa_family != AF_UNSPEC)
-		ret = current_check_autobind_udp_socket(sock);
-
 	return ret;
 }
 
@@ -399,8 +381,8 @@ static int hook_socket_sendmsg(struct socket *const sock,
 
 	if ((msg->msg_flags & MSG_FASTOPEN) && address && sk_is_tcp(sock->sk)) {
 		ret = current_check_access_socket(
-			sock, address, addrlen, LANDLOCK_ACCESS_NET_CONNECT_TCP,
-			true);
+			sock->sk, address, addrlen,
+			LANDLOCK_ACCESS_NET_CONNECT_TCP, true);
 		if (ret != 0)
 			return ret;
 	}
@@ -411,18 +393,16 @@ static int hook_socket_sendmsg(struct socket *const sock,
 		return 0;
 
 	if (address != NULL)
-		ret = current_check_access_socket(sock, address, addrlen,
+		ret = current_check_access_socket(sock->sk, address, addrlen,
 						  access_request, false);
 
-	if (ret == 0)
-		ret = current_check_autobind_udp_socket(sock);
-
 	return ret;
 }
 
 static struct security_hook_list landlock_hooks[] __ro_after_init = {
 	LSM_HOOK_INIT(socket_bind, hook_socket_bind),
 	LSM_HOOK_INIT(socket_connect, hook_socket_connect),
+	LSM_HOOK_INIT(socket_autobind, hook_socket_autobind),
 	LSM_HOOK_INIT(socket_sendmsg, hook_socket_sendmsg),
 };
 
diff --git a/security/security.c b/security/security.c
index c50f833..681f1d8 100644
--- a/security/security.c
+++ b/security/security.c
@@ -4355,6 +4355,21 @@ int security_socket_connect(struct socket *sock,
 	return call_int_hook(socket_connect, sock, address, addrlen);
 }
 
+/**
+ * security_socket_autobind() - Check if an implicit local bind is allowed
+ * @sk: sock
+ *
+ * Check permission before the network stack implicitly binds @sk to a local
+ * (ephemeral) port as a side effect of a send, connect or splice on an
+ * as-yet unbound socket.
+ *
+ * Return: Returns 0 if permission is granted.
+ */
+int security_socket_autobind(struct sock *sk)
+{
+	return call_int_hook(socket_autobind, sk);
+}
+
 /**
  * security_socket_listen() - Check if a socket is allowed to listen
  * @sock: socket
-- 
2.56.1

