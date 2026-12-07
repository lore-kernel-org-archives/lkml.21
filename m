Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618181;
	b=N1gi+FthtCoLI0R30Kn7xB1i6QOiPU55/Qhb5dn2vrsUBmNUrXHmejy/5rFwcuerXyUp
	 MBpdWzyF+gyv2KtZRnekZMzZC3rCk8M7weYtPXbJUHF8R9q7ixN5NPbN/O1ZXp/JJck1p
	 AwOXVUDNnnDcgbj4X2WEK9XbzDbYyUaex4f15ufa1FZZvgsCHafQrw82xmnxerrRsogTr
	 ysdZw+GjTlY+WgwKM5A5z4Oak4mEHlZSIYWqnN7wLeQYIohrB9Qy9m0e6P8kn23DZYdss
	 mEFmSYTu03XKWZSYxFFO85aU1jl7/jlrCx6k21pFuUH27Hg5stNuBfZv6F+cPaUdoTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RsApCmuLWUuhp4nZrBaD5wODKTU8/NR/ZHoYkRvpJ/M=;
	b=bMImQLI/76EVKajupa78Pmt/TJsmLY8HLb4iV7RdDcDdKovvi2JS9O8o/AbMwAh3r1DQ
	 SgbHjkZJXAhGmo8b9PNE+polqd93BIaQzg9FanwkbBCCRsLg1MBqs3iD8qkkXtpinLwtV
	 B1BI3z8IVz4nkZyUKnDVVl6xUn7KG15F8yqVOMxRKQrtgMN8aEwPmUC5nWaeO9DQt8qYv
	 398tjg8WSg4sCk0Up5PfF5iQhjZCdmKYkm9eslVQGFKH4OYgXEk8aW3OR7w2Hv6Lcpbys
	 x1REITVbKLj8N28kfmv1N3SSp4sOpH06IEm2F6owF35wSEhLeY/pxkPCQxYn/N2RGRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Fh/q6DwJ";
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D61606A680
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D61606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh/q6DwJ
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b56c696405so8889583c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618180; x=1797222980; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RsApCmuLWUuhp4nZrBaD5wODKTU8/NR/ZHoYkRvpJ/M=;
        b=Fh/q6DwJUzl4J/tw7IqdZlbL9qS/ifO6U7AYYXjDI+TL6z6QyjS3CiO9YsCKLj9XGv
         lWxfyNMAk7pE1t/4iVwtjUMO5JKDm2cdvnVgZrh+ZCNUQHLtBy0Dwtvb9ubcIGeh1UQZ
         Mqmh9E3lRqxbBIkjSRskOv/M2IoSTQvjIQTKf6X4V/gPNK9+tHDALQ2BZuX4CH7mdmjH
         MLBDJOV8yhIKuO8WZ/xD4zwixzb8U+44EsbuV9ZFrtgE0glzkCcsFa3KYQx4SJbW9T6q
         9TP1S6ATmkznntk8OWFyAW2oFUAnx61qFOlkf/vG3lWybKU6uIQYG752HUBHfaLbeoHp
         zbAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618180; x=1797222980;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RsApCmuLWUuhp4nZrBaD5wODKTU8/NR/ZHoYkRvpJ/M=;
        b=WLwH7DvjJjCU+qqDmEH8NZUAEB32TULperEzWoZJE8nI4zC+27iTO0WxbBxqMeiQ1o
         mTwNY/8RF+ApCDX7MT7EIiEONvwyBNySmhOiM5vE3JwT3H+ayCSPm/FVJEr7sTOTMfOj
         516JxEaMpl3rHpOOSgGWNRUZOhQWeH3ghfmjyKCcdBJT/+PZRznmtXnmkkCP5DkoUrmj
         jv2TRT25pi4vXofSrup+ZQf+1zBJOlGPly4AauC7AljFKeQJlfPAjiGz0MKNLkgwJV2f
         /wNZ9WXFPnJF5RcItszet7xbTyKBJ+qv0dBC9q2p/kVX12xtPAz3x4L0Ok3ZKJKK//WV
         Qf1w==
