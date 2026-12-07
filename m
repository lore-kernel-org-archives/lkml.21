Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675412;
	b=s+uruYMz+sAhOExFmhQJG9zv33N9lfYkPKIuL6lkIeBVvrRFiTt1q4RDo/YX2Caj1bMB
	 N0wDZGyHRqg0pK8JoV0N/8dHrSlIredLQdp5Et4y1DVwdnqxkrdUJRd62TGtGLUKtEVcz
	 cLNuI7yzLIfds4jMRwpObdQO3fscOsz8DtWoygnYXqxUESaJ0lmlS35jyK0jZi42VKtSO
	 pMCnIH9WEz3Z42COrxBGtnbA5WeqheVCxTbTEv2T4nqAGIe93yPNEpgsOtHjMFFUZTq1H
	 mUMKqFxb8lxAIT9Kzi9injQiHfnnr0JYfKWrdUydVL1CWfsbgbyv5GtFVwT5UHqWgRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=p8N7HIDWwpJed9RZYiusuQJNlsquUzRGjvwP9eaYOjs=;
	b=3jRZE+lXmaL0iAIHJvR2VSHfv0+Kg7vlAnWWyCptZsJol2gbxhHw+CYUhhzNiDpHlJjZ
	 gtDNZ8rPmolSqNwIp/r0VjvB9TCfKMXPHvUKemH7yhPhZUjONXqDFWwnkecYNNU4VkXo5
	 H6dX2SoMDSs0fwhAITyDHYUii6cjPUyf2rX3+xUP6QOrqSmi3kY4aOr2k+Y0KhZWX2bhB
	 9v2eQinJgxOm9Qc0nET2hDN47wc8UOpPExOGKglBHoZxSqLgiotIlOR7jmpWovRQvGO8a
	 UU5gWe6kgNH248brKNWF77VV7ylrQRplILE7ztISbeTi+a7E7uZNDjyBMqN5J1rpYAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NoFcFRpk;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5270606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5270606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NoFcFRpk
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-382af5cfc58so10166646eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796675411; x=1797280211; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p8N7HIDWwpJed9RZYiusuQJNlsquUzRGjvwP9eaYOjs=;
        b=NoFcFRpkNUbGoGdpaGDVR6BIojIUk0Fou1OVfeipE+VGQBA1N4o2DY6DjtB2psmJBi
         wFuxIw5tJbRKxtOOYealfwZ+cPJ/5oRWEjlwku/ApPyGPkRk1ZwWGDyN8gPzSmkxZXel
         jTpPNlU/dhMybqc35t5gto5SCqsxn+vSVOHNF+TVTA/Yvs5bFh/XPd+TBmKjvZpaPh4e
         hydcRchCSI0auXhkl8lBhXCswtlVCiIGGN2nQfS5OfPchX/GfO0+nkJNiidd4Totl42R
         /I79YR08Ar81ySu6hfqz5UPNjJ7ieG6Vm5Ugu0ToSWJjUiL4IK6IPF//uY8bMtRPOAf0
         EU/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675411; x=1797280211;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p8N7HIDWwpJed9RZYiusuQJNlsquUzRGjvwP9eaYOjs=;
        b=ENmyhKEjNBcPwCaY9v4LZoQlapCocpbSYcUpgHz9Chj4KH6lxiXHh2LXo+bjO8cTDH
         IUo9SmeYFEfdA0/1Yz5zN1DD4VqiLzRxFRIlFOqrSNb75YKy2OKXENeuFVvlPZgXs/z2
         aiNbA7prM8ij2KVuutq1heAkVZQH0DBvVOx9Xg4jaVejRdUd1MKOXC7c/+tj7yZcCA4d
         TClT6q2DpQ+h0om9G6bLB+1meZAmGE9pex6q4MgwbE0kyNnF8cla/IA/LP5WuVlWyDZy
         u0nQfmrW87eDh3AfkzOV0yUcrdpB0i1gGUUpQ0N8x1sSqshH3DRNkyjY2xxWVi0dvJyx
         cVig==
X-Forwarded-Encrypted: i=1; AL+hErHfqg47nVa5QQ9/Nngx1KLPcwrGIIffe8R4k81sETHkb74k+U3qsxvTL7C6cCWWpbOIT4VYKhAGtPGOhOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEp005yGo0MFnZlVajn91OIJjPdF01kZcKRxfHlKs2BOGiMAwh1
	E71okPY7pfgZjcwGLvrax301P1rv0FQTeplXmNLEofkFvLZgadWdXXPiWu73LKzy9ZvXb876D0m
	01c0Iimfbrw==
X-Received: from dyay16.prod.google.com ([2002:a05:693c:62d0:b0:387:429e:8e56])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:69d9:b0:375:50d9:474e
 with SMTP id 5a478bee46e88-3875200f2e4mr12645790eec.4.1796675410757; Mon, 07
 Dec 2026 12:30:10 -0800 (PST)
Date: Mon,  7 Dec 2026 12:30:03 -0800
In-Reply-To: <20261207203004.1294373-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207203004.1294373-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207203004.1294373-2-irogers@google.com>
Subject: [PATCH v2 1/2] auxdisplay: panel: Set .owner = THIS_MODULE in keypad_fops
From: Ian Rogers <irogers@google.com>
To: Andy Shevchenko <andy@kernel.org>, Willy Tarreau <willy@haproxy.com>, 
	Ksenija Stanojevic <ksenija.stanojevic@gmail.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

/dev/keypad is registered via misc_register(), which pins the owning
module on open through fops->owner. Because keypad_fops leaves .owner
NULL, panel.ko can be unloaded while /dev/keypad is still open, leaving
subsequent read() or release() calls to execute freed module text.

Set .owner = THIS_MODULE so misc_open() keeps panel.ko pinned while
/dev/keypad is open.

Fixes: 7005b58458e4 ("Staging: add lcd-panel driver")
Signed-off-by: Ian Rogers <irogers@google.com>
---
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
2.56.1.987.g2ec0ab4260-goog

