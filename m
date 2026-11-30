Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057114;
	b=uHKNC2tQB1u3NbKYzRMsyUESdMAnh95tMK78DNvokXzehiHly3xMkUYWE/ROYdEwttr2
	 Tp/KEpNmirG2T0PjjxfNwwnaRqHKR1QRrnq2w/GMlI8GrKFK4iDrk223pyxTj/bFpoKFv
	 JLr9R8QndBX9IgppYfTXQDPuDcyHnlXL4Mz1IV5Ld/Iz0ffDHdihIEHtgGJq3omZVTinU
	 FhNmZphGqbyTw3jfjMfCAWOz6RwflKGVRiIbtbqhzzZH4ATX5Jdw0o4mh+w/la4qnaNLj
	 afLD/AnPTDcGS8dN12ZqcyiFlx84IR7vzpM7IEJbJ7yAAOmPtZ7d+uemCMbhY3lo9gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hQ//9IwUuWOcIPiSxr176KB/5VItism/U/3ORjyaSl0=;
	b=qyu6HIobCekyoc3xignxAPDpKGGg76L9OsvynH6SzARmKnimDWe4NvHWhurNb9FGdFIT
	 gLdAoRYQ3qvZyQRj/xqUo5hyt+3HKWDhURNtvg/vJRPniAj1L03vrWbmcFSwXrj8uMktZ
	 GkbGqH0addeEjTmv/CPTo0Bx+5+7vjEmWw0hS8DBYhNLADZqDbi0Rw2nvjxgcKGYwJbXP
	 pGk3C8+DXUeDA/J7vYgxkmoH/7SzjkZkRsNU+gSO/bhKTg+pFB1hyhm3k/R1bX6rykInC
	 IGI9tyFCeYXuBEsRnV6P6AZUWv/01eYz5oevJUfXyGG4RtWvMyt9UtBIikqYAZiZ7jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPu6cZjv;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F100606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F100606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPu6cZjv
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4cde045b023so2124971fac.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:45:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057113; x=1796661913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hQ//9IwUuWOcIPiSxr176KB/5VItism/U/3ORjyaSl0=;
        b=sPu6cZjvuX3EXM4K8LI2el1ZqyuwxVC5YWuaNhDwHx2DBjHu4TxahLvUAx/aWb2C9i
         D2Tw1MK2wjNl+h3TNoC1/F8G/6i8DLYaLx2r5Gx+ePS0QcjPRelTdEcYm+QedFULjytP
         e0PCg2hpXc+7v4wlcCw5WTkyKR2oVkfw7B/K165CmrfzoKFEzXTOlF2xCnZWOC6iHOuc
         YZGe1BPVQDPLkI+4fxf52ApSmJCQEWBhcBHEz/CHsp5sDLUWHtaAZyUMqKkiV/NWa7rz
         p8L6uLgDscgnsqJqEJZgn9j+Vtv3TD7sqaQFxvhZCUzDP7IgnwzKb5Au9GJw9z6kiyjY
         +Z+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057113; x=1796661913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hQ//9IwUuWOcIPiSxr176KB/5VItism/U/3ORjyaSl0=;
        b=cRjsjFnOP6Q+RJw3RYlMJv6Um0xgVBp3doDPqtETlz3n5FIPn8XwGPI0IcPfMbE1Tl
         7yAgziiznZ2SwU3QE7pXRp3h88cmbXbvYzAB7U6LMxeKfkvmCQ+Cun09ZhjewCTKrkDY
         RKxxFeq+kCeumFBH6+gF2N0duldJ0TlM03/zRBGG/tFseooYrCJD/G4PBqQ0l+QPjdr3
         4bKypTDrI7szx9k2pvzEymVGWgnx7HgWYVjGT2Q+MXZFVNHoRvXUWqZVg+rnn5yxP4S8
         06HXL4ErbbpGf56F2ylp5xT3AZ27GVKDmx6X/VPAG3XS4MSjMS+X4k2R1+kF78v/o0Ku
         n2wA==
X-Forwarded-Encrypted: i=1; AL+hErEs/WgJEwZY5KtRQgNBkmqqtpbveFocKKE5JN2fQTaxrGYeV8K0vqX4jrHO3ffsDh1Cmf3qu0TC97nDqdo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vxsJ7nPkxcZrYo/AMKBrK66JJpbejcb2DZxsku5zi5/YWCSce
	umECZy8CuFgpEYC3ghqXuPxlw2eD9AQnYhrCrz859Dz7m2nG9dHaiSKAo8Y9jIU0
X-Gm-Gg: AZFdTZcnPAwe40rmb5J6isS820yRvjCQ+a9CLRFIGGshjC1Pi2IYApDrdIY5Y2mrKwy
	m810oppm/ckzzHdIvp7vsXgWmOAwCubvODadI+Va0qAkVcKycgp86o/aBhUhNtCEWjJF6sGuJ+N
	cpmcU08qRISzpkCCBnI+dLcH9tdZYPUthwDY84CDP6ABw+EOgKuhPW6NLYsASzCI6PY6XgbkM/L
	vJ4cN6c+G3lEweORX2lcAS1l57+RZ8k1+5vfE/KgmuFeD8B7j+zzjVrevPvzuitUXVWhQ4venZf
	QWBB2jx8ercmBa9uW/wTQxfI8xuIxWi8/HQAeurT8Cw/2CE165kbteQIsS/cGgE5l+qXtIGm7/1
	0EIVkhI7yZ/uk/5DFjmicYId7Mc7IGEtbDlb1kiLOOaW4hKoziiDIL1H7XD9t63DJazoRAa7Br3
	a7FfuX+TZkwPDRHCh42qH26FTbQ9KKgBP3/t1ROhv8PFcVeptSwN3uAxgrEW4VI5d+BajQYPrFr
	jqL6xfQBjTXuA+C3NQcxtV86cMNyacchuuxCGF/CqGt6e8Qd3Iv+qkAauGT3DmC98TTBZ6dHlNI
	AVoQcyxO7z9fxn597QsAf/6klQNUqxI6lby3Xk2X0GTscg==
X-Received: by 2002:a05:6871:7584:b0:494:a2cf:8dce with SMTP id 586e51a60fabf-4c9f63d0e5dmr18161812fac.4.1796057112904;
        Mon, 30 Nov 2026 08:45:12 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:12 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 08/21] ALSA: mixer_audient: Add length check to USB transfer
Date: Mon, 30 Nov 2026 10:44:15 -0600
Message-ID: <20261130164428.2930348-9-mrwillporter@gmail.com>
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

