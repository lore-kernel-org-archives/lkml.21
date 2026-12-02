Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217324;
	b=Ud4A/kDC2VOy0wNIxNUkhoV2f0WCo9bTSRwkX7q7+F29ZDxvwrSjhQY+9rFf7ka46V5J
	 3MckXs0khpGuaoXXLSYln8bTKCGKNQ96jHhrYULEnZp7Py5BMXsn1rKlZC55d1c7vPllA
	 tbzAghqbUJLTw+jPyjCsB1tsTlH3kQZtYwauHN4lOFiOlM7JUD7m7jDiDyqb9oVcy/KXK
	 Ib0aruPW2Ws87pdgDCmcqR57Yrc2hJIa4EVmNllBGtVPO+9gnwnfvGjqPEAxgkvAx0Myp
	 XQM4juHxs297Fmc6W7K5dfWUQWuJINFSOwchPNuTI+xmTJX2O9/VFD9hLEP4COK59ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bGXUEV63m6jz/W1mvuQQXqUKJZkEtzCTXaYlmedWIgU=;
	b=GtfRG+aA6dQfqWA5YGiT7DTPtTliF/hxMN1l+ZEvRjRtRGKsomlBncidqiWojlKgJUxN
	 YPGcakGAt9aNvHpElRe2ZRfcTd6y3CWOeg28zooL5NC8Lxvp6DlPBxAeQP5mkTsuv7GgO
	 JndAw9H1o8NYCBTxdPoDwGl2hNXwIT7tHgo5LKZ6nQfXPNXbeYcefCa981NMiWDZDmKAy
	 wYxCNsCjst7u0qdW89Bu1Mql3ks4+FgKK49xQT4oRo9vqFgfMhKKl/LBRZK0TFrM1PkfF
	 FKJc/dTmt2nq+KXU5jRKiGppvUcKb0E08tddpfrmcTQPmuaaD9Qyhhrrr+oGliYmB6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KGm7QUj6;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA62D606A337
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA62D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KGm7QUj6
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so101325385e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217322; x=1796822122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bGXUEV63m6jz/W1mvuQQXqUKJZkEtzCTXaYlmedWIgU=;
        b=KGm7QUj61TTbZ7+wba/NcSOoNr3SqKqIYm/QhoYGctV+O/w+10WGPiwhuL7xDMjeBe
         FPIL88sL11Z/FX7Se37JAswGy0nxxdaFGRa7o8Jyeitz/1gLqg2VqS7VlbGhtOttYwYG
         ZV4aLEBuTCKAp7/nC4V66fbl3Zp1xwgi2t+DTTWnLO9fIKKevsOwGF/dkVxbxqeQnMck
         D4PGunl2FqOE0e4LMDkfpeU1PSVmzVAQgsXmx2Gz2dvml20jqp1nR3Bg+jL+1weI5Mmu
         VRztMv+eNrN8hKO7vtDbaxih9o7y/2csmT/md72MkSo9xF/BCS+jX8jWE/UpojbabKmX
         EQmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217322; x=1796822122;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bGXUEV63m6jz/W1mvuQQXqUKJZkEtzCTXaYlmedWIgU=;
        b=Syw3cVaJ9G6v9yrE2IxKIMEYyGQ9jpEA/xpuzxKTDM3JdzQnsy8uj/qv1NoppDxMfq
         ubTT8Qs5BynMKyYdv88b+tfNEYKGq13KfEuFbEouwrPgfTQXflJZuQuJDsmcHihTCAwv
         v8gYdIB5ifpobkYZQJozPO9h1lMk8xU9OkkFCNxMbJ/4TDhE2z9NnUwQHEr/EvAFI6Yx
         MSJw700KDEa9XM2fJK75wuoX+EOPDtAP0meniQM3C/pLLdsdZu/aqN64xXRlIAHZnxoS
         sk9oys5+CaNyASq44ADjkMaezD4IjT+817Y092zCa68pVtMpkYixwAn0KSRcNSaw4G91
         So4Q==
X-Forwarded-Encrypted: i=1; AL+hErGPTFIut/LrMbUfp/FGe0Ged+Fs04xHcFOoWfLvCQinkPB1GL3Ao2HbVL+ug9N61X9IDufDy86vCcTcIAQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QrBxi5cjnQzXynEzeKZrT6Vj4AuwwlOkt48A0SNYp7+zjh9+U
	pbqVLn8vBvam8zEjW9AAgiXUovRK7pfSgBgICj06ImUSRdnoNwy8c0ie
