Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326395;
	b=KWra4s8/m2vTpAODXX5XtQn3PCAYQGUIYenqRAnwQSNjLpgWoYb1Q+onbEe9PF1xOa/0
	 AcCQbQeqNEtF/6ohWCOB3EuncQ+/pDFIXP2uUEGBcdCcJ+VWEXC1BEBXeZOzU882G7bLY
	 0LDMH4/ZqyRpbc1I+sNUDQyhyg7VfYT/IxLXCxo4Ql7SB7f5CaTO/ibFbvAXRzT3ltREK
	 t+9e8QwONDzwJxqVBxGcvoyo3KeHrTwaK7SbGIggLOWPWUuZLrt9fxp9t/muWk0OsYQ2P
	 yFkyK+F3zNHQcm9r2Q702HyQzZD2k+nRLmmeLsg72aHFqEWT8EiSrZbUUOWESt7Njdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yp1kFUS9DGtdUEe8LHqDTmaLWun+ASXZX8libQyy690=;
	b=EYjXNZQVLrwyAUQWe8eigOFnZN+x/g5I/cb9KAy0pCin094hyFLCMi2PEjWuAAsU7qwD
	 KjiQMuzoTfEJ4xwpityawLiubs7DazcKf2CS26K5f0rd1BYcradcTbpBv7kKnrfJsiSxD
	 jA+7DoTKXliQpWTgcnbZUYXERlQDfssgUs3c0O7bLN1Nk/iU9idpqEra+VkJR3E6AGlgH
	 EsoTjr4A0CF9O3eTKuwublo6VDiwDB80djHgIlZ0/b8xrmY0RyloDArCIWw6Ro2yh9LAM
	 3Ii6jgSav2LzfWBFsPyQ9vmhMeoc6A9D3idvKYREv8np2/me+cQmd2X2JbIOlGuYArg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=054oUkdJ;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52DDE606A33C
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 23:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52DDE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=054oUkdJ
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38d387cb0a3so776339eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 15:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326393; x=1798931193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yp1kFUS9DGtdUEe8LHqDTmaLWun+ASXZX8libQyy690=;
        b=054oUkdJtjbiQU1s7Re0FrSbuQQE5RPDoh5Livlwj8xzUgzhTSzE5l4NADCtOlNJrB
         MM4HJeQjxKXFROfwIE9fZ+ef3rSLb7OccYxJxS5IkWZivwwT+vCoSJXRAODFACMsQJNp
         YRZDHlXYtIQmEL4JLOjweRFRGBuHDS7S4sMk8bj4f3wiDQjOEGsqqzeRDlVjNz0wGxfm
         vtn64uEHYsoPA7q2TwmBCTMu4eQNikcVy242MnCG0z1GH755SswfMTKsJ8q28pJUcJ1q
         RdoCgQ3l7ju9OTunk2QvJDdGbOQVHKQ2ebBZ3yIskb1Qlx/v6Em43bFraSgVXbQOWUzY
         mHkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326393; x=1798931193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yp1kFUS9DGtdUEe8LHqDTmaLWun+ASXZX8libQyy690=;
        b=QkydWbSAWL1M2scPQVr3mjIztIA6mkVhfuB0XPTPARxAaZXnhviYSdXt2UUXMoinRO
         MTWOhlPwbAGtLslLnnYpey8BLC9pXdXjw8zOhq7nSkeJt1+5p/Az1TyzBLl8wfOdOXkq
         FMEZMX4FtkLdXcR4jphaDFqDjKswAYfURDZbc6JwJaxC/Tfg//DCu8n3bMrH8XXj0YNX
         OdNPCWXclcXMwGUHuGi2bUHJWFkS3vIUaIR1Igoh5SOA2KP+AZRZ4kJU5t6CSrZPRjX6
         v33LzPI6CnnsmBCqQfsO+NVKHnByfAerhjtTe5JD3ohenYMr6cwAU20qeZyvT27Cr5wi
         dZ9g==
