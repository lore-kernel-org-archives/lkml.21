Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662558;
	b=SCi2vqrz4IDmByFiaJpdgo88p8vKmb453n82I5KPkxGvswLBNLHywlqsxXo88fKZxCT/
	 6xeYkv9g2DzVJFY+kdGYdTDzW2DTwI2+q8wxL+tae5hwYJNdPquKlqEi3cbb24lHyCChs
	 1XGm6DwPReDfg9YyHVxK/gD08gwXDhRxCv4mTcOVTX6Kxz78hbpD6W16jNe7YScRaOOor
	 v7X4+AnpBdBJgHfkpsKwfI2y+YEMz186nbSxmU56T2bfatntXJvpnsSbE+KPTGC8jG5Vx
	 N9pI3c6Xa+8gmuGinZT+Cnm5WaTxLwqq7fJNemEvlSrqMc+F300i9x7b3nxo1jOfYhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=S2N+hgveZWGtKtdf42vjqgRnfMccXgCojx4FUc5Q9r8=;
	b=fhSV9LmR+C7fFoXO6NugDaIj9eZXzWflQ901tcp/gxv68K9tEykoL1ircI6SAXwxvch3
	 DAjCfw/JjmLV1hIM6X0iWK0iLJ0ge3IttMaeAhUNIlwtXh5GAj79JkmH5cdr/0C2UmtuU
	 E/WpNeRw3iRxpMc23GLjwDCE/eGsunvV3oDf4N7Maqe6Lk6cbkNGdUaxOzEedXblVDtu/
	 2wd7Xr0THNmU/y9WA7Y3oXuZ59oANX/SWoGqbfsUUA+P10ndyOrXvrvLBgihlApC+m4x4
	 Qzwx6nZ7ObWBunyrLjCUrFqe4VRksc5lyJ82br9l9h6ou1fiALP02JCerPJPmdi0Dhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HpwdGBcW;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1D7606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F1D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HpwdGBcW
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so2008619f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662557; x=1797267357; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S2N+hgveZWGtKtdf42vjqgRnfMccXgCojx4FUc5Q9r8=;
        b=HpwdGBcWX+3euhXiL0bqP3xkTPFwz6nVVaFGuV1qbz99g9vW3Tns3Dl40u8iD8Topq
         98aWTGdAu5iKZ9TlVd/RV4Kcfb0ie4QCEzkJCF6mUk1BilIIT0H7GvJRk7AnWkAJZEJa
         Qjd62eWdRTuzINarC01am3BzkpLfNzQWOlr/6K/Zf2CHaQT8zbqbyBS3nwnVka+wljQy
         U3h/ujmOO0pqICzgJkXLLawrKVW/XE4apdDapXbm7xNDe4Jx7wOFp20g0zxp6KCOeFxf
         uOlRdyjdPd6+M5iL21zoPhFEQaDBwCNvh0uq0zIg0Etn5NHWMqevPBnDJSx/rMCt0zpQ
         rKvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662557; x=1797267357;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S2N+hgveZWGtKtdf42vjqgRnfMccXgCojx4FUc5Q9r8=;
        b=mPwbbFb4aSaYSX/gzQus0o0je2YzASEcfPN1CQdn7yk8ISS371yMgdPIqlb3SIe4+p
         AAQB2TAZU6pxgNfO446wpvHoSW+apeKPpJVT12k3lzqrgAKNG4mGzXILMKpgCymDNV+B
         H3qXQgfXqeFJRwqcQ1XGzaMlh03op2Q1csD48+LH6fOV25VG00KV1WNKD66Rgpf8p5DM
         KfuGnD0WTV6nMuEH/C87y16OorYUkn+F8PYwaeO6Q+6eifP/vjjjxlRzKrsQsQAC+Txb
         YTlB4l24z5Oo2fYiuwHAZku6W5YfY3dmvYjmOWWJ+dxQP9D7fytuTGpsPoOPni8Mtadh
         xV2Q==
X-Forwarded-Encrypted: i=1; AL+hErEqIawm/rQXYOKI6Mi+6HGOVM7OW0NJCeCL3ih9QN22IMGTVXJr7EjQIfb1PzAPeU5njeWGPZf6ydx3Ggo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH67yJKn3FLGVDJUgW021hPuFLHZiJC6waNsYkqy88xaLHXdDeW
	eC0SVo4oJfJomabvf0bBUMVEprVvsasj/KT9/qWf56oOA+j3CMuGKthC
