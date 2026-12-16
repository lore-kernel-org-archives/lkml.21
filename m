Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393821;
	b=YYng/QdDByNFyWkGeUjMudCT7m1LVaR9ezu2RwZP+ARmDjv/WLxGISvaZx9oPoXZxI78
	 g15nq1EqDgQ9TcSn9huJX0K2AYcaTcr2YRXFiyi8aJbKu4pec3JQBEf8Vd1CIhkF/NZdM
	 S5Sn96jediYHCpC+Yc/QItFmBfDHP8b8nqOFuZhBh1+66N5FGXlbhjJb1vdY6J109G6EG
	 TI+0v7j78KXXDDyIRxx3gAuIgCABeRk9WPogji63o+K1omJtSEmDuU48M+IqW3lbRY+2N
	 UFhW5RXyAijOnc/puCCF6HDiz9kkiKlJNBPzc8oaXmWHeVqW1PXkAgb7D2sXaE1aT1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ku+CNhO/+9zUTa+JRhOpj86+sePMVzbexNJ+PGKY6GU=;
	b=huClJVKX251t1hde+r4iyEGcAWtUZucujvaz54jwAIYmZ2DSrak95wEKd+MmRJzmEQa4
	 kwrOQ4W0uQycpOrniC8AqVZZ5LyFq5JtsC5KTg7swQByvlAw0tbaBCsuJnw1S+SKcv5fG
	 5Fk175GlyW/aUWsbkGdabIEDnzlgZQ3wrTDBayKLVBi8HFoSE1Igj8T1Sh/lQoWFUqJg3
	 zvC5O7WjuMSRPzlXRTbvK20ldDaCs1//o8VNEzk3huXzLWvA6vFGsx7F7bTPQj/ANrqwT
	 qi1zCyM802BEQ1GECAt2S1m6Fng5vVPL6/qk0AsbphV6LUzN3HtBx9iQppqIpplBQ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p/9ODqXn";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E94606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8E94606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/9ODqXn
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38431138772so1997650eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:03:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393820; x=1797998620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ku+CNhO/+9zUTa+JRhOpj86+sePMVzbexNJ+PGKY6GU=;
        b=p/9ODqXnPFv5AWGC9J2dXyvwAcXgFbxHTRYgSpLfPsL8hBUld7poui5F1q0r7SArtx
         WTHOGueU8Xf2gwl5MGi2GsiUMoWdFZnl0yzMGkptjiUwZskChz6g0I/3jXCpDVsa4yKo
         lOJDf/YupDZZbEyFxqrSWeyipkKkWsRFw2khRPWCNni4+QaiKDqkhQsVuu6MlTRY7yPi
         6tFIgxo7ja93xsKoeHwZ+FJjZPES1+zKaQ15ctjz2DH3yQp104zA75/G2nMZouElLsXi
         aoUXGEap7915XxkvoE0gJbnmXIJeYvut1s2c2bbV0lBmgfe51aI1/E0oLMqv90BsRZam
         JyJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393820; x=1797998620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ku+CNhO/+9zUTa+JRhOpj86+sePMVzbexNJ+PGKY6GU=;
        b=k79WBr8Vz8p5InqUy0hf5lTrsH+2JrgAgew3aE3x0CWvUoZXXq8nDwQKCqFJVkP7bs
         veO1YH9gyAdtoduGMBF2+z7lznKYYDdqvsPlMdUtgOCKikBoKgXgy9iJbXMhqDz6nCbF
         lEvdX25zx2qiHltjQq3t1uyE/uyYmAW3j6XTp8HqoYeD9YeRjVzWtTFVinAkgkXTIflj
         c+MnDMT53Lip3YUVqdheQFGYywjFdr10z55yk8auw/w23B/eYcNbrJD753yEtCelT9Ka
         wreTLFVLVP8mkVhT6su6zR9/Qn4BQashQr11KA6w0RXxePJUSp6w9MAwX3/FJ5ptAGBp
         K6uQ==
X-Forwarded-Encrypted: i=1; AL+hErGju3VyeH6uujpp4myq0TJqZ4bV5N0ezOIQ22H/o3wUqrVTQMgPvFNTJVaD2W5VuAeABa7vk7GxcS3eKMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAZjXIScRCBCOJRuwWasVql3hip549mJa1Lsp0UAihIH2ROuaQ
	E3iXE0Vs0ty7g+OJgzZm38FEcydr+P5Ct11scvUEpRSsQ4UyCen31fyb
X-Gm-Gg: AZFdTZdnHdGQ9LH98i2iHXp62T9JHDCAmyGed9AqaGKcnNqTRrenYciNH4PPAD1O9vQ
	OoR/0QWzgDKRNdElI9oAhLUHYXQUoq/RotmV0yHgS0N7Q/FOkLR8ruGd6upyARrpvudw+G8cHOf
	qKFiVupE+pi4+T22uM37gP/18jIG9UdJFCPDQQR8xMz/lYqd3WQ0lsfIEoDLpEa/AyK+RwG2asl
	8pUii2ai8C8Bd723GmUsj70lQTQiD7dTy7DfgF/hcA2/8/04jYOI4YRB32IBl4Dv57NRyhfwYwr
	Lfu2MSBoTBi9NPvUom7o6HLux1wSwuZ+dhNtrZnBm9Ed3iKkL9ZkiW8aV4eh4/gQODaRlRV95r/
	Mmr0XIIvHME1h+HLqVuZzVJoloaKKS8T4HH0HGGqVio0vwziZJSNXzZ9T9AmkwN4s3SoPwVHlOX
	qclg98pOGVxoVvV2s1Vo8Sb6n/1zFSFvzXClqyQnOmEnLr8EDVLHKOV9UO7J16NxWNfjTY8nIEY
	z7Tf/PcpVOOltgfhcEnGe27EOabd3uS5GPXfakJ/mm/EeCPtJDXMm6CzTc3jqkuFK1b7Pg9+I6E
	x0IOeidVTYCkhXe01qnPxBUbsYNQjHLUQwdeyo3/VR3RAVcbEfP+o72liTgQI4Z6wOV9Zrj92rj
	Cjg==
