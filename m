Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643595;
	b=I1TsfHrGkpR9p/mjat29xlLfIrykUoTIPc1btIGgc2QzmDyY9rcOq9dKN3RTTvvcT8Ty
	 0Zw9pRF5NVwPeeKt4GAm+g5alIr2YkJZ6gM20E9rXFbcmH3hptPcYDN5bsZ211GswZ7mi
	 53k5cl2RwRVeAh1Lccwzkjw3KUW1vP4wt+wFvEFi9w8fdAuODt+N9NNulae9w5fI0rsiS
	 7JAl8BDpdht7yFJzaocMnQDEWoV0G6TXZhM6EEqWitrg+sGPBdXhrfJM0UGiRgbcaGNGT
	 80ejrJmvJaSQg1/QwPb9RyxHudQZhnB/SlvZXH77fFpAKUy7xvVfb53+LErKOYgWlnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zVPQmcsZqzvKE7skUvExYKeHL+eDZpKC9bfJTJLmoSM=;
	b=X3FAVPTf6LDD023qPEsSALR5lK3uRQK/kNEdtkxngPQqeerHHULqS5kQUJ5zxcqvDzuT
	 yVlDh88oPg/lZ1oJoGLq818rjwnl2Z5r81yDHK2uuC1SqAii+sm/xfi5Todx3LBclKFRg
	 na6WqbzrbOAWKEN6Tm4vgHV0DUSDr8ynb9LiE6gu/1p1fogSjff/ikz0YTYeokqz/HlmI
	 Kyj0RuW19zGUVXqHN4CpNkhSNLT4SF/X9hrUV8+teAh5vAK8h1NlwMHUS5OH5aov9r7dM
	 1vsJvLtVsXhCPLPddIYwNfoAYD8OPbknsBdpekMF6B14/qbDUnvTzYXGdlRR3wDO0BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifKvvzWO;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F426606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F426606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifKvvzWO
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f066274caeso18220735ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643594; x=1797248394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zVPQmcsZqzvKE7skUvExYKeHL+eDZpKC9bfJTJLmoSM=;
        b=ifKvvzWOzCUUS45njewJhljELcYbOepeRpp0Ey4I7+pGyzP0ovchUBJpx7DitmbPKb
         Nh7aOv6kIhCH68vfttaVZvzd9R9rjudBDIlBet7qrx6Rg1Oi6TwmmjPWix94s3HNdXio
         bumWi5qfxiDNrU1D3CMykXZhznYel8j+2Vg8GSVYkGJgtxUfxLvI2kY7WBvN84tuNFxE
         cqp0M9P1OFeaitUrasdgw4igscDdjzrPsBUAh/9L/keb42ARHon0rbU1fksm1iluPdH0
         g0hYx53WZpqjWyKmnERVDv3enkK9INAACWkHrwZaNGCSrGSC65wwzadPay0nJXaScrof
         +QKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643594; x=1797248394;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zVPQmcsZqzvKE7skUvExYKeHL+eDZpKC9bfJTJLmoSM=;
        b=Sic0wE0WNF7JFpKGRc4JFlz/e2J6GWN7Bw3PiF9+A14Qb4jtleyv3l9fIHLqtH25kz
         P3kPaJzb54jToFoSSqIo9EqxLZ4zZZTavsBPN6Eh+B50hHrVxhhELlCR7+RSzmH65r1j
         yVGDLHP3CZxs0gZZDkoEtFyyxB/n/kZD7HKUX/Xy5cFe/jvD+yAGRGAvotc3Eads43I5
         wcWW2CrA4Kc/0nCc6XNPs1kBEFCAWyr8TLgVgjKb9E/nTdBgJnY18BEQkQNl9cJPepAE
         YeI3Vq1mZFO0O2BT0o5bRlZC8NmQt4OVxbWVXWajSb+6i1VFVtjLLMCK3ehsONuGFaGx
         5qKQ==
