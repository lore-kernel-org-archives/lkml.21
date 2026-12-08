Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728609;
	b=edAmxs01AbIBGvFncjpZY7bujBFrPA5/G5R8LcqJe19ndmzgmXqf7TVJExAM+sEUaOlH
	 pQJOVU3IqXE6H7/IFUK4kFhIZqF9qpmXxOCV3TeqeckVpHzJXxDB7I5O812XgtJFCnRW8
	 Ob5N51D2SM+u4qJ53YJMzyusrjWD8KGkxNR0koWb7gWnzwgVsIGwPZutrUlBm7Zlsu+i8
	 kHA+vvm4ahLaFDMpIa45Ol+OzXDjXKLdBTXXadx7IZ/Q7lOjeTQ62DBLhVSVYri3+Vi1Z
	 PtTQtf2QmkboQoNGANFAMwKWqjkYPhSCReeBWvNZI+HdbDIRI7T2rv9QvPES6ONyZ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pVmBphjQTu73+HfmXuJP2xhlLh9lyG+U8333/8I0/+0=;
	b=bpEzypoES8ziamw67cysamGAjz92wuYXFM1jLh22MhgjSct7xt0JtHqUCwHqFUYGgM6B
	 SA3/xCw1CaQpHIzDD24ttf0YofWhb01I8FMXrHIJhi4FilkJMxy/0f2xHMddd03Dleaja
	 91Deu9MPeVVikP9tpZdF8pcqSJyVXUvlHNiqaALiZueLmeRuccvBcAi8gyuHowwbx6OwK
	 ue38Aq2o4ftAslTVkllj9U2THtW95zA92q42nV5PiBUocSOV+H6MYj+CePzkrib/VZ3Mg
	 S7jqBF1yEmYo6pu8ispRNUYsOO2W13xy1GPRRPdviQH+TFD+zseTo/rYtQPnG5Cz1Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuvADYlk;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDAB5606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDAB5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuvADYlk
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f03f3631b2so27608065ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728608; x=1797333408; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pVmBphjQTu73+HfmXuJP2xhlLh9lyG+U8333/8I0/+0=;
        b=cuvADYlkr6AAhohpBkdAnkid8aq34gWzTa5lUI4hnjocHD6aNO2PbirkfJ2UHtK38i
         NA/HhLBEBVAr+7nK1ITAalg1MKC4FrxL184rY1TKK5sRi8S+0+t1Bk7rsEblmOv0rSDQ
         dpAnuZVuQ/i8541QDtmeGSzWgG3wqBVfNmDNKljH6NEDazSbTMeWJX0q/SK44pMSw+xn
         pIP1SX+3YDKrRYwpjMzwtspOTOAMGk93dVYHpDN5PSf/DD2QHHDae1vORejm8GdpROLq
         U2n5kz84Aor8OMy+MZ1gzzr3wcJzcF5bL/x1mz4ZGaQAuCV00yC61TpzQm+mqLPs13Gu
         poIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728608; x=1797333408;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pVmBphjQTu73+HfmXuJP2xhlLh9lyG+U8333/8I0/+0=;
        b=i9GAX9iOtKvXs9J/cUGPURiwyc56tId/itWWQX76HnjPYNsOJJZwfHK7lMlRuem+zk
         AyD4TTxTBe1PZ0aWJPNDX58ZLALGmKT3zF5otbK4bBWhA1EYRNWQs/OGxQjmzqAU+7J3
         HSJiZjDlfevcvHKVyW0kfMdmT15d2ackDfaXqUhB+TL55l1xvDKF5r9Q3d0xY+P8nqRP
         KeYP7boNgucDmuvATPp5RX8ByqjucUwCdHRKCWGKcdYZbNy4vYUbY29bfymU/Q92Vb1u
         wxRh62zMPECAeOI+pxTmccY+WJj5X/d/RE8hnJuP58PHj6npF+Se6GswNT6rl8fB2S5G
         xeTw==
X-Forwarded-Encrypted: i=1; AL+hErHe0dmM2HAfJIO7fr6RYDruHcyxmeK8WockPVdEcp6notGRvD7+KJXpdAhwNfpTIUFbwrZx9/KnDlyFjDg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHy0DD7PJawkeWiURNNrY2EXjI1imTo1Uv5whWszrt+dR1+Ys2W
	rGQ3Eu7Ah2qkL5Ng6u4EIKenQ7b/tEmrNjdRLr1z6IL7Fv1U9OXxV2K5
