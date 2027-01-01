Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798819588;
	b=PInEkfBk+3WNd8YZSmqv6DSw73ourczhnDLInxer0+G4OtlMoNEpO3slEzcmZhqVaQ0D
	 UPqkOxFaBm3dxlJQJMNrRUdFjmeKfoIsL4NeCENbTqO1TPSy3rgAnM8xvV1maySjSy5og
	 4Ajj2Pch5ysalrbVKNOqOUPbvuWnyMNHyREGAAEGPZAPtU8ZXMagjRzEOBE2PNMclolRQ
	 71mnZf9vSPuaApJmFDfOoLxDBYZBQQ82Os8dSegZqxIVZu66hFxdMQt6+j2eSwmd34L66
	 xgfcv+JV7G/6BmljUBV8BBe1GRlLMQN4AcyCAgcpQeWUQgzQgadxrJcLWH07FvllXpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798819588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fThQNL4NnxvbM+Usoo/B8aP/J8D/F+694Z4JiFtnl0E=;
	b=tskDP1aIfi9VilNarXyfYJU+olyHSuTIserd5lZt7fJUn9r5IH+om4UQynp8fBHofmKC
	 5Y7mtTjO89VpzRK6BRl/GKPSyGPN+Lr1gEYUTWN4quCumUT1FdeIWaqKEIbbiaFNlomNN
	 k9fEZl5qnRil0NEW5M1TLovnAWD8PANn2kEW9/jTN/HfBnw5YsBKRl/1lsJWAHRm3q2H+
	 QNmkTEhdjie7F2qobpsntebCifSpJlDEA3dyIDciwSEfySU6jSE17n75Y94cOZT8TU1Yw
	 kw5EwDZUa1SSjL8+fMq5F+NXcfet0qMZXggdj9nWBlIzhgOmLxOtRZz9HyJnrShs4kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=HrKsQqFM;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B19606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 16:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8B19606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=HrKsQqFM
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-9528b562a48so1048206785a.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 08:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798819586; x=1799424386; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fThQNL4NnxvbM+Usoo/B8aP/J8D/F+694Z4JiFtnl0E=;
        b=HrKsQqFMgSbu6UMoxtbtA+J9SvBqp4CBRSrhE9g4/kP0olalDgtcKcCqsaEu3CO8Ql
         JkDlmf7wo+Pmf5ifNa4ktGLMzIjRDwbRypGZMDpuo2Oac8aZetMHXbY2KkEkzdxQvHo8
         EpaAxQaJlAExvQjnxxP2HPcsFApgCCBlfvkzeiVhRvOV0U8+4Q//awTU3baDwYTy9/aK
         dxu5XVNbgghccyl9ajQ/Jr5GD4J2fvXoJXbV7WF0UzueNCqoXtM7sTU5QyeyS3Y2D1gl
         6gumDtXqNgSTn+QAxo/N602yAm3rNlOIp6uwSdHgiqoqVW5CHTuphx6mUm5kHekGNi5T
         hY9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798819586; x=1799424386;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fThQNL4NnxvbM+Usoo/B8aP/J8D/F+694Z4JiFtnl0E=;
        b=HHJe/HZhnuw5hnqzD/4gk2eHLfcVaABmy9tQsVXwexdfzVqrra+UWqeMD2fFeWmCQB
         0Szni3y2cr8ydhYwcifLqW96tTrfx4d4syHvjCZ8gkC0BgjwHnk/ecVaCb6Ewez0KM7j
         GDnhYuZR4w3t2Y/GG8n/EArqNpXLxvGQUKh2pxv00vmboQf+NYq7HlEYRwfIgcjam0Hb
         gyjd5SWNgysViPa0Y5YrhjS43xztBN1c9j8ucXlM3GCRxAf5AZ1GeJM+Ebx0n7XmCv3K
         3wtAaNZ7jO66cnT/buaKag0ZpCzmhFu+xGoPxjCEuhSLfsSYMyvQ3oiQqiqQfcuoHHXk
         fxSw==
