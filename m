Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656452;
	b=MWx8c43Gq8KipveWPesQ9KeTjMfe3Vf0nsvJqM8LFf2CzI73GCyO9TtGXLm6j6PPdCDK
	 nqhHWY0ayo8GlocoSzYPjgwzIwe18Tu+y6qaFfU42lR/H6d+RhwVdBh8raImyluICmEt5
	 MDPRBhMH28stqKXe3L3RUROjDj+oL+Ylq8CdRxJ132vrof1wHhL95pzlBLra+8wyEucPG
	 unG+y28/Z9Hxh/2Ka4kzxzXpyhWUa7Zg2aUxqlT0Hh1EZ05sRN4w4OG0pA2zG5m7ZEbfa
	 2vcN4vmTv8R+p+2T9VEr19f83MHi/rC0A2By3FkrH8Lz2TduHomrga2omProOfUtaVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x1/KE0rWyxyLs9LPZOvLBEiKI8kzOKc0G1N0cOOpu70=;
	b=Q67c+mSHKB1qrXc10oSZD/XcFxLmefdJBqxPcW151FEywMASQ7Wo7qREYdihCFyMb9Xd
	 p/tH+tkC5jrEZrz7trBCOZnhbeIKNO8mc4fIcjAOps1M3H5sN4fN7KKLVn+FjDo/diZUe
	 u1GbUd3bpwgKLMYewpm4sXI0YTXFvro/AGd2QtkCwYi23VSlG5vCkUWk/9DYN4KJLto0L
	 qndWR9+4PkVOeAcLpouccHlmHeYeID0XYnocpgoe+2Vi9XT1dkKvUTzNy5uuD9xkf0xf6
	 AKpV0QJxCtTXgm6a08+M4Qi82CwnuMi1bl85IuvW2tCACme5vsMMeChV90bICjNIFJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=06iH5TI1;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BA3606A33A
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32BA3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=06iH5TI1
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386c71feeeaso4396397eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796656450; x=1797261250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x1/KE0rWyxyLs9LPZOvLBEiKI8kzOKc0G1N0cOOpu70=;
        b=06iH5TI13hNisp8WW92a8Dj3r4M9W4RQYTUegIjJ9E1/DFx8FNBfJvU7ymbdykn+KX
         x10dPGnIfX4utGDJoi1sX6nB3/rKgjY1oXLjtwSGHRbDfteTVTTv08b28cCcVOieTX5l
         yY74xl9/65by68bb0pG7gNQ/Jf+E1j/mSVNwah00eGfVJ4eRqr+BIlGKDbK5ChCs6ywZ
         lk1tB0DpdDhNHh5MIHqxsZf9zVFGm4J3aEbNlCUzuYpMoNjAwhmPhv39Yb3ZboDUOAQU
         6N/yniJpjiFLqFcghXjUuY37pOmEjZIoZGr9/ocEVRDa8kpSoWUznlpWXGjVp0wHZ/hx
         xyJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656450; x=1797261250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x1/KE0rWyxyLs9LPZOvLBEiKI8kzOKc0G1N0cOOpu70=;
        b=SkK9t468JbPHZSP7H2bKgxpxvNDLpdCsp8bennWiwaOlSbOa7VmAeGovu77Ov5o45w
         DgllGR3OEBl18EYDvHbW5yvVp67V4EQWiF5ROkrw9sNtE45sBLlv3gDELcB+4dlLsUnr
         wEVYCqKPzOciFFrKlmtBe2YSeWUyqtksQcB3BIOjWpnDnlRhBI0RJx4kFprPMII5Fm8E
         T6vWkilqk0cuyltQHXCszrGPF0HChXjKtToBKbKc8aCMbIRbsSN/kFWDPjnl7h6HAv1D
         F/skO7lZXSIwhTKXYOMe1/deYQRMfmz1Vqnbtk+HwVNBAsuS93mvISPpbixRZDB1w1cj
         n3ZQ==
X-Gm-Message-State: AB4q+uHoslWMQ3mUQTxxtQn6u6/hLUWVBSdwD4FFLZZDIH3O9msGsDHI
	QD1agg54qhw+Abbew0apToqVYUyLZtMfbXy3rdJ9cvuzfDFnsSWDwNTzLak/2g==
