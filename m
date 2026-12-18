Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628493;
	b=ybdI8d2sqtefvdptziR1blDIsqa44EM2xbOFnadZkS8OOfxsQRsRGI91vcGqQI3lZPy3
	 Ff1xIYh/kXjISgx9M7ZJ7QheD25LMw7s00SUhgbpH6EmcE82uMzXgKtBQKgk9FTQaDnkH
	 g4uEytqJPwR/nXJr/pSEJGlucvTiT1mbGlPitwAOZj70jBhxuVefHiMiTMm2XfOWGGYLg
	 I6EkZpOjTFk/0ZlXV6+pb3BOIm/agAbGYKucSUUZR27l+XrEvpHjf3o1BRydVAuGtmKT7
	 qCWWZCqHTgcxlJMJ0WP9cT42CtDWxZBGM883d0J3cuS2MchkrqFkydAxrwS6ih8qi9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VCOCGzfAGGHfJLTPAYBx/PiBzD9Vc7devKo6iSoUpPk=;
	b=WOnjh4zI8pqACQDTwfSO75JBHOUaRWnOQJ4wa7REmwYtHaqr8EBcj/MtIUZaB8PvO3Rs
	 NP6RTULE9F7QK6Zu32CMXFvie1C/TFNtwkpJ0wuUzum4tqAcCDOjWkx9ZQsU4VEps9W2A
	 umzBw4O2RY8HDfNEJRyUuMeIwPhSLn8pkzkfUV+LTAqQMD3m3RaefDvY0gFqkhpw2Z0cW
	 XfJLyJq6mrRJnxvL7dRqM3nLQL4wKH5ShmYXOkkxQmM2Izw68l5rM1zrdrfO3U34vVPaW
	 vNvdFJ2SjcE+IiFo6hdAGdXFmpCZmGG9Ks66QUU6t8UmFK90l33c9xYaNZoSP7UE/Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SodIBtuw;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB84606A336
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB84606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SodIBtuw
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso453062f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797628491; x=1798233291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VCOCGzfAGGHfJLTPAYBx/PiBzD9Vc7devKo6iSoUpPk=;
        b=SodIBtuwMabeWiJrcD30Vp+22NIVdBmtowkVn2CGk5jDT3QBpLumTmuKRXG5yPMh+q
         V41o1h98XS5u/s/wsHkVpYTu9kE5MLDv1lhf3A5Gek0lJbmCyx5nQERgjes6q4ubFPCn
         NZet8nsGPUZXafz/4dRiVRLbK6dQNUrNKH0/zbkJB5lIxsyQR68nLBCm7jothVpCCNw8
         xHXAjkNp2F6nvZUy/f6l+nPTC+XXKihlx2tSepBaqhavOQkOB4yCgzC+PjjEiTMXLJMC
         0hSLb7rrTOlI9Hg0T4m9/q7FwmFkGMT9no+/eVoG+/bv4nxjKEvaDjXwlZV/OHrF6o8r
         EH4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628491; x=1798233291;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VCOCGzfAGGHfJLTPAYBx/PiBzD9Vc7devKo6iSoUpPk=;
        b=176ovMv819VJd1Fj6zdem/zrulDGp4DQ1Ii1hZCa4UCz8es1tPyap66URaYTc5hpk+
         wcVf8ZzndLiaSsintGltTFzIHaWTRf2EaMSOgsc0r0R34LSSh0TojexgvXZyYNxfxaQq
         pmVuBX+Mn02XGQqVb8Lat7xSKVHfeCmaV1K54bRMxyV1eB1ZhsPzPGMU17XmDlt5nml9
         j372XGEsyj7KDTJXNx/hoxddFkZBaWxeMrqheysX50TEfTx8r2XCtb2noQqr3D7BlK79
         hxAihyk+T36toqkgGkZZnzaSSJqteYrSbyNMUsEVin4VyXMGfw7YAgMVwkm174e6X/H8
         IEMw==
X-Forwarded-Encrypted: i=1; AL+hErEvrZ8y++QLNB4kFOI4gL2mqCRpbpRjMq0ibENSUsJyRs7VAN0Cc4sb+gufH5HJprzTeyv8n1lsHrRIBwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmSknmyleaQw4adwxtPk0ZPWRLT4GK5m6WcwE6SF3Xi4kn8AB7
	MDT3EPaL16xTVyCGEExxENOmu9sRXEW6jIUJsSzSBfL7+e94hm9JDYI=
