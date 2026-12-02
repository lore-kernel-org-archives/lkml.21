Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217319;
	b=Pwk9XMCFaToSVHEjbZPWBY8SZSK3/XBfZZLhTB2YtDhtkGl92hMnxt9bnHvmkhJStpJA
	 1ufaV18aeM0+Qp4jz4GWQ733XWTIkz59MkjmjDQlK8nZRFS4RsmvwiNO6gjvO2ZJKDb4G
	 lnEMSHG/zrLH/vmMlca92R4ywrN8pzxq3vipxsGBFHDh+GNq/4DgWgIxF/fk6faqcxEbd
	 jCtPrNJUJFjGTOrF6q4WKUX8GPpWQZEqLGNolJ8RsOTARWhjPRu1k86lTuchotZfwV1Oq
	 7XiRNRpovAU5lJpIZtnnlXHx6LHnv6CXWld3QANuuw4Xplb3JFEN19CNrLBK5v7OmNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I8AiFwtlt9+3RYMoqa8lB0/gaXMJhaC20N0eDzeqFyc=;
	b=icMkvESotfBhaHz5QfKXkMe0KfurH7oIUdMleN4SONiur3Yz2yfBum4mYG0jVhnvfCMF
	 vWrvsDQgrJ8AxjOA1OarHJmV6rwknUKL0awTZh+xcW0qctVFZAYQLW7pwuswnua6gKsxM
	 lAJx7pGEkc8steHTKD0FBEjnVyfykyBJjThOrZjBIbh6buJ0NbMJL6QPIaKpJnC2Sueye
	 CF0KqaudBdPSehm8YBsIGXjQOO+xoYsn64O10TBu7k+q8TLsQtpFaFC2PlWEqN3v1gefA
	 HvdbijUaJ1+ycZ0lvNEnRfulKXv88Ovd4XxoX1/Amv1R3rnbmz/TaQi5aVGoseZjEqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RwxWtkHp;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86899606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86899606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RwxWtkHp
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so104728595e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217318; x=1796822118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I8AiFwtlt9+3RYMoqa8lB0/gaXMJhaC20N0eDzeqFyc=;
        b=RwxWtkHpbM8hFxsdZ3ZEus1KhonltKEkevVSUl9O8AkMEU+8kG2anxaHZvcFhlruDd
         Wm/dfbgN93moZ7wV4lCDgadGPO83j+hFvSpC46qTpi22bkvFoUSxN4DZ0YS6DCpQhTML
         NXnN7mjBNANYHP0ytQPZQxNf3fVdV7aQJ6AjqYkODVJgIIKtYsqpBZYVflBqiYkoTuKu
         4h6wRerNwARCcrnOauGPg3izqON1fmaH4nQOeXGyOjh8axHU9F2gKAdHFHJzh9lmH1Vg
         SoF3xHtDud4c0TNfXDWiynHR2LfxoMvf6UzXsQkDbSmkOsfQtv6LOGkHT9tVNZxt3jnN
         M/Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217318; x=1796822118;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I8AiFwtlt9+3RYMoqa8lB0/gaXMJhaC20N0eDzeqFyc=;
        b=SnVpSN4T8KsUNR9m9xzgCfsUqGA3pVX72BzIL61tM7lFTBllOYzJHApgqaDLEAxsg+
         PMXmjuPTnF50rUNzHTXQMpuwh60+TnnTMnVhu97cC83BE4nQVpcoEuQFTPk23ZZLdzKG
         KrGvDkXvVnlr+DMM9sXowutGyvHZcXnsjh3x+inowRLISQKzTcmhpAwB/lspS0A3oTZ9
         DWQN8z6u2+BIrLASXg/c0SlOoQSBclBpxEPrJdHZQB2A9CmI6ywHpbbQ6FvEJrPAphmR
         3Vjm1X2rM/gjx0NaVfIzKMRGrSYt82WxzqW9MjRZ2jr2cG0YvluOnyi4hBDwgGDGMhYt
         3eRQ==
