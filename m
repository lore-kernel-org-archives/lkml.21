Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628494;
	b=v+C9cLU/Uh2dexCbPPek+DqYQtphTV/rxbVOspFeskw8HylOnh8fvFFeD/EaTvW2UUqR
	 4awjaNFqHXZdZhu4p3vk4/LQ/HxMmwE+xvS1rwATRyxDhzsAo4jd7nK9zPXVUAml173mH
	 lVtp+q01OTZwDvmrS7h9f7V+/ngvGfnrHVeUZRxO/VDk5Wok3RjuCljZFi2GFOvvUlkIl
	 cjlFgDLCA9WF9yO2uUBDDrFqnBWdLZtmSv3o12OVLxm1wHckpZigpYErVLsz21bjaIgv9
	 hzX5PKuIexTY1uPeKCe0Xu4EJJhbPiIt++Lp5WHgvn2QkEPY3dO9XNRhp/bj1UbmhXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0AW015VPgNaA4NsHVeaCCcWTxehdFcTK3sQIdiXlafc=;
	b=DlRImanK1C/T1x7PgO0vll0VZxAGLj4/uA7XeoskKvbhgi7Q6TiKZwDrmBikPUK13WKZ
	 F6XxzUg/Vpuqd05b4WpfjY76Rfs6b6zQ1mvJS8dFxFCUBlJqHjVdiX/BmY/TSZpfMyRUE
	 ugALEKU2lfFqOeZz6eh0gxTN1PWQwoCm1B/Qivp1oSgNSqABjoccfEPGTgJbCIzbVD3v6
	 qLHGPA+2v+5y0ehlI0LdMDlUB6gpP5NUq9kiE0gG7H4xoIyKi6vdDYXxJiSFyl1ZIwlRM
	 4Y0iEjXt95pZqaokWI0wLuXqPoXXmSoH92PdZ4sbSK5c9zEGGrGmFgprykHtSBChjmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awtPLG48;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA464606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA464606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awtPLG48
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so21061195e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797628492; x=1798233292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0AW015VPgNaA4NsHVeaCCcWTxehdFcTK3sQIdiXlafc=;
        b=awtPLG48L6KeXH7JiAAQ+soZHz6kECyg7UDASxFJGES2gnTfyPSQivax7j1EJepTHR
         2oxT7BcRfiNt9n9yARtfWicW2xZZEoNvc7k2vDTydUbLr8XKSUaRD4aF6MdCaSx8pvcU
         BmKKEMitZdBkIBd4NbfR0QtneZnmRmqP4APonwTNzGySnDBlyOqyCs3POAQ7rMBfAEZv
         tN5wxYJCDFckUTHCY54Muc0tSIrGirnQFwVIe/Y1nmXPGJn7kkjuzVTbDPELf5fsYbpD
         5o4N2AIjVnVuTzB6mp7fd5j3bidpXp+LtgRL3cTR5O1FRiqvFxrm6UgGsGePnHynTxts
         PDgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628492; x=1798233292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0AW015VPgNaA4NsHVeaCCcWTxehdFcTK3sQIdiXlafc=;
        b=UGQF1CfVrJuBimA1oL5A8KgV8Njp6egdnLy5ZOY6T3zA+bUJuxyLDGeFGi+zmWFQTB
         Ni5kSzt2mDbLtgatyb8+Q1V4OCB8s6LLmqHn/3WEUH2v+teDaRgSyDkroessx8cP/GHU
         DVXlVTkMIteD/ZO8NY+95JPx7m7M2IX8K8VATqmRjNL09D5xLzH1Kpvj+ehOChVF+yKS
         8ky0erg0uwaq7bBIPBYxAK9/BFIOt5ah0dkkYLuRZEs2RKrC+cLYGC9Es+0UTbkX/bv9
         sgpd8dC699sHLoaMz5ViLkauitRvFKHbzkzl2LLIPfbGOUdWG5pQ02xUn1y7XnAbWzcJ
         ADlQ==
X-Forwarded-Encrypted: i=1; AL+hErEKbBPJ2fv72hOJV6L6P/JTYobLYB7cjXUA1iWQWSVvxGdrhnnjFiG/+cDmmdo4m2iaxiy73iH+zbSO1YA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoIpJM5mNroGubS506i4ChtBFtRi2dot5ZFOQZ1CA9kYF5vvYT
	RwsqqCVh0i9g+vIjolAg8pCIpNN1sThh+IwyqjyVamOgvNsjOzF44n0=
