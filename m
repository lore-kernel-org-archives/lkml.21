Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800989;
	b=Bl2zgO33mgLZy9QBZSTvx7YFBkCSr4vYdm+ayb8hv7M5P6f4Xe4OknudyMK3RyuzIMSQ
	 vszOyknWz0FQFXHqdBlcNqFcxvRFwnLWZP/AwWOaEjeS0+uutCqVnqXtUC29ozfHfNcIC
	 bvkOKp+2+TIZTtcz49aSJ07blKn7nyiYtIg1d/RZH/vOS/f7bBwvSk71VXRqFqQt8rho1
	 +oZVntSWVpi23QxhK3ow5welXofvVnNvLqen3UzIgw99IEAH6TzKc6Ebn0OsOfywjUFz0
	 t+paUovhmIw1EY65lJlVfzuk4o1jGX+diXGJVOeDsTLYZ+tp2Pv6fYfIma0qMp0gaUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9LnVLy1ty7qkwz451uZBik/uMPg+GD2TwcDndStk9no=;
	b=wMJzM+6GQl+l3OewTzH9SRe8qNOytgasPI28Fzf4gHwe2uQPTI8GfMnw+oRakru/GKqd
	 heHm7WpL3x4oiYdygsdhfdIdEt7C1JvJm4FH4X2G1V3zz5eoci7RNTkrazu9xokIn5UK9
	 Ts85QywGC3l/Rw/R+b3sM7m59AKNkZuNCWKfc22EZyNNEIyZCNiJ9sep8oLKF7DkR2XCj
	 vtm0R3S/hiGJV9RwOgPHArXdK/HlYI44ZalfGbuF0qCBmIPyuxwtOLPq7XD51x3ulroxt
	 xGR+qKEDFvuppurewJD5YgQGom7v6wL6GAzZwrPQhuPjFWo4RDyRaedOcQWXlNQyaRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BjX0le8K;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BBE606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2BBE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BjX0le8K
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so384852a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800988; x=1797405788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9LnVLy1ty7qkwz451uZBik/uMPg+GD2TwcDndStk9no=;
        b=BjX0le8KAdhT97VwisQk73RarH8Wh6zaQPIaGmA9zI+Q0l2PnHkSmPEKqxES986vu+
         s+t+lUzKenqF8FUvgRPo4hevM4Xq01/rfBALKzlCR+b+4kB7EwDtolZNx+tLuxN7lWBN
         GzEqZTR2mKTGG+3dsxzK3LZOlBU8R2HhZeZsR3y9Dyw8B/L+65/Co0tKnK63jO4HqPWa
         Dci7xsWcdm/X26LTMHjvf4XqLm1MM/Y9q72gQFFUitgcOcpgqo279Da9V22q63suPUS8
         vHefPCHNAEk0F3mcaQNZ0nRY8//3OB2WRIISKE4uiDNiJ3hnp3qhIZAUlfz8Zc2rQ5B+
         q2Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800988; x=1797405788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9LnVLy1ty7qkwz451uZBik/uMPg+GD2TwcDndStk9no=;
        b=uU6Ckdu6h6xMBvUZ9NY1cba6g1ErLdbmGnqHvHSsUlVQYVMcIf5HO37M2TVUmBe73O
         PVVPvO1DRQ6jGOCeUsxDYVgVuV/Oy6xHj0I/7b5EgydPebQ5X5t+evm59yKmCQyOWC+p
         iDUjqcXy0lbE/jZW3TyWxV6Msy6BX0Le526nDC2aKX/wkmR2gETq5B6dNgxkx6ABd7mU
         UIAE4+8jI8OdTv45DP2HLV7vH0xb1H8dy5BlFNcRc4Jee+4PLP3HPUtKKBt1B4cAw/Um
         DzjO05ffTUYs1F7hnsHb1YrVo0Zg/l4EwIn8NdIJXbQXv/efYNfrnEnGDEldlt7oKvzs
         u2pw==
X-Forwarded-Encrypted: i=1; AL+hErH8cQedkTyWFF34tJRblEJJsOTI5QLMkYXTRhF3iB4Q5GHUUXyncebDyXSjYLbgyMg6/h2lWdGGW36KPss=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mMn2K04N0oFcumv0FtdKTBv36MgUR5KpuxE8omxxhYHbNcfqV
	DTPpl4+lxiYV+jaxnBPWIHgQuRIKnWszpT0YIZpWHGSo6s7IKY+X15YL
