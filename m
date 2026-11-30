Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043380;
	b=P2RWT6k+UfmmoKFZe31Ev9XcrlsxT7efEZj9Y8iVCFLuJBApHWdyUb1s7oD31T6QrP3w
	 wGI2x67bdW590FMOm7uZ/hzeX43CQzhiXJepWgAkeZyB52KbPpQx7l6LAQyXrwY4Y/dKB
	 7GZ/8+Gi8XhnMQqcrJBLHrQlVm2sdCCzOZNYNcSJ6gOga3uEohnmdN2+dF16yJkZQGr8L
	 qT3S/c9zR3F+dQAT5F59RaxY+9HW6OFtsR9Q7yLW/FAy7an2pit60J9hc9kAjeZwXiDou
	 3UUZDeCIGDQqLw1u5gUc4TUW0e9tGW77Rf+G/W4ESN3lyo3tgwdXf5gz2PNdDPFPWxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1ZW+FRdzvT/p/aouMIfUaY9GOcbpuSIFHLcP+36Vm3Y=;
	b=WQht5agKJwsvsU9upn8jhsRFgIotehlHATkPufLBDBzV70l6aM85SRa6Ym+zXzl0bdRR
	 HN5N9IJX5J31t5QVp8gTHtIUXxns29C51OTghBYmNlkrQLSIIsUq6JK9MYIXwAbtbBFYi
	 CsmYc/9iUO6of5KoalXSaiqnoY6XiOR4J1KkVcQjzCfFfI8V8JLQg9bYlU+kXAtQkYrnQ
	 bOSyfBbeWkPRfVtZeiIpXG4TDZWtUYW1S8r//zTXfhSdQiIgulsfEOHZb+gcqCzfg0fSp
	 aZuSGoBIQ5WYlCNQ+yYLV4vZYbfKdlZXDe8Yiqc5v3rh3OpuOocPJvGAlOV0MVI/XHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Dl5fk+ON;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3755660A3819
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3755660A3819
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Dl5fk+ON
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so133020125e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043378; x=1796648178; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ZW+FRdzvT/p/aouMIfUaY9GOcbpuSIFHLcP+36Vm3Y=;
        b=Dl5fk+ONECWquD7rH8fqTm0IwJI7Nsa3flUb74FKSe0Yg9UILPjz0gVwcKkY6y1c1v
         Psol09FdxC0lutFx1mDyK13x73VmGuLsesjV2YnSM4EwJfW9upMcUurH2/zHMAwz58tn
         xeUV4iyWoL+1BTil2TiSE8HIUHFSDruXxi6q9GNoobUV5mrbJcJ7YR4sBtu/gesQR4Q8
         4sJ83Jr1Jim0dR9RYYve/i1P5WcqgkuISrgJjQ9FJpbEhC0QBBLYdQ7GHRHDDhlzSuBZ
         r6zKguF2tusY0hXe/2H/W9kugw5XHukEvL7jIfa18xmADGSpZ4mQSk48oJPEH2xUhHkn
         BnLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043378; x=1796648178;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ZW+FRdzvT/p/aouMIfUaY9GOcbpuSIFHLcP+36Vm3Y=;
        b=H8LOUYMrQmmyonV4fYv2sFSyrbdhE8IjTeXO6ArkesPi11ecs0VqQYxIB8lxSzLYLX
         LQo7jF+A9Gm/k+mBpj/owifUnE3CKDwP7vhchR42weTRbX8NXVfHuKo8mnpn5M/3nAtM
         qRvrQNr6MO+N7kNg5ATZcMRYI/snCNvEAMRZ7e0VQvIKFh//sq/RHh5aN786Tgkpaoig
         lxo3CIQhZU4L41rRbL3iehkiCOtTmFtbpwDgLCPJr2Q5MapLBGYv8rbrpqNxd5mE0jfd
         MPdkGiLNzoFuuLiX/99+GC49sTXM2RoHo9A3cvXzMNGCeH0pbGmjQ79B31IWMFETnjvX
         O6xQ==
