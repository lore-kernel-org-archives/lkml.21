Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354464;
	b=XVRF23uHR4vPAr6sZg7a94bXLRt/FsokQRchQ/2nV9dAtelzVm/JHBiMueHh1Mm8tzMR
	 Q1BRyfYhs/A4L436mXlqxsXUDY2/hPrfUup3Uihx3BFSvAlFbNyHc9RiTvrZv/EfdBBv0
	 nMKpPMql5gtrSUh6ZEf5w029P2YJPIkLjiaOqw8zXzfGt1+xCrgqaBQaxgxxaw7ESYpFq
	 73/b2MUwtAOhAwi60SDjIn6zrlmuzrVevfvu3Tyx3mG2GPeCqcnG4isWSJueuJFpinSLK
	 RbFt2InttCjpXEKwYSsRjJCQejzR+MWS1tFJSX1SGx7DPKYbbpWF0THAWXrgUR84drA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=U1mTYeRgUIXH04iV1ICOwP9RAsqZPEkG7zbbAutmVbs=;
	b=e0xcCWTCTySHSE1mIQkvoBXGWsoLgUGd0Yc3GmguwGFc1wWkxvUmdU9uoG5RDero5tB0
	 76h9fdX62iHOmjR+ZnrpFYXak4UlmduazB5NwzVWwad4cSTi2c86HuJ6s9jhNZzrJe+S0
	 8IJrY5l3wZ9kC3yPFgpFJXeeQ00jNPXiGnW9j1ykDJo7njY+gDDd4cpe3OP6qNp2ZrQjH
	 v4h10AgQJb4NJP6dVsTLvYiayjxEYUhOU+g+1yn3iUGaBfmZfhnB9zmXB+f5moWhBNBJC
	 yjzkmDinjlDdI9/oqkm6wJ5cenu6I8w8NfnaSfIiPcVUq4HvZr+IEqrOFFQYtFNjswg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--asemjonovs.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PkvPrXim;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA5E606A32D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBA5E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--asemjonovs.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PkvPrXim
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-86452e0ce56so1085003a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797354463; x=1797959263; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U1mTYeRgUIXH04iV1ICOwP9RAsqZPEkG7zbbAutmVbs=;
        b=PkvPrXimb/CYkZxDEBCBQ4JjMmWYPXZT5P4BUyHVxhPI0SDgR8ouJa4EoHYXBX4z9R
         s9IV4Fc69w6bdXyGylBFFeBNWOoSKOtAhNRK3QPOaVE0qntiRy+8n+YtNOdgQ4a84ifT
         NLToHb8zZYC5FGMrjRkfZELWw6UcYIHwZgUvz4UMLmn9lnUrE1/UzSBNoco0fJvAahYE
         sdNHri+BQ0MwuAU+R+aY8stXq9qvEJGtt4F6cRy3u09yqI8u5THtlFqTNlg/KPdRNwt5
         Rm1KvYnNT9cl1MsmAaWlUKSNyFy2OSIT1JS7Gh8hnnflYN2tEwG7MLvQUbII1OTNTsU/
         SiTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354463; x=1797959263;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U1mTYeRgUIXH04iV1ICOwP9RAsqZPEkG7zbbAutmVbs=;
        b=pH9ciXmzSNM8OWzKdWkbqWDq+XFO1pvw2ohPmF/5EBOD+aV36v3bEwH6egUwVWWLnu
         IX/lrdLNIg8H1ZMhQDlDjekXyvjHmJL775qYaEkMg1jtn0ppujf4UH9u8ibLXJfiVTyA
         p0kq5A1UM+liiN5qgfWCMBea8UYA5vekIhfNzYqnzNn5GEbz0N0Y7lt3xgwKB1WYZxQS
         d7fLkYl4JJjGCQMyyEq+dnUNvqh40k3RoNgzRC1qwe65KnoMYUQZVkgovES+LzhcxA/S
         mekWrLXNJCwajAmcJhJvPMRMVqe9KZneBBVOyc/FDhATDa3lXIu1x3m/nlgFcoRFtzfN
         GSKg==
