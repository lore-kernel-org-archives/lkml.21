Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302062;
	b=taqx1zK3lCWSHCxbm26NRpNWVGXFqJRNC0azYaxH0vtJWrpe0pIbOHurF/PToAO+JRG3
	 IsKz77btjfl5hw1OCtNY+jk2FWoJrZ+1oAh+gRgPV+6nqzoEOluQ2WfePOtrtnU//LqqS
	 K+ZdrGAQdJY38eHZBKuiPx39k2AnqZpytp+r7YrbMCAVlSfXQZVkzuMZp8q/Rl5Mi6L9t
	 zHo4nmS2TJp7W1Ql+HfXB0pBUMBFo7X2zHGjulcdzgAD3OldRIdYQjlR34rhtwHK51E8Q
	 zFOWUZYLhicYspkWSpAWRgtSJ1i+m1shxUR2dH1rnCHuOj5YHF9gNAPFptx5Taj/Rww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yFhMSDSowMyLpc51o8lQd299L/NvqPa/UPUKDP1ywHc=;
	b=WuCdpAS6Fr/F8/Yry5zp8lgA1Xe3rO1UqXE5cVKhweLQSDz2i0/IK92MTKj8AaifaVaN
	 uOXuzi2YAKF37rWgeq+g2u8NTKmT1guM40ebdGMAR5ZCB0PFblVWyT1Zh0MeGOZT6n3yH
	 +46ugnWNbWFViObJZztgWSyhMAyk9LmJpE7xTu+UgPolisO7LdZMJAd+EAXNP0Dvsr2VQ
	 FwITNIWPYr/11Iu+0ENCPy/AUkhxrRft0SRnWgSm5YbFxM3+mpv16P5A8PMSxchHh/Agm
	 zA5s6FoK6XBdpmS/KRHAwPYz4WXeJbBKwkwGOMBirEmQrX/3Xi4em0j4JQMJDDKmh4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iKDg7lqI;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68529606A6AB
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68529606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iKDg7lqI
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso144755965e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302061; x=1796906861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yFhMSDSowMyLpc51o8lQd299L/NvqPa/UPUKDP1ywHc=;
        b=iKDg7lqIDpNaIYLuQED0dk3VBUuXOmEv6TOVX+fjXqjhu29j4Ou1vH4650uhgPPtMv
         x53I4BT9dazD05XyDZUiwSX3x0iwPk4VDHstCiIxEuXFERS9uoOjbjlL102+UrBwN+Rh
         M0gnj9LI1UB2kBYXel3pTJ+LEDPL6lcyols2Xf4pdc8V5207uYOdNfZp3zOk9kiTvAes
         CLiJ6GCPHG+5aJjhYIC2a11vT50AZCId7eFAWwvf8JqNCo31VV4zLFMpy/o/v0Y2jrlY
         XIsmdVSH3Ev2mqXUmMNwFVfv4/NVNrWRJTCvV3HuWvTdh0OQhovUzAozb9vxq1aR37vf
         pnKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302061; x=1796906861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yFhMSDSowMyLpc51o8lQd299L/NvqPa/UPUKDP1ywHc=;
        b=d7es+KdTc0PmgK64Q6Y0DOAOnc+I/58LJVBAfaV5DqPY53MXSv0KBP1LdcwE81P6Y8
         U6M6LI/IHeathrlAAhLklQlzstRzcC173FIwKu6y50mTzPFdSwf4gsK0ukzusfPm0UNT
         c6t3b4EKxp0cwOYrQDl1KMtKVykq0nrCFwLe5eNhNszrHZyO9eh3SbzxOkUZcvVxcqxZ
         FXFECApmc8mLwlYwAywYcpWfPzu/wHNGJG1KvYnqNkVuWLGa9+oY9dUKT5y6/p52Ph0t
         5yACFVEJnWj3YXSeU+OpFXIne9RHMgbqhjsZ2WNv4TcLFJdXywxQZLDlIjiguXkqDwPM
         3/pA==
X-Forwarded-Encrypted: i=1; AL+hErHOI5VeR9rkf4WNUJejzlMip3QvOTFNr4b50PUq7Bfs/rHzazerFI3llXjSuYYcLRTz7Ml1F7wu8q9YLVY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vYDIdiCqZxkapxRvIuOGtbMiXvgLA7jFr/ouCooTFPCjFcS/R
	w+9ujeAgb5bzBeSNbmpqmBGgT1aBQAO9EVp5WksA2Av4jGYj1InpDixe
X-Gm-Gg: AZFdTZfgjQ+MPzBwT7GhALCYOttghOYQRP76nXQP5fggEk1+y4nVuLFhb8IrmccL+ny
	87698dMnDW1ipL1QxNke+y15pg6K5JGdVNK17H/VQ9lIOe2H15a2o6NWjiAp9E3JFv4CEzVa5y6
	dCFyFEyItzdLKxtXpcritUzYnIYaFDAqWZmPW4b9/NqKcpN4IcgXHYhv9kQYjBGvQ0sevpc/oRl
	xhPhaK9Nz0eu0+Uu/GRjxAs7HO1HdPeaOJzr6KPl0UfO1Z16UN1cwc5+rxGX1HmrA2CBoouY0eu
	ZaROjM/J25NRCOkCM3EQyuib9x4wlunQr9vp3Q056LYZZEzZDns+qyWsHsglHn0Gka+KQMS8htR
	6JPPNFgx2bNl2+in7/5bs9ztB4IIZnKbwVXipt+cRKJeIFJ05anfGCD675wnHhkbV4Mm1ndk0Av
	sVbQrAYNIqp0EsxnP+4TqJux6DE8KKZtxuK7/zLvWWhHgBDs4fgHrxLmeLFs4Rjka/smyAIn6S2
	x3qyryDCwCmaMn3ztiEwgmXR0i0hivBR5oCSCcUch3aLCw9YKckbCcvPQBKGipYYWwXCqaXxSsg
	kw6uylD4NezUU5lTtDdnRV94TCftOigOUn8=
X-Received: by 2002:a05:600d:18:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bbb6a53868mr329891195e9.18.1796302060852;
        Thu, 03 Dec 2026 04:47:40 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:40 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 5/7] ASoC: nau8810: Do not configure the PLL if freq_out is zero
Date: Thu,  3 Dec 2026 13:47:31 +0100
Message-ID: <20261203124733.2101884-6-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203124733.2101884-1-mehmet.fide@gmail.com>
References: <20261203124733.2101884-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

When a stream ends, the PLL or, with a later change, the system clock
may be set to zero. nau8810_set_pll() then fails with "Unsupported input
clock". Return early, as nau8822 does, but leave the PLL power to its
supply widget, which already powers the PLL down.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index b5b18994ebaa..1a309d5c7454 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -561,6 +561,11 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 	struct nau8810_pll *pll_param = &nau8810->pll;
 	int ret, fs;
 
+	if (freq_out == 0) {
+		dev_dbg(nau8810->dev, "PLL disabled\n");
+		return 0;
+	}
+
 	fs = freq_out / 256;
 	ret = nau8810_calc_pll(freq_in, fs, pll_param);
 	if (ret < 0) {
-- 
2.56.0

