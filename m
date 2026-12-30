Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608101;
	b=U6Tgxl71a06qUzyBszBf/Xc4naDk1CgTyTGMDtEa4NFvz5KzSkGqgA0d4jJOhQuPMTSc
	 atkjlym9X0B06/3r5vvIjM5a0vhhcznj56F1BAk3hIh/4MM/cObzxkAtbvbH3XLQdttgc
	 kVj59qzbGNizUglfLXB4grpFnFe/mIR3jtdBnrYbZusRilAQ4T5cHEWOsnOYtvukDqkm2
	 8HCtend3LJRWgeLSFD/uYk7xXi8Jqj2vQs9bw3aAp2RPDXvFVQDjLj0cmPAeM+a6t5HAn
	 aSdiuOX1azzTaNuFAmLjGmMrUpIOgQGPjJhAtkz6wua5MUCIgEXtAI1nCP5SVVNHrog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Eaob/F/91E9mLcYbXoDDfCpLRP/MmrgtwYz530ryx1M=;
	b=BCg0FmkJJ1loB0nEWss94NtydN+zwzZge738C3r4kO6a/XrNzX1BrA8vVLrbOGYcr+2f
	 MXqkX7BD7Ygj2u/H1c1aub/wXImXLkACTBmGfB3kqXgScADtiQWwB/+vd2J69pes3lDGc
	 fSQguAz5JYDzQZHW6vcbUwqYbjr+atE24dVppRCv0g9+8j67mLPwQ2jVYLRWSaTHG/uTv
	 ZfuXEv6E9rzyY02DzqSthnz41/zM0HaN9602L4HA3gUmOZKMnyRgz4lv9M0a+eDNiBz3w
	 0V1qidj3o5lax7VmWSsmHmr2NWacmahcanI1kfcBvJbuQRWvClQqd+jKdUrRKvB9T6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJ6736ak;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFFF606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FFFF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJ6736ak
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bbaf7b53d5so928377a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608100; x=1799212900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eaob/F/91E9mLcYbXoDDfCpLRP/MmrgtwYz530ryx1M=;
        b=UJ6736ak4+lg8eY+D/c3zHLxPHD2DGYlN5VlKrSr0hMRjozlAYkQ5VBFca/m6Jq/mR
         mhB0XhtTjce0tZQc6ocD6S/N0OyamPqRBFSCfzTV1BR4PD60PaQdXOt54h/p07y95qAC
         ILsSDyammaCuEI061x/hMBmt58Lw9IvUHH+w+htpg9XQWddvxpQkStuLSh7iMthpK4x7
         +dxMoocZUmfgSNfhGXBhE65EcHTE+P9RBMPSRJSqe6ppqtKUc2Eck6CHK6r/+vMnXiEn
         dTX6nWMGc6yaDGbLUrax1JpesBPKhjRdgBsHTzkU2WGMfC4SSCSVb270snVAxJ/jqmIJ
         paOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608100; x=1799212900;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eaob/F/91E9mLcYbXoDDfCpLRP/MmrgtwYz530ryx1M=;
        b=WKUgZTKs0FLNQcefHx8A4qivqq+t5XoE2fWgbZOykJiScQq5j4xrfAktKb8Rin4YJr
         OWVbSALvCuQf9CN5E70rDE13SKzTzi/3JlXuVnvJSGk9/T9Vn0otFAYuc20bLQJJz+af
         MvBAhygUpq0nhWyfIyrkC7NRECpxmZAWbWGdWCr0YVMj8qOmcdsQfFjxEYQiqQCG30Gh
         rb0TKH6eCiDQQkBnE191GQJmlqiybWqRlpzN+Cq6+jN954S/dD5gt/8rujC8+L7TcaM/
         vw4uI/9Y3DUJjYbaUgm5Eyzm1psm3Y2WoxfwpllwjpOGnyTqXmGKcR7HA13zUBweyJvc
         ZLHw==
X-Forwarded-Encrypted: i=1; AL+hErFyh1aFi0mw02SK0N211TFP9hkneRQm9xbmVhTRzxer3hW+56sZyOFNKOUYLjVEfw54JKMzjnDJWrvNYJY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ6uJufNClgc8lKwVGtSYbGUUTq3GKiISlBX9DmMwR76eCQXc/
	pRPsLU4Hs7aHX2XldgNdKyO5FN0YrK8oQWug9JiXc8lv6oR9JKQGGOuS
