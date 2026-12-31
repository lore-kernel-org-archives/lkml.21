Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678464;
	b=RqJ/FLiHvLJNJmhtQm3bjbiSqvGnyf4YECs0bGU8YllpUMayGKUSiEJNBpIwSSO2qnAr
	 5ULjgagZg+j4mzeBdnOjG1eZ6BKZ/WhsgagYvgU8E7ZDQwVguBYaEjAcX0hfLsNw7Xg6H
	 vSmbu5xJrLDIHdDGtX3LOPr8cvbaT6brCrFnQ+VEmc3kf3yQkO9/fsmoY52rziC9uJJKL
	 YA5wPEFldcDLLs6hLVosFfcn/ipn4EDZTzwNtXREJ14M6RzToo/jKayOGoi9bsgteN/WS
	 4lio1ovQIVk5CjLsTwwNqOnn52CdTgD4PXOcP+S4aPXD4DXLuxEATjWg5noGkrGXQaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2VRg3Xhe5HHcU/rvmYXL7rWXlaH3Xeo8dGkkCwTVdNU=;
	b=d3xYefK/QjyQCUFqoGRBDY2eKF+7qbltfL5ZZ9YLiHJ3naHn6b1ym6nFluChMzCg2urP
	 r+gN2YaKV4cgDtz6SbSJxC4ejSwohPGWLAOnicnIw0b3QUePnX2pEH69m0MQ6wcTJ9FXe
	 vaiNWtCSXYoXQkUMikDal6o5haf0a3x6bwH+hOUbOMaM5yjct9/rOoWF3b7SxFl4szv0V
	 lL/+qDffHos5v2mTNY4t/CYRk9mmUZX4hSv52s1K7RRSXXeR+rIDLRoTqjop7VrKORhDe
	 pJ7SDP9Zui9q5QnaOubFHvzx9CWyGvIWPBsyNIOHNGw0afOJvmdtGkWG7+a4+GC+LQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DbYKGBFm;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2D860A261B
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D2D860A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DbYKGBFm
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-59909719be3so182793b6e.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678463; x=1799283263; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2VRg3Xhe5HHcU/rvmYXL7rWXlaH3Xeo8dGkkCwTVdNU=;
        b=DbYKGBFmN7CLDgZpOuRdYGjU4NE2zRn8k6/zpfn3B0MK9KqKNUZwNrAQ+yczeZbrxG
         WN/LpWbELToeSFYB/T5Yh7tKD3/X+zi1aoe5dEgIlZSdFnfk1AzO7NJ3aEpgbgfWmbYN
         +CcttEPWR2NIUPI2TH4xJ09nuMs3ZHS0KOBdihSJOO8SXcMZamzyywhjaIMs0miTbCQf
         jWJFpXCrR7P/pb5UlNYAT5N2YWOrjxccvQc5zjLZpJs2TZJn82poypIDSbYOOxmaQTT+
         ZcPWAXUOatVr9sHj6XHxYjzve9RKouanuc5FBKfxlUdtv0vaJ+gxbc/2d3VCSjTfftd4
         mITQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678463; x=1799283263;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2VRg3Xhe5HHcU/rvmYXL7rWXlaH3Xeo8dGkkCwTVdNU=;
        b=gA9NShqUXS3dHdKyHxAWAUZtAgG+ZKvFgC4pxezzWfF3znChxyuOiaPswytncZC5nR
         20ck86aRnUTwEnotsObVZzvT/3laEiyj8Qpq7y4Gg6mKU5bFlYGQQbqmfKf68y3Pb2b9
         tV1hEnLuDbA1jkICN1Wla56qBc0in6XeVw+D+Y8eBOuFvEfsEKaxHsYocY4vyV57AKqy
         xpGCn6BuT+YAjv2cgF2sBK0HemmXW9AX3IEIuHwSuDMf7kgx0PL0LtGX3yOHucqadspM
         usrY0RTq+wMYx1amtb0tOIHIdPUGcKKrQkHXiQOLucLcfs79wgU/ximegzTRF/R7qKXU
         elbA==
X-Forwarded-Encrypted: i=1; AL+hErHnpeQdC+uw/XWWOeIVPgIVLY1M9cj3AHiPpwlRYNVctL2sdcN+1hw6WBBfTJRrTZRzOns97ohXVuhhAvk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyxXWWY6JtyrGi9aBToD1eM3/W3Iq2n8/pIosKKGfNmjlIbypO
	Hl/e7Q4gluVs79VOsBh7Gkw3jqvTACPRI4zAxUOmID4hps1LCSdHvW0Z