X-Gm-Gg: AZFdTZdVbUFmRbnu/Qst5hRgVvL/v2e+4h/WEm0U/vkOhUIfFC9jyfA6SBGfFw00MIe
	T2E7hfbwiwW98LYsjj2AYrZU2fa3o8l16kwhFa2aEkYkVuzitYU9cEerbf3UtK8DWr10MfaAbUK
	x808izqnpgo62VmEq5r4WMcBCCUzr4ftJPwTeWhsYFqoEXS524TW7+N1mkCkx9R4unHo54BUTKC
	t9+bN7Mp7fwWJUIYyeKTDeRv6p/B9AVFKQOQemvlmvEND+kLEqEjOlI1WYzAbXuKAaL0P5mNepG
	5iGOtVlv3tVUjdnOCanLZBLS/fiMsyOk4e9Qahnu8m+6E/RucH/NCqpaSyxoA+vCuX0uGwmFMIT
	5jl1a3wLqLG5fJ+15qvSDgKntjbVl+LuQa9iwQ8NeMa7JSjtccCeBhfoeWFcgoLomnC1+Om5sC5
	Ze31OW4TtCTxQmlDpUYuvmZvc1cB+BclRZIw1jDICxTs6P/LGVf7LQITuRhWi2A8Gft3MTjHLVb
	03nZsDXUF+1pWVC1IPeC86tRWsgPm56zuNHkni1Typ+GbKnitgKeQGbZtxaTTRsASQyzXj9WmfP
	EsfRIQMj7dcms0PMnDkB+mIylOSPHZCvQfH17Y5i5Da8wuOW644ubYefzw==
X-Received: by 2002:a05:600c:871a:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bd9e0a5ed6mr123663785e9.9.1797628492016;
        Fri, 18 Dec 2026 13:14:52 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm13550916f8f.55.2026.12.18.13.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:14:51 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	Eric Dumazet <edumazet@google.com>,
	Christian Brauner <brauner@kernel.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 nf 3/5] netfilter: nfnetlink_log: pin file with get_file_active before reading f_cred
Date: Fri, 18 Dec 2026 21:14:39 +0000
Message-ID: <20261218211441.2833814-4-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218211441.2833814-1-tristmd@gmail.com>
References: <20261218211441.2833814-1-tristmd@gmail.com>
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

From: Tristan Madani <tristan@talencesecurity.com>

__build_packet_message() reads sk->sk_socket->file->f_cred without
holding a reference to the file. Since the file slab uses
SLAB_TYPESAFE_BY_RCU, a concurrent close() may free and recycle the
file object, causing stale credential data to be read through f_cred.

Pin the file with get_file_active() before accessing its credentials
and release with fput() afterwards.

Found by manual code inspection; not triggered at runtime.

Fixes: b297aaefc648b ("netfilter: nfnetlink_log: no longer acquire sk_callback_lock")
Cc: stable@vger.kernel.org
Acked-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 net/netfilter/nfnetlink_log.c | 35 +++++++++++++++++------------------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/net/netfilter/nfnetlink_log.c b/net/netfilter/nfnetlink_log.c
index d923f2cb13980..d4fe9a12088f4 100644
--- a/net/netfilter/nfnetlink_log.c
+++ b/net/netfilter/nfnetlink_log.c
@@ -28,6 +28,7 @@
 #include <linux/spinlock.h>
 #include <linux/sysctl.h>
 #include <linux/proc_fs.h>
+#include <linux/fs.h>
 #include <linux/security.h>
 #include <linux/list.h>
 #include <linux/slab.h>
@@ -632,25 +633,23 @@ __build_packet_message(struct nfnl_log_net *log,
 	/* UID */
 	sk = skb->sk;
 	if (sk && sk_fullsock(sk)) {
-		const struct socket *sock;
-		const struct file *file;
-
-		/* The sk pointer remains valid as long as the skb is.
-		 * The sk_socket and file pointer may become NULL
-		 * if the socket is closed.
-		 * Both structures (including file->cred) are RCU freed
-		 * which means they can be accessed within a RCU read section.
-		 */
+		struct socket *sock;
+		struct file *file;
+
 		sock = READ_ONCE(sk->sk_socket);
-		file = sock ? READ_ONCE(sock->file) : NULL;
-		if (file) {
-			const struct cred *cred = file->f_cred;
-			struct user_namespace *user_ns = inst->peer_user_ns;
-			__be32 uid = htonl(from_kuid_munged(user_ns, cred->fsuid));
-			__be32 gid = htonl(from_kgid_munged(user_ns, cred->fsgid));
-			if (nla_put_be32(inst->skb, NFULA_UID, uid) ||
-			    nla_put_be32(inst->skb, NFULA_GID, gid))
-				goto nla_put_failure;
+		if (sock) {
+			file = get_file_active(&sock->file);
+			if (file) {
+				const struct cred *cred = file->f_cred;
+				struct user_namespace *user_ns = inst->peer_user_ns;
+				__be32 uid = htonl(from_kuid_munged(user_ns, cred->fsuid));
+				__be32 gid = htonl(from_kgid_munged(user_ns, cred->fsgid));
+
+				fput(file);
+				if (nla_put_be32(inst->skb, NFULA_UID, uid) ||
+				    nla_put_be32(inst->skb, NFULA_GID, gid))
+					goto nla_put_failure;
+			}
 		}
 	}
 
-- 
2.47.3

