Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577651;
	b=iUO0nsDvqM8j29L/hTNN5j5pV0Tl/7RoICK5fwHto4PIB6+O3P3z5OAKduUbU7faBJZL
	 UjK7gaUfo2WSumYmAMWW8bGZd0UHM6s4zGkEvRXunXmzFM3AV+In4RKU3OUZ7izsINzXO
	 gAiOE5Qme7Ius2+KvOycSdOqd1vjLxFLT9vCVnPiCT0BAUGFloLBevIjxxMGRkTsHhV5b
	 Ud29PLpyi6O90ZjlVRr36CrS4wCqhR2HDYTx+WijDEzYRQ0sxTOggHLmTlTGg4inDHF7t
	 frZIoPxbp6MgXBe6A4h7GNPU8O40+eK8BR4O74fH/4W8aa5lbLXiiZeHk2y7/EiJQgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NGDOq8wT3DCMluZn/uuW/BqEOFWSzBxce1WhbE8XF3Q=;
	b=ZW7CG6E4s1e0e32W1O2QFP4seTWCVAfYMNOHVOdmWaeRAVH+iAIiVA3+vQuY05BUuOo4
	 8OXGYNg1kuBjvfUW2M5wDtTf5j5vXHOPaY8U4BCp+/j2M0RjI8Wf4cidmrQiyOYuw0Y+1
	 j7J5hTQ90LYSXgzUnolLk4jZwz1mU1nc+Zh4nR7xuop8OCS9oglZaQfwkHxHFWydH30LU
	 4YznPouzM13tbZGDGQYvS+2ibEmAxAoPV0lJUSjgA6e01/AbU4dzTbyWFWty4X6X4Hb4B
	 XgCb3XDkxX31H4pdG+fJ4Kwrwejxu9eb/gmP+HnyYQiFtVVechYlgmNjk/91x8tWIKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RsNN1CCT;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00FF4606A334
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00FF4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RsNN1CCT
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so5249421c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:20:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577650; x=1797182450; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NGDOq8wT3DCMluZn/uuW/BqEOFWSzBxce1WhbE8XF3Q=;
        b=RsNN1CCTGLlS1WMXuR0DeWUFtRiAjfy/OUwMOesgKRtAOFrsoH16HHSwTtOhCwkGhe
         vh4Zeq5XzIktDdYg2kbR2AC68umxdwVjCML48Bf7JmHbWHFWC8rL7Av/uSvoHCYqK+eB
         0d9xpUZ6zMAs2kX64vp4uWcJOoekNh/rOxiNwTi7DMwKq061wXbt0EKbf6YEbEyfgcOK
         B2Tvf+t8xOg5ZiJXUB7dg+MD79a8bfLfEb9cdE8buDuoS9XkmgpAwNev53tFIdARuwE9
         Tn8nB2se6nEFqESLN6nwJA/DtvEBOuTy1p9mQVGMCnZPxJIkqneUdunISTZtf7Ytic7z
         vYcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577650; x=1797182450;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NGDOq8wT3DCMluZn/uuW/BqEOFWSzBxce1WhbE8XF3Q=;
        b=bp08KztZL2MKkkkeK82u3xtedjQkzQ6xC4H3/CkT7w3upHUhSXqbtyA6Jh2lR1YMmH
         j5Qm4qMpwT+WkwKo8BtprK0tHf60oyqQDeLB7kDSLvHPMsL4/WFp/0B55OczPwA7B3cI
         yP1V2jxIRdIH9xjbcVwfDWucxGgLxwNCYmyzu5Egp0D68OdlB10UvBm1uG8VFiBN2s5n
         kFTwryJcSYkyQ3AFE+P1+kVht4Udnbl9tX3sEHhkk1sVacZpYCiLMGuIrluDf7MpVHXR
         QdEbCl0EKH1crROUFG0ohH3oqN3IYNfCFn8v7AyyPx/fSNIhRZFFXF1hIQQXGxepG6DL
         78EA==
X-Forwarded-Encrypted: i=1; AL+hErE02VuNPMx/T2goxex2e105K+IQpV/g5+R9mIxlkFAerLdzRHbW5UQT5+MtnpOzzgy5mydN0AjGXncjfHE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6bht0mWnerrxSrtRv/FmgtlE4oRHh+PW6K75CAC0qIxyUUp8q
	QRLyAPvASgGc42wccazhdNoSlwityQFGcYExQIJwqpFZpzXA3h4zVR++ZO81SptXQ9rwghu/h9e
	LXhES9wM/kQ==
X-Received: from dlbts19-n1.prod.google.com ([2002:a05:7022:b053:10b0:1b5:b9d1:d71a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:fc0a:b0:1b5:dc3:209b
 with SMTP id a92af1059eb24-1b5d70ed353mr6597830c88.22.1796577649577; Sun, 06
 Dec 2026 09:20:49 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:43 -0800
In-Reply-To: <20261206172044.3906249-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206172044.3906249-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172044.3906249-2-irogers@google.com>
Subject: [PATCH 1/2] auxdisplay: panel: Set .owner = THIS_MODULE in keypad_fops
From: Ian Rogers <irogers@google.com>
To: Andy Shevchenko <andy@kernel.org>, Willy Tarreau <willy@haproxy.com>, 
	Ksenija Stanojevic <ksenija.stanojevic@gmail.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

panel_attach() registers /dev/keypad via misc_register() using
keypad_fops, and panel_detach() deregisters it when the module is
unloaded. When userspace opens /dev/keypad, misc_open() calls
fops_get(iter->fops), which executes try_module_get(fops->owner) to pin
the owning module while the file descriptor is open.

Because keypad_fops omits .owner, try_module_get(NULL) silently succeeds
without taking a module reference. As a result, rmmod panel
(CONFIG_PARPORT_PANEL=m) can unload panel.ko while /dev/keypad is open,
causing subsequent read() or release() calls to execute freed module
text.

Set .owner = THIS_MODULE in keypad_fops so misc_open() pins panel.ko
while /dev/keypad is open.

Fixes: 7005b58458e4 ("Staging: add lcd-panel driver")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) has been
  queued in driver-core-next for v7.5-rc1 (commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), alongside its initial user on
  struct kobj_type::release). This bug was found while auditing .owner
  fields across kernel registration structures and miscdevice/chrdev
  file_operations ahead of follow-up __must_init work after v7.5-rc1.

  [1] https://lpc.events/event/20/contributions/2392/

 drivers/auxdisplay/panel.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/auxdisplay/panel.c b/drivers/auxdisplay/panel.c
index 2a567a075e2b..4101037a6853 100644
--- a/drivers/auxdisplay/panel.c
+++ b/drivers/auxdisplay/panel.c
@@ -1063,6 +1063,7 @@ static int keypad_release(struct inode *inode, struct file *file)
 }
 
 static const struct file_operations keypad_fops = {
+	.owner   = THIS_MODULE,
 	.read    = keypad_read,		/* read */
 	.open    = keypad_open,		/* open */
 	.release = keypad_release,	/* close */
-- 
2.56.1.915.g69d5ec7298-goog

