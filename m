Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994874;
	b=HMPiBBJkPix5bKbZhdMEths/IFUTJcCmQnTtg5TNglGvWTwaJadINOun9nQzPgam5TwQ
	 t+0sssZZU3CzeRmk/8VX6aUO0nhFM3F/wb1PZBDXxCrbmPIJYYR3GM6+9psMIqxSdi8gj
	 FWduxaNXhxGGL9unEuvUdoibeREmIGKMnuoIL43vqziHLzC+AAZKhMJ29vSCkigHWOoGn
	 Sg1njOTJ53KF0SJ7NJyS+oICgpTSK8HhHNACJb/GOuQshWfJUfqA2nKrWi3ioWoc+m1T8
	 ptw1wG8tampjEhZViNYgcoaEcsoBqv5pbYCWEGsSMQauhNOVzC2Qie6CMHA4Q7Our2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OKyxny6ECN1x5wzZxSd5C1AiAfycvL0vdF1UJiQ4qrs=;
	b=S344SOTcSPewpCCVMy3q7Jz2DYqDGifxVMofw41pGIDPTYQ6ktyc2GbYhxRf6vI2JKs4
	 ada/GWv4ssrbxXScAK3hlOH0SLcGwHnEmjU4AUUVyU9ZfEJFlAZI7oGha1ExcDvKfx+9L
	 4znFKmBIEqFkawNouUgqeSuqWSqjfmag6U5HbOHqL/TxsEmHIUsxXkNw2ocu89Pyzb7Au
	 e1y25g5Zyvu18DTUec6QNmXS10eGrzY4UZtIMdj9yPDL7D5QKKdShu9E9NmMU7l8pNXfX
	 /ezwJHhooQBSeP8PhNFfLSjuinFdAFuh8mIODEBv2tJcmf1eM3hWl+1EuKM6AKLMY3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQNF6dPS;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C53C3606A68E
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C53C3606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQNF6dPS
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8664d69383eso967828a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:01:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797994873; x=1798599673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OKyxny6ECN1x5wzZxSd5C1AiAfycvL0vdF1UJiQ4qrs=;
        b=jQNF6dPS54L3ntlaMACJ33eHS6ZylGnp2Ftt6DbbAjYM7z8LjqXle+p8WZqsmQFjwh
         JJz4mSUhRRtePddqjquL8uNnRzALXMAD3ha65lgJ6gJJtDMIAjKHUtaxFwKC+o7Ka3eO
         9FFqV71vVFiNcNYW/plpg5k5pEindexYwzPLjIPiyj5JF7C6kosJr5PjjnpOIh+fN36z
         uiWUDquyzf3LO9Lo0Pzq20IH83g6I4gdVIEm2F8X+kssCL1Vr9mCPVZDLtnrhHeKANi5
         xi6mCQNaoM+qRri1rLpegx5GdF3PiC7uokaX31JbwQmCrRc3AHfSn+v5pDO3ggJDLw7w
         /FBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994873; x=1798599673;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OKyxny6ECN1x5wzZxSd5C1AiAfycvL0vdF1UJiQ4qrs=;
        b=SxtVmA8mnFeVsM/IxVz17Cdw1NBuu/EwDuJuA/ENosZbLkKXN1sjOT9x/8hyJueE7M
         6cDw4sBbt0PhPRZ5W6LNlTq+4ZSCukw5PG9utixSWdO602U5cpJcqIX9YpMQZ1bxVqmN
         LmL2VrNysBpy7FbTwpwYuCgpQ0JUqS3hEXMpR2bynv6eYZG2zTu/kGIfMF3ZVxcQFpxJ
         7fObt80AvrliVZCOWOsRid6Zoe0d5uQMd45ESUR66StwCbmT65kbobrOMXsHn8zfnhdV
         mlw4SbkAMW6FnJpbNbxd2jMUMIzAQRg8EKwvMpKCwBmT7v+RNsh5+7CQ8qI1g1z3dq/9
         bVZg==
