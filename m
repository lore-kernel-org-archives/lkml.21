Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772677;
	b=ScjzGug7UvUojM9lY4cHtOXeJSQ65HH1DAKrT+gVJLOLDh8zqH4c32Wh2yHlvKEoUV1n
	 LxmxWiiXB0YaUaOmJqWp/nhV0yMaKUWB5W/K7q3JqdV5ZpJqc4+Bc3+KNX6lxtTxqmNb0
	 J5N67lcEPmXTYGQ8ZoorEKZWkZFvp1FptrUkIdCn0Jirh+QcpZXrPTvcPaRznDcmegq+Q
	 OCpAfRt/VyYkKZIuInV9UB9JxK6zqzz1nQeE7Xo3AUnuw6VPY2vhjMgXfd3xcQK/ak6QF
	 4Yg+czJRxxoZGpCydoEm9Z5EBQsi9XofyzopbP7IWja89GJjGaC+RuSuX4rRBRkcLcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=z+1J3NdfWgTfIvAR19NpfVyEa7oWLMemUIp4vVmVLmE=;
	b=faIdfDNAEKDpbxSm4mI5dafWSr81rzfHRuAslREXy7Zgxs0FG3zboy9JFtykpCU19qBj
	 Kxnr6HRfTTHsOgX/FTHoVo9JFHN8cUzdJijhCyoYqaW5gvWktO9aY9MPlewaHiQSz9Cma
	 H+c4+FRnoLmGqlJ5Lq1UH/t6yZ7xHg5G9ZBOGNmJ8GzlkDeQqCA0OM6KQSKXqWtXR9zzT
	 tzzmrXM7UA+mVJvv/Mff6KM5wWtrG0jo2qv6cxPqdnmLYDp8OG5Jk9YQgGrMdaLjXIFX8
	 7ExkfYHwrUApb82xvHd9FG7S93SEGOv+R7V6PV2nr09ZhNdBYDIFNOQN2qTCk3Dvofw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OrZFW+1S;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A364606A335
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A364606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OrZFW+1S
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ffcf160dso52035c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772676; x=1797377476; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z+1J3NdfWgTfIvAR19NpfVyEa7oWLMemUIp4vVmVLmE=;
        b=OrZFW+1Skl+BLslzlimIS9m+YVO0btGZJg6jKYGmhjSqjVMjvbk5j7DiYvX/zdrc9t
         R3wKLdjhCY5ogOnxpg+wtgCYSANCT8GxWYMFs2rXXcR76Sbe+jcGp5EiNhUwfSHW/Q8p
         AfmOvqGJGPD9Zo7SGZiEMRToNjSHCcMgBpV2ax0V1Y4j1fhPVKjYysyuWDgIDNMx7vsN
         Qfm8irG9z9VaJIowP2azN5nVa/XnrKC/hHkPHVhIhmdiYoo82/E1rPkKelyGNNOl3uFr
         sWnB1FVGpsuktcCfAS8NcE9dVM1+WVrQ46VQIWxLi5eZLsCYkoyz2gTpxKLiQnBUaqGy
         ATzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772676; x=1797377476;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z+1J3NdfWgTfIvAR19NpfVyEa7oWLMemUIp4vVmVLmE=;
        b=jzu4vFGD1VDyiaWBlqIl98WgAKzcE9sRt3ScynzCPauxlTPGhA8kG18q9h96ahyGEf
         NdW4THYZcBK5Y2AbxMPolD3fAKnukwim0xWz75OmTWtFWYAzRhYCXh0A2ghOaSE+BklQ
         cVHHzaZV19VQCCI+UgVgC72LpnRDLnYY1YHMtSZEoRxTScbJgcxk/Ry2JMVH7/ltlL7s
         XGrdnBsmxX7zua/mHwdmhXhLSgTBKvqlY0oJSBT9pW6vyHLFGFmmI9QyDsQymccVbuAU
         BnorMdKdb9rcY7NqJzb/P3raIFWgYo2nRJ3gOjjUMHgtWvLX4zdequtBHvXhKo1DxRHW
         tj8Q==
X-Forwarded-Encrypted: i=1; AL+hErHzP+c1EEx+nL4Fhm+kY2QuS8Fi3jIRmAXNnFpDIoT6ihEMppnGKUakYBz+emwWDxIzWp3ET2MVGqN6pwg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+H2YhYdGv35MvzmetKDb0tPTtvo3fuS769f3vZychC6xSiAeHN
	Gwf8VU8TQ97rVWRy8LjAeHCHgCIUjI0cLUJULTQJHI5xrAOJDHsMqopH