X-Gm-Gg: AZFdTZcwt6ttQk6qYLPvDYxi2eQ7Fjhx/UH/HDvbunQVhhU+u3ltkn7PSgTt448jfJc
	l5w32x0g1dq/EkhN7umQeCy76ENByjTTKNNh7pbc8wWT37D5bPMno/I2Mln3MW3+7CmQb3EiSD3
	BRANBFMiq5+/uyJUpc3vn4zETrT9RZgr3D/AZkVfzx6ACwt6TzTZ3PJyZn5Jiw6+e6YIWaCduWE
	9cLdfVypZfj3SiOumG/9ppenoXK/KCdzIQWPo6yq6WWhhWKoDoXjElT7mKfXgDB3HnzgAcVkog7
	CR/5lkOLuW9XIE/UnDaU9DgdLUZahpyTyDKxm1HB/h0lg0i3O3/0ZYukhhVKdctQ9vN2uxfOuCk
	Cusf+n3RvEWX/CGzZcSvPqDScpQInLjhwHtDI/G/edEbvzw69qG/uSSPUCYyVDBEtpvYaD2hXYS
	olbjIEnNBk/zVQNhnfJieDrUZeHicyoXAImWyQqyEuN5uQ384L6dnVCg3bREgMZqiTVn22QgSUG
	VjUJHU72yeJ9500Q2fTT/O4dnmJOvBK8B4FrCUUiBCttiVPWuaKWxd1++iDy9Yv555ErCS08m11
	LC+aAxj/eLYtS18bsWcOEFZ7LbzDYeqMSsgxI1IttntVD8SiAvoYoA==
X-Received: by 2002:a05:600c:6290:b0:4a3:59c9:a743 with SMTP id 5b1f17b1804b1-4bb8882a21amr746134275e9.27.1796217322076;
        Wed, 02 Dec 2026 05:15:22 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb85399d52sm1025596225e9.6.2026.12.02.05.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:15:21 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH v2] MIPS: OCTEON: keep the second MIX, TWSI and SMI on CN66XX
Date: Wed,  2 Dec 2026 13:15:20 +0000
Message-ID: <20261202131520.3630987-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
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

octeon_prune_device_tree() keeps two management ports (MIX), I2C buses
(TWSI) and MDIO buses (SMI) on CN63XX, but not on CN66XX, which has two
of each as well. There the prune deletes mix0, mix1, twsi1 and smi1: no
management port is probed, and /dev/i2c-1 and the second MDIO bus are
gone.

Add CN66XX to the three lists.

Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
v2:
- No code change. The commit message is shorter and no longer cites
  the vendor SDK kernel, whose lists are the same as mainline's.
- Sent on its own; v1 was 2/2 of a series with an unrelated PKO fix:
  https://lore.kernel.org/r/20261201042313.3010724-3-orgads@gmail.com

Tested on a CN6635 (CN66XX) board with a 7.3.7 kernel: both TWSI and
both SMI buses probe, /dev/i2c-1 is back, and mgmt0 and mgmt1 exist.
A CN6335 (CN63XX) board is unchanged.

Applies to torvalds/master and mips-next, where this file is the same.
An LLM helped write this patch.

 arch/mips/cavium-octeon/octeon-platform.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/mips/cavium-octeon/octeon-platform.c b/arch/mips/cavium-octeon/octeon-platform.c
index f53c983..37313dd 100644
--- a/arch/mips/cavium-octeon/octeon-platform.c
+++ b/arch/mips/cavium-octeon/octeon-platform.c
@@ -785,7 +785,8 @@ int __init octeon_prune_device_tree(void)
 		return -EINVAL;
 	}
 
-	if (OCTEON_IS_MODEL(OCTEON_CN52XX) || OCTEON_IS_MODEL(OCTEON_CN63XX))
+	if (OCTEON_IS_MODEL(OCTEON_CN52XX) || OCTEON_IS_MODEL(OCTEON_CN63XX) ||
+	    OCTEON_IS_MODEL(OCTEON_CN66XX))
 		max_port = 2;
 	else if (OCTEON_IS_MODEL(OCTEON_CN56XX) || OCTEON_IS_MODEL(OCTEON_CN68XX))
 		max_port = 1;
@@ -831,6 +832,7 @@ int __init octeon_prune_device_tree(void)
 	/* I2C */
 	if (OCTEON_IS_MODEL(OCTEON_CN52XX) ||
 	    OCTEON_IS_MODEL(OCTEON_CN63XX) ||
+	    OCTEON_IS_MODEL(OCTEON_CN66XX) ||
 	    OCTEON_IS_MODEL(OCTEON_CN68XX) ||
 	    OCTEON_IS_MODEL(OCTEON_CN56XX))
 		max_port = 2;
@@ -863,6 +865,7 @@ int __init octeon_prune_device_tree(void)
 		max_port = 4;
 	else if (OCTEON_IS_MODEL(OCTEON_CN52XX) ||
 		 OCTEON_IS_MODEL(OCTEON_CN63XX) ||
+		 OCTEON_IS_MODEL(OCTEON_CN66XX) ||
 		 OCTEON_IS_MODEL(OCTEON_CN56XX))
 		max_port = 2;
 	else
-- 
2.47.0

