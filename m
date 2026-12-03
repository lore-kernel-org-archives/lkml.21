Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306134;
	b=lJQV0FpZnBWHgtlAHn47GJuBrmIQqiAlMt22lZ0d6sqd6XQPah1p6MBZSZcVHy1I/Afo
	 kyTu8lWkPy7FYKUV4FrpoxxySp82NIRFJ+ryv/UA0/bwZ33NhPrk39o4gct3OqxkaGHxz
	 DXbi5vVylQm7FukNEYj6yQzqyLRBGO4O/uhna3bkf9tDBcdJlr5VpHpQWAlLb349q2jiU
	 XyUkukdBNqMHYSidbNP3/U3kVxXzffsXLOeTyHIsrJ2iT1oa9yyjds1f9Mf+3jd9jzcq1
	 KomDrL6nkTyHe7Kh2c8Yl+gbOW+KzJ6MrYICQfz5gijgpLzwdEGxnnYOUXoMOoP2Kkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QuoDaokpp6BPlWF32mB+PJXXU8fHU45tavz53FVGv2w=;
	b=TtwNzj1pKWnsvoI5z83GD17yHdkiYplV8HvMLFfrIuGFc39ZXJZS6cgjvk2F+Hq3NOB+
	 U8xIVZVWWxfiQI0+POF664ru6a06EpJGGPeCa+9i5tTlfJg3xeVGy0RluJ1t1IaytXLJG
	 kRpMe6FoaJAbHUcdHSQMkZRVrpdvtomS+w6yVcC8vBKvUd1qSP0uM1l9nLUIrXCJp929U
	 laXdjPvvUkEWV79E95l4L2eKbzm0jzHqBi6atUyC7s+CEllxvqOtdp+3sSweEx7nEEdkB
	 1zzslNb2qX/lK3L4TTOl+a9gCELZkUZlptWz2KLpuQe4zMODKAiuQ96dpvIqP7HdMCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTnVH3Nr;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43525606A682
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43525606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTnVH3Nr
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so6204154a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:55:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796306133; x=1796910933; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QuoDaokpp6BPlWF32mB+PJXXU8fHU45tavz53FVGv2w=;
        b=mTnVH3Nrn9h7CpF+U2igtrbAcxT9D1RQldwRywytebOj1YhEMQx2g1CYHVoR+LzYLp
         m5cIsCrkjYDezbYDYLgO2SGAo1hhNg6HEr79Zac2BPvdm5Y1yKR5p3Z30V6WNaoVCcTA
         U/U8kwCptt+6G28HDst2Q0UNA5bruhwr7XOWpbxPAt85PgxRgXOGqM44F5uF27QHvw+y
         4cuSUGA76KOK4DiKFXnd/YGFj7D5ZeAN0CiqwUz7RJN3hKsE+7yzM8Re+hiO8D6Nw1yB
         IYLfM9VLRyKJOyrAjF5nQOVhiwBOwu06hFp5r66PPRtgws4tszDxxvGJJwang3wctlVI
         S+CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306133; x=1796910933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QuoDaokpp6BPlWF32mB+PJXXU8fHU45tavz53FVGv2w=;
        b=C0GntjduTIvjW40Oy+nST6K3lHVzNQ5+HgvI2GAuvuhcQGARy4DkHo6/rp6TuUDKAB
         LQ/v7e1scAwG0DwmAW9X/504bXMN6sdlUzlrfe6rtnUuWAF5Rs/t+LF/wlUtcgWGvANT
         bn40otujoDSh5PYT2+kLszWGPYCYrJbEp3ScqWoCWl2xS9XDMBIHh27EQC3fVFjUPw/u
         IrgMY/Ibv2OWgijx2edTiuML7oifSaUOc0Sy1ZoQ/koKttg8Ark5xPGOfIPdFDSCfBAz
         VUUts7mCwea8RILVp6IhPhcJFvpshCQ9QOSyRHspmO596qaWH3ifxbtO+lT5nuhG8Y7I
         M4uw==
X-Forwarded-Encrypted: i=1; AL+hErGzBEKXGbOOdTIZMBVCXLtKwK7mUQyScBGF88rACa9eWHV4laqPR0zfon4tChdVEplxsyhGjMITY8CAONI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8g/jCinWULOJRbIMhr1VYv1uvp0Nmoyjmz/KQjxKMOKHX04cgV
	2oa+fSx/dTKe8bq2BE89H9B/rPbxmds3oTTPCylM6VQlqhp/pN7kN44V