X-Gm-Gg: AZFdTZcfD7duPb+rDCPxuEQ4COlFUYjf4+MoZcum9SwLvFge8SBjKu1Jq76NIgGkyBQ
	zk6U4MuJjGBWup2cXIKeTg5smGiyUXTTfrOLIw4VAMH0gcGpfHK3jXZVkaDXMsz7TSqek2MMBEL
	evHVlYpmmb+YUp6CQXfhc+SDJ2974q/981o+FbdzeEcI9orZW2IM3EGkdw38iFdVdpKiIR/8cTk
	srGNITb2anT9z7hAEFSO2SggmrB5GdqjkyODpkgsKr1TEH8G+o7bZ2T08VgbiscHwH2Z3+G9sna
	PaeO6jkp1tEKulvwmrcrjh1gXdImNVlTyDp2SqEUJWMEvwjTE+s5kVVfjifFKubZkKmvHgYDaC3
	6aYBGcdSmtIQ2UYPEQdXbbo5uxax159MQIKAG9yu26s0BNEotr9npnK8WjAt6Dp/3zuD/Pg0r8O
	URd5i529BeDNBpR7rN8wBRCR/c8m4C0emExRKive4/040meSoc18L6A6kk+X+N//OJ+GtcWOg3+
	k3erxm18qxyUmnpOTgqjpkLrRpUlzSpAZuSvzpyGJaZSdn5h3PlUi+5JOO3qkK77i+6vRLonb9m
	OBFbs+gtjLhXtFiyARrWnGkblPQsq554O8iRsJg5KkJY
X-Received: by 2002:a05:7022:b047:10b0:14a:8df8:56c5 with SMTP id a92af1059eb24-1b5fe846b10mr570674c88.26.1796772675934;
        Tue, 08 Dec 2026 15:31:15 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66d5c8sm1898030c88.8.2026.12.08.15.31.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:31:15 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-usb@vger.kernel.org
Cc: heikki.krogerus@linux.intel.com,
	gregkh@linuxfoundation.org,
	fanwu01@zju.edu.cn,
	huangwei@kylinos.cn,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/1] usb: typec: ucsi: acpi: fix use-after-free on remove
Date: Tue,  8 Dec 2026 20:31:09 -0300
Message-ID: <20261208233109.1134380-2-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208233109.1134380-1-ivanrwcm25@gmail.com>
References: <20261208233109.1134380-1-ivanrwcm25@gmail.com>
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

ucsi_acpi_remove() frees the UCSI instance before the ACPI notify
handler is gone, so a late notify uses freed memory. Removing the
handler first is not enough either: ucsi_unregister() waits for
command completions that only the handler signals.

Clear UCSI_ENABLE_NTFY_CONNECTOR_CHANGE before unregister.
ucsi_connector_change() then returns without touching the connector
array, and command completions still run. The handler is removed
after unregister, which flushes kacpi_notify_wq, and only then is
the instance destroyed. The mutex is not held across
ucsi_unregister(): that wait is fulfilled by the handler, so holding
the lock there deadlocks.

Fixes: f56de278e8ec ("usb: typec: ucsi: acpi: Move to the new API")
Cc: stable@vger.kernel.org
Reported-by: Fan Wu <fanwu01@zju.edu.cn>
Link: https://lore.kernel.org/all/20260718021142.3146566-1-fanwu01@zju.edu.cn/
Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
---
Changes in v3:
  - Drop the quiescing boolean. ucsi->ntfy is the gate.
  - Take the mutex with guard() / scoped_guard().
  - Cut the comments.

v2: <20260903232121.271776-1-ivanrwcm25@gmail.com>

 drivers/usb/typec/ucsi/ucsi_acpi.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index 9c14f93a9340..0b6602ce5aed 100644
--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/acpi.h>
 #include <linux/dmi.h>
+#include <linux/mutex.h>
 
 #include "ucsi.h"
 
@@ -24,6 +25,12 @@ struct ucsi_acpi {
 	bool check_bogus_event;
 	guid_t guid;
 	u64 cmd;
+	/*
+	 * Orders notify against clearing UCSI_ENABLE_NTFY_CONNECTOR_CHANGE.
+	 * Do not hold it across ucsi_unregister(): that waits for completions
+	 * this handler signals.
+	 */
+	struct mutex notify_lock;
 };
 
 static int ucsi_acpi_dsm(struct ucsi_acpi *ua, int func)
@@ -289,6 +296,8 @@ static void ucsi_acpi_notify(acpi_handle handle, u32 event, void *data)
 	u32 cci;
 	int ret;
 
+	guard(mutex)(&ua->notify_lock);
+
 	ret = ua->ucsi->ops->read_cci(ua->ucsi, &cci);
 	if (ret)
 		return;
@@ -328,6 +337,7 @@ static int ucsi_acpi_probe(struct platform_device *pdev)
 		return ret;
 
 	ua->dev = &pdev->dev;
+	mutex_init(&ua->notify_lock);
 
 	id = dmi_first_match(ucsi_acpi_quirks);
 	if (id)
@@ -366,11 +376,18 @@ static void ucsi_acpi_remove(struct platform_device *pdev)
 {
 	struct ucsi_acpi *ua = platform_get_drvdata(pdev);
 
-	ucsi_unregister(ua->ucsi);
-	ucsi_destroy(ua->ucsi);
+	/*
+	 * ucsi_connector_change() bails out without touching the connector
+	 * array when this bit is clear. Leave the handler installed so
+	 * command completions still reach ucsi_unregister().
+	 */
+	scoped_guard(mutex, &ua->notify_lock)
+		ua->ucsi->ntfy &= ~UCSI_ENABLE_NTFY_CONNECTOR_CHANGE;
 
+	ucsi_unregister(ua->ucsi);
 	acpi_remove_notify_handler(ACPI_HANDLE(&pdev->dev), ACPI_DEVICE_NOTIFY,
 				   ucsi_acpi_notify);
+	ucsi_destroy(ua->ucsi);
 }
 
 static int ucsi_acpi_suspend(struct device *dev)
-- 
2.43.0

