Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105197;
	b=MUn4sYH85C9YQknAg+Bgrwe4lr0+WBUw+K4nZl/DLL4ozchezfEfFvSxENLfTMkFAJVI
	 oPQc6iscCX5oGZjTxFvvsbAwNuqv2VKt/Q4A/Hn7PWKyzH82bin8rB4JM4ewNt49L9Ym/
	 CSXJxOsk696n2B7DvscQLNvB0NZUufIM8EAFXAt/0vGzVz62D0qvwKPfVnFFCzw0IzCpI
	 apyiXO22PBzBIBF1Bgygm2PYisbxqaheAUipcxdIPRO5OWgEz2rpZ5qED/1Im9jRFN5MD
	 gvDyo5BD86x0gApHMuxnXou6ZGKuTbv1ut3CU15IbMEh75mSVEYQ2W5xglSAtte1HTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y0YMo3n5Fy7s/drbW9GbvNEF+91Mj8D1r6jLVBzDYeQ=;
	b=g51xEOCJDYrbJLyrZeQBNIlfmuhO/8LrJZXdn/KJzpsuS5PsegGiebNr4HB9ZzENG/ZW
	 32Kvi/wFaMWciCiBbXSX5VWU56vfsKL9Z8aCecGXYTAm3Gk3LYe1HbeLT9G64Cks7DI8b
	 NdBXzLDbXhktxbgHT9ie85kNzR5cqSu1vMHCAfmllUDTG5bQmQx94AVHKIDdkwH9Yl86e
	 sP/HPLmrH8xrju/LX3UkMhrnr1/b4lKzrHz8vGFTTdTu6SOSQr4+hTqJv3DeDyjCQyZ4u
	 pT8IzVIy8nHRrbud81NMLgKy2J8lv0lvbuoaKcH4lKWY7yl3VSUukxQjZKfl74O7/TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwOyKFya;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00B4606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 06:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C00B4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwOyKFya
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdb628232d2so6228210a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796105196; x=1796709996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y0YMo3n5Fy7s/drbW9GbvNEF+91Mj8D1r6jLVBzDYeQ=;
        b=UwOyKFyacpAd3qncBb3CQifKhZDNWuHW3x34nHVEpKEOZ6J0Ah4zmQUwjxSjBipfIf
         ysqHnONc/Xzqi9FDQJ8/Ln1pqYtFSxymWRxAxj2q5Hb5L9mmKm9/SMURckPtZoRk/NMR
         Gtoq3YYCqSnTW1qktzSqo7p7KGvwAsYQOw9djXbGhiJn2Rf+TlCFysFcw+PWe9h2RJy/
         Vmt9CmEtW0LIhcZBeZkWhqCLVF+jxqb993qWrtIdbDtcWnImt1EC1yMVE4Xlr7BWZoCp
         D+YeC4CDn2/V8rcz38jkC5jAjyNYd8MsgRJIMBPxOTgKeZJVvwggXD2n3Hzlcvc5/v8l
         dURg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105196; x=1796709996;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y0YMo3n5Fy7s/drbW9GbvNEF+91Mj8D1r6jLVBzDYeQ=;
        b=KFP44NNPPSm1nesw2zycH/MS5vd2hukafTqDYg304Oluyz/iiRPbYCo9yerlqtOupj
         tw46GUsfYvNwo/NmIVLw/rPzQLJ2GjcPm9wWTmHSvGrigzifkzy//S8oW46hjkL8Jvvy
         w5oeuQ2rlRNJxUf8q+OweCg+j2o/O2HUwkFJYthtfRDxOuUyJA99JUo/twFn6mkll3O1
         DP5qjHUTey2/fPsTjTf3v5Ugv6vUnmLWKNvqg/NUu2oBZkVn/QcFMWI/5chFSggaKg5j
         x0GmKw70n1U75XuRusil0R1fFW19NV0emHKcCZYtnqgG+tOE4Nkl6T1x7hzb3gm6Dr9h
         Ht8g==
X-Forwarded-Encrypted: i=1; AL+hErGwlHG30448+GlnEZv07E2HxNiTq6SSD91jATMmcU5c3mE4KJ74s3BzNepDHu9MhuLt9HHSh3y7diocP58=@vger.kernel.org
X-Gm-Message-State: APuU4Z/H+0wtgLZgn7CDjWW0K4LpEI785wxzyOODoo1vp4ShvL+IILMt
	AkrHMCEvaQlhWnYYpxzScYwQwd6Z6uxQ1lZFLT5Gk0Tp6x4RaumRZ3+S
