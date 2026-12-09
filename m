Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781585;
	b=Hbpitueeik3+K7gkKMkUe/R5jctHWPFNm+LBY4lCVfVRxxoxHb7KO5RqyNLck6OrOjS9
	 qObl0rkw5NCrycMCM7MSpSu+UaG6UNuOiDUfJshgoY6E6jRbFmDwhumazmMuEyJsZ6E9C
	 zRJ8z4aqB+ZOEJbshfvEtrCoqta/tANHO3S40qj27rZ//VBW0COW9w+ATXOkyf5NkSGTO
	 uP/sMobs5iOfQgkr3JosH89IDLup3qYBfKikkj1M5XlXVZFnOU+de2pfa0rTPLQxV/wpu
	 EAg39NDSTIMDGHIE3bUyf73qPVdOby7wI9vKGzgeJsmWZiMOZW/esEisRP4fTTPhe4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781585;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=oykhmLmbIPGADS3Zn50GP243306699vfJDQlk8xShW4=;
	b=ZTsr5AiES5dRnRXT3XHJxpM3WO+i/H7B2fDAXOfEC0Nb7WWvntgRI+VIzqJKl3WxdM3c
	 dkF3i9TVsfxnCaJRjNtRL1Xud7jyUaiEZbfpyuiuTYFtsAWk2IFHz2mDb6+bf5qpououX
	 Ttky74eqFLYoiPbV7pchd9IYT2UlJABNqIxenmch8Mva3bsnihqcBR9wFpb/R887UzsL1
	 PmvbOd1jM1HjOw+eqTaaqnw6ZnHfjp61TLxBkcDIfX42oywUjbcEWLkQw7MANkTUw5ya4
	 WUxNPg9MO1D2q3A1JjPVdr/r5Iv3sJlBrwvAzxHV/ySIOTHRr8ILotJDVfGJEwdeBOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZQApFFEJ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=k2lOtc2b;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD931606A693
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD931606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZQApFFEJ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=k2lOtc2b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796781584;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oykhmLmbIPGADS3Zn50GP243306699vfJDQlk8xShW4=;
	b=ZQApFFEJq6lVO1EoyeGxrSMMyLo2nI7yiOTmArXghqa9fkwxw9ncD5oF8KqoKk/lBZdZG4
	J8ElUmtQj7aEpGaAeB4f2T1bfD6N06mqkfEdLsx0zXE3KbtgW6l/SrN7moWHHGPcf3vHtT
	eGSrl+tL5nkdURdQUhKmi7E4g4LYDr0=
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-663-qK5zLQjFO8maeqZ9aGD9yg-1; Wed, 9 Dec 2026 01:59:42 +0000
X-MC-Unique: qK5zLQjFO8maeqZ9aGD9yg-1
X-Mimecast-MFC-AGG-ID: qK5zLQjFO8maeqZ9aGD9yg_1796781581
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38751f8cc15so1155251eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:59:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796781581; x=1797386381; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oykhmLmbIPGADS3Zn50GP243306699vfJDQlk8xShW4=;
        b=k2lOtc2bpRiXivBEIbgXSj8xQpOAFikIHKkWaLO2eVUcf3RSxJIa69S4XMdo095qo/
         sM2E8SX5+fN4tdRTMJ4gtSnJCJqNpVDE1eC3FNrYgf3OT7b8WLMg8F0ttM0PmPl5HpI6
         W/HtK91mnqM5FA+5dsxT03BoVK/IOFTREBTdJdTOyFxE2KOwylpg8wSw+LulHWNWb6uw
         /6XrFQjOD8Kd/I0zKme792Y+N3HLTdJjaZfs8wK3UthMg0ls5O7kXXnGVRIu3G9Ixjpd
         yanyU/Keo0oxhajRQP6V/9vZSj+lYWDL7SgD5pqHLSiHeL3m0o/B7WbiSJ2/vs2UOduo
         GP6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781581; x=1797386381;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oykhmLmbIPGADS3Zn50GP243306699vfJDQlk8xShW4=;
        b=pqN4SKZaoq1sn/GgbGVicpDQZXNSPME5RbbIOOuKefZEdMR8nH6YSrh44DZE2E+yV1
         toI9puRtNgSmtsNY63zX+FFjz8GmOs3WGylIauhjZbgB1RwQyT3S+/wxYfXsYgnK5QHD
         Dfu9LovmRYiowWJS/rShKDx18hn3Ac3aWi+IW5gSwLqlat/woeDxSnsKpAEb/TomakMY
         zqul+xVgaARbrsToUdfU8MPWiUto9uVd8ULg/wzYC8rvhuL2zTiuikPf4AKT68BIx6Kw
         2qzH9mC4CNijF2LBOs1/FDUzFAUBxTQnUM50dIRuRaKSDxfWdNtGNdUvLd5JQ99NtwkX
         CKig==
