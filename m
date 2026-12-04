Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385334;
	b=dtgNfjt7tNb2l7qP25JflyUTMnJAMQ8IizQuyapmy32Fyuos0beLE7bJCkhObqFWWYip
	 ZhkzLOi9xHW47pGB0hwYQsR/2VsU5Dwto5HJmyGtdM2jTCSFUsKGU8WtBBFbB9M8vtpFz
	 qnzV4EPIn7VWY5PNdNS8dlPSXbJ1lE6avpFn0/88Ot5iRwz2Ab8uS5cxKq2wGkdbxQrwr
	 wlw8FFP0NB1r+pQY1M+ffm4y8yE60K3fyawkuFBPtc2iCmOKmzHF/Yh2LdFJLf4Dl1g+7
	 h1oJfaUaT3ZuohqX/rNuZq7Jh8PPPwNo/46Rh4nCOGbSaKOKQq7zgF7LTeqASvqokyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AzeJZ7coy0fpBKD/tLzfP/KALQwtnrng+m/eLHz2E0Y=;
	b=DbX1WZisO4FIDTlAlhqVfVH7UF8Lw7L4IL3N5TdQwnky6J6VNe1Brv0jMbawAtZ1h9Mx
	 sRvTfXLAN6sgFIeztlI0ibHrolExoV2wuRTrJFeijvWdVREtxNFSbdadA/TzYZ4Wc7DDP
	 zomfMjb2tOWQalhTlHc0sR6kP6KmRMmSUn95wUxXmiZqCwSKTFXJ39l9Q6n4jlJDsF7DP
	 KotFeZ/gJMcA9jrKgIUsl4FcrZYb0HSXO+PuhWLdkXpoYnR7U+pw0U0eFUtq8J7bWLfqa
	 FbBvAfeIWUEblSZsRnvzXXggcmV+qOSo+zFjO+Cn7Fnf1IIy7oWdImGiAi2XIS0KReQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T5RZ/1an";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C36606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C36606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5RZ/1an
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b546061d58so1999059c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:55:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796385333; x=1796990133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AzeJZ7coy0fpBKD/tLzfP/KALQwtnrng+m/eLHz2E0Y=;
        b=T5RZ/1anUWQy13wVnifP+Sk4OV5yyJmt23WByS7RtTW99GhYWurEGbH3hAagFKdhg0
         Viwy7Zp8008SqTFYOSRGgxqFQyGwZ5GzfJVJH6mfEdpUsr5PWpMGUkio0Hyj200Sje0X
         ZYMkRNDm0UJJrN8/dc0/RQXuVGdTaPhNT8yIL/bIvW1YbnGSCbjep3+O704zP20cN1ff
         83hmsoIhjuX5cNgyhF9NM7NjH+sB7Yp6xxOYDEwN29lgId9Q4/1S2p1SGwTOUjTWOj09
         tiHbSKjGE7hZbB7ZwdPGKHSWzvocOr/r1ZfmevEdOVNv5KIa0jLmCQHCGS1PYOGTujvK
         cEkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385333; x=1796990133;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AzeJZ7coy0fpBKD/tLzfP/KALQwtnrng+m/eLHz2E0Y=;
        b=nCvtS4dp0dDMPnLCMvlfjxiGvY5ojqzOo3VOHSMhCV0wfN974w4m4feDX2G0gvyA5A
         p44fxUYDjBSlMwqFy3tvBcyUsmuR6xUmrXL8U1Yvxl38Gy2HgIWYIMwWrFHLp0TRGBLj
         Q0Crcx8Kdvl6BeRWyZnN9zngtnzEqrmTRpBUtfwSQiXDCWoZfbSJb00y4V/gHWCN/H5D
         RNNj8vIJpzroaJeA/H/IftaXvwscVASfJRvSYpFg5Nz4OH2aKrkaSZ/zBIAZQjFviKmd
         oAjB3ls/9AquTnUdD4y7GOl9TtuOzQFJSzyNJGsT7GpjYZllKxb/uWwANfyV66dyon0X
         C5GA==
X-Forwarded-Encrypted: i=1; AL+hErE6NN1aHqQGg7EootLhB+3/xVk2aMs+liMm+psCUtAUcEcUDOallZOPxjE/t2DZBji1Rc+6NOw+VA1nQtY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pSA9oOSSj5zGoYQIYU+m5TsgSy5DLFCcRTHbUajEDywbdtmzi
	JoaxX8sYzZWwgrCkExYny+gbTix0GFAi0tplc5xUCiGKOXvm3pi3frUq
