Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002599;
	b=YBB2dkfRt+toNMxUItuIXtZJLdly60QhNWvczhpeK3vqvVjsoMN47z72gILoGZKmfviY
	 xpHKyR4mQZW4CUw2NhU+TBG5eLtGVr2ictNGPwP0wSWf414Nccm/OygdBNk7+SQeS7Ugq
	 9tf8dZuESwn7PWkxN3Dr2TG1KgA91bPa32yuyS228orlUkEUbIwyIwC7Cx47xnIBYtlMB
	 35xgd9gWTXp5F7E4x7yRrr3j4pik+GZvgFflACJ6xl/2lB5+iVeXEd8tloRwOHCdS3Vnd
	 qVJpVEXr4TpexojpI6unzkZU2t6Rbv9cNoCY7BC+md2Sv5Ure2SX+Jiq6igXGzIz0BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Jjy2WYdc/82gOntlRhFgWTqzRI1kyXgrFy0cNgLljIE=;
	b=2WmgP/QA8uwp4ZClNJrtmLjktYbRrZc5wQgU48IP/k9q9sz0ezQ1rkm+ZC84ZmIu2jGi
	 qi0b09ye5ZmUFj+2S9ocgX6gyxoulqkECF9b1+7fIHaf5TVsoejWUKyy0Gy/7l7TOscBn
	 oCDG/BylvM2kgb90He4+vBv4624/skXFYzLvgTKzo2GnQVSNjN4TJEPuQkehau3nLdlgl
	 8HKUf/O7RWeifkqkPJbJUCOc+mrut7Yint9sChUz70S3cGzbAbLlPBnMsFV7AAIqm4/Ks
	 IGKQxSAzVw3kxRFZczef6Ew2lQJ34e4W352CyivzOvU1SY7yoVblpFeRoVhUsjeutUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AIaR1Y1x;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F09606A330
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3F09606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AIaR1Y1x
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so5938325e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002597; x=1797607397; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Jjy2WYdc/82gOntlRhFgWTqzRI1kyXgrFy0cNgLljIE=;
        b=AIaR1Y1xwmEJESsYvsPpMSOLM7rnkaufrekJvHMpuf6UoVwGCsAK89WUNxpTauW0A8
         FMOH/hpUYuPP45Att6ry0uaKi8GH2YJCFFSD4TXQ+qmO/5zQskQfkNHWIH03aqxYgk+9
         DkbND/az8tfl/ZFOpQnpMW9yLe6JUc5gkveGgZiJIxuWB5MLsaWSYTiKBt2bAp4giN73
         tO5fyToNKzsM34bpY3GPT/lB2KnhbiXPdqq9fMA2tYTndXT2nm3MBuznF3B9GFZWdlUk
         du0KPGVOD9mAI7W+DwiSpwCCnE1obiafQXbNCUHDbGlK+dDY2UCBPBmZYri/Ov29x9W1
         ifvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002597; x=1797607397;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Jjy2WYdc/82gOntlRhFgWTqzRI1kyXgrFy0cNgLljIE=;
        b=xB7QnaoQ8c5PGMy/skSMy8OCroLaMNrnk0exi6ndZFw8wIFGp3/P29mcCeGVyFVA+3
         0neKrIpbr4xNeEKvPmCovJOUZYgrKsWl3VJijhfW093LoPx2h2LEJPjeL22es8ajIRVK
         pPSTAX0nkLkLfCsgy1qvnWjuPx++vlBiDv5oMtWfdDZc4gVleMfB5Yh/eOwM6WCXxXev
         avHNcsfkI/TQdaRpR7OQU3fanFUh8bLLZxJP9gWzK4qV4/ME6dc+I53u0Aj5S//Yywni
         oHUQ1UVv9lcezrE5ZbfBRCPCEyMCTG1HrXvGPt27+PIetvHv8uDVUKqaB6XKJQ03cOXe
         O1Og==
X-Forwarded-Encrypted: i=1; AL+hErGyq3iL+6yTzGJd7Nc8px7TCxR5tTJ47YDYLyI/BguDawOcOe9Sn2RQCGikJQ5srSo6SHuoOnC+GcC4dAA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ARRj55h6GA+E925QaNOQ8P4dN1kcNKPURASMGJzPjL9cQWcPA
	rqsD2kA5ucns0NEjeCBBaAexTIlObuODRlSGIHtgdWmh9QC5gvlmBId9n0inRw==
X-Gm-Gg: AZFdTZfaj/yBK3I1S5F8ZFDdcDD3Tq4KceEBjLLfUe9wsyNDN1ALqhmqFwb3aRpa+CH
	SL/ne4k7di5wa1w5hmS/jfGNqqg+k8G22uuxyCZTZk2jdECt791rgE0Bvl7nlEFun9ymIysbLO2
	hgrlZtBy0OXkHqp+xfSPjYV+j99jJUbdrfidfsc1yw5BIvNJfLkm5pyL8aXy1BIoqu5J739Kr7X
	y9x/QDco1AlNtlcz8pVbWwUVUk5Pk0fqB3CAq2qD4Sn/HKv6BysZmcDaz0JbXYetgm2JpGVvzb2
	NciIoYmRnTsXSlGGhvIqnHONYkOZRRESCY8kAJcKNpkNWhXWnNSpxS+/TNIgZB/RCXoRNBkrHEK
	IItzYEkRjP7o7F6kf6BRguMQuZ804Y1XVahe0tRY7cSq+Zi93BI4m0pT66dCmDG2riFrtfvm8YS
	RCreH+7LipUP/KExAxkCT+b6EMAHytREZD7ELb8h1b5p2R51olGONZxdRs/8R7DerG+ltDTI1TD
	bkCLmkokwlKWwWYzAHfNZ5F4grfN3/bMJvjgrFRIZXJ6Rjkduiy/peOmoD2RMzYAdSSndctAgKX
	Ffab+AYUROBzxub0bv7E2BkwnjVVV6bQ/RNn3EbaFzwzqMIzUqL0DVnzeAztd1sPPQ==