X-Forwarded-Encrypted: i=1; AL+hErF8rvJnI913zcliUto3bmWIwi1587NT23CNDcrpzkFIhZpiq/ci/TOWylQilzMaZBa8UYWNxzdWLm83hdk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEl/Ik74/ID09sNHiC5kRw1JnZbq1GECTJnfGPSIcJTTOSE7n+w
	rRw4KB9aYt1I16kI6npM4c9QkuhMpdEnC7ToW0/vCNdDQgcGa5pwO37Rfl5MGTs7DLMO44sXRhJ
	2OmHSJ+T4v414aI7/vF8GweLOZ4cquSXZAxiLJ4yxwOjNWaA9kwC4sgwI20YliiK4Hw==
X-Gm-Gg: AZFdTZeeZXS44wFksUd5GUsQQPDPkHpgfCUFeYzHnGzaPcHvAeTDr70dlMkYhu9ttMw
	dLDDpRcOuQbnwC6KTWt3tU01KQQUAw4+8q/JpZKBj+jGYqc0eZz3WxBtgdI8A/ZCWI54Li8umJo
	/X+svgkycMdjn9skO+nmUZYDrsvvXygdaUArRxF0D1zAjpWDyzjpUdpFh+ER9gHHFVsuks0kcjv
	vs2e+gjx1phvTbCjh/xumDsl8E66hhtL4b15+Y2A33a42tjiOtcJl9eEHxR0+i5cTFCdALh/Lw6
	MtGhrjg1mG52liZ7Yo+02OZd+0MoyPawPPrIXNr6lhCNqG1U8SbQvtD3fW0mxewvAS41FquFmrv
	VlFoOKcf864e+3f/zR2QiOzz6F6halbCE7J5NtlG1xSIhjHx+AcRd0KDHkUrQ82WAMwfYmpG6Qq
	5LJ9kfYg==
X-Received: by 2002:a05:693c:2204:20b0:387:4a26:f4d1 with SMTP id 5a478bee46e88-389bc5929aamr1257066eec.41.1796781580960;
        Tue, 08 Dec 2026 17:59:40 -0800 (PST)
X-Received: by 2002:a05:693c:2204:20b0:387:4a26:f4d1 with SMTP id 5a478bee46e88-389bc5929aamr1257030eec.41.1796781580275;
        Tue, 08 Dec 2026 17:59:40 -0800 (PST)
Received: from smtpclient.apple ([2600:1010:b06f:aa92:a556:6ff2:2517:6f38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm2482235eec.17.2026.12.08.17.59.38
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 08 Dec 2026 17:59:39 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.100.1.1.12\))
Subject: Re: [RFC PATCH bpf-next 2/5] x86/fpu: Implement user SIMD register
 access
From: Derek Parker <deparker@redhat.com>
In-Reply-To: <976d3d02-f650-48e3-ac15-79f15cb8bb8c@intel.com>
Date: Tue, 8 Dec 2026 17:59:26 -0800
Cc: bpf@vger.kernel.org,
 ast@kernel.org,
 daniel@iogearbox.net,
 andrii@kernel.org,
 eddyz87@gmail.com,
 memxor@gmail.com,
 tglx@kernel.org,
 mingo@redhat.com,
 bp@alien8.de,
 dave.hansen@linux.intel.com,
 x86@kernel.org,
 mhiramat@kernel.org,
 oleg@redhat.com,
 peterz@infradead.org,
 rostedt@goodmis.org,
 linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <0C0F079D-5C75-4817-930C-FFB061A35426@redhat.com>
References: <20261208213000.2441599-1-deparker@redhat.com>
 <20261208213000.2441599-3-deparker@redhat.com>
 <976d3d02-f650-48e3-ac15-79f15cb8bb8c@intel.com>
To: Dave Hansen <dave.hansen@intel.com>
X-Mailer: Apple Mail (2.3901.100.1.1.12)


