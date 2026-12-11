Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001634;
	b=pzC7ItcAuA2JN4TjJThyBZwWjuaqnBiooFfrUYrH9KRhI4vsWFd5PC4PFnnZERyayTIc
	 qTUZP1AaGIQXK4m+SjUCH+U1L4CQlDwijn1xbstuX2x0uLylpJElh5rEhPZN9skQPZh3+
	 vACQ+fUGe+RtrDg6fSBrgVXJCcB0fIKv2/xbr5dC3UHCfpcZa9AYt7rs0W2knth1+TOEm
	 +rL8leOVHOgB0pkgN6bJ5ROxymq5h8E1JLM2SMxGGo41bZjWOk/Js2ZGKk2PwAC5K7eOV
	 prv+y5OEH1+fAKZVZwm6StF0wowoKDheb7DjbRVb8EYzkyt0q9S6aJAn3jy8g3prWig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6MVV3DESvjG3c+KeFn5BYaGuYQbatEzxEB54xr8DrdE=;
	b=bwidwJFV4B87r8PmcBG73B7pInYF/QfoIuBRfTtYzqHSsl/oRmBTQvXawRt9+UkloMn8
	 GWs3I61kydIk42BJdsKZYjQMyRmv2a0jM74e/FTHq7G0/KZXqlYMoU7yTlCYa8ZBB4iO3
	 p467I0y4HmbfbHv7QkjMcqClpFAj4ruPjnq2DD262ylnzkwkU0My/8nG856ABGY+mHamX
	 Gsl3nFd+L91iKGl0FqYFCYLgaKjdrnPLtb/tD90P9iaJNcdDlWEZw63+W6pOds/x8Zv2v
	 4FhfxpQAdH/u+E4Ny5DoUqGtsWCIyAA59Dwo4xLi8pLLbXe8agtrReXQWF7UE7YVEFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IrUvzCPV;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDDC606A684
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CDDC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IrUvzCPV
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-170135e43c7so2412385c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001633; x=1797606433; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6MVV3DESvjG3c+KeFn5BYaGuYQbatEzxEB54xr8DrdE=;
        b=IrUvzCPVYHl2b6mmUKcs0SQCGmO5HuUNviu7Dxf3g7Wm8SLqQYf/HMpeqegVT1jnQU
         62/UhIhyd5dsCNxL/hWYoN4BFmBd6/EzAGmx+G21veZw7jqWKt95kH2JgpOsiDdWtusT
         i1WBaQLLfhC4jwTOLVL89eSHrE1CxQqqysMMGRH4ClkmQS4ca6XQRfIMcOK0rwHBggxF
         XAtqB19hF01pSduXQIc8wqiYGZz8ejSwwgL4uE7aZSno2TRbZsHjYrYD6l4E9m1UGPxw
         vdGIeYwJYVI5mtzU+3Pr+wWu2msDUp1MmEMu/utGPRMAf5Dae2Gj2mxLtlQRF69xWyJq
         dWrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001633; x=1797606433;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6MVV3DESvjG3c+KeFn5BYaGuYQbatEzxEB54xr8DrdE=;
        b=KIxEODUqeCR8RK3k9CqOauwsxQVOwOU808jAY2wrCgSHNMXoBswY1H6IeI9kWmgugk
         1bYM14O1tLz8vgqQcK/j0FWVO56RyFzLjexWpIslUrmUsibpjUNkwFvJb1ADnAcfKhWx
         QkHujFlsQfUSeHGiEtZYLqPqzG1r0Mw17ub5qZzA0v4uu9O6d1wUWArXs9Ckc7srGR34
         mu07tq32DOijEEx0xqLf4pXNiymYLD+Wqs2c9wryvoojqkWWNFs9fyBoTykpsX7Y4NBo
         Pe4/scmK61Ivsxr/ebcpW7U3gKNiPePGhAAmM5g8WTSyjL9dULUa5GFmCFGba3SDiGw1
         lL0Q==
X-Forwarded-Encrypted: i=1; AL+hErGHwJi0tEzB6w4i3rtGY5bzfI8xq2VF5uFDWJmwS0OX46CBAQfgGz0hlJdS0s5SGe9pDwamtQT+fcCoAVY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cYm6O8zOwWqKLZxJ4/iWJHqv89KAELUa9uZiuKJKn1DqYVc5A
	lbcz4tUe8la6q9kdi8FZvKjeicvts3qTt+W+IBwGnS+PFkyFCAMG0VXh
X-Gm-Gg: AZFdTZcqM28izBThqGuI8lZ37vXqFnfKuBIbqQf55anUcxIwb0DomEbKRpXOPycSNvP
	pMjYGHZWovTokIaUMZaT0mJWZZ0vGDwtFLayhlykhdL/LTiGdg4ykIZFfiyRq6poKNOmOjVlUZV
	0MziViEbyrfldayP6SIBpMFW561/eU35ejSkU40JfpxqqPcOxI15eAnlytvAZeB57xJPDNAFWYP
	ofq6i4n8CLgChKgxMbrnLVMND4fJ+T6IJTgVkqpe172p4mB0r6BzMoA2gcEVC4hymbR4gDiRSzB
	KjYyWHVUCSeRYE4rx5HwMcf6xqDq/W13Y3YnS9SmWuOS1bbBz1jzQ/rZ4jFxrqG+spg/fVfHQQS
	TJL4RsaM1XaKjDBk9zKTTA1UFWk/+gnlH4rqKsXGaHsPA+h7nDZia+1fhwjjY5zMEldkkxN58ML
	nrtko8xr2x1JJ99MsKuWyEyW49ey7ZfxpBFN/9z0JUMXaKlbSc32uwZyb1EcufAQ+Sa+UCngUtD
	VdlYfLZIyKhE03csDmeuOsPl9Hg8pbdX5R+p1gzssCQkADqMX2C+CT55UhCxCAdE2excjfTG1wl
	PJ+BkXX56qvbi7ENT9l5H7s=