X-Forwarded-Encrypted: i=1; AL+hErEBoNs5ISInRjNuvo6kmqGgqhtTh37yk4vBw3OeoQYjvVC84fW7hD41HTwOlJevp41+d1JKHA3LbTw688U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/315nroMB0NDR/9QboJh9C2rp0bPwip5mPeMPu9pY7MI9aAFe6
	Wup2f+A4/+G6s0NPEigFwd4XRHLJFiD1h5YhEb4RBSh1tCqfnWl9VjZlJ9q3atvPPzPfawssVRl
	zza6cB0Lr+Q==
X-Received: from dldyr19-n2.prod.google.com ([2002:a05:701b:4513:20b0:1b0:4179:ee84])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:845d:10b0:1b5:8a6e:8791
 with SMTP id a92af1059eb24-1b5d70c0d8cmr11157797c88.7.1796618179806; Sun, 06
 Dec 2026 20:36:19 -0800 (PST)
Date: Sun,  6 Dec 2026 20:35:30 -0800
In-Reply-To: <20261207043534.1163844-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043534.1163844-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043534.1163844-13-irogers@google.com>
Subject: [PATCH v4 12/16] perf pmu: Probe user-space mmap capabilities
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Extend perf_pmu__probe() with probe_mmap_caps() to inspect the
perf_event_mmap_page of an opened event on the PMU.

Record whether user-space counter reading (rdpmc on x86, mrs on arm64
with format/rdpmc=1) is available in sysfs/sysctl and enabled in
cap_user_rdpmc, verify whether executing a self-read via
perf_mmap__read_self() produces non-zero advancing counts
(rdpmc_works), and record pmc_width and cap_user_time /
cap_user_time_zero / cap_user_time_short support.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/pmu.c | 150 ++++++++++++++++++++++++++++++++++++++++++
 tools/perf/util/pmu.h |  25 +++++++
 2 files changed, 175 insertions(+)

diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index a94f4192047e..4407b0ec5e6d 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -1,4 +1,5 @@
 // SPDX-License-Identifier: GPL-2.0
+#include <asm/barrier.h>
 #include <linux/list.h>
 #include <linux/bitmap.h>
 #include <linux/bitops.h>
@@ -4126,6 +4127,150 @@ static bool probe_format_pack(const struct perf_pmu *pmu, struct perf_event_attr
 	return true;
 }
 