X-Gm-Gg: AZFdTZfbXnaGc4aLDWzK6H/N72Ehf7aGVU3e++/KyZKD5KxdKsuc8l5I3UNm5c276fv
	v04tWzDuq7JCGxPAWBmEuJmZU1Lt4L3oEFG89qwFWbnzUWQ5bccOuUSx9WRF2m/werh5PCLxzi1
	aanFzoEtkpsHZ/FcTv4n1lYu95AJCkLZGCCIlqqKzKO5fLLfrpTxrZoYhxNVt9L+DjMbwFUkOLg
	Ej8E41/mlgzu67oN6hFlm3DhMeOAou10Jg52vFZakXOIa1JbBPBAIWFNyBUCjxTywaGMzmg0BP1
	dVBA84YOu9OIbqItgYjXHp2/vRvbok4PD0RPYdVHiqgiH/LVQ/18JwHqaiQDKZuH4Fj45vqIBAZ
	PjjTGXYdf2ewBAukhzWU2wBFTwORMx40zJ/w1idrsAZ1scZF3g64G0zkmRnthgtsoGZrjsi7lHm
	J3sJ778ZNm6sWE/8Xdw6cHcdLJtD1UnhHbKWfEfX9+8geQNhdz/p6EMo1Dy/Exao+cARsW3atXA
	AnvEwr6rwRWMu+jsAlGw9XYouiQ6s+Pu8Pfg3l4c45nWBCXohSy3JylMw76KQMRfgHwSzL2mPXf
	vt0UCmZqAZLudATiwMo1Td4tNXwju6uybunXgBZVRAO5EmMmN5ToKSiyY+fda5QRjsDsximOAio
	1uEEZ3F7+TtCLutFhPDeVlk+ad4i948qzT9I=
X-Received: by 2002:a05:6a20:2585:b0:414:98ed:1100 with SMTP id adf61e73a8af0-41c5c0c806fmr2242263637.57.1796800987995;
        Tue, 08 Dec 2026 23:23:07 -0800 (PST)
Received: from lenoq.localdomain ([49.43.113.190])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474f4casm877118a12.25.2026.12.08.23.23.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:23:07 -0800 (PST)
From: Priyanshu Singh <singhpriyanshu9838@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>,
	"Yann E . MORIN" <yann.morin.1998@free.fr>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Priyanshu Singh <singhpriyanshu9838@gmail.com>
Subject: [PATCH v3 1/2] kconfig: randconfig: parse KCONFIG_SEED with strtoull()
Date: Wed,  9 Dec 2026 07:22:50 +0000
Message-ID: <20261209072251.349171-2-singhpriyanshu9838@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209072251.349171-1-singhpriyanshu9838@gmail.com>
References: <20261209072251.349171-1-singhpriyanshu9838@gmail.com>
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

set_randconfig_seed() parses KCONFIG_SEED with signed strtol(). On 32-bit
hosts where long is 32 bits, valid unsigned 32-bit seeds in
[0x80000000, 0xFFFFFFFF] exceed LONG_MAX (0x7FFFFFFF), so strtol() clamps
them to 0x7FFFFFFF. Since randconfig itself prints seeds via
"KCONFIG_SEED=0x%X\n", roughly half of all generated seeds fail to replay
accurately on 32-bit hosts.

Switch to strtoull() so the full 32-bit unsigned seed range parses
identically across 32-bit and 64-bit hosts.

Fixes: 0d8024c6ebad ("kconfig: allow specifying the seed for randconfig")
Signed-off-by: Priyanshu Singh <singhpriyanshu9838@gmail.com>
Tested-by: Julian Braha <julianbraha@gmail.com>
Reviewed-by: Julian Braha <julianbraha@gmail.com>
---
 scripts/kconfig/conf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/kconfig/conf.c b/scripts/kconfig/conf.c
index 31c6fd25e6ec..11cf158c8b4e 100644
--- a/scripts/kconfig/conf.c
+++ b/scripts/kconfig/conf.c
@@ -94,7 +94,7 @@ static void set_randconfig_seed(void)
 	if (env && *env) {
 		char *endp;
 
-		seed = strtol(env, &endp, 0);
+		seed = strtoull(env, &endp, 0);
 		if (*endp == '\0')
 			seed_set = true;
 	}
-- 
2.53.0