X-Gm-Gg: AZFdTZcDXz/rpamFvEJ9sjkncDV39Qs8xURK8AJTP3kX/NZnEB1wI7/fvzVf+C4dTnV
	8Edzpk11xVQQ1nIYimqiIV8R4LayeUrzib/jJr+MnsCSdtaFQr8BB4KMFWDYL8p0pf9kX+cYxZl
	+aXQY1xRwR4T5Fnqzr4Xykl9fkA+y/Suu5bwmypgRRORDryFzqoZ0MHnvOE2wxk7KVJBAcWpUeI
	VSDtQHsEMz8kfiPRxW+1JPrqG9kn8oTIZCT3AWDRVkdRpUL+KeJvInwwpnm4IJn9hrgPPhtAjLS
	lbbhVu6P6ni1bQpumyegJBT6Gsg+s9ow/SYPiiJcvOobjsw9INGIurbn/Tspjzrh7FB4bbekm9K
	rD9qzyOMvbcE3dbWC8SLS6BaJHCwzoMoicwAhH3L1CaQObAJ108zZATP0PLlOzAMNB6wryYngoD
	H3NL7DP9fDpUKmlALJ2cxtWSC6nIm3TIIqyZFC0xt8cjuLDnSE5BRM6f//En6UK7y7DFRkvyF64
	oQNcKWV2jeUCBnaHEXBg3OuLchOT1y7XAheXKg0GQIF5HPFN0xWj2uIAPn5AZ2RkB0EiobtfdwW
	qWsYTH4+/f9XAYDsAzw/2Ho3a0P513gQmozzdxsj74GCl+L+uXgOiiKidGtTQ2luR+GZx6Y=
X-Received: by 2002:a17:90b:39cf:b0:3bb:9fce:68f6 with SMTP id 98e67ed59e1d1-3bbbafad727mr36655188a91.2.1798608100407;
        Tue, 29 Dec 2026 21:21:40 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm8798608a91.1.2026.12.29.21.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:21:40 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@arm.com>,
	Leo Yan <leo.yan@linaro.org>,
	linux-kernel@vger.kernel.org
Subject: [BUG] perf arm-spe: out-of-bounds reads on unvalidated ARM SPE metadata in perf.data
Date: Wed, 30 Dec 2026 05:21:32 +0000
Message-ID: <20261230052132.1255-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hello,

perf report crashes on crafted perf.data files that carry an ARM SPE
PERF_RECORD_AUXTRACE_INFO record with a malformed metadata blob. There
are two distinct memory-safety issues in
arm_spe__alloc_metadata() (tools/perf/util/arm-spe.c), and one more
directly downstream of it; all need nothing but read access to the
file.

1. Short metadata blob. The caller only enforces

     header.size >= sizeof(perf_record_auxtrace_info) +
                    ARM_SPE_AUXTRACE_V1_PRIV_SIZE          /* 16 */

   but the v2 parse path then unconditionally reads the four header
   words ptr[0..3] (32 bytes). A metadata blob of 24 bytes (the only
   size in 17..31 that survives the 8-byte event alignment check in
   perf_session__process_event()) makes the read of
   ptr[ARM_SPE_CPUS_NUM] land 8 bytes past the blob. Placing that
   event at the very end of the data section puts the load beyond the
   end of the data-section mapping: SIGBUS in arm_spe__alloc_metadata
   (arm-spe.c:1607).


  ERROR: AddressSanitizer: BUS on unknown address (pc 0x57e7a0474ae2 bp 0x7ffcd74fb060 sp 0x7ffcd74fae20 T0)
  The signal is caused by a READ memory access.
  Hint: this fault was caused by a dereference of a high value address (see register values below).  Disassemble the provided pc to learn which register was used.
      #0 0x57e7a0474ae2 in arm_spe__alloc_metadata util/arm-spe.c:1607
      #1 0x57e7a0474ae2 in arm_spe_process_auxtrace_info util/arm-spe.c:1965
      #2 0x57e7a03aaa62 in perf_event__process_auxtrace_info util/auxtrace.c:1421
      #3 0x57e7a016904a in perf_session__process_user_event util/session.c:2430
      #4 0x57e7a0172618 in perf_session__process_event util/session.c:3063

2. Unvalidated hdr_sz. ptr[ARM_SPE_HEADER_SIZE] is used both as a
   u64-word offset (ptr += hdr_sz) and in an unsigned subtraction
   (metadata_size - hdr_sz * sizeof(u64)) whose result is truncated to
   an int. With hdr_sz = 0x1fffffff and metadata_size = 48, the
   subtraction underflows and truncates to +48 while the per-CPU
   pointer sits about 4 GiB past the buffer; the following memcpy()
   reads from a wild address: SIGSEGV in
   arm_spe__alloc_per_cpu_metadata (arm-spe.c:1573). Negative
   truncations fail cleanly in zalloc(), so only the wrap case
   crashes, but neither case is checked against the real metadata
   size.


  ERROR: AddressSanitizer: SEGV on unknown address 0x72bfc1d06008 (pc 0x72bec2509395 bp 0x7ffcf4063770 sp 0x7ffcf4063528 T0)
  The signal is caused by a READ memory access.
      #0 0x72bec2509395  (/lib/x86_64-linux-gnu/libc.so.6+0x1a1395) (BuildId: f4b9688e06e5cbd9a4d6ce8cb3c53d639fc8db42)
      #1 0x63754e09dc0b in memcpy /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
      #2 0x63754e09dc0b in arm_spe__alloc_per_cpu_metadata util/arm-spe.c:1573
      #3 0x63754e09dc0b in arm_spe__alloc_metadata util/arm-spe.c:1622
      #4 0x63754e09dc0b in arm_spe_process_auxtrace_info util/arm-spe.c:1965

