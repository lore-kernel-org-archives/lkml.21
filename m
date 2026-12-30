Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798605577;
	b=04OsbDYIPZA5DjnMCIGtSEjeINv2fr4qgRO8ul59hWji41YbVsGvPsnCfONtRHka8t5R
	 7b7Ar0QAxepYtQkhw+WUxUI+h6vqv0Xt8sV+4l2VqnNDHBQoqa48kLm9RWjP2UaW9yyep
	 WQn0QYMg0FyMSp5Jb7LV0uRDyvipZ8gyDPE5dj0ebzY6JdD+amR6jqqCnzu+ue0419vSo
	 LtI5DZ7XipavXy1zvU9xF1zSfzCN5a9hVU8GBnLERMYhX99yjn6QDNnCr7N6aG3LQlPjS
	 Ja5+5EULcpD9Pq/yPrDihcjHMlAfKBuTLxLVDw/3SuDhZSA30OiXbISMlFqNdSaBaVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798605577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pzqUAwoCvjvCW8wT2toVPdsrtgS5VDqGG/F0fboRK78=;
	b=NhUjA9elU7VpUAoOH/orOb7j9F3G0by4hDPLEoI8LhXuJY13av8Oe//HmI84doT62GdN
	 k/Tr5JQGrWvjO00UGX9RXjSQU6q+JlZa29Du5b0319GHCRPkZYV43pt499/IKOdmYqYkg
	 6tlM7qklqPcapS1oGCnRL44XghzwOiGr0BmN/0MdIPRmZ0D9OLB9oAFPAT+Ec/x805jO/
	 C5ZAFEjFMvpvU7g+0EJIHQi9E/8sGl+8xPckhXEIuPL+jRb1De5rFBt3kJ553m36cbFbq
	 +5vpg/4V/3UyDCKczImRtbtWNWznjU5A/xiDP8TMN4YBITnCqTztdpTQvA8bfTrGI7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6s5+kDa;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1D4606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F1D4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6s5+kDa
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso4494165b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798605576; x=1799210376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pzqUAwoCvjvCW8wT2toVPdsrtgS5VDqGG/F0fboRK78=;
        b=M6s5+kDaLh6zgfGiAQlm898ofwB8TCarcRGhVseeSpA8TA59JdKQ0R17OBsxSPxst9
         cMT/+7dGgsCDczPScrneiSINPdrih2Jn04iFT0zBtWLlf/cxjkW7kuOoAnY15hplZR+Y
         VsS8zsYXFEp4ObrihtRw7TIQ0vwiLa6UYJVHuL/LobcURESX4GYS7PENu7PKbhsVHsqW
         Qw9LZZnEKhPJ1BFKbd/t40g+rr7hHN/1zNGJy6JuTFJXqkWITMuQe37GFW1B95EVgQRF
         fhlhkPMLbnicxbRATM0bGGT5zO8nUuQPA73EZAgf9IzG7ByLznfqhT68dCyaPymSbZL0
         JJhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798605576; x=1799210376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pzqUAwoCvjvCW8wT2toVPdsrtgS5VDqGG/F0fboRK78=;
        b=WtI2C1UHg+b56rBUFtJXclQRKtDxvc4sGPnf1Tvi8t4/1Ys4S6729SakOqh7s8WkX4
         NqsUISTRHhm8C9Sdb6v5dBz+PJVm9hIqaCodqmzRRAP07Laxc9iufPq3ag/vlGxjohTD
         ksRi0rcbNakcgbuFpQqMgZGhq37VYLGy+b0vA9Q7ND36UUe0PIf8yEY50oi/p+KIlL33
         N15XPEt1uUBn2Gf3iNAStzpk9QPlqWtrh+xk5PdqiVSvroY7rjspSQWOfGmLJ6Ojv21s
         aER3ATh9BJ8Z81mBe+0jrx6gkbZ8JOA9ZTGhNg2glKrm5j9XsBx8EOXogQ+iP5zxJkqD
         YlzQ==
X-Forwarded-Encrypted: i=1; AL+hErGzx24Ii3nOVhKS+a3Pv0aOqVdReuuAUxR2qD9XGQWMiEbO0cEoZ8ENOmDzKtKX+FJ2+utxnLZwBIkLOaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSDjcdn8EXBZIDDuTMkCv6XhNbfLNZCLGuW5eoCozBVMLnKaRO
	rc/IhxW/oK3VeFfiB71JsI/ryDIfxx0OxGTvBTpq4ANOcOh0MfaCKuy7
