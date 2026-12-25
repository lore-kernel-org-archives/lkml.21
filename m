Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798188493;
	b=AeKHZ0bQK1lGDudMvYQAWvp0G1e2LUsZRW12rg8E27Ql3Ax4XiSZmy6FZbg9e0I688xN
	 ts9Pd0goq0RfcW3ASHWR92nw48MbUBu+lIgBV4Gamnus5GwWI9BMisTB6Svb6cBk5ixgw
	 G4qES57hhij2qlDSSEGtQ9dt5j0NIarJh6KuV88zBnaxeybb6FiPwKwB15SYBskj/KMwi
	 jAHIu23FKWULDXHNTDIJ53B1a/YMMIyA2T2tCRf759kT6Zn6PhZq2YBWmw517JNLCY63z
	 GhTM4rvEVkxndA9dyu+c2eu/+jrD/N7uKVNmbq3ddADeOuUQsU/sihuYIJuMbsrevww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3QR6Nf7+niwBuS4FNNfYzUJFu8wqICRmMKH3QkLJjMc=;
	b=fOyb2TWery+fnQrYwSVa7h3oxQjG9AiIPXKbANc/HJPD+65nwdECqTIefQuSveVH3SpV
	 NJuvpnOPpHh8Kg1Se/cGiiGsiJTevWKVfVntxOBx8pAWB/cCpvN1bq+Pqw4+qVTjwGox/
	 na3BQe12+7JTwrycgWDZo7XHkh/SPir1Dspe+DyP2weG2ZA1wQS10dVBCbGeVWthoBDaR
	 o16sVB7NiKTQcmzaqt3kfX8zfm4iFj9EC9E/dXqfBIU7Npi+Fp9kZbaPUwoIYUqhQyOyF
	 W3wcDyfMkYsAyKe+BD92eNsqsKXgGln1VlQot2f6BRvIu2c6Ku11xdgq8IMSpxXvkdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KIMFBIiV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE31606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KIMFBIiV
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-866bde3393eso735145a34.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:48:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798188492; cv=none;
        d=google.com; s=arc-20260327;
        b=BYcatc8FKbVf79m/mvnvHIq+VwJ7bj+2LYLfH5Bf8oos0Er6+7KLPRXo0dqKXLKPyl
         HMy+OLZlvoZIaSL13u5y41w9jxzlZh++SftmaoYwgFVmMQvSRR/Od12inIhzrtuihCcd
         qkkd46OZTUEp6PFyH4yES/sHK68avnMWXO+LTy/5RyahFKOwV4er2kmbXrVtz7OcfZeP
         Sr+Zx1CSIXy6/7YcPBpx8KwYwNc/psxNf/34/I1Ym7Tvz4L+ewrFNJQmrZ6oOo4+BoxK
         fRF3DIkOdQKaMSlEp6gFTq38xJ99Gd+pT8xQ5ETnhUrKwFygAph5m0KLS2YadoF8fXaa
         erXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3QR6Nf7+niwBuS4FNNfYzUJFu8wqICRmMKH3QkLJjMc=;
        fh=1ROejojt9W73Euq78eY6ns2bkIiWSOa133Xcna929SY=;
        b=eh+WBiZP4i02P4FAKCQGHpCmrSgvCHTyKKjnoM9fO3IC2lMr5BsyJlGZ1eOqx/C+lI
         ri7QuKw0+fwfgQUHstrBoDqycJr0eX/bXsfdcMwcW++pHSGv2Hqa+w9Kjm8h7g0PVqiP
         5ksWecWS2iaJc7h3gv+lVyzcRuo04nyJDOUbfyHRMCRII09bIwwjd56YtDwB72AmzDvA
         1t/iHBLzxWyQcEMhnEdxz4HjCIBhw4k0KRLZMYsZcjiDvLVvQfowmg8veKV3vpXlCj8M
         lJOq3GyR9/mSx2ixHFNLsz8GgiKSYUFZa46iQA5kozM+d8Jv7NVQc+Dzg/RsqQgFn+QM
         lX6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798188492; x=1798793292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3QR6Nf7+niwBuS4FNNfYzUJFu8wqICRmMKH3QkLJjMc=;
        b=KIMFBIiV6i1mTlKF7iLihgoYzR0LwNEuOi3PGv0DaoxGqZ61jXKuFJ2kZx7aCfh62U
         L9OTSEB9WuHDFbpTI21hu83F/xGfZIygcB67SIkXu27J4xbXgXkc5jIsHNP7j0VtbeRA
         XWr69EfLxxpJXw99upHyvrDAgs5VeJcOPRYK2qkdgpLX3wdTRogPeR4G6KyNQuqXqJ+K
         ooBnXS1/kmVnjo8aFXkg4QjF1eajCA3AwihCdsPhCyF5ujVLQ+TyHBrW6hB+GML4TDRO
         06lu1E1da3aWtYCzAOsH12exIgbbXxcbrVp8KsjfBXcfKDCVPyeGlhoLsjDtSl1+QnHc
         30Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798188492; x=1798793292;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3QR6Nf7+niwBuS4FNNfYzUJFu8wqICRmMKH3QkLJjMc=;
        b=N+ruHc9iDyl8LwtFcGBbUk8EXg39QzEevlwesaEqquBw5YZzfgx2NC7/wPDbPDHfLN
         WnPq5Ejno6auuXEaVYuA7W/4AsUyFzgjIgg2JTlJhQdLQuX7nz07YEuXbJJGRgJ/Ip+x
         eUF40uNr9E+hRZGnNYfcGLWc0DPYOPv8z+8qQgADVP6KqjHvVefsbvcmCQL3dM2T+Ux4
         QpMoE1ojeBgoMSZm8urcVZI3UhNEtKM6dcaX0hvvhLZxooLcqxZj4BrZmKSeRAuauRqB
         d1H6BN9p2CxWCvCC6ykEwmyvE7/PhajbbnVrovNemxZ6thCwPCC+W3VzwS+OJtdkiFQ1
         R4gQ==
