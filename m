Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833563;
	b=tRht4JMpmG60aFdlsPF5PMG+ZkYxuWvJnI8P336b16owjebgLMDl4QXqChE/QoPgUR3A
	 WCZgiGIz2p9GRzfH4+nWAfaLNAnN29ybEOEyI7qF+P3678dftdA0mlH5pok9qVKpyrRrV
	 GhksdOpOROUs8MIKEieiuD9CrSAkaYrWLISKUNASjO8nLfZRha8Ty9bgnXhpuk1FNHfnw
	 JhHHo6oEI49QueF73+WLtPLwkUIILWFErysQMLLL2ldrZxpKyZB7M6okq5HaK37n59uz7
	 peAM8po7NVJi/8xZCDxz9iHaft2HSjZBfEHYvdxXlvr9jd6c58Nfr27MByZXfVVQAxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DEHYJhNshjqUQn6F9UHWoysbPC9SIR20RXi1IFDP4rk=;
	b=OhqSmGHujzZWPNCulFe1l4sfQMXXF5cIWKHTcCgQ8BgcREUzpG+nGni710FIzD8b3rDa
	 piisPWZw4CIaBkJ18i63H1566VCXDJFmUABsecQAQUDoECLevq+Y0bBS3UYEi8KyzUPba
	 WFKYW0VMT73NyrP/dMak/jkWhikR65k3wpypftI9piJdzfYN605BJmgnHGE9qdWQMTnij
	 ENYWeN/Tq+Bg+8Cl8qQbjf3nsi5wlvQy76HhHjlddihE1Msi6Uo2JSOmv2kA8PbojCQwW
	 5kyLa2Z5ANmzP9qJ5S5Jvv3X08KRODj2ghhdkeR8Hk84+OXjd/tsuO+iXViVbwEZL8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljXzqMCp;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62ADC606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62ADC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljXzqMCp
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-949680e6d83so112042785a.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796833562; x=1797438362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DEHYJhNshjqUQn6F9UHWoysbPC9SIR20RXi1IFDP4rk=;
        b=ljXzqMCpvE92MDZ9skaVm3xv6OsflUwMWcp0437GCFK7HqNCcVJqsD6hNHE97zViGJ
         H/8/kM2Uk3zJnEfDdwUWy6eigyeJhEIDgzWkvvO+kKll7lB/DDyXNEn3IGjBzOSKBCTo
         KRmNrEm9F+uERr4Mize0KFBh8wEgHDKum9JODCCKjMEFUsBJxto3DF5e19fJy9dxs7FZ
         u2BqfDGxce/8sKpozdrUQJQLPk+ssJwnrnElQAagP5saPr/tLt0cFl60SibYEyrzf1Uz
         nGjMxIMgsw5Wc2LrM98MPPg9inlebsmUcQ+eUzUvrriUTbSnav+2QsQHNLmNt4MlOHdY
         Avzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833562; x=1797438362;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DEHYJhNshjqUQn6F9UHWoysbPC9SIR20RXi1IFDP4rk=;
        b=cp4IEZt4dBJonh2Ju6AUKhF2Ugi7Qdo3nXsxZt0a9emuOHjD2qXRDun6M+ruFsuLFR
         zZ1GBmZWuXxdDlORyTHc6yYq7EHspPl47E7B++ScyzAa8E3mJoGXhiid/pTikBvWfOoq
         u9NPsTIB2xPaDp8iZtD2iXljEBEhYm8WHsI3Bit+fwEEAhAeToFcQaRNL+XZFrY4Y7eh
         jinOXVUvAxHjE+h1r/zlL+kdCYJh13tsWxrLjnX95Pw4yVt7uLQkNP58ndYyu4vFZ4ku
         LTx6s72/yXPnnCxJka72HZIHh/fPXy2YgeqSepd7AONLCF6f8aYDtTFsR5e1+cPSjTAV
         6B3A==
X-Forwarded-Encrypted: i=1; AL+hErGEiN6i94c/LFQQQeVYGosj+krgsyn6V6ds1zx3im+CrF6ea99rR1/M2VLWhobbwg/iZ8OxTQFZvfxjr4Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sJGh1axF3SAMrvfaIeL1K374Z/ud/fC0e4TcYvNRvUw9b2v44
	ReLcaqRyNiyyuNiiUX0u4zmeodTAUhmMRNq5HDtjHLHRvGGSN2H5zg1+