X-Gm-Gg: AZFdTZclzmPPrp7mZjmPui5427aOaJvfeV3ytKD2rdiYPhjmbXVda/qs5hvCCR4zB3N
	I+scpC9JMJcWhYWytVAldYbg+cqjQ3Rcvicx4w37bHzqcTx3KRgPN1hXtqrQBqJLzLZBCKESmz7
	ajDdQUd/HlGo6ctfU6VHenMr9uuJrPJb3IjNCPIf90o6bmcq41WJY9J/Ve9dz5pig2rsjqGV4Ig
	Z9wrfXq9AxiGm2PSKHR6+l21DH0C5VjceZaA/c2p1LOzPDieENPEd9r2KFLEy2o7rY/QVmCKuVQ
	ESCfJLfRjKy4Cjef2Upr2/s8C5HCVu2BhuiNmnMfpx7I75uQUS6zOdbjO92cxzKU/J4FWkzva/c
	Vxo+76bx3lrEQa/izUO+lTaqlHjPQCbxmqB+QIV/AnBSi6d6kIMDFgIDDoQ9ugIQuL0M9Qi593z
	zqyA6gcN8MzxIOGY86ZPwRW4+JuJWH+ZYGGvluuJXoyvJtip5deN00YV0vRyHbmHQ0ur0P6Vjz+
	AMwmuC5IimPSI4UOgIhbhRQcgSDEKH4HS1PP5lX0FCntfLfYYkqLaRocYXMcyPegxeEmiGmtszt
	C4ub1ukN94sq/55TPDwRSbhRid/I/iWvB1Yz
X-Received: by 2002:a5d:5d0a:0:b0:4ec:c9bb:3842 with SMTP id ffacd0b85a97d-4ed71b4aa41mr5830124f8f.48.1797628491485;
        Fri, 18 Dec 2026 13:14:51 -0800 (PST)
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
Subject: [PATCH v3 nf 2/5] netfilter: nft_meta: pin file with get_file_active before reading f_cred
Date: Fri, 18 Dec 2026 21:14:38 +0000
Message-ID: <20261218211441.2833814-3-tristmd@gmail.com>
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

nft_meta_get_eval_skugid() reads sk->sk_socket->file->f_cred without
holding a reference to the file. Since the file slab uses
SLAB_TYPESAFE_BY_RCU, a concurrent close() may free and recycle the
file object, causing stale credential data to be read through f_cred.

Pin the file with get_file_active() before accessing its credentials
and release with fput() afterwards.

Found by manual code inspection; not triggered at runtime.

Fixes: afc2125de7414 ("netfilter: nft_meta: no longer acquire sk_callback_lock in nft_meta_get_eval_skugid()")
Cc: stable@vger.kernel.org
Acked-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 net/netfilter/nft_meta.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/net/netfilter/nft_meta.c b/net/netfilter/nft_meta.c
index 01cfbaa365250..abf0bbce9bfda 100644
--- a/net/netfilter/nft_meta.c
+++ b/net/netfilter/nft_meta.c
@@ -17,6 +17,7 @@
 #include <linux/random.h>
 #include <linux/smp.h>
 #include <linux/static_key.h>
+#include <linux/fs.h>
 #include <net/dst.h>
 #include <net/ip.h>
 #include <net/sock.h>
@@ -135,19 +136,17 @@ nft_meta_get_eval_skugid(enum nft_meta_keys key,
 			 const struct nft_pktinfo *pkt)
 {
 	const struct sock *sk = skb_to_full_sk(pkt->skb);
-	const struct socket *sock;
-	const struct file *file;
+	struct socket *sock;
+	struct file *file;
 
 	if (!sk || !sk_fullsock(sk) || !net_eq(nft_net(pkt), sock_net(sk)))
 		return false;
 
-	/* The sk pointer remains valid as long as the skb is. The sk_socket and
-	 * file pointer may become NULL if the socket is closed. Both structures
-	 * (including file->cred) are RCU freed which means they can be accessed
-	 * within a RCU read section.
-	 */
 	sock = READ_ONCE(sk->sk_socket);
-	file = sock ? READ_ONCE(sock->file) : NULL;
+	if (!sock)
+		return false;
+
+	file = get_file_active(&sock->file);
 	if (!file)
 		return false;
 
@@ -164,6 +163,7 @@ nft_meta_get_eval_skugid(enum nft_meta_keys key,
 		break;
 	}
 
+	fput(file);
 	return true;
 }
 
-- 
2.47.3

