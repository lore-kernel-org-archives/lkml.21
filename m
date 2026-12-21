Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835605;
	b=t+B45As1PtBNlXUrqhZqe5QUIQUhmKNPuMnezYL0k/WFgkdd7mVDu3rtLm0/yXWEP9Pr
	 QM6+4xiQJdVL4qu1XdeMtwkpKeCwQMNMTubznW4GxXGrQWx/fahO9O/W6cEhzdZYZ0cKo
	 VIu8DzdQ5WC2dbs4P2C2LiMg3BqkB9lT1hs9MHeesIuqSNvIzaNWxEIVqoNxF1aRSNnRF
	 8Q6OlCGQPbxXrh9/lm8I7VSN6kUKYzq6SpWEwkymgUhkQpbuZ8E6oWvBm6XYeLIKNQv5F
	 wt+N4F/aFoxCfhAlZROg+qwi9pDQ8A9VFRbuRSgmP7Jrr/XGvEJgFvDo1EoSoNp4D0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iY/fhEDmiV6a4MqqUbwVeXCP93cUEfPj1agRPY36BYY=;
	b=yF41z2u/x7fZjfLAiDqWkKeuGV6b2oXgC3UB4qOpkUl70QQb3Nz0Cn6diJOR2LGteG9e
	 akM0Owbnh8jizKWcygYIByZX7yMnqXNOWx0xxLdAbox11xSImT5KAUdUUMYSg3I+ErZJI
	 ria+wi82I1Wv4pknpdcmNVoHofK6dBMXfp8j0mehZAjl5GiG2cWXne+tQGE0kdwgcep0g
	 H/ycqQ97sqbUXsG8M5KCaDDfx+0Ye2DJE2JpDzkg3uSuAvm81BV77/uvs1iXZMtUMqfpB
	 A4Rjly8niM5jyU+MegfDLkDgPi53OVMuSO7/Cgo8eIl10tdEXGElOuyWbO3zD/D1ThQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xod8wzWG;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C648606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C648606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xod8wzWG
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-3117f9b9e64so171572eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835604; x=1798440404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iY/fhEDmiV6a4MqqUbwVeXCP93cUEfPj1agRPY36BYY=;
        b=Xod8wzWGS8CaJI6KREdAv1zt1bxw4BBOXgaiYze3C3Ms7HivqX5Kp/Jl94HqPi6rlT
         aBSH71I91eSe5JBhVU4hjq130lrrxmk7OW0Do8mbVzZd3lF4hlIwG4NSqPe7X+70BhD5
         RnvTEOQLVFqf+t75ZI8k5UIWTMZcorV7VCHHY34L9Nb84qriKEJ4N83VGnRcIKAYaqnV
         h8b7kRJKjvZDXq5UHvdN6upfTABKT8zSE7088ry5I+wVAMG3vG2qpi4Fnb87J+U4R1TI
         cENx4MI7gk2HUUwLBY3hooTaVmcp6tPrmk5OBAgI/QtHq+4zCJvA1suI19vDWat5z5TP
         RLUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835604; x=1798440404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iY/fhEDmiV6a4MqqUbwVeXCP93cUEfPj1agRPY36BYY=;
        b=Tru5P8qJqDc4xWwiFbqSLkC7Y29L2W7X4a0QZQyZRpuf2NwsX8sUm3c//EtZfSSS1k
         h/XmYAuEbgyKXmZ86zfPbyAGZIbFV83WpGN2OnBnLvP1FPx9NnkgiL9nWsAzizJgXiEL
         DBvBbQ01SkTy2Qmr+bmzC+io/eD5LiCjwCxzVVn2Y2MI/JjPrtOxBlYRtRaUA59AOZWQ
         s8JqrWWl6UvocZk3KA/FzLA/xRN8e3qH0BSKsGkPZPrkohvuhKnzRvjDXrqKsYbGFeHq
         dcWZS68GEWenV4E4yjFwQ6mJhL+ak3Gdc/D5JcJ7ngrUJa5dbmAdu4j3mq2hT19apE6b
         k5ag==
X-Forwarded-Encrypted: i=1; AL+hErHmRLRfL1rttjd7l6Npa+Chu3A1JjpDh6RoRid+P02glFVRoPJtAfy+Fbwb1iCILD14FPCqF0p1Hv30dYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFgjrKMgqDjGBcuy9LemnAl3+3WgRU9wVQCVBXXz8DKR9607T5
	KVNTv6kvnt+1KdpYz53CprOPntzdknjsoz4yjVLnEYWNxr5t7fb+Pvnw