X-Gm-Gg: AZFdTZfm/8NV9ju7yCwTar8fZdeZ2Oc5MZw4hRWZOOch3Vwbogheba1a+rx7JE9cRiR
	smt3HG8XxeKM5H8PzUdq9o2jVxlWHDaGi8BxLj1YrQNn9Aq9fysY+tnF52Kk6zerAmq58p7k8PX
	IdOS5pvM/pGPIR93npamraddSj6kG3MUmrOgcV99PQCFVG2UjfClGrjud6Kp/ACzjehqfsdjCMl
	iHnIrbvm8e7ed0skFl+XpfW2aU02P+L2OxjGcVWPXHzjKUzXSNHJTh04HX8L7yQ5Z1vkQ8SmfMx
	VNgETNqcQHTUYBu+jGY6/DxsA5f6I55xuAXav+NAOqllt94wlVT0W7yqEQAp37H/Bb0omEB82Sh
	YW7Eh0DSeS7hVuslTI3HCmeixQJ45H1RfUEcCCjzQpzrGt86g/G05NND70rwEOyELt/bpN4LM5u
	rmQihRGD6BMBX/CujSzdGA26jAUEO4CjLhwe8RHj35Qwqj6apr6b5S2YRKm9HGSfE1Ex+PD4tI+
	yhighwZwAiAAK6fbWfEn1PkSz+7pe1Ay4nwyOFCvLB+SU2dVV8ZWGNGSLpemyhIrp5TUHR6tUQZ
	gbUFoRM7aFIFcw9bE1jRucgEJu+hmeKEvZKvHgvvLfhi0c1U0PA8civbbtBg2s1cLslo6WXU0DU
	u76oKTLo=
X-Received: by 2002:a17:90b:258e:b0:3b4:fd89:5f99 with SMTP id 98e67ed59e1d1-3b4fd896a22mr20992299a91.17.1796105195766;
        Mon, 30 Nov 2026 22:06:35 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5210be133sm24460178a91.11.2026.11.30.22.06.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:06:35 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: target: fix one-byte overflow in dbroot show
Date: Tue,  1 Dec 2026 14:06:32 +0800
Message-ID: <20261201060632.880022-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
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

dbroot_store() accepts up to DB_ROOT_LEN - 1 = 4095 bytes, as long
as the string names an existing directory. A path made of 4095
slashes resolves to "/", so it is accepted and stored as is.

dbroot_show() then prints it with sprintf(page, "%s\n", db_root),
which writes 4095 characters, the newline and the terminating NUL
into the PAGE_SIZE configfs buffer: 4097 bytes. KASAN reports it on
the first read:

  BUG: KASAN: slab-out-of-bounds in vsnprintf+0xdd8/0xdfc
  Write of size 1 at addr ffff000012a37000 by task cat/109
  ...
   sprintf+0xb0/0xec
   target_core_item_dbroot_show+0x28/0x40
   configfs_read_iter+0x284/0x46c

Use sysfs_emit(), which is bounded by PAGE_SIZE. It is already used
elsewhere in this file.

Fixes: a96e9783e058 ("target: make target db location configurable")
Cc: stable@vger.kernel.org
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
---
The bug was found with a small configfs fuzzing script and the fix
was written with AI assistance (Claude); I reviewed and tested it.
The patch is against scsi for-next; it was tested in QEMU (arm64,
KASAN) on configfs-next (2e0fad9d2eae), where this function is
identical. Before: KASAN report on reading back a 4095-byte dbroot.
After: no report, the read returns the 4095 characters.

 drivers/target/target_core_configfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/target/target_core_configfs.c b/drivers/target/target_core_configfs.c
index 2b19a95600..199e5e79b7 100644
--- a/drivers/target/target_core_configfs.c
+++ b/drivers/target/target_core_configfs.c
@@ -101,7 +101,7 @@ static char db_root_stage[DB_ROOT_LEN];
 static ssize_t target_core_item_dbroot_show(struct config_item *item,
 					    char *page)
 {
-	return sprintf(page, "%s\n", db_root);
+	return sysfs_emit(page, "%s\n", db_root);
 }
 
 static ssize_t target_core_item_dbroot_store(struct config_item *item,
-- 
2.47.3

