Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798279064;
	b=0dWJ3/mhEIDIeA6E+JQlqCXHY2+V5nF/H397qmrGy7V9p6g+RPhNPOzVjAVTXxP/Kych
	 KKLcgrgss3ZgZU8554SOpCTBTmLZxz8Rvk9PM2UDAn7pphF9nZo2qgXle4pv5b14cbw46
	 ll/+FrBRP0LPjIzx9D0FW1qB0D0hPRZkLli6NgPx1M3OXk9nvry4mbpbfTmodavYMxgMf
	 2/9vvhIUUSo8+O9Eopo48s1/uuXSPYIlfyjzILwlqrbBL6tA7oQxt8gnjr5NITiH3ulnw
	 xCV/9Q8TZfHwVlD4abzIKHVvqFNLW8GjkK4U0Zo3Rdkh0OX4LlP8NUlc/tX/nnx6DLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798279064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=igO+PrikV5oP4M/UCOlJaJcrkJROonOr8i54v/F7/sQ=;
	b=vKuctQYdmdbuyHM7EtgDv9cZJkv+thyNnExoiGRYjKPQNSPNpAK+sa6n8phMC84EEm7M
	 yYcPIV8P28/6J+YJrZT8alt1C+5gPJ6EJYvHmA6VQgM/kqeLUW+iHfLZNikU81TyLg3JZ
	 Ruwus4X3zDJ4ZJ7jrBQEsZMClAZvgSp/JBakiSygNJ8PZtTH3VaIOrd8Y7IOSeDuoszy0
	 LF6CgguFbj4iXuKKZnncbGZAdrskU6NFEId0IlMomnhI/tnTY+kapU49HeqgNlVziZbM2
	 Ngs7xqxTSCofIUVZnmrIFKhAsRnXaAKMh8CMfFeJ03JnDAqF8D2WZWqdlTIZz53P6dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mt+LSowj;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A26606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mt+LSowj
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so36949345e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798279062; x=1798883862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=igO+PrikV5oP4M/UCOlJaJcrkJROonOr8i54v/F7/sQ=;
        b=mt+LSowj1NR5w30mJaj4nZ/YF+Vja5iFF2vwwZEfeSikmAvO4hC5R2QW/W2eH60xWU
         x0SmGUfcNzoGe2b895RlDhXbjSDmcGPp4Km+PxvUwwQ1jdtZX5hdWxusdfCtrQx1VCpe
         Ro6vobZoeRECxjdEXun4acd4FAq0hRlgMaCWvI6F+YGcuPp6LpfZYM9jqgXSKM1ZLYOu
         R54XQ4HkauVXdfxuP1mqiGuGi+MZHhueDFbynuldXYi79zv3NWwkm5hTCyUZabWVDCMt
         25IxhZQiE6SXJp/ivo34UqQQWG8OjcjVYDH8+RqHCmlr57WVwfKpXWDju/WBQ+HVzNw+
         oBaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798279062; x=1798883862;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=igO+PrikV5oP4M/UCOlJaJcrkJROonOr8i54v/F7/sQ=;
        b=HOWW/N5QNz4enqseKza/TUhm8J4hQXDr8ka3YgidaLwVvO7luKhCP3Q/NbYsxGrxzo
         vgBSOxKvqwbAqsKimLhTl1LFeGv+VC0gPnHBh1fRUh1CWxNHRuWEHBar3PENQ45q7hRZ
         zLmbyrkm0055COREifDtvYfMq1N6RJifMylCXCNamuZ9MtzCqcOZ737oBVxW7uJPXby/
         efMxf4J2jFL4khhYwIRfFhLNz5p/kpDQTGhuhdvHq36dJFSlNByR8lAqy1vv1N0Etugv
         nOWd2U27sILrrQPu9zY1iDpgyiKktl/RaKjm1AYeTaxEYtEcxbCinakpN/1RLlQj6rwD
         jq8w==
X-Forwarded-Encrypted: i=1; AL+hErFH59ps8azn8eL8OZEOFL9AKItYm8/ToVmuCxxfzO/ZTaK3CLTdBeg+MX4n3k7m6IU+8I4GnAzXNr+CFL8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWRq3WBT7qbY6w7D42zPAy5TqODAXAd3WpaujAPKLkM2TqthZ+
	JgKte9y256x+rF/TeWiYe5kgbc9eWhR3vTl8kRlF5SaItE2kYJhaRIVW
X-Gm-Gg: AZFdTZdcLe5+CnfjtDpMJzGJmjuBsY4vhTuF0TmBHJsW3SFfho2I/1j/2MpCvTXcHYE
	Y+v7tF2ctmKzZAI/vQGePnT4M/22aX9JLPSYT4CWzQu4j5ne5mMvW8aEUU30VNB2IU+JwkXZhyb
	SZbSQT99Y7rfY4PSZ/px3UzW6mRFUhqnkhG+O3fGN0pSb0VZSrHVo+0upTWboKUX+LianQHiiPn
	8s82Y+UKcyN0DmNbC335nWymiGsdwoZBpurESdQwnLN3Md+z4TglQbDVZ84u8bsnGxogGatUMob
	KYeSceQXM0pb49FWRx6+xxwmaeCaM76lKlKjzvky42XpxhrrjVgF7DLmGEgorv9VfP6khr7t7Rc
	m4KEoQ4QsRNOHPbdMmZGm+UqT9D/o093aMzZ/CZEcy2KvRPuk4y1B71ymiXVnAYCcFFyYnu0HGS
	cwAyOL4QlZgVkkczz8/Vg3v7DkHfK++29d8tCLHu3gzSL7K6kPoLnSRV5IL0NIS0yr3WMd/g+k7
	SyhlDWrIcJb5YnM09A4/sKPe8Wm+GMdP0XDLkXAe1QHVGzLVa2K9EwZZSU4Umhn9yt90LzKvNTT
	JkjzqSDH2WZZMEKB0Q290ETvC+cnY2+ajV0XbI0pIns/p8eMEKGvWogYT+LJI3RRe1n30+sbvk2
	GD0joIAyMwG3dXcI9sXxzJgAOhsylmseeC4s=
X-Received: by 2002:a05:600c:6287:b0:4bd:9759:e14 with SMTP id 5b1f17b1804b1-4bdcf85c5cdmr228524225e9.4.1798279061574;
        Sat, 26 Dec 2026 01:57:41 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm156045905e9.0.2026.12.26.01.57.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:57:40 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing: Fix inverted boot snapshot instance check
Date: Sat, 26 Dec 2026 09:57:37 +0000
Message-ID: <20261226095737.517185-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

tr_needs_alloc_snapshot() has its strstr() check inverted: past the first
entry, listed instances get no boot snapshot and unlisted ones do.

Fixes: 9c1c251d670b ("tracing: Allow boot instances to have snapshot buffers")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 kernel/trace/trace_snapshot.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace_snapshot.c b/kernel/trace/trace_snapshot.c
index 1d1edebf6f3f..dcbf1d13fa97 100644
--- a/kernel/trace/trace_snapshot.c
+++ b/kernel/trace/trace_snapshot.c
@@ -1044,7 +1044,7 @@ __init static bool tr_needs_alloc_snapshot(const char *name)
 		return false;
 
 	sprintf(test, "\t%s\t", name);
-	ret = strstr(boot_snapshot_info, test) == NULL;
+	ret = strstr(boot_snapshot_info, test) != NULL;
 	kfree(test);
 	return ret;
 }
-- 
2.55.0

