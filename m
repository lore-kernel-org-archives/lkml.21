Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354002;
	b=Jc1TiyA+UMF1eAMQ0bM1bMRdbXFx5sra0QlWKzDHRpC17PWTnPc7Ne3SMXL6i5oxtB5j
	 Ika7Z3htx4miRQeOXttOQF34U4GjzmYTyZ5y9eO8ral+DaRFmMgd7iElP+8tJLitjpVvN
	 vAKkYYsyrfp+pP6vnr5R9x3C2w58+CLoLoNYs4CR7snKESo0E31spTjhls+lRZjYLykPL
	 fHNtbDELdFmkE3YWzZBpE1mBBOdfjpczFov3l155y6w8NbJks4ZuK8My5QnRDhCOvCK7u
	 9cURjJWrhf9wqf31cTff2ZkZk5pnmD/ANi8nMzbZs0dfpdl7u9bY31Va32CyzqaOBtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354002;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=P5N0JEP5ejcvC7nFlE0Zn8HSzONrn/YAOlThtpbyJMQ=;
	b=5IX2GwhBMqPpEH0t6F8ml9BQaHzaljjLvl2Gw0xg/DVQ3r1hdwOONgWcskwiIqNp8Izm
	 A5SYg/bNcjiTvf4m1B3lwqfe+Oxz5grE51/EU2H8fVMYk33mwZPM5nYJFXOgThH5TlVIH
	 +s6Ia6xO48sKKHZohMjnMB1Bzi5LJwP5lORZuvdzSbqNe1DZZz+A9bbVldKYbxD1YXHon
	 R9FpIy1zJ+tHrzwAjnjzmFqpQtfsfaJ4yNwqUNiRUJ3IuED3daXapVJXuEPwqzKFfq6fe
	 o8hJcvRaheXqUGXk4NsxxeoR/EjQO8c4WnN82qks0RFZTBT1jbmcGL/nh9CZTDeW7xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14648606A336
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 03:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14648606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67dc7eb1442so443944d50.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 19:13:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354001; x=1796958801;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P5N0JEP5ejcvC7nFlE0Zn8HSzONrn/YAOlThtpbyJMQ=;
        b=jFPHVDQYKalcfISxn4oPEmych1W7NnJEuxK7bhEYQs0JNPo6hMG67/9PL28rC1HY3q
         nnEl6PgRVbvIqZo+k6v3YAAy7lpl4jyG65ZIEyrlfDeU8nsQGDNIECvl+zMml+TxbfNV
         xPGAMTJbDN3kOdo0BH6JcohpqWlNrxKXAwq5jK+g6jlDxFsQvGEXWZODHGX265gIeWkG
         e+Hp7eQ8qmppuO/ZZw4W/lFLbIVPLkXcI4aFpLIBMao2j4E5dVkRVSC3wexSkVnPTTt5
         sSG1HgfAzYs/9BJHI4UX1FarXlgDT3ugQCXW/vnzdLQGjae5hzLQwLyH/j+CTwSnHgMO
         sL4g==
X-Forwarded-Encrypted: i=1; AL+hErFM92esnwW4xtcq2fmCJ+jsDefougVT3g7aIiimWAfwYwfasfRY/NrVU3vgFxZOBNCu/pySBnIXreT1Jpk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BMNXsfS5WNe7MstiqlE0YLRLq1/kP81UmTjJAJVttGHclphth
	l2HjxrgVIvPE+lCXyw0RKTw9FW0KiTT95hMG51epcwSsCo2ibe7/Rfm/8zEQXURSxBI=