X-Gm-Gg: AZFdTZdGvu2nlMqYzepXDKFNmfBgldqRl3u05RRG3Jc1Z6IbxNx9Vi5mKvoWncVP+Mg
	8j0bIV9wFom9bwlVC6XMtShug00NPas2qUmohUEWizQDGX7YIcti5SN4+olPfpnLci1lvcxSp/D
	LFaTb9gASP1pQqY/QsKI9epWd8sqk2E6x7sAsHacno6Wt084RAfym7dthajUwx9qdxXvc3emEYC
	irBwYe9g2Ioxe1W29jh2N9cuduj6sFD0yRyhVNy5BdE2/b6thy3M0RCn2PU4fC4yIkp+vGbZc2P
	j9yotpXYUgnZ7Dmv00SaucWK8jWbS1tzXJpYYVN0+w8LpInF4lCDFwghchB9rZ9vJdecnvmIawP
	ig79lhb2P8zRh7HcjWKdC1hGtEL46g0DoDZ0g6fRJSeuF1ZFegOATHFYV3CFAiYnlB86hAfdmDF
	4/NCsS/TWz53Qy8hBGRzZ61KAVocGlHK98uXh3wAmzTyIU5Yn1ztwfumVN5vNJQ5UKH+iLi1JB6
	4/cCNmRpw/xnCFqavqtL/e1IeharqKYpGNq9VvfDYao2Cjn4VirK85S/e/rJNh+ETidCDwhZE50
	v2ph5M+A91Ouu/SjXXo/CJ5KSk2L+oiC4TfcjtVCAajSxovFiA==
X-Received: by 2002:a05:6a21:e086:b0:3e2:1787:da07 with SMTP id adf61e73a8af0-4014c94ca52mr48180960637.56.1796306133441;
        Thu, 03 Dec 2026 05:55:33 -0800 (PST)
Received: from localhost.localdomain ([112.170.44.210])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873b27900sm24044794b3a.47.2026.12.03.05.55.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:55:32 -0800 (PST)
From: Junyoung Jang <graypanda.inzag@gmail.com>
To: Bradley Grove <linuxdrivers@attotech.com>
Cc: Junyoung Jang <graypanda.inzag@gmail.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Gwanhyun Lee <gwanhyunlee@gmail.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] scsi: esas2r: bound default_nvram reads to the requested count
Date: Thu,  3 Dec 2026 22:55:23 +0900
Message-ID: <20261203135526.1026638-2-graypanda.inzag@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203135526.1026638-1-graypanda.inzag@gmail.com>
References: <20261203135526.1026638-1-graypanda.inzag@gmail.com>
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

The default_nvram sysfs binary attribute is readable by all users.
For a one-byte read, kernfs requests a one-byte heap allocation and
passes count=1 to read_default_nvram(). The callback ignores count
and off. esas2r_nvram_get_defaults() writes the entire 256-byte NVRAM
structure into that buffer, corrupting memory beyond the allocation.

Reproduced in QEMU without physical ATTO hardware by registering
bin_attr_default_nvram on a dummy SCSI host. A 1-byte read as UID 1000
triggered a 256-byte KASAN slab-out-of-bounds write in
esas2r_nvram_get_defaults().

Build the defaults in a zero-initialized local structure and use
memory_read_from_buffer() to return only the requested bytes at the
requested offset.

An in-house LLM-based agent assisted with discovery and patch
preparation.

Fixes: 26780d9e12ed ("[SCSI] esas2r: ATTO Technology ExpressSAS 6G SAS/SATA RAID Adapter Driver")
Cc: stable@vger.kernel.org
Co-developed-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Junyoung Jang <graypanda.inzag@gmail.com>
---
 drivers/scsi/esas2r/esas2r_main.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/esas2r/esas2r_main.c b/drivers/scsi/esas2r/esas2r_main.c
index ada278c24c51..ad5de07d1e14 100644
--- a/drivers/scsi/esas2r/esas2r_main.c
+++ b/drivers/scsi/esas2r/esas2r_main.c
@@ -41,6 +41,8 @@
  * USA.
  */
 
+#include <linux/string.h>
+
 #include "esas2r.h"
 
 MODULE_DESCRIPTION(ESAS2R_DRVR_NAME ": " ESAS2R_LONGNAME " driver");
@@ -162,10 +164,11 @@ static ssize_t read_default_nvram(struct file *file, struct kobject *kobj,
 				  char *buf, loff_t off, size_t count)
 {
 	struct esas2r_adapter *a = esas2r_adapter_from_kobj(kobj);
+	struct esas2r_sas_nvram nvram = {};
 
-	esas2r_nvram_get_defaults(a, (struct esas2r_sas_nvram *)buf);
+	esas2r_nvram_get_defaults(a, &nvram);
 
-	return sizeof(struct esas2r_sas_nvram);
+	return memory_read_from_buffer(buf, count, &off, &nvram, sizeof(nvram));
 }
 
 static ssize_t read_hw(struct file *file, struct kobject *kobj,
-- 
2.43.0