X-Gm-Gg: AZFdTZfjRmgtuavItQ0ik2ENXn/DF4wdLQ73i7nGeENBxb4sXvExx2u/uE1XNEYrFwJ
	TVY2wwKpd8TicpbBfZByfjtntixhaSeRRQAU/+avUTSq3ZrZO+iVDrusDM2QrWHwAmXWyac26Qy
	8UldFT38BNICHlCVJVfWuOIQLByb8RMQd5/Lqefh1eupYBIaOABCqc2jYdilLTFofqIym4v0NpA
	IHl7Vox5xJFdLzD8ftBLopn8ioXmLR3+oyiN61GUl/WQUbMVwUiS7oU2ez9R2CD1JOmSI8JiQ8Z
	Ngazc/YcPB/2goNI54hmSTCFCGaoD9K4O5mTyuDh7RPhrZK200MVRzrtvGXX77N67NLVdtlo5j4
	qBUAkJTw0iMpN0l5YTLX+e7Bfse6gTsuBBxfM9/fSH7T4z9j2uwJpLhenPnrh79ZJlp3nghOCKP
	acXbRV+rQkplMASiqVQl48NNEGVwyl/DH2RZyYR3a1llOL3BTcjIVkflKGkUg0USk+qkoIn92pB
	a72sHElWtXR00sIQtJMD8FJBNw89udCVyxPUR1aWNIYjBlhiYtREY4KsZ2b26+Z4xMPULMCu3gG
	3DtxaVEB10cjAedM1V4/MCmn56s+jf6fyCJi9NS4L6WXH32HXaOAsqa0j4Ahhll1T/M=
X-Received: by 2002:a05:7300:e402:b0:389:9ebd:5538 with SMTP id 5a478bee46e88-38a99bfcd23mr9062597eec.0.1797835604105;
        Sun, 20 Dec 2026 22:46:44 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm21401365eec.28.2026.12.20.22.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:46:43 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Adrian Hunter <adrian.hunter@intel.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Vasily Khoruzhick <anarsoul@gmail.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] mmc: sdhci-of-dwcmshc: Report the core clock rate on Rockchip
Date: Mon, 21 Dec 2026 14:46:17 +0800
Message-ID: <20261221064624.129757-3-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221064624.129757-1-li.richking@gmail.com>
References: <20261221064624.129757-1-li.richking@gmail.com>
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

sdhci_set_clock() calculates mmc->actual_clock from the maximum
clock and the SDHCI divider. Rockchip DWCMSHC ignores the frequency
select bits in SDHCI_CLOCK_CONTROL and uses an external clock
provider to set the card clock.

For example, with a 200 MHz request on RK3588 the SDHCI calculation
gives 187.5 MHz (1.5 GHz / 8). The clock provider selects 198 MHz
(1188 MHz / 6), so the MMC host underreports the rate by 10.5 MHz.

Read back the core clock rate after re-enabling the card clock.
Keep actual_clock at zero when the clock is disabled.

Fixes: 08f3dff799d4 ("mmc: sdhci-of-dwcmshc: add rockchip platform support")
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Tested on a TL3588-EVM with RK3588. With the same DTB, compare
/sys/kernel/debug/mmc0/ios with the cclk_emmc rate in clk_summary.
In HS400 enhanced strobe mode the requested clock was 200 MHz and
cclk_emmc was 198 MHz on both boots. The reported actual clock
changed from 187.5 MHz to 198 MHz. Reads of the same 64 MiB eMMC
partition returned matching SHA-256 digests.

I used OpenAI Codex to help analyze the clock path, prepare this
patch and run the tests.

 drivers/mmc/host/sdhci-of-dwcmshc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mmc/host/sdhci-of-dwcmshc.c b/drivers/mmc/host/sdhci-of-dwcmshc.c
index 66ce9d049ef0..9a649b3f5fbb 100644
--- a/drivers/mmc/host/sdhci-of-dwcmshc.c
+++ b/drivers/mmc/host/sdhci-of-dwcmshc.c
@@ -910,6 +910,7 @@ static void dwcmshc_rk3568_set_clock(struct sdhci_host *host, unsigned int clock
 	 * which matches the hardware's actual behavior.
 	 */
 	sdhci_enable_clk(host, 0);
+	host->mmc->actual_clock = clk_get_rate(pltfm_host->clk);
 }
 
 static void rk35xx_sdhci_reset(struct sdhci_host *host, u8 mask)
-- 
2.43.0

