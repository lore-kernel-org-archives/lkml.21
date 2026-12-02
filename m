Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223502;
	b=vK3+THuGGltgpdwc29399CI1q3XaYJVvf6KW4YrYl9O+6EryAovmiT5pW73BDaA38EN9
	 mX7jLTXcGSy7LG1BFFfa5hQLKGi5ZGbpDyuAD25UDDvEtkpDa9il9Yh2s6v0NID8FV7VC
	 6uBzON/vPqLAju24qS0sIrKJURvkdLskdXj3GwyeJL4MDRpkaZsqA4G1sCf+w4R6CQbkP
	 Of6yJrxYrTqOfSmaSPbrr/uzqnBL6D/NDrJTAtx3ZTmhh7qwHoi6ym1hShnuSP/NplI3P
	 DrhC6D/k77sa3+l8C5Y4Wss6+oWsdA97clvC5WD0L9oW/r5dYmaxNxbdBgGweYpXBpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0iZD7kTmOjFFkb1B1dEAriSrbtaC7ptr2wGqAtkBS2A=;
	b=NoDnih1tpiBK5DNkOLDqPCNkuBuz/qk3Kcv3eGy9Wi+WeQXawC4iNEp0NaOmwXLGD1js
	 Y3Eg4aT7Hwle8jIJkGtEJ1SI5YXOLO44sVBT69XAFwQFqcbfXjTeZB7+VWGADl31CIClh
	 U5FPY7el0FAF5wyYhGSMt4BNb+eUZ34ItLSEV0C3dWVBtdvKlXokr2V4DTiwjDvb1zrcg
	 RPV1mPRE68MehiBGS7JkeZ8drhTBPgS0fwyFblt9NkfP1hp41HfL/wDqv7RKfINF7JwQ4
	 FUPBQxkhi7BoGRiOnuFuhz7B6/DbC8XyCBurPmT6PXjA6Dv3njEcmsTU1+4JOdfiUVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6X62m7b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9FC606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D9FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6X62m7b
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-4f8a223a097so373254b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:58:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796223501; cv=none;
        d=google.com; s=arc-20260327;
        b=bY0UwmUoS5qXR3Hwd9kS4Xrm/GMR0i3BUVvvrUmbTIvGnxm/TM8q8DGhoimesWoCpr
         tzNqfWAiPtbQ3XujnvReYaAQexzcIHj4OrJ7OIBXRYlEY2nDLMxpGB4GXcQzggDjD3NQ
         nrPM845E/mUUDPtdFHpZtdhOCMSgcrRKwZLjx5OxqacMadMWE1z2ZMznK+tfHuDlVXfd
         /kR7aK7l7bzTv5Oa9EzUfU/s2f75GjZ2J9Xot6qpwoyA4Co63Xg8XBXRPfxFqQX/z624
         Rc0AXq4lEb22aiZqEuOv0VXQsjx0CdKBEmb7q9Pd49Vn192bRun/pzzO5cc5aOjKQVda
         Ug4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0iZD7kTmOjFFkb1B1dEAriSrbtaC7ptr2wGqAtkBS2A=;
        fh=9RdRMJrI8YAC5CPXqZKybGqSKXgYrkuaWzacr/yzd4E=;
        b=ikLtAPb/92jqflbfhwth/IFzGP7VUA/jeJ60j2I4L2DdhzMahokM0H9iJLVRolyUpW
         J6kCZmVSc6Nc7ya9nrPq7JxNs0W1jgTO+Ta2lkPyEUslEbimqo4MWs85ZSnlr+Pxp/uD
         XEVJqRJ+J12pGIQHvsj9UJ+QKoC0vdc5vc1Xh/293vH+fS7QI56zF6UXsj8L5I1u6yj/
         kcbQGq2EmZC4fSAJqKRkvHFY70Ni7GCc72NJiC8ITvfiC7TGp49EiRoJ2kyjEtazAIqF
         XZHEToyYUeBSWyv6QdsHylpSEevL4+FmmIFO/hwK8ccBa9lpZ6+scKspg0b3/WF9W5G4
         kK3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796223501; x=1796828301; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0iZD7kTmOjFFkb1B1dEAriSrbtaC7ptr2wGqAtkBS2A=;
        b=Y6X62m7bp74nMKLulld9w8S4lnlkEkeUe710/X0KSbp2OmNRiOusWa3+o3f/GkG8U/
         YSfnlx/8UIHk7VcOIdml5jDT4hfRtjBHg6iSonpdD6joIM3O1lNgab03bk63+3eUEzrc
         vm5Plhjz8H8Ro8nLQd61oLGFX3O7S+aK5AAC/3Fm9qtwEh6Z4b/xKx/fXisROOVkGxHQ
         1hG4Gh+ljuFxST9o2gVdIQHQx8VCHc+JqbKl2NtUDg3BPfI3Lr5N0ZO5tz4j2O/bz2MK
         QAFNwn3FvoXTQicb5Mi+B/oqIxA2Evc0PsiPTW8gTp8o6sqhcTZUKrqZtNnhfTdxH8BF
         ijAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223501; x=1796828301;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0iZD7kTmOjFFkb1B1dEAriSrbtaC7ptr2wGqAtkBS2A=;
        b=uoaqFPr31Aq8+U5C51vZsRUbab6lPNi+qAQ6gpy06TolnlOsADIbedSnI/e7v3kfOR
         Hx1x4qybOevkghoLVngkuUbbPWHtfMlFuJ98ldvMmeTmHb4zLILnq4rXVpVuQJ6uh5uF
         795FPUVMxdbved15SayTBqvwuwCrmIn3780fDDlGAmUXhyEMwvdOJAb6wFB7j+xgrY7h
         9hl7GmzOykxfs0hNvN/KF26pfJxhaWxiCKRQGqIHk6TYEllfICnWKZC+bR6vzLDcsvf9
         NxebUuvjc8jNIoowQzJKKjF0kbV+DZRQZrP+MUqCJjxpylUY7koUD29UdV1QIKu4ntS1
         i84g==
