Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651166;
	b=Xh2Myg3+iBm/mU6DMh2uGz0T5bPORhK7eSmlQvNs1g1Tuh8HRqVhLHFsVCsF6WiHjSuH
	 X/asl7NNFrVliP360uiJsjHm0r8hs0ihH+XldXLSIvPXhY6IKzuoZEzmoRHIQ1v9nqyiL
	 jxMkblY+pzrRGh3FaJY4wW9MJ4moodIdUPYc2g7d2jfVMd5L3gDMPyScoigTaWuKXDLRZ
	 kovQWUMrDcs4EWm5dRhPlcXgZPuWuOZmi9Uu7UkLpOFDT8/uFAFVoot7ot5ifVGGcYS80
	 bFhNShHH0t7RlB1n4j2zEdz1sCJVPFtZgdQay0NlaiZotygXIwW6FvJAo/MpWTnOlOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SfsCxa878ivAbzYliMbcMRbFphXbS9gq040U63ywqFM=;
	b=xdK33Vw8IlAmkhy8QETeGc+qKNiPEyin9TVGnILTB8PhsuaMvFJxSJ+0QRjhentBZ08D
	 epOlN8uRZFtOt5Xb9s0i3Zs4MS5isbVNMrxtGuaPa56LLmZl0pOragsIIcqrtR/bUl7SC
	 8+UmrwxK6+llvJY0IWgXtBf2DTqUdxcjX5xY2bCNmmUo4U0eEW8XPloBFM9SDJp2DkvPA
	 tR+vyDNlN89Rfti9kER3BcMo3R5Du+qjgME81JrD2eb8w4iv+HmqBqU6T0IdydsrYiLMf
	 pgefhzghdLHxhZTU1wRcMvVwq+V1d66bsBkSyutQcjk+kRisZ0j1MpbpbBRhQu8hy5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W4GRqsoz;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9586606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9586606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W4GRqsoz
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f87a29ea46so4509265ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651165; x=1799255965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SfsCxa878ivAbzYliMbcMRbFphXbS9gq040U63ywqFM=;
        b=W4GRqsozCYMJb6ZRmvVgKstAKTFYTtJX3QPTfcCaZULJmNfXvlIt6ANP1kVGyJYFqV
         DZkeVVOwqVLR3teTu7Zp28GsJDwH0z4ZGNQTZ6DmhIChjwL7s1fuuvWqqDQjdPC+t6/L
         5KEii97e7PTm+XG21XkFLq69AZZPpJqFcEgIeyR7ITmHAh2WmXWpUfKw5viXr4lwfCUX
         BiP8rMI2Ea/380D5qXtSYD/aOXRo6yeX/wdnsK+N1kf1XPgq7IOA+iPKvF09x59u1TVF
         OS1Z96PtMzLB50sXpQNBwASRpRwgc3MmbUh2lCyMuoiP/l/LAJX1uEwb3tZB2BN6U0i8
         4muA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651165; x=1799255965;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SfsCxa878ivAbzYliMbcMRbFphXbS9gq040U63ywqFM=;
        b=zpWvGPEz3urauEdDmH5elU+8RsMcOIl0ef1EDZEYWo4Nf6MiZ5plwToGJjdKsFc34L
         Y8s8ZzyRDywQWaEXGFRcvwIvjKNh9jEUUXaVDM7Lnqg7l5IvA7pKHiIixd2X8WdoRdgH
         hYCW0De1+95iGY0BNzJeWN0jUwfee/hjN+A+4KiAImMl8OZUs3Xv3PVxKBjPI/cLeWc5
         vMuxeqf1HvXT8fvj+fxI++KPMnY2kiTzaTd34hCbb4MIVKkTPkSqz3xgSoiyJnNnnp5K
         YRn+1VMm4rvdNLViJ2dbg0rO10YrdRtYIgA3jUthD4LXRfYG9JfJHspb73aoOPLg9Jba
         lqAQ==