X-Forwarded-Encrypted: i=1; AL+hErFOjSWIrTJMhNirv4FMVlJUFK3drVDKeEMgJkEFPvNqjvyLVE/fqbgmB0SQGVw2nuW4QCEd+XNi6SFHKgY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUbAYYAi8LfVk9lYMpztzA2woTOZMsYtp30CkctiFgI6Gc4yfm
	m2didj9t7hEID8jh9P33QiI9pgQHGTWtadaK5dCzMoWoCzT0JYbEdYVU
X-Gm-Gg: AZFdTZfrf5jazPUkhOa3okcZn+UdDKQRQswnXjiELshBuThQhBfc0SLGnnoHJUPwoEH
	BSDCKtL+UNtg4h/Oz+ZqSiKOhA1AFOK3zF4STeu+2vvqraTZjpnyQrLvVWll1xMEPow2IpTP9l7
	Fc3pOoAC8kJn0zmZArcxjFNy1V2+xBJsWlMo4UUwC/NaRVTGuFxzQJGHnkH/0kHfGHuwr2VhGbs
	9QiYjfZm9Nd9ewjbZu9ucqj6xG8sfNivNaySvOpAZ7ZOxrInUWZkLqWe6sAT9+ZPfHNRMRZq7Ii
	E6N2ISeq3Ye5AitTGhjA3M8qf0WsXVnuM/Ss+Ns1HnzhPg4koT1nT2NIzLVY5NfgHAqBdYViVvp
	eEP852Y5nTdyqlK5G2P36P/gpcctrja0uWTUs0KWEx9DvnHOarReUVrcVK+TWQg6YqEQ1FhGGEk
	X6TYlYnKa2OvoO2Jxaa3YsrJwLeJT2DfgFQ+J5STkrmYtFuofTQwtpUHs085Zm7kDbzQwJoPyc8
	q9uDiYlYiISN9hJQxX+eRlmluHyOZ9aJeDGFI32nB85aqWG+pRCM1AvKW8Rik7+yMwWl6jXS1xt
	2PI4eWkjuutrjmXlNq2ZRNW2tTtPGgUYYW/UGPaX4EZhbyc1l1Ub4aRgLLiJNIvYc0IKdvYxqN0
	D6/10KfPj/TChzHMj98tBjwqG8xXIrohYBfHRK3wCMqtg
X-Received: by 2002:a17:90b:4f8f:b0:3ac:bfa7:b079 with SMTP id 98e67ed59e1d1-3b5e0537856mr8712963a91.7.1796643593762;
        Mon, 07 Dec 2026 03:39:53 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm17178836a91.0.2026.12.07.03.39.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:39:53 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Support Opensource <support.opensource@diasemi.com>,
	Linus Walleij <linusw@kernel.org>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	u.kleine-koenig@baylibre.com,
	Arnd Bergmann <arnd@arndb.de>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	amade@asmblr.net,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	Tristan Madani <tristan@talencesecurity.com>,
	patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/5] ASoC: codecs: Use devm_pm_runtime_enable() for I2C codecs
Date: Mon,  7 Dec 2026 18:39:21 +0700
Message-ID: <20261207113926.491450-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

Use devm_pm_runtime_enable() in I2C codec drivers to
automatically disable runtime PM when the devices are removed.

This allows removing their remove callbacks.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (5):
  ASoC: codecs: wm8994: Use devm_pm_runtime_enable()
  ASoC: codecs: wm8962: Use devm_pm_runtime_enable()
  ASoC: codecs: cx2072x: Use devm_pm_runtime_enable()
  ASoC: codecs: da7213: Use devm_pm_runtime_enable()
  ASoC: codecs: rt5670: Use devm_pm_runtime_enable()

 sound/soc/codecs/cx2072x.c | 22 +++++++---------------
 sound/soc/codecs/da7213.c  | 20 +++++---------------
 sound/soc/codecs/rt5670.c  | 23 +++++------------------
 sound/soc/codecs/wm8962.c  | 14 ++++----------
 sound/soc/codecs/wm8994.c  | 18 +++++-------------
 5 files changed, 26 insertions(+), 71 deletions(-)

-- 
2.43.0