X-Forwarded-Encrypted: i=1; AL+hErFM6jUP6SE6ZOwH8W9L0HINJ9vi/Y7l4qFBUU0Au/K+hykrPlRGOjzofQ+PXoFHaylTYnBkcQY7xNVWaWE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HT8BXf2R8wtTyZ2wOEo+jdtMnwD6ZZ/vJj4l3RkiNt+/U2J0q
	dN1udd8BOt7/ptsjv0Xy+uHFAANGfVDvlG5tVL73/ittbK65uOSJPToA
X-Gm-Gg: AZFdTZczxHGIuW3vMUSLdjndAEb3aaz6yrwj4ZzakztRZsvQ8e7s4oH84Wj0dKWXQ0F
	A5WV9kKF5fqbZUXc6ca5elk43tzhfjWiDnu/2MqG3EV55XJ1/rnO+SL1CgqcCwA80LVuN0xImei
	Eq93Yj53xkVw+gkge3vqPdHreOE1NRFEZWwxwON3fOwNIUpztaclpUB6LBGSLFlQw2GPWBFyBVT
	mZeO0kACFNfoTHfx/a1dD/f/w0kloiyqdW99rxbu+pNKbZCbY/rGQxMVxrg/TnOlMk6Ky+w9+ZW
	0KoL0Lx/75CfK6PqXlN65UrVrNLNd0wsPPb/dVYmN0P9exvtApITUAN6F+y/lY/pAez8gtz/ZSG
	GYIDj3r5nNxrWuhNdOGENBUg7l2mTaCDMbNAyY10h0Q14lKgIOJ2WQRuKz/heRqVCDJHD8wiLdZ
	TqBL///CPqCSdmnUEcG85XGbQHLZoMdEgevujk8fV8m5Q06GDIJJLU4VNuNz0wHTzswOYwqeZOD
	LRRut+kkeNPYzvqQNxDxiPWTEZLtQFSCdonOTTaEaz1Ntv229MNyug8Vapt9h2ivKtMLyFTcLHn
	pfM+2XMaMi51DyrD2q4CFjq6zk4Q8wiHniUPlwz2ciNv20I/xyZrSA==
X-Received: by 2002:a05:600c:4f4b:b0:49f:fd2d:23c7 with SMTP id 5b1f17b1804b1-4bb888226c0mr994472265e9.27.1796217317771;
        Wed, 02 Dec 2026 05:15:17 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906d6a13sm676358975e9.3.2026.12.02.05.15.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:15:17 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH v2 0/2] MIPS: OCTEON: PKO_REG_QUEUE_MODE on CN63XX and CN66XX
Date: Wed,  2 Dec 2026 13:15:13 +0000
Message-ID: <20261202131515.3630964-1-orgads@gmail.com>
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

cvmx_pko_initialize_global() sizes the PKO's local command storage from
the number of queues in use. It leaves CN63XX and CN66XX out, and it
counts the queues before the interfaces are probed.

1/2 takes the count from the fixed queue map, which does not depend on
the probe.

2/2 adds CN63XX and CN66XX. Without it, the PKO on a CN6635 (CN66XX)
stopped sending under heavy load.

Changes since v1:
https://lore.kernel.org/r/20261201042313.3010724-1-orgads@gmail.com
- v1 1/2 is now two patches; the count fix (1/2) is new.
- v1 2/2, the device-tree prune fix, is unrelated and is sent on its
  own.

Applies to torvalds/master and mips-next, where this file is unchanged.
An LLM helped write these patches.

Orgad Shaneh (2):
  MIPS: OCTEON: size PKO_REG_QUEUE_MODE from the fixed queue map
  MIPS: OCTEON: set PKO_REG_QUEUE_MODE on CN63XX and CN66XX

 arch/mips/cavium-octeon/executive/cvmx-pko.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

-- 
2.53.0

