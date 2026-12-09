Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780750;
	b=rdt8bF3BUT0Ifb6I50/rh/vKFBnJ+dIN2tPmyvt3gEGj71shqBjT8931+IBFbDTBmFt0
	 XtYRVH9oXy6YOftx2HbCepv2ME8qCT2frxQP0ZlQDnQKJaVBJDM4CYXFoYibqP+4H+Pw4
	 QkDoVkeIFrfD/rlAxCALAngi8p3Q502fcOqxgeoD1AOhvxUljJsAJOgPAObFEmGAVx5bX
	 WnNrov3iiq+0SVPC5hXMXdnUcaZbS6NnXVHjPK1kHJQtAWC0rssskri/LQP58xhwmHZIB
	 6ofvT4ZBdcHAiGGktAT10goY/0UvTlsIfI2i1l0UcWEdFKvqEdHAr1Tgvvv11LHczMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9oNTgvN+608Ft5y4Ik3KT3629sr6uoJKS5sJoYVK2GE=;
	b=GvJbsknLz94VnFCwXZPrRBs6czP1G11og7+OTcx1lK2oeEBTZ4Xng11OwTmll80lQv+F
	 b6vfV1Ie6PHNkZa1PaUdL6gHYBNmYPuARbwLt5Pi4+9XKdBWdOJXqKhy4noAywjGfP8fB
	 8e9pahVyZQNFXmrItDZbkBhm827CZbkpZA9bLXSB9LT/32QxUu0cP9tMNjxtPrJJMfzuj
	 X2xT5pejgXGdxvrDdFJwHx1S8YJUe+wp84vP1U4Hz7ICcRGlavPdOKqNs9e01bO+85wJC
	 XiMLR3N/7gzjblu21b6hLbj/qZDdCW4duAehjDqVL6e2Pa7IMA7aDtFy3MbGDxnnSxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjkzVGn6;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F997606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F997606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjkzVGn6
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ffcf1681so191720c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:45:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796780749; x=1797385549; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9oNTgvN+608Ft5y4Ik3KT3629sr6uoJKS5sJoYVK2GE=;
        b=jjkzVGn6mX96KfW0qjot7lcLKkQuqi439RN1zsR06oOVklUTc491TqP+GHn2UJb4uY
         yq9ItiVXjqin7bQJjvz7qwmnnHh7BBgMvgo4DCN4FT4VhLmuZMTjAzYr7/yhmKk43fmn
         0/HB91WTHlR3fFY27FpUOD0XgpdLSP1JzPT4RkbnUhcnF0kgmCYCcm7Fpk45tQB2addY
         Rfo049djBEcQWiPqkgeaW04jXNk4Gll7Y55HWry3PI7IfuxfttKOTez1ukGIqUn2nExV
         Jbnv7fyQ2M/SthbuPkn3zicu7GRseCFkj4RqbURLf3YpQllvIJqo7KBparZXziF9IHok
         xL0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796780749; x=1797385549;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9oNTgvN+608Ft5y4Ik3KT3629sr6uoJKS5sJoYVK2GE=;
        b=k5ea6sNFyNYHecqEbVeAvN/XwsKfk0lSgUZx8rCBPfVzDx7Mi59oQqBTZbSjQAs62F
         q9F0+jPPxhHz/nRYSQFHoEEVJSVzBgkshAmlmr+YrnqmOK6T72qTw7cqvI6cvef3S/mY
         yaA9lGu97EHEN7Shpakfshmwrl1nfRteB6W0rrLPrQ4sg/r/Ua/3cAiXv0J/fDyHdzOx
         4xHztBaPlNDUqnXlnzaDBlEY04LW0Wt/VxtPhLnKJXPyHhXObWRtx73ea4scHrYvZo4Z
         zS89uCp52x77m6Y2l7vE4d+AVWhsCFJ5+dhInOs1lU7t7C5ypEhRy2kYVAYz2uiE3b9v
         nYng==
X-Forwarded-Encrypted: i=1; AL+hErEBhUuaBG4YpAUtNjIXTSPyfvukSnmf05NytEIjMNM8g23WeKVhSM0s4S++Urewd2x9eQMIKxkaMJH3HtQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LikksUt2jqNlnIPFiQ3T5yvAgKE2m7+/qWdbgPUNh5Hqf/rlL
	TEHQ49ZAx6NkQO6xnGTVQeQQk/cmsYsr4EflgOuyTT/SkR9NatSEMeZF
X-Gm-Gg: AZFdTZfuOEx3d96YV0kTuFaH3sC0HtZ9aX4JgcRrE+oXR/nSUuzoGaT0dGgNJnjcZuv
	UqEvIDnJN2g47fEdjtDPpXZNebjRKGrHnr00iViv2uhsX65fEamAB4wh4yXFaZjbe9LdVgd9jHv
	qoY/axRUkPKAyPSOGb0F9EsFYmaxLngCkEOsWOiBRawLYESgE0r82QYMy0560B3Lk6160HYLTqJ
	0xOcBFzmVOPJthGrt19uA4W/FFXesV1pmbt+IcNu6nNGFBkyGppN/HtqfzCuT9Ht/K+5AkmgDtL
	bgGRynTRp47znOmH65S9miq8ywvK2ua6pO7l8uqolPqo97is1BFNz4IplQvPqcf7eG2pmGzCQbN
	2HpYghodb4ZPLoQkzHaU1trPJAWa7GjzVwDic0YTeEiUUIvOO4nxhElAMV1l/qvvnrMfNPOwXlW
	ULOh6KeiJAMjPczFwByJPn7gNDNCJZHZMwR66d09FPFZ7NjbLhB29XA6pLDCk/AUvjci2ygebT0
	TV8amxRFl0c/+as8mn1weYi2MqS6t42YER1DgO7ElhhzryA/scHk0bdjh/AoVrzoVIwJb1OShCq
	tYOBPu5Lmiz6sMT2sMgLngc=
X-Received: by 2002:a05:701b:4516:20b0:1b2:4c54:d976 with SMTP id a92af1059eb24-1b5fe8791bdmr826431c88.31.1796780749265;
        Tue, 08 Dec 2026 17:45:49 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm3338429c88.10.2026.12.08.17.45.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:45:48 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-usb@vger.kernel.org
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Huang Wei <huangwei@kylinos.cn>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 1/1] usb: typec: ucsi: acpi: fix use-after-free on remove
Date: Tue,  8 Dec 2026 22:45:42 -0300
Message-ID: <20261209014542.1358377-2-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209014542.1358377-1-ivanrwcm25@gmail.com>
References: <20261209014542.1358377-1-ivanrwcm25@gmail.com>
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

Fixes: f56de278e8ec ("usb: typec: ucsi: acpi: Move to the new API")
Cc: stable@vger.kernel.org
Reported-by: Fan Wu <fanwu01@zju.edu.cn>
Link: https://lore.kernel.org/all/20260718021142.3146566-1-fanwu01@zju.edu.cn/
Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
---
Changes in v4:
  - Gate on quiescing. ucsi_init() restores ucsi->ntfy (v3).
  - Do not write ucsi->ntfy from the ACPI driver.

v3: https://lore.kernel.org/linux-usb/20261208233109.1134380-1-ivanrwcm25@gmail.com/
v2: https://lore.kernel.org/linux-usb/20260903232121.271776-1-ivanrwcm25@gmail.com/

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
