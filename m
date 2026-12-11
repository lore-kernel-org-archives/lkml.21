Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958004;
	b=EqnnYg6fz2OsEMtegbOFndDxXXrtIkmCGJeodtjKtuAcIeREudrA+cUbgBO2QvUmXywA
	 /zLtNMrTypgvWA/56bd7Vz2DbVCmeLCHDafj3ScNRP/6vwaIO16+tjdcC2TwYTfbcZtUh
	 QerFMR9+peNI2DyCE9Spt1dYK78saMUJ3N6bv7B1CnzqAeVTpBVpsJ3Pc3INHwmty+cAT
	 4ZKQKxL0q8SQSTkCs82wzeEYTLzo9jQdVS9rNtF3i6b6g3dsr+8Bf8dhPOrqtS/1GzSGe
	 BT/WYvVaMRoucBbVYO7LPqR/aDuQuiGQo9mf+vDH53H1oW4izH5Vw6mjkxbrOAqX88Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZpVeysWY768o25uSXtQZhydx3A4lztco0LPW22/oCXw=;
	b=5gO+4d8FUCF4sdSG9pqc4f+2MdDjwpLHIhhfk9algGUDNEvQvcNu/WG7qrOjxEdI5++G
	 o8vuk+L6UdyI4zkPYftEwxVs7nXTu3E3qEu/6AZqSrfKIp3rsH6Ng4EZZE5UkRoAutRx3
	 AcA0N5b9dkORPO6XGN3JiTBxVbD0G9HjCIM/XHCuA0RVxUmNPS3Ft17FXrwxFse/t+3d1
	 Wx261SlJNHg+QPhcUszAxqghxU8bK6GIhXrug+BYIe+Nld5vktrWvzvyi8hhORxA1+ZcW
	 wNOMPCscLJewcCrEJHYW59hK0yeJuiAFcmZ8XoSTEoyLLvjkOnGK5b2spSDKq9aKnkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y12NxeSt;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD2B60A6F47
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCD2B60A6F47
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y12NxeSt
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b54c019db4so45894a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958002; x=1797562802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZpVeysWY768o25uSXtQZhydx3A4lztco0LPW22/oCXw=;
        b=Y12NxeStzd6ybyxivKoxiF7MbcvrzL+t9QGlim92f5ogVf16OhtzYGLD7+qqrsj9R9
         +nuytTl+n5Ec5WZhTVP4Bzhi2fcA0pooP2EB6Ujm57evyBYYObOcmippHI3WFEAd0KPA
         7zkYk+JWKhTDPDo9wQ8HINuBlYJD6gmRsfoUSTSxAfG21kN62e8e9NBvJ66Pr8UkQF7w
         okdGhuiSett4g7cB9jpGBOtcX9doiRBd3c54R3wCD3TXvN2gj1/1duECVESQwzoKZEVu
         bm4XGa+s1P1JJSVNVyKmJflzXK9245bvcxJXvsK56BMmAsUuCg7XCXHtq4JXr1eIP2JS
         1HHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958002; x=1797562802;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZpVeysWY768o25uSXtQZhydx3A4lztco0LPW22/oCXw=;
        b=gOyUoooC4WDwlWQQ1jbp/t9FEHmxf4/B04Hfhsa63ricVgj8JSYP5Mr0y3yVOHh9Hx
         y2zPq8oJ5JkqAFKLrQwpMHrQOLGmocEecQkUHlsBM/sDIgHsMNuKHB3/CdGSsMvuGio4
         fpOz+cxybTy/A1zqnpcKb6v1haNmag5swbTiHMpCy+3MTBlKU9IMCa+dHn1FcqORDCx1
         jH5/WVBmN+VWJw9SyGvp5JHRdLshdhsg4hW1Mr0lfbNjHN4x4j0QTuWE0/KpdRyAqXje
         aI9iOcRYXS8S2CZmokoLZTXMs28ik/e7wx4bMhoUagCQD0isSEdK16P5DGFXSibAgb1D
         qoeQ==
X-Forwarded-Encrypted: i=1; AL+hErEk/gk0qNzhGWG3wjupzZXUM9PuN4tWqivHLzUmA2a4Xs5IRykUoiM/pQRXZhYyIy3Moz5wy3sCZpgjlXI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoZthWneR6QryFHtTXfjMuVKaFL+5rd/yiWUDVBPJLyw7KW40v
	+Phr6x5jVnR36MSi1d63ktCpb/0H4EHIgE4jMZ9aaNkym7i1Y9EPEzmsZiSyqw==
X-Gm-Gg: AZFdTZeyPK88MNFK42r6a7eGUQMiDbSrXURC9CXI4KXAnh0uVLSkoyeXJ8JqnQamFMi
	mgNTDSNt0akIBc7tG+hsfiYu00p5cR5Y/u7lyB/wb4SWXenIf8n0tCzOB7W79G+GCrQQmdN+1qF
	+ly2QOnga5qOYDdVfrRClxC+hZYM1Psz6zCEBC9AAb99fAY5pPvT0pPOwoNXQMW0LFQlxtG7Vzc
	ZZn9tlP+kdNq5u6Aa21PpMw5eVoqzNp5KcXZClq21xMX55qaL4pioQAT6U5L/uAEAdZyR1KTAs2
	x8JVQsQEWgQ8cod79WGKrhf4NebihvEhgeK20zN98j4H5Qn2ry+PSi3aprQAGvKOiq7saMewFsS
	0Bnc7AQ7HDgVPh9cH+XFNL9RClmg5AbG5zAMfP0s2revVpaUC32j2se689AdtGPT+PH9YcUowcR
	UyIo2BZ6sLKWhm3eXPQaVS5vyOjPuBep/5x1OnLSZB1NVyzAHuBxOnZ5I/kI/daAfLJ/T+nsLoT
	/F2LlsphgtW8zNX3fjgiJjJn0UfsCFXAgtwD56za41iP/bRvsvBBiyJR/opk8gi5fMMDoNvllTO
	denrzUfSL17gHbZ26tcfh2HlktnHypglZ0/ymIR9dALgEzbq7EIZTEusqW3sT4ojW6mGDUb6m85
	sa+vNmzDG