X-Gm-Gg: AZFdTZe5d34HZEnDLxfOi6pAVglWjXhJpR33rXFUIy6qhQNNTHO9FaBjqAak/E/Y7cj
	Zgc6ylNoR6fMgTGHFiK4OF6PyBF4bFw7hM8m6vhBLpEQtjyyoZrx1KT653v25uFBcDz/Tei/4gd
	nrjUziXgifG3u+jz6jDJ8F1o0k6DnMI1aiy2Y6Vud+L1rYC3NPpnIEqADPzP3rWNJakKOVM+WIz
	4ps3jillBvf9QYYlwM2UJFT5n5FwAk01Gqh8xhM4v+KoEvlMNwSi5bo1f742MjpPYIqCFyYJR1v
	zF0MwlxE56kJqJgPU8X2r2EXfv5kpu44Uts4lxhaneMEVLTI4ykN6iP8pBqcFPyrh+CXTDP3CUk
	zYhn75Iiz1C57maOoRH5e681lEx5HT5i8/aGRoqAp9CiasvjfzCT53LkRxbGrhu+nbgqzdzn+W9
	ddOQlZ+pSvmYWeVKxaREDzoFtu0cxqdGcx2RPnOKmZYKdqWrnk1x6JM+RnN+r4OIh8gUcdB8Mey
	A8NTw8jOXkMN4HdzJ1uH9mEA64fRaZLZSyI38YIKQB7E5Cd5rPCfRoDnMOvSRRVwToq44jOQwqs
	mlXRAmZqw61e2f09Em8pk48wcWqaP1h4IILu8gtPxL+lAfPnVaPoTeMcc7N+dVRggIa/NBfBNBi
	ZbDs1u/4r3/CC
X-Received: by 2002:a05:693c:60d4:b0:387:43db:4d9 with SMTP id 5a478bee46e88-38752174126mr12519927eec.16.1796656449823;
        Mon, 07 Dec 2026 07:14:09 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm42847567eec.20.2026.12.07.07.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:14:09 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Lai Jiangshan <jiangshan.ljs@antgroup.com>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org
Subject: [PATCH 1/2] userfaultfd: remove the unused waken flag
Date: Mon,  7 Dec 2026 23:13:59 +0800
Message-Id: <20261207151400.91251-2-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207151400.91251-1-jiangshanlai@gmail.com>
References: <20261207151400.91251-1-jiangshanlai@gmail.com>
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

From: Lai Jiangshan <jiangshan.ljs@antgroup.com>

Commit f9bf352224d7 ("userfaultfd: simplify fault handling") removed
the loop that checked waken to decide whether to sleep again.
handle_userfault() now schedules at most once and returns VM_FAULT_RETRY
so the caller can recheck the fault.

That left only the initialization and the store in the wake function.
Remove the flag, both stores and the comment about ordering the store
before the wakeup.

Cc: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 mm/userfaultfd.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 65f7399e79b6..086eb9f75481 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -2435,7 +2435,6 @@ struct userfaultfd_wait_queue {
 	struct uffd_msg msg;
 	wait_queue_entry_t wq;
 	struct userfaultfd_ctx *ctx;
-	bool waken;
 };
 
 struct userfaultfd_wake_range {
@@ -2502,11 +2501,6 @@ static int userfaultfd_wake_function(wait_queue_entry_t *wq, unsigned mode,
 	if (len && (start > uwq->msg.arg.pagefault.address ||
 		    start + len <= uwq->msg.arg.pagefault.address))
 		goto out;
-	WRITE_ONCE(uwq->waken, true);
-	/*
-	 * The Program-Order guarantees provided by the scheduler
-	 * ensure uwq->waken is visible before the task is woken.
-	 */
 	ret = wake_up_state(wq->private, mode);
 	if (ret) {
 		/*
@@ -2904,7 +2898,6 @@ vm_fault_t handle_userfault(struct vm_fault *vmf, unsigned long reason)
 	uwq.msg = userfault_msg(vmf->address, vmf->real_address, vmf->flags,
 				reason, ctx->features);
 	uwq.ctx = ctx;
-	uwq.waken = false;
 
 	blocking_state = userfaultfd_get_blocking_state(vmf->flags);
 
-- 
2.39.5 (Apple Git-154)