X-Forwarded-Encrypted: i=1; AL+hErEKpxW7Sr7ZDJCOq/xs/TtVBmJoWxdHYH0/LNVj1jw15renR9umpE78JjwAEeAbAwLEOGoJHAboj22RERY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZa/YW9DK8ibcD793Dw0mXi84PzOa5UJsBRcIkDaDMRCgHwMvC
	6XFshBHkZQMh8+d5ykHjdGbqZyQCg++//X7zIIINuIECGaT59upVuYxM
X-Gm-Gg: AZFdTZdU+741WrScfBCpcMYNwID63F+vLH/c9eSK5AkV91twpBjbtg6gE2trsx1lGBU
	JW7J+4m0kUNsE+inb5O9Ksvt6e7IL/Kl4OLmkI5QjDBELwf7cKYsQYDjZfzoq5MHzPTLxF6itIA
	RthcIB/QmLooFOe/4mEQ7epifT7fm06gSAfMxg10ujKQoOtBRTPhLi3oBpQYhg0q+bhDpkMOvQM
	/zA0wO/gQPCcLby+GzWDclkK8jDeGkCVlWCq/BFFURlWQ+qU5yx+AnhoZgwVr14sQgM1EHyUn17
	GlCzVWuLvQH07ZATXtirjOEZ8urLcPgHo0qkaNV3VLI3pn6pYEIblJsTz94bI6F71RUyC87cZJh
	5J9gSSt/tpmOB+Ily8y85/g/JstqB/v9n85LNUNSciCJ8tUcwxve4seAW5JpQwqG2+9fHNBdSVh
	M+IySsGUtWZpP66Vy1XWuPaZeMO8AdOYlMqGOuK9iPASFp1/l0dkihx70Eop0qXN8BiW9s1Nl4f
	QYctQ9ddrhcKXK2dfgYk/ffSqWZpuz/5gKXS8qajDW06xOi3VjNYFjNKEpEyriFOk9+T9bN3M/+
	xF5GMJcY0rxDbmMwavxsl0BGnNBanTfyz7Njr5ZXn8kE4g5qbJ/CtOu2Hk6vf0dXq3gjZ1Bd
X-Received: by 2002:a05:6830:4c0d:b0:866:13c6:1fb4 with SMTP id 46e09a7af769-86683d6fd93mr3576674a34.0.1797994872663;
        Tue, 22 Dec 2026 19:01:12 -0800 (PST)
Received: from blossom (97-117-2-174.slkc.qwest.net. [97.117.2.174])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665745946fsm11020201a34.14.2026.12.22.19.01.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:12 -0800 (PST)
From: Michael Peterson <madmathmike@gmail.com>
X-Google-Original-From: Michael Peterson <MadMathMike@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Michael Peterson <MadMathMike@gmail.com>,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] phy: rockchip: inno-hdmi: add 82.58 and 93.24 MHz pre-pll configs
Date: Tue, 22 Dec 2026 20:00:53 -0700
Message-ID: <20261223030054.604314-1-MadMathMike@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Some 12.3" 1920x720 bar displays advertise these preferred timings in
their EDID:

  1920x720@60: 93.24 MHz, htotal 2100, vtotal 740
  1680x720@60: 82.58 MHz, htotal 1860, vtotal 740

The RK3328 pre-pll only accepts pixel clocks listed in
pre_pll_cfg_table, so dw_hdmi_rockchip_mode_valid() rejects both modes
with MODE_NOCLOCK, and these displays fall back to a scaled 1920x1080.

Add 8-bit and 10-bit entries for both clocks. They reuse the divider
settings of the existing 94.5 MHz (8-bit) and 88.75 MHz (10-bit)
entries and use the fractional divider to reach the exact rate. That
puts the VCO at 1321.28, 1491.84, 2477.40 and 2797.20 MHz, inside the
range the existing entries already use. The resulting pixel and TMDS
clocks are within 0.1 Hz of the requested rates.

