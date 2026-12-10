Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939052;
	b=lNhr27SfuNecacXlUffNkyo+dwvPkB3XSZ24D0nNI/os71jkwcQ5RpLOckn0tKP9oaWb
	 ZFhDtWZhFtDPEij+ghhv+ficgole6KdP/c0tK4zfcPS0WtGbCUcvzWroZt0pFAwl0DC6/
	 +2yK9GjgPiMhYiscCI1bKNMGckeX5JXlaLhDU/jzt9CtX15VUQKLQFs42qHJdsKE7PfUr
	 xGLyva9mlTG1VaXLj1zvhVXr6Atre8+SYVCBPFhOXLPZ+R4Up2jOgAErAijWO2pcujN03
	 IMMS4ia3gaCZ3VugKHrgeB0+GAsx+vaxZQA9gHsPRrUsBIipOzVFTAlBxnEKYlowk5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:X-Rvlab-Draft:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=JUG3y74kjIdWWPQlaymhHkwpADI0eC292VFSmD8vFrU=;
	b=QpqtWebIEBcuyeDyPrkG2Zki/yLGzYXV5pIswpdHZaL1ZQmWy72Z8PdjrvYeeqptQ26y
	 ElXcWDXhRy0a1hJm8Yn6O7KGa5q5Sy8jTIFz7ndV8MzWgaGK9/lt9eJZI7X5oNT+T+0zz
	 RiKeMr7bDKSCU/9bepeWk49WddvtkHUVcb0YzkHnBBiJ5QccX4E03z03oDxc83Kqc2sgW
	 xPPSr0rv1PLHR1x0YMeYjM1NAbX+14GjaGLSMosl5baHkFoAr6hGr9rVksLpvqziUSUsI
	 wCtPebK43aa6QS3ead6NRUrqzmU1FHvLmm+n2c3RF54tr6nWO0zHsEztlNddXrSNBiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=X3EgsAff;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B690D606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B690D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=X3EgsAff
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b6b22be970so54953b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796939051; x=1797543851; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JUG3y74kjIdWWPQlaymhHkwpADI0eC292VFSmD8vFrU=;
        b=X3EgsAffWU5Ig4OibAJoB3eyWSlhi19rhA53h2Egu+UWxSbLFrfOSLzXpRTqlnyYTg
         HQkRSIwPmMlOG5oJgJ6mlTdsXAlArkCNaSg6w7ikGhi0e80WaV53hnTcZjzsHEH6Y5L9
         t9paBuiVwnOcyp3cFHPyAh6vlSe4Od1OpzJlxfBP1GIXoE7Rhgew8EXlAoN4dWYbRVg8
         vC1GF07GWl0HTJbcCsf/nzBAxzaTyhCJuyIDBv/1/ywi3CqZrKg9hlyWbnJyYffIvMdn
         TChaRdABtDOuS9zuVYKkS+u/QDxzMM3HSbbCeu0yTEZpAlotDgecAFps4/lfkePD/dFP
         X6LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939051; x=1797543851;
        h=content-type:mime-version:message-id:date:subject:cc:to:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JUG3y74kjIdWWPQlaymhHkwpADI0eC292VFSmD8vFrU=;
        b=WgCwrRUKKOKRQNABOEuy/I403nmKPeMcdzX8WqIQdOWxhN/8BAvTi20Kblw3wqdvXU
         FKO4u5RGKMQ1rKQJKa0AYF5vZa6iTIJga8WvU5X+KiYRH2OopQrD+sPYtqE7fbnfBRpC
         t9chLHoV2fDBJJggssCviWwo4vacYCu8PWcvaUI5E6BbBp0dStu+NyqpoTGcOXJjoJ3l
         ISbxv7RQiHXgI48PHQZQy2b09FX9Hqgc5yJ1LtKt48dlxkFyVEDRIp5fMjASsUqy6Glw
         WgC9oqNR68di5JZtpA0DpMm+DKWcVGugg8/dX/cHjP6CTnVMHmseFpOWCBUUXTk/Yvb5
         S8iw==
X-Forwarded-Encrypted: i=1; AL+hErGX29mxVbhmm5sVhCDdvmmscZ39ryDjJZibKRFtmQ9cqsI3CuLrc6NL78cNQ7P5Qb1HrZ8acUbBNaJwUYw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPyOMgBoXbW2GvCj8IFsA02DXMbxSDmZlJyAZYU5mLkjhyG3VY
	Keyd8Dp0IIDQ0nN6YjhE+qOXJqu+py3ERkaugB6768hlh3AxX3XYS+NHPNUa5MG/dY0=
