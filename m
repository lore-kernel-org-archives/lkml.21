Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577661;
	b=ECfsqLZNcyquKJZ2Er5Xrr+lb4nJqRQ1SS5kG0n0L7zxnGb4Pj3ObNhYr3qWxyzcBJ3Z
	 c4/c4HMV+muk1gZeWn5qdr4mnSj/rCc/MNkXEYAsmD1n7neV5lkGz38OTampXr8atf4BU
	 xprik8R8PLx+Y1JBMwsQkGI+/5M9T2J7oOQ/a+cl7rPomnPCpduEvzvlDr17PcTRHTDmj
	 WRWyMHDXDVuQNRb4CoN08bGXwgVGD9DpWyKr4rTYbVULErYnhDLtKydFLe4fQUafBDblb
	 y3ucFRjX4u+mNAlbVWiA25yA9HLw5Ly3s927i6A3QUVyIgkpyDizBoYcrqBLfZY8szQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fFU7EEgf1bXOZhRbK57kXo6bPU/jD/Dtkdyxb7AxbXE=;
	b=MeN79Bnp/EQ0Yk9aa42FIF9hK588qNw5wwl+SVsI6NRODhzj6D0O3Ix/HQQjIXSmmhak
	 40h5y/ymNFAnVU6zsTepRCVOlBecl9GHPYIYOEnNQwJOrD7iDzQtmh/S229NcZLOfzi0P
	 bT04cAS5bFuq0b5YlZ0uhMK3V3fY4VBcHbG0wUuycfClyHk/BHTK0AYuI7vZEZbPEwjmU
	 4gDpgT24d0CTjBmZSYVDkl2JawX4FWDB6/fzBzydApknI4PuCVyvHU3/v1hNIsrWLys1s
	 DteU5l+mfHQevmJpoBuiXk8+INfo0wNVMtw8oZXx2Rjh07kULrV5x3NzVTAjmrOLo5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pkmWE56m;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A189606A335
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A189606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pkmWE56m
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so5502149eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577660; x=1797182460; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fFU7EEgf1bXOZhRbK57kXo6bPU/jD/Dtkdyxb7AxbXE=;
        b=pkmWE56mh4yg0U1sc5u0qv4jYJBKDoWtU7NxILXl3xI4mPoSbe3qeKwha48KqtYRva
         mQ0D5ofprlHXPJCZnL34MHwtVO9CNr2b7IyczA9omdcmZlI9PyqGSjZDksG07Ewlcq4g
         NY7ykooGX4EqXc7P/P0i00nGTt2z5I9zZmGk6+cwqWzY6tyeupCyDiNQcxPA5qkIRtFg
         lOL0TGB8CR/2n5tv3G+6uJ4a3uaIerLt6661of6daXrbHIhN+OLRcnrROAGrPPUD1tSA
         uOOqtDR8Eu/dfrE24+71d+9LJ1Z+3RWZ54muddV6zFRM15+cSGhffm8BdUD9ObwDQ7bj
         Nq3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577660; x=1797182460;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fFU7EEgf1bXOZhRbK57kXo6bPU/jD/Dtkdyxb7AxbXE=;
        b=BbAFuqYMrzpYMxZPztIWSSmHY4TOk7VKEEceJ7FeNR7Zfz29XXMvXapGO8JING0mZK
         G1re7rJah7Vaow7yeoxLbghBtZnDTwvKb4XIMFF7ZcbC0FxxjRalMvjlREh9WKzxWE58
         sc9V8/ZK4lFDKLrcg0gIA0DLKaiFmeQoLymqhkwBBoSCRln6H4CuOufNOeOnVOM0EdMx
         BKNgwKd+2SUcEamAipKE2xUYjwT/OCyR0QAPY0QZjHLkirBs9e/32M7hBR9AFzLO9Xos
         RrLLeSeftGaARAYN4V1fpA+X8H37BPftVYeBJksu/xqhhp6q43EbnWS5pRuCJadwsd0b
         Yp/w==
X-Forwarded-Encrypted: i=1; AL+hErF1xRwBBRzAf0Sao7KWSXrpPh71PvWfOxHZtsE8Y5sBW7TthYgOgxv5eZLq1DCvwFCqYMJ+08mTD7on9Eg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCd5G2cvedW4uPh6w9Cpz+gTua7ibw/LxtZS83u2gTdFUfwXY2
	yvv74VHzV8QCqmoV6T+pK0lqhnFGNBx5A5+TpZ4TcpF9/pdMwFaifudXBe9QaCznfK2iVDg8Fsx
	h714nCkA00A==
X-Received: from dybpj8.prod.google.com ([2002:a05:7301:4248:b0:36c:a092:ca28])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6f0b:b0:387:474a:c46c
 with SMTP id 5a478bee46e88-38752139e7dmr8586121eec.12.1796577660095; Sun, 06
 Dec 2026 09:21:00 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:51 -0800
In-Reply-To: <20261206172052.3906812-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206172052.3906812-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172052.3906812-3-irogers@google.com>
Subject: [PATCH 2/3] pinctrl: max77620: Set .owner = THIS_MODULE in max77620_pinctrl_desc
From: Ian Rogers <irogers@google.com>
To: "=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?=" <rafal@milecki.pl>, Linus Walleij <linusw@kernel.org>, Sven Peter <sven@kernel.org>, 
	Janne Grunau <j@jannau.net>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Neal Gompa <neal@gompa.dev>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

pinctrl_init_controller() copies pctldesc->owner into pctldev->owner,
and pin_request() / pin_free() in drivers/pinctrl/pinmux.c call
try_module_get(pctldev->owner) / module_put(pctldev->owner) to keep the
pin controller module pinned while consumers hold pinmux reservations.

Because max77620_pinctrl_desc omits .owner, pctldev->owner remains NULL
and try_module_get(NULL) silently succeeds without taking a module
reference. When built as a module (CONFIG_PINCTRL_MAX77620=m), the
driver can be unloaded while consumers are actively using its pins.

Set .owner = THIS_MODULE in max77620_pinctrl_desc.

Fixes: 2df723d49cda ("pinctrl: max77620: add pincontrol driver for MAX77620/MAX20024")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) has been
  queued in driver-core-next for v7.5-rc1 (commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), alongside its initial user on
  struct kobj_type::release). This bug was found while auditing struct
  pinctrl_desc::owner initializers across the tree in preparation for
  follow-up __must_init annotations after v7.5-rc1 lands.

  [1] https://lpc.events/event/20/contributions/2392/

 drivers/pinctrl/pinctrl-max77620.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-max77620.c b/drivers/pinctrl/pinctrl-max77620.c
index b181cde6d7c5..1741b430e379 100644
--- a/drivers/pinctrl/pinctrl-max77620.c
+++ b/drivers/pinctrl/pinctrl-max77620.c
@@ -539,6 +539,7 @@ static const struct pinconf_ops max77620_pinconf_ops = {
 };
 
 static struct pinctrl_desc max77620_pinctrl_desc = {
+	.owner = THIS_MODULE,
 	.pctlops = &max77620_pinctrl_ops,
 	.pmxops = &max77620_pinmux_ops,
 	.confops = &max77620_pinconf_ops,
-- 
2.56.1.915.g69d5ec7298-goog

