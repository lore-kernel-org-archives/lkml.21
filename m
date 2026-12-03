Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306136;
	b=3V5wogDwAp8OBNTyyxbWM2s74CWK8WKvuZu0Dtbv8X4DUsK559cKAyGCEhCFNUM8vkRb
	 LHfSSQ9rJowywt9+xFHIHtNIfJ1W1ttz0IgIZY2iJigkZMqFQIVOA9GyBiF67OFN+oaUO
	 MFpMp7tPI2GHHLaE/jnGPlAtzV/erIJ5tWpNk4nYf+kWAGht+SHrOXSnDJP74Z636ZfNR
	 usK1Mtt5OsHUUc1dMNtuBUed9yXAgwd9PA4DRhultiRkAlXbkxfmKaifD+GKnb45LLZs2
	 4N3H7Bp9e2HKVQLOg1JxfwLywhNgJmA7YwAEQeRFPQXPWx88PrFCpGNCznoVZlyPQsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0hbH/EujRFIITEXdcbEyi8mlbHG7q1cGfTJDmzhiOv0=;
	b=0goSpKuGaGHhJ+ZIOo/6iA0MdfOGFi8llM9fepR9YFq6LxRExIyVEGYyqE0Gq1lM1E30
	 BUejqN8wF0i9S/KCG5RqR0Cwct2U/SApAVErhZl/HpExbOc4kDbJMAD6bff2Tja/+Lalh
	 nZRPw7HYMHQXYNUY+DImYvIoSSTXCrcihsFKuA+qFXqfVxbBccdaUUqhpms4ZfUNRhCBG
	 q0JSAKt2fjh+AwH+bOEWZp+GheGI1oPWE+/+cAAxjqkDk544Huc41KIHG0wjxqlf9Vbcf
	 9b+0Gr9KdgB3kHW3XoC9IDr9PNquQKBQ376T4FeQwt2WAE1WLlE7W35iBY9sUoFYkqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N4lVTe/l";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A87606A69A
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A87606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4lVTe/l
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ccca948203aso9843325a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796306136; x=1796910936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0hbH/EujRFIITEXdcbEyi8mlbHG7q1cGfTJDmzhiOv0=;
        b=N4lVTe/lAr8gJn90NoS5R258j2DILQ8bM57MwHMJ7uU1o+pdEj45I+fFYL8lOQ/T4U
         KMQufShazoBAJc5oS7VO21oVqeXtRlGZ/veaS7FRulKIoJEQJCDbjUHsAbbSgDyc3F3Z
         7IQCZMOUQsjYISeXlSmEeXVtqa/GoEQaFuIa2AEhDnG75RYedJr3FDjt0rxxBfhgHJki
         t7y/uxz7fzC2bPrf9Po5TGGbCTFZP+L7XvW6YC9dD5qyLEbdsPS1rDvl3WYmjeqeRIjr
         ur0q8LLpHFWxI8LZkSpRO4nyixlAs2aMm16VZa2sNnHFMcEB4hn/Rh5PkLQER5ilzPhR
         RFQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306136; x=1796910936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0hbH/EujRFIITEXdcbEyi8mlbHG7q1cGfTJDmzhiOv0=;
        b=EspdCHZYVwrS1jyu3yhBTN80ECDMdrpn4W2LfGeEKNwkwb5baUR+J71+831btroWjm
         IVdE1+QKmRafBPGBleqPniS5xERgg9DO8o6fL9Dqu8B89nn5O1DOGD0rmE3kQPAJ6wAG
         NiEshkaOHhW3GrUFoOFGvTtERaLegsy0z3G2sLjsQAwvKo67SwiIoEKNFKJ+Qjz+th13
         g+2AKVSzWCrhmw4yiowWo2kBOo8mR7uUJpoLSNNYR1H/H9tGdYOgB2gsFTRFzluaar1d
         yAyM1vxFtVY0/ID2MKiqDSJYhC265oYCQHA+COxwB7tLe8nl1L4E2fyyHq9Yev5e+pPB
         iFeg==
X-Forwarded-Encrypted: i=1; AL+hErF7Rd425CPD6wB5HDXY0xiEnzr7YM8KkFxWnRrg+W7AF7DVZQRMeLiaqdEEDm/I+3Ifk44M1iJFBjRCAv8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GwL32nV8GlXhmNp/EkszWiDGvPHuLba8wz4idTx0ITKX3Fk9/
	23b5UarNOBV6WT+jKywd1WhAmjdX0eUlWgItYr/k0S0Ih/92vTTfye7r
