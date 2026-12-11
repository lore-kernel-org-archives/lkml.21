Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958015;
	b=Dcty1b9HHMMCRsQojZdMOpx91xscGTdETGjoSN2Mqw6HJnHbtBgq70SnIRD6mTG5mwoP
	 LyJkJrxlW14lfukoXiviLFV00pJYjlIYv+2btw/FB4/GKcWt07cpz8JxmEi7T5T+ijfq4
	 DcPUny7NDF4pyRcaSe+sfWBOvfhbfXEChcLRjv7+s/qCVMoC/BJrfhXYcjZOKgDCFHcXl
	 g6Omc3xwNJViwk/4Ax20qWzYeOI17JWnDDozIcKANcLIL7EV52SRc3v5UyPnAbEpUnOR9
	 HB0knNlDLJXmcTDVNe8nAERXP2oAraP1GdTJzqLOQ28n7KWXveK+Vo5Z1Tp4TuFVwng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xW3TxE6Wzr5Y/HktGQkm+OJVpX3AeVZEYfidk4Nj0Lk=;
	b=duoEfOfGiO0iRrNiB+yql7XhjvuhIWDMAsuKZZa/Cm4kvoUwLVuo2iNdAmMNM5lRBaYA
	 3m+9+LxI2AcHKVt+w++lUEF+0nUBAM9t1+dgGaqU09nTRMAupEx/Kmj12+PzFmuyGrOQI
	 +iWWN/7jHlUY+UgUgzL6c3DQKx36wU6lT1tjCgP9DVEi93/3zpmy7RgMCMmABORYX5cZa
	 p3AJu5aSk8ap/S/+IeikGXPEPgYY8RqIf+2AHWj65VSjq+jIx+DJB2wKOn18cPOzmTlid
	 c+ACksIyvv3JEpi+gwZufSQnr/WH8ZAVylEEylIwfzufQpnkGj4Yee7s6bmNhvRfemw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJ97JdhR;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9470960A381F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9470960A381F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJ97JdhR
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c558d76a3fcso4261666b.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958013; x=1797562813; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xW3TxE6Wzr5Y/HktGQkm+OJVpX3AeVZEYfidk4Nj0Lk=;
        b=jJ97JdhRC9J7fGlWfwBKZ52dVAy0ZKACtbCpT9yipCnQc9ovUWrql+cGlffvXcxSwK
         UMzmm3ew+TkounKl1txZMJWGEM/nWfq80qoqCIabIjFR1yY5UNgFb61aPioTYA5aRmLR
         CJTd6HCXGvB0YkFf85D3RQtzdxdEz2iZdpXh8GfrufO9aCm+M9M1oPSy98jKxBluJPr6
         Rz8z8T2RLk8UFWrP2LZyqUekY/h5Ab4KKFFvg0TJ3p5xhXIuiidAXwpio4EtdS93x6mr
         8Y3/noOIOF+ru8V2gYGsYu/pvNiqNtr3DvKLjq1/V/65zkCLBPKqGLTWnSw0CNK0qInS
         GWqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958013; x=1797562813;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xW3TxE6Wzr5Y/HktGQkm+OJVpX3AeVZEYfidk4Nj0Lk=;
        b=RfXz+fWB0DYVD5PkQNKUx+V8XKRGqUT6aXZk7tX8adKQSCn1ycjrwcVO3mADBBLcTr
         6S/oC62Qc2rbGskk2Tv9W4K3u1jm39kw45uR1cTt6mOKgk9baa7uffQn9i0EduBgoOm1
         ZcwcxbAIsUZQ909eDdeQ9uwTy7J78weHx/OW22cSbfURV/vlAS7+Rkej7xw9/KdN8htn
         m1MXu8dtycLgGFm5rcqTYOCBK0kfgIOXRG+NdtCOQ/mYhfGMmbnPcFU8adRO0Fy71fy4
         NofOIp4pJ0ItDK5H4R8Cop7F5M6KhMY6INP5BzX+2tCF0o5YSGC0pDt51HpbzxbyWxvq
         Uopw==
X-Forwarded-Encrypted: i=1; AL+hErHUhjc/WTuag8HsY8Fes1TXstuwT+SSD1u+wgelfVJgubX8FhpRRY3t5N5irARJB9aIEM2OLXsptAUbeEY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFu2iF4fBfg4NWuA9xt6BFF1POrc5rIkCbwLw0xwFB0IYGu4dmX
	Wi4HXMgf7Ew5KI+ErA6Ee93nY+sNYI/rmLV68/xidxMViq4dBaV3tnIx
X-Gm-Gg: AZFdTZfyGY/eDjSGm1G1i6RZKb5eOFNmY+7/AtJ+wdbMo5ULV+EIhyxlCs3VEobukzA
	Ckd3IG8ObgASiNbf5IcFR3C/iOtpOi260pcY0CnIc/EoiEPbIdkpL0sjcRhgSnVzMLCPIQuyAxY
	d9VQc/ouKFzen6aXcxXMnZJReQtqRRLTt+o3sRS7CUvZDL/pGG0kg7zNJvk/qMPGrDXd98zvSYn
	yQcNC0beXQynb/YO3wA2QC9iAoyCUwQABl0KFVFqNlALDLVWiDeXPpsFoPCgwwlKso2GPm0ImWx
	ojb3Clz95vb3d2vwi5xfZGNy5vVpXM1x51JaKMAa8MUjtvQTIN9aJGjXz4DTuQFMHuIKGCZXmrI
	YnMpLHS6MKx4N/yjiF7wZgZFlVaapaONye2y1qnWJ5MiWEXIFSW2MU0jShIWRaLSezfIleTeND2
	pvohCnaNpxQq3Qh3VK7CBdVlGhCbgRe+i4uEvLH7burAcKWYMqL6OxApGK5WydUQuAxJuVWzSEJ
	vjgGSkxy+n4oqIvdmbOHiXp6kV4tm1cYC4F/huI4y+mieAvaZhInyShJierofS1cCCRUba9inIm
	RYMUK/L+to+JiLzZMwqlT1U5Z2nHpApJf9d4liecqNBSrgS2z0KWSY/oTT9emug7opemtUOfFfK
	LYaVoVT6dPtEFj3wAixhfBGQKEV5/
