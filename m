Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010376;
	b=YkU7MJWvqm/3+bRZYQDTBQS7WzPDHTASbNBWKWEZ6RRKpqP4gHx52brTqSf6EUDpxfvA
	 u2QOWIrPXKe1G+J/WMihmpsmUy0YLetqyOqSpTXxyRymvuTsIjXSCxbLmbtlMkaDlPBKG
	 2Q+c+NCrY2V6zQwQt/BZp5RgphJPug2BKgMGaovWtbjHdXRNDQLQ9cF/Y/jFoEgRKP7CV
	 lTbhye8K4raK35UEWtHcXC7D2CYOaMBuJwntkp6uXStiWik/DTsYi8ltFpaNLT4+IDUbU
	 L/PVOMw0DruEoNwWJwuzI2i/NtqxslltqVY8YPwgxnudMfaYFM9aaPXZdnJYqXKz4PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010376;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5LAcv/GUNj6X+emHqx38VPImwlN9l9ZJw/oqF49m1Po=;
	b=x37xCrC+HABgKxE3OXYsey/apDEw+HiN1nVJxO7RpPxcuuBvOzExGdz1ei5IA9E8C37Z
	 Mlli6FSwrZBA37ljUJr5GiBXPWmk7OdmMDoBO7z+Jk3xXq9BOTClZBtrZdo83oJCTam+Z
	 Ob3VG4aC89Y4PwiVdpA3Qi7BcsWRc3TNS5uWvJ+ogh6yOfeA0gaBo57Ov/qUCLDLf+gKd
	 iBKO1EXPz0N1fMAXsj4Jl46hW3baV3HB/5NYXRkD36SDVf04V0Rf1Y/MQVM0UUXoHQt3n
	 mm10KPztG49sH/sYWW+4IsDg9pneTb0vmFx4/7JRcbzkUu91E2/yXRCWCpSmrfPSykQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGU4EAB1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B2C606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGU4EAB1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D6AA1F01565
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010376;
	bh=5LAcv/GUNj6X+emHqx38VPImwlN9l9ZJw/oqF49m1Po=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KGU4EAB1hy2MeldbJaMCufbEEU/ELkDTUIoN5Hf1WFvH8BOa+OuaT+grhlCLzBmH5
	 lN4MPf8LjMqBiu665hr0+E5UMF5k+pKj1x8LFufe3fteTj4XMW9+KQyol/RucwGEJR
	 HQrTL92lmow078mY25mfIbhrhdwbu5zjlgjxHs75SolH0NCt/79hiXp48+TxNc2ifC
	 7onFw/Da/eGMfbidOrqUKqrxKphyYHNtxGvycb3akMpkvsEAwE5zDwD8n4wkELv234
	 8WsiyPqM48hnA1oMniC9A26YnOKi+1Trgtkaa3t6xnOIWY2d1fIvKkC9cvYfm8ztEL
	 R75d/AfC26inA==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c530a7692bcso174881366b.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:32:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGcIlOfPEAePOu2jwR3EZQJxs01nFyZBkRNSVv9HEXu5kuxE+f91Sq0YDn4ujDMlvAExYAhIH4nmYVDt34=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8ulxmd7BS4I3G7UxlOBe0c8OklX5FS0OPgnqpMs+2GLiI4CrY
	7QBpqdTeLxW6stz5u0+BtCbvcKhD6B7lg9bJdLjKm3T7t0CCDmFGekarQqQHiajqjKY4CgK5oSJ
	UQl8c9uDiQ8xh9lE8f+wvwHZ+MfcLy9o=
X-Received: by 2002:a17:907:1c8b:b0:c41:285a:46a9 with SMTP id
 a640c23a62f3a-c55d1514db2mr267688566b.46.1797010375020; Fri, 11 Dec 2026
 09:32:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211015352.332537-1-fuwenxin@linux.alibaba.com>
In-Reply-To: <20261211015352.332537-1-fuwenxin@linux.alibaba.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Fri, 11 Dec 2026 09:32:43 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOW5r2XXuzB46nig6c3Hv5K5M2SfRMMLUyRhe=2DPmy3w@mail.gmail.com>
X-Gm-Features: Aa3M54oY9YdJ27-50nfGOoOhXyYdFxThdNciNCcR5SI_Ke-A-Q-7vMC9iSybqGQ
Message-ID: <CAO9r8zOW5r2XXuzB46nig6c3Hv5K5M2SfRMMLUyRhe=2DPmy3w@mail.gmail.com>
Subject: Re: [PATCH] KVM: SVM: Re-merge L2's MSRPM when recalculating
 intercepts in guest mode
To: Wenxin Fu <fuwenxin@linux.alibaba.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Yosry Ahmed <yosry.ahmed@linux.dev>, Maxim Levitsky <mlevitsk@redhat.com>, 
	Oliver Yang <oliver.yang@linux.alibaba.com>, Xunlei Pang <xlpang@linux.alibaba.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:54=E2=80=AFPM Wenxin Fu <fuwenxin@linux.alibaba.c=
