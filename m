Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223052;
	b=0m6PE6nF9JvbdGOWpY16m7eAJF4hFBDL48pKYvMGfE+uGuuvUE/qHzYcl81CtwJv8svf
	 1BhuGSywJGk5uSqaXUT8aluys7GibpGbfaOgZqQ9ZL7IJADnf4S6FReJ1ZwE5NeQ4sZW5
	 +RkJnmGcZ2ySyDrLsXFYq0L97kkrf3dwqB/5G0Sk2XGkP+LqJAQu8iLmOjeR1CGPnZpTi
	 v1MsuL8nCsVX0/bjYflfWXpvt7rER0iflWNqLcph/QOXZlQao+5j+XuGhpbgU/cJ1yzzP
	 +hvhG3a0kwH4QmU41xR7tWwOf30B0Hdmgrw3MHwLyHs9/Mr9jGiPA5BbU33X8dhDFqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MO2Mhqxky5i+0wvW65H6AEkNmFbU13Y3rPJmbjJ7VrM=;
	b=h73OxRMQcDUGLrMCXJg6n+9I09hWojGDvcFenhvSso/QOrMguQzQ9hGpGiNqitPoAl4b
	 LqNQn4GHaeAvp0evvaaRTyb7tWw9KOT7EU79RaiESMkwDgT3AY68WRb+oPuXqdq9mcLF5
	 WHXe1OJ3EUv6eRdjlqSh1qM7g8w7vlbyhX6cCHyNKoPzanKGiUvEwS+azHAIkpXURyGXo
	 WByCpee/8EliMLCT/JA7rC/JeWfVwjAlpkB6aUw8Cc5+POQ45ZU/BLMxub0soaZxK4gF2
	 0UvABTtv0lLMb0pfhSOFWDBbbBvFU9CQrmN8Izf5MkbRD/x5gFdKf8eFb84YCAlj+Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRTsuCnE;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD3BF606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD3BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRTsuCnE
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e9316550d7so715834b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797223051; x=1797827851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MO2Mhqxky5i+0wvW65H6AEkNmFbU13Y3rPJmbjJ7VrM=;
        b=nRTsuCnEgJhh7e51g3P2D4KXOE40Bp0I4njTAVvrSa0Uj5dfsmlYQ+uNYHWnLtHZC5
         7/URVWi1EpDjKTVk6Qz61xSGLKQgRlm5ZJoI3uJDt0+IMf2etBC0Qv3liZXC6MhxJWVV
         07sLhGAmnxwSXeIdx5rVKdrlNJtT89Cgo5VzPgVq+kngZ9TxeKYCuukv0IW8QjDFH6+l
         5rRRLX/lgH09znN8LbITED7mqzPGfiEpbP/DaU07e32Y+adjREaMFFvo2mbiDB8zCH96
         nSWsCucDJmd9v2jKUs56opI4PmT9xaWc/ZtKrdOA8jUpdT+Vg6/wY1nPEcDOYHEgbV2j
         +j+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797223051; x=1797827851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MO2Mhqxky5i+0wvW65H6AEkNmFbU13Y3rPJmbjJ7VrM=;
        b=jM+R4m2rHLaRjVdOPzUb5h9uWkAKr58iqa+Za6aj4UHQvXnJTZM+ixOvH5a7oTmnOF
         4gZFx8wigEioHrF+OmvEQmQL5ygoV/QcxBcxCr+z98+auD2LabhI2kdNbpUJy7syogZG
         sBkODgYcMVHt3LHklMuPuDIfCB2SSGk0Bpw0/CLLawTNsBlWgKZJLMNqusJ47wDuZ7hp
         2gGLLlNTVCfCTOtlp7Rm38tgctNtMEv3xjW0x/GW4HaIXi1lXM90PuPJgO8VOFTEdrWV
         C8Z3NfGO/Ad6T0NgNG2StSL6pn1RLxchSfX3BDvC6frpeqdOP//egcQMma9beHccPl5p
         GilQ==
X-Forwarded-Encrypted: i=1; AL+hErGk/bCBUys+3sZzqNttJHb3/xzFUxTUsXes+goIXRKDiO6vmhFG1tT6OaxykbaFAcwzi4KIwP2NeGLWPMk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9uwzsipFVmFkfG2Fz96fOEQ5sHi68yMvjj8zRxUws1+Dvz2jz
	CHfutc6H9x4aXfsfBqwJ3r/ifkzReV5502EgsnAbvQ4mqiuAhksFMW9+
X-Gm-Gg: AZFdTZdpL66Qfrr3F0F4BQ8kgC+lZoL9RKsfM3DJ8CFvUBSRob6qQDwG8504DhmdqSa
	kVZZebS63Ig1AMSAtwPWdnElr0obkhzVRx9XldCVuBQfpB643LFnVLLN7XlVYvkQJhsXT9dynwG
	CtyY+tHGAm5UME84BPzN+NSjMWzH2wSkz9A5VsUjCbTBYKhzDXQ5ZWey2GHOEFtxN7qjlxdxvxB
	QAPjjTZ7bK5aWKeAL5Ae/F+xnO9erwwRJ9zUmfkw2LyHi9Ld4qFFG/msK3K46Gt8lCcyviIYi2Z
	IOq7NKcfvPPhTthmEgpOTn5pM4kahUFK8FqB3SpEPa3iMPf+oYFpI/pgTbQLAp7xZdZ1tuT0j9E
	wdHvL7LHOKKiRWkQlQlKNFltCuFuikK73seecLdyL5d4X2Zp2klnN8kuBQvdPMhyR0NnZqdZMTG
	Eo8Pqry76wNDZsix39iwiFcx0C4sUdBKHCShOfpjgKiC9IKCQRrQl+4ZQ9QFtr9WewV67rLUNRI
	RfRax3AM/YorpWBbY2zmWG5QB/t0a3FBiONI8WNromY5ypiMVz6Db5cdwCKeSWErK366yU5ofvx
	UqoWt2Ef2J+WLPPmsIMhhh9aCVNu8sSpibxC6hdmwi+xilemVFZy9qcrq0+5v4fq7hHVnXsci9l
	7/A==
