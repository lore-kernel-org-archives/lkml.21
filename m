Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307887;
	b=mj5aGF5VMtecay7TWrJAo7uo+u36jvAmckk43wzIPFbq5n4r4E5sEfJ/fVrcQzBm3d9S
	 +H1a/RoGF+7ncTa8YkeCvekGxLYkTsZ0koLicq2C0z+2n2wlHv6wJxKgfprwhTmUTb8yA
	 B8dqo+VfAlgQJjruAt1Z1c8CoVlprECU2fx+kDsN8swwng92EMDNQlCFKC1TAEgtOpN8+
	 7dIy1xI6gLJU/8iziI7oQ3QX5K4FvbqOWVcMqTvBcKb/prLrT2EjxO555pDaL6hBuAPZ2
	 q6GpiHgFytCKeZoC/n5rf5T3M40cULkqvtgVEJJZ4uxp5jmtlRtWwtOZKedhztvLsxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aFnAioslCPsaTDjKHbsGKUtvsojyao9Hn9zhfwZBhzU=;
	b=ODT6L/h8mgoBXP2BObC0geFDqf/jK8f6+lN/QBS0ol+HniMsYtGuKznEiKlX9ER3s2lA
	 yMx827U1Isl5M6lq6QzHArqLxP4m5itVBBpHlbBJac7HIiDjeDYqBPLGbGcGAs7o/jeeb
	 Vu/ITc001W26JdfVLhdr2l6cVjblE00thRaZA7y/a6oohe8izDJ7TevGPvOuw28CSG9sX
	 s2K1SyQmHywd7biQfGEcrRHcidFjn/Yk0NJ4BGKxMFZDPJKhMTvXMWiRMUeVL+1fbegy/
	 m8+TRRkPngtlFdTrebOTAIrr5RQAUugUdlhU2mjL3E74hv5rzxtv8yuAFDIsJbPQoGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5DfGFYl;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D38E606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D38E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5DfGFYl
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a2dca7d39so459309eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307886; x=1797912686; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aFnAioslCPsaTDjKHbsGKUtvsojyao9Hn9zhfwZBhzU=;
        b=t5DfGFYlnxtTS4IyUbVakJDQb6ha3VLKDlioC/EW3keqPfIKTvCecvsEth2Cmk8uNT
         1xHSITl9l8AWJRMMy4efGaFv0TxuCKR3HEVK7/JhftS7t2swzAWea1BuKt3LjRkg4fRF
         OSuZyb8wWmZ5l6j2WcjwHYGveJaoK17upC6eXdNjK/2EUC6UAgy9AU5Wv006ON5nP42J
         cpYmlisUfPx2oUo82U0vJSV+2eN4nH9nm25MpEzrpiRsQZ5f0ULQHSCu1Ln0G78I32Nx
         u/J84bIvPRCmoau53M/5wPftgKJVAg/UUT3JqU7xcqmP8bnJ7+7sXMRDuxg3QmUoxKho
         WAXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307886; x=1797912686;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aFnAioslCPsaTDjKHbsGKUtvsojyao9Hn9zhfwZBhzU=;
        b=gseU6y1H121LvKj/FF+JKuFsCiE+ePmN+NiKUlEIG8jtvhNxV2IjS9fTRztW7eAd+T
         n+J1Tl9a4eT3ZeOHxhPRdS/NAz2/DqCE/zPIRqTOl2HuCIJywz+AcKdeideVAUVaTGAm
         9U067webUQcxpnwy6Irkfp9nsj9adS/qsPkgjQRAgsta8w13ijXjmiTSPjntptE+DELP
         nxXyZ4zNwtrDsxy0FfCQBTBhiJeF/6e9HIY/lFsNWeAFV8YqKL1cbJGJU0Js3NtVYULE
         tWN99f1wLebhj83C7+w4YZm2SmC0YLHGzBeHqb2ZpcYwDN05qFTZkx4yNE8QdAQgxMRk
         8UDw==
X-Forwarded-Encrypted: i=1; AL+hErGIoHopYqMOrlEfcsQRK5e8TLDaUNJxD9PpscHJw+IEYXXEtRJT18qKAMLZkTpH8fq3ev6oU0S0Z7P7g9c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jSURcITw5uln66aqhT4WZVMjG7JXbrxQ3q0iL9txtlRIvZiql
	mAVec4E+0OBohiJIzUaZMtd61gX9R3aFN3HAhVjcRmxm783P8zRWZpm3
