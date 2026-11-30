Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079260;
	b=u/dhKcS5cQjoiXAY8j07luc8SKRX/bmCnORI8Zfbd1+c9W0u3f8Q4tRN/pBLqBchSsOM
	 dLSwQu/5R1ibuYzjPksJ0sC+rY2Ke0Lh796pXjkJpFIhoY+QtM85ARCnL0FePHPKiKvek
	 tCcYkAW0F+e0nSWSS5CkAXKyK0C/zavC4Rq48HMo34crFMgcpaJss9jC8qlNxZQ7MxyMa
	 L0vV1x8gMdqjiLQEcg7dpqGaFrRFtQJMQVZ39Acylph4R3Xpp7JpP6g6wp9kOhNKVkXZU
	 Jrfm4yFPJo1RXRt/eozreMYLAa6Fw2lWnwBi7p1y/jelMDvEl9dS8d46PhsIJ0l66qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=FlG8AIZAWRukcBJO3tGSMFh93CCV+EbMJEvh7mcy16k=;
	b=kPbcBhb4QQ8NI49bEU7/cmX/L/Z+g4nHe2Uln0fZEbrB+/UNJA4aIKwPrluOfISYY37D
	 lWyHu+KjaqmN3EdHgqNkNiKGrzgj/pZd8T6CVzfNVCVDcMIv4jTogiHWvtSI+stlbT8mj
	 GVi22OiUDmzVrZwCyNH6e7j6WwuVIdkV9QNfxdbdV3BkGNK0FHPRFnaKiSP4Uaic8sMVZ
	 Is0HOvL95UJB9pPYelnL+x6Tl5ebvCdfuk4Ks8PjEqI60tHym50FjFhdSb9BAKraqkjJO
	 iPhvL5iDX1qWdJqHxQCFhFxHOKsgWYv+e/OFX7lgv+fq421kU6PJHMymI7Rz1xBgEHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bk01dNfG;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B647606A336
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B647606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bk01dNfG
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so11942041eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079259; x=1796684059; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FlG8AIZAWRukcBJO3tGSMFh93CCV+EbMJEvh7mcy16k=;
        b=bk01dNfG4OinFvgjhun7CZ052RBrjcMzcRnDe42ygZ5QPGzZBHikjcsY5WxBKlFSTi
         gE6Dfo+1j/BEx9GkDDBRFTjsjDREXxFkybwB6Ol+89Bts/vzjLQqcbyNXa/KyiSZ/iJv
         RLW/ZsAkZLJgUSltmtBma6sPNrYfxjTWb97ZFnLr97naU5l+TWt5FDIQc2aSFdi4WvvC
         OaxO4fvO5UUWKgS6xW1Zzc5jVdoUvLiQIo6hDE/uCpsnCL7qrq//DpIu9s39AtmU7bS7
         0AOAL9kUmrcrhuYT739dAtPALSBRF58vz7TGVW/lYVeX8R50kZE4wuvQwu+W1bo5zUil
         3jgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079259; x=1796684059;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FlG8AIZAWRukcBJO3tGSMFh93CCV+EbMJEvh7mcy16k=;
        b=b4r6/aZh//YlQ85fFu+EZ8/rmFpxECUJU/gSvf1MaewP5TEgdkday5vy5vOs1hI2cg
         FguIf2q59S05J73/gbkwNVVkTR97Y1LLBmiTztIfrRFhQJ39P6NdcGhUk80iLj8OsdXP
         3iiZVFZv61wKgrjFsP5zJelPgWgEUfdRzpG1Kdq1TSuXQAFpHmEhnhYgMlZ3alK66jxC
         imhKcDjFk2EcUdU+5WRdGKRj5NkoQfm9UvGe5AX3qRltkvXOAs3tXiaoh1BsT7MJ0Wxi
         C5DfqJQCKsLd79wU+imC8qW3WISmKsVSLYr9PgXNoJiUiQpv9q50aoiPp0oURDabUkMA
         wXIg==
X-Forwarded-Encrypted: i=1; AL+hErGfOOr98RCJ+JzMoD1Z8MiZxRgH1v908xeW9if1cIgb+xsWz8x5xcETK0kPpxhlTp1HAO2RgroejiE3zGQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UNBeuOKJWatVWfXTUDN1fGDV8o8FZmuTs/U6bf6JCoi5CP0z5
	TNAAYDWF03jKCFRA0URJsPRZK5sWoO3lSpjqfQlMjphXXBERdUz2QgnrlLMXYaHYgwfX0CPOfHZ
	OepksfCtC2w==
X-Received: from dycnn7.prod.google.com ([2002:a05:7301:1407:b0:384:71f1:1227])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:5994:b0:386:a915:8b97
 with SMTP id 5a478bee46e88-386a9158dcamr33170425eec.27.1796079259012; Mon, 30
 Nov 2026 14:54:19 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:06 -0800
In-Reply-To: <20261130225410.98349-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130225410.98349-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225410.98349-3-irogers@google.com>
Subject: [PATCH 2/5] watchdog: bd96801_wdt: Set .owner = THIS_MODULE in watchdog_ops
From: Ian Rogers <irogers@google.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Matti Vaittinen <mazziesaccount@gmail.com>, Lee Jones <lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in bd96801_wdt_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 09dad69757b6 ("watchdog: ROHM BD96801 PMIC WDG driver")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/watchdog/bd96801_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/bd96801_wdt.c b/drivers/watchdog/bd96801_wdt.c
index ce93a900b0be..38d14b22b09d 100644
--- a/drivers/watchdog/bd96801_wdt.c
+++ b/drivers/watchdog/bd96801_wdt.c
@@ -94,6 +94,7 @@ static const struct watchdog_info bd96801_wdt_info = {
 };
 
 static const struct watchdog_ops bd96801_wdt_ops = {
+	.owner		= THIS_MODULE,
 	.start		= bd96801_wdt_start,
 	.stop		= bd96801_wdt_stop,
 	.ping		= bd96801_wdt_ping,
-- 
2.56.1.839.g22a8290db9-goog

