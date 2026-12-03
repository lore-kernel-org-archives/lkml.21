Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367824;
	b=jrj1I9g5lxDz2ieKGGUZkTQTMG3A0Fxgp82DfOOGfhuHRKO5TPfw3O+Rroghl8cJiYDf
	 mwxJkXqPjre4rUSVXOQigPcccR+de6ow+04aXy13tzwSAkx3COPuAadNeOvRC+yjVVsww
	 l1t66Vf7NDvBE8HnMt86zZ4ABvZFSjajptBS5ORzZxQNrC0IjSaxOTEA0l38lw/ES+VGy
	 Mv+VzCWUwNpFhwnRJMMpOXdafLSWXEr/0tC311BGLLkXu1M7nC/p8M6PeyuZM+wJn2jP/
	 JcGfVeGpaTTk1/bD/o2P2t2Vdr+W9bLfMiaUVwHmJS1/R2wzO83oOthH69Fn1XF7gJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=50KvONIMHBvyKrgUmpfVOVUPS2S+2VSgvO9Jm9X1+q4=;
	b=vbAY2EFkPvN3WgjCAtJ0mnDF87A2VxlQl1hai+b3bvgU8uIG6IBrT+Ui3RIIqAL5bOJm
	 PoyeiJU/PLrLhyppquu8vkuNORp9/Hhfu6QquQiEk6TlMiL7mZ25NKu0P65Fhy5WpjGSa
	 HXfvFra7p7QV7BsD7MlOjrf33JANKULK89M0V487OSTkwGNvkXe52MADkYal24zVeXcvz
	 3Fuj3CLJVFFBIhIieEXHtVucO0I1JM1xh4SQy5cZWRTzw0FEEljUCZ0J/S6F1A1sVXpjk
	 igVdJOGiWAbU54+49i2BYd/G0ii+D9BmQ0qZm//5cjH7Xp1M7VFW2Zyfa3w9UhBMokg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gHht2EHU;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E88606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E88606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gHht2EHU
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f1900fdf04so2319235ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796367823; x=1796972623; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=50KvONIMHBvyKrgUmpfVOVUPS2S+2VSgvO9Jm9X1+q4=;
        b=gHht2EHUiI2VPPQKFeij6pSssYI9Igb8BAtQAB8UFwcNfnkPnHUHC7BC7OqPfdVfQF
         d8D2NOukAGXrAk9wvQAVdT+wvvliPLmwo0MFYDjjtcAfmM70u8hAGl0bd6kVLqOSlhZH
         Mn+Ka0NCkpJyUjFh4PhYMYj/FyuKAlWwwHonmRrj7PFzr6RKwQ7K+wtGXBH6wG+L6xVm
         WeIyxggNx9ExvM8uMcRYyw3XTBRjKen7AZ7ncajbfWXbjjVn2gmpaJ7n8ONCz4Qr+6/O
         E4zAVMEgLCOJyiP7rDsag1XUBLpFIbbM8buwkbOL/IdQ0EsKaNMU3EZd6H+fdFPkTgVP
         +kwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796367823; x=1796972623;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=50KvONIMHBvyKrgUmpfVOVUPS2S+2VSgvO9Jm9X1+q4=;
        b=JlNU2OC0DvDo326ZsPra5jlq/h103jnHY2MWGP2roOewwTdWWN4788MHjdDvrSGA7q
         tEzNKaRVMXnLSAChMWPt7aiG+1aplyfOm9cFHNq1EDHyH7/O1AqhVFmvG3R4YkeY0AT9
         TJNgIU7+NbFfsT1jBsscEkxT4kZ6hl0AE6L1hVr+Prldu9pPamW51caGtH4tAyFJKTEK
         BM107RN8Vw8OeO33f51vHHACAViFYXr/9YJiet3gisGsvZQ9dNHzuzjeNQ2YTjyEjeQg
         97J9NiISN9kKIAiblqTA7SEGa4lzTR2ERplqQTIgjENgw2VIfOfW5VpuLdSsD302ktMf
         dy4g==
X-Gm-Message-State: APuU4Z/HuD0jETV2ubCuPk7ZTIidD5nrO3v7NUwbmLJLBKti8q1FREaE
	ASSwmmixfORblPUTYV/BBf/3cSMABuxbRngqYxiXYOG0kw750okCgBFs
