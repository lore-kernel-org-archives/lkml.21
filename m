Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924610;
	b=WIO1jahZ3/k1YvxveE2eWScK8lJpl4poDhnHYdGf332xDy4GpRdJN+r0IS1SRZdOW39P
	 tZ1B8c1538HDZMStcmKfmdo2BXzvUx+EIyE3lvwhtrCfnylj5W0u/+dCsPc7UGuX8AIQH
	 +REqBnQxu2BTgG88kGRSMT4WCwkuJseVeR9l3/dVA0sc+9c2Eg2IeAxTYJJenYsFx/A4C
	 4XJhiricBJTvAShZvsSxX2bHCAXxN04dwbJEdFjgXhg7sG6yTk2QAFEbJNCeazT6i3xsx
	 5qmHL9ywGVHrktHQUbThC7+zSqxXJur8l7qdqxEnKKL+VduoVjk+IyiqPeGjveyYpjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4gUNY5SalVPZJb07JpyL4B86c2HyD6XAnMrTTkrTKxU=;
	b=yPLPbGuIltAHOWZPzdxoHRZawfvbi0exaBlxN4qY2LXPVwWoYYrJsubltf8nX15crQFv
	 k9oYFDWyhDkID70/eaqRiCSZ7Hoa2Me58YQadFJb4i9MeuGDfE5iHD4E7/t52sDGt7C1q
	 RMu6h3U9RAAx0qwAeaC0zWK3ycSun3BR7j4/mJBZNdHUUCdLeFTUalrdoOyHLjiGqbP1x
	 W+toYDCeVeeFfZlO9vl29LU6gn6LsKz95nbt7Sst2+S3s31z6BiSdLwXsSWkzwSW0OrS1
	 AF6fTddGFP2n2eQGzr5Ag5KUPjF9iQwZUxEi/MJbk5W1oPiS4VaErSnw5hVajuFus9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsOE6d8m;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B11606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34B11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsOE6d8m
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-93a40a9a01aso147076185a.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:43:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796924608; x=1797529408; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4gUNY5SalVPZJb07JpyL4B86c2HyD6XAnMrTTkrTKxU=;
        b=FsOE6d8mH26lrJciyPGYDPwUIb7g+/rY4JUwXI1WWlXKJIWWrWA1K4QlXspK4zIDK3
         5/+Wh/SYW2erSeXWMLCbqFA3Df59iNkASjwBd52V6lwu7unEOaw5yO5sdv06N1JPBlZ6
         x1a5JG0v72um9wOebSCQ3mXzgrJuZ8Sq0RkGMZr4vpMmri2NSXnYT3MnPUEyMAY2FTMS
         U1pCPbYx3cfF0s1HP9Pq0fidEw5ol/0y5t3x+Bx+m6H0VHW9iJ/aeI5PPJeMWbSrE7IG
         9MAX1p0YoAW/5t5iIjLW0hGrqFAxihUZAD7I3g1m8oijjvvHD5PCdgcJ93iUhafmUaXu
         P36Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796924608; x=1797529408;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4gUNY5SalVPZJb07JpyL4B86c2HyD6XAnMrTTkrTKxU=;
        b=KC1kegm+PcYYpKxbu+iaTOCkdb6HUQAprzqfZAYYqKCB21pgDK97vE1vcBIhvcy+my
         HiUMCEYO0laR8OOgsIp6nv5O7Y2/1Nfa9Js3sr0u/w/UPYV7m5P4+vVKFyH58bbwFPC+
         pT1zSpi7KRrQbVXFK4n7sxZl10eNbihdeNEsosW5DVP9gi8TIy1917nm4gsJMVu61Mc8
         ntXkIRLiSued7DitC36Fdl2k97oZir+3+U7RcXyZVzb383h24GtCQ4CNFD7Ae8WxJUAH
         gGLWXNgtr9nEgKx8XotF+DdCxwYOess1kXfhqrre4T0zij/FXb4dsnsZje7YNVTnuwQa
         eovQ==
X-Forwarded-Encrypted: i=1; AL+hErFcI1VkPN6pMxc7Oy4ZjQQtaAwsAljEDYrW17TDW52d3xFsihSJrXe6dmyE37XQPmGJBVa3dNNzP7vtwVk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH37Mm0R1E8LnmSmf0td7lS/Vh1vhoVkECGFFHaBVFqSHG4RRg+
	RiW6yqMA3IdUJB7sMCBMrS51s/8w9svkYR76xTBI/+7xphXhdpaXNdik
X-Gm-Gg: AZFdTZdbUOUP5BWvHmGiY51elhOWzEy9FX6yl7K44JkFXqgWS3b9Oev37ZGXPx8hZF3
	Pr3kSO3OeD5hnyyj4AInEEtu6u2tDVQopjBDr6TEKQFrGGkYwYWDA4myWuIrkcczcQycC7CaqXA
	uBKMizhOKFVDUd2RJUUXd/pWcKrpfysZfab0YZtKNdoYkRn4heZsqmUZF7rBtjsuSKVEC2z+JFo
	/lpjrqhior3UUcXX6pjepBfPV+ZNZJF0s1c+UrBSYY0NVeMbzJa97U+T9E7aS7eNmnvghvAPHjA
	Wd/7pCct+XW8hQg+7E0C14/cPLgcX2nD71gKaDVxWHITOFIJdPpU+ka0wDv6RX2AQwsHdwlzrTp
	Fuy+ZlxfJ6SXn43MtW6DwtJXC+PxG+Gib2dKUQMjMiMuUq8Wl0TFpDNIbO4XSZP26K17T5U2qDX
	vN+R5RwA6yqYcDkE0yEL07rtuYvup7XVq917GvBalQlh++qKhx8vMbZu3/oKt94mN1QcPAa02GR
	NcjwxkQehvA2ER8ylLG9yquDcBWgU6mFCJN77UAe6jvj/77HGMzubxk1gqA+4XOB5k7PeAzOztk
	R5TkWSw4HUxPf1v2PHzBgbpMK87Ql+GgEhlQJy7YXElrI0ohfs32prhp4pmmzy7jfO4fg75y3UM
	75ErXgZcdNHglwsw4YnvwD67/ovqpY2sXZAH0VD/fSpLRcGZEgs/as3I0PgY99l1dbtMJxVntxw
	==
X-Received: by 2002:ad4:5f8b:0:b0:91e:a483:3f3a with SMTP id 6a1803df08f44-923d27ae6bbmr54211676d6.32.1796924608185;
        Thu, 10 Dec 2026 09:43:28 -0800 (PST)
Received: from derinbox4.internal.hgci.org ([18.10.132.175])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1198bsm67806d6.38.2026.12.10.09.43.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:43:27 -0800 (PST)
From: Derin Eryilmaz <derineryilmaz0@gmail.com>
To: Takashi Iwai <tiwai@suse.de>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Derin Eryilmaz <derineryilmaz0@gmail.com>
Subject: [PATCH v2] ALSA: hda/realtek: Enable mic-mute LED on HP OmniBook X 16-bg0xxx
Date: Thu, 10 Dec 2026 12:43:24 -0500
Message-ID: <20261210174324.153032-1-derineryilmaz0@gmail.com>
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
index 2d436bf..ce57514 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8347,7 +8347,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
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