X-Gm-Gg: AZFdTZciZ2BTabdhOCe6iUCDFVau73cWt75uPdBaeiPHy5TKcQzwiSEOVceh0lPalkk
	nT1qHoDek865f7LBeEtB/E0KCH3KAGbB04yhK6THlmeBTeJtlDTTGYedCd0nue5Q5SmJWxyh35c
	EbiPD6/GlDxRxvpipYLdI/jRcz/7a0wsxaSfhpulY7tZDkDG5U2hslU8Rjcz5j18bBkSqVtMNtM
	2ToKumLXvnVBqynnD61wWaDtMXALpJ+8zNfM/9DveJVUd3A8P7r1uWR68CGwO+AX5ZPTjMKtvM6
	a8LELU91aIOLN3yvbXgHvJzsq2LG5S8vpSyIzCudMkXZ2PUtunDYmnXQeSsbjQa+U+P31OEbloA
	TJXhSk2k7gP+6M/xmfX+tciyzzqJPKKH3p1VoGEb+/BSB2LOCy/y90rYnbjLooDbTenBnsrxE68
	YYnzCz7wdjHccUXC6OurORB+08Le6XlYinTCZ7EkbT58j49vp21lSMPGANtCAmzfkFwLd+qx9bE
	lT7gYxpxcof7qRUD1qBBzQdF5OPKbpuGgIsEUqdsoIbCxQqyVG1eIkuTCaQ2eJcZkHAuKEKxr0r
	NLu+w/jAizlWY7+Xdai3dKMH10vacmfJ1zW2Az9iFRdeaj1bc8IWHfQ6
X-Received: by 2002:a05:7300:4305:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-389fc92e725mr9091758eec.6.1797307885909;
        Mon, 14 Dec 2026 20:11:25 -0800 (PST)
Received: from localhost ([2400:2650:24e0:bf00:cc77:213f:afc3:65e2])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1343sm1689481eec.3.2026.12.14.20.11.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:11:25 -0800 (PST)
Date: Tue, 15 Dec 2026 13:11:23 +0900
From: Zhenyu Wang <zhenyuw.linux@gmail.com>
To: Nikita Zhandarovich <n.zhandarovich@fintech.ru>
Cc: Zhi Wang <zhi.wang.linux@gmail.com>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org, lvc-project@linuxtesting.org
Subject: Re: [PATCH v2] drm/i915/gvt: validate LRCA-derived guest context
 range
Message-ID: <ayC96xPzDlx-jKVh@dell-wzy>
References: <20261126102857.2719890-1-n.zhandarovich@fintech.ru>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126102857.2719890-1-n.zhandarovich@fintech.ru>

On Thu, Nov 26, 2026 at 01:28:54PM +0300, Nikita Zhandarovich wrote:
> The GVT execlist context handling code derives GGTT page addresses from
> desc->lrca in several places:
>  - intel_vgpu_create_workload()
>  - populate_shadow_context()
>  - update_guest_context()
> 
> These paths translate addresses based on desc->lrca + page_index, but do
> not first verify that the referenced guest context range fits in 32-bit
> GMA space.
> 
> If desc->lrca is close enough (0xFFFFE, for instance) to the top
> encodable page value, the page addition can exceed the representable
> 32-bit GMA range before the value is shifted and truncated for address
> translation.
> 
> Fix this by validating the full LRCA-derived context range once during
> workload creation, based on the engine context size, and reject invalid
> descriptors before any GPA translation is attempted.
> 
> Also, use the same context page count helper in
> populate_shadow_context() and update_guest_context(), so validation
> and the later context accesses share the Broadwell RCS0 special case.
> 
> Found by Linux Verification Center (linuxtesting.org) with static
> analysis tool SVACE.
>

I don't think this check is practically useful, as we already check if
lrca's ring GMA address really belongs to target vGPU, although we
don't check full context page range...but even adding that check would
be better than this one.

