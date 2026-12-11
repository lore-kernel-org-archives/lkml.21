Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961425;
	b=4IlIGstFJZYGR8y8EzoQ7fXNXUCQVZ3qSyTsO0XDb772tx412e2ywCTlAmMLaCDN+nei
	 Nbgi033yWZxPbu/9D/Pus++rZt+9JFDAAvgLjW8uJOTdxXvRr0DmGmGyfaoWhxlZXfCay
	 2HXuu5qTBHdhNgqVbBKLFc3YkUn+hUlelH3aOHSxq17pS3Jr7Q5P9Td/ooKuNTq0P6XOy
	 j2h1r+drG30UXg1Z8PORLsWDzqhyFCoiPMyKplz996tSneqSn9lWf2Z6McwQn0RBx/ExO
	 x9o2vIZ/+mjCYhj+VLFgdexElPtmaTB+mzfgB3ST5p53OTNIw1NuG+WOxp3uyNf2rcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xGpdwmdI97CdYwNk+ySDjzsx37BxR3svxLp7Cj3A7WE=;
	b=yRDy6dkXVJl9LZ7zPfWA9Mc5YKS5FrCSpKhqiYXA0oR3KYUkliuYzu1KG5i+MV6cKSFx
	 8Pkm+1KLFv7vm3pI9U1+36qFm2ffppJezuYiY+xtkk3PaJjyr7qtIvJyA6WVRQ6XNI4eL
	 UnpJVb9ioa5TRltlvJHJ0LXiKWe+tHWPQLpKzSvgoTlOrjB0swEWREp70rIMnWB3+lDPU
	 kcqpPFKCOvUqaznRNgHLaxZNkTM8tw/qdo2yxvM7G8ane9SwrtSnwkt+BPvWoI+F9JhRV
	 i3rBi5YgRLmns8nFEmUFuxqF0ug3gcdEvUlDkSUbkI7qhZ0o1yFg2l+VGY4zCyZ15NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gY+up9py;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49005606A686
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49005606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gY+up9py
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so357053a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796961425; x=1797566225; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xGpdwmdI97CdYwNk+ySDjzsx37BxR3svxLp7Cj3A7WE=;
        b=gY+up9pyXBEsC+AINcyJ94t2wtCwrHzNzfkO4BwRAg+ssSdsgIShvg3NfD8e43uHVm
         6TmLMP2tVraCNwpwookSaE/8CdUablnJ23gBQ7DJ8vZ3azWIQdxpyI7/7uSPR3a1m9Re
         kWKtgYms4kW5KNk97e8P8jlqQp4su8UIpGCIJb9C3qcjlo9djrVTgxHj1l9Smx3tfAAX
         /TpQOGIAAfwg9gtlusHhkwnR5AXtlDVrkNTscMvv3aevxhjqfbUw9kYIxW8dS2n9ibYL
         mhZqUm/I8LSOIGcCV/Mf7lZqsyjt3FWrIyMV0XrAYi0cN8IbCDFkVjr+sBczjV3g4osP
         GCNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961425; x=1797566225;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xGpdwmdI97CdYwNk+ySDjzsx37BxR3svxLp7Cj3A7WE=;
        b=N0x9k5C0WhbC4AdXGtb1afRHu+Vq1oZp484eQpOqPuqVBXBvK1eS5DBBkQNK2vp8Z7
         rsP11TeNa6uzhJFKfyOMjJcoXO/UQXgZe2FBSK3aFrDNFSXNayL9a2jmfEiAYCxVJXod
         V3JVSC7dtYVcrr2yCt/+gbAQrUO7msKJLCu5mAa3jcDNtUbbMT8wENgNvAofMUvxiZ8a
         Oj/C3zy9Nro/a4yvWJfG/a9q8ItqZY/RTD0X+YH6adcci9zlcjmc0FBKN8vpzNpgHStV
         0W2WmcGPqPgleqEYfjNtFMnarfl+1BdvyvkVHPMnjRlAOdDvWSgFAVOPysWtXn4lGdCN
         DD/w==
