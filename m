Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532781;
	b=Qs8BJVScX9cK8SEQZRbptLY9XMsKcX7rRe8asvBXDCZuQUnQbiNuUkkTrcGD/WjCjXrG
	 HQ4/VzceOosGQ8SrN3GLHndRPtHSEY5AapnO8FCcLN4w8cn+oyMPrrtHGbosfrXK5TMep
	 DEhNfhpN3+0hmPcCelflafeT7yH+ZuragJgdgLAVBXn0XP15qJi9GnNXKXGzASCMdrdOH
	 kYGghOMoNdqlgzTkQgmCOCoOKIoMRfnLY/7hR2smvSqCOFgFskU9NZiv6QOgB3GDq513Q
	 dPvQwkZhpgub6Q7dVDN1aJW3HLu5WvOCTweTof71cgubNx996zGro//hYVKZSIDkcUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=FKp7dFVkSnzrbtEGSUs7gek/2hTwATMFcRi2o8nFzYo=;
	b=yTRlITwD9bcF/i3wYnZ6u4AaHOikIOJ+jqQ/mlIBFwezRcobr24Libnp6iabzfOf1o4v
	 840dU89kPO0bnZIV+FTrh4ymc7Uxz8aZx3+HfU90SjPJg579hi6U/a7RmH3OqrnBc0BXK
	 IvOIphiCoOYk6NCUylgzbsvMdAoGu3l34qDQXSIo0Un0/If7dcoE2IwxWAjlAxTNsuJFz
	 0ulU9EP5IgzvLVuOunLJUDMuLmigLpkhLMTsfv/7YivHgYnlMSuAI8Dnby6cpp0ONEGlp
	 aIGq0lMwZhJ4FDeUxNKDAzYtuP0zwBvBmoWUbuoZsjJWz8wa/P+c37MPFnkI3VAndHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebdFn5X8;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE13606A334
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFE13606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebdFn5X8
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso394562f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797532779; x=1798137579; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FKp7dFVkSnzrbtEGSUs7gek/2hTwATMFcRi2o8nFzYo=;
        b=ebdFn5X8CFF4rDUD6DF0VFFPQUv+A9HDDe19Gah4QQiHDDXGiiWjsNslCqugcaIG8T
         ldfx9a1QHCL7s9CmjbX4Tsv/WZTH33yhlglDD4tLTmsZTPNiWgiy2sqhAcAXPuyI21zk
         TooxwQ1vErxjEc8iJ56U/AHNtd0xbNYYeJElKWoEXE9i0oUFzbTgNCmTcMbtK21hk6zy
         XxBacvBmbFNQyFPt3nJoStAzKQ+7JkjshWRS4q/xRIL0et3RO1ZfQ5a09+rKk3Hj3bWz
         AXdxOytqp4TUkECe8tW8yiH55KX0oyDm3EDZltEBoUeCbR5WZ1wUhQz346rMDhTYazms
         X5uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532779; x=1798137579;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FKp7dFVkSnzrbtEGSUs7gek/2hTwATMFcRi2o8nFzYo=;
        b=GbPujsW5fJNae24zo30dGgNACVOHBqnlm7SQU5MtA/7GgXHLQ8brP2W1rfBy97WpuF
         +i68pFw1pAL6gAzPgm8u1jwbSvDhQLWHOKeW318/Rtp2BO7GU8xSrG/hW+Tpz1L0UKS0
         JJa24ABrOw+XzaqeHgOiKBgNw0liHjntSw8zSrL/RxEnz+iAvNNSlEDWlHUZZ3DONZEp
         fiYRIkVBaK2+SUxrqSTFMBgcgskJ+cEJtSVYlUBElwY5ZhV6IofHfvBaryrpnLF/arDc
         hSQCffYyqQ39rru0VzxIzukc13fWrtCQivHfCmoJQ6okk0Y8AAyzNEX3IfmFlPeeuCcE
         NcQg==
X-Forwarded-Encrypted: i=1; AL+hErG17xGrFM9JSBpEcf+ycTgrQfz+xE2N7BYooOsE4mL5ahGifMPbp8vrzKSHFyKESZLigiDHUAtwxVwWvi0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEShOQhuSIiHmZ7cMa4oLrza6GFsOWvmy5gF7shwl/LSlIFfcXH
	j3O5Co09SZKTl7/oiNFSjpHICTJ8kOtSF7ff+5EUeaOLOeVNqEl9aFFByxWFKg==