> Fixes: 28c4c6ca7f79 ("drm/i915/gvt: vGPU workload submission")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikita Zhandarovich <n.zhandarovich@fintech.ru>
> ---
> v1 -> v2: 
>  - Reuse the page count helper in both context copy paths, as suggested
>    by the automated review of v1 [1].
>  - Clarify the two-page minimum and simplify the range check.
> 
> Important note: v1 was ignored, I imagine, due to the fact that
> i915.CI.Full tests did not all have PASS status [2]. Since v1 patch
> only touched GVT-g workload creation and tests showed new issues
> on GLK, TGL and DG2, there is a significant chance that the issues
> were unrelated to the patch.
> 
> [1] https://lore.gitlab.freedesktop.org/drm-ai-reviews/review-patch1-20260529132430.1636603-1-n.zhandarovich%40fintech.ru/T/#m10cace1cbe046c03d2e77ed02d37ab9e9114b2ac
> [2] https://lore.kernel.org/all/178012771442.26597.9069021566063616599@6beec6c84f66/
> 
>  drivers/gpu/drm/i915/gvt/scheduler.c | 41 ++++++++++++++++++++--------
>  1 file changed, 30 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/gvt/scheduler.c b/drivers/gpu/drm/i915/gvt/scheduler.c
> index 15fdd514ca83..42cae61d3e79 100644
> --- a/drivers/gpu/drm/i915/gvt/scheduler.c
> +++ b/drivers/gpu/drm/i915/gvt/scheduler.c
> @@ -68,6 +68,28 @@ static void set_context_pdp_root_pointer(
>  		ring_context->pdps[i].val = pdp[7 - i];
>  }
>  
> +static unsigned long
> +intel_vgpu_context_page_num(const struct intel_engine_cs *engine)
> +{
> +	if (IS_BROADWELL(engine->i915) && engine->id == RCS0)
> +		return 19;
> +
> +	return engine->context_size >> PAGE_SHIFT;
> +}
> +
> +static bool
> +intel_vgpu_lrca_range_valid(const struct intel_engine_cs *engine, u32 lrca)
> +{
> +	unsigned long context_page_num = intel_vgpu_context_page_num(engine);
> +
> +	/* Workload creation always accesses the page at LRCA + 1. */
> +	if (context_page_num < 2)
> +		return false;
> +
> +	return context_page_num - 1 <=
> +		(U32_MAX >> I915_GTT_PAGE_SHIFT) - lrca;
> +}
> +
>  static void update_shadow_pdps(struct intel_vgpu_workload *workload)
>  {
>  	struct execlist_ring_context *shadow_ring_context;
> @@ -135,7 +157,6 @@ static void sr_oa_regs(struct intel_vgpu_workload *workload,
>  static int populate_shadow_context(struct intel_vgpu_workload *workload)
>  {
>  	struct intel_vgpu *vgpu = workload->vgpu;
> -	struct intel_gvt *gvt = vgpu->gvt;
>  	struct intel_context *ctx = workload->req->context;
>  	struct execlist_ring_context *shadow_ring_context;
>  	void *dst;
> @@ -220,11 +241,7 @@ static int populate_shadow_context(struct intel_vgpu_workload *workload)
>  		return 0;
>  
>  	s->last_ctx[ring_id].valid = false;
> -	context_page_num = workload->engine->context_size;
> -	context_page_num = context_page_num >> PAGE_SHIFT;
> -
> -	if (IS_BROADWELL(gvt->gt->i915) && workload->engine->id == RCS0)
> -		context_page_num = 19;
> +	context_page_num = intel_vgpu_context_page_num(workload->engine);
>  
>  	/* find consecutive GPAs from gma until the first inconsecutive GPA.
>  	 * read from the continuous GPAs into dst virtual address
> @@ -980,11 +997,7 @@ static void update_guest_context(struct intel_vgpu_workload *workload)
>  	vgpu_vreg_t(vgpu, RING_TAIL(ring_base)) = tail;
>  	vgpu_vreg_t(vgpu, RING_HEAD(ring_base)) = head;
>  
> -	context_page_num = rq->engine->context_size;
> -	context_page_num = context_page_num >> PAGE_SHIFT;
> -
> -	if (IS_BROADWELL(rq->i915) && rq->engine->id == RCS0)
> -		context_page_num = 19;
> +	context_page_num = intel_vgpu_context_page_num(rq->engine);
>  
>  	context_base = (void *) ctx->lrc_reg_state -
>  			(LRC_STATE_PN << I915_GTT_PAGE_SHIFT);
> @@ -1646,6 +1659,12 @@ intel_vgpu_create_workload(struct intel_vgpu *vgpu,
>  	u32 guest_head;
>  	int ret;
>  
> +	if (!intel_vgpu_lrca_range_valid(engine, desc->lrca)) {
> +		gvt_vgpu_err("invalid guest context LRCA: 0x%x\n",
> +			     desc->lrca);
> +		return ERR_PTR(-EINVAL);
> +	}
> +
>  	ring_context_gpa = intel_vgpu_gma_to_gpa(vgpu->gtt.ggtt_mm,
>  			(u32)((desc->lrca + 1) << I915_GTT_PAGE_SHIFT));
>  	if (ring_context_gpa == INTEL_GVT_INVALID_ADDR) {
> -- 
> 2.43.0