The RK3228 skips fractional entries, so it is not affected.

The table entries were derived with the help of an AI coding assistant:
it inferred the divider formula from
inno_hdmi_phy_rk3328_clk_recalc_rate(), verified it against the
existing table rows, and calculated the new fbdiv/fracdiv values. The
rows and resulting clocks were reviewed and tested by me.

Tested on a Libre Computer ROC-RK3328-CC with a 12.3" 1920x720 HDMI
display: 1920x720@60Hz and 1680x720@59.997Hz work at 8 bpc (TMDS clock
equal to the pixel clock). The 10-bit entries were calculated with the
same method but not tested on hardware.

Signed-off-by: Michael Peterson <MadMathMike@gmail.com>
---

Notes:
    Changes in v2:
    - Drop the Assisted-by line in the commit message (per review comment)
    - Move request for stable out of the commit message (per review comment)
    
    Please consider this patch for stable (6.18.y, 7.3.y). I was able to
    test both 6.18 and 7.3 using patched versions of Armbian on my v1 Renegade.
    I was only able to test the 8-bit rows though, so I'm happy to drop the
    entries for 10-bit if that is more appropriate for stable.
    
    Thanks for looking at this!
    
    v1: https://lore.kernel.org/linux-phy/20261223010925.312258-1-MadMathMike@gmail.com/

 drivers/phy/rockchip/phy-rockchip-inno-hdmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c b/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
index c3d257a0f..9d51694a7 100644
--- a/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
+++ b/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
@@ -338,6 +338,8 @@ static const struct pre_pll_config pre_pll_cfg_table[] = {
 	{ 78750000,  98437500,  1,  164, 3, 1, 1, 25, 0, 1,  1, 0,      0x0},
 	{ 79500000,  79500000,  1,   53, 0, 2, 2,  1, 0, 3,  4, 0,      0x0},
 	{ 79500000,  99375000,  1,  199, 2, 2, 2, 15, 0, 2,  2, 0,      0x0},
+	{ 82580000,  82580000,  1,   55, 0, 2, 2,  1, 0, 3,  4, 0,  0xda741},
+	{ 82580000, 103225000,  1,  103, 2, 1, 1, 15, 0, 1,  1, 0, 0x39999a},
 	{ 83500000,  83500000,  2,  167, 2, 1, 1,  1, 1, 3,  4, 0,      0x0},
 	{ 83500000, 104375000,  1,  104, 2, 1, 1, 15, 0, 1,  1, 0, 0x600000},
 	{ 85500000,  85500000,  1,   57, 0, 2, 2,  1, 0, 3,  4, 0,      0x0},
@@ -346,6 +348,8 @@ static const struct pre_pll_config pre_pll_cfg_table[] = {
 	{ 85750000, 107187500,  1,  143, 0, 3, 3,  1, 3, 3,  4, 0,      0x0},
 	{ 88750000,  88750000,  3,  355, 0, 3, 3,  1, 2, 3,  4, 0,      0x0},
 	{ 88750000, 110937500,  1,  110, 2, 1, 1, 15, 0, 1,  1, 0, 0xf00000},
+	{ 93240000,  93240000,  1,   62, 0, 2, 2,  1, 0, 3,  4, 0, 0x28f5c3},
+	{ 93240000, 116550000,  1,  116, 2, 1, 1, 15, 0, 1,  1, 0, 0x8ccccd},
 	{ 94500000,  94500000,  1,   63, 0, 2, 2,  1, 0, 3,  4, 0,      0x0},
 	{ 94500000, 118125000,  1,  197, 3, 1, 1, 25, 0, 1,  1, 0,      0x0},
 	{101000000, 101000000,  1,  101, 2, 1, 1,  1, 1, 3,  4, 0,      0x0},
-- 
2.56.1