X-Gm-Gg: AZFdTZeBx5BRhIjpaD5ws2c8gLQnRKUrxJNa5FtwpeVDzBH3XAgZ3O4bY3EmHoe1fsF
	CzNvVSwHOLX6AE8Z6pEdLUWI4KmKRmbcWf3GL4E7gvUYS2eefpw8b6x9zqijNRWO/zBpQJEOfRy
	AlC888scJI+KKT/pqCXwbiGij/fym0P4bxhdDdXvF7q0mDpbMRZNWNN7Bubv42qLd6b2tsC1Cdj
	/nMy8Kw7bIOrUgAKOm6EB4gkM4s+PV5zRcay2YU552B660KXt6/PO4KUv6Le9IZJlrpuL5f2tDd
	rufl9XyLDSD3Cad67q4e9syj6KyKtWjCpIx4lO6m319J5OigiVN6CnG1AOLPR6pj+QeagSsttTS
	YcTrmuKaUf7vxLCLCYgFE3RcZVVIDCwbRARtu559alNL4iEpBxpkGOcg6/HJ/VeWY8EhSE7Vcko
	kG9TXrDtKFvbBu2HdH1+tnCwTuZgQxSuPRnZby9C4c6QwrWIPOEyPYnSgYy+phl5SAOzlaE7d/u
	qGV/UU74r817wlk+3q4R3z97FzwEMZvrdZPMtv7l0Wagii5CnBP7SzFNglSS2+uu83/KUxxlPJx
	7Anz5Dapvzmca8+E7KrUdxd44xn7mJ1ufWk9vFxH5IxgSNZ7XNuw2ibn3vaMInU/W4465rJzLVb
	kxTS2eaxE+Qj6VaP6+coXyFj6+vOTCSU3DgRI+gAirHjXSLYAhDD4y06AKgD78Q==
X-Received: by 2002:a17:902:d986:b0:2f0:6055:33e8 with SMTP id d9443c01a7336-2f1ba1a3e57mr109090315ad.64.1796728608080;
        Tue, 08 Dec 2026 03:16:48 -0800 (PST)
Received: from localhost.localdomain (bb121-7-41-33.singnet.com.sg. [121.7.41.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa33sm66621545ad.13.2026.12.08.03.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:16:46 -0800 (PST)
From: Wong Steve <shyckless@gmail.com>
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: hansg@kernel.org,
	ckeepax@opensource.cirrus.com,
	patches@opensource.cirrus.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	liam.r.girdwood@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/5] ASoC: arizona-jack: Keep the device resumed while disabling jack detection
Date: Tue,  8 Dec 2026 19:16:19 +0800
Message-ID: <20261208111622.1453-3-shyckless@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261208111622.1453-1-shyckless@gmail.com>
References: <20261208111622.1453-1-shyckless@gmail.com>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

arizona_jack_enable_jack_detect() holds a runtime PM reference on
arizona->dev while it sets up jack detection, but
arizona_jack_disable_jack_detect() takes none. When jack detection is
disabled while the chip is idle, arizona->dev is runtime suspended and
its regmap is cache-only, so clearing the IRQ wakes, masking the freed
interrupts and clearing ARIZONA_JD1_ENA and the MICD clamp only update
the register cache. Jack detection and the AoD wake-ups stay enabled in
the hardware, and the MICD reference is also dropped before the last
writes.

Take a runtime PM reference for the whole function, as the enable path
does. If runtime PM is already disabled because the MFD is going away,
pm_runtime_get_sync() fails without resuming and the reference is still
balanced by pm_runtime_put(). arizona_dev_exit() powers the chip down in
that case anyway.

Sashiko pointed this out while reviewing v2.

Fixes: ffcc84b9e814 ("ASoC: arizona-jack: convert into a helper library for codec drivers")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/codecs/arizona-jack.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/soc/codecs/arizona-jack.c b/sound/soc/codecs/arizona-jack.c
index e549d2eb2897..5e888c40c6e4 100644
--- a/sound/soc/codecs/arizona-jack.c
+++ b/sound/soc/codecs/arizona-jack.c
@@ -1407,6 +1407,9 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
 		jack_irq_fall = ARIZONA_IRQ_JD_FALL;
 	}
 
+	/* Make sure the writes below reach the hardware, not just the cache */
+	pm_runtime_get_sync(arizona->dev);
+
 	arizona_set_irq_wake(arizona, jack_irq_rise, 0);
 	arizona_set_irq_wake(arizona, jack_irq_fall, 0);
 	arizona_free_irq(arizona, ARIZONA_IRQ_MICDET, info);
@@ -1451,6 +1454,9 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
 	regmap_update_bits(arizona->regmap, ARIZONA_JACK_DETECT_ANALOGUE,
 			   ARIZONA_JD1_ENA, 0);
 	arizona_clk32k_disable(arizona);
+
+	pm_runtime_put(arizona->dev);
+
 	info->jack = NULL;
 
 	/* Start from scratch if jack detection is enabled again */
-- 
2.55.0.windows.5

