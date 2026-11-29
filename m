Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795930087;
	b=lZfuJkWewogaltB41bgI5K7OjnHHgrVr8UXM9KqY0PZA7AxZN77j2W2oDwNuHyYkR0fJ
	 E65ReWUhE21PhXW3F6IksLfltmT1RK5mCVZ3uBOrn68Aaw1W4SphB0Me9Ou75N2yhDw0J
	 gVwnS1DLdyDkKCu0T62eOPVwUk7XsQudvWhlSGxbOpVLM66iGvjeLqVcGNlPxSHjyccyR
	 gITcVek4Ofrlvs39+9ZiRXNL10Y+4jOelA2DQ9UcfKvjqJRNon78jhareHVQXI/9gBsDN
	 7Mr10DGdGJOj4iN7IqRIjsVFNEgPpqVFlKxR1772x3Az5BXRIQGiNk8Lv5EFmfQhAsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795930087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x2CE+Szs28RApEkk9/gwwaft2pFwROYv6bYW6bx/52A=;
	b=mXwTzh9aYBIMGiEAL6+hrDWuT1AzUO7ulc6RkAWFQW9FInhqIP88bZV/iLHuP7EFb3y/
	 IxVSQFQ0N0TQIYU7ky27SYzBAqE4842LYiZ5jgI7ccLlGfvNX/2hayy5e2y6xNOBQJTiQ
	 moK9x0qsbRBbuduqNcWDXREGi2adPsm11sD/xEMFYoNsfvdfxxJqZlWYQcvAaGiL2LGPe
	 HFfJsrx7z5ZL0ezMWw/fWGEiM1svYlK4lEd2Tuief5jSMWpVM3gABwgVUQ6tBYbIo1yaj
	 zjayOTtJVpzxo19hjREJzYD5nWiR1VhPO2oY+AkVe2x8BL7eXecXYz49jdmOLk+spJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=tPlTZuKU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A46606A324
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25A46606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=tPlTZuKU
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso4263582f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 21:28:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795930085; cv=none;
        d=google.com; s=arc-20260327;
        b=J7YnXkfirhor4dk3+cYuLcvacDdFRq6O3M5JuTFNNGVN+CMT/ns08ncEDaWArae47s
         qxDML/vFjASrsfE8G0PgG62ytTX4MfRhedPeKRykSsQY1SOkIEaaBEjcfkBfGpKacIwe
         aH40hf3VozVTFvSSmJ7LX9z2JBH4d5b2tUabYHWZfAb2DdejwZvEdbT+xn6RXUh0vlHY
         578ktxg7erbp4Jou3J6tUH46I7PNMAXjoR4KbM0sS/tEyG5ZTWOCXIh+10DiVJ58s41n
         YoZgi1EPanOR8NifglhWQvfnz8aaeiquI0PuTxNzxsiqsItOoXHw67pgsCahmWJyYo9a
         fyjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x2CE+Szs28RApEkk9/gwwaft2pFwROYv6bYW6bx/52A=;
        fh=OPsCbiFE1yoQMJfGGUpf/9/h9vnTmsPxO7lLq8QNNFQ=;
        b=qHR8Gtw/CAHRNSSQ8Hzp1OZCqw5RVMZvpSm4iDMQPlrMT4p2WFvnQSOaFB98iqSzqs
         6yWrG95xC95+wgdYqtWq4jS4hayCCA4kBV0C6i1mxQpqWeze2QHzZ+AV8meNNncf+xZR
         KnAOWroS1NxB0Y6a+AutrbJkRoGSOYhS2PPuEzjeyvXQNbN1cJ8oqvADzholckCz1+1p
         n4fi3sdDkPn3Ca/7OTnB/psVefq66D1EvSvP7gu8mVHErJQQ+xvtkISMacbsShf08F7g
         jgOE0D1IxMfeFvG8m5RfIE4xp4YSXQnW3CRZGQSvY11PySGagtKpQ0dk9enL80e4ZyqO
         PW4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795930085; x=1796534885; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x2CE+Szs28RApEkk9/gwwaft2pFwROYv6bYW6bx/52A=;
        b=tPlTZuKUS29QaobwKT16PP5N+ilI8gRS6fMNqGkdQgKcg8omCiWm30ZtT2W0z+bIDD
         /Z8FLES9ETJqiqHNrbB1cvUPgu6vpaz5svYFI5wXDnSG0pPpHzCkdiOoLhonsc1Fg0rj
         eZEPwWtLCWhUglpHALH8ApFYYcZMrcAtZXH66REz2CWvx5+eC9Y8NnV5z/1eVLjnQJgS
         iI3rxkAQ35WQcB19jYC65c7H3JxibL/HB8ExHN+i+d+05HcN2TV3tXlXWFn3YT0mWbIu
         lefOj3t6ZfEU0l4acVT1lFWcrZJ0OWsNJEl6T2hY7nWlE5rPjZ5fioJ5zx5awwk2t5AJ
         tFYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795930085; x=1796534885;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x2CE+Szs28RApEkk9/gwwaft2pFwROYv6bYW6bx/52A=;
        b=CZm9mb6YMCx0ErNi/yWY4Mr/2oJc9WQGNxxObKf3IsnoOOJzuZN+g3luIOnLmX+D8H
         wbS0HEILmim2i8bq7EbpXUrQL9+Dj+7R1HtbS7sjrgln5cYIsSLPK4TRaThc0fSGfhr9
         vMmqnZSFyo8GkKDDwQOvet2MoR3J97ocA0UjEgHLmlkKL5oGhs8oMTXM5pgabtCiqS1q
         TaxRzbzn0MYZqgijbldJ90p/RHlAWUx2RjhDfQTIHoorH5AoQf7XvOVaZOoXksF7xzzf
         vOpt8BRgkMhdoR+13bmxv4wPpINUsHZORjDbWlx4wwhuoM3FyRop41X2enrEh/VQSCy3
         iRHQ==
