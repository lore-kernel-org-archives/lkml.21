Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796490556;
	b=t368J1diifa7qjjhMEA+8Y6DCcylb8Qt2pQaTrbV2RBR304n5PI9CK6GKAXH+CQiDr+N
	 Vm1gq9Im+FnUTtQHXhKIEzLdHJ9CmiTEjiy3EA+q+JlICCRRHb9+aPK4odOk27N1guz1J
	 hzKz76Qca/tp8/gqmvd4d4sZzovLokW6kiPsHuhG1vdtTu0xDqmlwSRZHiLMcWJTX7zWU
	 4DJthk3NtJ62VASKiAJJQQFwZgqkz/osEn00I3eVjj0lBLY6AjIHNDmqfpIqN3dfqwcuB
	 V84QXYBeKsJbr4okZuBBVGNczzcXV8oUKppchX5ZGHi9mCLMg5ipxypRLbTJKLAC8ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2rnriBf1jWYtp29RUL3KuhlLj4+xKmOMU7e9oMMLF84=;
	b=Z6TrrVHC1e+SY8kkTKSvxsNhLc7tVG0lIK4gJeESgzY+Ucor1yRecdGYhtqHKJmurEMM
	 UK7tfD1dUkJ1DhrzsF6S2dJ98H/JDPPUXOwJy/f9eHEZzu+l0KoHQ1aCuXYAo4XRDpSXN
	 DhbTCusBdNkxmPUhziujOWDJBdZSjxm3jsI36QqQkCZ8EP8ZqrXdHHTAyluIGiyeMD89l
	 3NH3XK2ztKe4FBV+YkCXl8Tl//O+m6SWvNAxWOya2dhm6u8VAfHzJKhPjYWX6eaHf6z8g
	 H5MGqxgYvlUV3vr65Pk4MnXpLddiIsVjRPBpK3MICUFOTXsV/l3fWGRs2DOcWo5H1Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QHig2H8w;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D5E606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32D5E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QHig2H8w
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so670690eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796490555; x=1797095355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2rnriBf1jWYtp29RUL3KuhlLj4+xKmOMU7e9oMMLF84=;
        b=QHig2H8wymXZ+pNlK8C/1S/5YDdBlARF4NfSMAhhp4ksimwfMWOe8xWZUSqK8f7MIs
         gCRYg4xu50ohE6T8cVsv+opAAtZPzGgjOGvFWudUlZqpUwfrtNdUJwr9Z7vtfC/CmxfU
         iRxpJZPPGzeOeFM/nzRn9AfAmQlnJxqs8pXXE8yNqy19ZJ4n6syl21JytzJwFDfScoOa
         F7BDe0cqK8r9HEa5vTvwXS84jf5zkWQeLFgNah17bOc6qGiG20BBT5SyS/wwbnMr/Ih+
         fzCJJQFpCr1YKHx+B1AMx+LItw7ZHhspuggwXxoqXgwiqt87YknxY31hYSKyamSIw2fi
         HIyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796490555; x=1797095355;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2rnriBf1jWYtp29RUL3KuhlLj4+xKmOMU7e9oMMLF84=;
        b=cgVEoKf3E8dde1hi1vkbTkpFvaeJbnTp8jZtfnDJw2K7EivB+Arc9SDKF5rKnkgbgu
         luCDKwYmsftdJllPdL2AcZr83ztp5aZ4rFoEwzQNoE6VXt1E/PvPxIHmD5mUlQT+5CFy
         UMUgC+j58iTsmSp6EPfwly/SDGonfVCAFRApz4XiT4+Nr3o5pcYvXgWneWcSTnBapxRs
         /3+j/gO1w2LA0qMTV9i9eA4/kvjrZoWKezvKGpazldyvK0hPBmR2kaa0tjywPTP3X8j9
         XIhDyu17i1/5vPm5crIsDGeYumhASYRUwNIFkIALN8Sl0t0hnrm4E45PZUhIOy7P/LJ6
         Y2Yw==
X-Forwarded-Encrypted: i=1; AL+hErFScfOVKZPrG9PTDOHLDJ+bMyPrQvcML526y56G0zKRoV3PLIIxpZxVTSIX3VD3TaBhPAtlx8lUkmB/tG4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUmPAvTfxoSWC15BzRrVVtU1RPe5mp+oUoivTOyymhNHdwksHf
	0K0OILb7YASiCNnUoKpgQz2VtCpue0D96EBEukrL4A3tFWuxCSGTnjEq