X-Gm-Gg: AZFdTZeCwwA//q94VOelvs6JYfwl9jCAVqL/3Rbcm1W9JdhZWgcq3LRBjbba86eTrWZ
	UeUeUCUCmDr7PZ8x6YPH/SetLLnQ+IwCvHaol+JYMABNcStTox8JClj0y1xr/Szu8t2kKlfYhhD
	Pj61VPgDLSNFlPBSpsiFa1G96UCukz3P0icMO20dxSVGaqlxLctN/i0sDK7xQkTes3Kw5FF6v1k
	IK+nuypfROrnWa4cUlKoOgUzZHVMg52e41Z0DpZruQgaqsAIXXAcg/VkY2vLIW03lGam4zS/eod
	Q3PYuP6fZvY6HhO5cZecizouXHt7mooaa4t1GsWFua6IoqThtEfnCzHQ9E4MBBJbGwbeHIQruD8
	y7wP4tDZVnN9ORVBO4tBk8byRGctg00RFu4BJFuKIPgz9zn6vs0Ley9VEI2J4A9G7OASRE4MIm1
	uzEQpzWS1GwIKLeSw1iNrNfmSbndEzPphHXzDs5GIVvrLWtd6s3HRtJghthpWyBf2iII6i/wpIf
	qYcXdKVKClKmFieXkwIfI3Px0ySjlczyWP1W+NrCizhvYw3gNE+AUl7PkXzRB/sEOAu2FwmLLbr
	jRj8TkvZpc+lAORoxi6xwzS2XRZwWAtZ1Iy+aqATW/ycao5CuOJinUEH9dTFuZlRW9q3LI3f
X-Received: by 2002:adf:e189:0:b0:4b7:80c1:11bd with SMTP id ffacd0b85a97d-4d1e9b209d0mr19956735f8f.35.1796662556536;
        Mon, 07 Dec 2026 08:55:56 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.55.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:55:56 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Subject: [PATCH 00/19] clk: mediatek: Add MT6895 clock support
Date: Mon, 07 Dec 2026 19:55:48 +0300
Message-Id: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDVpK0pdRSyowfhPi0jE3RXLb
 /HeBQ4toYMsuMDiQY6W2UOEAZiunFtkVHuD5FIJwTUz48CmTaU6ZpEqeVJLWSnNwQerxYbOb5Y
 Xv91e9Wi29wD3/QBgCLmkbgAAAA==
X-Change-ID: 20261109-clk-mt6895-36a07d22b690
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

This series adds the clock drivers for the MediaTek MT6895 (Dimensity
8000/8100): apmixedsys, topckgen, infracfg_ao, pericfg_ao, the I2C
wrappers, vlpckgen, the GPU PLLs, the UFS clock controllers and the
multimedia clock controllers (mminfra_config, mmsys0/1, mdpsys0/1,
imgsys, camsys, ccusys, vdecsys, vencsys). The infracfg_ao and the UFS
clock controllers also provide the reset lines of the thermal and UFS
host controllers.

Four of the PLLs and nine topckgen mux gates on MT6895 are shared with
other masters and controlled through the hardware voter (HWV). MT8196
also has HWV muxes, but reports their state through FENC, which MT6895
does not have for muxes, and there is no upstream support for HWV PLLs,
so the first two patches add ops for both.

A PLL or mux that the bootloader left running without a vote stays on:
it reads as prepared or enabled, so clk_disable_unused() clears the AP
vote, which was never set, and the clock keeps running. The MT8196 HWV
muxes and gates behave the same way, so this is left for a separate
series covering all HWV users.

The vendor kernel for MT6895 does not describe the UART mux and two VLP
muxes. They follow the vendor driver for MT6983 and agree with what the
preloader selects and with the frequency meter on the stock firmware,
see the topckgen and vlpckgen patches. The gates of the second USB port
and of the UFS host controller and UniPro get different parents from the
vendor driver, after tests on xaga, see the pericfg_ao and UFS patches.

SCPSYS needs some of the multimedia gates as subsys clocks to switch
the multimedia power domains: the SMI common, larb and GALS gates, and
the gates that clock the ISP and camera sub-blocks. The bus protection
of a domain is only acknowledged with them on. The controllers that
hold such gates have no power-domains and no runtime PM, as on MT8192
and MT8195, since SCPSYS could not get its clocks from a controller
that waits for it; the others (dip, wpe, ipe, venc) use the power
domain of their block, as on MT8196. The list of these gates follows
the vendor DT; on xaga, powering MDP0, MDP1, ISP_MAIN, VDE0 and VDE1
off times out with the gate closed and succeeds with it open. On
MT6895 the gate registers of a powered-off block read as 0 and ignore
writes (also checked on xaga), so clk_disable_unused() and clk_summary
do not hang on the controllers without runtime PM.

Three groups of clocks are left out on purpose:
- the bg3d gate of mfgcfg: the vendor kernel registers it, but nothing
  uses it through the clock framework (gpufreq drives the GPU block
  itself). With it closed, the mfgcfg registers fault on read and
  powering MFG1 off raises an SError. It belongs with the GPU support,
  where it will be clear whether the kernel or the GPUEB firmware owns
  it, as on MT8196;
