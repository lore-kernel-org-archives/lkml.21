Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483962;
	b=EGJ4Gz+NUdVdc0WePSOkxCmWOZ1jsxHHEipoWEfb79ywU7HvwCpPS9M1OYgqpAQmXetD
	 DMbudgUO5RDOQfFB7bJMrjrYnWAW6ULqdUsrKbgs/Vw45Zek0M4VFOktTQUJdBkeBSota
	 bqFv0V2/aF8eGQwMSBmtyk17LJj0Ou/yWpVzE/2wU3D6RprBlp5+fYHgnjtSCc+Ep/Y2A
	 vMnFp8+RalZg6GNJX6Xj7vqx5RoXosNIb07sihGD/tyB/w4cbtC3GXvmvJpczxOgQtXXl
	 n59H9ZgShdIwsy91nQ+xo6o/kNJnQm6t1lHAQwcA9UwyILKO4Wef/3058ugG9rVpqLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3dgbfZ1kKoR3vSYm8uxIzFMd99ZD8GYgMESz47R4moI=;
	b=XzuJdI0tSxmA+DiaXMotFHh8es0RZgReP36nz2eiu8atQAoc2EFBtFyQ2pFSeFACoHwQ
	 RUsgGspJ2pJY9hkEO9iZEX//vSXA/Pii8P9KkfmE+8una5wEvaobunkhAO1wA1F4ofLq8
	 lD4uzY+OeNW0sqN9tjLfKozbQafAgpNmcRMgzVbuqBTAEmXm9v3TmZmZoEyyADx/OE5jO
	 Pt7tXyYUix9y3xpTZmTLV1pGDjl6bwALh2hzhE+ahiSWhPdX17xbSlolluep8CGWJIXss
	 vfzr0L/PYVL04q96xZEfPrFu4GaXPGBcBcwbR661lDaY2ITe71A9JMqVpjMfa7RcATA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VSo2hjzF;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A793606A330
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A793606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VSo2hjzF
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2761c69fbso4473579c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 07:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796483961; x=1797088761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3dgbfZ1kKoR3vSYm8uxIzFMd99ZD8GYgMESz47R4moI=;
        b=VSo2hjzFnx0yi9eZcPwBQu8Mc8h1OBjaXNrx0MMndTnrb+S5qZPoa/YXFX596tdpj3
         MBEAeWbbcwn29rEe3M0NV2sVwWH3pFWEji3vmZ1Enl1YYgP1U0oiFdYv3Ks93kcZt1gZ
         ux8wG04W0z8zvO5gGOWMZhKScCAfGDHW8dYB86+DUHj0CyUjLEIH44I+MDYGC4oZ+AS4
         iFw/fa9bMvAAICaH2cOw7vJ3S19/45cFKzxyc0q4LBu3/xHsVXibm3mxqV23QCs9k7m1
         X7ywqT9qQb53rXhzHDBc1qGytWXVO3mDWVWgYiVLLqd+2jyQdIqADNJLlVBanqNKgSVl
         5GBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796483961; x=1797088761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3dgbfZ1kKoR3vSYm8uxIzFMd99ZD8GYgMESz47R4moI=;
        b=Cq4fw5rjNUXOp+kpD2apR+B8sZsEvCNm+YTwmBDxcpsGWAzhRCKQiF5r31VZokcueq
         tHl9jlVKc2H/m5sWlhVrJYLa5MO/ewpYnsUIIrfST+eDvt8sssASQFZI6e225pFBw2b8
         HpIY4u4tJqWKGLCYer+tnPNo/OTYNzpiL/FnT3nlWPXUlIwHHA77FT2cs8voUz9IVEAu
         8qUQyc5lDnwLtU2dawPE7dwmGoyX8pCSOGSmWngm/jVa59Zru6m8peoL7DWGCpf3LA6v
         ky4aia77jhN0pfVikKRzFFMTbv22uZMf+PW5snJ8AfsKuc4PR8NUEZ+RYzLGy5PIQoLP
         1ToQ==
X-Gm-Message-State: APuU4Z+Tz48KnO391V9ARAUeWl0gqwoo14lOzNp3VafcqgiEzCDo3Xp2
	JsD+e+jDNNR+zf/MHkGteVKSHf3df4zgUC4oNaUbQwPs7ET6gc+AdOoO