X-Gm-Gg: AZFdTZcVGTxy8+LWa6EG5P+i5HYK593mkUmRiZo0crouatCPtuNGWdTESGbewM1JsCj
	da79MjKdLj6QnBlMbAtXAaGL4IuTOfsH5BP7l8/zUJY+YsHbV7H5H1rCU71nst1yC4LqjqagFnY
	aEkJAKw14LIp55+L0lG80ovWjgS3nFglgtXEOsdq765njChTRjlbWq6d7OaS4vzd59qSLlfcbi0
	kv069B6S+TYePKsqle9DOWPHbY481JULJ3aKZ0vNsVtDBLCfRK59zh4kTfjgfqaYdg/dyD7W63J
	AVDQuHBAFMxwN/qkG1q+xmsez6L0fiW3hKUeNdV+YsijxVKeqW5z666J2kXbVtWDCZNZz8p5lo0
	lCsDz5llRIV3HtNZUxdA7QFL3IWH0zwQ22mKWK7cVMETFdmIKx42LU5xS5F1jDaoEw4AkDblQF8
	3jvfIYCNUXylwVMnuqmnCegGm1vaB34aEsKEcaa7+JD4+e6lX3KPt+00EOFpam5IwiZK7fHec7J
	2H2JWhsJiWhO+JKMDYKfXIDAZ/O7Kry+VR6TywrO8GVwoc2BAPO1eOuw7Pa4cmh0t+LL6KQzqOi
	blul5LX1/Oag5CMWyo5t9y4Ea1fpPcJkA+E6f9aFz5sZKZQr622J32Img2w/37/8pljtb2vrnci
	zR74U+XNiyFaZppe2l92CsL8E+/hzx73gGY9DDzQIbu2EAAm54lVw8n2Ft5bVVPb35fxhgtqzP0
	pIn8ylNABI19RPjl8QLrXgi9cSaIUtIlPMt/zeaSSlS3Lb7QvM/oZTtqGbyNgx4a/pcORhVPx2Z
	ho=
X-Received: by 2002:a05:6808:17a4:b0:55c:8ed:4db8 with SMTP id 5614622812f47-589a4f9eb93mr26059337b6e.62.1798678463535;
        Wed, 30 Dec 2026 16:54:23 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:45 -0700
Subject: [PATCH v7 18/25] clk: Deliver completion notifications even after
 a callback error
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-18-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>, Arnd Bergmann <arnd@arndb.de>
X-Mailer: b4 0.17-dev

When one POST callback fails, later subscribers on that clock can
miss the notification and keep a lock held or a temporary divider
installed. For example, adf4377_freq_change() can return a stopping
result when reinitialization fails.

A callback can veto PRE, but the result of the change is already
decided by the time POST or ABORT runs. Deliver those events to all
callbacks on every handle, even if one returns a stopping result.

Completion remains synchronous under the clock prepare lock so that
all subscribers finish their cleanup before the change returns. This
can increase the lock hold time when a failing callback is followed
by slow hardware callbacks. For example, each ADF4377 reset poll has
a nominal 20 ms timeout, so several failing devices on one clock can
accumulate those waits. Skipping later completions would leave their
state out of sync with the clock; each callback must bound its own
waits.

Fixes: b2476490ef11 ("clk: introduce the common clock framework")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
---
 drivers/clk/clk.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index ad4b61691f8a..274bb76b76fc 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1954,9 +1954,10 @@ EXPORT_SYMBOL_GPL(clk_notifier_complete);
  * Triggers a notifier call chain on the clk rate-change notification
  * for 'clk'.  Passes a pointer to the struct clk and the previous
  * and current rates to the notifier callback.  Intended to be called by
- * internal clock code only.  Returns NOTIFY_DONE from the last driver
- * called if all went well, or NOTIFY_STOP or NOTIFY_BAD immediately if
- * a driver returns that.
+ * internal clock code only. Only PRE can be vetoed. On completion every
+ * callback must have the opportunity to release its preparation.
+ *
+ * Return: The last PRE result, or NOTIFY_DONE for completion events.
  */
 static int __clk_notify(struct clk_core *core, unsigned long msg,
 		unsigned long old_rate, unsigned long new_rate)
@@ -1972,6 +1973,11 @@ static int __clk_notify(struct clk_core *core, unsigned long msg,
 	list_for_each_entry(cn, &clk_notifier_list, node) {
 		if (cn->clk->core == core) {
 			cnd.clk = cn->clk;
+			if (msg != PRE_RATE_CHANGE) {
+				srcu_notifier_call_chain_all(&cn->notifier_head, msg, &cnd);
+				continue;
+			}
+
 			ret = srcu_notifier_call_chain(&cn->notifier_head, msg,
 					&cnd);
 			if (ret & NOTIFY_STOP_MASK)

-- 
2.53.0

