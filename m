Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898440;
	b=3e7TD/6VFIHpkVcEeozyMisRNnwUPm6+KgqRvYsmUICsMdljofihQAMIZzPG/5b8VxkG
	 59K0cAcJ7tkPkD3NRqxOXIRQG+IAVoGJ3Gb69DjjfgLQMpEnh91VTEMDrC8u3D+ZEyFVA
	 GYvhre3B4TWma9P21mL4nZUH6B/+u5oAT6Eqz+8Wt4h+pVRgVvQsPZ6GT1DZEJgSmquGx
	 +wvrSWdqcKpKM3zanJgVBo3Zh+gzeghR8QYT2fmviS9lzLcapcA3QeUOGQoqc1qZs1fYM
	 98fF2oPC37NZZPLod3FFm8NJ4PjUVGH4FyCJuvGCugKgGGHna70GNfAWy4pwwVYJw+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GJ0OHKNwRRk0DoplhhRobwu/IVs0Gs9Qq6aZ7ao/qjI=;
	b=5ZewEE3msORhbsl7lrwd2pzVkzN17qrVXnoZmFXdQWk6+FFbLukbIER4mj0sq9djVv5/
	 Gz299oELrGr40dZEcQzbvtXtTkel35HAFQykZTe15GIqupKzyUWud5+MQAw1AXZaykAKe
	 FSgEm4iUHIcWuxP9/N8+zzpQYbRBh8quF0QbNlGeZIlPD9F7Yj1c9KfN7BA4Ggs+5iE7G
	 xRp9U64vufdlufltmjQdUHkglgEdaU3IfpDVyzLAmG8k3yAM4HQIhi/QG+vs1Tc+Lw+EK
	 q1z2TiRX7EhhL6ZPoc80ykiQP7RPxAGUA/UpXZUxQwMUbpoEpmjoIgiZTaepWV2Docg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=QUcyJvcx;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205C7606A335
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 205C7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=QUcyJvcx
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso338733a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796898438; x=1797503238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GJ0OHKNwRRk0DoplhhRobwu/IVs0Gs9Qq6aZ7ao/qjI=;
        b=QUcyJvcx/ibJRH0nuC94yiL231JV2qK2eN3J9gKpZe14DPBaw77rkL38tg4INdrUY5
         bglub/7jO4oM0pMWlDo0gaGUYhoXfw08lIjM0BkmyiMLAOURW8HpuswSApamtlWYwz/H
         f9xBqWh+nGcMMF+8wnL1Sb7hoJ0Y5VWDTanaA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898438; x=1797503238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GJ0OHKNwRRk0DoplhhRobwu/IVs0Gs9Qq6aZ7ao/qjI=;
        b=DVlgvqXha+0u5wcFYlYP7sbOGEoxUCK06HfOPk58Xcgxij9tOU4TyDrFDyomtsSMdw
         wa49h6+qhApYgugKMBuh8qxg3k2r1h7E3k7WVlZugO0v7I9PRznMEUa1LHMHpgpUOSsW
         7YYvi/fzVCqZehuMPKauF6vde6SOMAtDwVbCv3rgqFwpru1PaifQpS/xbDzIaj/IM04z
         L60NJKCH66HOShmqRJvfYr/oiGMIVZpKdg2hlw5NqnJE7+VGqrKnqFtgmwU1Idmu4OeP
         DMu/dzEr+r2XaQbX0EFHHr4Ft27QsXntFJEBCGAR3Lyu7v29K2qPO5Lwt8hM8R8IE6Dd
         jVnQ==
X-Forwarded-Encrypted: i=1; AL+hErHs5QWHuieIo0RSr+K8j6rcqQjzhzFUbXL2CsTHDK34KjFyrfmJMY9N4Wm74f3Tn7Jp+HstemhMOPKEj3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJMxKYhVpwwiDGYuBq9iG2NhtAz2QWfjX60VVIa+96jFx5kv1F
	1Puzzf6VDXkrNerxR8DZWpMnCh6xH8/jibog0t9Su2IVfbzOOz3459PO4cbJoSOM1rQ=
