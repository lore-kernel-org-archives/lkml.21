Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762574;
	b=njUlEDlyUg1dW0gURMhwFrBsQXnb7ql2NZ0bpwAcaSG00lw+6u4CkLuOc5piab8r8NxA
	 /ZgKOSvcaLFPMl0Cox1znUXNgDKdqWLlRn1AEzbuW6O36wJSU8HOGaL93TxfHjzF8eByc
	 WFtB3CPX5+7l5CGsDDaL3cfgAFxGfAQ3QwQDADuO0627vdQIhwzApZuhi/lN4OQfOEUj2
	 CfmkRs2fMpD0zG4t4SlmcV6eHhSWv91so6gAJNsBiUO31Y2yBfLUA6d07Muzz9359hpye
	 BtnNrFsvA1pSTnAO3jKB/iUG1TR87QODGBPxRwHDL55d5nBFOUrjvKQUYJY1VN/9IFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EyDyb0Fae9NUDpDn6Zt7uhkU3xM3eIhUNZ2OQz0KohM=;
	b=U3ky5qFV5wfgEdeLF2tXSlgmuF4N8PssMCVuuo4GTtISKSFyvxLT3+OfhoZq7ur4/G8k
	 psSxO5KeWa3xeTGWqRe6pxfcIsmY9puklMK6sSkJcmOgT5ocLI3SsnQpfwUvBy2hVL1Gg
	 TpHgpozJanmoHPcVpIOGC13PVjlKRUgFvj8KphKU9lS3m2FHkudkgxAxuvrEMdKo9q/CL
	 mwb8nhOTby4HwfFJ06jnJzeqxu8N16OBDusXB9Xp6CE+dw6HE12A92hsGYbcSUeGyKPCk
	 bZRlioIxcOhbP0vVQfJnPDhdzu7USzhdYn2/uPMr3jlDWB+DSZULnkBgbYJaH/C5ELg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRHwQ78x;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10394606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10394606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRHwQ78x
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so5895618f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762572; x=1799367372; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EyDyb0Fae9NUDpDn6Zt7uhkU3xM3eIhUNZ2OQz0KohM=;
        b=PRHwQ78xH568BxgAsapc+bI2KSczjesT9o78M4ok2edEx7S6pueq3naCtcdNIwyJx+
         G/pX908Y/mM7HiWSjYMunU05iOseO8YmKkdDe2KNUc0r9d5pH0JI+e2BCUXbE4PEM1Tf
         8LpbKJ7FneG9dKlQecNLXr1UmRP6wIskoAscu676E2+dZfUp/2DF3wnIMCpQcSljhwqh
         oreGFb0KSx7YZWJ84LPPyCi2KBxZN89ROzpRpkO4nyDmp2wscQALEX/MKYBEoXgm/V7u
         MJClr4e7y5KVYgX54jIO4RzEkqJdRst1lCCVgVpFlwpGtU0EuzUP3R/dOiBXMKp/cBNk
         nSNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762572; x=1799367372;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EyDyb0Fae9NUDpDn6Zt7uhkU3xM3eIhUNZ2OQz0KohM=;
        b=1p4eQtRuxWWfD4QdKD5hBbbWq1JHc99TpbMmo04bHf+TQkOd4kFKBCu9IZ0/QM4z7O
         yH+AnNvxuwmt0zT2KkX7qS52aJ4gFPA0UL44O+UmAvyv0s6I4dGOo7QtxetpsnHNPySO
         Kmeq7+/nXmsJUlKylQSDIXsdKr2K40x0fv30bZjE48CQ3/BOZhoeYsEoYbSw+eN2+QtU
         DEeMcAhKBtcBkdpimZY7o1kEhebY1I2N0EjV74b++pC4GwIk19ipGn11X4aO4U+36+Zg
         L2g7ykGBMY7wmMzppkQa5DUMCCA046F2mblq8D9H0/Im7mLZK1Z5GZrCtRh7Dl8b0dNU
         bVmA==
X-Forwarded-Encrypted: i=1; AL+hErENG2UfWxw+Z5vqPSAlJmFW1v2dUEmOv+c27AVA9FOAubfKJ6grqJIgrCtIYWySrjoT6mEAm/W8DG1VeoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpsLdST0KXYbzMKt5Cv1PcbeoPgIG8T8070PmNkvQr+dkcfHYT
	YT8wv6hTq+N1cAV10IvuH5rB8MsNiYd+NZQFYaqtuFA+YoISAcax6zmt