X-Gm-Gg: AZFdTZdcFJXZvFiWCGcmn9pHqvszViEpiBfISk2sWP8ZWaDIqTIodOq7R/a1pyGFPsf
	tKWvhstJEbhVh+rQxh0OLD13RMnp0NxRlLm3cbfTyAllFs4ljJc/YnWBMzit8C2sD6daFeoPi0k
	Sp2YeFaJ4slQtuLy7h5KvUx8xKj588Bv3O8hKTW/lLLN/qYvzWM8MSpmGVxgjkwsVXAEn6kzGYC
	Jtl0Ge+LLa6FPwq7JDZ+fqjauerqYRdHtXDtt6RpzWSMslWjm8xBwQe9mbwnVnvUb7zLqV3Ih0S
	RcfWvUYU1COlsl8VB6m+hJO+JWRcUcFMDuvyjED+gF6nt8zagJzNgiVpu9nUopQ3IwXmdMLEtk9
	qjOyms3QJIec7wNfHisyHV8b5hFGDCFg0Qxat0ot5eSZLqzQF+j9pYvuqgiNM7i/aXpV7PNAnd7
	Aq3FVNFqkd/cloukmHcG5tG0N+FuJubEQPJ+78nE/FnYAEEEeWOwmPUOHV9lnrWnukyRSONF2Bt
	M1/vGk1jWnFSuSYdGmeWgcEWa83NGwfWb1hRTbFN2rpRtxfGO97t7amvmR+FWC9IQS3xR1CyKEs
	BEWJeHDAnoQOoA0Mea/3oT9F6Q==
X-Received: by 2002:a05:6a00:23c7:b0:8a0:7c97:52a1 with SMTP id d2e1a72fcca58-8e7c5b3b496mr749244b3a.48.1796939050906;
        Thu, 10 Dec 2026 13:44:10 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8e7f24565f7sm197221b3a.35.2026.12.10.13.44.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:44:10 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
    Li Zhengyu <lizhengyu3@huawei.com>,
    Han Gao <gaohan@iscas.ac.cn>,
    Nathan Chancellor <nathan@kernel.org>,
    linux-riscv@lists.infradead.org,
    kexec@lists.infradead.org,
    llvm@lists.linux.dev,
    linux-kernel@vger.kernel.org
Subject: [PATCH] riscv/purgatory: move the stack to .bss to keep it aligned
X-Rvlab-Draft: True
Date: Thu, 10 Dec 2026 13:44:10 -0800
Message-ID: <7hh5gkn74l.fsf@baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

The purgatory stack lives in .text behind an ".align 4".  With linker
relaxation, that is only NOP padding plus an R_RISCV_ALIGN relocation,
which nothing resolves: purgatory.ro is linked with "ld -r", and
arch_kexec_apply_relocations_add() ignores R_RISCV_ALIGN.  So the
stack's alignment depends on the toolchain, and with clang 22 it ends
up 4 mod 8.

Every 8-byte stack access is then misaligned.  On SiFive U54 cores
each one traps to firmware for emulation, and the purgatory's sha256
check takes ~3.5 minutes instead of seconds, so kexec appears to hang
after "Bye...".

Move the stack to .bss, whose alignment the kexec loader honours.

Tested with kexec_file_load on HiFive Unleashed, VisionFive 2 and
SpacemiT K1/K3, built with GCC 14 and clang 22.

Fixes: 736e30af583f ("RISC-V: Add purgatory")
Cc: stable@vger.kernel.org
Signed-off-by: Kevin Hilman <khilman@baylibre.com>
---
Found while testing Han Gao's kexec_file series on a HiFive Unleashed:
https://lore.kernel.org/r/20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn
This patch is independent of that series.
Found and fixed with the help of an AI coding assistant (Claude).

 arch/riscv/purgatory/entry.S | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/purgatory/entry.S b/arch/riscv/purgatory/entry.S
index c5db2f072c34..816d31079989 100644
--- a/arch/riscv/purgatory/entry.S
+++ b/arch/riscv/purgatory/entry.S
@@ -28,10 +28,11 @@ SYM_CODE_START(purgatory_start)
 	jr	a2
 SYM_CODE_END(purgatory_start)
 
-.align 4
-	.rept	256
-	.quad	0
-	.endr
+/* Not in .text: .align there relies on R_RISCV_ALIGN, never resolved here */
+.bss
+
+.balign 16
+	.skip	2048
 .Lstack:
 
 .data

base-commit: b06114f8e74680fa61f5f3fd403ab9f21c01e5f7
-- 
2.47.3