X-Gm-Gg: AZFdTZcCcDH2avWlb4tIGu5nqBdB2BdkQZ/bG1SxDTcVcjLwmSUJUB5RU53uypDWQyr
	Nbfcssftk3Hzpl0MrD6CZu28O7AiPZEEQl+pRYNKVij8Fz+cj5z9usqbzlXNrM0rZoYDx9p27Uv
	vGTPJGcjHcvE4RgNSkVK9fScSEL+hMbLsD9ovpl/4Cwea0hk1GiNbsVNiHDHE6icI6pKFGGAJF/
	cKvlLNf+q28n6n0zjK3unq+hI3vSnR+3Mz1kX6vrTQRtvWvnDiP1FyfarZBaOpFRpdllp2LsAMb
	i0BT3hyCZdR4aj6n9qbNYS0jni6ByuPg2NqIPbU/N0J1NquCqGA8TBUAuZpyWprpQPG+Ahbj4jm
	tQPh4c2/n7dQECsNfvxOzaMjkAnA1eg5x3vs9zf04Wxzezd+sx61gCw0/hheSUgxmI8jeXkPdmG
	vCemtVIl2knxrgeSVchegBFHvhezrfZ6NAq8DKKPnDG8Cb8kiYpWjMggHRXBZCazPC7iuY66hWJ
	kdxgGXY6Gk+YekdfJ3DheBPVlxNHedgqfjgu3DC4HQ3Ylzd/1fyPHgUycKs4qkNAxpDVPIVf987
	nWDKz7VvJ3hkYy3YHwqykXtbCYuBJFRvDYD8oQMou2hOxzG5xA6FLQ6uV3IuWCysqbPLXcGsCxr
	VmaDc2szFX4e/Hjc=
X-Received: by 2002:a17:90b:4acc:b0:3b4:1877:8d31 with SMTP id 98e67ed59e1d1-3b86f4f95dfmr6295679a91.55.1796898438393;
        Thu, 10 Dec 2026 02:27:18 -0800 (PST)
Received: from shiro (p1780023-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.207.120.23])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b89d35857csm3472449a91.3.2026.12.10.02.27.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:27:17 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: geert@linux-m68k.org
Cc: gerg@linux-m68k.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>,
	Paolo Pisati <p.pisati@gmail.com>
Subject: [PATCH v2 1/4] m68k: Add and use wrapper for FPU inline asm
Date: Thu, 10 Dec 2026 19:26:41 +0900
Message-ID: <20261210102644.3643649-2-daniel@0x0f.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210102644.3643649-1-daniel@0x0f.com>
References: <20261210102644.3643649-1-daniel@0x0f.com>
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

The assembler will refuse to assemble instructions that aren't
supported on the current "chip". This includes the FPU instructions.

For inline asm blocks that need to use chip specific instructions
we manually set chip to the one needed to get the assembler to take
the instructions and since chip propagates to all of the following
inline asm blocks in the same source file we set it to generic "68k"
after the instructions.

The problem with this is that in a kernel built for only the 68040 or
68060 "68k" doesn't allow for the FPU instructions. Currently if the
above pattern happens earlier in the same file (maybe via an include)
chip will be set to 68k and FPU instructions will fail to assemble.

FPU instructions are a bit of pain because we also need to consider
coldfire. Coldfire doesn't want the same chip as classic m68k.

Add FPU_ASM() to wrap FPU instruction inline asm and do the right
chip dance for classic m68k and coldfire, and use it in signal.c
where the fsave/frestore were duplicated for coldfire.

Reviewed-by: Greg Ungerer <gerg@linux-m68k.org>
Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
Tested-by: Paolo Pisati <p.pisati@gmail.com>
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---
 arch/m68k/include/asm/fpu.h |  6 ++++
 arch/m68k/kernel/process.c  | 19 ++++++-----
 arch/m68k/kernel/setup_mm.c |  2 +-
 arch/m68k/kernel/signal.c   | 63 +++++++++----------------------------
 4 files changed, 32 insertions(+), 58 deletions(-)

