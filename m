Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267779;
	b=T+soRQadgMn9wLn22uICzwg12E2oNfPxGaW2BAk0hciP5uVI6TRwWnfdN16rZExcI1Y2
	 5Z8a9bvvK+fNkWTJSuWW5/vdjOMGT1+tGH/jkktd7oXEMWPPpsDGRCW1ubQjrsu3jQP2c
	 S0AjlMAvapRQZOPgpLd+HGMe78g7PVyCaMB/2eBFVDgkLgr5vTSo5ik7q0hKtNivIJBAJ
	 vgUUuNH7iuTxYoZJI5NXsCxd29ftSIGT713kCMHXl5OYb3cgDDJnU/O3awAK1uWM1eJx/
	 s0/vptRWgivovtEdUn3UQMyjP8f2mwUW1BJ1+alAVJ7cFG1PKxeHNqdwXAWy3+N9v7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=X9K7v0LrzfqnemSxVyS75omcXSUkmofzcholhdZuME4=;
	b=WGF+v4RakDGJZ0jGf/Vrb89yNuIAZHYw16H+4AjvQ612Iv+uGN1wez+dck4kHZTsrjo7
	 K1OyRrIvJsKksApu+bd2n9KAqiPRNeWPAjNDPP+/06OLBFJLKNlc1025zrza/xwnppgTH
	 aQ2RNjfIXunSiQT2IjXgpbpjuVx4UjAzhOeHq8O03z66+QQRXCuf9m2WephdUoi3IaI0Y
	 qHfwnJRa/r8UT3BjLjbtWXp7QUnZ68F2NFlihlgk6R/2T6EzjQeS+uAzhrydWNw+0eLfC
	 3VoYfEHYVnFxpRlFp2sO40sGjRTjvXOIhBZseFMZKqgO6+pQudSW8gtXNcm9l6IhSMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogLGWHHb;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E9C7606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E9C7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogLGWHHb
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a3a7cb097so182855eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267778; x=1797872578; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X9K7v0LrzfqnemSxVyS75omcXSUkmofzcholhdZuME4=;
        b=ogLGWHHbfAlZh2CnNEtPlRMHeViy8Ykx1bRrO5AjHSGvWbgyRKP0inQlQA25JVQz+Q
         FG3sLWC/TGq3HZx4k0L4RyMmPUPFIVWgIOBSmntdBYBrwqQH1TmA6bPLmT6UwMzzpbx1
         3Ox+oZmmyic+ny2Azso+OVin8d/VX076/PUL01XM2edQXwbiVc1sFMOe2rK4WDYGE9Cd
         QPd3DpdItLKjlMNSKcKorzNUfXgWgvOFgrR0KeAaYygekZTXKEVM33QVJRXEuQD+F6ca
         uLxzdhGEKQfGx+n1AhQIcF/RXNKq3thgvg2XvCzJw/MNiMoQDUSxQ5EHEsx+WnCo1MOm
         xcrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267778; x=1797872578;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X9K7v0LrzfqnemSxVyS75omcXSUkmofzcholhdZuME4=;
        b=fnv5KgUD8qRYKp004FYp89aYbu05WgL6C7JvmBC+B17bkbZFAqX6UnezbRoFGkxeJX
         2goK0cviBsfRSeGtuWNgbJwA+yRkuonDh4bBVCyFLKEmMOPAjFCo63A9/amSUyv7BPRU
         h56dbCUubfJpIzC6fWjyEusA82r1SxGHARQuPIGw4+LqIKI9pnl8kqXnRwmdJy2P1V7t
         thtl0kTyM8ACpulU4orHn/aTCZTEi/RbbQgJJg7Yc8Bl2QVIB6wOxmv9dB+vMT1xK9oy
         u5rWfpUKM4dZNikf1ch+TyOGP6MA1RYANBf0vkUYq/lDfeAsCZn/xzwTgDb+ozZRgGQ+
         sUkQ==
X-Forwarded-Encrypted: i=1; AL+hErHRcGU+SDAtsYcROaq48//R8qHq3NUa4DmMiOCpPE+jG4j3Y7dUqjVck11x5eVVpm6uhvTXtIZc3RIFvGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfdq/BKJMqDzhyfUJXnZPCsCLzxoY248u0RfNGjoGSC+d2hJvi
	0Xl25GzBfmG1bVEXpcI8CwXEaBnlg//wODlt4dlz94hJq+f1sD3YiqZh