X-Received: by 2002:a05:600c:a20d:b0:4bb:781f:6067 with SMTP id 5b1f17b1804b1-4bc279a1c15mr39029935e9.1.1797002597007;
        Fri, 11 Dec 2026 07:23:17 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:6b2c:c0ec:6fdd:b788])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm41615075e9.1.2026.12.11.07.23.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:23:16 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH v5 0/3] Add RZ/G3L HS400 support
Date: Fri, 11 Dec 2026 15:23:12 +0000
Message-Id: <20261211-sdhi_hs400-v5-0-d885ad14bdf6@bp.renesas.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGAVHGsC/3XNQQrCMBCF4atI1kYyk6RtXHkPEWmSic3CVhIpi
 vTupoJQUZdv4PvnwTKlSJltVw+WaIw5Dn0Zer1irmv7E/Hoy2YosAIAybPv4rHLSgiug2hIo6z
 RACvgkijE2yu2P5TdxXwd0v3VHmG+vjPVMjMCF9xpS95LQCWanb1sEvWU27xxw5nNrRH/eyzek
 4JQt3WQUvz0cunrDy+Lt6rSBhrjbWV+erXwqD68mv8HpdE5b6xrv/w0TU8/pwJAaQEAAA==
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797002596; l=2978;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=FR0WlNB2mv5z9J9bI/2c+oAJA5J9vR8odSVWXCqYoTg=;
 b=EtFJmGWKpvOy+U4cWL+A+WiHo7iCUFF8Kpr5SO4YIuiteBanjxMlvWG+3dgoma3uEYOTry2YQ
 px0BEz63TFED0SCCYRgJzlpMB4xf3aax4nd9D8zDk4uTmAlTPwv8FAF
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

RZ/G3L SDHI IP support HS400 and HS400 ES mode. This patch
series aims to add support for HS400 mode. HS400 ES mode
support will be added later.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Changes in v5:
- Dropped the patch Save and restore IOVS across suspend/resume.
- Added new patch 1 to replace the TMPPORT2 magic values with
  RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_{3_3V,1_8V} macros.
- Patch 2: made the TMPPORT2 HS400 bits configurable per SoC via
  of_data->tmpport2 instead of an OSEL-only flag; restored the OSEL
  macro with a comment.
- Patch 3: added renesas_sdhi_set_tmpport2() to preserve upper
  TMPPORT2 bits on RZ/G3L and set tmpport2 to HS400EN only.
- Link to v4: https://lore.kernel.org/r/20261124-sdhi_hs400-v4-0-df452ccd9bca@bp.renesas.com

Changes in v4:
- Fixed ios.timing check in renesas_sdhi_set_clock() halves clock.
- Fixed premature SCLKEN enable in renesas_sdhi_hs400_complete().
- Fixed overclock in renesas_sdhi_clk_update() for HS400MODE2.
- Link to v3: https://lore.kernel.org/r/20261117-sdhi_hs400-v3-0-b4659189db69@bp.renesas.com

Changes in v3:
- Clear hs400_active/hs400_clk in renesas_sdhi_reset() after a HW reset.
- Disable SCLKEN before leaving HS400 in renesas_sdhi_set_clock() to
  avoid transiently enabling the clock with stale divider settings.
- Drop the ios.timing check, which bypassed the divider before HS400
  was enabled in hardware and halved the clock; hs400_clk now follows
  hs400_active and the clock is reprogrammed in hs400_complete().
- Link to v2: https://lore.kernel.org/r/20261116-sdhi_hs400-v2-0-de41f7a7f330@bp.renesas.com

Changes in v2:
- Added fixes tag for patch 1
- Using ios.timing to decide whether the HS400 divider restriction applies
  is wrong: mmc_hs400_to_hs200() lowers the clock while ios.timing is still
  HS400 and then walks through DDR52/HS/HS200 before prepare_hs400_tuning()
  clears the HS400 bits, so the divider could stay at 200 MHz or prohibited
  non-zero dividers could be programmed while HS400 is still enabled. So
  tracking HS400 hardware state for RZ/G3L clock programming using 2
  variables hs400_active and hs400_clk in struct renesas_sdhi.
- Link to v1: https://lore.kernel.org/r/20261116-sdhi_hs400-v1-0-c5bedd312408@bp.renesas.com

---
Biju Das (3):
      mmc: renesas_sdhi: Add macros for RZ/G3L TMPPORT2 TMPOUT values
      mmc: renesas_sdhi: Make tmpport2 register configurable per SoC
      mmc: renesas_sdhi: Add RZ/G3L HS400 support

 drivers/mmc/host/renesas_sdhi.h               |   5 ++
 drivers/mmc/host/renesas_sdhi_core.c          | 113 ++++++++++++++++++++++----
 drivers/mmc/host/renesas_sdhi_internal_dmac.c |   8 +-
 include/linux/platform_data/tmio.h            |   4 +
 4 files changed, 111 insertions(+), 19 deletions(-)
---
base-commit: 9210a89a36da80b86847e0bc55a094d05cf57a25
change-id: 20261113-sdhi_hs400-5f08e5237291

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