X-Forwarded-Encrypted: i=1; AL+hErFx6zhgvgJa85iQAaQ9cGT9YbxWp05xdRyh+6Jt4G/CdRmcLlCAw5avS8CBI6+x6xTIn36VpYGzRudLsms=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AXZ888xKsiYyjt2rjpQ4vV1QYe3Dpt0FMR4se3Vbs5tI7jJjv
	p5sKgkT0yyIOBwHZbGr7Om/NdLwyCPdRszp3cRrgGXASqiXhJBofD/F10UlSEVH0xSIACnWMxIa
	3reXcHnq2FDejdV9K11LSici1oGpV5mU=
X-Gm-Gg: AZFdTZcHRlJ1wNtTOpwlzP+GvW79aG3H9gpk6sIuuHINWRqc5ZuhfNzDeuR9MUi+iWT
	X5SQ0HS3UUKXUe4wSx660c+JLQJGetiirDFef4FvDbSoc9HDxAj/5/h9ilWOU58y+F2tfEqz8+V
	7D6GrOvi90fpUs0/DWhiSUwiCYRNbtAQJn1n607GiHfpGk/OBjF0d1IkYBt5h2EFs7jK3F6QKfn
	zUGi7lV6yZUWTJTIAcuybwhlj+JgxmanU995vXTjnAKR0+sJQbfj+l0/EFaRNDpNuaqQuMa8ftl
	uiGuQuyxZM0Nmxc8Ju7jvNpdg42hDN+TppJ9H7Vc7sP9U8jiDFU6QH+9nOsUh9WozDT0x2e8RCj
	PDv9KGt2HWJGo+KTAeq/irJ1BUVaFZPQW6Zak1nOS1MsPI+gpt9Io1bkGy5jytFr2B+HTlhZFRd
	peXA3jE2DCkzpkF8K8zwrfnNQcC15PMH2cq6e0R4QmX5nlR/2hifxDICJt6ds=
X-Received: by 2002:a05:6808:3008:b0:574:6f37:6720 with SMTP id
 5614622812f47-57a084184f0mr60081865b6e.2.1796223501292; Wed, 02 Dec 2026
 06:58:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-gfx-frame-cntl-v1-1-a3a8891e01ed@protonmail.com>
In-Reply-To: <20261202-gfx-frame-cntl-v1-1-a3a8891e01ed@protonmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Wed, 2 Dec 2026 09:58:08 -0500
X-Gm-Features: Aa3M54rQ8AKWUMGF-RZi4B10o9tzRZD0g33Bf2SOskBowcGyqwoz0Qyv6qsjsR4
Message-ID: <CADnq5_Pq55y=okbOnSJEXD4FLmoDjHjL_V66PweN-zOmAFmUOA@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: count FRAME_CONTROL in the gfx ring frame and
 IB sizes
To: erenozen@protonmail.com
Cc: Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Huang Rui <ray.huang@amd.com>, 
	Luben Tuikov <ltuikov89@gmail.com>, 
	Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, amd-gfx@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 1:39=E2=80=AFAM Eren =C3=96zen via B4 Relay