diff --git a/arch/m68k/include/asm/fpu.h b/arch/m68k/include/asm/fpu.h
index ab12be88d75f..5ff246444e67 100644
--- a/arch/m68k/include/asm/fpu.h
+++ b/arch/m68k/include/asm/fpu.h
@@ -21,4 +21,10 @@
 #define FPSTATESIZE (0)
 #endif
 
+#ifdef CONFIG_COLDFIRE
+#define FPU_ASM(insns)	insns
+#else
+#define FPU_ASM(insns)	".chip 68k/68881\n\t" insns "\n\t.chip 68k"
+#endif
+
 #endif /* __M68K_FPU_H */
diff --git a/arch/m68k/kernel/process.c b/arch/m68k/kernel/process.c
index f5a07a70e938..ef76d2aea12c 100644
--- a/arch/m68k/kernel/process.c
+++ b/arch/m68k/kernel/process.c
@@ -34,6 +34,7 @@
 #include <linux/uaccess.h>
 #include <linux/elfcore.h>
 
+#include <asm/fpu.h>
 #include <asm/traps.h>
 #include <asm/machdep.h>
 #include <asm/setup.h>
@@ -97,7 +98,7 @@ void flush_thread(void)
 #ifdef CONFIG_FPU
 	if (!FPU_IS_EMU) {
 		unsigned long zero = 0;
-		asm volatile("frestore %0": :"m" (zero));
+		asm volatile (FPU_ASM("frestore %0") : : "m" (zero));
 	}
 #endif
 }