X-Received: by 2002:a05:7300:8189:b0:376:203e:7d7b with SMTP id 5a478bee46e88-38a53e31837mr2041820eec.2.1797393819721;
        Tue, 15 Dec 2026 20:03:39 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a65e3bsm8722314eec.25.2026.12.15.20.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:03:39 -0800 (PST)
From: JunYoung Lee <ljyoung04@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	JunYoung Lee <ljyoung04@gmail.com>
Subject: [PATCH v4 1/3] perf/core: Don't report a kernel IP for exclude_kernel events
Date: Wed, 16 Dec 2026 13:03:30 +0900
Message-ID: <20261216040332.7195-2-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216040332.7195-1-ljyoung04@gmail.com>
References: <20261216040332.7195-1-ljyoung04@gmail.com>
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

perf_instruction_pointer() hides the IP of an exclude_kernel event only
when the sample was not taken in user mode. A user mode IP can still be
a kernel address. On x86, a data breakpoint on the memory operand of an
indirect "jmp *mem" traps after the jump, so the user mode trap frame
holds the kernel jump target.

PERF_SAMPLE_CODE_PAGE_SIZE then reports the page size at that kernel
address. Where the page tables of a process also map the kernel, as on
x86, this lets an unprivileged user find the kernel image and the direct
map despite KASLR.

For exclude_kernel events, also return 0 for a user mode IP at or above
TASK_SIZE_MAX. IPs in the gate area (the x86-64 vsyscall page, the ARM
kuser helpers page) are kept: they are above TASK_SIZE_MAX, but they are
valid user IPs.

Samples taken through the guest callbacks are not changed here. The next
patch deals with them.

The problem was found with the help of an AI coding assistant (Claude).

Fixes: 995f088efebe ("perf/core: Add support for PERF_SAMPLE_CODE_PAGE_SIZE")
Signed-off-by: JunYoung Lee <ljyoung04@gmail.com>
Cc: stable@vger.kernel.org
---
Changes in v4 (all from the Sashiko AI review of v3):
- Leave guest samples alone. v3 compared guest IPs with the host
  TASK_SIZE_MAX; their page size is now handled in the new patch 2/3.
- Read the IP only after the exclude_kernel and user mode checks, as
  before this patch.
- Keep IPs in the gate area.

Changes in v3:
- Apply the check to guest IPs too (dropped again in v4).

Changes in v2:
- Filter the kernel IP in perf_instruction_pointer() instead of in
  perf_get_page_size() (Peter).
- Move the bad pmd fix to its own patch (Peter).
- Shorten the changelog.

Tested on v7.4-rc7 (0c2bc7e77f8a), x86-64, KASLR on, in a KVM guest on
an AMD host, perf_event_paranoid=2:
- uid 65534: kernel addresses give ip=0 and code_page_size=0, and a scan
  of the kernel image and direct map windows finds nothing. User
  addresses and cpu-clock samples (all user IPs, 4K) are unchanged.
  The vsyscall page (vsyscall=xonly) keeps its IP, with
  code_page_size=0.
- root with exclude_kernel=0: _stext still reports its IP and 2M.

kernel/events/core.o builds without new warnings (W=1) for x86_64
(gcc 13.3) and, with clang 19, for i386, arm64, arm (multi_v7 with and
without LPAE, and a nommu config), powerpc (32 and 64 bit), riscv (64
bit and nommu), s390, loongarch, mips (32 and 64 bit) and hexagon.

Not tested at run time: anything but x86-64. The ARM kuser helpers case
was checked by reading the code only.

An exclude_kernel event pays one more compare for each user mode
sample. Other events are not affected.

The jump target still shows up in PERF_SAMPLE_REGS_USER and in user
callchains. User space chose that value, and nothing looks it up in the
page tables.

Stable trees before v6.13 do not have the generic
perf_instruction_pointer() and need the same check where
perf_prepare_sample() sets data->ip.

A reproducer is available on request.

 kernel/events/core.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 0b015a868..6212f9b88 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -7893,6 +7893,8 @@ unsigned long perf_misc_flags(struct perf_event *event,
 unsigned long perf_instruction_pointer(struct perf_event *event,
 				       struct pt_regs *regs)
 {
+	unsigned long ip;
+
 	/*
 	 * Hardware skid can lead to a scenario where a PMI is
 	 * delivered after the CPU has already entered kernel mode.
@@ -7905,8 +7907,23 @@ unsigned long perf_instruction_pointer(struct perf_event *event,
 			0 : perf_guest_get_ip();
 	}
 
-	return event->attr.exclude_kernel && !user_mode(regs) ?
-		0 : perf_arch_instruction_pointer(regs);
+	if (!event->attr.exclude_kernel)
+		return perf_arch_instruction_pointer(regs);
+
+	if (!user_mode(regs))
+		return 0;
+
+	/*
+	 * A user mode IP can still be a kernel address, for example
+	 * when a debug trap is taken right after a jump to a kernel
+	 * address.  Hide that as well.  Only the gate area has valid
+	 * user IPs at or above TASK_SIZE_MAX.
+	 */
+	ip = perf_arch_instruction_pointer(regs);
+	if (ip >= TASK_SIZE_MAX && !in_gate_area_no_mm(ip))
+		return 0;
+
+	return ip;
 }
 
 u64 __weak perf_reg_value(struct pt_regs *regs, int idx)

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1