X-Received: by 2002:a17:907:ec0e:b0:c51:f757:12ee with SMTP id a640c23a62f3a-c55d1121f73mr79910166b.3.1796958002285;
        Thu, 10 Dec 2026 19:00:02 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:02 -0800 (PST)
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
Subject: [PATCH 32/44] HID: pidff: Refactor request_effect_upload
Date: Fri, 11 Dec 2026 03:59:05 +0100
Message-ID: <20261211025917.2662277-33-tomasz.pakula.oficjalny@gmail.com>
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
 drivers/hid/usbhid/hid-pidff.c | 50 ++++++++++++++++++----------------
 1 file changed, 26 insertions(+), 24 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index c089e69ace12..0e892d4426a3 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -951,46 +951,48 @@ static void pidff_fetch_pool(struct pidff_device *pidff)
  * Reset and enable actuators if no effects were present on the device
  *
  * Returns 0 if device reported success, -ENOSPC if the device reported memory
- * is full. Upon unknown response the function will retry for 60 times, if
- * still unsuccessful -EIO is returned.
+ * is full. Upon unknown response the function will retry for
+ * PIDFF_BLOCK_LOAD_RETRIES times. If still unsuccessful -EIO is returned.
  */
 static int pidff_request_effect_upload(struct pidff_device *pidff, int efnum)
 {
-	pidff->create_new_effect_type.field->value[0] = efnum;
-	hid_hw_request(pidff->hid, pidff->reports[PID_CREATE_NEW_EFFECT],
-		       HID_REQ_SET_REPORT);
+	struct pidff_usage *bl = pidff->block_load;
+	s32 status = 0;
+
+	pidff_set(&pidff->create_new_effect_type, efnum);
+	pidff_hw_set(pidff, PID_CREATE_NEW_EFFECT, false);
 	hid_dbg(pidff->hid, "create_new_effect sent, type: %d\n", efnum);
 
-	pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0] = 0;
-	pidff->block_load_status.field->value[0] = 0;
+	pidff_set(&bl[PID_EFFECT_BLOCK_INDEX], 0);
+	pidff_set(&pidff->block_load_status, 0);
 	hid_hw_wait(pidff->hid);
 
-	for (int i = 0; i < 60; i++) {
-		hid_dbg(pidff->hid, "pid_block_load requested\n");
-		hid_hw_request(pidff->hid, pidff->reports[PID_BLOCK_LOAD],
-			       HID_REQ_GET_REPORT);
-		hid_hw_wait(pidff->hid);
-		if (pidff->block_load_status.field->value[0] ==
-		    pidff->status_id[PID_BLOCK_LOAD_SUCCESS]) {
+	for (int i = 0; i < PIDFF_BLOCK_LOAD_RETRIES; i++) {
+		hid_dbg(pidff->hid, "pid_block_load requested %d/%u\n", i + 1,
+			PIDFF_BLOCK_LOAD_RETRIES);
+
+		pidff_hw_get(pidff, PID_BLOCK_LOAD, true);
+		status = pidff_get(&pidff->block_load_status);
+
+		if (status == pidff->status_id[PID_BLOCK_LOAD_SUCCESS]) {
 			hid_dbg(pidff->hid, "device reported free memory: %d bytes\n",
-				 pidff->block_load[PID_RAM_POOL_AVAILABLE].value ?
-				 pidff->block_load[PID_RAM_POOL_AVAILABLE].value[0] : -1);
+				pidff_get_safe(&bl[PID_RAM_POOL_AVAILABLE], -1));
 			return 0;
 		}
-		if (pidff->block_load_status.field->value[0] ==
-		    pidff->status_id[PID_BLOCK_LOAD_FULL]) {
-			hid_dbg(pidff->hid, "not enough memory free: %d bytes\n",
-				pidff->block_load[PID_RAM_POOL_AVAILABLE].value ?
-				pidff->block_load[PID_RAM_POOL_AVAILABLE].value[0] : -1);
+
+		if (status == pidff->status_id[PID_BLOCK_LOAD_FULL]) {
+			hid_dbg(pidff->hid, "not enough memory, free: %d bytes\n",
+				pidff_get_safe(&bl[PID_RAM_POOL_AVAILABLE], -1));
 			return -ENOSPC;
 		}
-		if (pidff->block_load_status.field->value[0] ==
-		    pidff->status_id[PID_BLOCK_LOAD_ERROR]) {
+
+		if (status == pidff->status_id[PID_BLOCK_LOAD_ERROR]) {
 			hid_dbg(pidff->hid, "device error during effect creation\n");
 			return -EREMOTEIO;
 		}
 	}
-	hid_err(pidff->hid, "pid_block_load failed 60 times\n");
+
+	hid_err(pidff->hid, "pid_block_load failed %u times\n", PIDFF_BLOCK_LOAD_RETRIES);
 	return -EIO;
 }
 
-- 
2.56.1