X-Forwarded-Encrypted: i=1; AL+hErGN/9FR29CqZA4J7UtND4Q4/cFECIGFIcJ3JGNHcdXC4cMfBgKIJyIEmpSh+3ngFPl4hlw/xakTZ/PFLd8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0Qj7egqDyRINNgd47xd5YwX4WKUcd+RmZT6SlIY0FUzIiymgG
	sUkBDEU5cY0+PHGY/iIF3YBqWwM2vmvLiIwj1DzH7wMhi34nprPl3YfjLnZksJbKPzatAlRAvBF
	QF697Qc0KWBmx8Fd8FTuXqOSt/vsCmD1s+Y9/qaR01Q==
X-Gm-Gg: AZFdTZevlJkDr9jefLTc7jKKLZU8RXvve92yF6qKC9mgmIaTRBj66v6Kk+iyD0NuthW
	q/UODtXn7QwcQHz3/nq/YypAKgy8BKK2FpxhkQTBXe0QaQ0WhD150k3xnhuUK94oK6AeP88uUtQ
	MbRckBBjEHX6v/zfGOxERmv2Q3i/a3Qq/ahwBcpjUsb4a52Q4QvInydQmrJNBNMLuI8+rMI8Aq2
	HxWC5rX9QTcz750KqaLjYlgsHtwywQB8Rqj5X1730yG+qeNDVImoOag7Yc3Q/dwwEiB4OzX/44s
	htfqtFFDKNJmZVJTTNiFY/o7HYVXf1qioCcD2CvKelhojkoLZsJMUdCnljgivTjaT1mUzx2+znV
	tLU1Gc3M/fQ+UTniUcGel5F1MtpvRkIdtzvd8RqwVPiIL1wl7EX9uBEzgF4Nf
X-Received: by 2002:a05:6820:161f:b0:716:d48a:ee93 with SMTP id
 006d021491bc7-73ac696224amr8799307eaf.61.1798188481811; Fri, 25 Dec 2026
 00:48:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207150604.44872-1-yang.yicong@picoheart.com> <20261207150604.44872-2-yang.yicong@picoheart.com>