<devnull+erenozen.protonmail.com@kernel.org> wrote:
>
> From: Eren =C3=96zen <erenozen@protonmail.com>
>
> On rings with emit_frame_cntl, amdgpu_ib_schedule() writes a
> FRAME_CONTROL start before the first IB and an end after the last one,
> and whenever AMDGPU_IB_FLAGS_SECURE changes between two IBs of a job it
> writes an end and a start back to back. Each FRAME_CONTROL is 2 dwords
> on gfx9, gfx10, gfx11 and gfx13, but neither the gfx emit_frame_size
> nor emit_ib_size of these rings counts them. Userspace sets the secure
> flag per IB (amdgpu_cs.c copies the IB flags unchanged), and nothing
> requires the IBs of a job to agree, so a job that switches the flag
> often enough between its IBs writes more than amdgpu_ring_alloc()
> reserved for it.
>
> On gfx9, one job of 63 NOP IBs that alternate the flag makes
> amdgpu_ring_commit() report "writing more dwords to the ring than
> expected!". A job of 192 such IBs, the gfx limit, needs up to about 1740
> dwords, while the reservation and max_dw are 1024. With the default
> sched_hw_submission of 2 the gfx ring holds 2048 dwords, so such a job
> can overwrite commands of another job that is still in flight
> (inferred, not tested).
>
> Count 4 dwords for the start and end in emit_frame_size, and 4 more per
> IB in emit_ib_size for the end and start of a switch. The worst cases
> become 208 + 192 * 8 =3D 1744 dwords on gfx9 (also for the gfx9 software
> rings used with MCBP), 1741 on gfx10, 1765 on gfx11 and 1699 on gfx13,
> so raise the max_dw of these gfx rings from 1024 to 2048 (otherwise
> amdgpu_ring_init() WARNs). With the default sched_hw_submission of 2
> that makes each gfx ring 16 KiB instead of 8 KiB.
>
> Tested on a Ryzen 7 5800H (Cezanne, GC 9.3.0) with one job per IB
> count on the gfx ring, every other IB secure. Before this change every
> job of 53 to 63 IBs made amdgpu_ring_commit() report the error (larger
> jobs were not submitted on that kernel); with it, no job of 1 to 192
> IBs did. The same jobs without secure IBs stayed clean on both kernels.
> No WARNs at boot, the gfx ring is 16 KiB (debugfs amdgpu_ring_gfx is
> 16396 bytes), and the IB tests in debugfs amdgpu_test_ib pass. gfx10,
> gfx11, gfx13 and the gfx9 MCBP software rings are not tested.
>
> Fixes: 0bb5d5b03f78 ("drm/amdgpu: Move to a per-IB secure flag (TMZ)")
> Fixes: f77c9aff85ca ("drm/amdgpu: Fix per-IB secure flag GFX hang")
> Signed-off-by: Eren =C3=96zen <erenozen@protonmail.com>
> ---
> An alternative is to limit the secure-flag switches per job in
> amdgpu_cs and count only that limit. Rejecting mixed flags outright
> would break RADV, which does not set the flag on its postamble IBs, so
> a secure RADV submission can already switch once. I chose the static
> count because the ring has to be sized for the worst case anyway, but I
> can rework it if you prefer a limit.
>
> The test kernel also carried three unrelated amdgpu compute ring
> patches.
>
> I found this with an AI coding assistant while reviewing the ring frame
> sizes. A small test program that triggers the message is available on
> request.
> ---
>  drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c |  8 +++++---
>  drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c |  8 +++++---
>  drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c |  8 +++++---

You can drop the gfx13 changes.  I just sent a patch to remove
frame_cntl from gfx13.  It doesn't support TMZ on a per frame basis,
same as gfx12.

Alex

