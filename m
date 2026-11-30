Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057119;
	b=niBd3qSNvqP/dcXzSMKv2uZHsqQerjwC2oSFmD47Pjz/yZVb2feOW4P7QlgnmkxZaYlL
	 4UjZ4lhJ3RApvBCD1aNfUqGfap8te+IS+8hlTpjbTT9dodxvjiOPnjiv4riic7kEZimKJ
	 b2d5+l6BRHlOLHeXjI83MFRM1EkWd5akgTjXwZ54Tdp17x6foYQzp+e5SYBIp8bXXvo3v
	 dRYyzaJzG/9nkB+fP9iu9NHk1ZXIHVSnqJy6+rMV4V6aBLjtYJq+DXEwQfivbhd0L5mTx
	 ivym4NLSz2XSw2ySsLTwV6zLf8tZHCDWVlEd1lE9paawpbq6AtuAD7jINxccqkkaM4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ljqSRzsdg7NS9Il3PBRQbF1EvFmYp2xVsWkCUf4qjEs=;
	b=2IKFluS166XovYPxa4a8zhkZ9o08HgqFFtSFvZn3WDVHYUVz2n7K1o5f5MaDNsl+L64v
	 vE1YONofm53TC0I/SD4IUZ0Vh7yQUy8w6mY8IRrFLXBWzOMzYD7BJCqdowNq9D9eqOCso
	 vOPJ7b1esZkWMoFIcXSRrPn/P+FL97/mOrr6kxpalbXkhfBpKnexg29915bYXxS7LoGB9
	 2TcjXZ3BtBxScLN8iyZat6K3c9eoRrLHUei/v4znYK4jRtOkwdoZNQG44EMLRlr9A99H6
	 v+2t8Vm/GRf2yLMyIrm7N87U513Rp8bLES0sn6tkxoxeZ+mrDwNrrMgg8RFnOPzoNVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fSS6BZd8;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BD7606A6B5
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6BD7606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fSS6BZd8
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71aed54d4c5so6006080eaf.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057118; x=1796661918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljqSRzsdg7NS9Il3PBRQbF1EvFmYp2xVsWkCUf4qjEs=;
        b=fSS6BZd8dQYxDCvyvTSpGVN1w5HRKnq9L4W3A/7Kj4HPbv6IWlPz8+CxRmLxVjsifb
         ekXYqiyXOHL71pfEJC9rj9tOMiDxP26UyrgVA6Tu2AeVUrqwfQaUzKtVyRS4tuxGEosn
         Smmrz4a1zqX/mUCN6sS5WCRgin4z9xS7qsjyXjZU0jY61z1Zc/Sc+wkj0bHQQAtnYO1h
         QJbCTf4CfOknSnKIGOeFsDcI2sbC8Owgii6e5hAiB3YG5sW0s412iVwjTfIoWEWD0dqk
         eyHCm9lbJU5MhsdBiUjLnXxaHvHOJD1sMEY1BH6mgxfdmCVgjOmbBVFUh09qWxHR9L4M
         sw7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057118; x=1796661918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ljqSRzsdg7NS9Il3PBRQbF1EvFmYp2xVsWkCUf4qjEs=;
        b=rSX/FYtcRYaLwrkH5PXMd7BpU2bw9LbX2XdRgnR/EAps+DFBETsFpU81gJ0KeCaACu
         8T/nJnfpnepM5ke9aocZ16vR6cE+PE7Y3HvEIiOhgjcenSIIqM7hmXb3rCvvNDg9uGLx
         pZ9/qR/bT1d9WwgJSD4d0MOGoBIziDj2VfJjd7k3s9AmjkSbEzSP71gjTumBCDINeGFC
         YZ5mJ5I2K0uuO4DpUNxzpJHnF1/BDLbA7zwTJ5aJibWfyrOItnmB1oiliIspaBJ7Lxvw
         MYI8lhLKa/xvlhpif73ikFD6Dnwt9hOmwqRM4QGQOjsUA+88QfL+UtH70C+/z3ch+TuG
         vAEg==