X-Forwarded-Encrypted: i=1; AL+hErHNCeTsnQGkUAqRXhhDTUG20RokwhG5jpheAvEuRmFVcFOYsEt1H8ZH27qX+2N3HgN7nJtIKGtWSpiOCvo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+K77cVuxFF847p34YCd20U2fu/2e8KskBAM8i9YgZNpdlPQqT
	hi+wZ4K7ke0OTYyePMCYspj7+0Ep5nML6R3fpceqxqphZibF3ZLh/uf2
X-Gm-Gg: AZFdTZfW8MP3sQONHF7Pr4qM3ajCSx3VLf9EgCiFtKEhOcEjaHtco7kfzeDkz8HwAun
	YmR0zmN4JDm7frBp2bnGDKSRaYGjYqPyL8FpSo4SjnLOrvi9GiDefSDvzhVafzzcMDQOnp+I0H2
	HdX0mNpVff47Ib/kY+3LIWK1CtpBy4hsPYDQghhxypJJcQXrLq5HbfS3EPrE749lllVGZvSBDXh
	25CCTR8zNGNtxCTA/otj5sghuaPd0VjmyA1LylinKoTJvqwpopZh7uUncvnsTnCIdg7GMyVC1So
	uroJJlgsxVBIOM9aaCCblvWyPznUdhMNecAJoK5EQD8NKm1U+fZIAYxUWxhfvcVJUXpTDWSRWg2
	MCo+LWr73whdspShm09NtqFGu99bHGCkJ1lzpvYN9DehDvj2uxooB6Vl2v1OJLdoIDggWstfbRE
	XvGHOth/TPCEaaZq3bU5x1cHouj3xLkvBXCx5T7PPiBt0WIw2gGmgRGAIrpkWaMQ22k1ylpBdnY
	pL6v4We6CAE4uiA3zBWbxNdm4P/0tQtIKBrseXAyN9iYu3Fio/mXM3mfc/G7UYOLN31uPtFgVOd
	pXd/h9HSzigcwHodlHOVBlU0e51tfPqvMVPclNilg4/C098Cj1Sm0X9qhlITPs6gwdR18wBD2U+
	TSMXCbfTRVzevzI4ENEKCsLZVhXblVcRAAbgMWw==
X-Received: by 2002:a05:693c:a78d:10b0:386:6685:1492 with SMTP id 5a478bee46e88-38ad4b009d1mr17303559eec.12.1798326393450;
        Sat, 26 Dec 2026 15:06:33 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm69495004c88.14.2026.12.26.15.06.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:06:32 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Naor Livne <naorlivne@gmail.com>,
	lovekeshsolanki00@gmail.com,
	=?UTF-8?q?Istv=C3=A1n=20Bosznai?= <istvan@bosznai.hu>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Andrew Duggan <aduggan@synaptics.com>,
	Vincent Huang <vincent.huang@tw.synaptics.com>,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] Input: synaptics-rmi4 - only write configured F01 doze parameters
Date: Sat, 26 Dec 2026 15:06:21 -0800
Message-ID: <20261226230621.1562985-5-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
References: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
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

rmi_f01_probe() reads doze_interval, wakeup_threshold, and doze_holdoff
from the sensor when platform data leaves them unset, and
rmi_f01_config() writes them back. None of those parameters are used
outside probe and config, so leave unmodified firmware defaults alone
and only write non-zero platform overrides in rmi_f01_config().

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/rmi4/rmi_f01.c | 107 ++++++++---------------------------
 1 file changed, 25 insertions(+), 82 deletions(-)

diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
index dd8bf4574810..a1a0cd910eba 100644
--- a/drivers/input/rmi4/rmi_f01.c
+++ b/drivers/input/rmi4/rmi_f01.c
@@ -473,57 +473,16 @@ static int rmi_f01_probe(struct rmi_function *fn)
 	ctrl_base_addr++;
 	ctrl_base_addr += f01->num_of_irq_regs;
 
