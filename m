Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728600;
	b=lLG77hilRwcxQ9jbxdUq73hbcbneu9FlweycLRkra+j/DyW2A27FOQG0k7rxvFxKqjeb
	 xpe7NlKC7pB/7zHrLY2BuxTPNyzO5Ujwd5X2N/2pz0A3TMWMFvyjXWle+xaZCx/pmYjpw
	 bL2+Y88dmhODxAAjQ59CDadevt4Tn9lisKBzc8ld1YC2m1jbv+QKgYCdKr/F7Io+4+J/O
	 kY75BRpJEfaDF+gJATbmAE2Knq2EyHS/5riJUjK+YDPwpVkLxj0OXKg0Oz3MpTWTNuvUp
	 u3iVcJ04PmqmA3W7k8GLydkgl8ahCmm+3wRRtAbhxFAv7xEtI9P8cBvoQKMzj/BFCYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x0OQXC67yNGuOwlcltu+LRt7hNsRsHnzQ3KdXuAa8is=;
	b=RoW+RWbjYyO3JDoQ+vo9PI4Qb+aQqw4l4PwYzKZ2pWAUFPoWleCSqpMmVdIQUHRZ3Q9E
	 YFhINPAksptb8WA9K6DL+Wxw0hrifVM7yrkCsE+BZyabYhJ0GFFuIUBP17UNsqiyUiFHf
	 llNN4vUhaMtmKnYg0boakiV6WUzYDKJMTneLfzB1Vsw+53u2JIt1eFOPRGOvrU6Im0e0C
	 1p8ZuJfWdsc6KRDsFr3wI3kVmqb9HZ+qf6ToqO+PxI2sxsLazwcK21NZ884j9VVGSbw2R
	 zqfbDV5z1TSRJOxLKkr7Cu+fbpT0RoGy4wlN91GwKUUWKR+pKMkO5eJWIo1RnVyE0vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGRhiL3l;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D75606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8D75606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGRhiL3l
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0426a65e0so25821635ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728599; x=1797333399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x0OQXC67yNGuOwlcltu+LRt7hNsRsHnzQ3KdXuAa8is=;
        b=yGRhiL3lcP9TARDLa2bHQ1SWeQbCf89+/uGJ/rJJC1C998Gbsl1XejRj44nxL/nqqb
         Vhe/wZCXf1nMXSdqA4JlPm/LBPh/DLcRsrClAJ6hakvihkRB0dHZ7Ihf/mEO2ns2lJ7U
         5lNMmzMIobOJm2HJzio/JCclZ1Wd+p12E9r6t9jqL6XUXHbtO1JAFw0cZSx9cZzQ897X
         d2fnLD2zUB+iYuKNKx6Dw+TK3W8mC2BS6EtI3kn+JpC6FAEbpGYz60zmokT7+XEl05ct
         QAiqtwa4m0MrRz7zqx87/YKI3NjKELz7P+IUQIGQSLv+fzAnWCpAg4PfC5axhfht4iED
         +CYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728599; x=1797333399;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x0OQXC67yNGuOwlcltu+LRt7hNsRsHnzQ3KdXuAa8is=;
        b=F7SUGAzknzT8KPkwPSYVno8cF3TL/4RgyHfgjUCoW8zm2n+fyK/csD8tnxBIywBsRp
         PH6u1QYe9vOitPOyqzjvdIM1JyZUYXY6FcTXrxJg1HMOiTSZp54oceIABK0QLvXOogy6
         9T1/iCZDRz0jOQlAJ28bdzC6N4HxNG1qu8AEiMN2flYGS4Mu/JGyFxfSpSJNFNs/wtV+
         E7j2xGptrJXnVY4LIqvVXv5BTEOWjuRlYkuUgALZrcaSWeG2e8DiZniG1O8Aak4nAqtz
         fq5kI7pLyWlsWq78SCJ96qe89IEh1L7owcC6uBoq3NqmLm6Dw/b8kU3mgfgCrboHFTL0
         /gqQ==
X-Forwarded-Encrypted: i=1; AL+hErGXqlqdUSKIIgJIUJOKNOEo9EdeEcMR+alglalPYvCNZ4Qb4H8yxzreoXVsJUWddOB1RQ5536U/rAT/jRc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYA0HGBTDwjrADT03DT7ewAj3QsXVqzm3y+b9OJz/5m11FDZFP
	jo88GotSflWxNXtgMWj/q8ftbaNsJwSu+7whjK3f1U5df42DNxnbtFuW