X-Gm-Gg: AZFdTZfUofiohbOtmkOfMVjEQRAdo9IwiJrb7CnwfqHxaDfq7UWpWWFD2YYsbfGORfj
	x2tipH3him4Q3SWQz7wwbO0E1v3ihNTr7pBKvxAcfZbo5lGHK+oVI/uMErjLyNJt9wvTL9Mryl8
	9fa6c849DA5/zZlN0dvfLnuMz7j2RpHA+uheQE5MM6iuCSGNIRIBfTnzQfaWpGYxHSt7IgJr1rF
	mnbBXZtIMm59ZfFoFeM+dqZ3tA7xrV4kgWsaz29oMDYRX/ud1Mp37DHMX3xEv8BaBWRjedEnm1h
	feeEy6yxbi4bs8gEdZSi3cd+zEncNxTux21wCm++1KQHopOEFmI5XeUHU3Hv49Cz9jere/lCcex
	kfRPeimGXqtDBrfWnAy47eMsu77bCcdKYk/KaFJyrUBjFAI9K1j+Ozz2Ua+K23e7zAIHyajOsk6
	xbVGeliS4pqRXcennuvgCQq7C7MyN4byYWqYrmIEluDoEk5Ca0pxmVoFJFH2qLXnOqP3I8Z0SE5
	il8fiZ+mcn7S/9VMAzJBfA8doc1ZYE5kB/ZHfvv9jWUHWlt9IXNUyCJUyZHt31HG/MiG8UuME2q
	grRwObzKt5nZ+GDmkF6TFsGSe9S7cdlsKXwN76TWK3K85pmrqaKJ2vZ1fy6M8+aRCPvfVtFMNMl
	4J958hvDldJlZqMNtYCYY9KgXHBfoTT0zVA9c0zfkO09Xj3tQq1H146ix9kG0SA==
X-Received: by 2002:a17:902:ec8b:b0:2ed:2e3a:1fa4 with SMTP id d9443c01a7336-2f1ba2569b3mr10792615ad.62.1796367822738;
        Thu, 03 Dec 2026 23:03:42 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7963436sm6175925ad.64.2026.12.03.23.03.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:03:42 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 04 Dec 2026 04:47:59 +1100
Subject: [PATCH] mm/damon/core: preserve deadlines when tuned intervals are
 unchanged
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
Message-Id: <20261204-damon-preserve-tuning-deadlines-v1-1-fc3aca86a76f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02NQQ6CMBBFr0Jm7cTSGGu8inFR2imMwcG0hZAQ7
 m6LG5dv8ub9DRJFpgT3ZoNICyeepEB7asANVnpC9oVBK31ttbqgt+9J8BOpPC6EeRaWHj1ZP7J
 QQqPI34J2xlCAUilm4PVYeDx/nObuRS7XbDU6mwi7aMUN9XQMnFly6dvxr1w92PcvFlSwkLMAA
 AA=
X-Change-ID: 20261204-damon-preserve-tuning-deadlines-70ed8f2c77ef
To: SJ Park <sj@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
 damon@lists.linux.dev, linux-mm@kvack.org
X-Mailer: b4 0.16.0

kdamond_tune_intervals() calls damon_set_attrs() even when clamping or
rounding leaves the sampling and aggregation intervals unchanged. This
restarts the ops update and DAMOS apply deadlines. Repeated same-value
tuning can keep deferring longer update and apply intervals.

Return early when both intervals are unchanged.

Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
 mm/damon/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 946b28440dff..b3283292c289 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2429,6 +2429,9 @@ static noinline_for_stack void kdamond_tune_intervals(struct damon_ctx *c)
 	new_attrs.aggr_interval = new_attrs.sample_interval *
 		c->attrs.aggr_samples;
 	trace_damon_monitor_intervals_tune(new_attrs.sample_interval);
+	if (new_attrs.sample_interval == c->attrs.sample_interval &&
+			new_attrs.aggr_interval == c->attrs.aggr_interval)
+		return;
 	damon_set_attrs(c, &new_attrs);
 }
 

---
base-commit: 067c5c24cef23d913b67eaaf71ae67e7169a6620
change-id: 20261204-damon-preserve-tuning-deadlines-70ed8f2c77ef

