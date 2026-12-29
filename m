Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506116;
	b=NTYO/qOHbbxV7w3rABZYcglSPxtRG6GUM/f3AI5QifodpgUGsTK0Uz57U4IzIHgskOcD
	 GXAc7PVa+oJN+Y7wO++NwsneokIz2SxZLqwz9i10IszworRbbLfDQ8b2rTO1c6WwMyojt
	 l14E1SYLhByzZfq7DzFEtlDqIwIz7cDKQyaviIFoBC5fbTDSLc6NAb0x0J+JwhVx317h+
	 3YVAv4KnLIgoQElMuMrYpSVFTsHOG8dXCs2xUKQDUUVeDdxfVAXgydYgH/OmVUO2XeCdH
	 w7sX9AwE1m4YzQ+HefHx2SQB2xQFm+u8KGi0IC0V+JImwbmFyPlVU9RvuFyOsmdQtsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=F/iJI8Nxew0Mu3V6O2iD0TS7wxZUa2lL5mtz0XSau04=;
	b=OyL/mANqBRkZA3wZ9fotUFPmlcTy7vNzOUXsLcbiAWKe98wPfD0NEbllY7EckX2sH9oz
	 bNvK+uo+U131DDlTZJB4vYJ7/lquaToa6NCxZ4ECtutuo5T5oE8WGaRVsKH8+UdD25dU4
	 ZZmq64W4yZerV8ENiEIj49hux/CBM4JWub4OiGty3p7/eyZ+0jmuYfDm2uleTaMteLOgA
	 RmJ1Gxrt4ac/TnrApHq9toHVI+C8D9hjwQiqq4T4aSAIzGQZzrWPgD+OSN95GJ4vzBsSH
	 vRkxNHnOm2SWdbtwsv9sVZ4wwfMhkt0h9K19KHUxWfMdtmLmKTsC31W392d2SJnkAOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WWPugsqS;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F3C60A3818
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90F3C60A3818
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WWPugsqS
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-6df5e315bd1so6961777eaf.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506114; x=1799110914; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/iJI8Nxew0Mu3V6O2iD0TS7wxZUa2lL5mtz0XSau04=;
        b=WWPugsqSFx3hTtz57keGhNX6oEi5jScMCSsqSRRl0RIQ1di/8Vao/secMTVTWmbPFM
         oVK4Wa8GzVDbvzRt9jop30B+Ej+e/elA999xED0zw/DAh6OFjiaci82c3xUci6KLyR9V
         rnsTpdclcsV/9o8TVIMMO7W02Ofy+zHJPf/1Q2uCvKEQkaLqtBqUlCd8+EQjG/9yZdWR
         snQeyVSiAab/zLzlJy2EACvdIJ+eIYsDFBwZJeNkCXVsSY7wa1Ec336x3B13m3Ud9PcB
         KJP/5Gr+v1N3UlC8FrOtp6qW3NUU/JDtFfBvaxCHgkL7Kok3KGNHkxSANLUdBmfmhSTS
         ibdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506114; x=1799110914;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/iJI8Nxew0Mu3V6O2iD0TS7wxZUa2lL5mtz0XSau04=;
        b=TsKdQJuj9OpnkbqkHMydbbBVPHt3tHgswMQgc/mT9/VzJFz4e4P786ZhqkcT6ZXhBa
         K0GIknI693Y8LXYWm/B/HGAGSnAq0nLDtLLJT0jVV1Ad1otHOP/nVT3ryVpfc/83jXVD
         GLEQAFHqgtd7+Q0Ydun12oC2jFXInvNt2jKS6Qp4QyDTHrjvpSRniK+VEgEjjG5cGJC1
         6mF4CcYq55LGuVmLHlmz09Frz3Vpx0vs81KZCWpS4apmFQbdWReYLwV63kJzVOMVv6Sh
         wL3AlWlIjDaOmQomjWltujnmO/lIegGibOzgUr2p//1aHoD/1+RmpYvu1nnAeCAFLLUE
         FiFg==