X-Forwarded-Encrypted: i=1; AL+hErHAL9mLVm8Z+ZYnJCAwOBkzALIFSyg4x/fMdYQCm8joUcC78Z9UyjhG+Oh2j++i875mrdVoYXsWnTK7mcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYdzLrYPPJJXq/7EhhJgziE4HhXHcok2z99sQd51zchFf6qHrw
	HRt/q1M1MNw2Gk7w0HgZ/1khuH9g3Xj74FS3Hgx/v4NF/tNo+gu3S1MKfekYsc30RfQBEjNusfC
	6WwWiq51cb8msNwHDUDXd3w==
X-Received: from iohk18-n2.prod.google.com ([2002:a05:6602:a612:20b0:9eb:4f60:764b])
 (user=asemjonovs job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:2087:b0:71b:815c:f8c2 with SMTP id 006d021491bc7-71c625060cemr8850596eaf.89.1797354462673;
 Tue, 15 Dec 2026 09:07:42 -0800 (PST)
Date: Tue, 15 Dec 2026 10:07:30 -0700
In-Reply-To: <20261215170731.1515649-1-asemjonovs@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215170731.1515649-1-asemjonovs@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215170731.1515649-3-asemjonovs@google.com>
Subject: [PATCH 2/3] platform/chrome: cros_ec_lpc: Drain ACPI EC work on S0ix resume
From: Al Semjonovs <asemjonovs@google.com>
To: rafael@kernel.org, lenb@kernel.org, bleung@chromium.org, 
	tzungbi@kernel.org
Cc: groeck@chromium.org, linux-acpi@vger.kernel.org, 
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Al Semjonovs <asemjonovs@google.com>
Content-Type: text/plain; charset="UTF-8"

On x86 ChromeOS platforms, the EC masks LPC_HOST_EVENT_SCI during S0ix
and only restores it when cros_ec_lpc_complete() sends
HOST_SLEEP_EVENT_S0IX_RESUME at the end of dpm_complete(). Because
acpi_s2idle_restore() has already run earlier in the resume path, any
EC-backed ACPI wake events (such as _Q1D for tablet mode or _Q02 for lid
open) are dispatched asynchronously to ec_wq/ec_query_wq/kacpi_notify_wq
with no subsequent flush before userspace is thawed.

As a result, userspace powerd can read sysfs wakeup_source event counts
before the corresponding ACPI Notify() handler calls
acpi_pm_wakeup_event(), misclassifying user-triggered wakes as dark
resumes.

Mirror acpi_s2idle_restore() in cros_ec_lpc_complete() on non-firmware-
assisted (!pm_suspend_via_firmware()) resume immediately after
cros_ec_resume_complete() unmasks EC SCIs.

Signed-off-by: Al Semjonovs <asemjonovs@google.com>
---
 drivers/platform/chrome/cros_ec_lpc.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/platform/chrome/cros_ec_lpc.c b/drivers/platform/chrome/cros_ec_lpc.c
index c784119ab5dc0..73649069edc0f 100644
--- a/drivers/platform/chrome/cros_ec_lpc.c
+++ b/drivers/platform/chrome/cros_ec_lpc.c
@@ -744,7 +744,13 @@ static int cros_ec_lpc_prepare(struct device *dev)
 static void cros_ec_lpc_complete(struct device *dev)
 {
 	struct cros_ec_device *ec_dev = dev_get_drvdata(dev);
+
 	cros_ec_resume_complete(ec_dev);
+	if (!pm_suspend_via_firmware()) {
+		acpi_os_wait_events_complete();
+		acpi_ec_drain_work();
+		acpi_os_wait_events_complete();
+	}
 }
 
 static int cros_ec_lpc_suspend_late(struct device *dev)
-- 
2.56.1.987.g2ec0ab4260-goog

