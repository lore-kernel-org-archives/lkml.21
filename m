Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628738;
	b=UQuE75E6imfP9MpSAYfAYVKnz8ycPHqUt2HrT1Vg9/HUhAU2b+FDJLQSfCpQt0KVHyV8
	 3LxLtRnUVbELnGJ5Ev/AoYlc9H3R5UcpiGeMbssduw83l3kTQteoXzuIGORNlTE49FppZ
	 JFfVDPa7gwnzeAKfTqu5+CFz+iN6gNz7zsNKlinJC4vVLxB2F2V5njyNa+L9oN1ukr1P+
	 MpK+PN/P9OPc/CvktgI9+uor/Ijd4DNcc31n23oUKf6iiGKOPOIpIgW8SWqbGfOELclUv
	 M8z5UAdG9mGsRGD8UNsm6II6e4wqcjExcO/LzVlVcBodfDIwFk40LqO5hHY1kpFwEvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628738;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WNRlWibPjMhIi6o35itDyzTqnsrS+jiWEWdbJACERzI=;
	b=j8ZbaLkw3KSpD75MoBOiXPxgzN0dxIVCqk6nmczui4V3WyWnaevsD3gGiduBwPc/y3XX
	 ghCN7pfl+fi3OtVvORX9zMLIq6PCQY1B9RCzeIerUnSldAX3f8cQknOs/oM1jFmIFo5HT
	 lmh4cozimWxL9/OxRIbUR51z2GLa33NZncVRTJfLPmZRZm7nN0LZIYtHv84dKBPF57u7h
	 VyNFr8oPO2/W1j60+dtnLfi+awGihs/DtsYrNyjvlCu74S0H0NaX6usfOYEmJsKWsvP8U
	 l9QAzW9l76+nkgexpifas41BsWK6qQ9GazGgBdpXdPakpx/lpmfks+q83hy/rmHoDhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=c0G8Tmjb;
	arc=none smtp.remote-ip=91.218.175.26
Received: from mta0.migadu.com (out-26.mta0.migadu.com [91.218.175.26])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBB6606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EBB6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=c0G8Tmjb
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2XJmeZ5AmeGKoG01jXR4IyxW97J7XGGha1hhtLIe1go=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797628735; v=1; x=1798233535;
 b=c0G8Tmjb9Oe3pdrUE+87nkH5i/gFIy3+P1u+Q/26SIn2HnBW4T4OKuLX4ExVDVaMBbu2n9sQ
 5nIrC6oBulANRs/6237eR+qv8S9yrryub+Td26R/xrlSXL1nF8FgUHFAWJAGLmpgrzK8CEHFncn
 t09+mM12SCXZGLyKt7Mffjv8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0a78edaa697958af;
	Fri, 18 Dec 2026 21:18:55 +0000
X-Mizu-Trace-ID: 0a78edaa697958af
X-Migadu-Flow: FLOW_OUT
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
To: peterz@infradead.org,
	mingo@redhat.com,
	oleg@redhat.com,
	mhiramat@kernel.org,
	tglx@kernel.org,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org
Cc: hpa@zytor.com,
	jolsa@kernel.org,
	ast@kernel.org,
	alexei.starovoitov@gmail.com,
	andrii@kernel.org,
	gourry@gourry.net,
	ljs@kernel.org,
	martin.kelly@crowdstrike.com,
	andrey.grodzovsky@crowdstrike.com,
	linux-open-source@crowdstrike.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH 1/2] uprobes/x86: Finish an unoptimization which failed half-way
Date: Fri, 18 Dec 2026 13:18:30 -0800
Message-ID: <20261218211831.137350-2-jp.kobryn@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218211831.137350-1-jp.kobryn@linux.dev>
References: <20261218211831.137350-1-jp.kobryn@linux.dev>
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

From: Alexei Starovoitov <ast@kernel.org>

int3_update_unoptimize() restores optimized nop10 in three writes:

  48 8d 64 24 80 e8 d0 d1 d2 d3    lea -0x80(%rsp),%rsp; call tramp
  cc 8d 64 24 80 e8 d0 d1 d2 d3    1. trap new entries
  cc 2e 0f 1f 84 e8 d0 d1 d2 d3    2. restore bytes 1..4
  66 2e 0f 1f 84 e8 d0 d1 d2 d3    3. restore byte 0

uprobe_write() can fail with -ENOMEM, or with -EINTR when the task is being
killed. When the 2nd write fails the result of the 1st one stays. Byte 0 is
a breakpoint and it works. But the next set_orig_insn() doesn't find lea in
byte 0, takes it for a plain breakpoint and restores one byte:

  66 8d 64 24 80 e8 d0 d1 d2 d3    lea -0x80(%rsp),%sp; call tramp

Nothing recognizes these bytes anymore. The process keeps the call into
uprobe trampoline, which can be unmapped already.

Teach is_optimized() to recognize the half-way state, and let the 1st write
of int3_update_unoptimize() skip what is already done.

The failure wasn't reproduced, but the state can be made by hand. Attach to
nop10, call it to get it optimized, write 0xcc over byte 0, detach.

Fixes: 554ba38456da ("uprobes/x86: Move optimized uprobe from nop5 to nop10")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Acked-by: Jiri Olsa <jolsa@kernel.org>
[ jp: dropped the paragraph about fork() from changelog ]
Signed-off-by: JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev>
---
 arch/x86/kernel/uprobes.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..b219e48734e5 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -896,6 +896,9 @@ static int verify_insn(struct page *page, unsigned long vaddr, uprobe_opcode_t *
 	case EXPECT_OPTIMIZED:
 		if (is_opt_insns(&old_opcode[0]))
 			return 1;
+		/* An earlier attempt got this far and failed, nothing to write. */
+		if (is_swbp_opt_insns(&old_opcode[0]))
+			return 0;
 		break;
 	case EXPECT_SWBP_OPTIMIZED:
 		if (is_swbp_opt_insns(&old_opcode[0]))
@@ -1109,6 +1112,17 @@ static bool __is_optimized(struct mm_struct *mm, uprobe_opcode_t *insn, unsigned
 		s32 raddr;
 	} *call = (struct __arch_relative_insn *)(insn + LEA_INSN_SIZE);
 
+	/*
+	 * INT3 followed by the rest of the optimized instructions is what is
+	 * left if int3_update_optimize() or int3_update_unoptimize() failed
+	 * half-way. It works as a breakpoint, but to restore the original
+	 * instruction it has to be unoptimized like a completely optimized one.
+	 * The same has to be done if a debugger has put its INT3 on top of an
+	 * optimized uprobe. The trampoline can be gone already, so do not look
+	 * at the target of the call.
+	 */
+	if (is_swbp_opt_insns(insn))
+		return true;
 	if (!is_opt_insns(insn))
 		return false;
 	return __in_uprobe_trampoline(mm, vaddr + OPT_INSN_SIZE + call->raddr);
-- 
2.56.1

