Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142076;
	b=d8PbCspG+HwnEyRwS+NyagHBsJC6UO7D9x3YKEaigZIoMVDGBopX3bNId4xfeTqezc5e
	 zxOMQPGji+BLesX3xhwU4vm5iS1WwoMtaqUB9reZ2eHQ/iuQFunBBsXNdPtxiWuEm1VWr
	 7DMFTd5i60FluJLrI+FWkB0NRpYojGSqR4XpKIdM66q+mLpKoVish7SxNa1DPnyNb4wiZ
	 D6XdQtsb9spDpM04kI6xY7HyTnDLk/bFUOImL87C1BnSl3kzMX5klwyr/N45cnuLDBeoC
	 gMSHB9jpPLsnZxIJr9wDfwzriCvopZY4FrLDnEkw/lyNnhunu5AjpFakd6OUBfjnU3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142076;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=H1Vqi2fRqdnnbSlCafjpu9KUU1klidzYQG7eZ9IKG9w=;
	b=QRP46RXxrf95sCuNSIQsnheJ01AY7UJpULKtP9LfkRGkd5WWr6CBZhWzk9KKlZGzS3GH
	 E4JGi1Ka7YXB5KLJ5THLbKtNQGyZqloIm5oH8MORlXDVE2s3Mwpo0hz1bE4kS+c23kgVA
	 SOHIQgAvciHma2XbXjrRXIebxARC8VTFW5U6k/KHc5ptY0+uLWTwlpZBaZMDurKkRXv3C
	 YhfeXzcIZEWe3WX4mmDu6cAxYpue9Oknco4B9UXq0CulcE2Rlx7a+tJpfd++d+WSHCz6m
	 mNAjzdDjyGThpzvor7W0wZY8txPxTSP6rFXrhmmgUtd0utf37Gc1TCf2XnJSlwGgQ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s1qN92PZ;
	arc=none smtp.remote-ip=95.215.58.137
Received: from mta1.migadu.com (out-137.mta1.migadu.com [95.215.58.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B2B606A330
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B2B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s1qN92PZ
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=5J8ISSlSEd0pDT95bh3VI7fgg7KDJcQIgRD6GINT6rw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797142073; v=1; x=1797746873;
 b=s1qN92PZSQumScPU+oDzrEG9y9roGYeCsl/6t+cQGCJTvhkonvvBWHoaodU0YTRCaHrM0wsb
 e2pQja5238EGOYKk8mj6onGe9caondApUUrfD+69Lu0hV/wJYpCKDCjbEMzv7UA16dNUi/tlHBm
 7cW0uzefNjRgGOPXZ9OV0j50=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f6e911533c642994;
	Sun, 13 Dec 2026 06:07:53 +0000
X-Mizu-Trace-ID: f6e911533c642994
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Sun, 13 Dec 2026 14:07:38 +0800
Subject: [PATCH 2/2] clk: Add scope-based enable and prepare-enable guards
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
Message-Id: <20261213-clk-guard-v1-2-acd60d1ce09f@nxp.com>
References: <20261213-clk-guard-v1-0-acd60d1ce09f@nxp.com>
In-Reply-To: <20261213-clk-guard-v1-0-acd60d1ce09f@nxp.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.14.3

From: Peng Fan <peng.fan@nxp.com>

Add guard() helpers for clk_enable()/clk_disable() and
clk_prepare_enable()/clk_disable_unprepare() so successfully acquired
clock references are released when the enclosing scope exits.

Provide unchecked clk and clk_prepare guards, and checked clk_enabled
and clk_prepare_enabled variants for ACQUIRE()/ACQUIRE_ERR() and
conditional scopes. Unchecked guards do not abort the body on failure,
so callers that require successful acquisition must check the result.

Use CLK-specific classes to store the clock on success and ERR_PTR(ret)
on failure. Run cleanup only after successful acquisition so an enable
failure cannot disable or unprepare a reference owned by another user.
Treat optional NULL clocks as successful no-ops, including conditional
acquisition checks, without attempting cleanup.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 include/linux/clk.h | 49 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/include/linux/clk.h b/include/linux/clk.h
index c4c55c91cb83..f5fdf24b6212 100644
--- a/include/linux/clk.h
+++ b/include/linux/clk.h
@@ -9,6 +9,7 @@
 #ifndef __LINUX_CLK_H
 #define __LINUX_CLK_H
 
+#include <linux/cleanup.h>
 #include <linux/err.h>
 #include <linux/kernel.h>
 #include <linux/notifier.h>
@@ -1284,4 +1285,52 @@ static inline struct clk *of_clk_get_from_provider(struct of_phandle_args *clksp
 	return of_dev_clk_get_from_provider(NULL, clkspec);
 }
 
+/*
+ * Scope-based clock enable/disable helpers.
+ *
+ *	guard(clk)(clk);
+ *		=> clk_enable() on entry, clk_disable() on scope exit
+ *
+ *	guard(clk_prepare)(clk);
+ *		=> clk_prepare_enable() on entry, clk_disable_unprepare() on exit
+ *
+ * NULL clocks are supported as successful no-ops. Cleanup only runs after a
+ * successful enable operation.
+ *
+ * The unconditional guards above do not report enable errors. Use the
+ * conditional variants together with ACQUIRE()/ACQUIRE_ERR() when the enable
+ * operation may fail:
+ *
+ *	int ret;
+ *
+ *	ACQUIRE(clk_enabled, c)(clk);
+ *	ret = ACQUIRE_ERR(clk_enabled, &c);
+ *	if (ret)
+ *		return ret;
+ */
+#define DEFINE_CLK_GUARD(_name, _enable, _disable, _conditional)		\
+	DEFINE_CLASS(_name, struct clk *,				\
+		if (!IS_ERR_OR_NULL(_T))					\
+			_disable(_T),					\
+		({							\
+			int ret = _enable(clk);				\
+									\
+			ret ? ERR_PTR(ret) : clk;				\
+		}), struct clk *clk)					\
+	__DEFINE_CLASS_IS_CONDITIONAL(_name, _conditional);		\
+	static __always_inline void *					\
+	class_##_name##_lock_ptr(struct clk **_T)				\
+	{ return IS_ERR(*_T) ? NULL : (*_T ?: (void *)1); }			\
+	static __always_inline int					\
+	class_##_name##_lock_err(struct clk **_T)				\
+	{ return PTR_ERR_OR_ZERO(*_T); }
+
+DEFINE_CLK_GUARD(clk, clk_enable, clk_disable, false)
+DEFINE_CLK_GUARD(clk_enabled, clk_enable, clk_disable, true)
+DEFINE_CLK_GUARD(clk_prepare, clk_prepare_enable, clk_disable_unprepare, false)
+DEFINE_CLK_GUARD(clk_prepare_enabled, clk_prepare_enable, clk_disable_unprepare,
+		 true)
+
+#undef DEFINE_CLK_GUARD
+
 #endif

-- 
2.56.0

