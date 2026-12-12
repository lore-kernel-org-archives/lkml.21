Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079343;
	b=5XNL1b/5TdX2bNQZ8SCxfIPlM90OdBBJPLoRBDRJ1U+aD7Vu4AU9rJz4TuXQDx3CFIdA
	 ILLmV7KzwQcK/4fZZaOIMuG9Dsw1XXzloA0jJPHuq6U0lN39zfcDt71IG2Ynbdeu0UH2X
	 /T9GJuOTOCli1y9n9Vc8QKfzM5BI9Zfmv2JyJz/3vG+oBZ+lT1xZoz+RSED5r1I5tROcs
	 m4rKCh+EwU/laCfXEBw4fEnIszJ0cni5tYek9M+fvKa6g6++PrKORY2VfiPFc5g2807/4
	 2vZKnTSRsYwzdEdOsPyk/qMbO8NPTExUdy7CDJEXnCpt8HwJmezou8Pp7C2//6iTJRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=3FAV36d1kAVvoicvaPDIWJro3+Hs0lHCgM+gCAIcnLE=;
	b=rf9tBaQ9L2CfvsqAiEBDFh+QUMBghNCESDb6vgWos4t7/pLZmzD2Cd0l7VIVj4MXyQJI
	 DxkdjrjxG7EecdyvEXu8FOnecHsc5vbgNGDvKlArqZ1bWZMC2AADOJawzxYdtygOi+y/E
	 2tdMU9llQ0BnWFvG7a6clu97W4nDciYXctE5CEgi6yUEDgo2aoKmaiBGrZg5+ZP1roy+n
	 mGcSHUazrduLOzMWwQ1hirzf7gNru2/Bf0cxd9TcvBQtVMudmd7H5DuvseggBdLF363Vj
	 JfNc5mNgo8vQNSnXAkYKmzRwMPE/IiTYwVks2JGF9KfMlEjNtq3czrPoMbLCUVDT3WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXb3wFHb;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2042606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2042606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXb3wFHb
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso1028916a91.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:42:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079342; x=1797684142; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3FAV36d1kAVvoicvaPDIWJro3+Hs0lHCgM+gCAIcnLE=;
        b=zXb3wFHb/M5cwHMluWHHvOGosXzQLNeI0MW6XN3J0/m71H2DwmtcznTFDhGvJyF3B5
         wcPkSyCzTzFTFtz4Gm8RK572inEx12/BhgzHc+zb1ysELIA8d8ZMlZLwue9d1kMRg3Xg
         Zf++NYxOT7j4fIS4l9/CyrsSk3/D2Wzmq1dMMol9cjyXx/VfSHJLnM6hX9d8Jtvunenf
         NcVk42qHoohp16L3BWUtpPckut0Xh1RnPFbsuhFE6jof0jJ7aCQnAvePY4FvBW4FU13y
         kXO420sqVf1WGIkfh+t3s+/imVNkTGA7jBRon/DeM6hah+yfBkXWk0V2xWv5Kqa64kKT
         NaVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079342; x=1797684142;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3FAV36d1kAVvoicvaPDIWJro3+Hs0lHCgM+gCAIcnLE=;
        b=OYNF+7zwUKxwmc14wOPdSrFr7RD9mY7o6qd7vg/cl6HtEiSFRlRf9hEs7YjY1l3U66
         KwIcmJd47ROi96cM7t7X7tEWUqEH6ro8KOKS5wdu1aTABKMm4D5JVjnrg5A2447HbFqm
         NJIwk+K83uzSLDaBoV8cT1tIbSMbzrECJaTzFbpXGPWBQUNnvzgL/1TpbCyBAG2b7ooj
         wsIjJDjImqaNxRVi1YY7ZpEuqaQKN+p+yK/oayrq+4MOdfuWF1QvAw6DP5X9fS3BziE4
         BFgrEPQT/uopLRrxA337WVuNBe9Dsbqq7S0+XPqVGsFCNLbCqk0H0WVzRjt6qDTTQ+lT
         N19Q==
X-Forwarded-Encrypted: i=1; AL+hErGQ/fv8nHXIvnwlSotmJK/PdgZ1Akv5WQWuqavzWAy44R2eyXnxIeG8mZTdLvNr/pAhdDw3slWi59QfFiw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOn3C2GoVZ1ugP4CgbCnT/eDgq5USdpogmJoqhfDoJJY8B2EVH
	30nCfYjiWoaCNaYWk3MBlXZp5zM+c43K2dPmkTRhqYEStDSSIVFnNa4yFia24/qV
