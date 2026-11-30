Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079267;
	b=F/HicPy2s/yuV0SKvm9drCZQ60S4wHMgPm7H1akaJiW+tCJ3/n9ZGecBZywX/gIrEI5M
	 iPiR/axwCPb35Ven88HrhDu78vUTYOcMSDAxGZViaQxszMg4JrsSLj7Z3Q+mQGdjKd/1a
	 9c2vkmQhPdDmngm47RTXjqZIp1JZnHOSwZ+i0NFNYSIArgVbC7UvkNkfwEZxHfsXydijh
	 MpFqGkgivsvexorCnfkB6ynBpRueHXi7q2353IGPYeDtUEkDM8u5HNzlUpjUzxbTS8qqg
	 35VYULXPdkTpfezAQBhs5C8Dpie5TglxSeGBH+wtOpDZ1TlQ9wacvFLgCWIif18Fd1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=p6PZj0/fexStXE2mPzXGqcWJ3jsYN+J7Y834payVjGI=;
	b=OXUWCtfNKU2o/7uEuFMzjyEEtncY/JRcmzvCs8GYlWDaxmWSdvretVwktQSPEXHVV07B
	 EdO/pGgSHMKIjO6kD5E2Cq9bnLtBfKaXd6afkOuIBuYODFEoqMTTz1QFXHIChGke+NYQW
	 o25T6e+El1/R5nTN7lhYU01kSb1HWDTbx0cZ2O26p5CQrnt4/kGt9goIBt8NUFpLe1NDE
	 lzT5AJ9MQMWJoQrO5bbS6l1WtEP4lhbsaw6S/R6mZmq8PHNfrSxtT2D1x4qvqVpX9ZKEo
	 YGIm5cdVbTX3EZEl/zUPBPZMfERNRR91KvM8BDNjCoTqpoCIjMR4hOAbsF4IRAnARKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jjhq7EGx;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5E8606A334
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC5E8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jjhq7EGx
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso10908888eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079266; x=1796684066; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p6PZj0/fexStXE2mPzXGqcWJ3jsYN+J7Y834payVjGI=;
        b=jjhq7EGxyjZBjOUYWlLom5WVPU7FEmnh/orlNB72Ql95VuwJ+n+H45Q7j5sUC6pzri
         Hq4RHCNRnQKKC4ZmUSOkM2QE9NNNS06QzrpwUkhwj0LKHJDfBC6icCTZeU2RImySb1vC
         HnenAQZvfOmLro4fnVjqnjFCMTQDpuYl+9khfm2zgXPjfEOCVPOPFlXaLomLLo7BhVLw
         iohDEgfHuEN9bPlsYC78IMwf0GXeRxjEkL3/YVPxbV0CVjyPZOyFUD4xCfmwmhQD7v5+
         fwDeWP2M3CPAlkVLpuQWFgVsnZf77CgfLIR+7vt20pbHVkY/w63wK8LPmZ0CQJhWJGTj
         I6Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079266; x=1796684066;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p6PZj0/fexStXE2mPzXGqcWJ3jsYN+J7Y834payVjGI=;
        b=nmf1jX5Nan2Wst6PitA49F/CgaKVQWWR7V5BaAu/R+nf5PlhPA2l7Cj7TuwSy8+ssm
         tSOEPGRiA0RnGnMZGqvum+TPUsXQpJj9G4HAN+V4APG7+zF2Piy0YM9uYhsK1hwh7mC2
         5NQw11sOXeVXhUra9sbU/LHBkkqhDK1FM8poScTjJLbZ5QDAlR3cyNTwK9kRnIWg3S3V
         EXUeLd48SrDohQ+TXCRCBeFUVjG1ISEe/oSTY7dmR9wIV7Ubt0htKm3TEBQY7X8XweHG
         kuNDhpbghvXRjcd6ffFjiFiICT5R6BnRiEA0xmkby4lTkOevMH3W4WcLm8sUZm55c4t1
         7JBA==
X-Forwarded-Encrypted: i=1; AL+hErGH4q0Eo5tXmblBWGUmRa0k5Q5ZfY78Ux0biA/QNW1Ay7Xk6e4T5otcs/INcQM62CKR44Mrdq8Ym77/jL0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Fz4uVzBXGDe7TrjA8NG8BUW/HSjBx2rtr5IzhUdUEEfVd2/TT
	ZTHSaQ6ky1hBHpXlzxKNsYTZLsrVofbhxWCKFKoiZvSIkksVbNujm+xQv1zWgkRNVwpeSUdr4sw
	UDCml2UvKgQ==
X-Received: from dyaw26-n1.prod.google.com ([2002:a05:693c:415a:10b0:359:a8c8:38e2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6188:10b0:386:9ba8:2864
 with SMTP id 5a478bee46e88-3869ba82acfmr27930297eec.0.1796079265624; Mon, 30
 Nov 2026 14:54:25 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:09 -0800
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
Message-ID: <20261130225410.98349-6-irogers@google.com>
Subject: [PATCH 5/5] watchdog: meson_gxbb_wdt: Set .owner = THIS_MODULE in watchdog_ops
From: Ian Rogers <irogers@google.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in meson_gxbb_wdt_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 683fa50f0e18 ("watchdog: Add Meson GXBB Watchdog Driver")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/watchdog/meson_gxbb_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/meson_gxbb_wdt.c b/drivers/watchdog/meson_gxbb_wdt.c
index a88fe8cbeef5..7ee8632eba36 100644
--- a/drivers/watchdog/meson_gxbb_wdt.c
+++ b/drivers/watchdog/meson_gxbb_wdt.c
@@ -108,6 +108,7 @@ static unsigned int meson_gxbb_wdt_get_timeleft(struct watchdog_device *wdt_dev)
 }
 
 static const struct watchdog_ops meson_gxbb_wdt_ops = {
+	.owner = THIS_MODULE,
 	.start = meson_gxbb_wdt_start,
 	.stop = meson_gxbb_wdt_stop,
 	.ping = meson_gxbb_wdt_ping,
-- 
2.56.1.839.g22a8290db9-goog

