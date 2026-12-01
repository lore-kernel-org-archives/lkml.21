Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118700;
	b=vnfVynotSHlJxXTqX+KtuiGnFdZflebaAkbiHYboOXm/lQgLPlkWA9coSAB5Ahwemnll
	 Plo+4EwEBF3e9gKcIUEE10yg/NSac97kVQi/o/TWJtderoxfIKgN8DyH4rnfvSjPLF4Yl
	 QEIpra1hlwfvkdzbQld7j3o3w8srlfwlyGaGdTXF+6yYKAxKzVh9y3ozq5g94NCmxDdfp
	 YC3k6daFGFJ9FhFc681YKWbdbAdiMl+x8yLF7ps7+gvtYfqbf6bqCGJ3E9uiJ0bp18ebw
	 BNx8gOHZNNsY8q21/IHWew6xW68poxKuNAxAcROmmwAfjzUlbH+bYYmIx7as15frXmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118700;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b28dtAf8dYOPIvoBEniJ6LtBpPMfWB7qw9S6nrBhHXE=;
	b=VOlq7/SWuJRTnw8I9e6OH34zWqVmle1c58IS0uttio4nJRwHHgLJc/wtrVNYbwElgZuz
	 qUKPeWYyAd6I15VnSDsGp+CvkENwy+0OR2LfhOMvST6ynt4XDsYldXHRFOetnMEehQf4z
	 xxPEK9YO6mpYPj08xRns8NHimx8120gJeZgxFp4lbSJXQfMbke6Rdp36ibKadkMR35NLB
	 s7fIjU4ouYTXL5Emnj/TMAHuK5FvgWxSNCvCcsn2R/y9r0GUKeotmKYJiqcLgjLYm3aLQ
	 1VG6T744nsDskQYA8Kl8LwzMsHEHIVLvTHA/Dk7YfaV9fdP2m6fvt5+4K18ASYqOXsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xCFJsLvO;
	arc=none smtp.remote-ip=91.218.175.99
Received: from mta0.migadu.com (out-99.mta0.migadu.com [91.218.175.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00251606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00251606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xCFJsLvO
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=XLCC1hW0Y34kUg9SHD/fYb80WTg9ryJ8WWGk1svR8lU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796118697; v=1; x=1796723497;
 b=xCFJsLvOhg3AHKrx37Q46jbfPxUZKI4gPJNOctnA/5ATMLQlYFoIufZiODvdUW6O4xF81RFb
 PqPOFu7JzpfhNicAZPlFr91pwbS9WtGHCt2U8ZhNJ5W9zZU0DSIgeqbye6s4u9xjwBiRnMW8OKl
 P1jppZMC4oenLD05XqU+HbhY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e24507945acc2dc0;
	Tue, 01 Dec 2026 09:51:36 +0000
X-Mizu-Trace-ID: e24507945acc2dc0
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	yangtiezhu@loongson.cn
Cc: hengqi.chen@gmail.com,
	guodongtai@kylinos.cn,
	bpf@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 4/6] LoongArch: BPF: Add support for signed arena loads
Date: Tue,  1 Dec 2026 01:51:04 -0800
Message-ID: <20261201095106.468000-5-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201095106.468000-1-dongtai.guo@linux.dev>
References: <20261201095106.468000-1-dongtai.guo@linux.dev>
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

From: George Guo <guodongtai@kylinos.cn>

Currently, the verifier rejects sign-extending loads from arena on
LoongArch with "sign extending loads from arena are not supported yet",
because the JIT does not implement bpf_jit_supports_insn() and the weak
default returns false.

In order to support them, implement bpf_jit_supports_insn() and handle
BPF_PROBE_MEM32SX like BPF_PROBE_MEM32: add the arena base held in
REG_ARENA to the address, use sign-extending load instructions, and add
an exception table entry for the load.

This is similar to commit b4757714cc63 ("bpf, riscv: Add support for
signed arena loads").

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 arch/loongarch/net/bpf_jit.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/arch/loongarch/net/bpf_jit.c b/arch/loongarch/net/bpf_jit.c
index 04b40558a859..423c9807a84a 100644
--- a/arch/loongarch/net/bpf_jit.c
+++ b/arch/loongarch/net/bpf_jit.c
@@ -741,7 +741,8 @@ static int add_exception_handler(const struct bpf_insn *insn,
 
 	if (BPF_MODE(insn->code) != BPF_PROBE_MEM &&
 	    BPF_MODE(insn->code) != BPF_PROBE_MEMSX &&
-	    BPF_MODE(insn->code) != BPF_PROBE_MEM32)
+	    BPF_MODE(insn->code) != BPF_PROBE_MEM32 &&
+	    BPF_MODE(insn->code) != BPF_PROBE_MEM32SX)
 		return 0;
 
 	if (WARN_ON_ONCE(ctx->num_exentries >= ctx->prog->aux->num_exentries))
@@ -1421,10 +1422,16 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool ext
 	case BPF_LDX | BPF_PROBE_MEM32 | BPF_H:
 	case BPF_LDX | BPF_PROBE_MEM32 | BPF_W:
 	case BPF_LDX | BPF_PROBE_MEM32 | BPF_DW:
+	/* LDX | PROBE_MEM32SX: dst = *(signed size *)(src + REG_ARENA + off) */
+	case BPF_LDX | BPF_PROBE_MEM32SX | BPF_B:
+	case BPF_LDX | BPF_PROBE_MEM32SX | BPF_H:
+	case BPF_LDX | BPF_PROBE_MEM32SX | BPF_W:
 		sign_extend = BPF_MODE(code) == BPF_MEMSX ||
-			      BPF_MODE(code) == BPF_PROBE_MEMSX;
+			      BPF_MODE(code) == BPF_PROBE_MEMSX ||
+			      BPF_MODE(code) == BPF_PROBE_MEM32SX;
 
-		if (BPF_MODE(code) == BPF_PROBE_MEM32) {
+		if (BPF_MODE(code) == BPF_PROBE_MEM32 ||
+		    BPF_MODE(code) == BPF_PROBE_MEM32SX) {
 			emit_insn(ctx, addd, t2, src, REG_ARENA);
 			src = t2;
 		}
@@ -2708,6 +2715,11 @@ bool bpf_jit_supports_arena(void)
 #endif
 }
 
+bool bpf_jit_supports_insn(struct bpf_insn *insn, bool in_arena)
+{
+	return true;
+}
+
 bool bpf_jit_supports_fsession(void)
 {
 	return true;
-- 
2.53.0