In-Reply-To: <20261207150604.44872-2-yang.yicong@picoheart.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Fri, 25 Dec 2026 16:47:50 +0800
X-Gm-Features: Aa3M54rqzEcIjgqjgfdpyrzhkTuS7LY1mhmjbIUE1fyk_CwmDZL1ZE3kQaWn9Dc
Message-ID: <CAEEQ3w=HSrZMT9Cwo7fqctHnAErsBLA3dKNEY59f=4L8JMJB5g@mail.gmail.com>
Subject: Re: [External] [PATCH v8 1/4] riscv: Make get_insn public for
 instruction fault handling
To: Yicong Yang <yang.yicong@picoheart.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	linux-riscv@lists.infradead.org, conor@kernel.org, wangruikang@iscas.ac.cn, 
	ganboing@gmail.com, alex@ghiti.fr, cleger@meta.com, geshijian@picoheart.com, 
	niehaitao@picoheart.com, gaohan@iscas.ac.cn, jszhang@kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yicong,

On Mon, Dec 7, 2026 at 11:06=E2=80=AFPM Yicong Yang <yang.yicong@picoheart.=
com> wrote:
>
> Currently two places (vector and misaligned load/store) need
> to get fault instructions for handling and they implement the
> function separately. This is a common function so make
> get_insn() public in asm/insn.h for doing this job to make it
> less fragile and improve the maintainability.
>
> Also fix a bug that Bo Gan noticed: get_user() is insufficient
> in this case since it's possible for the instruction segment
> mapped as execute-only and get_user() doesn't have permissions
> to load it. The architecture provides sstatus.MXR for handling
> this so set MXR when reading userspace instruction. Allow the
> page fault from get_insn() on execute-only page as well.
>

Could you add a prep patch in the next revision to clear p->thread.sum
in copy_thread()? A child can inherit a stale SR_SUM bit from its parent
and restore it on its first switch-in. This predates the series and
goes back to 788aa64c01f1 ("riscv: save the SR_SUM status over switches").

Thanks,
Yunhui