X-Forwarded-Encrypted: i=1; AL+hErH03G4/nsvHfWp42/NZAgVI1VxpBOiz21iNJbVtCxWj/VcAuJHcH+isxkwiZZXaYz9LKLzVh8cm0KYqwAs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gvUCCTVAbZnKgy/RbLwgzCANL3dnTLzmvgVw/baSTCyhi4VWt
	sG+AWkLpzlgKlFvJ74hPueSTcv3jAGXBMnI0riFY4L74CE8WA91fJ7wkYE4S2vfo84g=
X-Gm-Gg: AZFdTZfzWVKbR1R8lZAFy/bUx9c3Oab5SYXRMhMG+LJuzN7XyWg7OY0a3Fltl3ggEau
	kCvRCJxYl0P5iESTKfOMauIm9CWHq7qHlUnMDP98PkyvU8yADYvsDMhAzQ2fqk0DwBD2e3NSKrm
	FCrfzt5XTtFUIVOzBTTNv2NMLSAQRisy7rznGWHI/Zm50kkmOrVqWjCp9RDXWs5qbPfrOMs6mDT
	BNuO/hMYvI49aNmCPzZWtLD0Jh33NbD0HNxNuajJWq6cKxRNRKJ3fpyo2RKjMfoManRhLDQT/kH
	I6yAgX8+2/eHKpf1Ul/XTbF382TA5klYRpTI9aKiwpQEpGY9caONEqex3V9iQbCGSqdxQHHWjoe
	vENzd4jmGPLvkd+o/ER16WWguIga/iLspaTt+QCmrQSsxK4Fn26D9XWaXUbSwxVNhOdM9Xnewwj
	n7pEMr6LSqBGXB76udsN+/hS8HbLkUz2LlwCu6jwFd0uqFa3SmhE+wDapT7FAB/8z+1gpdBzdg8
	Iz+lp8uYHlCy+F22+7PdflQ/4KJ081hpkNdzQwndOK6mMSKOzqqiudn7hzzs5UzMRRCqwRmOW2U
	8UXqqZ90oM4/6jtM2Fg3YbsH6B8sgb9n
X-Received: by 2002:a05:600c:8b6b:b0:4bb:5e8c:13bc with SMTP id 5b1f17b1804b1-4bbba61a187mr167846235e9.7.1796043377682;
        Mon, 30 Nov 2026 04:56:17 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:17 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:27 +0000
Subject: [PATCH v5 15/19] perf auxtrace: cs-etm: Capture wrapped snapshots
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-15-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

find_snapshot() isn't implemented for Coresight, so when a wrap occurs
we only save from offset 0 to current head, modulo buffer size, rather
than capturing the whole buffer. Coresight drivers currently use a
monotonic head pointer even in snapshot mode, which gives a lot more
information for taking snapshots than a wrapped pointer. It means we
don't need to search for data at the end of the buffer to guess if a
wrap has occurred, and we can go back to saving partial buffers after a
wrap by checking if the next size to take is less than the buffer
size.

The drivers will always be able to generate a monotonic head because
TRBE has a bytes written counter, so even if we stop generating an AUX
record on every overflow, we can check if the counter indicated an
overwrite and offset head by a whole buffer size if it wrapped. This
forces userspace to read the whole buffer rather than between last and
current head. ETR and other sinks use software double buffering, so can
continue as they are.

Add auxtrace_record__monotonic_find_snapshot() and use it for Coresight.
A monotonic head can't be auto-detected in the default find_snapshot()
by checking if head > buffer size, because before the first wrap a
monotonic head looks the same as a wrapped one. The search would then
falsely detect a wrap when head is near the end of the buffer, and the
wrapped pointer fixup moves 'old' and 'head' a whole buffer ahead of the
driver's head. With a wrapped head that doesn't matter because only the
offset within the buffer is used, but with a monotonic head the next
snapshot would either save already saved data again or drop up to a
buffer's worth of new data.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Reviewed-by: Adrian Hunter <adrian.hunter@intel.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c                  |  1 +
 .../perf/tests/shell/coresight/raw_dump_stress.sh  |  5 -----
 tools/perf/util/auxtrace.c                         | 23 ++++++++++++++++++++++
 tools/perf/util/auxtrace.h                         |  4 ++++
 4 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index 5e7d09b7170c..84a5d7392a5f 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -922,6 +922,7 @@ struct auxtrace_record *cs_etm_record_init(int *err)
 	ptr->itr.info_fill		= cs_etm_info_fill;
 	ptr->itr.snapshot_start		= cs_etm_snapshot_start;
 	ptr->itr.snapshot_finish	= cs_etm_snapshot_finish;