X-Gm-Gg: AZFdTZdUCTteMjohyGm7aNkkgJfI41ZXuApxEcxfvBwhrkX7dxVAhnxcHgBUkNDHn5l
	eDE8+coasXORjGTPzVESqyLW3Qlyqe28CoTcntz55Ij08vwcK8l9UmXTdnFAKy56HBnMa2rP3Zw
	r9nOgpJXAYI25MJhPxGxLY6eD1Pj/xbfnC5YtuNiNg+hCpTs4/DzfeO/qgLv9uixTMrjqglsDO4
	tYQi6BK6sE/ZDVuRlLVNafzCS5ECzP2Qbqo02Li8bf665o3z6N49dGL8fz6r35eGttj2/+MQr8x
	CbiycyyyhQmJRoeK1ADDD/NwNI8ECSnH0yyM3pI3V8A1vRURCM6DjPf5ukPlpnk0TFzhNL9Vi/5
	wTIfTlwZpF1p5cknrEGjYMzCWC6FCw4VXGS3ksGPejWdRpn0no58cYuJ+x48piRmfN2IMcjU0Wy
	Fg0bBmkSmL++vt5A41zcy0/uaxSZA7cAuoty1uf3RrttScPRikFqF/1suf3Mh3nhvB/Lm7YFkHr
	V7wD3FhNWp/feE7cm8ErF6GKbfoB/R8NKiA6kL85yMjfpsHSyCRvEKSgyRwvBkUL+fMPACcopLN
	gW/+MnmkVJhCXGgrO0g0RfokPS84I+vfrq0aYVDibA4SHVaf4vXQs70NFl5Q7Aqo5UCxa8Ppay1
	vXxTvUAdbQKF61QRod1GZmF65ks7LsQsGMKXrqjWo7z3Ejy9hqTo3q81nX5NpSw==
X-Received: by 2002:a17:903:41cc:b0:2f1:8c0b:891e with SMTP id d9443c01a7336-2f1ba0c873cmr122477995ad.15.1796728598812;
        Tue, 08 Dec 2026 03:16:38 -0800 (PST)
Received: from localhost.localdomain (bb121-7-41-33.singnet.com.sg. [121.7.41.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa33sm66621545ad.13.2026.12.08.03.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:16:38 -0800 (PST)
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
Subject: [PATCH v3 0/5] ASoC: arizona: Disable jack detection on teardown
Date: Tue,  8 Dec 2026 19:16:17 +0800
Message-ID: <20261208111622.1453-1-shyckless@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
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

The arizona codecs (wm5102, wm5110, wm8997, wm8998) keep their jack
detection interrupts requested until set_jack(NULL) is called, and
bytcr_wm5102, the only machine driver that sets a jack on them, never
calls it. 5/5 adds an exit callback to bytcr_wm5102 that does, as Hans
suggested.

set_jack(NULL) ends up in arizona_jack_disable_jack_detect(), so 1-3 fix
that first: it leaks a running headphone measurement and keeps stale
detection state (1/5), only writes the register cache when the chip is
runtime suspended (2/5), and leaves the wm5102 rev A MICD workaround in
place (3/5). 4/5 fixes a use-after-free of the micd-pol GPIO when the codec
is unbound while the card is still bound.

Hans also pointed out that bytcht_cx2072x, bytcht_es8316 and
bytcr_rt5640 have the same problem, and bytcr_rt5651 has it too. I'm
sending fixes for those as a separate series.

Based on next-20261207. Compile tested on x86_64 (W=1, no new
warnings). I don't have hardware with these codecs.

Changes in v3:
- 5/5 (was 2/2): drop the codec changes and add an exit callback to
  bytcr_wm5102 instead, since the driver that sets the jack should
  clear it (Hans).
- 1/5: free the HPDET IRQ last, after the other IRQs and the works, so
  that no new measurement can start while disabling (Sashiko).
- 1/5: clear the HPDET status bit latched while the IRQ is masked
  (Sashiko).
- 1/5: hpdet_id_gpio is not reset, since a516c1f40ea4 ("ASoC: arizona:
  drop unused HPDET accessory ID support") removed it in for-next. There
  is a note for backports below the --- line.
- New 2/5: hold a runtime PM reference while disabling jack detection
  (Sashiko, on v2 2/2).
- New 3/5: restore the wm5102 rev A register 0x294 when MICD is turned
  off there (Sashiko, on v2 2/2).
- New 4/5: put the micd-pol GPIO through devres instead of in the codec
  remove callback. v2 2/2 handled this by unregistering the component
  first in remove, which is gone now (Sashiko, on v1).

Changes in v2:
- New patch 1/2: finish a running HPDET measurement and reset the
  detection state when disabling jack detection (Sashiko).
- 2/2: register the component explicitly and unregister it first in
  the platform remove callback (Sashiko).

v2: https://lore.kernel.org/all/20261207-arizona-jack-remove-v2-0-1b6e02205b07@gmail.com/
v1: https://lore.kernel.org/all/20261124-arizona-jack-remove-v1-1-11d8ec426a41@gmail.com/

Suyuan Wang (5):
  ASoC: arizona-jack: Finish HPDET and reset state when disabling jack
    detection
  ASoC: arizona-jack: Keep the device resumed while disabling jack
    detection
  ASoC: arizona-jack: Undo the rev A MICD workaround when disabling jack
    detection
  ASoC: arizona-jack: Put the micd-pol GPIO only after the component is
    gone
  ASoC: Intel: bytcr_wm5102: Disable jack detection on exit

 sound/soc/codecs/arizona-jack.c       | 71 ++++++++++++++++++++++-----
 sound/soc/codecs/arizona.h            |  1 -
 sound/soc/codecs/wm5102.c             |  3 --
 sound/soc/codecs/wm5110.c             |  3 --
 sound/soc/codecs/wm8997.c             |  3 --
 sound/soc/codecs/wm8998.c             |  3 --
 sound/soc/intel/boards/bytcr_wm5102.c |  8 +++
 7 files changed, 66 insertions(+), 26 deletions(-)

-- 
2.55.0.windows.5

