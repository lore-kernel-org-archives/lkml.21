Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138254;
	b=PSElPLI/A0dOY46hq1ZJsJ43UvCuKNuRX2kFyj1FsG0t8WH9XlzDgAv+IwDxL3aF2aU4
	 +l/37gLbYopIrfEo27S/Qbx4dwiHgxCN4zdunHO/52T3G9SFVB/leQohumPeqqcsEq9aH
	 OZ/cYFkGUx3X/V6B0OOmThqO9+N1Rqm6v1ZEi9iPUAPbuhsQ6UQMPTaOKSvYt/4x4xcmx
	 zluxecwfuSSkOgr9DM+6kmwqc6WxSV9T3K5pcNvPEefEOMHvjaA4a2lr4b28RbW2ghyPR
	 yk3gYxA8OFaBsOt7At/+cjB3QtjsHyL3KIth1vLhpnTErX8hN+OFQLhBlTpLLeCiL6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=chJo/3gCs1Ii6CQjfwSs1t8XB0mB4Pr/zpf3SO40NA8=;
	b=0Md0Ep8cuyD6BwjGCg1LCk+EG2fMKxezIYI7I6WWeWWyoCpMkwcgrerNPF/XCsxnNtyR
	 G363CkEtLhb9tP24tuthamMTkMDHDGl5uUf0/C7Csb6PKtFxNOz96IRH3ujhXk8+6hH8s
	 KGJiet3PfBG9YA/iMUDkAFGbQgGL0iGMTZkfZOkLpuoUYRbUNPy7Ew06xPka57FLMboJY
	 ULS3tql/4ZtG8S0CEXYr97AHh/fftPLLUhWBElBlzmqFe4GpcrWO6lPm6zuOlY76qvQfy
	 Upt8mH58YEhM4035N7Y8KCu/4cpSdhWirgdiF5Iy07wXt3yelrCwEgzOOdek4ip3igg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="prsydnu/";
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD69606A338
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FD69606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prsydnu/
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71c451c1efeso1688354eaf.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138253; x=1797743053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chJo/3gCs1Ii6CQjfwSs1t8XB0mB4Pr/zpf3SO40NA8=;
        b=prsydnu/s3eYPoR4qF36eD8cGRSNTvlcW5okvNvhbMI5n81GO7tpL8DFosddZ2mVIR
         Un1ndszAT7/i7UeEmOuQdN66kyEh1ma0pdlvsyxdZnplC1p+XszWNZxM8xlYOd1l+u5+
         KqnKP8m8ysULMvwS8MEgi9opo9hcc4d88mKJ9UMnKLfh7p6YIMmAm13YfzL59ZveYDA0
         RnmqwdzVvaJleoY7gwF8+ao8ihfnjiXKf0DeCllsXkTwU/Ir/ZtGGb/XBBP+xeUZXcXl
         jNALDkCUnHX8HXvOa+IrPqclGapc6WMKv4USC7uCwnqXsp9If4WWdGlv2Za2BgCina26
         LlBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138253; x=1797743053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=chJo/3gCs1Ii6CQjfwSs1t8XB0mB4Pr/zpf3SO40NA8=;
        b=G8JN18PHpqHcaR0B8wOOQsnnJQ2iVd99V30HzJTma+Ywfe8Ms98HmriRZkwpugSwg+
         0HBa6VwYLXXqH86LneJcUzA2U42whYqAmC8xU43R4PSLQaF5prohyAfHwM0VH6FAaLSy
         7MDXPawr6E5d2WFG0HgH42bnCZMMLpTFGtxxQtcoUI4SxSPMKeTD/rHXVpkuTQ0CrnvP
         PWbhI2imFOSdvlt+CdwlSePx3SZY0JLs8Bvwj7qpwE4zax+jYz1FMxXoRY025OTUyZSx
         j5R3BycHE/Qz8X8cTaKe13kUMqVHFtDCYGfRuDZfi2cNKMLIXOVrhSZ5IDdzGhV82EZ7
         85fg==
X-Forwarded-Encrypted: i=1; AL+hErHgszGDB5Rcvr0Db2gETMFSMQiwZN9BfBhFcSQRegejK7lbjImMUt3kSioRRVorX2xUTtoxNNNqtz6MmeA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NQKd6j0AdLRk/zycW5t6CD6MQJy7bbqmjoT0HzygqWTVtbmC8
	VeoXhUxpgCyQyesq3QgzPMlL4s0XqCNcd9lz3tm2wNf3s3eHHkT97memINqOAVlHXtI=
X-Gm-Gg: AZFdTZeRcLbkeOJpJGk2n0Ad1ra9ICJqVRFa+nksz6hv/vQax9HSs8T6KwmsbT/YX4f
	8sIcPN7VtBXxvQtgNYKFgM5KKR/XhGTcDGwc1zwm/HhRH91DFbudrgIiF/P6JgkoVRn2ofRpB9W
	It/u7XUDdjTGGCkdG63FfQAUFPgffqUHVZmNTCHki4M/LRrnEBrRSBmJ+RylpqnEhIpke3iZm2Q
	ycordprHQIHFWaitCjBzA1MgMRd5YDYzmU0B0pwS36Afd+MoiSdz2Y0yBnm31NyHXy1DAkjcmIs
	xmtSLPCRMsARw4Ew+S3qWru4qQYi7BXkV7iCuoMiq14sgWOON0v+pL1xOPD/oNXsiUuORyFaul2
	Z7QcQtCXzWAfHsGplc4XpjHlr4knmM+jjT7cs2K4gi6OVp2KPio5YhWk4wNxzv26lgsRPa3DVPr
	6N/el5z+nPkCTXdbzlBmxa4DdVHAT7ov3PMPM6iRHtsTsnOtumFNL3eBCN0DmQD7jmV7nMWDh6f
	6bkVscCVo/XZfBSL0c4ca7pGHsaXSp7tKXsMfaWwFyIuj29fwc8RYIR3SQ/EATe6i1BQgmAlRRA
	w4AgTLA9+bkQWwmTH9Qqj+2NRjwcj8LDoGrd6hswuhCF1w==
X-Received: by 2002:a05:6820:188a:b0:71a:c8e6:6d75 with SMTP id 006d021491bc7-71c623df357mr2596430eaf.62.1797138253478;
        Sat, 12 Dec 2026 21:04:13 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:12 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 08/22] ALSA: mixer_audient: Add length check to USB transfer
Date: Sat, 12 Dec 2026 23:03:20 -0600
Message-ID: <20261213050334.4145299-9-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213050334.4145299-1-mrwillporter@gmail.com>
References: <20261213050334.4145299-1-mrwillporter@gmail.com>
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

Before this check, a short read returned a partly uninitialized buffer
as a control value, and nothing detected a short write.

Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")
Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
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