X-Gm-Gg: AZFdTZfkmDiibb2NrPy1wHwEA2nHlYV7bca6p5IO1tn8JlKfveo2Uav1YjgRekMjvSi
	/wjePBh/P1CwoBTgKTNnT7lp6yervvDLCPCzK58HBKMZvDhQGZBuYQ3uCOIdq/hxSxYsFhlhMfb
	OMlglrNlZvDPZbmBRRiH2CkL111CM3cPfZ2l8EosmhpXqVa8WcNwaRzedkHHCylAtGu9MtR9uZU
	WGJK0GwnNa8m3O7km/ZNrUvgxLRMWMSb14MZyL1BSMSPaS7w+pjV5MfmV1cu+zcxBgUObOkVweJ
	Mq/VNeXzwT187bCYxH7nbeA4AyEtx6MIxqVNSakPptG3ui2VRKL8yBMoLSoJUYKlHI+wBxfY774
	3oQlMkrOM8OzDnejZj8gxxW4unngp1wcWXXtk1Zx8qmn5a9XyLc0WFEEHMYsm10NAgqr6Lv397o
	KoZlYYXmdMWjx+SEuo1NYDorJUZ+mKwytb78r2wXMBIwyXY96rAgTiDkVa+XTtqMMVhAGaWgqwd
	2W4gW29nbBvhjjZ9yOoK9uISwB6+QvQlR3bACMMAqETpnSLyXbepQCgKCxhpzQYBTLJ7JZOAdff
	4+gG4UTB+YEQpDQwqIBFkHdGd4+PvXLr+FsRSvG/9g4w6AMk/i2s5fVVTWwifRzXHVcBJ+ijmLO
	Y+md58629btmT
X-Received: by 2002:a05:6000:430b:b0:48e:7470:9e98 with SMTP id ffacd0b85a97d-4ec1d5ae802mr4459766f8f.39.1797532779179;
        Thu, 17 Dec 2026 10:39:39 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:a2af:d8db:2126:510e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecab643c23sm3315757f8f.12.2026.12.17.10.39.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:39:38 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Thu, 17 Dec 2026 18:39:36 +0000
Subject: [PATCH v7 1/3] mmc: renesas_sdhi: Add macros for RZ/G3L
 SCC_HS400MODE1 TMPOUT values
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
Message-Id: <20261217-sdhi_hs400-v7-1-16833f932065@bp.renesas.com>
References: <20261217-sdhi_hs400-v7-0-16833f932065@bp.renesas.com>
In-Reply-To: <20261217-sdhi_hs400-v7-0-16833f932065@bp.renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797532777; l=2023;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=cBBG08P/N2lvqV2fIHSv8Shje2S0LnSjYc2nDnkZW94=;
 b=XCZpLXmkyvB+lfKvcJ8vW4nLl1ASCqwsX8rBQAShMkSGeGgNSwaRFRbEzd3tGjaOaWTV4/fJs
 3BGxS93wBURB6RHJoIgvg5TgSQeybYjZxjeZ7UogH7SN7z9tPrqnnDb
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Replace the magic values 0x0 and 0x1 written to
SH_MOBILE_SDHI_SCC_TMPPORT2 in renesas_sdhi_set_hw_adjustment_delay()
with named macros RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V and
RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V, making it clear that the value
selects the TMPOUT setting according to the signal voltage.

No functional change.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v6->v7:
- No change.
v5->v6:
- Updated the commit header to mention SCC_HS400MODE1.
v5:
 New patch
---
 drivers/mmc/host/renesas_sdhi_core.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/renesas_sdhi_core.c b/drivers/mmc/host/renesas_sdhi_core.c
index 5e649ef20990..17ac01ff5e82 100644
--- a/drivers/mmc/host/renesas_sdhi_core.c
+++ b/drivers/mmc/host/renesas_sdhi_core.c
@@ -336,6 +336,9 @@ static int renesas_sdhi_card_busy(struct mmc_host *mmc)
 #define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4)
 #define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN	BIT(31)
 
+#define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V	0x1
+#define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V	0x0
+
 #define RZG3L_SDHI_SCC_HWADJ2_1_8V	0xff
 #define RZG3L_SDHI_SCC_HWADJ2_3_3V	0x3fff
 
@@ -375,12 +378,14 @@ static void renesas_sdhi_set_hw_adjustment_delay(struct tmio_mmc_host *host,
 		return;
 
 	if (host->mmc->ios.signal_voltage == MMC_SIGNAL_VOLTAGE_330 || force_clear) {
-		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2, 0x0);
+		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
+			       RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V);
 		if (hwadj2)
 			sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HWADJ2,
 				       RZG3L_SDHI_SCC_HWADJ2_3_3V);
 	} else {
-		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2, 0x1);
+		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
+			       RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V);
 		if (hwadj2)
 			sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HWADJ2,
 				       RZG3L_SDHI_SCC_HWADJ2_1_8V);

-- 
2.43.0