X-Received: by 2002:a05:6a00:84e:b0:8e9:301c:89d1 with SMTP id d2e1a72fcca58-8e9e6bf36c1mr3349387b3a.1.1797223051020;
        Sun, 13 Dec 2026 20:37:31 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea45a3cadesm2369044b3a.57.2026.12.13.20.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:37:30 -0800 (PST)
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
Subject: [PATCH v3 1/2] perf/core: Don't report a kernel IP for exclude_kernel events
Date: Mon, 14 Dec 2026 13:37:21 +0900
Message-ID: <20261214043722.109440-2-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214043722.109440-1-ljyoung04@gmail.com>
References: <20261214043722.109440-1-ljyoung04@gmail.com>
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
a kernel address:

- A data breakpoint on the memory operand of an indirect "jmp *mem"
  traps after the jump, so the user mode trap frame holds the kernel
  jump target.
- A guest running in user mode can use any IP, and that IP is reported
  to events that do not exclude guests.

PERF_SAMPLE_CODE_PAGE_SIZE then reports the host page size at that
kernel address. This lets an unprivileged user, or in the guest case a
user with access to /dev/kvm, find the kernel image and the direct map
despite KASLR.

Return 0 for a kernel IP as well, for host and guest samples alike.

The problem was found with the help of an AI coding assistant (Claude).

Fixes: 995f088efebe ("perf/core: Add support for PERF_SAMPLE_CODE_PAGE_SIZE")
Cc: stable@vger.kernel.org
Signed-off-by: JunYoung Lee <ljyoung04@gmail.com>
---
Changes in v3:
- Apply the check to guest IPs too (Sashiko AI review).

Changes in v2:
- Filter the kernel IP in perf_instruction_pointer() instead of in
  perf_get_page_size() (Peter).
- Move the bad pmd fix to its own patch, 2/2 (Peter).
- Shorten the changelog.

Tested on 693c2e04e3f1 with the kernelCTF LTS config, KASLR on, in a
KVM guest on an AMD host, perf_event_paranoid=2:
- Host, uid 65534: kernel addresses now give ip=0 and code_page_size=0,
  and a scan of the kernel image and direct map windows finds nothing.
  User addresses, and cpu-clock samples (7691, all user IPs), are
  unchanged. As root with exclude_kernel=0, _stext still reports 2M.
- Guest, uid 65534 in the kvm group, nested KVM, vCPU at CPL3, cycles
  with exclude_guest=0: with v2, a guest IP equal to the host _stext
  reported 2M and an unmapped host kernel address reported 0. With v3
  both give ip=0 and size 0. Guest user IPs are still reported, and
  with exclude_kernel=0 (root) the guest kernel IP is kept.

Side effect: with a 4-level host and a 5-level guest, guest user IPs
above the host TASK_SIZE_MAX are reported as 0 to exclude_kernel events.

Kernels without the generic perf_instruction_pointer() (for example
v6.12.y) need the same check where perf_prepare_sample() sets data->ip.

 kernel/events/core.c | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4ab3919ac..b8f6f81e7 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -7858,20 +7858,31 @@ unsigned long perf_misc_flags(struct perf_event *event,
 unsigned long perf_instruction_pointer(struct perf_event *event,
 				       struct pt_regs *regs)
 {
+	unsigned long ip;
+	bool user;
+
+	if (should_sample_guest(event)) {
+		ip = perf_guest_get_ip();
+		user = perf_guest_state() & PERF_GUEST_USER;
+	} else {
+		ip = perf_arch_instruction_pointer(regs);
+		user = user_mode(regs);
+	}
+
 	/*
 	 * Hardware skid can lead to a scenario where a PMI is
 	 * delivered after the CPU has already entered kernel mode.
 	 * In that case, user-space sampling must not expose kernel
 	 * register state.
+	 *
+	 * A user mode IP can still be a kernel address: a debug trap
+	 * can be taken right after a jump to a kernel address, and a
+	 * guest picks its own IPs.  Hide those as well.
 	 */
-	if (should_sample_guest(event)) {
-		return event->attr.exclude_kernel &&
-		       !(perf_guest_state() & PERF_GUEST_USER) ?
-			0 : perf_guest_get_ip();
-	}
+	if (event->attr.exclude_kernel && (!user || ip >= TASK_SIZE_MAX))
+		return 0;
 
-	return event->attr.exclude_kernel && !user_mode(regs) ?
-		0 : perf_arch_instruction_pointer(regs);
+	return ip;
 }
 
 u64 __weak perf_reg_value(struct pt_regs *regs, int idx)

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
-- 
2.56.1