X-Gm-Gg: AZFdTZci9vdYXwcFZvJRprYuYPYYF0tQZvLmgFzTsL0K+0qFnQzz9kXN32A3ffDMiie
	er0P+UgOei0MQm7uLUpziyh+5NV3iHf1X5XoxSZqWuLUK/lq2i3wLqsRpItY3kN6rHXPcq4phV3
	4c35IJFrrCEmpbG8s1erjOdfmbfg2bjbMABeFiVLq3iFIlsZT4isYLGrmm1mOoFtL+iBP1nzLXl
	pxOfEllBFTqzqOkN8cPd+f4pE/X/ul2yTk+gX6CMy5EgpJJ40zUpsNLvsVr6AwbCq90OceDQtvt
	aEg+NuyGw5bwTgWX38oo4sMR5NmurIFopGY1zxHKZtfePEhhwCXkIgxc+r8YV3xpmGhaKFPp0xv
	auF17KIy+aHrHQxTmnQRXtF2hIvv61yED+kC94B+UF1v+QFPb6KoTGzopUsk4I8fhsMdiyq22WN
	IHes8wjE8jV81HFvQXRsV6eO/VGFzq1RBBY24EWvAcLwFz0w8Oos2Th41b2eST0NVAtogoVMwPd
	ou994YbqHEcLgFNb+vpmmlG8ENBWDE8DKa+LzC4nTl1xq3kBtIQuej6mzIymTFiDbbSERza2Jl8
	IXzBgXQhUPGy2dUrgJVG8iuRiL1XVykEVxiaeAcq
X-Received: by 2002:a17:90b:56cc:b0:3a4:6e84:e7f6 with SMTP id 98e67ed59e1d1-3b8e9d2bfeamr490139a91.5.1797079342206;
        Sat, 12 Dec 2026 04:42:22 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b926ca34sm4948567a91.1.2026.12.12.04.42.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:42:21 -0800 (PST)
Subject: [PATCH net] bng_en: add the 800G PHY types to bnge_phy_types
From: Alex Guo <alexguo1023@gmail.com>
To: Vikas Gupta <vikas.gupta@broadcom.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Bhargava Marreddy <bhargava.marreddy@broadcom.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:42:16 +0000
Message-ID: <179707933665.2595447.7615587290635743770@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

bnge_phy_types[] translates the PHY type reported by firmware into a media
type, but it ends at 400G_BASEER4 (0x37). The bnge firmware interface
defines PHY types up to 800G_BASEDR8 (0x3d), so for the 800G types
(0x38-0x3d) the index is past the array and bnge_get_media() returns
BNGE_MEDIA_UNKNOWN.

The driver does support 800G speeds and has 800G entries in
bnge_link_modes[]. On an 800G port the media is unknown, so
bnge_get_link_mode() returns BNGE_LINK_MODE_UNKNOWN, link ksettings fall
back to the default speeds, and the preference for the installed media in
bnge_set_ethtool_speeds() never matches.

Add the 800G PHY types, using the same CR/SR/LR_ER_FR classification as
the existing 100G to 400G entries.

Fixes: 169f6e8dd149 ("bng_en: add ethtool link settings, get_link, and nway_reset")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    bnge_get_link_ksettings() -> bnge_get_link_mode() -> bnge_get_media() (bnge_link.c:514-516): link_info->phy_type 0x38.0x3d is not in bnge_phy_types[], so BNGE_MEDIA_UNKNOWN is returned and bnge_link_modes[800GB][PAM4_112][UNKNOWN] is 0. Needs an 800G PHY reported by firmware. (400G DR4/FR4 are not defined in the bnge firmware interface header, unlike bnxt, so they are not added.)
    
    Similar fixes:
    - 2a6d8f2de222 ice: fix 200G PHY types to link speed mapping (missing PHY types in a translation table; the seed's shape)
    - 4a3a940059e9 ice: fix ICE_AQ_LINK_SPEED_M for 200G (same family of missing-200G-entries fixes)
    - The sister driver bnxt_en has the same gap in bnxt_phy_types[]; not touched here.

    Build: Compile-tested with x86_64 allmodconfig: drivers/net/ethernet/broadcom/bnge/bnge_link.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/broadcom/bnge/bnge_link.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_link.c b/drivers/net/ethernet/broadcom/bnge/bnge_link.c
index 3b0dfcf27376..0d56e8290eac 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_link.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_link.c
@@ -50,6 +50,12 @@ static const enum bnge_media_type bnge_phy_types[] = {
 	[PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASESR4] = BNGE_MEDIA_SR,
 	[PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASELR4] = BNGE_MEDIA_LR_ER_FR,
 	[PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASEER4] = BNGE_MEDIA_LR_ER_FR,
+	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASECR8] = BNGE_MEDIA_CR,
+	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASESR8] = BNGE_MEDIA_SR,
+	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASELR8] = BNGE_MEDIA_LR_ER_FR,
+	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASEER8] = BNGE_MEDIA_LR_ER_FR,
+	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASEFR8] = BNGE_MEDIA_LR_ER_FR,
+	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASEDR8] = BNGE_MEDIA_LR_ER_FR,
 };
 
 static u32 bnge_fw_to_ethtool_speed(u16 fw_link_speed)
-- 
2.43.0