- the audio (AFE) gates: they share AUDIO_TOP_CON with the AFE and will
  be registered by the ASoC driver, as on MT8195;
- the three APU PLLs (apupll, npupll, apupll1): the bootloader sets up
  their rate and frequency hopping once while the APU is powered, and
  from then on the APU power controller turns them on and off in
  hardware. With the APU off, writing their registers raises an SError
  (checked on xaga). The vendor kernel does not register them either;
  they belong with the APU power driver.

The display gates of mmsys0 and mmsys1 are registered by the mmsys
driver, as on MT8196. The mediatek,mmsys.yaml compatibles and the
mtk-mmsys driver data for these blocks come with the display support
in a separate series; until then these clocks are not registered.

Tested on the Xiaomi Poco X4 GT (xaga), together with the MT6895 SCPSYS
series and the mtk-mmsys data for mmsys0/1.

Parts of this series were assisted by Claude Opus 5.5.

---
Alexander Letuchiy (19):
      clk: mediatek: pll: Add ops for PLLs voted through HWV
      clk: mediatek: clk-mux: Add ops for HWV muxes without FENC
      dt-bindings: mfd: syscon: Add MediaTek MT6895 hardware voter
      dt-bindings: clock: mediatek: Describe MT6895 clock controllers
      clk: mediatek: Add MT6895 apmixedsys clock support
      clk: mediatek: Add MT6895 topckgen clock support
      clk: mediatek: Add MT6895 infracfg_ao clock support
      clk: mediatek: Add MT6895 pericfg_ao clock support
      clk: mediatek: Add MT6895 I2C wrapper clock support
      clk: mediatek: Add MT6895 vlpckgen clock support
      clk: mediatek: Add MT6895 GPU PLL clock support
      clk: mediatek: Add MT6895 UFS clock support
      clk: mediatek: Add MT6895 mmsys clock support
      clk: mediatek: Add MT6895 mdpsys clock support
      clk: mediatek: Add MT6895 imgsys clock support
      clk: mediatek: Add MT6895 camsys clock support
      clk: mediatek: Add MT6895 ccusys clock support
      clk: mediatek: Add MT6895 vdecsys clock support
      clk: mediatek: Add MT6895 vencsys clock support

 .../bindings/clock/mediatek,mt6895-clock.yaml      |  151 +++
 .../bindings/clock/mediatek,mt6895-sys-clock.yaml  |  119 ++
 Documentation/devicetree/bindings/mfd/syscon.yaml  |    1 +
 drivers/clk/mediatek/Kconfig                       |   80 ++
 drivers/clk/mediatek/Makefile                      |   13 +
 drivers/clk/mediatek/clk-mt6895-apmixedsys.c       |  128 ++
 drivers/clk/mediatek/clk-mt6895-cam.c              |  192 +++
 drivers/clk/mediatek/clk-mt6895-ccu.c              |   59 +
 drivers/clk/mediatek/clk-mt6895-img.c              |  147 +++
 drivers/clk/mediatek/clk-mt6895-imp_iic_wrap.c     |   80 ++
 drivers/clk/mediatek/clk-mt6895-infra_ao.c         |  131 ++
 drivers/clk/mediatek/clk-mt6895-mdpsys.c           |  122 ++
 drivers/clk/mediatek/clk-mt6895-mfg.c              |   73 ++
 drivers/clk/mediatek/clk-mt6895-mminfra.c          |   67 ++
 drivers/clk/mediatek/clk-mt6895-mmsys.c            |  200 +++
 drivers/clk/mediatek/clk-mt6895-peri_ao.c          |  107 ++
 drivers/clk/mediatek/clk-mt6895-topckgen.c         | 1270 ++++++++++++++++++++
 drivers/clk/mediatek/clk-mt6895-ufs.c              |  104 ++
 drivers/clk/mediatek/clk-mt6895-vdec.c             |  110 ++
 drivers/clk/mediatek/clk-mt6895-venc.c             |   80 ++
 drivers/clk/mediatek/clk-mt6895-vlpckgen.c         |  189 +++
 drivers/clk/mediatek/clk-mux.c                     |   35 +
 drivers/clk/mediatek/clk-mux.h                     |   34 +
 drivers/clk/mediatek/clk-pll.c                     |  101 +-
 drivers/clk/mediatek/clk-pll.h                     |   26 +-
 drivers/clk/mediatek/clk-pllfh.c                   |    2 +-
 include/dt-bindings/clock/mediatek,mt6895-clock.h  |  627 ++++++++++
 include/dt-bindings/reset/mediatek,mt6895-resets.h |   20 +
 28 files changed, 4264 insertions(+), 4 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261109-clk-mt6895-36a07d22b690

Best regards,
--  
Alexander Letuchiy <asalde.le1@gmail.com>

