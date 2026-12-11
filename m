Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958002;
	b=cAn0oFIffLpRydbtgmOFRmfyST1boabkKhW6yOdqgRzhuCdn/gXMzRSBu3iDPgEvbWRo
	 4fMyinI2mbZ5WQZKlVAfByosO1FadUT/9JpzsEEknvao4ZlaPrJiyLV8WqPYoB2Qpmca4
	 ndiMmBvXcUsEZFBUC2QChhJ8DVG0ykvIS1tjGgQJ2QtJm6K9DsoYsu70UQ25BVObb2uPx
	 nEnvHB3XOlcEY93P91usCq0WTBlHCaW884LkcEaT1XKz6tCSnYW/f0oJaqyj6BXV/Cn++
	 zjujS+/zsq5/5SqDi7npSmZ8SEnhkJnTpSRGtxaa0vaOJXIxyaBmOxIltyaE95TAyFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SyjFtd9EAGsovS7nS6fKTmPknVY6nhfPwJliFKzdMOQ=;
	b=pXnwdh6jS1kzYD9xmSYcJ6NCQmhmFEe+LJ5EQbYStYDHH8AVfx8ZMQ+eDfmSitK4hRc5
	 A/5diY7wVnQki+qzhvvvpBw6SY+aCVYBMVb2K3hUhzfyBfTW34vXMAZx/vVWr/SZkV8Y7
	 qGQoaqsA2sF3IBZcLfKHTLLsx48mGKa/rRfoJ3Ww/WEYhi5DDdy5GC+GopVAHNMsX180G
	 fzq2SAQa//SkrnVhSyum+5eZFI9Tq7Zq0nBDfceK4GtqNpvdup+gldwGXnJzD9uTYvtAF
	 Uo5dkeswe7IQ4jXCo5sGA3HbLVydwYdNgBS2kzwqP+9FiVX7p3CnS/haIuVQq9cMW6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KHJ//z/A";
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1787560A5BFE
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1787560A5BFE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KHJ//z/A
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bc48670258so64240a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958000; x=1797562800; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SyjFtd9EAGsovS7nS6fKTmPknVY6nhfPwJliFKzdMOQ=;
        b=KHJ//z/A2355PynXVwmj9CHAZblECgd81Lkdkv4f9E68O3lAHC7wNCgiAJ6roBR2ez
         lB29vT3LE6bUjqZAppXIEzhBD3jkfipNEYnXbI0q3gNa32J6hAcx1bbtjWgj55Gr44CA
         4psBhYeEbrhlNV2yOQDjCE1YLnsA/Y6c7kJq+LFxOl03KDSqQOa0Q7GahydGCVHuKBv9
         PQM8REfgNmM4P/iH8jQmrjB2fkyD1NcIpHdb2DvtfYhOGNPHM5qt1Np7XHpVVZm98guZ
         OGIRLD/MS8vgZnX2+bUdNsrhtnpAS+AZWN4DhvhF6+n20zBs3yt+uYdrvauBeJ3L2E78
         VOvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958000; x=1797562800;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SyjFtd9EAGsovS7nS6fKTmPknVY6nhfPwJliFKzdMOQ=;
        b=iVcPtTijrK33YLHoGgH+XU9xUIWZFlzR5FAFv6+pLFz+aOGDyV585sSqYRO9/utmx7
         VR7nwsgc+jagctpgrROeKz9pzYUDgT5SEE4V5Ya98Buqz+ySTtCkSrXPkRwNhF3gxHQc
         2lTBf66urmXykddrhQmswpjuSNSFbfcO+tZw6Y2MRk7VC/Q+4kuONzVSViphwVU5cN+G
         hXWLb4vSkYEPVivfKXoGMQXhtVxzRjNNrGNxj3IvxVr16XnzQ7RS1Gz2gpa72slQrFw2
         DiaHfwJAL+jKSjrnAYsaG2bY+e420l1tbGMaC1mJ5mwtbfOl36cRaMq1jtht33bUIU7N
         mIxQ==
X-Forwarded-Encrypted: i=1; AL+hErEFTj6MyulD8ty51nLaUEfZtj06h1gYC3Y3mPHkNFKw0kFbtx/W/+Ahv4eBKbB2vxHNhxYfXBtlPF6shOk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VcliJ8dhbtzq/MWNXu6Fb7RpebqyvU0yKQG2iznZ/KiQabPpM
	2ekyYJKesLoeh9VQkduLMb3o5bX0CPRZ31t0KLlFYF5q335h6wojj29k