X-Gm-Gg: AZFdTZfUWwfmRnVztWjv6mOE9ze0DBfE+hT6aSAOQeMB/K6pUkDGzka9tQGVM1BsyDO
	nCL/KzIhog9tM9Movip2Cb0KKWZu9N+BPQl7F4ErgofMieh7Abt0Ivh7vPLpYRnfKlE7Ux9latv
	3vcE/dI6aDGo/GyoOBGQGkLZRQ1qQhsknomdZ+VfI3Fwl7CC/0YGTZymmSBWWKQjM+oRJX1cweQ
	H1zHMSoehHXmMhoFdyUFjTI0ZsvrKhuYd4bL04NAGREOlVjbSAvw78XaGy/EQQnNauI2inZvEw5
	et54n3RF/tOgM5zXdlKu6dgathxTa6qHEl5ntFHgO49HiCtlOdctnU1esmCDzjo7Hsr/mfVLeyx
	gIIKuG7u0+BG8iuxFY84NEEUbVnJmHcW5nZ7lResF1J4e4cmcaZx25m+/c5skApPi1xTWTmq3kq
	ivnIrI5y3Ru55lGqRgk01hrUo1KmbcZZIdmNwi/AzBbf00T0IO5ONskkwAe+ACS0AjLErE8Amx1
	dTdyq23UTM+B6rd4EdSztLfqdzKyN1+7XWuF1hE0UmqIz6Q3Umy7w1tbCR6s0azR+49QaIwaJ5U
	aKACBoBlazSsrBhRS5bwcNkVzgF4BbqFJJ4m+vm6ozc2t5dkEejRHZaGcCg+PQn14RMdxOli+u6
	1vr18QAP1EE/x0oJ76oeiQH9AidPoZ1gThnnJkg4s//vej5w7/VvdvpirtNIFHTVze06DhSj22E
	9Nc8YrALSZFT9uBuoppKKW9vw9q+MsIg==
X-Received: by 2002:a05:690e:144a:b0:67d:a3f0:7d98 with SMTP id 956f58d0204a3-67f7245ba4amr515695d50.81.1796354001043;
        Thu, 03 Dec 2026 19:13:21 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1ba08sm502685d50.14.2026.12.03.19.13.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:13:20 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Thu, 03 Dec 2026 22:13:16 -0500
Subject: [PATCH v4 1/2] ASoC: ti: omap-mcbsp: Use all 8 bits of CLKGDV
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
Message-Id: <20261203-omap-mcbsp-tdm-slot-v4-1-08985f4284f9@telaak.dev>
References: <20261203-omap-mcbsp-tdm-slot-v4-0-08985f4284f9@telaak.dev>
In-Reply-To: <20261203-omap-mcbsp-tdm-slot-v4-0-08985f4284f9@telaak.dev>
To: Jarkko Nikula <jarkko.nikula@bitmer.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

CLKGDV is bits 7:0 of SRGR1, as its comment says and as set_clkdiv()
intends with CLKGDV(0xff), but the macro masks the value with 0x7f, so
a divider above 128 is programmed 128 lower.

Mask with 0xff. The only set_clkdiv() user, omap3pandora, divides by 8,
so nothing changes for it; this lets the set_tdm_slot() support that
follows use dividers up to 256.

Acked-by: Jarkko Nikula <jarkko.nikula@bitmer.com>
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 sound/soc/ti/omap-mcbsp-priv.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/ti/omap-mcbsp-priv.h b/sound/soc/ti/omap-mcbsp-priv.h
index da519ea1f303..324c5d7d431d 100644
--- a/sound/soc/ti/omap-mcbsp-priv.h
+++ b/sound/soc/ti/omap-mcbsp-priv.h
@@ -136,7 +136,7 @@ enum {
 #define XPHASE			BIT(15)
 
 /************************* McBSP SRGR1 bit definitions ************************/
-#define CLKGDV(value)		((value) & 0x7f)		/* Bits 0:7 */
+#define CLKGDV(value)		((value) & 0xff)		/* Bits 0:7 */
 #define FWID(value)		(((value) & 0xff) << 8)	/* Bits 8:15 */
 
 /************************* McBSP SRGR2 bit definitions ************************/

-- 
Git-155)

