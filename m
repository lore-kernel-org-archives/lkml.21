Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575612;
	b=tRLpwMflFhFSubj7xYhqe8YnDcUFzWfvq96w0kximUyq+IB8tIL9C63YpnXcF2npnEcQ
	 mfsan+cRxrTCmZwfCwN//qIbxKO3DV8f9IrrsIwS9Ibw5jqYIdPm1/op3TqBXLfOKZ24A
	 lk6ePZhNOAEYeo6WNQGMWNaqd/4SU69zReYutcxAcEqQ8+WcweaquR0ZMxJ3096FVm4A/
	 MNl5P4itJQIhlRRdtQp8RwbxJZq4mEvSL0y5rHhKkjO6R+0fC+QESmpQSQgmiH6fuK6a8
	 jW+Tis5YRi68bUuyCT6gGQsmLT4pV2xUe1GEZ7aa/mKS4R3DYmDwdRE3GamF6nMPqqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1fc7pTvY0WaAjvo9J/lt7U+WlYK8rrO4Hbs1CsHD304=;
	b=ER+Aj+xBYThQMkx9Z1XQEUazvZM2Opu1JW5I/QXwYIc1CBLCO1JCDTcFL1RNJe9vjEbe
	 m2tvRYBz7jGb0P7SgN3UeiKLMYkMbHNvhr5fR8TJzWphAqlM34gmCMAFxqLyYG7xveBiT
	 aqrTu/TQfIh8AD5HyBTaHgFz4sh5jwZ+KWM38dZYtw1cZGa2GYaOQORMlSsUp64/y59EW
	 azD7oQ6Knbf7OdANMYWkGV/bh5/pKHFV4L+UYjZ2Hv1ELFUA6CED8DAqsViijvjcuQnol
	 K7tdKvaQPP1M/wj0SAVyDfxE3xP+JmRmw0FolTXjFUEeOAdpvhDq1LX4+Vxxm6NMOkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ncNVd7Kg;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815F6606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 815F6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ncNVd7Kg
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-70b875f6f13so2192818eaf.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575611; x=1797180411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1fc7pTvY0WaAjvo9J/lt7U+WlYK8rrO4Hbs1CsHD304=;
        b=ncNVd7KgAG1FPdW/1k969ZiYm8ZX0TVYekfndFWO6rcxOBqzX6lTODryypQTxi4vRk
         iS9D9k7jJDXdMCrkc9B+G58r20QKbhivEpoy/AG7k8lyS7uMoL0gQd/q412TMyxd/ZUY
         SwODUrrIEGEouhK4H1rNpLrYDrdg3wTyOk6yeOuCw1hPIwwje1lzBwnyP77NAevAtzKb
         IwmrazngWwx9egNNXWrA8LWTgvqM/sW0K+PucBb9ulz8kZ0ynH0j1w5Ht73jHLx4FjCN
         CecTQpZZ0vH5HrsHTlH9o8xA9z31/G6Drcr/4OWgZj0mFBXxPALroquNVaHDdX6kqJui
         KZNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575611; x=1797180411;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1fc7pTvY0WaAjvo9J/lt7U+WlYK8rrO4Hbs1CsHD304=;
        b=uLZiofvgsdttvGPUugfO3t7BmC1oySelaTgYFFIuRZ4sfIlP5nG/ij+hQCO4tmfjuq
         aE1Za6m9j7Zu0OBy6XvRfDsdHEe5d3t/6b7S81qHxLngP6u0yVkYXkLdyVl6KFJD0rvo
         d5dj6NTo/Sbxw0iW5u+UUhILnn3rg6C41XU76ZXQYryTXSPrCfOGRAsA4sjjFjuNLYc6
         75UwzhViQp3VP2JqA4NOgujYh0VbJ1XsD3fdN0ou56dN01yAigHNecw+hgCO5EU71+87
         804gui2MM8tRkZjQewvOUvL8BZ0aHEhGPVcDgjKyYhYR9KMMrgQrz/PEfptRfETDGG6S
         +fDQ==