X-Received: by 2002:a17:907:7852:b0:c55:9192:ebc9 with SMTP id a640c23a62f3a-c55d1075981mr68876866b.3.1796958012834;
        Thu, 10 Dec 2026 19:00:12 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:12 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 41/44] HID: pidff: Add FIX_BLOCK_LOAD_ID quirk
Date: Fri, 11 Dec 2026 03:59:14 +0100
Message-ID: <20261211025917.2662277-42-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: William Valzelli <info@w-valzelli.dev>

Some devices answer the GET_REPORT for the PID Block Load feature
report with 0x00 in the report ID byte instead of the real report ID.
The rest of the reply is valid, but hid-core looks the report up by its
first byte, finds nothing and drops it. The block load status is never
updated, so every effect upload fails after 60 retries with -EIO and no
force feedback works at all.

Add HID_PIDFF_QUIRK_FIX_BLOCK_LOAD_ID. With it, the Block Load
report is fetched with hid_hw_raw_request(), the report ID byte is
restored and the buffer is passed to hid_report_raw_event() for normal
parsing. Without the quirk the request path is unchanged.

Seen on a VNM Elite wheelbase, where usbmon shows the Block Load reply
as 00 02 01 70 02 (report ID 0x11 expected).

Signed-off-by: William Valzelli <info@w-valzelli.dev>
Reviewed-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 44 +++++++++++++++++++++++++++++++++-
 drivers/hid/usbhid/hid-pidff.h |  3 +++
 2 files changed, 46 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 491dba00e162..e994563ea26b 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -946,6 +946,48 @@ static void pidff_fetch_pool(struct pidff_device *pidff)
 		 pidff_get_safe(psm, 0));
 }
 
+/*
+ * Fetch the Block Load report from the device
+ *
+ * With HID_PIDFF_QUIRK_FIX_BLOCK_LOAD_REPORT the report is read raw and
+ * its report ID byte restored before it is handed to hid-core for parsing
+ */
+static void pidff_fetch_block_load(struct pidff_device *pidff)
+{
+	struct hid_report *report = pidff->reports[PID_BLOCK_LOAD];
+
+	if (!PIDFF_QUIRK(FIX_BLOCK_LOAD_ID)) {
+		pidff_hw_get(pidff, PID_BLOCK_LOAD, true);
+		return;
+	}
+
+	struct hid_device *hid = pidff->hid;
+	u32 len = hid_report_len(report);
+	u8 *buf = hid_alloc_report_buf(report, GFP_KERNEL);
+
+	if (!buf)
+		return;
+
+	int ret = hid_hw_raw_request(hid, report->id, buf, len,
+				     HID_FEATURE_REPORT, HID_REQ_GET_REPORT);
+
+	if (ret <= 0) {
+		hid_dbg(hid, "raw block load request failed: %d\n", ret);
+		goto pidff_fetch_bl_finish;
+	}
+
+	if (buf[0] != report->id)
+		hid_dbg(hid, "block load report id: %u, fixing to %u\n", buf[0],
+			report->id);
+
+	buf[0] = report->id;
+	hid_report_raw_event(hid, HID_FEATURE_REPORT, buf, len,
+			     min_t(u32, ret, len), 0);
+
+pidff_fetch_bl_finish:
+	kfree(buf);
+}
+
 /*
  * Request BLOCK_LOAD and return status.
 
@@ -959,7 +1001,7 @@ static int pidff_request_block_load(struct pidff_device *pidff)
 	struct pidff_usage *bl = pidff->block_load;
 	s32 status;
 
-	pidff_hw_get(pidff, PID_BLOCK_LOAD, true);
+	pidff_fetch_block_load(pidff);
 	status = pidff_get(&pidff->block_load_status);
 
 	if (status == pidff->status_id[PID_BLOCK_LOAD_SUCCESS]) {
diff --git a/drivers/hid/usbhid/hid-pidff.h b/drivers/hid/usbhid/hid-pidff.h
index 6da708c70b25..78afeb9a3e51 100644
--- a/drivers/hid/usbhid/hid-pidff.h
+++ b/drivers/hid/usbhid/hid-pidff.h
@@ -27,6 +27,9 @@
 /* Allow devices with missing deadband in the set condition usage */
 #define HID_PIDFF_QUIRK_MISSING_DEADBAND	BIT(7)
 
+/* Fix returned Block Load report ID */
+#define HID_PIDFF_QUIRK_FIX_BLOCK_LOAD_ID	BIT(8)
+
 #ifdef CONFIG_HID_PID
 int hid_pidff_init(struct hid_device *hid);
 int hid_pidff_init_with_quirks(struct hid_device *hid, u32 initial_quirks);
-- 
2.56.1