+	ptr->itr.find_snapshot		= auxtrace_record__monotonic_find_snapshot;
 	ptr->itr.reference		= cs_etm_reference;
 	ptr->itr.free			= cs_etm_recording_free;
 	ptr->itr.read_finish		= auxtrace_record__read_finish;
diff --git a/tools/perf/tests/shell/coresight/raw_dump_stress.sh b/tools/perf/tests/shell/coresight/raw_dump_stress.sh
index bea70d825596..c9459ded4cbe 100755
--- a/tools/perf/tests/shell/coresight/raw_dump_stress.sh
+++ b/tools/perf/tests/shell/coresight/raw_dump_stress.sh
@@ -48,11 +48,6 @@ read -r size offset last_idx <<< "$(awk '
 # everything was dumped. Allow 48 bytes difference to cover 3 frames: current
 # frame length, a partial frame and a final empty one, all of which aren't
 # dumped.
-#
-# TODO: for a single snapshot, offset should always be zero. However, we
-# currently output AUX records in snapshot mode when we shouldn't, which
-# increments the offset. Allow for that until it's fixed so we can test raw
-# dumping.
 decode_size=$((1 + last_idx - offset))
 if [ "$decode_size" -gt "$((size - 48))" ] && [ "$decode_size" -le "$((size))" ]; then
 	echo "PASS: AUXTRACE buffer length matches dumped packet index"
diff --git a/tools/perf/util/auxtrace.c b/tools/perf/util/auxtrace.c
index c7c30adc76d3..1a69a102db6c 100644
--- a/tools/perf/util/auxtrace.c
+++ b/tools/perf/util/auxtrace.c
@@ -751,6 +751,29 @@ int auxtrace_record__default_find_snapshot(struct auxtrace_record *itr, int idx,
 	return 0;
 }
 
+/*
+ * auxtrace_record::find_snapshot() implementation for drivers that don't wrap
+ * 'head' in snapshot mode, so it's already monotonic like in full trace mode.
+ * No search is needed, only force a full buffer read if more than a buffer's
+ * worth of data was written since the last read.
+ */
+int auxtrace_record__monotonic_find_snapshot(struct auxtrace_record *itr __maybe_unused,
+					     int idx, struct auxtrace_mmap *mm,
+					     unsigned char *data __maybe_unused,
+					     u64 *head, u64 *old)
+{
+	pr_debug3("%s: mmap index %d old head 0x%"PRIx64" new head 0x%"PRIx64"\n",
+		  __func__, idx, *old, *head);
+
+	if (*head - *old > mm->len) {
+		*old = *head - mm->len;
+		pr_debug3("%s: wrap-around detected, adjusted old head 0x%"PRIx64"\n",
+			  __func__, *old);
+	}
+
+	return 0;
+}
+
 int auxtrace_record__options(struct auxtrace_record *itr,
 			     struct evlist *evlist,
 			     struct record_opts *opts)
diff --git a/tools/perf/util/auxtrace.h b/tools/perf/util/auxtrace.h
index 9d86f8366ad7..980acb2dc687 100644
--- a/tools/perf/util/auxtrace.h
+++ b/tools/perf/util/auxtrace.h
@@ -607,6 +607,10 @@ int auxtrace_record__default_find_snapshot(struct auxtrace_record *itr, int idx,
 					   struct auxtrace_mmap *mm,
 					   unsigned char *data, u64 *head,
 					   u64 *old);
+int auxtrace_record__monotonic_find_snapshot(struct auxtrace_record *itr,
+					     int idx, struct auxtrace_mmap *mm,
+					     unsigned char *data, u64 *head,
+					     u64 *old);
 void auxtrace_record__snapshot_fixup(struct auxtrace_mmap *mm, bool wrapped,
 				     u64 *head, u64 *old);
 u64 auxtrace_record__reference(struct auxtrace_record *itr);

-- 
2.43.0