X-Gm-Gg: AZFdTZevgZgI3ob0yGJ9k9mnOcd0T2qtNYgfuv1698W0NIcOBzitAtTggFD8Ly63dW2
	3L9KARt2cglrWs2axHZHaacHf2yC4xlmGE0eYGIb7JdOBeZTKWIZkDEBCKghY/AzcM7yL8NT6KO
	mGOzgMHWdGAWG0vhQIpGXJEOt0s6c6IwzSErnxFPfTN21RN+5z7/W699ERZv4NCmS+pbCf6IDWP
	YEhBPk6h8Vj0zFphA3wKpMhuh8prfirMwEm8vHxuaLUYZ3SK0RYqqhN9X7D0wfG6uQibL5bm3jU
	P7ZTarBmvGBzY7fPxn9TPsxZwoFWh7Tfu68Yg+M3qKxhMko0/E9GFdhPAPdMoqrkexkvvCmNpkv
	yqpN/grV7T5D4TntHHh3rkXzRdD1gUfPxZRMg9WcOOnnhQM6z+669mfH1y9gIDU+aXcVF98KSTS
	CSW9J0z9I2BD0YyX9gBxjYemPtUr6MsQitboYPpCjhfgT3+opKUzYejjrd5zHRjsZ11nrwPVU24
	jl0PcEKsDCmXooslsKakwi+C98pHPlGZYGtqPbwUp7RALJYFO5jId3Xc/Cu2JTrwOe4EpRoz2v9
	XevZgzQc9qb7/sGGG4lMTHvQP8rREdtQQtaoP+1ICmhHqYCinrI3KR+7onKv8y0XinQmf0JDOCF
	B0A==
X-Received: by 2002:a05:693c:8206:b0:382:8358:9e03 with SMTP id 5a478bee46e88-38752127cacmr6163533eec.17.1796490555151;
        Sat, 05 Dec 2026 09:09:15 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm29414768eec.7.2026.12.05.09.09.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:09:14 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Markus Metzger <markus.t.metzger@intel.com>,
	co+a3fa2401636b2e85@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH perf/core] perf: Save callchain->nr in perf_sample_data
Date: Sat,  5 Dec 2026 09:09:04 -0800
Message-ID: <20261205170903.4178905-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

get_perf_callchain() releases the per-CPU recursion slot via
put_callchain_entry() before returning, so a same-context callchain taker
(e.g. a kprobe or BPF tracing program) on the same CPU can reuse the
entry and overwrite entry->nr.

perf_sample_save_callchain() folds data->callchain->nr into data->dyn_size
for ring-buffer reservation and discards the count, while
perf_output_sample() re-reads data->callchain->nr without READ_ONCE() to
size __output_copy(). A rewrite between the two reads either writes past
header->size into neighboring ring-buffer records or under-writes and
corrupts record framing. For example, with a kprobe perf event on
perf_output_copy() taking a callchain in the same hardirq context:

  header->size = 48 bytes (reserved nr = 2)
  copied       = 120 bytes (copied nr = 11, +72 bytes past header->size)

Read data->callchain->nr once with READ_ONCE() in
perf_sample_save_callchain(), store it in data->callchain_nr (which fits
in existing trailing padding of struct perf_sample_data), and use that
cached count in perf_output_sample() to emit nr and copy
data->callchain->ip.

Fixes: 5622f295b53f ("x86, perf_counter, bts: Optimize BTS overflow handling")
Cc: stable@vger.kernel.org
Reported-by: <co+a3fa2401636b2e85@bugs.sh>
Assisted-by: LLM
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
 include/linux/perf_event.h | 8 +++++---
 kernel/events/core.c       | 9 +++++----
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index b52348eca6ef..db9a8fa947cd 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -1330,6 +1330,7 @@ struct perf_sample_data {
 	 */
 	u64				ip;
 	struct perf_callchain_entry	*callchain;
+	u64				callchain_nr;
 	struct perf_raw_record		*raw;
 	struct perf_branch_stack	*br_stack;
 	u64				*br_stack_cntr;
@@ -1376,7 +1377,7 @@ static inline void perf_sample_save_callchain(struct perf_sample_data *data,
 					      struct perf_event *event,
 					      struct pt_regs *regs)
 {
-	int size = 1;
+	u64 nr;
 
 	if (!(event->attr.sample_type & PERF_SAMPLE_CALLCHAIN))
 		return;
@@ -1384,9 +1385,10 @@ static inline void perf_sample_save_callchain(struct perf_sample_data *data,
 		return;
 
 	data->callchain = perf_callchain(event, regs);
-	size += data->callchain->nr;
+	nr = READ_ONCE(data->callchain->nr);
+	data->callchain_nr = nr;
 
-	data->dyn_size += size * sizeof(u64);
+	data->dyn_size += (1 + nr) * sizeof(u64);
 	data->sample_flags |= PERF_SAMPLE_CALLCHAIN;
 }
 
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4ab3919ac78e..f2e8d1e60720 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -8451,11 +8451,12 @@ void perf_output_sample(struct perf_output_handle *handle,
 		perf_output_read(handle, event);
 
 	if (sample_type & PERF_SAMPLE_CALLCHAIN) {
-		int size = 1;
+		u64 nr = data->callchain_nr;
 
-		size += data->callchain->nr;
-		size *= sizeof(u64);
-		__output_copy(handle, data->callchain, size);
+		__output_copy(handle, &nr, sizeof(nr));
+		if (nr)
+			__output_copy(handle, data->callchain->ip,
+				      nr * sizeof(u64));
 	}
 
 	if (sample_type & PERF_SAMPLE_RAW) {
-- 
2.56.1

