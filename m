Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201462;
	b=uu8rd/sBeMQwD+kMSyIsnur+V2OERf9N/SRFfg0+9qdKen4Qy4gERtg97CoX0vJoCSKw
	 NDL2bNZixkif2z7pVNnwhVjJT11+7FE4S3PO87w7vMGtni3YedOX4XYKqTatSlIqCPKwT
	 +bC07Fnnu0QURgUOeShgys3mvYkRS9Qr+cTDXos6GVgY3Wn+eZNZHJwtiz7pZYXeBnr7o
	 mDEMRXN/uHT+EHAa7sBG5YkwvZ3TEKaWNcOGCp/8Qd/CynAFsxp30IzuSMyIRdHS0JjwS
	 FxkpoWCKIb4AZP/xt4q+htsiYiafQnOILGaQHbd6hiDivXzP0FBvw5URF+DI1mB9lvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=irx/BCniusWQr4uz8LtWahs0jhCDouv7AisIAKG5pBk=;
	b=EpihKesllWUC40elB6ViZrw4q/4tXSFZPBu+BvEQtt49IHF7GNOLYAfmMUvD8FxC93X0
	 vxx88PNynSXJ0+MxugmYrGBvtQYaNd7gaa7rMCH8xVvLQN+w0cgu7DMVRE6vskDqwWzXc
	 blhhMtn3yoBrkH6qef0CUejjrHIujTPODHOs2I3RzQH8ZWC2SYLnOgvON+quRqqdBKVtE
	 3koHRpYO057TaHhjByLKk7c3D0A+PzxzfPekFFFadrQpqQs261ioYgJA/FFSIqxbYaOe6
	 iWDHD8RG42IvTyFT1ZOnXilpKgarr+f2wUHFPszGhakSDwC5svpJXhy+uHK4MFhPAzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BeXYTbFT;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 597BB606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 12:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 597BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BeXYTbFT
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso195407f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798201460; x=1798806260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=irx/BCniusWQr4uz8LtWahs0jhCDouv7AisIAKG5pBk=;
        b=BeXYTbFTDpCL4D6i8Ey01nZIhhQNEAZ4QVxlZ9Wl0Dtw1ayE994pw2oP35GKlnlJnV
         dkw9x9wmASGbw3hzSz7X0icUNYX2W8nwzjluF42+qQrlb0yXJADbiH70i+0vIQSPaW/y
         2YtenFYAKJW/prtVZLl+zcwwoxZEFXb7M8ijpr/XepKCCSi86pbUVOD41ZAx/LT3yUUk
         NKj8Y3+4PnIKK/Z3/ct2hovgSCFIFhigjOcscMwVyhD0fW5hmr1NmXyhO3TDZ1QBNA36
         gGUVt9vZ5P3AUDciXPWn4eIIDp7rzg1Xf3/qOxFk3G0Z7lPntzQvYCoIpuZzuvFLOl2R
         yd/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201460; x=1798806260;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=irx/BCniusWQr4uz8LtWahs0jhCDouv7AisIAKG5pBk=;
        b=E6wdxV8KgOO86hqPJtHPbFgJvxTb8wb91P44bJUTE4SAyECKNyE29hA6Sdh0qhA8Y+
         RFHuljIQmac/N7y9arKvRe08CxIg8QeLoC12bJx6dozR/kK6vFj+mBV4JBGmAz7YvViC
         vB2fzzZIWjx/BJ/ZgCmi87EzWMByIvW1m4PR3CziW/EC/dfIle1/OM5wNGDOQz3Z6iFb
         LOysUdReXJhjNJVpyE+FlskiHl6xTmSrVt21X/wS7v/U/0x+xukU6O2GM02CKqOo5pbT
         adf1s7c5QLtOXn+iOaMFXkpAs3oGM6tY8r/ZUsxkBZj0adbLup0UC6BIL2PGNG4aqeDc
         ZSPA==
X-Forwarded-Encrypted: i=1; AL+hErFGgjkQiW0NkzIU4/UBqNKkWVg6UNBu7XVt/++FOuNDSxWjbtnxXJvS29Nf15p/RENy+6856fhAaYeW074=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/2nm7WAwHBaNs1ru/WPyMajn3EC3xtYhUHqI6X3Xq5j8VFZs6
	9R6fdR4mbSbIeDLhZ4QJpOC6rEc5ypJNTiA3w001NJ1aESisYqiKbJCC
X-Gm-Gg: AZFdTZcs9eJQ3sqjb7GqdVfkIhDKXjqky+OS6nKGzuNcSwg2KtMWIQibZ4QD+baf9pz
	Ek1RWm4UtUzymsComx/CVAP++kiAKbqawMsJNKV9RG+3H1Tgyxz7jxLyC9/aGXnSjKjT6+/C61L
	pGNSofxcKTOQSLcbb+Ac028xON2x0FTtM0OU2F09HL4EXsSkS7u9lZq1Q3S+Y7H6RPVZv5AjiWB
	iI2z3pfiKdUUfNvAeePV/pOre2bkdkMRhom14e82DqbWlTWiOc5JzcFpHaDLW4x0/ITrT36eQHW
	i1GdOYLj+9eLFY1s1PzRE2Urb15nrY4hIKrV1iW7zkdsfaBE1wXFZWeqlz7vQJ0l1amN8ZL5Y8+
	QaCnW6YktRO1O04SHNukua5JUBextqdfUUl/K49GinCNtjBEe4fmcoBZN0qNy0T3ILRrCkafL0t
	uwUnJrZeAmNWgm6O+vhNEP35ERwaYunX7GK7t2BCCqxW4LVN758uRrUykoDX4mcWgYM0kHfs5vI
	g96ea0yHacKM6jyUanzjt57TJcJKf4xkcRC86p+iemsLzN88W2La6Ch4xe/jnLzeimSuVNw7rVz
	M3B6/3ax3n/fGm0rwTkMLVUBviP5IEsb+CHD8uKfxczJ5XiLk0CpZefMI5QLmFTinI0nMR7/HxU
	=
X-Received: by 2002:a05:6000:288c:b0:4f1:5f0d:8da8 with SMTP id ffacd0b85a97d-4f15f0d8f9fmr295447f8f.11.1798201459468;
        Fri, 25 Dec 2026 04:24:19 -0800 (PST)
Received: from TRLSolFedoraOB3 ([2a02:2f01:f01e:8c00::1c1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a372csm17950112f8f.16.2026.12.25.04.24.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:24:19 -0800 (PST)
From: Antony Tirel <tirel.antony@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: amd: yc: Add DMI quirk for HP OmniBook 3 (board 8EE2)
Date: Fri, 25 Dec 2026 14:24:10 +0200
Message-ID: <20261225122410.376274-1-tirel.antony@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The HP OmniBook 3 Laptop 16-by0xxx with board ID 8EE2 has an internal
DMIC connected to the AMD ACP6x audio coprocessor, but the board is
missing from yc_acp_quirk_table[], so no DMIC capture device is
registered. Boards 8EE3 and 8EE4 are already listed.

Add a DMI quirk entry for 8EE2 to enable the internal microphone.

Cc: stable@vger.kernel.org
Signed-off-by: Antony Tirel <tirel.antony@gmail.com>
---
 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 13703f6..cf86021 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -823,6 +823,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_BOARD_NAME, "8DC2"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_MATCH(DMI_BOARD_NAME, "8EE2"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
-- 
2.43.0
