Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219782;
	b=ZF9Zdk2yFxE2JfjhJDyMv/zizSZCNCjUdXjET+ts8EbqKQMil9f26D/vIBx82dAOPfKf
	 PWj/gapO82P32W62ptBv0wa46gIsfCWsCMJBz3XRUaYzC4hZvus4byQcZaHhrapylOYy3
	 cw30AwF+GDPgA8V7D5ubJsZDTsGK1EKBdv8IDS8Gt+/bRQRbMI4e9FJNOw66p9MR7Sc7i
	 mqQ306WYvJHaFfSkdkWuggJiAxzhj37xJFgfjJsJMnozrwgztIGQgVjZXQrGgdGzu/IVM
	 F7dq4vktnT7Mb3BGSlFNFz55bqq2xqMsGc1OzdaR7b8Hdrch5vK+29Qbx9wqBUyMCnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=boXhKvKkVD3+TEs9OcTglkM8lZQ4ieNvOAEVNgt64y4=;
	b=UZwaTcBhchb+8fMd0KmJPgF2saeEfqOnsFmBkjEqVBtydfqemC5Dei0gOl4ZvpUrkmO8
	 MBwhGrxDt7wTsRkdjXZHDvVg7lvj9QzzMwQJhmxxU7EmJvhQiklX1K4E7inxm3XuB+TaN
	 c/dfbjIm2FTApAn87TIqgFuoayqxoz1zVjgSEugUFJmNr8dvE2pggJUOxLmExJjgZm4ev
	 +COSgAVIq4washeIUD7QE46hi5JEpMBuG6pzTnSLnzDPx2fAqszWJW/px8bPDEWIhJKUZ
	 +fDwlN6xuDhj17poEgLX8/kGiNnhQyGctop49Hly6q9l+9mvglzCgiikpuJN5yozKHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K1m2GjkI;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45EE3606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45EE3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K1m2GjkI
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b2f59de176so9253929b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796219781; x=1796824581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=boXhKvKkVD3+TEs9OcTglkM8lZQ4ieNvOAEVNgt64y4=;
        b=K1m2GjkIzdZCMoR0NZQS0wocAJZEMq4VJLpTG+uavpf6jCH+0BjFoq3j0InUYxoYv+
         XUj9veNvzjJy10wSExq0Hh35Xfw3SUTIlIWJ9e4Z8+6hc2IRYAvvjwAzjEwLXbVVMSQi
         jtIARDkFx+YbSSNHzNeDD6Aw9g2JK9iWXZz8cYCDGtusnKxpRW8qjbmbE/RJp6xGgEMJ
         IHn6JEVVxacCI+CbHRm95Qz4OtFP6gKo2y+OHqi3t+wsrtFTw1Ey3Y8mOyZC7kLIg1T/
         1BgDiYJHk0sLGkeIZAYbvZcX987NTzjT1zrogNSdI8F/UwY0VuBGVNeMdvpzmU+7sqfW
         OMmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219781; x=1796824581;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=boXhKvKkVD3+TEs9OcTglkM8lZQ4ieNvOAEVNgt64y4=;
        b=UX1Pbr7WF6gGsz2urm2IdEAc6rS9J5tjkNQjkqlg/Sh4b7PCpo1svhYleiJfxHgoGY
         QFMyPkv2Q3UGftN5rcWF4wt0hP3/G6NXr361BZcBzVcMZ+gAOWzsct0lxHXltKKYnGZ3
         a3eZdbqIC7ZTepjJU+SEVKTvfYn5LcPXMMLII1KtHYvju65Qt7ZF5XqMdQCJJgCusGw0
         HHUzWZs22Qqt224ziXS/JbBoEwRo7IcucvXUh5FOmpy29M5dr2QMxaxXLjYZPSvvlJ4x
         mNGuff5U/g/wkzPUrBy3PVzqichOU31iZpZzWFvQPubFMwgtWjpgBCxUXUjmL1E5DHLK
         rNLg==
X-Forwarded-Encrypted: i=1; AL+hErFIeI1X0ij+9xBMOAeskSAJrQWa07GSdS9CnJ6aqfuB1+Te2GyDe99mAOEg2owo4XvArfHesibgDRkgXXY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lmEJ0unrAJZVtn1QpUFIsD111p8cDpcQRmbU3PBlpfU5gkVyl
	Hk2gnpS5Jlh+o389CMtOWZCVqolDf447oXkGC3RPqv6eiDzON/VNw/ke
X-Gm-Gg: AZFdTZcQFLQXE/JIyT3FjwzE+bxMErMT9hWuimP7Vwp+Ta7SaJn6iAyO8cFCycgC1B2
	YYNE3+dCI1RD9W/3vgZmwwo2tXa42GuYmrh54X8bD1u4DENZt0IOowrAIGIPDvlHutDor2SgU/c
	oZX7kZ/MivG7koAM5bNzWR9G/KVTbH64+0lNla1CVm3esBzPh5lCkXQ8cVeGqjFjDfRJwDMVADp
	FJHMTpDuOelSR/tiIalNHzxGQ8JZmybxEx77KE0TR88icngIvFtViulmqcMOjOb9fcPC+dMMrXz
	z9kIT8nK+ZiO6SmZjuibw0M/6APfarLmqe3WwPgqTG+FR8HlkA2qNuEjvBAy4q7k6p7Yo8lefGp
	zoYDv/DL/64srMn45ZlnckxrJjLnrtO5KZJun3pognAjMqFzxs9qIIDvBhw7CtRNIhkBE8aU5Es
	V1wETuID1wjbYkyz3Mv4GoySd0weE+5tCtJ9yYshICPXCk6xlpLIYDpusQVdd89tfrNcydA0wpD
	edFoV6OQkb3d1ZolUpys+bc5iuHo1Y85aMIRRIflmy55CgVGCD9N3mCUC3UBPIiZJATen3TERnu
	xScSMQRHK6txKNTuvLuKhkr6Fmm+XaAqqp2ECnDtsO9e/ZiPOSjY
X-Received: by 2002:a05:6a00:124c:b0:8b1:e8dc:c894 with SMTP id d2e1a72fcca58-8c8792b61d8mr41493298b3a.5.1796219781501;
        Wed, 02 Dec 2026 05:56:21 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873442863sm22259516b3a.43.2026.12.02.05.56.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:56:21 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: perex@perex.cz,
	tiwai@suse.de,
	thierry.reding@kernel.org,
	jonathanh@nvidia.com
Cc: linux-sound@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: tegra: Fix shortname truncation warning
Date: Wed,  2 Dec 2026 13:55:12 +0000
Message-ID: <20261202135512.3768-1-sreekuttan2156239@gmail.com>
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

The shortname truncation check uses '>' instead of '>='.

When the source string length exactly matches the destination
buffer size, strscpy() truncates the string, but the warning
is not printed.

Use '>=' to correctly detect this truncation case.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/controllers/tegra.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/controllers/tegra.c b/sound/hda/controllers/tegra.c
index ae9c0d3d1afe..fb98b07725fd 100644
--- a/sound/hda/controllers/tegra.c
+++ b/sound/hda/controllers/tegra.c
@@ -390,7 +390,7 @@ static int hda_tegra_first_init(struct azx *chip, struct platform_device *pdev)
 	sname = of_get_property(np, "nvidia,model", NULL);
 	if (!sname)
 		sname = drv_name;
-	if (strlen(sname) > sizeof(card->shortname))
+	if (strlen(sname) >= sizeof(card->shortname))
 		dev_info(card->dev, "truncating shortname for card\n");
 	strscpy(card->shortname, sname);
 
-- 
2.55.0