X-Gm-Gg: AZFdTZd0LYOV0vj1PpA823CzAXnVEZeMQMoYJ6KyV85cEOro+w74e1ti0MS3NhxSqnu
	f4DbEdhZcWfWAI/GrGP7Gqv4PXOozfToOAzi+mpuUEM2blo8WkT3bHycO0iTTK9vWQHxlSGjiqZ
	0IU+ZpbOJgNJYe7C6rKzGsDMGyOqUFr618/+mI9jho0UjKZEDQ6UE30Q3BVabR8C2R53WeKYDiu
	3b2yZhMoXibHj24KkaIXeD5/AG4fLG41KbktLA3fFjcylb50SGBU+XAHgcELcb9YuhO5RSm6NHQ
	NlTttknbmqVMRyOQhjK8jFYplH3hIwn8P3HngrzQuhoAkDlS3gyjqhykBt5gJjuminoE846AkQr
	Bl821WnGG5TGFqQiN/ou9iEQsVTlvdCfORgaI8kosOg51+3/sb0n7v4c8jMIf5pWH0W66lC99Yu
	lhqX+9amkyEP8FEp82UMuNmO1Qmqb0Tc1qGSvcMFZRZi7CacDpqJsHv0zEK8BzVvqSWljWqlUYZ
	Gd1s8nomkVmK93je41vtlToGVUgislCnjJHaya5y804b38LUP455FcY7/niCCuF4dcv5erWSFBu
	hPTrr3aFYHmaUEBu+Ax3IOu7PointIAm08D8n8dZCkhhker/9dnRoC5aY/iNPopWIPAogh5e
X-Received: by 2002:a05:701b:2704:b0:167:d73a:e994 with SMTP id a92af1059eb24-1b5d70e916fmr5321680c88.24.1796483961067;
        Sat, 05 Dec 2026 07:19:21 -0800 (PST)
Received: from localhost.localdomain ([103.178.204.68])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646ce0fsm16292461c88.12.2026.12.05.07.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 07:19:20 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: [PATCH v2] ALSA: hda: intel: Validate master count before creating link mask
Date: Sat,  5 Dec 2026 15:18:40 +0000
Message-ID: <20261205151840.2821-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205143113.2888-1-sreekuttan2156239@gmail.com>
References: <20261205143113.2888-1-sreekuttan2156239@gmail.com>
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

The driver uses GENMASK(count - 1, 0) to create the link
mask from the mipi-sdw-master-count ACPI property.

However, the link mask is created before validating the
master count. If firmware reports a count of zero, the
unsigned subtraction count - 1 underflows. If the count
exceeds SDW_INTEL_MAX_LINKS, an invalid link mask may
be generated.

Move link mask creation after the existing count checks
to ensure the count is valid before calling GENMASK().

Fixes: 71dce222d586 ("ALSA/hda: intel-sdw-acpi: add support for sdw-manager-list property read")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
v2:
 - Move GENMASK() after the existing master count validation.
 - Avoid duplicate count checks and preserve existing error
   handling.
 - Add Fixes trailer.

 sound/hda/core/intel-sdw-acpi.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/sound/hda/core/intel-sdw-acpi.c b/sound/hda/core/intel-sdw-acpi.c
index d3511135f7d3..c38e956d4643 100644
--- a/sound/hda/core/intel-sdw-acpi.c
+++ b/sound/hda/core/intel-sdw-acpi.c
@@ -62,6 +62,7 @@ sdw_intel_scan_controller(struct sdw_intel_acpi_info *info)
 	u32 count;
 	u32 tmp;
 	int ret;
+	bool use_master_count = false;
 
 	if (!adev)
 		return -EINVAL;
@@ -90,7 +91,8 @@ sdw_intel_scan_controller(struct sdw_intel_acpi_info *info)
 				ret);
 			return ret;
 		}
-		list = GENMASK(count - 1, 0);
+		use_master_count = true;
+
 	} else {
 		list = tmp;
 		count = hweight32(list);
@@ -98,7 +100,7 @@ sdw_intel_scan_controller(struct sdw_intel_acpi_info *info)
 
 	/* Check count is within bounds */
 	if (count > SDW_INTEL_MAX_LINKS) {
-		dev_err(&adev->dev, "Link count %d exceeds max %d\n",
+		dev_err(&adev->dev, "Link count %u exceeds max %d\n",
 			count, SDW_INTEL_MAX_LINKS);
 		return -EINVAL;
 	}
@@ -107,7 +109,11 @@ sdw_intel_scan_controller(struct sdw_intel_acpi_info *info)
 		dev_warn(&adev->dev, "No SoundWire links detected\n");
 		return -EINVAL;
 	}
-	dev_dbg(&adev->dev, "ACPI reports %d SDW Link devices\n", count);
+
+	if (use_master_count)
+		list = GENMASK(count - 1, 0);
+
+	dev_dbg(&adev->dev, "ACPI reports %u SDW Link devices\n", count);
 
 	info->count = count;
 	info->link_mask = 0;
-- 
2.55.0

