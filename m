Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478746;
	b=EYa3DXpbUmcQg0rs1kYBfvN6JThdvi2BHQ54hrRLEMW+u9DcqKZIGFkAQXWzznALLELx
	 Dzsaca72a7ScoNCbnTLPStUnFX8KCYCNToDx/GxpBRebrHV52Qiq76anJDBu54whXVCAl
	 rpjVqD9r0JN3nHqnqq2M7iJP/rZNn2xtTja4vrY+5cHPKtfHyeiodHNSvB258NXLJ1PaP
	 3XPM4fF8dMKjUeK8w9Yas/jFl7igOdCYaBXprAwJt3ter7wT3v4AKPc2KBkmIx5JQHs6z
	 3G6mxfDKijn2xthWSGa6gqmRQ1+5V9iDCKL5ukDAgTarI96yhlWmsryHh89jZ6lnBQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=DDSpPaCXZjYd7aIPjE0UN+L4pk+P6zGuxjYvIbkRuzs=;
	b=39Y5dFgs0Nk39ZEA4u7eJvaw34Bzann/a3FVTrFuEgpBLvzHjCc/T+gBX+QOoPDv3rqt
	 mS3Y2kMMRf7egE7CigkSo1YA60FIP4l2fIHQB21SbKm6nw8S6CMeh0mISDVI2qQ6DAUYb
	 bGxpGIDKkfCyiDFLH2kaKnFWTn8I4LFoaFbkn+GM3KNfiWNhgOLFe8SFMkrewxSbgmyy2
	 OZINpw3+1/SGVVVRkvrKYgrMkatyFU7aca/5Qk4VmEHcE871ffSCzqDmsQKxyXy4n7Y0z
	 SDuG3VoMmpoihEqhHS2PcRFUPo19DKZggR51Ws4gc10pOI/na/nI9+C1SL7uO+SLSPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mh9sAk+s;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51906606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51906606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tsehanlin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mh9sAk+s
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-4a72bcd6599so300612fac.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478745; x=1798083545; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DDSpPaCXZjYd7aIPjE0UN+L4pk+P6zGuxjYvIbkRuzs=;
        b=Mh9sAk+sPHWVcNWe/vteHV6NdHYedQqI4U6XDyaxg1d2dseXwB+/KcjOU4ncz81t4+
         tarpDA1qm6Rl+UWQsaegyQfKdPE2xXsk5/4kMDb5qwt6XvIEsYNUnXlHAE9YYgSokhFD
         Tl5s9w+rOVa5Q8TVyMhREyncXpTOZdMXEs2iTl6cu+++MtLmX09HiPHzodIt3zJuXhM7
         SSljq0IXXusq04EKv8+7KJrzaHc2wbcpUn0UPcapgVZmAiE1lsrYCHPpoUj41YIJKDqt
         VBpg3bF4oWDl3EPL1IrcXVu3lXj2fmcd52NoYDDcpNEBdwjQ5PREyHCTc0H8vUGh26/J
         6QRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478745; x=1798083545;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DDSpPaCXZjYd7aIPjE0UN+L4pk+P6zGuxjYvIbkRuzs=;
        b=PT2xbqKH6JnrUj9Mpk6kycFSa2VqGVUoLI4Ki4/bg67bzNG0CJD9X60ZyDHv+so+BQ
         4n/GH7RyHaoUTXynbuZfQ75oZkvj78M1Qyx3Rh7yeR5iFfthmFdlw5nATyyF6ljYdUmz
         9v0DSOjfhXXjy3oWEEXUcBqhR9FalQOJT6eigvuz1wTJOF/kxBaN/6kgC33ekwJ1qbMX
         EJdutCS8Bv7UsVB43VmClVfS0HwhHVwPrvripq03bJPB/F6qpjM7qS1q4k0ordipH9ha
         dOoZ6u+r0cn0zECtR+u9CIG6mk6LktinyywoYvOC1eoCc6eKTaHYISGrfihkKs19Nabh
         nkxw==
X-Forwarded-Encrypted: i=1; AL+hErGpBW4D2Hmf895iPXVEklzExYEQxk4nJnyJYrMUgHxKQ9LDTgDAfIvZSVJNolwC8tmDMSZ/xkoyai9O0ho=@vger.kernel.org
X-Gm-Message-State: AB4q+uG53BwEe6UO0DtBjgAk2lRB9JE8q+mxT72QCbcZTUWJ5Cj0x9Te
	eZXIa/csUdHyCCzAvaRhAVJYT80usbKLVguZoJC5yCZ105vL0dRKDvquryb6TLJoZtBx03epuF0
	uR0EH6uN4i1kGkXYRvg==
X-Received: from oadxh6-n1.prod.google.com ([2002:a05:6871:ed06:10b0:4fa:5a72:2d4])
 (user=tsehanlin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:a10a:b0:50a:7149:3ae5 with SMTP id 586e51a60fabf-50c8cc8541amr332894fac.23.1797478745159;
 Wed, 16 Dec 2026 19:39:05 -0800 (PST)
Date: Thu, 17 Dec 2026 03:38:39 +0000
In-Reply-To: <20261217033839.4044509-1-tsehanlin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217033839.4044509-1-tsehanlin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217033839.4044509-5-tsehanlin@google.com>
Subject: [PATCH v2 4/4] perf/core: Prevent rb->wakeup from drifting behind head
From: Hans Lin <tsehanlin@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, David Laight <david.laight.linux@gmail.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Hans Lin <tsehanlin@google.com>, stable@vger.kernel.org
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

After computing next = (unsigned long)wakeup + rb->watermark, set next
to head when (long)(head - next) still exceeds rb->watermark. This
preserves the normal wakeup cadence and overshoot accounting for records
no larger than rb->watermark, while keeping head - rb->wakeup bounded
without integer division in the NMI path and avoiding an immediate
back-to-back spurious wakeup after an oversized record.

Analysis and this changelog were prepared with assistance from an AI
coding assistant (Google Gemini).

Fixes: adb8e118f288 ("perf: Fix wakeup storm for RO mmap()s")
Cc: stable@vger.kernel.org
Signed-off-by: Hans Lin <tsehanlin@google.com>
---
 kernel/events/ring_buffer.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
index 8715dec98ff0..10d313db284d 100644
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
+			next = head;
+		local_cmpxchg(&rb->wakeup, wakeup, next);
+	}
 
 	page_shift = PAGE_SHIFT + page_order(rb);
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