3. Related, found during validation: per_cpu_sz is never checked
   against the per-CPU entry size the format implies
   (ARM_SPE_CPU_PRIV_MAX). With nr_cpu = 2 and 16-byte per-CPU
   entries, allocation succeeds and arm_spe__is_homogeneous()
   unconditionally reads the MIDR at word 3 of each entry -- an 8-byte
   read past each 16-byte allocation (AddressSanitizer:
   heap-buffer-overflow read in arm_spe__is_homogeneous,
   arm-spe.c:1939).


  READ of size 8 at 0x502000000a28 thread T0
      #0 0x57994bd27dc0 in arm_spe__is_homogeneous util/arm-spe.c:1939
      #1 0x57994bd27dc0 in arm_spe_process_auxtrace_info util/arm-spe.c:1992
      #2 0x57994bc59a62 in perf_event__process_auxtrace_info util/auxtrace.c:1421
      #3 0x57994ba1804a in perf_session__process_user_event util/session.c:2430
      #4 0x57994ba21618 in perf_session__process_event util/session.c:3063

Reproducer (writes the files by hand, no SPE hardware involved; I can
send the generator and the sanitizer logs): poc.c generates
poc_short24.data, poc_hdrsz.data and poc_smallcpu.data; run
`perf report --stdio -i poc_short24.data` etc. on an ASan build of
tools/perf.

The 2026-07 auxtrace hardening series
(https://lore.kernel.org/all/20260727161705.64807-1-acme@kernel.org/)
added the *nr_cpu <= 0 guard in this function but left these three paths as
they were. On master ec4bfec84a86 (2026-12-29) tools/perf/util/arm-spe.c is
identical to the tested commit, so all three still reproduce there.

Patch below (against tools/perf, no kernel Fixes: tag applies): reject
blobs shorter than the v2 header (metadata_size < ARM_SPE_AUXTRACE_PRIV_MAX
* sizeof(u64)), require hdr_sz > 0 and hdr_sz * sizeof(u64) <=
metadata_size, and require per_cpu_sz >= ARM_SPE_CPU_PRIV_MAX *
sizeof(u64). With it, every crafted file is rejected with the usual
"Failed to parse Arm SPE metadata." (the hdr_sz file, which used to
take a wild pointer, is stopped by the hdr_sz check); a well-formed v2
file still parses under perf report and perf script.


I can send the generator for the perf.data files and the sanitizer logs
if you want them.

Thanks,
Junzhe Yu
junzheyu1@gmail.com

---
 tools/perf/util/arm-spe.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
diff --git a/tools/perf/util/arm-spe.c b/tools/perf/util/arm-spe.c
index 8d95df2..46c14b0 100644
--- a/tools/perf/util/arm-spe.c
+++ b/tools/perf/util/arm-spe.c
@@ -1602,6 +1602,15 @@ static u64 **arm_spe__alloc_metadata(struct perf_record_auxtrace_info *info,
 		return NULL;
 	}
 
+	/*
+	 * The v2 header is ARM_SPE_AUXTRACE_PRIV_MAX u64 words long;
+	 * refuse to read it out of a shorter blob.
+	 */
+	if (metadata_size < ARM_SPE_AUXTRACE_PRIV_MAX * sizeof(u64)) {
+		*ver = 0;
+		return NULL;
+	}
+
 	*ver = ptr[ARM_SPE_HEADER_VERSION];
 	hdr_sz = ptr[ARM_SPE_HEADER_SIZE];
 	*nr_cpu = ptr[ARM_SPE_CPUS_NUM];
@@ -1610,6 +1619,14 @@ static u64 **arm_spe__alloc_metadata(struct perf_record_auxtrace_info *info,
 	if (*nr_cpu <= 0)
 		return NULL;
 
+	/*
+	 * hdr_sz is the v2 header size in u64 units.  It has to stay
+	 * inside the metadata blob, otherwise ptr lands outside of it
+	 * and the metadata_size subtraction below underflows.
+	 */
+	if (hdr_sz <= 0 || (u64)hdr_sz * sizeof(u64) > metadata_size)
+		return NULL;
+
 	metadata = calloc(*nr_cpu, sizeof(*metadata));
 	if (!metadata)
 		return NULL;
@@ -1618,6 +1635,14 @@ static u64 **arm_spe__alloc_metadata(struct perf_record_auxtrace_info *info,
 	ptr += hdr_sz;
 	per_cpu_sz = (metadata_size - (hdr_sz * sizeof(u64))) / (*nr_cpu);
 
+	/*
+	 * Each per CPU entry has to at least hold the
+	 * ARM_SPE_CPU_PRIV_MAX parameters: consumers read the MIDR at
+	 * ARM_SPE_CPU_MIDR unconditionally (arm_spe__is_homogeneous()).
+	 */
+	if (per_cpu_sz < (int)(ARM_SPE_CPU_PRIV_MAX * sizeof(u64)))
+		goto err_per_cpu_metadata;
+
 	for (i = 0; i < *nr_cpu; i++) {
 		metadata[i] = arm_spe__alloc_per_cpu_metadata(ptr, per_cpu_sz);
 		if (!metadata[i])
Message-ID: <20261230131557.594396400-1-junzheyu1@gmail.com>
