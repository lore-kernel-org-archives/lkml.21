Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042162;
	b=38UWWLNGeX06YxRXnaF95Sso0uEZZWu+6DhmslPO2ouc90wyp4k4N6HihYvdR1nh39jv
	 TqLS/ebB0qOF1sK5YGwBI8GWDHI+VLnN8vp2AbAWKE/ah/S4zxAPZvE5k73cq3PpwiGf0
	 QmMkvFJJYjC+/J+odFH7gszjOXnT1dJ+u7IpeEv33uEo6sF6NY/Nb2lPFNheHHXStwkOd
	 /8bn4QR+Qa48GxE9+UUZHhqwjGx7NREadrajiMOwmn1ZpJxHKSZeugO85Du3Nx6k+dd7X
	 jB62j4PbDxO1tldAO3C9lfHkvki+6b2nv/1/CqoPMmDL//CFf3mNYXOrln83DfR8l7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IaPbjgHFt9iRzgdDGKtH4zXYm6AHEt89zu4phvtIEL8=;
	b=MSCPjXtzd/ZQaV8C1pqxF5QRHVIILXztx6LfNY7cn8N2osnUwhbG1SmOEXHf0zF+Q6AV
	 atlFT6PfxT2gWf0ClQJrxGtPUK3MyOqQWNuu5z64r3D+kURRwSHG5bPafJMO1pHEb1x21
	 39R/HFor+QoL5i38TgLRxMwwOaSag7RvJ8YJzdvR1DjbNfwQytEQiI1cpcpbQ+/7ZsIRJ
	 30EA5OdkiRKN2yoJF8zSclYN2OlPfRQCi6aMkigC8knkUilHyAtlpMFJwSrN1O6Ty763i
	 Piys5G6Xh3O29NHib/x0SlVzns0Sz9nfLSkSwj95uMlpruuQOZt+UCe+ie7ScNGVWDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ap1EusYU;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A533F606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A533F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ap1EusYU
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3402903eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796042161; x=1796646961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IaPbjgHFt9iRzgdDGKtH4zXYm6AHEt89zu4phvtIEL8=;
        b=Ap1EusYUQLIh1qvQdXMM9Vx8FSD+0Dz49wlHdfXcxqglNwrx8BpQwfOho9VNMD7NrI
         WTQgT/KyhRQZTivLJg+a/dPhuhvXnrYB4lem0zkOIRnMNZd3kg6Gu7lr5pxiSwKOWjZk
         WNhTDjivRH7g/ttI7Ibo+2EGN6B2w+7JYGxYMrCwzH/1Vytl36J/eXnCvh4sG0Bxd8G2
         zOjqCiVwTU1dhuEf3wk/8kS56wQm2qtbZkd/TfaiP1Tftofimd05d9rDyesfSz/+FCze
         2s0tqtOCupfT1wsnC82UEsH/8BQy3H5nURCN+6SV/51dtXHdk/Y8SW9+EEevXhKDOkZ6
         bWew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042161; x=1796646961;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IaPbjgHFt9iRzgdDGKtH4zXYm6AHEt89zu4phvtIEL8=;
        b=lk61Qu1kYIv2YWyhlGhpg2ekmBqQKOH0CZsh/yCv8cVVlZdtJOLdKVOi5Xlk22i40F
         38sK5EwH7AZ5lmKLs1QhFCKAj28MZKq/wqJz5p5YxedB2IryZs5kd0I2/MHm4NLHkgJJ
         v4ihCBwqRjy+Y4CHrLKeQR68PX8ZPNwwxwB1kD/YvO+BMH39DxczyPBMQvbftyIktwFh
         QqMiilNlfgiXjcJ8cZ7lPEKEdV7Fg4EFIijplmuTaXUJuedPzgdh86GPh0TGR3sYxFeg
         ss7AOYjYbueGBzo/20nkPHFUM0poB1WTVhFYJVQVIts5kIJdw3/oSlL9H2tvRYh8KZ9J
         78Jw==
X-Forwarded-Encrypted: i=1; AL+hErGXSlrqblT0zPnNsjfgN2IuIBYrK2eHf2pqCKJPMijVyP8TAaK1B6yVVyw2hhzy+6izNHhkEd07fugdeG8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8An20g8Qo4c9sux5lbAyh7mTbJmhsTJoXP2jbOI1JWTemxEg/T
	60ZEtsQ6RYm2PdqCv+57Xe+knpVlu7mLdjWrQe6j0u9HF6xsnamAGW+R
X-Gm-Gg: AZFdTZerbAR2Z2mMf/B4ZbJqbmN71mGdlh9mBnuMZmCrHCyI7kGg0sUF1hUBIspfYJE
	JAwjexOny3+N/YFuw/Hae/z7RqL6DlivwmX+Kkrzn/jerAN43Pnrw/yyirBAFKO6CIui615DEw6
	1WHmMY7tn4a9oIUG6xlh7Yr0PLUL+ktGG+W63b+vyoSlMZG9XFczUEUDdh6JUC+wjYfxyXkOs9V
	+l3QnrVILvaDlN0WR7TBfStOd8r4SjtPFtzmA1CK0kHNWSqWEutSRLP20erGvqyBQOh+BSI1wmS
	34Z2R9XaI14jksVHun7JGgPgXzKErjPKu+7tkuahzZV5ZHngby9du4RgXvFvW1FWxrPvkVXtNRZ
	Ubg3c4aHl/Ua1IbaXD/8o3e1fB4Nm4fN8JY8fZzMlkU8v3WfICVjzm3z528oFlH4IUFcc4g+tAm
	VizUvjs3SSnJYfvOXHlANV2WmtSOQZLjR6qpBO1eGb8N3eAHw71ny74aAwSw43oj7t5OsxPIzKp
	LQ0kVctv52EjDN97JqEpwyBdS5hz1tas42ux3MibHcCMC/KNlMIBq/bDfg/jeYTLbE87PPs5SSx
	0JT3wrmUMikBofGAC0E5HChtDaseSCybd/NTHYdukt79fqzYwg==
X-Received: by 2002:a05:7300:f68e:b0:369:f291:49da with SMTP id 5a478bee46e88-38571814b1dmr32681715eec.40.1796042160516;
        Mon, 30 Nov 2026 04:36:00 -0800 (PST)
Received: from localhost.localdomain ([103.170.55.66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm105057617eec.6.2026.11.30.04.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:36:00 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz,
	johannes@sipsolutions.net
Cc: linuxppc-dev@lists.ozlabs.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: aoa: Return ENODEV when no sound card is available
Date: Mon, 30 Nov 2026 12:34:45 +0000
Message-ID: <20261130123445.3060-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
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

aoa_snd_device_new() returns -ENOMEM when aoa_get_card()
returns NULL.

This is misleading because the failure indicates that no ALSA
card is available, not that memory allocation failed.

Return -ENODEV instead to report the missing device correctly.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/aoa/core/alsa.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/aoa/core/alsa.c b/sound/aoa/core/alsa.c
index aad7dfe089c7..bc7e576ab279 100644
--- a/sound/aoa/core/alsa.c
+++ b/sound/aoa/core/alsa.c
@@ -64,7 +64,8 @@ int aoa_snd_device_new(enum snd_device_type type,
 	struct snd_card *card = aoa_get_card();
 	int err;
 
-	if (!card) return -ENOMEM;
+	if (!card)
+		return -ENODEV;
 
 	err = snd_device_new(card, type, device_data, ops);
 	if (err) {
-- 
2.55.0