X-Forwarded-Encrypted: i=1; AL+hErGfU4PnaU9qWdqurlUgSQVnBqPe2KxpXp1U3OBSQ0bAC1Q06KwbjAFmiYvD/Y/rRoiqp2fHVQVZj1pSJDs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gclPjkiputRJJqEnHaH2fzfm6wUkPEGi9CySSdyeJVsVGHfHX
	JG7GLBHEGozQdy2buOqzJIgvOYpsLa6SHNKzdC/JRTZe49KTAFpH1Du8sEBuUCbBssU=
X-Gm-Gg: AZFdTZfJ7wDKbVChCWvtVoqJcPygUcn8SWXXYGLQPaU/FczWlPuh9G3mwdsKeghsEL5
	gK9YTphzZ4sknMPz1SOBIZj/+6/zm2Ke1QuHljLuBxb1eYimsFtJnRbKKyNCngW2tHANxXiUyyC
	EwJaxo9V7vDCl4y31MqPB2atiRt5IloiXQeNHwP2KyTFpHMpCj5NbS/YsTHKn2pmAmFeWbKhzet
	cutqkNN83ppsMW8bvnFhGEP9Ct9GY7V59GiCMMkgeNqT3LT2wLHhuM3tx/oaOM+qDOYcU/Gs0J6
	t1LWVyGFcleOxWt1YlPanvW0s2hvjNQ3bdmH0vgC1q0qP//4r4cFr4dmsA+7KJJ+oVm3qTRqIvm
	lU1a+XGpClt2RPD3D3H72HfFvebDyogTDc488AANE11/JdEOWuaTIcU7TpIpnIYS9n4DXo8GEt3
	nm0O3XNJo8IRIIqai9IwVI9mJwlvHG8e5aSUe10H4adkX2Ymo+tNjeHJaikzhvcgO4NeSV9BGLX
	M08vH/tagBEsXB7HdrQXnSFURc5mUfJOdAB2NU/vjJ0EVPMnOnhYD+F3F64Wa7daY2MTOTof/vd
	THVHq4l880HgOgk0Yzc4Jl+R4pVtmnmNwtwOYJgjN/Td1aGu3dvnHO5qIiAPW5D9BOk=
X-Received: by 2002:a05:6820:3391:20b0:71b:790a:9eb7 with SMTP id 006d021491bc7-71bf207be50mr4933663eaf.55.1796575611592;
        Sun, 06 Dec 2026 08:46:51 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:50 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 11/21] ALSA: mixer_audient: Add integer range checks
Date: Sun,  6 Dec 2026 10:45:55 -0600
Message-ID: <20261206164605.3509988-12-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206164605.3509988-1-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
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

Add range checks to integer parameters to improve error management:
- Reject out-of-range write attempts with -EINVAL
- Prune out-of-range values returned by the device to the range limits

Signed-off-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 4b20db9a82e24..433bb5479d8ef 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -44,10 +44,10 @@ static const struct snd_audient_ctrl_type {
 	unsigned long flags;
 	size_t len;		/* datatype size, can be 1, 2 or 4 bytes */
 	union {
-		int integer;
+		long integer;
 	} min;		/* for booleans holds physical int value for false */
 	union {
-		int integer;
+		long integer;
 	} max;		/* for booleans holds physical int value for true */
 	const unsigned int *tlv;
 	u8 unit;
@@ -425,6 +425,12 @@ static int snd_ctl_audient_integer_get(struct snd_kcontrol *kctl,
 		if (ret < 0)
 			return ret;
 
+		if (val < ctype->min.integer)
+			val = ctype->min.integer;
+
+		if (val > ctype->max.integer)
+			val = ctype->max.integer;
+
 		ctl_val->value.integer.value[i] = val;
 	}
 
@@ -448,6 +454,13 @@ static int snd_ctl_audient_integer_set(struct snd_kcontrol *kctl,
 	int changed = 0;
 	int i;
 
+	for (i = 0; i < hwchan; i++) {
+		long val = ctl_val->value.integer.value[i];
+
+		if ((val < ctype->min.integer) || (val > ctype->max.integer))
+			return -EINVAL;
+	}
+
 	CLASS(snd_usb_lock, pm)(mixer->chip);
 	if (pm.err < 0)
 		return pm.err;
-- 
2.47.3

