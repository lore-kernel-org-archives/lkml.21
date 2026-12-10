Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909002;
	b=ixfDO9EvLSP7oFo/KuSPJcMgMV6Mi78BXhFsJXOqsU8GThQjqz0DQpJ/JHMPjc+nOwwM
	 +25S+SLFC+0TKOBLebLOsKzqJFelmCc7OjRzIXVjZaPu8KSuJLPQtx63CIEDzNFzxiIqv
	 VLHpHtvgYZr5UqL86YkYIE2LdM5DxJ3u4VzjdXyXZvymusSjkukVhYuxrS6LWPrh4C4KO
	 CiOUBFOsBY7QyuIYd+TAx8ZaRbbvKQRgJGR2FzCwgS9TE5rhnvBYyseUD3xu7Rv7LjGsl
	 Fstz6AFHXmyoKrAONupM/62VibatbO2wsKRThkkVO5I+7tPv7dCGexl9BF62ackBEfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hG/yg7GQUXmpsuRRuEK7rLw9RvwF3mvR2zfsgrLGiMI=;
	b=KyxcWJYf/sqYku6DlwoMIo6zybf8aPzBNTAnuM6cA+ILdNoQFQmEVrrmvzsWoqpO9kko
	 brkUuRSuktlX9C7rUGECDNJY23pkwNOpPj6MUcxF4IRmJrSRTBe3pHYAvboNkfUcVEF5w
	 vJcuXhGcittauxNQUdhvSWuYo/SogoJCiSodQH/XKSJq+0I5xPoQorU2r5pFsEJvYVpG/
	 v1aYYQUnbwELCx1rUvG2bnyneRBzTxStHZTm1hJ2xrbU8WhwVPHFlQZjqvkPtSyyM0Bjj
	 nFd1qTp3ourYjNFdmExJu8NxdG3pIYX/bmkdOMHUDAwiq2KdzmXF4lm9MZvrAh9Wo5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxzrdcJf;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC89606A336
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CC89606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxzrdcJf
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso18105655e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796909001; x=1797513801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hG/yg7GQUXmpsuRRuEK7rLw9RvwF3mvR2zfsgrLGiMI=;
        b=VxzrdcJfQ3y+VwRmruILJg1JPTaEi+v92JdIX8qqhJgsZkzpnBVTypJ4qhW1IY8iaD
         1fE0sL8YvDMniHwTER3VJA7KAO4BL1AwGGdnNuZN5C9/cfJaywlVEf9kES/EUzHi/wih
         kWvauPAcbNNd/x8bFuAAo4jXSNC1uDZoKe5zSVbcTbw3wCI5DUfqm8Mij+NVeV0fITr3
         TVeYzm2oFuKlJDxf01n6hLmx2+yKN9osNqTZ9+OmQxv9z/gspSCfM6epqqyFkp4qoeNP
         UJ8Tfqn/qohUnUrunpI/y9TLrv54rVLGAERj872vR8yzoukheli0yUjH725f0Fg+FeCR
         9T0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909001; x=1797513801;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hG/yg7GQUXmpsuRRuEK7rLw9RvwF3mvR2zfsgrLGiMI=;
        b=BtbgBONigmQu96H6eWz1GeeuF5jPlCexliheenM9RpOyYSNhmdhFpPWFArDJFAghy0
         DzNBy+xt2BxJ478Ci2qyf6eH1QrwtNqnFc/LgDOpidW6bfwiYLmpV7fIS2HCL746awXO
         AbRCGYSkJyxmMhErQw85Geu/0H9ec4Eg78UnK1hi97UhAf2G8nUi+MU7HAT7KbYkK8NW
         4/MNSL2spgNrFhvcnHWK3bTHUDCxjarY8wOa434ley4LWjcl7G89PNqJeSG5MbTgfmeh
         wjNHWqBQ7VIDyWBOzVbrp2xGzCdT9aGVNNldzgESAW7czMwvgfKNYhms7OtcNoQhSe/1
         MDBA==
X-Forwarded-Encrypted: i=1; AL+hErFBOS93uBC1fPW3Lb6AFIULlaoV7O1fjunFy2/kf6qz/b6k+6VDCThtoKotLeZFQ6N6SuhXC0CtcIk3Vss=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ighyXXXZ0VrrXXVathsnmcmAQrAH/QjZk0azizbGj00wsDjzn
	+j8QZz9VVKlbTV128zwXjJ+lf6EbmCFHq1K7OC7mlpCQgce0gLKbZCtH
X-Gm-Gg: AZFdTZckVuAyWwpBITYDV96ox60quld4nq7ZM4le2yEpHpTDnGtSDP3kWC83mCVuyGr
	Vwv7FAZIfKYZda2aFrxalBQjUHHLSu20vU7ae6P2MPf/Va1v12AqMuLaETK4q3GqWBpq1jEI+FH
	tKwBTaKp8E4XS0cY4keyrlJ8UylvrLTY7JCKe84e/7g7VRs/ebS4XO86IWDclLnv9EFAevt/jX4
	B50XPVf7XlmEatA7w2jmIs+mCxBTjhHPIAn+VRcHnk1uD49zEDVvdhur6285kldXTibGGI9+qOy
	1PkQtPxckgV9lNJ+SCbHeUpii3QjhGLG5RKXSv8/Shdi+TzjpMiAxfIOJ6bZGgsjvLH1IMC9zmg
	3YBVpGlTIWK/RBPRAidqCbpTsupOjQJlVK3DfFHTW5jJo2L2XqSDtvTwlYaHE38e5uLqLq6YRZC
	HPaWDrzuro4FDt1IdKYtsqDOtLugkmf3OlSoBHlMj6OHL99pEIYuFLfMUyjlPsOOSr02ixmgHgx
	lE5UeNoOSxslX3oVCDjEBmq3/HuA1KzGsC1I++u1n/J2TQhDRZhVEQXut3MWgiOg1BcGtagX/6b
	mtJcfj8/E9h77B1PvvtLOPWR6keO5L0mTe0=
X-Received: by 2002:a05:600c:a087:b0:4bb:a5f1:fc5f with SMTP id 5b1f17b1804b1-4bc0ed3939fmr114540445e9.26.1796909000819;
        Thu, 10 Dec 2026 05:23:20 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551bbsm58157695e9.2.2026.12.10.05.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:23:20 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 2/3] ASoC: nau8810: Turn the PLL off when freq_out is zero
Date: Thu, 10 Dec 2026 14:23:16 +0100
Message-ID: <20261210132317.3605139-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210132317.3605139-1-mehmet.fide@gmail.com>
References: <20261210132317.3605139-1-mehmet.fide@gmail.com>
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

A stream on MCLK sets the system clock to zero at its end, which only
returns from nau8810_set_pll(). Turn the PLL off and forget its rate,
as nau8822 does, so the next stream that needs it programs and starts
it again.

Fixes: 04618f0ed2b1 ("ASoC: nau8810: add MCLK support")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index 1b462042a110..87ff5011b3ea 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -568,6 +568,9 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 
 	if (freq_out == 0) {
 		dev_dbg(nau8810->dev, "PLL disabled\n");
+		regmap_update_bits(map, NAU8810_REG_POWER1, NAU8810_PLL_EN, 0);
+		pll_param->freq_in = 0;
+		pll_param->freq_out = 0;
 		return 0;
 	}
 
-- 
2.56.0