+static bool probe_mmap_read_self(struct perf_event_mmap_page *pc)
+{
+	struct perf_mmap map = { .base = pc };
+	struct perf_counts_values start = { .val = 0 };
+	struct perf_counts_values end = { .val = 0 };
+
+	if (perf_mmap__read_self(&map, &start) != 0)
+		return false;
+
+	for (int spin = 0; spin < 10000; spin++)
+		barrier();
+
+	return perf_mmap__read_self(&map, &end) == 0 && end.val > start.val;
+}
+
+/*
+ * Probe user-space perf_event_mmap_page capabilities, including user-space
+ * counter reading (rdpmc/mrs/csrr), counter bit-width, and user time fields.
+ */
+static void probe_mmap_caps(struct perf_pmu *pmu,
+			    const struct perf_event_attr *base_attr,
+			    pid_t pid, int cpu, unsigned long flags)
+{
+	struct perf_event_attr attr = *base_attr;
+	struct perf_event_mmap_page *pc;
+	long page_sz = sysconf(_SC_PAGESIZE);
+	bool has_rdpmc_cap = false;
+	bool self_mon = false;
+	int fd = -1;
+
+	pmu->probed.rdpmc_sysfs = -1;
+
+	if (page_sz <= 0)
+		page_sz = 4096;
+
+	/*
+	 * Use access(..., F_OK) rather than perf_pmu__file_exists() (which
+	 * tests R_OK): x86 exposes sysfs rdpmc with mode 0600, so non-root
+	 * users can still see that the file exists even when unreadable.
+	 */
+	{
+		char path[PATH_MAX];
+
+		if (pmu->name &&
+		    perf_pmu__pathname_scnprintf(path, sizeof(path), pmu->name, "rdpmc") &&
+		    access(path, F_OK) == 0) {
+			int rval;
+
+			has_rdpmc_cap = true;
+			if (perf_pmu__scan_file(pmu, "rdpmc", "%d", &rval) == 1)
+				pmu->probed.rdpmc_sysfs = rval;
+		}
+	}
+
+	attr.disabled = 0;
+
+	/*
+	 * Architectures such as arm64 and RISC-V control user-space counter
+	 * reading for core PMUs with a sysctl rather than a sysfs rdpmc file.
+	 */
+	if (pmu->is_core && pmu->probed.rdpmc_sysfs < 0) {
+		int uval;
+
+		if (sysctl__read_int("kernel/perf_user_access", &uval) == 0) {
+			has_rdpmc_cap = true;
+			pmu->probed.rdpmc_sysfs = uval;
+		}
+	}
+
+	/*
+	 * On architectures such as arm64, user-space counter reading must be
+	 * explicitly requested via format/rdpmc (e.g. config1:1).
+	 */
+	if (perf_pmu__has_format(pmu, "rdpmc")) {
+		struct perf_event_attr r_attr = attr;
+
+		has_rdpmc_cap = true;
+		if (probe_format_pack(pmu, &r_attr, "rdpmc", 1)) {
+			fd = sys_perf_event_open(&r_attr, 0, -1, -1, flags);
+			if (fd >= 0)
+				self_mon = true;
+		}
+	}
+
+	pmu->probed.rdpmc_available = has_rdpmc_cap;
+
+	if (fd < 0 && !pmu->is_uncore) {
+		fd = sys_perf_event_open(&attr, 0, -1, -1, flags);
+		if (fd >= 0)
+			self_mon = true;
+	}
+	if (fd < 0) {
+		fd = sys_perf_event_open(&attr, pid, cpu, -1, flags);
+		if (fd >= 0 && pid == 0)
+			self_mon = true;
+	}
+
+	if (fd >= 0) {
+		pc = mmap(NULL, page_sz, PROT_READ, MAP_SHARED, fd, 0);
+		if (pc != MAP_FAILED) {
+			u32 seq, idx = 0;
+			u16 pmc_width = 0;
+			bool cap_user_rdpmc = false, cap_user_time = false;
+			bool cap_user_time_zero = false, cap_user_time_short = false;
+			bool got_caps = false;
+
+			for (int tries = 0; tries < 10000; tries++) {
+				seq = READ_ONCE(pc->lock);
+				/* Order pc->lock load before mmap capability reads. */
+				rmb();
+				cap_user_rdpmc = pc->cap_user_rdpmc;
+				pmc_width = READ_ONCE(pc->pmc_width);
+				idx = READ_ONCE(pc->index);
+				cap_user_time = pc->cap_user_time;
+				cap_user_time_zero = pc->cap_user_time_zero;
+				cap_user_time_short = pc->cap_user_time_short;
+				/* Order mmap capability reads before re-reading pc->lock. */
+				rmb();
+				if (READ_ONCE(pc->lock) == seq && !(seq & 1)) {
+					got_caps = true;
+					break;
+				}
+			}
+
+			if (got_caps) {
+				if (has_rdpmc_cap || cap_user_rdpmc) {
+					pmu->probed.rdpmc_available = true;
+					pmu->probed.pmc_width = pmc_width;
+				}
+				if (cap_user_rdpmc && idx != 0) {
+					pmu->probed.can_user_rdpmc = true;
+					if (self_mon && probe_mmap_read_self(pc))
+						pmu->probed.rdpmc_works = true;
+				}
+				pmu->probed.can_user_time = cap_user_time;
+				pmu->probed.can_user_time_zero = cap_user_time_zero;
+				pmu->probed.can_user_time_short = cap_user_time_short;
+			}
+			munmap(pc, page_sz);
+		}
+		close(fd);
+	}
+}
+
 static void __perf_pmu__probe(struct perf_pmu *pmu, int pmu_cpu)
 {
 	struct probe_candidates cands = { .nr = 0 };
@@ -4141,6 +4286,8 @@ static void __perf_pmu__probe(struct perf_pmu *pmu, int pmu_cpu)
 	int last_err = 0;
 	bool found = false;
 
+	pmu->probed.rdpmc_sysfs = -1;
+
 	/*
 	 * For tracepoint events, closing the last fd for a tracepoint triggers
 	 * tracepoint_synchronize_unregister() (an RCU grace period) in the
@@ -4697,6 +4844,9 @@ static void __perf_pmu__probe(struct perf_pmu *pmu, int pmu_cpu)
 		}
 	}
 
+	/* 5b. User-space mmap capabilities (rdpmc, user_time, pmc_width) */
+	probe_mmap_caps(pmu, &base_attr, pid, cpu, flags);
+
 	/* 5c. Auto-counter reload (acr_mask / ratio-to-prev) */
 	if (pmu->probed.can_sample && perf_pmu__has_format(pmu, "acr_mask")) {
 		struct perf_event_attr l_attr = base_attr;
diff --git a/tools/perf/util/pmu.h b/tools/perf/util/pmu.h
index b8f0be144ae4..84b69eff3602 100644
--- a/tools/perf/util/pmu.h
+++ b/tools/perf/util/pmu.h
@@ -266,6 +266,24 @@ struct perf_pmu {
 		bool can_aux_resume;
 		/** @probed.can_aux_sample: Supports AUX area snapshot sampling. */
 		bool can_aux_sample;
+		/**
+		 * @probed.rdpmc_available: PMU supports user-space counter
+		 * reading (rdpmc/mrs/csrr).
+		 */
+		bool rdpmc_available;
+		/**
+		 * @probed.can_user_rdpmc: User-space counter reading enabled
+		 * (cap_user_rdpmc & index).
+		 */
+		bool can_user_rdpmc;
+		/** @probed.rdpmc_works: User-space counter read instruction executed and worked. */
+		bool rdpmc_works;
+		/** @probed.can_user_time: Supports user-space time conversion (cap_user_time). */
+		bool can_user_time;
+		/** @probed.can_user_time_zero: Supports cap_user_time_zero in mmap page. */
+		bool can_user_time_zero;
+		/** @probed.can_user_time_short: Supports cap_user_time_short in mmap page. */
+		bool can_user_time_short;
 		/** @probed.exclude_user: Supports perf_event_attr::exclude_user. */
 		bool exclude_user;
 		/** @probed.exclude_kernel: Supports perf_event_attr::exclude_kernel. */
@@ -304,8 +322,15 @@ struct perf_pmu {
 		int user_regs_abi;
 		/** @probed.intr_regs_abi: ABI flags for intr_regs_mask. */
 		int intr_regs_abi;
+		/**
+		 * @probed.rdpmc_sysfs: Value from sysfs rdpmc or perf_user_access
+		 * (-1 if unknown).
+		 */
+		int rdpmc_sysfs;
 		/** @probed.mem_events_mask: Bitmask of memory event types verified by probing. */
 		unsigned int mem_events_mask;
+		/** @probed.pmc_width: Bit-width of hardware counter for user-space rdpmc. */
+		u16 pmc_width;
 		/**
 		 * @probed.sample_types: Bitmask of supported
 		 * enum perf_event_sample_format flags.
-- 
2.56.1.915.g69d5ec7298-goog