X-Forwarded-Encrypted: i=1; AL+hErF+09dDmJBYdxMf9O8j/r4dI7icfzxj2MuQrSTHUHV+KgLQ2U23JqpICB2A+AtH2ZjulMnsWsIxJDeKFm0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/z2lN71tgw+0eHpcdZ9OVMGzaaVgKpFkLrKmpOM8hPR+Yywnj
	tbqqzIOdmRJRJb1pUd5bJ5BhZzOMnqsrcttie8UWrzfQntcj5jMy6gZO
X-Gm-Gg: AZFdTZfmGj0STRRzoa515C2ntQqXU0Feo4/iKE3XauOtqKpsIncFUeVbmw83v01tBU9
	NmMGB7eJZyRrv6zWcgJnigVmIRQBStFZz48fQWxwLH4YQMssQ8qBc7K/Ur6kXRFXuHDd8tIK3Ys
	bwbPzdn1Pjf1sXDxUCWwCMybsFVjLEbR7gM7Vx24riUrv8zxCxzYWpHUxw0obx+xigGa+CeMAoN
	byHiCZZ1adkVv8Nf6PRS5wMRi796mUeuGKOoSA31SGxtrDRerktKAWg70GOvaUe3YH2McNHzysU
	uSwIdSkWTTWg9Jk8XSZGrHADcOJU6R7m6HEEiB544e6AxlPx61HowNV85An1fdIl0iBrEZNjPSw
	5TzYLv0u2fUlk7OrGaZhbCau0lJzuIfA2lZq1FRRJM89T1YNkYg9Yum/KxlAPQq4J9h+qcgzYXN
	5xwlqFx9/0rBW3B1hiKtr3b41R3nUY6CseyJ/Kxee8HwKvc94tO1dH+CEzW9V5rkGRFGlPddLTN
	2ip9hEG2O+Mqd1vjTVONlIUjP2gnEmoebWlRwwPtAaf8ZFTSes8pdcxvBUY3ktPXSJlzRIaPL9w
	trpMSmqpLB4sY8feAkHpkJiqvPwQ7CA1GvWF+TxkDszoG2hxFMci3XpiNVjzUoUGEfXm
X-Received: by 2002:a05:6820:894e:b0:71b:bfdc:4579 with SMTP id 006d021491bc7-71bbfdc557emr1045369eaf.27.1796057117803;
        Mon, 30 Nov 2026 08:45:17 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:17 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 13/21] ALSA: mixer_audient: Add readback-free parameter set
Date: Mon, 30 Nov 2026 10:44:20 -0600
Message-ID: <20261130164428.2930348-14-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130164428.2930348-1-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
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

From: Christian Ruppert <arc@gmx.li>

Add a flag to systematically force parameter writing without prior readback
to certain control types. In preparation of the id14 driver.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 70ec3274a5e4c..bdfcb7fcf531b 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -39,6 +39,7 @@ static const DECLARE_TLV_DB_MINMAX_MUTE(snd_audient_tlv_mixer, -12800, 600);
 
 #define SND_AUDIENT_CTYPE_FLAGS_SIGNED		BIT(0)
 #define SND_AUDIENT_CTYPE_FLAGS_INIT_HW		BIT(1)
+#define SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN	BIT(2)
 
 static const struct snd_audient_ctrl_type {
 	snd_ctl_elem_type_t type;
@@ -313,9 +314,13 @@ static int snd_audient_raw_set_one(struct usb_mixer_interface *const mixer,
 	int ret;
 	u32 val;
 
-	ret = snd_audient_raw_get_one(mixer, ctype, cidx, &val);
-	if (ret < 0)
-		return ret;
+	if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN) {
+		val = !value;		/* just make it different */
+	} else {
+		ret = snd_audient_raw_get_one(mixer, ctype, cidx, &val);
+		if (ret < 0)
+			return ret;
+	}
 
 	if (val != value) {
 		__le32 buf = cpu_to_le32(value);
-- 
2.47.3