> Tested-by: Han Gao <gaohan@iscas.ac.cn>
> Signed-off-by: Yicong Yang <yang.yicong@picoheart.com>
> ---
>  arch/riscv/include/asm/csr.h         |  1 +
>  arch/riscv/include/asm/insn.h        | 55 ++++++++++++++++++++++++++++
>  arch/riscv/include/asm/processor.h   |  2 +-
>  arch/riscv/kernel/asm-offsets.c      |  6 +--
>  arch/riscv/kernel/entry.S            | 14 +++----
>  arch/riscv/kernel/traps_misaligned.c | 52 --------------------------
>  arch/riscv/kernel/vector.c           |  6 +--
>  arch/riscv/mm/fault.c                | 14 ++++---
>  8 files changed, 79 insertions(+), 71 deletions(-)
>
> diff --git a/arch/riscv/include/asm/csr.h b/arch/riscv/include/asm/csr.h
> index 621f84d1898f..e790cc2b8065 100644
> --- a/arch/riscv/include/asm/csr.h
> +++ b/arch/riscv/include/asm/csr.h
> @@ -17,6 +17,7 @@
>  #define SR_SPP         _AC(0x00000100, UL) /* Previously Supervisor */
>  #define SR_MPP         _AC(0x00001800, UL) /* Previously Machine */
>  #define SR_SUM         _AC(0x00040000, UL) /* Supervisor User Memory Acc=
ess */
> +#define SR_MXR         _AC(0x00080000, UL) /* Make eXecutable Readable *=
/
>
>  /* zicfilp landing pad status bit */
>  #define SR_SPELP       _AC(0x00800000, UL)
> diff --git a/arch/riscv/include/asm/insn.h b/arch/riscv/include/asm/insn.=
h
> index ad348d8b8857..5537f892a200 100644
> --- a/arch/riscv/include/asm/insn.h
> +++ b/arch/riscv/include/asm/insn.h
> @@ -600,4 +600,59 @@ static inline void riscv_insn_insert_utype_itype_imm=
(u32 *utype_insn, u32 *itype
>         *utype_insn |=3D (imm & RV_U_IMM_31_12_MASK) + ((imm & BIT(11)) <=
< 1);
>         *itype_insn |=3D ((imm & RV_I_IMM_11_0_MASK) << RV_I_IMM_11_0_OPO=
FF);
>  }
> +
> +#define __read_insn(regs, insn, insn_addr, type)                       \
> +({                                                                     \
> +       int __ret;                                                      \
> +                                                                       \
> +       if (user_mode(regs)) {                                          \
> +               csr_set(CSR_STATUS, SR_MXR);                            \
> +               __ret =3D get_user((insn), (type __user *) insn_addr);   =
 \
> +               csr_clear(CSR_STATUS, SR_MXR);                          \
> +       } else {                                                        \
> +               (insn) =3D *(type *)(insn_addr);                         =
 \
> +               __ret =3D 0;                                             =
 \
> +       }                                                               \
> +                                                                       \
> +       __ret;                                                          \
> +})
> +
> +static inline int get_insn(struct pt_regs *regs, ulong epc, ulong *r_ins=
n)
> +{
> +       ulong insn =3D 0;
> +
> +       if (epc & 0x2) {
> +               ulong tmp =3D 0;
> +
> +               if (__read_insn(regs, insn, epc, u16))
> +                       return -EFAULT;
> +               /* __get_user() uses regular "lw" which sign extend the l=
oaded
> +                * value make sure to clear higher order bits in case we =
"or" it
> +                * below with the upper 16 bits half.
> +                */
> +               insn &=3D GENMASK(15, 0);
> +               if ((insn & __INSN_LENGTH_MASK) !=3D __INSN_LENGTH_32) {
> +                       *r_insn =3D insn;
> +                       return 0;
> +               }
> +               epc +=3D sizeof(u16);
> +               if (__read_insn(regs, tmp, epc, u16))
> +                       return -EFAULT;
> +               *r_insn =3D (tmp << 16) | insn;
> +
> +               return 0;
> +       } else {
> +               if (__read_insn(regs, insn, epc, u32))
> +                       return -EFAULT;
> +               if ((insn & __INSN_LENGTH_MASK) =3D=3D __INSN_LENGTH_32) =
{
> +                       *r_insn =3D insn;
> +                       return 0;
> +               }
> +               insn &=3D GENMASK(15, 0);
> +               *r_insn =3D insn;
> +
> +               return 0;
> +       }
> +}
> +
>  #endif /* _ASM_RISCV_INSN_H */
> diff --git a/arch/riscv/include/asm/processor.h b/arch/riscv/include/asm/=
processor.h
> index e9d339bcb7e9..2ea52a33b1e5 100644
> --- a/arch/riscv/include/asm/processor.h
> +++ b/arch/riscv/include/asm/processor.h
> @@ -120,7 +120,7 @@ struct thread_struct {
>         struct __riscv_d_ext_state fstate;
>         unsigned long bad_cause;
>         unsigned long envcfg;
> -       unsigned long sum;
> +       unsigned long sum_mxr;
>         u32 riscv_v_flags;
>         u32 vstate_ctrl;
>         struct __riscv_v_ext_state vstate;
> diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/asm-offs=
ets.c
> index a75f0cfea1e9..b6de2179570b 100644
> --- a/arch/riscv/kernel/asm-offsets.c
> +++ b/arch/riscv/kernel/asm-offsets.c
> @@ -35,7 +35,7 @@ void asm_offsets(void)
>         OFFSET(TASK_THREAD_S9, task_struct, thread.s[9]);
>         OFFSET(TASK_THREAD_S10, task_struct, thread.s[10]);
>         OFFSET(TASK_THREAD_S11, task_struct, thread.s[11]);
> -       OFFSET(TASK_THREAD_SUM, task_struct, thread.sum);
> +       OFFSET(TASK_THREAD_SUM_MXR, task_struct, thread.sum_mxr);
>
>         OFFSET(TASK_TI_CPU, task_struct, thread_info.cpu);
>         OFFSET(TASK_TI_PREEMPT_COUNT, task_struct, thread_info.preempt_co=
unt);
> @@ -352,8 +352,8 @@ void asm_offsets(void)
>                   offsetof(struct task_struct, thread.s[11])
>                 - offsetof(struct task_struct, thread.ra)
>         );
> -       DEFINE(TASK_THREAD_SUM_RA,
> -                 offsetof(struct task_struct, thread.sum)
> +       DEFINE(TASK_THREAD_SUM_MXR_RA,
> +                 offsetof(struct task_struct, thread.sum_mxr)
>                 - offsetof(struct task_struct, thread.ra)
>         );
>
> diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
> index 628b85e3915a..71e116771d39 100644
> --- a/arch/riscv/kernel/entry.S
> +++ b/arch/riscv/kernel/entry.S
> @@ -172,13 +172,13 @@ SYM_CODE_START(handle_exception)
>         save_from_x6_to_x31
>
>         /*
> -        * Disable user-mode memory access as it should only be set in th=
e
> -        * actual user copy routines.
> +        * Disable user-mode memory access and MXR as it should only be s=
et in
> +        * the actual user copy routines.
>          *
>          * Disable the FPU/Vector to detect illegal usage of floating poi=
nt
>          * or vector in kernel space.
>          */
> -       li t0, SR_SUM | SR_FS_VS
> +       li t0, SR_SUM | SR_MXR | SR_FS_VS
>  #ifdef CONFIG_64BIT
>         li t1, SR_ELP
>         or t0, t0, t1
> @@ -443,15 +443,15 @@ SYM_FUNC_START(__switch_to)
>         REG_S s10, TASK_THREAD_S10_RA(a3)
>         REG_S s11, TASK_THREAD_S11_RA(a3)
>
> -       /* Save and clear the user space access flag. */
> -       li    s1, SR_SUM
> +       /* Save and clear the user space access and MXR flag. */
> +       li    s1, SR_SUM | SR_MXR
>         csrrc s0, CSR_STATUS, s1
> -       REG_S s0, TASK_THREAD_SUM_RA(a3)
> +       REG_S s0, TASK_THREAD_SUM_MXR_RA(a3)
>
>         /* Save the kernel shadow call stack pointer */
>         scs_save_current
>         /* Restore context from next->thread */
> -       REG_L s0,  TASK_THREAD_SUM_RA(a4)
> +       REG_L s0,  TASK_THREAD_SUM_MXR_RA(a4)
>         and   s0,  s0, s1
>         csrs  CSR_STATUS, s0
>         REG_L ra,  TASK_THREAD_RA_RA(a4)
> diff --git a/arch/riscv/kernel/traps_misaligned.c b/arch/riscv/kernel/tra=
ps_misaligned.c
> index 6e8ae6c66322..f10f14001480 100644
> --- a/arch/riscv/kernel/traps_misaligned.c
> +++ b/arch/riscv/kernel/traps_misaligned.c
> @@ -129,58 +129,6 @@ static unsigned long get_f32_rs(unsigned long insn, =
u8 fp_reg_offset,
>  #define GET_F32_RS2C(insn, regs) (get_f32_rs(insn, 2, regs))
>  #define GET_F32_RS2S(insn, regs) (get_f32_rs(RVC_RS2S(insn), 0, regs))
>
> -#define __read_insn(regs, insn, insn_addr, type)       \
> -({                                                     \
> -       int __ret;                                      \
> -                                                       \
> -       if (user_mode(regs)) {                          \
> -               __ret =3D get_user(insn, (type __user *) insn_addr); \
> -       } else {                                        \
> -               insn =3D *(type *)insn_addr;              \
> -               __ret =3D 0;                              \
> -       }                                               \
> -                                                       \
> -       __ret;                                          \
> -})
> -
> -static inline int get_insn(struct pt_regs *regs, ulong epc, ulong *r_ins=
n)
> -{
> -       ulong insn =3D 0;
> -
> -       if (epc & 0x2) {
> -               ulong tmp =3D 0;
> -
> -               if (__read_insn(regs, insn, epc, u16))
> -                       return -EFAULT;
> -               /* __get_user() uses regular "lw" which sign extend the l=
oaded
> -                * value make sure to clear higher order bits in case we =
"or" it
> -                * below with the upper 16 bits half.
> -                */
> -               insn &=3D GENMASK(15, 0);
> -               if ((insn & __INSN_LENGTH_MASK) !=3D __INSN_LENGTH_32) {
> -                       *r_insn =3D insn;
> -                       return 0;
> -               }
> -               epc +=3D sizeof(u16);
> -               if (__read_insn(regs, tmp, epc, u16))
> -                       return -EFAULT;
> -               *r_insn =3D (tmp << 16) | insn;
> -
> -               return 0;
> -       } else {
> -               if (__read_insn(regs, insn, epc, u32))
> -                       return -EFAULT;
> -               if ((insn & __INSN_LENGTH_MASK) =3D=3D __INSN_LENGTH_32) =
{
> -                       *r_insn =3D insn;
> -                       return 0;
> -               }
> -               insn &=3D GENMASK(15, 0);
> -               *r_insn =3D insn;
> -
> -               return 0;
> -       }
> -}
> -
>  union reg_data {
>         u8 data_bytes[8];
>         ulong data_ulong;
> diff --git a/arch/riscv/kernel/vector.c b/arch/riscv/kernel/vector.c
> index b112166d51e9..1e37810035a9 100644
> --- a/arch/riscv/kernel/vector.c
> +++ b/arch/riscv/kernel/vector.c
> @@ -184,8 +184,8 @@ EXPORT_SYMBOL_GPL(riscv_v_vstate_ctrl_user_allowed);
>
>  bool riscv_v_first_use_handler(struct pt_regs *regs)
>  {
> -       u32 __user *epc =3D (u32 __user *)regs->epc;
> -       u32 insn =3D (u32)regs->badaddr;
> +       unsigned long epc =3D regs->epc;
> +       unsigned long insn =3D regs->badaddr;
>
>         if (!(has_vector() || has_xtheadvector()))
>                 return false;
> @@ -200,7 +200,7 @@ bool riscv_v_first_use_handler(struct pt_regs *regs)
>
>         /* Get the instruction */
>         if (!insn) {
> -               if (__get_user(insn, epc))
> +               if (get_insn(regs, epc, &insn))
>                         return false;
>         }
>
> diff --git a/arch/riscv/mm/fault.c b/arch/riscv/mm/fault.c
> index 04ed6f8acae4..98b9437e85c7 100644
> --- a/arch/riscv/mm/fault.c
> +++ b/arch/riscv/mm/fault.c
> @@ -246,15 +246,19 @@ static inline void vmalloc_fault(struct pt_regs *re=
gs, int code, unsigned long a
>         local_flush_tlb_page(addr);
>  }
>
> -static inline bool access_error(unsigned long cause, struct vm_area_stru=
ct *vma)
> +static inline bool access_error(struct pt_regs *regs, struct vm_area_str=
uct *vma)
>  {
> -       switch (cause) {
> +       switch (regs->cause) {
>         case EXC_INST_PAGE_FAULT:
>                 if (!(vma->vm_flags & VM_EXEC)) {
>                         return true;
>                 }
>                 break;
>         case EXC_LOAD_PAGE_FAULT:
> +               /* Allow execute-only page fault from get_insn() */
> +               if ((vma->vm_flags & VM_EXEC) && (regs->status & SR_MXR))
> +                       break;
> +
>                 /* Write implies read */
>                 if (!(vma->vm_flags & (VM_READ | VM_WRITE))) {
>                         return true;
> @@ -266,7 +270,7 @@ static inline bool access_error(unsigned long cause, =
struct vm_area_struct *vma)
>                 }
>                 break;
>         default:
> -               panic("%s: unhandled cause %lu", __func__, cause);
> +               panic("%s: unhandled cause %lu", __func__, regs->cause);
>         }
>         return false;
>  }
> @@ -351,7 +355,7 @@ void handle_page_fault(struct pt_regs *regs)
>         if (!vma)
>                 goto lock_mmap;
>
> -       if (unlikely(access_error(cause, vma))) {
> +       if (unlikely(access_error(regs, vma))) {
>                 vma_end_read(vma);
>                 count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
>                 tsk->thread.bad_cause =3D cause;
> @@ -392,7 +396,7 @@ void handle_page_fault(struct pt_regs *regs)
>          */
>         code =3D SEGV_ACCERR;
>
> -       if (unlikely(access_error(cause, vma))) {
> +       if (unlikely(access_error(regs, vma))) {
>                 tsk->thread.bad_cause =3D cause;
>                 bad_area(regs, mm, code, addr);
>                 return;
> --
> 2.54.0 (Apple Git-157)