X-Gm-Gg: AZFdTZf/XxZ8SgXFT7xw8GY5jOyyg4oUXZ4UK7DSR+MujT55U++87Xfp+nqBM5eYEIy
	OEoNuExGZLsax+sFwExpf6L97YCA4JV2YQ7vm+1DYOLDfTcxJflOechgkw57qZ3VWS/4EnIXPFV
	HZehnQO0de6I9epir225HHjkrhHBFsELbZxqhuSPVjpo9UP2/cABgrh7jb4/c3k3BMf/0bJnD2o
	ojalJDP5VtMeFVsiQ2lig4ukZ/LnRRSaXuVfe1rAD4Wg5lPJpLEHtk2VHns/0RbcXDYcXJw84Ik
	WbSWhTAYtJ9zBBzwVsaCxQgP9z/nhyZLHaeboLECq5eQlq0jRaUt9Njl6jg0URRzDb/vcGLP6Ei
	t5my9IP7C70E3CxiwYpnOurAJcsjSFW1zR6a9JibiRrg/abRFX4GBlSxOHNHrYA/Qas5agM87PT
	Qtgsw2iuyz9bZUXuPJsIGs3tcSSv2nV6cp28gCW2+y9vYFQ78IZbouV9s2/XA9U2ZwsYJ0Bu5m3
	buLZykINoodjdUy153dJ2lBKFMHQuaDytQQHf5Z3Kd/RZOhcNiP5BJz7aWiOe+OMDHdDOpSkC4g
	Xr+OEBKYUIUWNkYWhxNil3QEEQQmbE5apQd98HXpgYUPOsxTXw==
X-Received: by 2002:a05:6a20:c791:b0:3e2:7c10:d47a with SMTP id adf61e73a8af0-4014c7554b8mr44956811637.15.1796306135804;
        Thu, 03 Dec 2026 05:55:35 -0800 (PST)
Received: from localhost.localdomain ([112.170.44.210])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873b27900sm24044794b3a.47.2026.12.03.05.55.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:55:35 -0800 (PST)
From: Junyoung Jang <graypanda.inzag@gmail.com>
To: Bradley Grove <linuxdrivers@attotech.com>
Cc: Junyoung Jang <graypanda.inzag@gmail.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Gwanhyun Lee <gwanhyunlee@gmail.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] scsi: esas2r: bound owner-only binary sysfs reads
Date: Thu,  3 Dec 2026 22:55:24 +0900
Message-ID: <20261203135526.1026638-3-graypanda.inzag@gmail.com>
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

The live_nvram and hw binary sysfs attributes have mode 0600. Their
read callbacks ignore count and copy a fixed amount into the kernfs
buffer. A short read allocates a smaller buffer, so either copy can
write past it when the callback succeeds.

Bound both copies by count. Because both attributes declare size 0 and
have always ignored off, keep ignoring off so write-then-read exchanges
on the same fd, such as hw commands, continue to work without a seek,
and leave read_hw()'s per-read HBA command execution unchanged.

An in-house LLM-based agent assisted with discovery and patch
preparation.

Fixes: 26780d9e12ed ("[SCSI] esas2r: ATTO Technology ExpressSAS 6G SAS/SATA RAID Adapter Driver")
Cc: stable@vger.kernel.org
Co-developed-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Junyoung Jang <graypanda.inzag@gmail.com>
---
 drivers/scsi/esas2r/esas2r_main.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/esas2r/esas2r_main.c b/drivers/scsi/esas2r/esas2r_main.c
index ad5de07d1e14..d462b2fde10e 100644
--- a/drivers/scsi/esas2r/esas2r_main.c
+++ b/drivers/scsi/esas2r/esas2r_main.c
@@ -133,7 +133,7 @@ static ssize_t read_live_nvram(struct file *file, struct kobject *kobj,
 			       char *buf, loff_t off, size_t count)
 {
 	struct esas2r_adapter *a = esas2r_adapter_from_kobj(kobj);
-	int length = min_t(size_t, sizeof(struct esas2r_sas_nvram), PAGE_SIZE);
+	size_t length = min(sizeof(*a->nvram), count);
 
 	memcpy(buf, a->nvram, length);
 	return length;
@@ -176,7 +176,7 @@ static ssize_t read_hw(struct file *file, struct kobject *kobj,
 		       char *buf, loff_t off, size_t count)
 {
 	struct esas2r_adapter *a = esas2r_adapter_from_kobj(kobj);
-	int length = min_t(size_t, sizeof(struct atto_ioctl), PAGE_SIZE);
+	size_t length = min_t(size_t, sizeof(struct atto_ioctl), PAGE_SIZE);
 
 	if (!a->local_atto_ioctl)
 		return -ENOMEM;
@@ -184,8 +184,8 @@ static ssize_t read_hw(struct file *file, struct kobject *kobj,
 	if (handle_hba_ioctl(a, a->local_atto_ioctl) != IOCTL_SUCCESS)
 		return -ENOMEM;
 
+	length = min(length, count);
 	memcpy(buf, a->local_atto_ioctl, length);
-
 	return length;
 }
 
-- 
2.43.0

