Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453510;
	b=r8krYfBn9caAHgY8wg9E9+yXbVWOLtQQ7sAbifsmIvOZyUzrbYK2XG7AcQVzdi/Eg2q/
	 0xwSwEmg4zFw9tN22XX0azc7koJlxU/dis3dNBIdjMxx6m9E4Eg7Z4UhpoMPV0Bbewpqo
	 3B0rJIPxvYawqwISo7SklP299XOBjEfKfp+Z2TM4s7fWJAmqlNAPfT1bFQye0txTfAUcg
	 Ray5oaegiYP6mkYmvHW6PbEkCX6VJ2mTRCDNHSsaGTuYsJMyqr6nUFoMdqpmk8tXF4k24
	 6+nA7H3gcV5lw1gKVXTqwhW2Rwp0DPPLuTwdMXyExxcNAdNEu/eIz73HQJmOJaobLWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c3WMg+76kDRy0jEoBXgp9itCEYgP7iRZV7mT4eG/N+I=;
	b=4yA9dGshScuWNKRn1kjX4fCfiJFWxI1Gdyezj78/GQZ4ae2m3PLiKeD5eZBJ5A1oWgKr
	 m5Jop8EOTLztp9zGD6J/HjpNccZ5VoxCEfyBI1k11/HH/kPn6FzNQe5m5W3aEMMi8z7S7
	 HuPMd4abV2ZNGT3W3BVs30Xmd4X6gLDMLQqxipt/YLeeICvrIAEa3cSZZjRo7hkB736u6
	 sWgfZgAn8hgENmVrbP8+xYM6B95rmX+C4alwXcT5vu3ANFd6OA1SEpdRmgTN/Sd1GFJiU
	 c+BM6ZdiEdL2vHUSQSXkmWDIiLT8VxQJAWBgQOec3UlGkNZKf4tmddX5xllVEqNKKHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bYYlZKQ8;
	arc=none smtp.remote-ip=74.125.225.135