-	/* read control register */
 	if (f01->properties.has_adjustable_doze) {
 		f01->doze_interval_addr = ctrl_base_addr;
 		ctrl_base_addr++;
-
-		if (pdata->power_management.doze_interval) {
-			f01->device_control.doze_interval =
-				pdata->power_management.doze_interval;
-			error = rmi_write(rmi_dev, f01->doze_interval_addr,
-					  f01->device_control.doze_interval);
-			if (error) {
-				dev_err(&fn->dev,
-					"Failed to configure F01 doze interval register: %d\n",
-					error);
-				return error;
-			}
-		} else {
-			error = rmi_read(rmi_dev, f01->doze_interval_addr,
-					 &f01->device_control.doze_interval);
-			if (error) {
-				dev_err(&fn->dev,
-					"Failed to read F01 doze interval register: %d\n",
-					error);
-				return error;
-			}
-		}
+		f01->device_control.doze_interval =
+			pdata->power_management.doze_interval;
 
 		f01->wakeup_threshold_addr = ctrl_base_addr;
 		ctrl_base_addr++;
-
-		if (pdata->power_management.wakeup_threshold) {
-			f01->device_control.wakeup_threshold =
-				pdata->power_management.wakeup_threshold;
-			error = rmi_write(rmi_dev, f01->wakeup_threshold_addr,
-					  f01->device_control.wakeup_threshold);
-			if (error) {
-				dev_err(&fn->dev,
-					"Failed to configure F01 wakeup threshold register: %d\n",
-					error);
-				return error;
-			}
-		} else {
-			error = rmi_read(rmi_dev, f01->wakeup_threshold_addr,
-					 &f01->device_control.wakeup_threshold);
-			if (error < 0) {
-				dev_err(&fn->dev,
-					"Failed to read F01 wakeup threshold register: %d\n",
-					error);
-				return error;
-			}
-		}
+		f01->device_control.wakeup_threshold =
+			pdata->power_management.wakeup_threshold;
 	}
 
 	if (f01->properties.has_lts)
@@ -532,28 +491,8 @@ static int rmi_f01_probe(struct rmi_function *fn)
 	if (f01->properties.has_adjustable_doze_holdoff) {
 		f01->doze_holdoff_addr = ctrl_base_addr;
 		ctrl_base_addr++;
-
-		if (pdata->power_management.doze_holdoff) {
-			f01->device_control.doze_holdoff =
-				pdata->power_management.doze_holdoff;
-			error = rmi_write(rmi_dev, f01->doze_holdoff_addr,
-					  f01->device_control.doze_holdoff);
-			if (error) {
-				dev_err(&fn->dev,
-					"Failed to configure F01 doze holdoff register: %d\n",
-					error);
-				return error;
-			}
-		} else {
-			error = rmi_read(rmi_dev, f01->doze_holdoff_addr,
-					 &f01->device_control.doze_holdoff);
-			if (error) {
-				dev_err(&fn->dev,
-					"Failed to read F01 doze holdoff register: %d\n",
-					error);
-				return error;
-			}
-		}
+		f01->device_control.doze_holdoff =
+			pdata->power_management.doze_holdoff;
 	}
 
 	error = rmi_read(rmi_dev, fn->fd.data_base_addr, &device_status);
@@ -599,23 +538,27 @@ static int rmi_f01_config(struct rmi_function *fn)
 	}
 
 	if (f01->properties.has_adjustable_doze) {
-		error = rmi_write(fn->rmi_dev, f01->doze_interval_addr,
-				  f01->device_control.doze_interval);
-		if (error) {
-			dev_err(&fn->dev,
-				"Failed to write doze interval: %d\n", error);
-			return error;
+		if (f01->device_control.doze_interval) {
+			error = rmi_write(fn->rmi_dev, f01->doze_interval_addr,
+					  f01->device_control.doze_interval);
+			if (error) {
+				dev_err(&fn->dev,
+					"Failed to write doze interval: %d\n",
+					error);
+				return error;
+			}
 		}
 
-		error = rmi_write_block(fn->rmi_dev,
-					 f01->wakeup_threshold_addr,
-					 &f01->device_control.wakeup_threshold,
-					 sizeof(u8));
-		if (error) {
-			dev_err(&fn->dev,
-				"Failed to write wakeup threshold: %d\n",
-				error);
-			return error;
+		if (f01->device_control.wakeup_threshold) {
+			error = rmi_write(fn->rmi_dev,
+					  f01->wakeup_threshold_addr,
+					  f01->device_control.wakeup_threshold);
+			if (error) {
+				dev_err(&fn->dev,
+					"Failed to write wakeup threshold: %d\n",
+					error);
+				return error;
+			}
 		}
 	}
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