X-Gm-Gg: AZFdTZdsvfi7Ysb+5TnaO1PxzWPejeUtTkch7Ww1inzK7nMhlxEED/pZnF39LUjoYG7
	b3gtWY3lsqFd+RsOhRlnSv70LQrO8Fcno8R8MvLwGv3ZHA3odrJmKl1Haoao4sxQzkARuPxkExJ
	Hqth/efqjgcmDbEZDDXFCG2N6Cr4SlALpHIDP1GgllEHOy4YrRrSPlYuPj9xqnTQfd6quEPNFsE
	I1jyGpsNr2wtyzuCwo3U1ZUoEMSqbT1zlHrf2YjMHQim/u5pUOGZ/hVgX1iCNp5pFe6gBQW4i+I
	miHUapK46a+Hbr/Lv2EACStN4sNon9qrPMqeqdf/DNUHmOkTWPkiyQuNaKe9FP8HtLJK4qZv6Rb
	1Dx0+4NAb6iY6B5XmEX8Pe+bgfXW9l15Re6kaaYKOvyitomz7QJ5n73dvT1IWPNg7DvKpRPkTCX
	vUUXquvsXElq3kvEAeX0bbV4fbgA7kXYiFzsGJJZKNp1oIl2ND3GhLFwj5nDHzLfyC04vPBR5Cs
	tYRY2mLRH+/xxg+LjVqevKpvN+zC7eJFrmZR6wJA456kU1BxCfwXhq1YZ9xExGhd2TiY2uo88vh
	dpSbnv2m
X-Received: by 2002:a05:7300:6417:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-389f636f821mr8594601eec.19.1797267778097;
        Mon, 14 Dec 2026 09:02:58 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm29795295eec.26.2026.12.14.09.02.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:02:57 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-riscv@lists.infradead.org
Cc: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Deepak Gupta <debug@rivosinc.com>,
	Zong Li <zong.li@sifive.com>,
	Jisheng Zhang <jszhang@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 1/2] riscv/shstk: release shadow stack on failed fork
Date: Mon, 14 Dec 2026 14:02:49 -0300
Message-ID: <20261214170250.341275-2-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214170250.341275-1-ivanrwcm25@gmail.com>
References: <20261214170250.341275-1-ivanrwcm25@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same hole as arm64: copy_thread() maps a CLONE_VM shadow stack,
copy_process() fails later, exit_thread() ran but was never
implemented. Select HAVE_EXIT_THREAD and call shstk_release().

shstk_release() already documented this path; connect it. Clear
inherited tracking on the args->fn path for the same CLONE_VM
reason as arm64.

Fixes: fd44a4a85516 ("riscv/shstk: If needed allocate a new shadow stack on clone")
Cc: stable@vger.kernel.org
Cc: Deepak Gupta <debug@rivosinc.com>
Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
---
Changes in v4:
- Resend for the riscv tree. The arm64 half is 078e122f3bf0.
- No code change from v3.

v3: https://lore.kernel.org/linux-riscv/20261028154315.1272705-3-ivanrwcm25@gmail.com/

 arch/riscv/Kconfig          | 1 +
 arch/riscv/kernel/process.c | 9 +++++++++
 2 files changed, 10 insertions(+)

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index d2db8f40c616..72b8799d45d1 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -168,6 +168,7 @@ config RISCV
 	select HAVE_FUNCTION_GRAPH_FREGS
 	select HAVE_FUNCTION_TRACER if HAVE_DYNAMIC_FTRACE
 	select HAVE_EBPF_JIT if MMU
+	select HAVE_EXIT_THREAD
 	select HAVE_GENERIC_TIF_BITS
 	select HAVE_GUP_FAST if MMU
 	select HAVE_FUNCTION_ARG_ACCESS_API
diff --git a/arch/riscv/kernel/process.c b/arch/riscv/kernel/process.c
index 34c1d498d1ca..05b6651fa0fb 100644
--- a/arch/riscv/kernel/process.c
+++ b/arch/riscv/kernel/process.c
@@ -12,6 +12,7 @@
 #include <linux/kernel.h>
 #include <linux/sched.h>
 #include <linux/sched/debug.h>
+#include <linux/sched/task.h>
 #include <linux/sched/task_stack.h>
 #include <linux/tick.h>
 #include <linux/ptrace.h>
@@ -213,6 +214,12 @@ void arch_release_task_struct(struct task_struct *tsk)
 		riscv_v_thread_free(tsk);
 }
 
+void exit_thread(struct task_struct *tsk)
+{
+	/* Failed fork after copy_thread(); deactivate_mm() does not run. */
+	shstk_release(tsk);
+}
+
 int arch_dup_task_struct(struct task_struct *dst, struct task_struct *src)
 {
 	fstate_save(src, task_pt_regs(src));
@@ -261,6 +268,8 @@ int copy_thread(struct task_struct *p, const struct kernel_clone_args *args)
 		p->thread.s[0] = (unsigned long)args->fn;
 		p->thread.s[1] = (unsigned long)args->fn_arg;
 		p->thread.ra = (unsigned long)ret_from_fork_kernel_asm;
+		/* No user shstk alloc here; drop inherited tracking for CLONE_VM. */
+		set_shstk_base(p, 0, 0);
 	} else {
 		/* allocate new shadow stack if needed. In case of CLONE_VM we have to */
 		ssp = shstk_alloc_thread_stack(p, args);
-- 
2.43.0