X-Gm-Gg: AZFdTZek13tApZUsk0cOldPTlrNlWT4sauQ9yEt3bfLEPf1HX+WOV56OJlpZ2owUQ0o
	LRDzES4Vu90x7oONPeiAsLxsXDuZ9SIKqdj4ODSan/vKaQgM4S6GIlx/itjMG+TvW43cvik86TU
	pCheN9JKWqzPbEoNg7+sbLPK6zlII2G2N/d2wVgwaStjXfhYZHjJtFgdFbqVqyeoscq45LdP7+O
	nfOPNPOIkW/kUf216gu2WLStuWGLCn0zT5lI5nGpMDKl54wfwFruIZz9L2lOHc7nQ2AEN7WtfyO
	CyEKhLpmFG1fI/bWjhJ334N2WmtC+NPE+t5gLvqL5EIgMryX/zymgc9dArpF2p7a5cNwm1eBIcv
	Dz2TlMZ9MeoK8xSfYVvPb74tFWpxys+SatM/5+GzimtMknZ8npu1c+cXlQAC2H7cBVTz5kQ3BVx
	KwNzc1xR6qdzzm8veNN/Rz/HtaR56NAkndiXIizLHMfOlQmSkqCQChtyviEM0kqFmdyMx+LX5lU
	QKJIVA4MlRnatgPiylFjI2IlrTDGbr6H35oKvBGPc4JQn3bn2Zzs8Q4zVWFF+OtHfZEgj9NpzKz
	vNiigp7FBZmUpXQ+IJtoQyldlXEG+5Gd7ibFxhNZEtEVJEFBYE6DjpAjaXWb02V3BqBPncMeqi6
	GDJYU3CUXv+3i3jqKNHuUkNVAHDdPmVwn8efAeH4OqYw=
X-Received: by 2002:a05:693c:2a16:b0:386:a520:1029 with SMTP id 5a478bee46e88-387520d02cdmr1900545eec.9.1796385333188;
        Fri, 04 Dec 2026 03:55:33 -0800 (PST)
Received: from aster-ThinkPad-X9-14-Gen-1 ([2400:2410:5f2b:700:8c41:4d5e:165c:c15a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm7810823eec.12.2026.12.04.03.55.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:55:31 -0800 (PST)
From: Vishnu Sankar <vishnuocv@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>,
	Huang Wei <huangwei@kylinos.cn>,
	platform-driver-x86@vger.kernel.org,
	ibm-acpi-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Vishnu Sankar <vishnuocv@gmail.com>
Subject: [PATCH v3 1/2] platform/x86: thinkpad_acpi: Add helper to read fan RPM registers
Date: Fri,  4 Dec 2026 20:54:28 +0900
Message-ID: <20261204115429.177264-1-vishnuocv@gmail.com>
X-Mailer: git-send-email 2.53.0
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

fan_get_speed() and fan2_get_speed() both open-code reading the 16-bit
fan RPM value from an EC register pair. Move this into a fan_read_rpm()
helper that takes the register offset, so the following change can add
another register pair and a different read method in one place.

No functional change intended.

Reviewed-by: Huang Wei <huangwei@kylinos.cn>
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Vishnu Sankar <vishnuocv@gmail.com>
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 31 +++++++++++++++------
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 4f81855ad721..fbc5a69bc016 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -8202,21 +8202,34 @@ static int fan_get_status_safe(u8 *status)
 	return 0;
 }
 
-static int fan_get_speed(unsigned int *speed)
+/* Read a 16-bit RPM register pair (LSB at offset, MSB at offset + 1) */
+static bool fan_read_rpm(u8 offset, unsigned int *rpm)
 {
 	u8 hi, lo;
 
+	if (!acpi_ec_read(offset, &lo) || !acpi_ec_read(offset + 1, &hi))
+		return false;
+
+	*rpm = (hi << 8) | lo;
+	return true;
+}
+
+static int fan_get_speed(unsigned int *speed)
+{
+	unsigned int rpm;
+	u8 lo;
+
 	switch (fan_status_access_mode) {
 	case TPACPI_FAN_RD_TPEC:
 		/* all except 570, 600e/x, 770e, 770x */
 		if (unlikely(!fan_select_fan1()))
 			return -EIO;
-		if (unlikely(!acpi_ec_read(fan_rpm_offset, &lo) ||
-			     !acpi_ec_read(fan_rpm_offset + 1, &hi)))
+
+		if (unlikely(!fan_read_rpm(fan_rpm_offset, &rpm)))
 			return -EIO;
 
 		if (likely(speed)) {
-			*speed = (hi << 8) | lo;
+			*speed = rpm;
 			if (fan_speed_in_tpr && *speed != 0)
 				*speed = FAN_CLOCK_TPM / *speed;
 		}
@@ -8238,7 +8251,8 @@ static int fan_get_speed(unsigned int *speed)
 
 static int fan2_get_speed(unsigned int *speed)
 {
-	u8 hi, lo, status;
+	unsigned int rpm;
+	u8 lo, status;
 	bool rc;
 
 	switch (fan_status_access_mode) {
@@ -8246,14 +8260,15 @@ static int fan2_get_speed(unsigned int *speed)
 		/* all except 570, 600e/x, 770e, 770x */
 		if (unlikely(!fan_select_fan2()))
 			return -EIO;
-		rc = !acpi_ec_read(fan_rpm_offset, &lo) ||
-			     !acpi_ec_read(fan_rpm_offset + 1, &hi);
+
+		rc = !fan_read_rpm(fan_rpm_offset, &rpm);
+
 		fan_select_fan1(); /* play it safe */
 		if (rc)
 			return -EIO;
 
 		if (likely(speed)) {
-			*speed = (hi << 8) | lo;
+			*speed = rpm;
 			if (fan_speed_in_tpr && *speed != 0)
 				*speed = FAN_CLOCK_TPM / *speed;
 		}
-- 
2.53.0