X-Forwarded-Encrypted: i=1; AL+hErGobC/NQRvYM/cghs3K2kqwd1AjlYODO9J7/hd+41euWDdmDPyBWY+gmmsNIRzThKBCfYDx739ovgq0nYw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfosI0BVWcSbMxKsuPZnXrkUszsBJTJx/vxl4+p1pz9+d0ldX5
	YUHsxEjD+hWasWVpFfFGro/SMcpvDGO2ChyQ+HnIxaB+wUlK99poz21H
X-Gm-Gg: AZFdTZdbsdFp4GuzKmxRE0Fs7XgzQxG0ZSrP3FFBsI98YHGUospFDmduj87TTAMI/+2
	KGuemTKyXTBAlsJ4Zx+8C9z/3/EvYYURnSZdBUwDu0BPp35VzC8sih1yNon5ryAOOHCUcXmhmQk
	OXvMFMzmE6X6tjQcBNHjWj0dER7UShx1HW100Q2fDgsRJIwhwG1qXdV7/dY41rputurqJLyeEMW
	mO/0Z9AAGkA1C+qS9pcaexKVOUvRbtYnwAcm0GzdsYD2e87F/zuL4OkQJnM9KJhc6rs29kb/Wuk
	JNz9AdVjS7g/+9hMB4ksAXgpTCBAgdAXtpbRwtPXzOTHVQKbEMN1RYIMibGo7b2WWCk9NDQNXEy
	Vgg3zM5cTEsGUs5NQ3o02rfzMpXwo9bcE6T/iI8/QKGwUpBQiPDh+ncjmyT81oS9zhMLAy/SyUi
	HNzG4lxeyzcILZqy5YZZfu047/q0Yu0iWjvvmSkF+F5acrbTnXJap5EEGWVl/j7G/L9Wb6rHDya
	xEj7MfQ01fziT520k50IcqniIEJXMJOjX8GcMV9Ab0ClKEae80yUBWsOkinYd14PVKaAn12QRfJ
	Sqfj01JdP1j63gyOjPvPiVf10f/e2prX4FIZ51t90BuykVR6PUiM4WLw7YVrrVfkmSXaBu5jZFr
	NWLofwY1wf1VBaKNk2IonvbkJCjLySQHZvdBt24/5Bt9BPe7IFmCTtYXcfbu5B+ew8ABTwAnm9e
	zB8wDHmoXQXgZr0menYa+4lPACLDmXPUOPtgHvZ5nqN/2tqv5RfOfpH88aCECW1c89sMK8cNsml
	woM
X-Received: by 2002:a05:6820:6ae5:b0:71c:58fc:2aa2 with SMTP id 006d021491bc7-73ac49a2e7dmr15059653eaf.20.1798506114579;
        Mon, 28 Dec 2026 17:01:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:24 -0700
Subject: [PATCH v6 17/25] notifier: Add an SRCU call for events that cannot
 be vetoed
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-17-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

If a clock notifier returns an error on completion, the SRCU walk
stops before later subscribers can release locks or restore their
hardware. Only the preparation phase of a clock change can be vetoed.

Add srcu_notifier_call_chain_all() for events where the caller must
ignore callback return values. Share the existing notifier traversal
so both forms use the same locking, callback checks and tracepoints.
Keep the stopping rule for all existing interfaces.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 include/linux/notifier.h |  2 ++
 kernel/notifier.c        | 40 +++++++++++++++++++++++++++++++++++-----
 2 files changed, 37 insertions(+), 5 deletions(-)

diff --git a/include/linux/notifier.h b/include/linux/notifier.h
index 4eeae9741a6e..638bdba01bcb 100644
--- a/include/linux/notifier.h
+++ b/include/linux/notifier.h
@@ -181,6 +181,8 @@ extern int raw_notifier_call_chain(struct raw_notifier_head *nh,
 		unsigned long val, void *v);
 extern int srcu_notifier_call_chain(struct srcu_notifier_head *nh,
 		unsigned long val, void *v);