om> wrote:
>
> Since commit 5a1a726e68ff ("KVM: x86: Use KVM_REQ_RECALC_INTERCEPTS to
> react to CPUID updates"), the recalc after KVM_SET_CPUID2 is deferred to
> vcpu_enter_guest().  KVM_SET_NESTED_STATE activates L2 from ioctl context
> and defers the MSRPM merge to KVM_REQ_GET_NESTED_STATE_PAGES, which is
> processed before KVM_REQ_RECALC_INTERCEPTS.  On the first KVM_RUN after a
> nested state restore, the merge snapshots the "intercept everything"
> msrpm01 from init_vmcb(), and the later recalc never re-merges msrpm02.
> L2 then runs with a stale bitmap until the next nested VMRUN, exiting on
> every MSR access that should be passed through.
>
> On real hardware, a restored L2 exits on every WRMSR/RDMSR FS_BASE that
> should be passed through, slowing MSR-intensive workloads by orders of
> magnitude.  The same staleness occurs when userspace changes the MSR
> filter while L2 runs.
>
> Re-merge the MSRPM at the end of svm_recalc_intercepts() when L2 is
> active, and mark VMCB_PERM_MAP dirty.  On merge failure,
> force_msr_bitmap_recalc stays set so the next merge retries.  Processing
> RECALC before GET_NESTED_STATE_PAGES would fix restore but not the
> filter-change case, and would alter the shared x86 request order.
>
> VMX has an analogous issue (RDPMC exiting written to the loaded vmcs02);
> it will be addressed separately.
>
> Tested with a KVM selftests-style reproducer: the spurious MSR exits
> disappear with this fix.
>
> Fixes: 5a1a726e68ff256f ("KVM: x86: Use KVM_REQ_RECALC_INTERCEPTS to reac=
t to CPUID updates")
> Signed-off-by: Wenxin Fu <fuwenxin@linux.alibaba.com>
> ---
>  arch/x86/kvm/svm/nested.c | 2 +-
>  arch/x86/kvm/svm/svm.c    | 7 +++++++
>  arch/x86/kvm/svm/svm.h    | 1 +
>  3 files changed, 9 insertions(+), 1 deletion(-)
>
> diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
> index 07554089ec05b..d83a49cfc86a7 100644
> --- a/arch/x86/kvm/svm/nested.c
> +++ b/arch/x86/kvm/svm/nested.c
> @@ -292,7 +292,7 @@ int __init nested_svm_init_msrpm_merge_offsets(void)
>   * is optimized in that it only merges the parts where KVM MSR permissio=
n bitmap
>   * may contain zero bits.
>   */
> -static bool nested_svm_merge_msrpm(struct kvm_vcpu *vcpu)
> +bool nested_svm_merge_msrpm(struct kvm_vcpu *vcpu)
>  {
>         struct vcpu_svm *svm =3D to_svm(vcpu);
>         nsvm_msrpm_merge_t *msrpm02 =3D svm->nested.msrpm;
> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index 2dd05cd6b7571..1803736d4edcd 100644
> --- a/arch/x86/kvm/svm/svm.c
> +++ b/arch/x86/kvm/svm/svm.c
> @@ -1133,6 +1133,13 @@ static void svm_recalc_intercepts(struct kvm_vcpu =
*vcpu)
>  {
>         svm_recalc_instruction_intercepts(vcpu);
>         svm_recalc_msr_intercepts(vcpu);
> +
> +       /*
> +        * Re-merge L2's MSRPM if it was built before this recalc, e.g. t=
he
> +        * deferred recalc processed after KVM_SET_NESTED_STATE on restor=
e.
> +        */
> +       if (is_guest_mode(vcpu) && nested_svm_merge_msrpm(vcpu))

Can nested_svm_merge_msrpm() ever legitimately fail here? I don't
think so, and I don't think we should just ignore an unexpected
failure?

> +               vmcb_mark_dirty(to_svm(vcpu)->vmcb, VMCB_PERM_MAP);

It's probably better to move the dirtying into nested_svm_merge_msrpm().

>  }
>
>  static void init_vmcb(struct kvm_vcpu *vcpu, bool init_event)
> diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
> index cd3242811e430..24a699be38935 100644
> --- a/arch/x86/kvm/svm/svm.h
> +++ b/arch/x86/kvm/svm/svm.h
> @@ -547,6 +547,7 @@ static inline bool vmcb12_is_intercept(struct vmcb_ct=
rl_area_cached *control, u3
>  }
>
>  void nested_vmcb02_recalc_intercepts(struct vcpu_svm *svm);
> +bool nested_svm_merge_msrpm(struct kvm_vcpu *vcpu);
>
>  static inline void svm_mark_intercepts_dirty(struct vcpu_svm *svm)
>  {
> --
> 2.43.7
>
>