X-Gm-Gg: AZFdTZdKDgn2CnvHFTs8HE18zMzo39DKstW5ecA+4lXMUXN+S44eR28BFWiXWUseP5z
	ABuvMG35YgmL/Fn4MqkYqU1XIlqCRI0eFIZpVxMBLCyfOGUpB22d0Kw8wXcHP4+Lm2A0GUQD/AR
	VMjBs/63b1EcLLc9tQJvFV7p3rvmR3cn1vQ1uevrwAoNRiTBXcqbnXiAuPIGOHG32AkBNVWkwlE
	Tq4d/P6Vl1Sf5aIe1Q8ThPvS3dBEdgWBBx9xv2VudCgSHEx6yTvPd7FkuKfTVoen/qd7gLFFDPQ
	IBool2HkyFzeaNZaD6ni72W8i84mKvk7q9kOGlEaptKdqJhUTipud0ipiGVldte9m3Is5LaPfEQ
	Vq6Tcf/AaGHl5UHVt3W2fa/OIzLIP5b2EOf0/Opsy8zcuyoDnHTuBmQwZoy5ZVu8e2bPggy7x5p
	i0PqyJD6o8vGLLedVVMUzjZdxokKcTwEzyrmnVyOPzy82ZH+8rXxvY1aS1dGMw/lO778sZjTFpP
	skleG60VbC7M9JogJI/qrqCp6IlgIOjMnA+s3zKV+Lal5I0EqDMolbS8u3wh2bV+CwRAmwIoMNt
	7YZyPpk4WRzznPeVVgkDJ5ecJ17ZyJSauLUfQYRNKARjob7p/v8Csbk2ftsJmwAskxRu5RiOgLE
	BeeCHlkiAMfeqK43Dd1puXu+81dKT++iYpieXnkIQmVSgWki4yEeBcvVSZ2SkRKUtHU4hTkdE61
	3FFo2ljiWQ8bJSjj8EKTPQl1EwaTULgEeJ65nS1jdcXIV+IWTrl9yFnVGMkKAdx+KED5jhcrz3g
	VdIYxWFeez6si2UGpVk58BfwRCebD8=
X-Received: by 2002:a05:6a00:4107:b0:8a0:3ed7:939f with SMTP id d2e1a72fcca58-8f274dd2edbmr19058798b3a.30.1798605575907;
        Tue, 29 Dec 2026 20:39:35 -0800 (PST)