X-Forwarded-Encrypted: i=1; AL+hErEoB9eKCZ9GWY6w7PBve6TG/vl7LpTLa4NU0vsDPOpz2TPDo7zNRv7lAQGVV/b4dqmmeCbBr7gBX7eaiJw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ra0fLXglvOr/GCc78b+Kvl4Mc4whwLtz6ZwUG8reUSxveLKgq
	lZTUkRzYbLhAbFAmW9L6CwBvKp3wEEilq+S5+Cz5aHHbcNiz5amGyAunsM48hfRubCw7NJv3m94
	7j+fmzkcVS5JK/ctKUg==
X-Received: from pgby16-n1.prod.google.com ([2002:a05:6a02:6510:10b0:cd8:c6c2:d403])
 (user=tsehanlin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6300:2189:b0:3f9:a7b4:d09a with SMTP id adf61e73a8af0-41f33dbff52mr1358009637.58.1796961424500;
 Thu, 10 Dec 2026 19:57:04 -0800 (PST)
Date: Fri, 11 Dec 2026 03:56:32 +0000
In-Reply-To: <20261211035632.2181390-1-tsehanlin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211035632.2181390-1-tsehanlin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211035632.2181390-4-tsehanlin@google.com>
Subject: [PATCH 3/3] perf/core: Prevent rb->wakeup from drifting behind head
From: Hans Lin <tsehanlin@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Hans Lin <tsehanlin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When rb->watermark is smaller than individual perf records (for example,
wakeup_watermark = 1 or a small watermark combined with large user stack
samples), advancing rb->wakeup by only rb->watermark per sample leaves
rb->wakeup falling permanently behind head.

With the signed comparison introduced in the previous patch,
(long)(head - wakeup) on 32-bit kernels eventually crosses LONG_MAX
after ~2 GiB of drift and becomes negative, suppressing watermark
wakeups for the next 2 GiB of output. Even on 64-bit kernels, an
oversized record (> 2 * rb->watermark) leaves head - wakeup far above
rb->watermark, causing multiple subsequent small records to trigger
spurious wakeups until rb->wakeup catches up.

After computing next = (unsigned long)wakeup + rb->watermark, clamp next
up to head - rb->watermark if (long)(head - next) still exceeds
rb->watermark. This preserves the normal wakeup cadence and overshoot
accounting whenever records are no larger than rb->watermark, while
keeping head - rb->wakeup bounded by rb->watermark without integer
division in the NMI path.

Analysis and this changelog were prepared with assistance from an AI
coding assistant (Google Gemini).

Fixes: adb8e118f288 ("perf: Fix wakeup storm for RO mmap()s")
Cc: stable@vger.kernel.org
Signed-off-by: Hans Lin <tsehanlin@google.com>
---
 kernel/events/ring_buffer.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
index c89b98fb9909..81752f0c1ff5 100644
--- a/kernel/events/ring_buffer.c
+++ b/kernel/events/ring_buffer.c
@@ -237,9 +237,13 @@ __perf_output_begin(struct perf_output_handle *handle,
 	 */
 
 	wakeup = local_read(&rb->wakeup);
-	if (unlikely((long)(head - wakeup) > rb->watermark))
-		local_cmpxchg(&rb->wakeup, wakeup,
-			      (unsigned long)wakeup + rb->watermark);
+	if (unlikely((long)(head - wakeup) > rb->watermark)) {
+		unsigned long next = (unsigned long)wakeup + rb->watermark;
+
+		if (unlikely((long)(head - next) > rb->watermark))
+			next = head - rb->watermark;
+		local_cmpxchg(&rb->wakeup, wakeup, next);
+	}
 
 	page_shift = PAGE_SHIFT + page_order(rb);
 
-- 
2.56.1.987.g2ec0ab4260-goog