+void srcu_notifier_call_chain_all(struct srcu_notifier_head *nh,
+				  unsigned long val, void *v);
 
 extern int blocking_notifier_call_chain_robust(struct blocking_notifier_head *nh,
 		unsigned long val_up, unsigned long val_down, void *v);
diff --git a/kernel/notifier.c b/kernel/notifier.c
index 55fbd2be7407..c3cc844a3f9f 100644
--- a/kernel/notifier.c
+++ b/kernel/notifier.c
@@ -52,7 +52,7 @@ static int notifier_chain_unregister(struct notifier_block **nl,
 }
 
 /**
- * notifier_call_chain - Informs the registered notifiers about an event.
+ * __notifier_call_chain - Informs the registered notifiers about an event.
  *	@nl:		Pointer to head of the blocking notifier chain
  *	@val:		Value passed unmodified to notifier function
  *	@v:		Pointer passed unmodified to notifier function
@@ -60,12 +60,13 @@ static int notifier_chain_unregister(struct notifier_block **nl,
  *			value of this parameter is -1.
  *	@nr_calls:	Records the number of notifications sent. Don't care
  *			value of this field is NULL.
+ *	@stop_on_veto:	Stop the walk when a notifier sets NOTIFY_STOP_MASK.
  *	Return:		notifier_call_chain returns the value returned by the
  *			last notifier function called.
  */
-static int notifier_call_chain(struct notifier_block **nl,
-			       unsigned long val, void *v,
-			       int nr_to_call, int *nr_calls)
+static int __notifier_call_chain(struct notifier_block **nl,
+				 unsigned long val, void *v,
+				 int nr_to_call, int *nr_calls, bool stop_on_veto)
 {
 	int ret = NOTIFY_DONE;
 	struct notifier_block *nb, *next_nb;
@@ -88,13 +89,21 @@ static int notifier_call_chain(struct notifier_block **nl,
 		if (nr_calls)
 			(*nr_calls)++;
 
-		if (ret & NOTIFY_STOP_MASK)
+		if (stop_on_veto && (ret & NOTIFY_STOP_MASK))
 			break;
 		nb = next_nb;
 		nr_to_call--;
 	}
 	return ret;
 }
+NOKPROBE_SYMBOL(__notifier_call_chain);
+
+static int notifier_call_chain(struct notifier_block **nl,
+			       unsigned long val, void *v,
+			       int nr_to_call, int *nr_calls)
+{
+	return __notifier_call_chain(nl, val, v, nr_to_call, nr_calls, true);
+}
 NOKPROBE_SYMBOL(notifier_call_chain);
 
 /**
@@ -654,6 +663,27 @@ int srcu_notifier_call_chain(struct srcu_notifier_head *nh,
 }
 EXPORT_SYMBOL_GPL(srcu_notifier_call_chain);
 
+/**
+ * srcu_notifier_call_chain_all - Deliver an event to the entire SRCU chain
+ * @nh: notifier chain
+ * @val: event passed to each callback
+ * @v: data passed to each callback
+ *
+ * Use for completion events that cannot be vetoed. Ignore all return
+ * values, including NOTIFY_STOP_MASK, so every callback can clean up.
+ * Callbacks run in process context under the chain's SRCU read lock and
+ * may block.
+ */
+void srcu_notifier_call_chain_all(struct srcu_notifier_head *nh,
+				  unsigned long val, void *v)
+{
+	int idx;
+
+	idx = srcu_read_lock(&nh->srcu);
+	__notifier_call_chain(&nh->head, val, v, -1, NULL, false);
+	srcu_read_unlock(&nh->srcu, idx);
+}
+
 /**
  *	srcu_init_notifier_head - Initialize an SRCU notifier head
  *	@nh: Pointer to head of the srcu notifier chain

-- 
2.53.0

