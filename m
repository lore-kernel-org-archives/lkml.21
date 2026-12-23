Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996734;
	b=y7a5FWi28ab+dOIK9G3fiG07snG+u/NNWBs2ZtnUEF3aN+YAJu8FyCp41UkL/HIVMT0Z
	 v0o0+25O0z5FVsPc9qK5d5izuU0EG+YwuXNU8Zi21+yOG1MINWUsmLlkGz/Y9Q91bWhkC
	 zej82yOYH3AW/ELD9r9BJXGEpLzjMHcztQIlz+tg4fthMeo1PpYeYOoVEVWCu8Du1T1Lk
	 sLMKzgewkHk2rGMhAdXfFEcIvc6mIjrqT2Ww3vLWz3e3cSGxOtP3a/bM0Z5pLAmGRO+AH
	 W5XATI+vxHKhfAA2qWaGtg9PIBTFXX7g4IHnjxwmXCCToglO2vUuwITZPJEooCaefow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=j5KxPpP5Y1lBjNJLQtZafQh0D2yEIPUMEQCZgiB5S7Y=;
	b=ybXcuBqI42XbsjWa7ZgYqeO1gRmvTsULnk/bk+rEIDZU9ImXtwOHC+Sk7L7yoUR6nmd8
	 a+jZyYPFyFZpxHwODBtQvGjpPE2RO0xl4PwPBCnDEGEiYQFZ08xHzNAYA9SuXYd1dHi/w
	 ZxBE7cIasZaRpienTn3dMy6JLDn5F27DWDErZ2URhehBqC+QaW/CkqUhfqlTCGpInlABy
	 S+tnQmkCh2PlAIuFKP7vS1DQYaUaXt9fwGOuUBlY/CNnKaYSWej/zwF4AwcD9xPRukZfS
	 083QkVbWwumV0CJUhWQs8g6rR0LBY3rOrsdFfn/VFTF0vKOIDdAytF/WJnd5ZZFo2EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uSnl0rdT;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D54606A6B6
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40D54606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uSnl0rdT
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86649c36fa0so1332768a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996733; x=1798601533; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j5KxPpP5Y1lBjNJLQtZafQh0D2yEIPUMEQCZgiB5S7Y=;
        b=uSnl0rdTiiGSFFit67SpLiegZdzRQtTqUtdqOc4RF2iaSAw87dDWq8JThDWx8+YXKg
         8jGVqofKVvRD+mw/BIdSi5Z3dziK4CCX+LYZIjWwNh/BSdVNgJMNQSN2y+8tODP/wG9E
         P7wQ0CGOml/U1FWjACwCPJQcwTStgfOZUKq8uUXWGaNtuCN85bZ1JpGtH8/CaKGy7WNt
         umWeL8q4d6mTJ+fW+FfGGL+jF891Y/ZFtjTyO8ilDqFHe967kc1LcqjETv/eqz9/CsWb
         hOGuDRZux2AhALhLYjPbQubnymhBwXLFt7+2UI0y3CBDcMZSK21/WoWbQihNqlB6dd3M
         d5bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996733; x=1798601533;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j5KxPpP5Y1lBjNJLQtZafQh0D2yEIPUMEQCZgiB5S7Y=;
        b=QIdb4bxl4yByCKR/IJ3PcadQpv95Ug9u/huOczmlN5lr8rflBEl+WHvJfVvMzYOvOD
         XCDi3AG7xNMBrnuUMkUBNrlYWFAJgna4xSXU9LU8hq2l/Q+VguehO+FAREEtLgNH7Npo
         Te5Crxsz+8SJZJ0fyWaAOz8+vu6cWo9acmYg/i61coJBYCu1brhOOL5xKMloaOk5jkhh
         LJznBvzv+JQU92bfoWkSUfD5hwKYEe/OXdbVBKGAMQb7YOGFjZMhyBfD6oDE4n46nfZV
         aIbaDBNXs2h3ZhegSua0zobNt5+yLrWTq1HVklNLtz5fkA+lZgQtsEWTsICqKGGr/vNj
         bNJQ==
X-Forwarded-Encrypted: i=1; AL+hErH3Dvn3/0DDeO5SkjUzTbSq8zH+idPq5b8OL+oXH5gbianfPOXex6VyHiYHlp3iHNE1x/YgSYDY60JhBXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBibga3MN97d8R2kzCQiowcnRFTJl6q5W6oaiAa+Ri8CM2UjDX
	zSDS1oW18mAXHjz1dQ2W0c8vUZgOj8VBJqD620J4cUWrlz8pFp5Pougt