X-Received: by 2002:a05:701a:cbdf:20b0:1b6:1ed4:a11 with SMTP id a92af1059eb24-1b61ed40b0emr70463c88.28.1797001633191;
        Fri, 11 Dec 2026 07:07:13 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941205sm6821264c88.1.2026.12.11.07.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:07:12 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-usb@vger.kernel.org
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Huang Wei <huangwei@kylinos.cn>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v5 1/1] usb: typec: ucsi: acpi: fix use-after-free on remove
Date: Fri, 11 Dec 2026 12:07:05 -0300
Message-ID: <20261211150705.2915536-2-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211150705.2915536-1-ivanrwcm25@gmail.com>
References: <20261209021812.1453332-1-ivanrwcm25@gmail.com>
 <20261211150705.2915536-1-ivanrwcm25@gmail.com>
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
handler first does not work: ucsi_unregister() waits for command
completions that only the handler signals.

ucsi->ntfy cannot gate that. ucsi_unregister() waits for ucsi_init()
via cancel_delayed_work_sync(), and ucsi_init() assigns ucsi->ntfy
before the wait returns, so a cleared connector-change bit comes
back. quiescing is private to this driver. init does not write it.

remove() sets the flag under notify_lock and drops the lock before
ucsi_unregister(). The handler stays up: completions still run, and
the connector number is masked off so ucsi_connector_change() is not
reached. The handler is removed next, which flushes kacpi_notify_wq,
and only then is the instance destroyed.

notify_lock publishes the flag to a handler already running. Holding
it across ucsi_unregister() deadlocks: that wait is completed by the
handler.

Fixes: 8243edf44152 ("usb: typec: ucsi: Add ACPI driver")
Cc: stable@vger.kernel.org
Reported-by: Fan Wu <fanwu01@zju.edu.cn>
Link: https://lore.kernel.org/all/20260718021142.3146566-1-fanwu01@zju.edu.cn/
Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
---
Changes in v5:
  - Correct the Fixes: tag. 8243edf44152 introduced the remove order.
    f56de278e8ec kept it.

v4: https://lore.kernel.org/linux-usb/20261209014542.1358377-1-ivanrwcm25@gmail.com/

 drivers/usb/typec/ucsi/ucsi_acpi.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index 9c14f93a9340..9529613d1389 100644
--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/acpi.h>
 #include <linux/dmi.h>
+#include <linux/mutex.h>
 
 #include "ucsi.h"
 
@@ -24,6 +25,14 @@ struct ucsi_acpi {
 	bool check_bogus_event;
 	guid_t guid;
 	u64 cmd;
+	/*
+	 * notify_lock publishes @quiescing to a handler already in progress.
+	 * Do not hold it across ucsi_unregister(): that waits for completions
+	 * this handler signals. @quiescing itself has to stay set afterwards:
+	 * ucsi_init() assigns ucsi->ntfy while that wait runs.
+	 */
+	struct mutex notify_lock;
+	bool quiescing;
 };
 
 static int ucsi_acpi_dsm(struct ucsi_acpi *ua, int func)
@@ -289,10 +298,20 @@ static void ucsi_acpi_notify(acpi_handle handle, u32 event, void *data)
 	u32 cci;
 	int ret;
 
+	guard(mutex)(&ua->notify_lock);
+
 	ret = ua->ucsi->ops->read_cci(ua->ucsi, &cci);
 	if (ret)
 		return;
 
+	/*
+	 * Keep command completions. Drop the connector number so
+	 * ucsi_connector_change() is not reached.
+	 */
+	if (ua->quiescing)
+		cci &= UCSI_CCI_BUSY | UCSI_CCI_ACK_COMPLETE |
+		       UCSI_CCI_COMMAND_COMPLETE;
+
 	ucsi_notify_common(ua->ucsi, cci);
 }
 
@@ -328,6 +347,7 @@ static int ucsi_acpi_probe(struct platform_device *pdev)
 		return ret;
 
 	ua->dev = &pdev->dev;
+	mutex_init(&ua->notify_lock);
 
 	id = dmi_first_match(ucsi_acpi_quirks);
 	if (id)
@@ -366,11 +386,14 @@ static void ucsi_acpi_remove(struct platform_device *pdev)
 {
 	struct ucsi_acpi *ua = platform_get_drvdata(pdev);
 
-	ucsi_unregister(ua->ucsi);
-	ucsi_destroy(ua->ucsi);
+	/* Leave the handler installed: unregister waits for its completions. */
+	scoped_guard(mutex, &ua->notify_lock)
+		ua->quiescing = true;
 
+	ucsi_unregister(ua->ucsi);
 	acpi_remove_notify_handler(ACPI_HANDLE(&pdev->dev), ACPI_DEVICE_NOTIFY,
 				   ucsi_acpi_notify);
+	ucsi_destroy(ua->ucsi);
 }
 
 static int ucsi_acpi_suspend(struct device *dev)
-- 
2.43.0

