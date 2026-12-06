Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575604;
	b=SjA2O9r53V9SCHt+nlFHYCPDp+hDf1JNvCU2L99Ku3dYyzGfymquvIa3L7IHFb6qmWZF
	 E7EWHZ6aUWKPRYWaXFI+cUp8mfWIRswgONEpuGNI8PvWMk7+jB58tIo20lBRxyVQgpMJL
	 MSwZN5o3KgbQRW+0MZ1xBeLNbrdPJBECJSM1YLs2gken+K3yvPo6+QappNVpH3qdUrIj4
	 qlZowmKfUBR1YBNSXlbqzdNbjh9k84N+TMdwW29VfwCsc8Q5w6rbl9cOTgfr2c7oktTEq
	 1qj1deHnEu6KjRi+1ah87UimFmNH9bK9zWwus2wX9AJbMdHhyEQ/wC9FebaFxosswRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hQ//9IwUuWOcIPiSxr176KB/5VItism/U/3ORjyaSl0=;
	b=TX0N3/MNL3z2Yf+jdrOuYYYdHTfWyUvLA9ilT7ajvirSkaNU9KKoIICAgPzWdUoYqXWC
	 M3VQzKjjsrgw6Qp8nCc0zNKroXhTMhe2ibPFnMvrutZX/3f0Os8kHHS1f0LYsMAlEEaud
	 6yeVpAXKr2QmwOIRLzmRt03icbnfc/ySJXw0cyBwNgSISj4Zp16w0jxhzjg+R6Ui+84+O
	 EiHUfqEcWswJ710pdbgdUt2X8C59QuBecfJtdokgiW/zjtsuslBoJcybQEI6pMyOHFhdB
	 Fj1E7jCHWRmm5e5ZH0zi/EKTGuQJqlP1Pz4H6TQnwtFKfr7P9+7sgEAHIFRfr/m7RPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cBjs5Rfp;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED78606A339
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CED78606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cBjs5Rfp
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86408192288so881672a34.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575603; x=1797180403; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hQ//9IwUuWOcIPiSxr176KB/5VItism/U/3ORjyaSl0=;
        b=cBjs5Rfp5CuZonO6h8SLM9SnX7GgJVOWurD743XDZ4u9nvzGyXXwgdzhU+JTgekk9U
         WIjjVLce8+9VwXNq0VYUa9WZx6QeAt0DhwmnAnZcK+YdAdlOTyx/nzMUsDSjcGngpH2c
         0jBMfyUn0dDGvzYd4ScDvQCyGYT+GD1fdraSwchVDHXFtApfTrMP5yRevJlABBPeXU48
         4sCg/NIANZx6JLHgaGv8wKXAiMyfrfu9eh4aL9sJ2AdWskCLRs2XSEBeGtGPTcsEcYeP
         1VkJvE3OKDK7iIS3i1VWDuBRdMyCYNeK3i29JvcnUHbf5MTyJhgjCQQTE9YEess0ZNc3
         u0nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575603; x=1797180403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hQ//9IwUuWOcIPiSxr176KB/5VItism/U/3ORjyaSl0=;
        b=jrfIvbLkmqHqMCrgl3ANoEerECspBnyZcFsyi4okz1nIHNU9hNufi5v4KckgxNDg6n
         vj7gGyv8sQNcLyvL73D7j3nomk8yIXUbQdbyo3uMAB6gFKmJEg80nJHfxy1hiIMrO7vJ
         fiCog6hYnr2T5yM19IO0cxpWlcEm96w9Ht+Ssg0krfaGQU7tMb8kQjByz2cYgsNpDN0x
         2JQZimsXfJxdnFuOW+3JymOKMN9Mj7LD4U5zxxvDGYkUUfP/2/4WtsI7gLLvKASfS+O3
         bEAGFASxauhK/DfA/cMX+QqWN19mHmB3QBLP8uAPqVEVH/wn8prYXip3Y0Cf4hddcUw8
         e7ZA==