X-Forwarded-Encrypted: i=1; AL+hErEOW7g2CKnHDkl7bUCyebaAgomvuvyhK0pthqkyk/tqDIZO8BuBohjV6DVBH5RyNGVRhhlj2T80mwhHVm4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5JtEx68TXteIiTUciIBPvoq8HJl94sqeVDQYgIa+UToqVEqLr
	F/Gk1Sj/tFmsppu/+qeGcdX2AgQd4vc/Nd6ZRZCBT4TRPKAM/0nPQvM7
X-Gm-Gg: AZFdTZeKnNIYhBMaf55HBDjwIxB5gzzSuY+SlwEKH7YGdVm0kntxHMjZ0qXBSzafMk4
	MrknzKCHeVKCb0LdvIt+NDFQjJxSgmeWXrix55qVEFKTcU2aHz4Ka7oHSwidZE82s5QVlSjFkAT
	YS92VXboQ1tkfLEF2uz9CCn5XsokRSCh6hiFrTdSA0QcJTLhNtFU7BYxn6HciDxeSlceXBa6sEL
	q+oHI+EOzjdGOjquEWxp4Enlo0UW3z6USErzwP+3SEiJLOvpGkn8ObP6zmhUiMJ3TeKi8Jo2pIO
	5N1Ydi71Cj5Zt7HQEN4zz7WPcjYb/ZSQFmTxy6OZ6aKoJQ/spQCp8qFo/EjUPq0oEYo9/sBuRK+
	DBTMLGdfwO0Ig+4reUJDJejIro/lOhHIIGKot9WMxPEfJtmLDWr0SHjf3QVwsaXeJGjwYvkhRbQ
	2IpHHQgsRGNV2vd/Nr8GtJbp4L89AYheBLHPXjVaKqLtY+N9Va1wPsydDYvljY0roSK3UQGaEla
	eSjnT8noqrWvQX7C/lBncVJvD6dilhdM6qFvpMHHhvB9y3q46fjw7YgcZ8Pxlkhss7bQFmlhkZG
	JUotoNWftQWCY+ie/mIOV7bTNe4uaKcXUHneA0R5sJqg4E25T7I5fOnqsGZAXooN9zdIAjID3GV
	mUOzRrLPkDpt3c/pGXRvAtkS3jMzSZXAaOUuaVI6CmDjdGeNu
X-Received: by 2002:a17:903:2acd:b0:2f8:8b37:5190 with SMTP id d9443c01a7336-2f88b37522dmr6573065ad.2.1798651164963;
        Wed, 30 Dec 2026 09:19:24 -0800 (PST)
Received: from inan-pc.www.tendawifi.com ([27.124.71.8])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm225205595ad.72.2026.12.30.09.19.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:19:24 -0800 (PST)
From: Inan Ahammad <user.grinch@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Inan Ahammad <user.grinch@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: amd: acp-config: Add DMI override for ASUS Vivobook S16 M5650GA
Date: Wed, 30 Dec 2026 23:17:20 +0600
Message-ID: <20261230171720.12144-1-user.grinch@gmail.com>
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

The ASUS Vivobook S16 M5650GA (ACP rev 0x70, BIOS M5650GA.315) reports
acp-audio-config-flag as 0x10 (FLAG_AMD_LEGACY_ONLY_DMIC) in ACPI,
causing snd_acp_pci to bind instead of snd_pci_ps and breaking internal
audio.

Add a DMI entry to acp70_acpi_flag_override_table to override the flag
to 0 so snd_pci_ps handles the device.

Tested on an M5650GA with CONFIG_ACPI_TABLE_UPGRADE disabled; both
speakers and the internal mic work.

Cc: stable@vger.kernel.org
Signed-off-by: Inan Ahammad <user.grinch@gmail.com>
---
 sound/soc/amd/acp-config.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/acp-config.c b/sound/soc/amd/acp-config.c
index 1db71d575..a061a8461 100644
--- a/sound/soc/amd/acp-config.c
+++ b/sound/soc/amd/acp-config.c
@@ -202,6 +202,13 @@ static const struct dmi_system_id acp70_acpi_flag_override_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "Claw A8 BZ2EM"),
 		},
 	},
+	{
+		/* ASUS Vivobook S16 M5650GA */
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Vivobook S16 M5650GA"),
+		},
+	},
 	{}
 };
 
-- 
2.98.0