X-Gm-Gg: AZFdTZcTqXCTLV8qVLFEABjkOqjOP8odo3kCuI3HtzqFs7PowcQiUQv+H/2wJyyplgL
	E+tIoSll9gA/J4L4FcBvOKAarfuAYcfBzjbgUTdVcfXa9TeNzM3wybBjpu/N4Y4jWAu9PrjNkkh
	0PGvN2Ik3qZv/teoBmhgEd/gTKN+kWfF+aZLBmgVm/7YgkED06Z5Q67xU7dYe4CRBVEktkxqdSX
	shipRxYlZ/kI5YQbvcobpYvfpc4wQqYObG8/0fpMPIT5zvqAOv7cisGYg7nCJ2vTiWpPed/5I9B
	U6DwJfOLAwhHb/+ejJlTO3okyut4081z7vYdE+QhTbBOfMHEjLXwiKVmblSJAbji3WO/Xc7+oQP
	kqK83lRyNuk+d00rQLtOQMoRqjU9PnGPHkxWOB1Wkef8iPFR2GuGRVEfTUosfdTRD2zqzZ2ipXB
	b7pcd9ewgyFlzn3K46q7br9dtdUt12T/smZqHB1KSBjCNNyqCInf6HmUcRheHCzRsBA4Y9+B2As
	KJ07Cb9zIRH259rUNwwIdFV48LV2PmjppdKnX7+41PX5BPSQck5+/FsaPLM4RrDtn6mac5iYdw3
	UxC+VhKI+BSLczDSOVCfgxWqTjiSR6BQptIBD0C7KBDpP5oMNZko2hlZ1PTnY08yc1rK1LzP07Q
	uUmglRsgr
X-Received: by 2002:a05:6938:a008:20b0:c55:7408:53db with SMTP id a640c23a62f3a-c55d0983d04mr69545366b.0.1796958000354;
        Thu, 10 Dec 2026 19:00:00 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:59 -0800 (PST)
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
Subject: [PATCH 30/44] HID: pidff: Refactor set_device_control and reset
Date: Fri, 11 Dec 2026 03:59:03 +0100
Message-ID: <20261211025917.2662277-31-tomasz.pakula.oficjalny@gmail.com>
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

Use helpers to clean up the code. No functional changes.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 30 ++++++++++++++----------------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 6c88a89863d6..ec6cb5cb7db0 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -882,33 +882,31 @@ static void pidff_set_gain_report(struct pidff_device *pidff, u16 gain)
  */
 static void pidff_set_device_control(struct pidff_device *pidff, int field)
 {
+	struct pidff_usage *dc = &pidff->device_control;
 	const int field_index = pidff->control_id[field];
+	/* Detect if the field is a bitmask variable or an array */
+	const bool bitmask = dc->field->flags & HID_MAIN_ITEM_VARIABLE;
+
+	hid_dbg(pidff->hid, "DEVICE_CONTROL is %s\n",
+		bitmask ? "a bitmask" : "an array");
 
 	if (field_index < 1)
 		return;
 
-	/* Detect if the field is a bitmask variable or an array */
-	if (pidff->device_control.field->flags & HID_MAIN_ITEM_VARIABLE) {
-		hid_dbg(pidff->hid, "DEVICE_CONTROL is a bitmask\n");
-
+	if (!bitmask)
+		pidff_set(dc, field_index);
+	else {
 		/* Clear current bitmask */
 		for (int i = 0; i < ARRAY_SIZE(pidff_device_control); i++) {
 			int index = pidff->control_id[i];
 
-			if (index < 1)
-				continue;
-
-			pidff->device_control.field->value[index - 1] = 0;
+			if (index > 0)
+				pidff_set_arr(dc, index - 1, 0);
 		}
-
-		pidff->device_control.field->value[field_index - 1] = 1;
-	} else {
-		hid_dbg(pidff->hid, "DEVICE_CONTROL is an array\n");
-		pidff->device_control.field->value[0] = field_index;
+		pidff_set_arr(dc, field_index - 1, 1);
 	}
 
-	hid_hw_request(pidff->hid, pidff->reports[PID_DEVICE_CONTROL], HID_REQ_SET_REPORT);
-	hid_hw_wait(pidff->hid);
+	pidff_hw_set(pidff, PID_DEVICE_CONTROL, true);
 	hid_dbg(pidff->hid, "Device control command 0x%02x sent",
 		pidff_device_control[field]);
 }
@@ -921,7 +919,7 @@ static void pidff_reset(struct pidff_device *pidff)
 	/* We reset twice as sometimes hid_wait_io isn't waiting long enough */
 	pidff_set_device_control(pidff, PID_RESET);
 	pidff_set_device_control(pidff, PID_RESET);
-	pidff->effect_count = 0;
+	pidff_reset_effect_cnt(pidff);
 
 	pidff_set_device_control(pidff, PID_STOP_ALL_EFFECTS);
 	pidff_set_device_control(pidff, PID_ENABLE_ACTUATORS);
-- 
2.56.1