@@ -182,7 +183,8 @@ int copy_thread(struct task_struct *p, const struct kernel_clone_args *args)
 #ifdef CONFIG_FPU
 	if (!FPU_IS_EMU) {
 		/* Copy the current fpu state */
-		asm volatile ("fsave %0" : : "m" (p->thread.fpstate[0]) : "memory");
+		asm volatile (FPU_ASM("fsave %0")
+			      : : "m" (p->thread.fpstate[0]) : "memory");
 
 		if (!CPU_IS_060 ? p->thread.fpstate[0] : p->thread.fpstate[2]) {
 			if (CPU_IS_COLDFIRE) {
@@ -197,8 +199,8 @@ int copy_thread(struct task_struct *p, const struct kernel_clone_args *args)
 						"m" (p->thread.fpcntl[2])
 					      : "memory");
 			} else {
-				asm volatile ("fmovemx %/fp0-%/fp7,%0\n\t"
-					      "fmoveml %/fpiar/%/fpcr/%/fpsr,%1"
+				asm volatile (FPU_ASM("fmovemx %/fp0-%/fp7,%0\n\t"
+						      "fmoveml %/fpiar/%/fpcr/%/fpsr,%1")
 					      :
 					      : "m" (p->thread.fp[0]),
 						"m" (p->thread.fpcntl[0])
@@ -207,7 +209,8 @@ int copy_thread(struct task_struct *p, const struct kernel_clone_args *args)
 		}
 
 		/* Restore the state in case the fpu was busy */
-		asm volatile ("frestore %0" : : "m" (p->thread.fpstate[0]));
+		asm volatile (FPU_ASM("frestore %0")
+			      : : "m" (p->thread.fpstate[0]));
 	}
 #endif /* CONFIG_FPU */
 
@@ -235,7 +238,7 @@ int elf_core_copy_task_fpregs(struct task_struct *t, elf_fpregset_t *fpu)
 		char fpustate[216];
 
 		/* First dump the fpu context to avoid protocol violation.  */
-		asm volatile ("fsave %0" :: "m" (fpustate[0]) : "memory");
+		asm volatile (FPU_ASM("fsave %0") : : "m" (fpustate[0]) : "memory");
 		if (!CPU_IS_060 ? !fpustate[0] : !fpustate[2])
 			return 0;
 
@@ -251,11 +254,11 @@ int elf_core_copy_task_fpregs(struct task_struct *t, elf_fpregset_t *fpu)
 					"m" (fpu->fpregs[0])
 				      : "memory");
 		} else {
-			asm volatile ("fmovem %/fpiar/%/fpcr/%/fpsr,%0"
+			asm volatile (FPU_ASM("fmovem %/fpiar/%/fpcr/%/fpsr,%0")
 				      :
 				      : "m" (fpu->fpcntl[0])
 				      : "memory");
-			asm volatile ("fmovemx %/fp0-%/fp7,%0"
+			asm volatile (FPU_ASM("fmovemx %/fp0-%/fp7,%0")
 				      :
 				      : "m" (fpu->fpregs[0])
 				      : "memory");
diff --git a/arch/m68k/kernel/setup_mm.c b/arch/m68k/kernel/setup_mm.c
index c7e8de0d34bb..51b5881078cd 100644
--- a/arch/m68k/kernel/setup_mm.c
+++ b/arch/m68k/kernel/setup_mm.c
@@ -223,7 +223,7 @@ void __init setup_arch(char **cmdline_p)
 	/* clear the fpu if we have one */
 	if (m68k_fputype & (FPU_68881|FPU_68882|FPU_68040|FPU_68060|FPU_COLDFIRE)) {
 		volatile int zero = 0;
-		asm volatile ("frestore %0" : : "m" (zero));
+		asm volatile (FPU_ASM("frestore %0") : : "m" (zero));
 	}
 #endif
 
diff --git a/arch/m68k/kernel/signal.c b/arch/m68k/kernel/signal.c
index e628b859ef21..fa36d519de69 100644
--- a/arch/m68k/kernel/signal.c
+++ b/arch/m68k/kernel/signal.c
@@ -45,6 +45,7 @@
 #include <linux/extable.h>
 #include <linux/resume_user_mode.h>
 
+#include <asm/fpu.h>
 #include <asm/setup.h>
 #include <linux/uaccess.h>
 #include <asm/traps.h>
@@ -306,24 +307,15 @@ static inline int restore_fpu_state(struct sigcontext *sc)
 				    "m" (sc->sc_fpcntl[1]),
 				    "m" (sc->sc_fpcntl[2]));
 	    } else {
-		__asm__ volatile (".chip 68k/68881\n\t"
-				  "fmovemx %0,%%fp0-%%fp1\n\t"
-				  "fmoveml %1,%%fpcr/%%fpsr/%%fpiar\n\t"
-				  ".chip 68k"
+		__asm__ volatile (FPU_ASM("fmovemx %0,%%fp0-%%fp1\n\t"
+					  "fmoveml %1,%%fpcr/%%fpsr/%%fpiar")
 				  : /* no outputs */
 				  : "m" (*sc->sc_fpregs),
 				    "m" (*sc->sc_fpcntl));
 	    }
 	}
 
-	if (CPU_IS_COLDFIRE) {
-		__asm__ volatile ("frestore %0" : : "m" (*sc->sc_fpstate));
-	} else {
-		__asm__ volatile (".chip 68k/68881\n\t"
-				  "frestore %0\n\t"
-				  ".chip 68k"
-				  : : "m" (*sc->sc_fpstate));
-	}
+	__asm__ volatile (FPU_ASM("frestore %0") : : "m" (*sc->sc_fpstate));
 	err = 0;
 
 out:
@@ -397,10 +389,8 @@ static inline int rt_restore_fpu_state(struct ucontext __user *uc)
 					    "m" (fpregs.f_fpcntl[1]),
 					    "m" (fpregs.f_fpcntl[2]));
 		} else {
-			__asm__ volatile (".chip 68k/68881\n\t"
-					  "fmovemx %0,%%fp0-%%fp7\n\t"
-					  "fmoveml %1,%%fpcr/%%fpsr/%%fpiar\n\t"
-					  ".chip 68k"
+			__asm__ volatile (FPU_ASM("fmovemx %0,%%fp0-%%fp7\n\t"
+						  "fmoveml %1,%%fpcr/%%fpsr/%%fpiar")
 					  : /* no outputs */
 					  : "m" (*fpregs.f_fpregs),
 					    "m" (*fpregs.f_fpcntl));
@@ -411,14 +401,7 @@ static inline int rt_restore_fpu_state(struct ucontext __user *uc)
 			     context_size))
 		goto out;
 