> On Dec 8, 2026, at 3:24=E2=80=AFPM, Dave Hansen =
<dave.hansen@intel.com> wrote:
>=20
> On 12/8/26 13:29, Derek Parker wrote:
>> On x86-64, register numbers 0-15 select XMM0-XMM15. Copy the low 8 or
>> 16 bytes even if the task uses AVX or AVX-512. The upper YMM/ZMM bits
>> are not returned. Return -EINVAL for register numbers outside 0-15 or
>> any other length, including 32 and 64 bytes.
>>=20
>> Read from the task's fpstate. Save live registers first, without =
setting
>> TIF_NEED_FPU_LOAD. Sampling should not force a restore on return to
>> user space. Return zeroes for an SSE component in XSAVE init state.
>>=20
>> Check for an active fpregs_lock() section before taking the lock. On
>> KVM guest exit the fpstate pointer can already refer to the task =
while
>> the hardware still holds guest registers. Checking ownership under =
the
>> lock alone would miss that case. Once locked, reject kernel FPU use
>> and guest fpstate before copying the register.
> XSAVE and the FPU code is ... not nice. We're going to need
> substantially more motivation than that to justify something poking =
this
> deeply into its core.
>=20
>> +static bool fpregs_lock_active(void)
>> +{
>> +	if (IS_ENABLED(CONFIG_PREEMPT_RT))
>> +		return preempt_count() & PREEMPT_MASK;
>> +	return softirq_count();
>> +}
>=20
> This just seems like pure voodoo. I don't even know what to say. This
> might actually _work_ implementation wise, but it seems like the most
> fragile of fragile hacks.
>=20
>> +/*
>> + * Read 8 or 16 bytes of one of the current task's user XMM =
registers.
>> + *
>> + * Save live user registers to fpstate as fpu_sync_fpstate() does, =
without
>> + * changing TIF_NEED_FPU_LOAD or forcing a restore on return to user =
space.
>> + *
>> + * A kprobe can run in the middle of an FPU state change. For =
example, on
>> + * guest exit fpu_swap_kvm_fpstate() switches the fpstate pointer =
back to
>> + * the task before restoring its registers. Reject nested =
fpregs_lock()
>> + * sections before taking a snapshot. Under the lock, =
kernel_fpu_allowed
>> + * and is_guest tell us whether the kernel or a guest owns the =
registers.
>> + */
>> +int arch_read_user_simd_reg(u32 regno, void *dst, u32 len)
>> +{
>> +	struct fpstate *fps;
>> +	struct fpu *fpu;
>> +	void *xmm;
>> +	int ret =3D len;
>> +
>> +	if (regno >=3D 16 || (len !=3D 8 && len !=3D 16))
>> +		return -EINVAL;
>> +
>> +	if (current->flags & (PF_KTHREAD | PF_USER_WORKER))
>> +		return -EAGAIN;
>> +
>> +	if (fpregs_lock_active())
>> +		return -EAGAIN;
>> +
>> +	fpu =3D x86_task_fpu(current);
>> +
>> +	fpregs_lock();
>> +
>> +	fps =3D fpu->fpstate;
>> +	if (!this_cpu_read(kernel_fpu_allowed) || fps->is_guest) {
>> +		ret =3D -EAGAIN;
>> +		goto out_unlock;
>> +	}
>> +
>> +	if (!test_thread_flag(TIF_NEED_FPU_LOAD))
>> +		save_fpregs_to_fpstate(fpu);
>> +
>> +	if (use_xsave()) {
>> +		/* An absent init-state SSE component represents all =
zeroes. */
>> +		xmm =3D get_xsave_addr(&fps->regs.xsave, XFEATURE_SSE);
>> +		if (!xmm) {
>> +			memset(dst, 0, len);
>> +			goto out_unlock;
>> +		}
>> +	} else {
>> +		xmm =3D &fps->regs.fxsave.xmm_space[0];
>> +	}
>> +
>> +	memcpy(dst, xmm + regno * 16, len);
>> +
>> +out_unlock:
>> +	fpregs_unlock();
>> +	return ret;
>> +}
>> +#endif /* CONFIG_HAVE_USER_SIMD_REG_ACCESS */
>=20
> Could you talk a little bit about the decisions you made to implement
> this with so many low-level pieces of the FPU infrastructure? Are =
there
> no other similar users? Was there no code to refactor that can has a
> similar role but can be reused for this task?
>=20
> Can we make this feature XSAVE-only?
>=20

Hi Dave,

Apologies, this series shouldn't have seen the light of day as-is. I
have a significantly cleaner (and saner) implementation that uses
regset_get() instead of all of these FPU changes, which turn out to be
unnecessary. Since this series is already out, I'll send the corrected
one as v2.

Sorry for the mistake, and huge thanks for the quick review, which let
me catch and correct this.

Derek