X-Gm-Gg: AZFdTZdJrIx8CepT331Stw2/cuuO+2MyKE3+xPYwnvDf5kbYBDIYAee/LNWNPZSLRo/
	Drv3KoFv95DvbpmYC4hHoY5yAN07JB0IQGp4ZZe2IX26nDRgeRx+RJRONQpvSff8SnXNuNyyjv8
	DhIk0e2+Z6dvqEh3JgwJ1xOcbo6S3J4m8XFhYnlAb5yD1zClSDSNsfq4smRupgodZ8LIkesMFml
	z0dF9SEdHZBQRvgx/RNNSgtBoOhNxl2e+SVaPLWwAxNVZIpvyV95Y55p2nzJZokHF/E9ahNW0ii
	8KtK8o3bgiNNJWcX/6dWAohCIpjvfD9INd4NZy+0jLlcmVv1W6GA7SKKM0fRBj9Zv+dN0az30qU
	YBscmL2fC9yvT1m6FsJZgNX1tSrZaucnQK8K9YkdgjFYpNmQPiuhiRh/gUWu20mtw8QyhWtN7BX
	45N8WuNs0Mh18MLMpIddB9H9v4VN9SfGJ/OjKvCu9BAcuFF8veO0TeLO0JbXdDJftry6Y7Zf6qy
	ycIiOu/rDQbZAeyxOmQiYz+DenevGwI/0N1Z8MOwOWsts0LIIiJ2HkE+Davvoil6h8JIX+rWgO2
	Z3QGrsM08R08IvxPpPsDYEXfSMbQF5zY6DO28MVC146QqemQ1Hm7wrZoaj3ieQT/AAnagBwHy2u
	GSypHoGSqBxYrj7fFkgkTSkAlsIlIfEBWR+O28pzio95fCDZWGCT08zffzBeSussDpe44Ptx65I
	W/TR0jy+hzFs3YKX8yoy8Juzljz+fBRQzuQWbChRzkdcqdM+rYfi9bv9awsqwZubzCCIArCVfWJ
	h1m
X-Received: by 2002:a05:6830:6414:b0:864:5334:70e6 with SMTP id 46e09a7af769-8667aee66dfmr3977715a34.0.1797996733244;
        Tue, 22 Dec 2026 19:32:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:45 -0700
Subject: [PATCH v19 03/26] serial: 8250_of: defer clock rate updates and
 refresh on resume
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-3-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Console setup and serial configuration paths can change clocks while
holding the tty port mutex. Calling serial8250_update_uartclk()
directly from the clock notifier takes the tty port mutex under the
clock prepare lock, creating an ABBA deadlock.

Defer POST_RATE_CHANGE handling to freezable work that reads the
current clock rate, and drain that work after unregistering the
notifier on removal. Refresh uartclk explicitly during resume before
serial8250_resume_port() restores the divisor, since the notifier
worker may still be frozen after a clock change during sleep.

Fixes: 32f6ec282fb0 ("serial: 8250_of: Add clock_notifier")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_of.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_of.c b/drivers/tty/serial/8250/8250_of.c
index 9d92668d7772..bcf42e391ef0 100644
--- a/drivers/tty/serial/8250/8250_of.c
+++ b/drivers/tty/serial/8250/8250_of.c
@@ -21,6 +21,7 @@
 #include <linux/clk.h>
 #include <linux/reset.h>
 #include <linux/notifier.h>
+#include <linux/workqueue.h>
 
 #include "8250.h"
 
@@ -31,6 +32,7 @@ struct of_serial_info {
 	int type;
 	struct uart_8250_port *uport;
 	struct notifier_block clk_notifier;
+	struct work_struct clk_work;
 };
 
 /* Nuvoton NPCM timeout register */
@@ -68,14 +70,21 @@ static inline struct of_serial_info *clk_nb_to_info(struct notifier_block *nb)
 	return container_of(nb, struct of_serial_info, clk_notifier);
 }
 
+static void of_serial_clk_work(struct work_struct *work)
+{
+	struct of_serial_info *info = container_of(work, struct of_serial_info, clk_work);
+
+	serial8250_update_uartclk(&info->uport->port, clk_get_rate(info->clk));
+}
+
 static int of_platform_serial_clk_notifier_cb(struct notifier_block *nb, unsigned long event,
 					      void *data)
 {
 	struct of_serial_info *info = clk_nb_to_info(nb);
-	struct clk_notifier_data *ndata = data;
 
 	if (event == POST_RATE_CHANGE) {
-		serial8250_update_uartclk(&info->uport->port, ndata->new_rate);
+		/* Console setup can change clocks while a tty mutex is held. */
+		queue_work(system_freezable_wq, &info->clk_work);
 		return NOTIFY_OK;
 	}
 
@@ -312,6 +321,7 @@ static int of_platform_serial_probe(struct platform_device *ofdev)
 	platform_set_drvdata(ofdev, info);
 
 	if (info->clk) {
+		INIT_WORK(&info->clk_work, of_serial_clk_work);
 		info->clk_notifier.notifier_call = of_platform_serial_clk_notifier_cb;
 		ret = clk_notifier_register(info->clk, &info->clk_notifier);
 		if (ret) {
@@ -338,8 +348,10 @@ static void of_platform_serial_remove(struct platform_device *ofdev)
 {
 	struct of_serial_info *info = platform_get_drvdata(ofdev);
 
-	if (info->clk)
+	if (info->clk) {
 		clk_notifier_unregister(info->clk, &info->clk_notifier);
+		cancel_work_sync(&info->clk_work);
+	}
 
 	serial8250_unregister_port(info->uport);
 
@@ -378,6 +390,10 @@ static int of_serial_resume(struct device *dev)
 		clk_prepare_enable(info->clk);
 	}
 
+	/* Notifier work is frozen and a wakeup port may still be live. */
+	if (info->clk)
+		serial8250_update_uartclk(port, clk_get_rate(info->clk));
+
 	serial8250_resume_port(port8250);
 
 	return 0;

-- 
2.53.0