X-Forwarded-Encrypted: i=1; AL+hErGBXdr7b321XqEIbNQflf0YUD8rb66wgnghJ+AowPY60QGyrS2nu4b0cqo/inADnWtAjJWd54ZlgDdCQQ8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3e/lYMu7tmhgRhdf0mOdV7xm7e4b7HYO/W4JRoSu00hlKliqJ
	C1ewr6baWSxny/60RNFHU6/z0UqBjDLV6BG1hMWI/do7ScAkjYAb0XxBSSAVU3NLcm1uIfsFqO7
	nBpMtRnb51ZomeM0rJKp5IL6fQCfkVf0TqJ75IpJgKg==
X-Gm-Gg: AZFdTZfCs+PZEWBYkv8HbZMIjRgQlxSj5Tl06JLY67WW9EiCJCLejR4ma6GdmgG1uT3
	bFR4zjM5obTwEmADlzJUHSimWAgC4TMlnHSvkrxNtH5OAsIwp8C/5bTzZVFWnCXF40WqNEH6hRG
	nAPO0AoPS93sQkgo0q9DH3bNQJzskgZPLPZJazPlBw19BuNJVokTe2eREbDhJa/5znFK8X0gSm6
	ypRa2mRVfoKlZuStDuICIZjuSPYWgTZF2UD2oUdjwwPyPEAAzaFAlPrpQUvXt9Mtp4xtqIzUxkW
	RVen7xLhb84tLOuFycfyYSiIBCEk8WTlUppiH0NNItlWOCvtKSkf6gvYJz5waTsOxOphFMkf+PO
	UpB6Thm4+JAuIGU/SoGlPHBE4q9xDMh96N6NJ0PNnjuQLmbAc01hVtgQxC94690SYYtfQw5r6co
	y/i6QFsK3aptlk4lsJzLysYVm0p5kQkeGRQcLIZ5oHUI1YDhGKCux7rKAO
X-Received: by 2002:a05:6000:2906:b0:4a3:777a:a964 with SMTP id
 ffacd0b85a97d-4aba58de987mr58927214f8f.0.1795930085440; Sat, 28 Nov 2026
 21:28:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <OSQPR01MB63265385597FE472C4209353C2602@OSQPR01MB6326.apcprd01.prod.exchangelabs.com>
In-Reply-To: <OSQPR01MB63265385597FE472C4209353C2602@OSQPR01MB6326.apcprd01.prod.exchangelabs.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 10:57:53 +0530
X-Gm-Features: Aa3M54rW7Q9V6BD_mvxCU9PzCBB7X6o8Y197f4Rn4h1YUuvvQsbebK3q5w-UfD4
Message-ID: <CAAhSdy1XFMQDja52KKYA9VOfQ313PdMSYFBPaxjXwL_rXBT-fA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] RISC-V: KVM: Preserve resident guest Vector state
To: Andy Chiu <tchiu@tenstorrent.com>
Cc: Atish Patra <atish.patra@linux.dev>, Palmer Dabbelt <palmer@dabbelt.com>, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	Paul Walmsley <pjw@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Xiaochun Yu <yxcnew@outlook.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andy,