>  drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c  | 16 ++++++++++------
>  4 files changed, 25 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v10_0.c
> index b28dd5eaf1bb..fb87fd059b3f 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c
> @@ -4680,7 +4680,7 @@ static int gfx_v10_0_gfx_ring_init(struct amdgpu_de=
vice *adev, int ring_id,
>         irq_type =3D AMDGPU_CP_IRQ_GFX_ME0_PIPE0_EOP + ring->pipe;
>         hw_prio =3D amdgpu_gfx_is_high_priority_graphics_queue(adev, ring=
) ?
>                         AMDGPU_GFX_PIPE_PRIO_HIGH : AMDGPU_GFX_PIPE_PRIO_=
NORMAL;
> -       return amdgpu_ring_init(adev, ring, 1024, &adev->gfx.eop_irq, irq=
_type,
> +       return amdgpu_ring_init(adev, ring, 2048, &adev->gfx.eop_irq, irq=
_type,
>                                 hw_prio, NULL);
>  }
>
> @@ -9724,8 +9724,10 @@ static const struct amdgpu_ring_funcs gfx_v10_0_ri=
ng_funcs_gfx =3D {
>                 8 + 8 + /* FENCE x2 */
>                 2 + /* SWITCH_BUFFER */
>                 8 + /* gfx_v10_0_emit_mem_sync */
> -               2, /* gfx_v10_0_ring_emit_cleaner_shader */
> -       .emit_ib_size =3D 4, /* gfx_v10_0_ring_emit_ib_gfx */
> +               2 + /* gfx_v10_0_ring_emit_cleaner_shader */
> +               4, /* FRAME_CONTROL start and end */
> +       .emit_ib_size =3D 4 + /* gfx_v10_0_ring_emit_ib_gfx */
> +               4, /* FRAME_CONTROL end and start when the secure flag ch=
anges */
>         .emit_ib =3D gfx_v10_0_ring_emit_ib_gfx,
>         .emit_fence =3D gfx_v10_0_ring_emit_fence,
>         .emit_pipeline_sync =3D gfx_v10_0_ring_emit_pipeline_sync,
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v11_0.c
> index 16b211174c8d..24495d07fd6a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> @@ -1247,7 +1247,7 @@ static int gfx_v11_0_gfx_ring_init(struct amdgpu_de=
vice *adev, int ring_id,
>         irq_type =3D AMDGPU_CP_IRQ_GFX_ME0_PIPE0_EOP + ring->pipe;
>         hw_prio =3D amdgpu_gfx_is_high_priority_graphics_queue(adev, ring=
) ?
>                 AMDGPU_GFX_PIPE_PRIO_HIGH : AMDGPU_GFX_PIPE_PRIO_NORMAL;
> -       return amdgpu_ring_init(adev, ring, 1024, &adev->gfx.eop_irq, irq=
_type,
> +       return amdgpu_ring_init(adev, ring, 2048, &adev->gfx.eop_irq, irq=
_type,
>                                 hw_prio, NULL);
>  }
>
> @@ -7047,8 +7047,10 @@ static const struct amdgpu_ring_funcs gfx_v11_0_ri=
ng_funcs_gfx =3D {
>                 22 + /* SET_Q_PREEMPTION_MODE */
>                 8 + 8 + /* FENCE x2 */
>                 8 + /* gfx_v11_0_emit_mem_sync */
> -               2, /* gfx_v11_0_ring_emit_cleaner_shader */
> -       .emit_ib_size =3D 4, /* gfx_v11_0_ring_emit_ib_gfx */
> +               2 + /* gfx_v11_0_ring_emit_cleaner_shader */
> +               4, /* FRAME_CONTROL start and end */
> +       .emit_ib_size =3D 4 + /* gfx_v11_0_ring_emit_ib_gfx */
> +               4, /* FRAME_CONTROL end and start when the secure flag ch=
anges */
>         .emit_ib =3D gfx_v11_0_ring_emit_ib_gfx,
>         .emit_fence =3D gfx_v11_0_ring_emit_fence,
>         .emit_pipeline_sync =3D gfx_v11_0_ring_emit_pipeline_sync,
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v13_0.c
> index c06fa6b9b299..48bb10bba677 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
> @@ -998,7 +998,7 @@ static int gfx_v13_0_gfx_ring_init(struct amdgpu_devi=
ce *adev, int ring_id,
>         sprintf(ring->name, "gfx_%d.%d.%d", ring->me, ring->pipe, ring->q=
ueue);
>
>         irq_type =3D AMDGPU_CP_IRQ_GFX_ME0_PIPE0_EOP + ring->pipe;
> -       r =3D amdgpu_ring_init(adev, ring, 1024, &adev->gfx.eop_irq, irq_=
type,
> +       r =3D amdgpu_ring_init(adev, ring, 2048, &adev->gfx.eop_irq, irq_=
type,
>                              AMDGPU_RING_PRIO_DEFAULT, NULL);
>         if (r)
>                 return r;
> @@ -5524,8 +5524,10 @@ static const struct amdgpu_ring_funcs gfx_v13_0_ri=
ng_funcs_gfx =3D {
>                 5 + /* HDP_INVL */
>                 8 + 8 + /* FENCE x2 */
>                 8 + /* gfx_v13_0_emit_mem_sync */
> -               2, /* gfx_v13_0_ring_emit_cleaner_shader */
> -       .emit_ib_size =3D 4, /* gfx_v13_0_ring_emit_ib_gfx */
> +               2 + /* gfx_v13_0_ring_emit_cleaner_shader */
> +               4, /* FRAME_CONTROL start and end */
> +       .emit_ib_size =3D 4 + /* gfx_v13_0_ring_emit_ib_gfx */
> +               4, /* FRAME_CONTROL end and start when the secure flag ch=
anges */
>         .emit_ib =3D gfx_v13_0_ring_emit_ib_gfx,
>         .emit_fence =3D gfx_v13_0_ring_emit_fence,
>         .emit_pipeline_sync =3D gfx_v13_0_ring_emit_pipeline_sync,
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c b/drivers/gpu/drm/amd/=
amdgpu/gfx_v9_0.c
> index c343224423d3..7b90715a2060 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
> @@ -2355,7 +2355,7 @@ static int gfx_v9_0_sw_init(struct amdgpu_ip_block =
*ip_block)
>                 /* disable scheduler on the real ring */
>                 ring->no_scheduler =3D adev->gfx.mcbp;
>                 ring->vm_hub =3D AMDGPU_GFXHUB(0);
> -               r =3D amdgpu_ring_init(adev, ring, 1024, &adev->gfx.eop_i=
rq,
> +               r =3D amdgpu_ring_init(adev, ring, 2048, &adev->gfx.eop_i=
rq,
>                                      AMDGPU_CP_IRQ_GFX_ME0_PIPE0_EOP,
>                                      AMDGPU_RING_PRIO_DEFAULT, NULL);
>                 if (r)
> @@ -2373,7 +2373,7 @@ static int gfx_v9_0_sw_init(struct amdgpu_ip_block =
*ip_block)
>                         ring->is_sw_ring =3D true;
>                         hw_prio =3D amdgpu_sw_ring_priority(i);
>                         ring->vm_hub =3D AMDGPU_GFXHUB(0);
> -                       r =3D amdgpu_ring_init(adev, ring, 1024, &adev->g=
fx.eop_irq,
> +                       r =3D amdgpu_ring_init(adev, ring, 2048, &adev->g=
fx.eop_irq,
>                                              AMDGPU_CP_IRQ_GFX_ME0_PIPE0_=
EOP, hw_prio,
>                                              NULL);
>                         if (r)
> @@ -7631,8 +7631,10 @@ static const struct amdgpu_ring_funcs gfx_v9_0_rin=
g_funcs_gfx =3D {
>                 8 + 8 + /* FENCE x2 */
>                 2 + /* SWITCH_BUFFER */
>                 7 + /* gfx_v9_0_emit_mem_sync */
> -               2, /* gfx_v9_0_ring_emit_cleaner_shader */
> -       .emit_ib_size =3D 4, /* gfx_v9_0_ring_emit_ib_gfx */
> +               2 + /* gfx_v9_0_ring_emit_cleaner_shader */
> +               4, /* FRAME_CONTROL start and end */
> +       .emit_ib_size =3D 4 + /* gfx_v9_0_ring_emit_ib_gfx */
> +               4, /* FRAME_CONTROL end and start when the secure flag ch=
anges */
>         .emit_ib =3D gfx_v9_0_ring_emit_ib_gfx,
>         .emit_fence =3D gfx_v9_0_ring_emit_fence,
>         .emit_pipeline_sync =3D gfx_v9_0_ring_emit_pipeline_sync,
> @@ -7689,8 +7691,10 @@ static const struct amdgpu_ring_funcs gfx_v9_0_sw_=
ring_funcs_gfx =3D {
>                 8 + 8 + /* FENCE x2 */
>                 2 + /* SWITCH_BUFFER */
>                 7 + /* gfx_v9_0_emit_mem_sync */
> -               2, /* gfx_v9_0_ring_emit_cleaner_shader */
> -       .emit_ib_size =3D 4, /* gfx_v9_0_ring_emit_ib_gfx */
> +               2 + /* gfx_v9_0_ring_emit_cleaner_shader */
> +               4, /* FRAME_CONTROL start and end */
> +       .emit_ib_size =3D 4 + /* gfx_v9_0_ring_emit_ib_gfx */
> +               4, /* FRAME_CONTROL end and start when the secure flag ch=
anges */
>         .emit_ib =3D gfx_v9_0_ring_emit_ib_gfx,
>         .emit_fence =3D gfx_v9_0_ring_emit_fence,
>         .emit_pipeline_sync =3D gfx_v9_0_ring_emit_pipeline_sync,
>
> ---
> base-commit: 38541b3d475e3eac453e1064014d5d4356383075
> change-id: 20261202-gfx-frame-cntl-d0b829405080
>
> Best regards,
> --
> Eren =C3=96zen <erenozen@protonmail.com>
>
>