-	if (CPU_IS_COLDFIRE) {
-		__asm__ volatile ("frestore %0" : : "m" (*fpstate));
-	} else {
-		__asm__ volatile (".chip 68k/68881\n\t"
-				  "frestore %0\n\t"
-				  ".chip 68k"
-				  : : "m" (*fpstate));
-	}
+	__asm__ volatile (FPU_ASM("frestore %0") : : "m" (*fpstate));
 	err = 0;
 
 out:
@@ -437,15 +420,8 @@ static inline void save_fpu_state(struct sigcontext *sc, struct pt_regs *regs)
 		return;
 	}
 
-	if (CPU_IS_COLDFIRE) {
-		__asm__ volatile ("fsave %0"
-				  : : "m" (*sc->sc_fpstate) : "memory");
-	} else {
-		__asm__ volatile (".chip 68k/68881\n\t"
-				  "fsave %0\n\t"
-				  ".chip 68k"
-				  : : "m" (*sc->sc_fpstate) : "memory");
-	}
+	__asm__ volatile (FPU_ASM("fsave %0")
+			  : : "m" (*sc->sc_fpstate) : "memory");
 
 	if (CPU_IS_060 ? sc->sc_fpstate[2] : sc->sc_fpstate[0]) {
 		fpu_version = sc->sc_fpstate[0];
@@ -469,10 +445,8 @@ static inline void save_fpu_state(struct sigcontext *sc, struct pt_regs *regs)
 					  : /* no inputs */
 					  : "memory");
 		} else {
-			__asm__ volatile (".chip 68k/68881\n\t"
-					  "fmovemx %%fp0-%%fp1,%0\n\t"
-					  "fmoveml %%fpcr/%%fpsr/%%fpiar,%1\n\t"
-					  ".chip 68k"
+			__asm__ volatile (FPU_ASM("fmovemx %%fp0-%%fp1,%0\n\t"
+						  "fmoveml %%fpcr/%%fpsr/%%fpiar,%1")
 					  : "=m" (*sc->sc_fpregs),
 					    "=m" (*sc->sc_fpcntl)
 					  : /* no inputs */
@@ -497,14 +471,7 @@ static inline int rt_save_fpu_state(struct ucontext __user *uc, struct pt_regs *
 		return err;
 	}
 
-	if (CPU_IS_COLDFIRE) {
-		__asm__ volatile ("fsave %0" : : "m" (*fpstate) : "memory");
-	} else {
-		__asm__ volatile (".chip 68k/68881\n\t"
-				  "fsave %0\n\t"
-				  ".chip 68k"
-				  : : "m" (*fpstate) : "memory");
-	}
+	__asm__ volatile (FPU_ASM("fsave %0") : : "m" (*fpstate) : "memory");
 
 	err |= __put_user(*(long *)fpstate, (long __user *)&uc->uc_fpstate);
 	if (CPU_IS_060 ? fpstate[2] : fpstate[0]) {
@@ -531,10 +498,8 @@ static inline int rt_save_fpu_state(struct ucontext __user *uc, struct pt_regs *
 					  : /* no inputs */
 					  : "memory");
 		} else {
-			__asm__ volatile (".chip 68k/68881\n\t"
-					  "fmovemx %%fp0-%%fp7,%0\n\t"
-					  "fmoveml %%fpcr/%%fpsr/%%fpiar,%1\n\t"
-					  ".chip 68k"
+			__asm__ volatile (FPU_ASM("fmovemx %%fp0-%%fp7,%0\n\t"
+						  "fmoveml %%fpcr/%%fpsr/%%fpiar,%1")
 					  : "=m" (*fpregs.f_fpregs),
 					    "=m" (*fpregs.f_fpcntl)
 					  : /* no inputs */
-- 
2.55.0