Received: from mail-wm2-f7.google.com (mail-wm2-f7.google.com [74.125.225.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59590606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59590606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bYYlZKQ8
Received: by mail-wm2-f7.google.com with SMTP id 5b1f17b1804b1-4bdb3e9cdfcso17752945e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453509; x=1799058309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c3WMg+76kDRy0jEoBXgp9itCEYgP7iRZV7mT4eG/N+I=;
        b=bYYlZKQ8Lzk3t5mBzg7lXpC1nItnKTiAeMLsXN+NlfkgWobhz4zGGVdZV/r6TDyx3+
         4bXAqjw6+UFEouD70rH51zkfaA+gA0J1RQLf+SHedCcBmyV2jOgFVtlXAtEXhnOM3R+s
         D+wxkoq5c/Jg4z9bMtRpSXsut0mvO6VuXod0n8CbLf7avPpBsycC4AeiDivxkAbZGfA7
         dLmPmXFfymy3hPHQDCwnRuot+W1QI4p6Zo4Mf+OUSw+sSWGP6Ja/EElXV4C+bRvagqWH
         PoKiVMbTlyVIE6j/FkU7wJgrPHTdJRXNtQo3dOa+5x754lJFn1Ag4yc6KCvzzOV895O9
         xfbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453509; x=1799058309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c3WMg+76kDRy0jEoBXgp9itCEYgP7iRZV7mT4eG/N+I=;
        b=YdvUeL7YrtFTttG2PrG7/Xoep6io3Xlwpu5eIWetkHJfB9YagHsC+Mtn6dXOoXiV8T
         wBhCXoqBNVCDJOn7H/HZHc/ZWYxC8PW+vMmxDJBFvuNynj3pPgOQeH82ZyaxVPG4Cr0Q
         04nLZBRXQTCkQ8sfe4BMwZpZ85+HMYWwDr40xLFtXDhJwgK87Qd8dJ+CbxDoGq8+2t5R
         mu8+Oml2ZpbMV0FY22OGjKr7pvTf9IbN4UR93BXwqH31sPRe/CXGeQRBCHg5bHVb9K1C
         l/pcYfRhZGuKZfSAO1Ze//IIxyC1xxS4oQcNe8YuCseZ4Zb2wMh9nQcZfR9OT730BDFp
         vTHw==
X-Forwarded-Encrypted: i=1; AL+hErEtZCz65cTHO5ZGYB39FkgXX7lw0wL9XdNlU+rZMoKbnr1pK6KsnxkYN7CoUTZVMPTuhNM1WW478dljxLk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJQwvsblBOqFDF+N4w1wDWjvIYgIj1bpTTq+MzNy0kDT+OtgRF
	Gd7OvPGVtDGigMIhVIORfnkMt8tXOUPPBPXRdHBs/qKeYcx0PfwfZzAC
X-Gm-Gg: AZFdTZc0Eb5u1mSAAts7cGNM2l9CH8NOvsSNXt9SHWyfytqvXCqSQYJrQ2G0skmaRha
	XNXpfMzTqy7wOLhv6SJOEbNtjuHXhkR41AuGoHTJ9TE5MD3EnQHxGwQIQ2vKBVptRaAG2DxYiMx
	g4j6vcVAZ9x7DTp0cCx6uJuX2np6hCFXI5cl9REs/ZRXEHdkeV3YNECudlT/D1+aKpR0ZJ6tLgY
	MO86FQBOJt+BRPzAWdTIr/WNhmG4gs2nPb/x3lctrejxh1l2t1YWHIjAiE9wZNDGIe9XTR9Eqqe
	lnVIcTJMzZLEgH+gYld+aT2KQEfejtFdjE6Dh4UogdxdAFDMyEVh9GQrdxGnZFaioWcLBgr+ovY
	ba9u5GKfe3gXpzdFMCuhz9iA1UsOJCuGleC1DeDjVZm92hE3D2chu8HCdr3YJZQWi8KjTuEf8L0
	JICH98ilbXPM4Xfl0zvDPDNanhPtbXtn5D4yRGrzbyd0J/yEKy13vX21MvzF2u2N/NId5ABrtP3
	3JOSezHItjqYzP9Iww2TD0AfB70lbG++iv8Ap6QPJzaWFWoB02XLlQutTsnZ9Rsv7Zbkql6kfCS
	mENxukbSv2YGFofFSzQDH5+GFUX37uJNl+UJppBshWRuM6o1IgL3mWoS30VXc9aW/9j6t8/uMYg
	df/xQ3dVICK58CKYk9P3PZ4fFY379En9xAg==
X-Received: by 2002:a05:600d:82c4:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bdcf8d7c60mr302276785e9.25.1798453508530;
        Mon, 28 Dec 2026 02:25:08 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm541115185e9.1.2026.12.28.02.25.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:25:08 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH v3 1/3] ASoC: codecs: ES8389: keep the I2C address on power-down
Date: Mon, 28 Dec 2026 12:25:01 +0200
Message-ID: <20261228102503.3804047-2-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228102503.3804047-1-alex092lap@gmail.com>
References: <20261228102503.3804047-1-alex092lap@gmail.com>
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

The last write of es8389_remove() and es8389_i2c_shutdown() clears
ES8389_PULL_DOWN. On the Orange Pi 4 Pro the codec stops answering at I2C
address 0x10 right after it, and its chip ID (0x83 0x89 0x01) reads back
from address 0x12 instead. The next probe then gets no answer, until power
is removed.

Write 0x10 instead, as advised by Everest Semiconductor. The codec then
stays at its address.

Found and fixed with an AI coding assistant (Claude). Tested on an
Orange Pi 4 Pro (Allwinner A733) running a 7.4 kernel with out-of-tree
board support, over repeated rebinds of the sound card and a warm reboot.

Fixes: 0319c26889f7 ("ASoC: codecs: add support for ES8389")
Suggested-by: Zhang Yi <zhangyi@everest-semi.com>
Link: https://lore.kernel.org/r/03df01dd96b0$ff868780$fe939680$@everest-semi.com
Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---
 sound/soc/codecs/es8389.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index 40de047d1872..c52aa111bfb4 100644
--- a/sound/soc/codecs/es8389.c
+++ b/sound/soc/codecs/es8389.c
@@ -1101,7 +1101,7 @@ static void es8389_remove(struct snd_soc_component *component)
 	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0x00);
 	regmap_write(es8389->regmap, ES8389_ANA_CTL1, 0x08);
 	regmap_write(es8389->regmap, ES8389_ISO_CTL, 0xC1);
-	regmap_write(es8389->regmap, ES8389_PULL_DOWN, 0x00);
+	regmap_write(es8389->regmap, ES8389_PULL_DOWN, 0x10);
 
 }
 
@@ -1147,7 +1147,7 @@ static void es8389_i2c_shutdown(struct i2c_client *i2c)
 	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0x00);
 	regmap_write(es8389->regmap, ES8389_ANA_CTL1, 0x08);
 	regmap_write(es8389->regmap, ES8389_ISO_CTL, 0xC1);
-	regmap_write(es8389->regmap, ES8389_PULL_DOWN, 0x00);
+	regmap_write(es8389->regmap, ES8389_PULL_DOWN, 0x10);
 
 	regulator_bulk_disable(ARRAY_SIZE(es8389_core_supplies), es8389->core_supply);
 }
-- 
2.56.1

