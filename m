Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324430;
	b=5j0F0svLeF3BgnBp8OXskVWTuU2NlV09KS+apHDO+2/nxodBu+BHjrsyuYNtbCKpesP6
	 +CYWSsfarKxMzn3n7dWhD8X4krQQRMRaX4vGt9pBYyZLMfYj4vT8UTTyz5W9w3XO2mL4K
	 ss7wmsOpPkIGurGdi83+BAibBccxk/W8YbWv5k68uVCp6Uk+w25EbqWgKFfNFTwMgOa5O
	 uDTPOtdwxvBZbMoHhiwChjtos9JALeG+hbeq9j7jxui+QU/vqWL8Txgg3k5W6QAFeGNJJ
	 9FtJwGOGUrh2B/JfhcmE1P+DPXO4L7AJ/H5OIY/1dkNciezGSftubmdX8yJ75kvSpQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/WGL/lXbsOyEolif6o9K6tbkwR2W0GERThjd/FRtP/k=;
	b=fBwJZard2TXcLPJlHzgdw5OdcXCg/uvL/hnc3VRA5w4nMNhsjEI0u+fT6xjgK6e4f+Cs
	 eIALWrF82Qgsu7wKdI0nUi+G47qj6g2+XRafTIN4FpjtTAHXQySM0sa7hYkLHpENJ5C4+
	 1oJx9d62VjzW0FXPiGYbCJ/bbCHbovHyBr0Cd1zBSzT6anPp/XHDoeR5jS8FyRD581fcm
	 9JPuBTR2aQNFkrIVlMmrSIPo+9E9x4RGz0Hs6TUobSzi7uyR30Tmqf6ZPrJYmggJViEqA
	 hzIkCnhHdmGPJ3aAtC5TZz7RUy58aHoIQ1QIhMG34NuD8QQ1Tdd+ZbC5F/bwRgfoXhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TmqBLglj;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B6B60A3825
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2B6B60A3825
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TmqBLglj
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb6bbc025aso723745e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324428; x=1796929228; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/WGL/lXbsOyEolif6o9K6tbkwR2W0GERThjd/FRtP/k=;
        b=TmqBLgljZ5HEuanmgWgvrqlZ78nh8TF03D+TDpq7Tq0tqfrw1XcAmJhABBlvgUd9Zk
         H21BaKNJcPj0z/sxxYJVtBuVoW78eyZVrKBAz6n6UaYxNIVtOJSqJEsjdHheO+7w2uVI
         BQeDllCSRjlQASNaNmVmeeHaM3Y9XtSAq3qjpRs0zV7b3912RoHHrJpjtFN9Bo5lsYFi
         CEbL7GnDlcR6mp1+5Duvvc5mfp/jYLHQWwSTm2Vyqr02WXO7f7UwhVlkfdiTnh9jCViJ
         mlHfxsunIONwnEMIRITRJfvIHIvRjkPhKWAJfsHsJLCQjlM3YomW6s/UgSTvNnlE0509
         tiFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324428; x=1796929228;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/WGL/lXbsOyEolif6o9K6tbkwR2W0GERThjd/FRtP/k=;
        b=VDToJO8ap4kQP1EQ8Kiu+wvlZyhKp8jCClvoRBTqYXBVVyDvbwKCqSeu7XBTyDaSCj
         HkGc86eGSp1wgyYb23f5FfstME+PR2CL3hxt63MpCHOnYCtc51cpTCYsFjB/2mtIJxw1
         QYp0EhrYhPaglukqKvoMyvQXn5Nv//OPSXF6EToIGnDwLH/wRK8eyq1dRsKn/ZCjIfBz
         T+AhNjtf3yPOO+g5yElQkKIbJBs8AnOvH2ppkHWxCZJidiOPnnasWXY7t8qqv+XVJaz1
         phWXgQ/tjnTiPqf+j42b1P6zm3yv71QAHrrsjl54jIBKHNyWCRhA6WjSxBTlxz311KWR
         +gzg==
X-Forwarded-Encrypted: i=1; AL+hErGsQkwA+SP0v8fzrGAZV6ZWwayeG7P9YxJgixqqTye09Wgn0d/pZKyIGcLNJhlp9TGclQxHZxm6r595QX0=@vger.kernel.org
X-Gm-Message-State: APuU4Z87c47Fa13BTsims1mhFi2T6nOXBbc/NggarOobT8+c4bAshvd8
	kNBThoi+ahja/aKo9bFQLOfMmUmA604hYYmKmPICBg8CBe0qaB7isy1L/jZgFQhKbCf/t3ZAuw+
	S7RqH8IUei66pwUR3MpvHWQ==
X-Received: from wmbjh8.prod.google.com ([2002:a05:600c:a088:b0:4b2:3c81:ca])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:37c6:b0:4bb:ddc1:b729 with SMTP id 5b1f17b1804b1-4bbddc1b739mr80628005e9.16.1796324428130;
 Thu, 03 Dec 2026 11:00:28 -0800 (PST)
Date: Thu,  3 Dec 2026 19:00:00 +0000
In-Reply-To: <20261203190007.2431041-1-vdonnefort@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203190007.2431041-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203190007.2431041-13-vdonnefort@google.com>
Subject: [PATCH v10 12/19] ring-buffer: Add kerneldoc for ring_buffer_poll_remote
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Document ring_buffer_poll_remote().

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/trace/ring_buffer.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index 9b8b6133bce8..6c0b700b77dc 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -6935,6 +6935,17 @@ bool ring_buffer_empty_cpu(struct trace_buffer *buffer, int cpu)
 }
 EXPORT_SYMBOL_GPL(ring_buffer_empty_cpu);
 
+/**
+ * ring_buffer_poll_remote - poll a remote ring buffer for new data
+ * @buffer: The ring buffer
+ * @cpu: The CPU buffer to poll (or RING_BUFFER_ALL_CPUS)
+ *
+ * This function polls the specified remote CPU buffer (or all of them)
+ * by reading its meta page to update the local reader's view. If new
+ * entries are detected, it triggers wakeups for any waiting readers.
+ * Returns:
+ *  0 on success, or -EINVAL if the CPU is not in the buffer's cpumask.
+ */
 int ring_buffer_poll_remote(struct trace_buffer *buffer, int cpu)
 {
 	struct ring_buffer_per_cpu *cpu_buffer;
-- 
2.56.1.915.g69d5ec7298-goog