X-Forwarded-Encrypted: i=1; AL+hErFjLA64lKRZ5eglEimJ/48WAztdRvGTbOmtH4wXK+y68KPAz9YE8MIIkrzEz+G8N4vUUZfjktk9IngKVBc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FGr7nxYrbbXwOwB+LTV7QjzHhSGX8IpFKIbE8YTjzHbBLiZ3N
	QstpNJbDlUcO/362uafdIhNiryppicyIiHjBArTZiYb3BoZpui2Hvvar
X-Gm-Gg: AZFdTZfkeukmn4U8yx8J+LSxdvdNHHgrplkqWJcp6T099bt03DqN31CpVLLflN9kHmF
	gkBxLpV/6esEey6Sr7J3MPUSnnHKRwIAnXDZ7IUBbl+svGlY6zqMS/87/eIJRX8JTdrFWstaTck
	d0VoOAVRPw/MZ6IwWCalV6whRcO7CgsX1/Uul0sOEOm+FTeei3F8SVrKftXbfShLIpf/0qg0opc
	uAjaJ6X8/xfRkx02NAU6Rr158WX6lpn5TD6Q0BO2Zai6pDphQFGcJb7U6w9eq0+T+w1M0zY4D7R
	3+5tO2m05Zf1RVmzXQVfrl7DlvfF9KW6OGvrevSGuVJGSmIeCJFjAH95NZAyuJ47ZNBA3X4Tfe3
	FYccHtZPeqCMoB0m2+ffnpf4biDSYVuxbzdCn3SwdxGbDQNKnqPtdfzuRCY3QL9WuV2c7alcFby
	oynBabOOKFGh1AQQ22peJhkJBi6jxxLbtk/UCV1B1vm2hPl+zn45gDZIQxIjzmE25bODwdlhDiZ
	kiHN9Kx4jljbHzsErBDxRrmS9Jzz/blSuHOe1Xpzj4DCI28UTPcTywztNeWGNOGsY7q9fomvI9E
	cP4XQc+7v0j45Yk0i/bH+vrduWiGuK53iCJ6bhabylFYZw==
X-Received: by 2002:a05:6830:71a8:b0:862:b733:c7a1 with SMTP id 46e09a7af769-863ec113239mr8761662a34.14.1796575602884;
        Sun, 06 Dec 2026 08:46:42 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:41 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 08/21] ALSA: mixer_audient: Add length check to USB transfer
Date: Sun,  6 Dec 2026 10:45:52 -0600
Message-ID: <20261206164605.3509988-9-mrwillporter@gmail.com>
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

Check USB control transfers not only for errors but also for expected
length and return -EIO in case of error.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 63714d00592c7..1f3744a7c10a7 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -244,9 +244,14 @@ static inline int snd_audient_get_cur(struct usb_mixer_interface *mixer,
 	const u16 value = U8_U8(sel, cidx);
 	const u16 index = U8_U8(unit, mixer->hostif->desc.bInterfaceNumber);
 
-	return snd_usb_ctl_msg(dev, usb_rcvctrlpipe(dev, 0),
-			       UAC2_CS_CUR, AUDIENT_REQTYPE_GET,
-			       value, index, buf, len);
+	const int ret = snd_usb_ctl_msg(dev, usb_rcvctrlpipe(dev, 0),
+					UAC2_CS_CUR, AUDIENT_REQTYPE_GET,
+					value, index, buf, len);
+
+	if ((ret >= 0) && (ret != len))
+		return -EIO;
+
+	return ret;
 }
 
 static inline int snd_audient_set_cur(struct usb_mixer_interface *mixer,
@@ -258,9 +263,14 @@ static inline int snd_audient_set_cur(struct usb_mixer_interface *mixer,
 	const u16 value = U8_U8(sel, cidx);
 	const u16 index = U8_U8(unit, mixer->hostif->desc.bInterfaceNumber);
 
-	return snd_usb_ctl_msg(dev, usb_sndctrlpipe(dev, 0),
-			       UAC2_CS_CUR, AUDIENT_REQTYPE_SET,
-			       value, index, buf, len);
+	const int ret = snd_usb_ctl_msg(dev, usb_sndctrlpipe(dev, 0),
+					UAC2_CS_CUR, AUDIENT_REQTYPE_SET,
+					value, index, buf, len);
+
+	if ((ret >= 0) && (ret != len))
+		return -EIO;
+
+	return ret;
 }
 
 
-- 
2.47.3