X-Gm-Gg: AZFdTZdwR3saZrbkjoiLhv5olMofxfkV01pOtQz+XVkcUgH9MJbMXWI1dlnQ01SfPOI
	eaeLMPdIiLkNyCg+mBb7ofFLfSn2JZYyaeijZ5+OL8JQTCYpwVlgA0etr4DIVA8WuGMOE4kx2MZ
	/mEtx7YzJROoyxq843JEjy7yttWLFels9qGgFDlyDKXwDA75aWI+4Ikl9q/XkOBZo+oPEqGIMCN
	ANlfwqGfifuujlWLO4tDBGBftUza56PJG89sRWj/3WfGmt937cE2g6j2XQmcbSRRK6sOiQtA5mA
	vkt/3dVySS8nSNOw/q39yjk1WEKVxAW33Brs2yJZpkaPbAY0fzszyYZYqZDxm2vEq7323GDJWI2
	3kjN/pcSrcdV0YIje/XtOHasPPtnEtb+3vCznzndYRK2wQxKKOZDnt0kFczf4jMrdKNvSLGINHn
	20l178xI75QkhpgVvjfIRI3ZQ9xRBHQiUYtEjejqwhX7fYegPbEDv2dzKh7vKHPLCGT9lKPN/PG
	zDcDJmCEJMgmzCymUMigu5E6l1BbGw3GrPCU5q/RePrJUcrDuLHUKZ5gWIXMIuiEBaen7sZf9wl
	uwH0p+FnKXj7jV97zFc682mIKpoI7CHBHjbC6RodEaLKECAScwm3geT6zg==
X-Received: by 2002:a5d:5d03:0:b0:4f1:5e4f:8af9 with SMTP id ffacd0b85a97d-4f15e4f8f5bmr29855934f8f.29.1798762572346;
        Thu, 31 Dec 2026 16:16:12 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm50837063f8f.2.2026.12.31.16.16.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:16:12 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:16:05 +0300
Subject: [PATCH] media: em28xx: don't release a vb2 queue on the radio node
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-em28xx-radio-close-ml-v1-1-3e52388682d1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDtgEoilVyldxMmoU9SUjJaAe
 Pem7fIt/j9AOQsr3JoDMr9FJa0V5tIATWEdGSVWg22tN9a1yIu9loI5RElIc1LGZUZniFz07Kk
 LUNtX5kHK73t//K17/2TavjM4zw8Iwze6eQAAAA==
X-Change-ID: 20261230-em28xx-radio-close-ml-31cc3d6e6c7a
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762571; l=1766;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=3ffbxwvVQ7xhY2xaAMGvHW33JCKzCfBsBuhmbF02ScI=;
 b=P23XB1Y+yoc2d1MtZZOCQRrfYBbmf6SL4D+UO6erKT9PjVloHWHlc6px87iyZTKjJsm4ldEcB
 z0rVkeq6YgACPMADyohJQ62l1DV9iUPQB/yLE2/wDmmS2e12UQsCN9s
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

em28xx_v4l2_close() is also the release handler of the radio device,
which has no vb2 queue. It calls _vb2_fop_release() with
vdev->queue->lock, so closing /dev/radioN on a board with an em28xx
radio dereferences a NULL queue while holding dev->lock. Older versions
crashed in the same way inside vb2_fop_release().

Only release the vb2 queue when the node has one.

Fixes: d3829fadc461 ("[media] em28xx: convert to videobuf2")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Affects the two boards with an em28xx radio (Leadtek Winfast USB II
Deluxe, Kaiomy TVnPC U2). No reproducer was run and I have no such
hardware. Based on current mainline, since commit 4329ab4c2f30 changed
the surrounding lines. Build-tested with LLVM=1 W=1 and
VIDEO_EM28XX_V4L2=m.
---
 drivers/media/usb/em28xx/em28xx-video.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/usb/em28xx/em28xx-video.c b/drivers/media/usb/em28xx/em28xx-video.c
index 4537e42b30..6298cc210a 100644
--- a/drivers/media/usb/em28xx/em28xx-video.c
+++ b/drivers/media/usb/em28xx/em28xx-video.c
@@ -2515,7 +2515,11 @@ static int em28xx_v4l2_close(struct file *filp)
 
 	mutex_lock(&dev->lock);
 	last_user = v4l2_fh_is_singular_file(filp);
-	_vb2_fop_release(filp, vdev->queue->lock);
+	/* The radio node has no vb2 queue */
+	if (vdev->queue)
+		_vb2_fop_release(filp, vdev->queue->lock);
+	else
+		v4l2_fh_release(filp);
 
 	if (last_user) {
 		struct usb_device *udev;

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-em28xx-radio-close-ml-31cc3d6e6c7a

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