Received: from desktop-ukjw9at.dns (ec2-52-220-177-19.ap-southeast-1.compute.amazonaws.com. [52.220.177.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm23654944b3a.12.2026.12.29.20.39.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:39:35 -0800 (PST)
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
Subject: [PATCH net v2 1/2] tcp: generalize kcm_attached flag to disallow TCP ULPs
Date: Wed, 30 Dec 2026 12:39:20 +0800
Message-ID: <20261230043921.479-2-luob87709@gmail.com>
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

Commit 746dbdc5fa60 ("kcm: reject TLS on attached TCP sockets") added a
KCM-specific kcm_attached boolean to struct tcp_sock and checked it in
tls_init() so kTLS could not be stacked onto a TCP socket attached to KCM.

Other non-ULP TCP socket owners such as ovpn face the same mutual-exclusion
problem with TCP ULPs.  In addition, checking the flag inside tls_init()
runs after __tcp_set_ulp() clears SOCK_SUPPORT_ZC and after tls_init()
calls tls_build_proto(sk) on the socket's current sk_prot.

Generalize kcm_attached into an unconditional tcp_sk(sk)->no_ulp flag
protected by the socket lock, drop the tcp_kcm_attached() helper and its
tls_init() check, and enforce no_ulp directly in __tcp_set_ulp() with
-EBUSY before invoking ulp_ops->init().  Update KCM to set and clear
no_ulp on attach and detach.  This also extends KCM's exclusion to all
TCP ULPs, which are already mutually exclusive with KCM.

Suggested-by: Ralf Lici <ralf@mandelbit.com>
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 include/linux/tcp.h | 4 +---
 include/net/tcp.h   | 9 ---------
 net/ipv4/tcp_ulp.c  | 4 ++++
 net/kcm/kcmsock.c   | 4 ++--
 net/tls/tls_main.c  | 3 ---
 5 files changed, 7 insertions(+), 17 deletions(-)

diff --git a/include/linux/tcp.h b/include/linux/tcp.h
index 3d6eb6c..e7be3e4 100644
--- a/include/linux/tcp.h
+++ b/include/linux/tcp.h
@@ -517,9 +517,7 @@ struct tcp_sock {
 #if IS_ENABLED(CONFIG_MPTCP)
 	bool	is_mptcp;
 #endif
-#if IS_ENABLED(CONFIG_AF_KCM)
-	bool	kcm_attached;
-#endif
+	bool	no_ulp;		/* Disallow TCP ULPs on this socket */
 #if IS_ENABLED(CONFIG_SMC)
 	bool	syn_smc;	/* SYN includes SMC */
 	bool	(*smc_hs_congested)(const struct sock *sk);
diff --git a/include/net/tcp.h b/include/net/tcp.h
index fcaf800..515c06b 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -2913,15 +2913,6 @@ void tcp_cleanup_ulp(struct sock *sk);
 void tcp_update_ulp(struct sock *sk, struct proto *p,
 		    void (*write_space)(struct sock *sk));
 
-static inline bool tcp_kcm_attached(const struct sock *sk)
-{
-#if IS_ENABLED(CONFIG_AF_KCM)
-	return tcp_sk(sk)->kcm_attached;
-#else
-	return false;
-#endif
-}
-
 #define MODULE_ALIAS_TCP_ULP(name)				\
 	MODULE_INFO(alias, name);		\
 	MODULE_INFO(alias, "tcp-ulp-" name)
diff --git a/net/ipv4/tcp_ulp.c b/net/ipv4/tcp_ulp.c
index b58045d..feaa5ca 100644
--- a/net/ipv4/tcp_ulp.c
+++ b/net/ipv4/tcp_ulp.c
@@ -136,6 +136,10 @@ static int __tcp_set_ulp(struct sock *sk, const struct tcp_ulp_ops *ulp_ops)
 	if (icsk->icsk_ulp_ops)
 		goto out_err;
 
+	err = -EBUSY;
+	if (tcp_sk(sk)->no_ulp)
+		goto out_err;
+
 	err = -EINVAL;
 	if (sk_has_decrypt_user(sk))
 		goto out_err;
diff --git a/net/kcm/kcmsock.c b/net/kcm/kcmsock.c
index ca78981..4f0fb79 100644
--- a/net/kcm/kcmsock.c
+++ b/net/kcm/kcmsock.c
@@ -1313,7 +1313,7 @@ static int kcm_attach(struct socket *sock, struct socket *csock,
 	psock->save_write_space = csk->sk_write_space;
 	psock->save_state_change = csk->sk_state_change;
 	csk->sk_user_data = psock;
-	tcp_sk(csk)->kcm_attached = true;
+	tcp_sk(csk)->no_ulp = true;
 	WRITE_ONCE(csk->sk_data_ready, psock_data_ready);
 	WRITE_ONCE(csk->sk_write_space, psock_write_space);
 	csk->sk_state_change = psock_state_change;
@@ -1395,7 +1395,7 @@ static void kcm_unattach(struct kcm_psock *psock)
 	WRITE_ONCE(csk->sk_write_space, psock->save_write_space);
 	csk->sk_state_change = psock->save_state_change;
 	strp_stop(&psock->strp);
-	tcp_sk(csk)->kcm_attached = false;
+	tcp_sk(csk)->no_ulp = false;
 
 	if (WARN_ON(psock->rx_kcm)) {
 		write_unlock_bh(&csk->sk_callback_lock);
diff --git a/net/tls/tls_main.c b/net/tls/tls_main.c
index 002cc56..f1aafa9 100644
--- a/net/tls/tls_main.c
+++ b/net/tls/tls_main.c
@@ -1060,9 +1060,6 @@ static int tls_init(struct sock *sk)
 	if (sk->sk_state != TCP_ESTABLISHED)
 		return -ENOTCONN;
 
-	if (tcp_kcm_attached(sk))
-		return -EBUSY;
-
 	/* allocate tls context */
 	write_lock_bh(&sk->sk_callback_lock);
 	ctx = tls_ctx_create(sk);
-- 
2.43.0