X-Forwarded-Encrypted: i=1; AL+hErFJWgRk1oI5Gug+qvAT5wNKXliP+CpuL6qjLZ9qhbNC0ldRAFXb3tBVnlHbH/yUixlQxNX5RHcgI7beLvE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7sp8MZQMNabBEWyb6RI70Pg52JR8Z+d0LoO8v3LT7PVVZpQzE
	p5BX6nNaxRmK93AwT1D9rd44J1m0wNMURpl1NAYPqnu74QSNzNsy0QQE6kwZRVcXaGI=
X-Gm-Gg: AZFdTZdeqkJeQZ50MIOx8Pb9SqQagtH2PhuciD5+O2fI5jHxaqxCQfNC9+9dgFPmgVA
	8KkLtDzIDw4utcNJFS2aQXBjkhwygp2LO+JXXfANs1Crztap2XUff4nZwzX/Wu0P0rvuYk0H31+
	LAYyWXVijtjuiT5e/hrLDU1pRIBDlo76uBHabcoA4AlGi5hZpA8IYWGzcnnnCGDQYitCshATgye
	VnZmCMPqv5FWNdtx4rDspOK7xXbEB8EsPXMOhbgjuRRts7gzwRnNwGQWy25kbJ60MJBCrMRgaR/
	mxssi4oZfhwMysOZ5TmT3upJc9jGtiTK3aKNtf0Ol0E2esahSUYCMxpxZvtbEM2216TtL45PjYW
	HxJBxfxBxcCZGBGo+XtMAoOjjFbIlEyYr0wZy1fntvEdsXMHFsVzQw6HrOqZDlcV/U9qzovSPMy
	ucMGwjoZEWzga14HlFs5Izph+n9MADjZnUcg950dxfz+fDh+AyOlPfMh/kBt2nihQz2lEyv/IfI
	/myJ9e9UECvlwZV022rdXpOElRo7JjlciCsUx5DoluDguowilI1sAloePdT1K1trVGv1iGCvWuY
	oSANJ66MOpW9rc2GitFr3Wf1IXzJdNEEkNY+MWCVeq1CuRqi6oUGjo/spn4GCR+RMpjXti+NsL2
	QgDtMxNFYquqtIWjFUVooeGlfx7yjKWL3Q5m42FfVDw==
X-Received: by 2002:a05:620a:44d1:b0:94c:c657:1a65 with SMTP id af79cd13be357-9562c002a24mr6302860185a.57.1798819586615;
        Fri, 01 Jan 2027 08:06:26 -0800 (PST)
Received: from localhost.localdomain ([2605:d580:1408:89ec:f9e4:54ba:f382:9dff])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dffe2adasm3041515485a.35.2027.01.01.08.06.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 08:06:26 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: gadget: composite: skip functions without speed descriptors
Date: Fri,  1 Jan 2027 11:06:25 -0500
Message-ID: <20270101160625.44487-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

FunctionFS can bind a function with only high-speed descriptors. At full
speed, SET_CONFIGURATION makes set_config() dereference the function's
NULL descriptor list. With only set_config() guarded, SET_INTERFACE
still crashes in config_ep_by_speed() if the function has endpoints.
Skip such a function in set_config() and stall SET_INTERFACE for it.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.

Fixes: 5242658d1b97 ("USB gadget: Handle endpoint requests at the function level")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on ec4bfec84a86, arm64 QEMU, KASAN, full-speed dummy_hcd, HS-only
FunctionFS: no more panic; a privileged test module's SET_INTERFACE stalls.

A reproducer is available on request.

 drivers/usb/gadget/composite.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/gadget/composite.c b/drivers/usb/gadget/composite.c
index aab72dc06436a..adfdaec7ff8da 100644
--- a/drivers/usb/gadget/composite.c
+++ b/drivers/usb/gadget/composite.c
@@ -1001,6 +1001,8 @@ static int set_config(struct usb_composite_dev *cdev,
 		 * configuration's setup callback.
 		 */
 		descriptors = function_descriptors(f, gadget->speed);
+		if (!descriptors)
+			continue;
 
 		for (; *descriptors; ++descriptors) {
 			struct usb_endpoint_descriptor *ep;
@@ -1920,6 +1922,8 @@ composite_setup(struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
 		f = cdev->config->interface[intf];
 		if (!f)
 			break;
+		if (!function_descriptors(f, gadget->speed))
+			break;
 
 		/*
 		 * If there's no get_alt() method, we know only altsetting zero
-- 
2.53.0