X-Gm-Gg: AZFdTZeB5viZjTZNGvDSS9xpNmSdfEdQCGSohVCLvqYqShFJMxDJMuoErO1GJPcoB3U
	jCYCUdRlZ0gHEgf3fKvZvF+VvH2WVVPkrDyB1DvG/fBEqagOE13VK0bxgf7nrE1uwYR2Av967WB
	0uwd23UMUACJMrM1SY8CJBf5igxapwDC1oXgyLzDfhQbnV++GeOG1gaOdYtK92hmdhZJxKzz+9u
	0bDxQxECur7noZXMqq8nPU+vhR6tRxWzePAgRLNyRA+JwQT6YhzWy17TpS5WFtTcE/ACNmg1pRu
	ZoMaqWIK3c/WRFsTp3dokVsJHn2C6nhpu4pPw8ueNV//9eqnLUAdbNzxvAT3QjucW7TOHmEjWAL
	OQm29ehhm4MrKeXYCaPalj3TUznAbtxql/g4VyAJa0Xld9i7R7xzQyuIUoQ9MoYRRoNQyBfIHxD
	8DcS+WEo0HHtNJ2DMZ7t15aByVi5rs+bCH3EToK1RNeNtxqS9R4ByewaS3vg0eKfnGo18Lx4t/Y
	ZTMc727UTCLB6iJki0V/1T4Xkv9If5KPjRPFTgYqD7LnnnvCrHG2qHrEViHH4B4chpYE8LbeRc2
	szFt8vPPZUCNM/kcLKqG00NY5sW4wnK9F0TFdFHv+MAd+xMBo5YgEjCX5Q51hNtn/SnOD4haaf4
	eibk4oGf/pQyoe/QlvJCzoQLF9EREt59LmwaVBQLjcyhhTw==
X-Received: by 2002:a05:620a:6606:b0:93f:334e:df21 with SMTP id af79cd13be357-94ac2f66da3mr528052185a.62.1796833562052;
        Wed, 09 Dec 2026 08:26:02 -0800 (PST)
Received: from derinbox4 ([18.29.4.83])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac447e60dsm213415685a.41.2026.12.09.08.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:26:01 -0800 (PST)
From: Derin Eryilmaz <derineryilmaz0@gmail.com>
To: Takashi Iwai <tiwai@suse.de>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Derin Eryilmaz <derineryilmaz0@gmail.com>
Subject: [PATCH] ALSA: hda/realtek: Enable mic-mute LED on HP OmniBook X
Date: Wed,  9 Dec 2026 11:25:58 -0500
Message-ID: <20261209162558.858772-1-derineryilmaz0@gmail.com>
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

The HP OmniBook X Laptop 16-bg0xxx has an ALC245 codec and reports PCI
SSID 103c:8e60. That SSID is already listed for the HP OmniBook 7
Laptop 16-bh0xxx. The current entry sets up the speaker mute LED
through COEF 0x0b, but it does not configure the microphone mute LED.
There is no micmute entry in /sys/class/leds and the LED never lights.

This fix makes the microphone LED work properly, confirmed on my device.
The same SSID is shared with the 16-bh0xxx, which I do not have.

Signed-off-by: Derin Eryilmaz <derineryilmaz0@gmail.com>
---
sound/hda/codecs/realtek/alc269.c | 2 +-
1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index d4646f0..3477420 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8132,7 +8132,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
	SND_PCI_QUIRK(0x103c, 0x8e3b, "HP OmniBook 7", ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED),
	SND_PCI_QUIRK(0x103c, 0x8e43, "HP Laptop 15-fd2xxx", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO),
	HDA_CODEC_QUIRK(0x103c, 0x84ee, "HP Pavilion AiO 24", ALC225_FIXUP_HP_AIO_SPK),
-	SND_PCI_QUIRK(0x103c, 0x8e60, "HP OmniBook 7 Laptop 16-bh0xxx", ALC245_FIXUP_CS35L41_I2C_2_MUTE_LED),
+	SND_PCI_QUIRK(0x103c, 0x8e60, "HP OmniBook 7 Laptop 16-bh0xxx", ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED),
	SND_PCI_QUIRK(0x103c, 0x8e61, "HP Trekker ", ALC287_FIXUP_CS35L41_I2C_2),
	SND_PCI_QUIRK(0x103c, 0x8e62, "HP Trekker ", ALC287_FIXUP_CS35L41_I2C_2),
	SND_PCI_QUIRK(0x103c, 0x8e75, "HP Trekker G7JC", ALC287_FIXUP_CS35L41_I2C_2),
-- 
2.56.1