On Tue, Oct 27, 2026 at 6:52=E2=80=AFPM slack up <yxcnew@outlook.com> wrote=
:
>
> From: Xiaochun Yu <yxcnew@outlook.com>
>
> kvm_arch_vcpu_put() saves the guest Vector state and restores the host
> register file. A later vCPU load on the same hart saves the host again an=
d
> requests a full guest restore, even when no host user touched the Vector
> data registers in between.
>
> This RFC keeps the guest Vector register file resident across a vCPU
> put/load pair when it is safe to do so. A matching load restores only the
> control CSRs; all uncertain cases retain the existing full-restore path.
>
> The series is intentionally conservative:
>
> - every dirty vCPU put still saves the guest state, so guest memory remai=
ns
>   authoritative for migration and userspace access;
> - a per-hart owner records an opaque vCPU identity, an allocation cookie =
and a
>   state generation, without retaining a dereferenceable vCPU pointer;
> - task Vector save/restore/discard, kernel-mode Vector use, preemptible k=
ernel
>   Vector task resume and CPU state changes invalidate a resident guest be=
fore
>   the registers can be reused;
> - reset, dirty saves and KVM_SET_ONE_REG advance the generation;
> - KVM_SET_ONE_REG advances the generation before copy_from_user(), becaus=
e a
>   partial copy can modify the destination and still return EFAULT;
> - the optimization is guarded by a read-only module parameter and default=
s to
>   disabled. The generic invalidation sites are guarded by a static key.
>
> Patch 1 establishes the generic invalidation boundary without changing KV=
M
> behavior. Patch 2 adds the owner tracking, CSR-only restore and tracepoin=
ts.
> Patch 3 adds focused lifetime, ONE_REG and partial-fault regression tests=
.
>
> This series currently depends on the separately posted build fix:
>
>   Message-ID: <OSQPR01MB6326DDE9C2F390EA3F0F444EC2662@OSQPR01MB6326.apcpr=
d01.prod.exchangelabs.com>
>   Link: https://lore.kernel.org/all/OSQPR01MB6326DDE9C2F390EA3F0F444EC266=
2@OSQPR01MB6326.apcprd01.prod.exchangelabs.com/
>
> Ze Huang <ze.huang@oss.qualcomm.com> independently tested that prerequisi=
te
> with GCC 16.2.1 and Clang 23.1.3 and supplied a Tested-by tag in this rep=
ly:
>
>   Link: https://lore.kernel.org/all/DMCBQSJ0B22A.2TDXAXPJNPZL2@oss.qualco=
mm.com/
>
> Validation on Torvalds master 21a7f44fd076:
>
> - CONFIG_RISCV_ISA_V=3Dy, CONFIG_KVM=3Dm: full Image + modules build;
> - CONFIG_RISCV_ISA_V=3Dn, CONFIG_KVM=3Dm: full Image + modules build;
> - lifetime, ONE_REG and partial-fault tests pass with the fast path disab=
led
>   and enabled;
> - nested KVM/RVV smoke passes 3/3 with the fast path enabled;
> - the smoke trace recorded 785 owner hits, 784 CSR-only restores and eigh=
t
>   conservative full fallbacks, with no trace-buffer overwrite;
> - no emergency, alert, critical or error messages were present in dmesg.
>
> Development note: OpenAI Codex was used in an extended interactive sessio=
n to
> assist with source analysis, implementation and selftest drafting, experi=
ment
> orchestration, patch review and changelog preparation. The prompts focuse=
d on
> modeling per-hart ownership as a cache-validity problem, enumerating Vect=
or
> register invalidation boundaries, reproducing partial KVM_SET_ONE_REG wri=
tes
> and reviewing the resulting patches. The build and runtime results above =
were
> collected from the stated test environment rather than inferred by the mo=
del.
>
> The nested QEMU result demonstrates functional behavior and event counts =
only;
> it is not presented as a performance result. Hardware performance measure=
ment
> remains future work.
>
> Feedback is especially welcome on whether the generic invalidation callba=
ck is
> an acceptable RISC-V Vector/KVM boundary, whether the default-off module
> parameter is useful for the first version, and whether the behavior patch
> should be split further after the interface direction is agreed.
>
> Xiaochun Yu (3):
>   riscv: vector: Add a guest owner invalidation hook
>   RISC-V: KVM: Preserve guest Vector state across vCPU put/load
>   KVM: riscv: selftests: Add Vector owner regression tests
>
>  arch/riscv/include/asm/kvm_host.h             |   4 +
>  arch/riscv/include/asm/kvm_vcpu_vector.h      |  54 +++-
>  arch/riscv/include/asm/processor.h            |   1 +
>  arch/riscv/include/asm/vector.h               |  31 +++
>  arch/riscv/kernel/kernel_mode_vector.c        |  38 +++
>  arch/riscv/kvm/trace.h                        |  98 +++++++
>  arch/riscv/kvm/vcpu.c                         |  54 +++-
>  arch/riscv/kvm/vcpu_vector.c                  | 252 +++++++++++++++++-
>  tools/testing/selftests/kvm/Makefile.kvm      |   3 +
>  .../kvm/riscv/vector_owner_fault_test.c       | 147 ++++++++++
>  .../kvm/riscv/vector_owner_lifetime_test.c    | 127 +++++++++
>  .../kvm/riscv/vector_owner_onereg_test.c      | 191 +++++++++++++
>  12 files changed, 976 insertions(+), 24 deletions(-)
>  create mode 100644 tools/testing/selftests/kvm/riscv/vector_owner_fault_=
test.c
>  create mode 100644 tools/testing/selftests/kvm/riscv/vector_owner_lifeti=
me_test.c
>  create mode 100644 tools/testing/selftests/kvm/riscv/vector_owner_onereg=
_test.c
>
>
> base-commit: 21a7f44fd0765fcc5194130b28767786eba1d1e7
> prerequisite-patch-id: 370f0468ecd4354950ab075162058e4b7c31768b
> --
> 2.43.0

We need more reviews on this one. Can you please have a look at this series=
 ?

Regards,
Anup
