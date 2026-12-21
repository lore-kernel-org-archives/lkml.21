Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842633;
	b=mZh+e2qOUFxs5QGs0NokOhVnipkadocdB1ZVb++A0HUUe9xdb6oN7KML1JPzMbwqktxo
	 9Q00681WhNcsWwvSGeOLWPyFRmW0/6FuYYUVsyl5wBNEg8svlm6cANP6DszfqSQvOjyK5
	 M2GbIedoq880hc9LBgPrPN5/lTD3+tsEmWVGvVZ6YF/pdZWJ/5DqCoKr2nBNPHGJdZJrh
	 3Ut1oThTavtXPFUoZ4POmG8xtGGvgOC0fmIsfa7BRtzCwoE2AJPdzhTtZ1sVq3wvOD6in
	 LOEk3eNAJShNC/2nqyO5L+pW8Ri4Os21sPy7nuttoKsp0me8BvGgHPPVzYYTLyRsO4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=orMOIyok7kRDOvBvys3mlNN/zVB1loDVlmW0xEXowk4=;
	b=P/bzgT8hvOCSF/TQXrp4/FGlkXXe037oXBuY0doT1pDrv2jeaTVzqA9aeqQNod1PcMNL
	 WqCeaEy7Jor9/5MdbKLXQCRVIIhN6qoOGZp6izFPcezPEe6Bjpjb4MG1EXiyVTYcTm0+A
	 Wb71UjN3pz1tmhquJpMEIEvbCM6LbwHS93oHlrZWOQgaqWl74aRIZnkuqMpFhnu9VefdW
	 6PRDnqtJDoEevO7UX9q3CG5PYDsdwYRaOXgLZtbDIV5dHzQNzD1Gy3AnvwL6O2ummW+MW
	 X7bxAaC+M/cH3Tzewv18JiYXzapCRdHmqfBatNOHPfm5At/jQbrOlG4PFtvo4L1bG6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WszF8PpP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD546606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD546606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WszF8PpP
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86672d0af34so98621a34.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:43:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797842631; cv=none;
        d=google.com; s=arc-20260327;
        b=aZIXX4wKF4tS5RMaYZab6uQJTVFz66be9hFOxs/orhvd705Xu7qw3RuWZeR1ZOTRbv
         Lrww6hniEtyyJykIpj3J2kvKMPEeHENcGg5nErfZlqiJdIwnpfyKo5x5lrnPj4S7uizm
         JBADeuZdu/p4kKqwGfyZA9QSDutlgAo0cY2gPm0U2dtxjW48RarjBGd+syDRBZ3wzXFV
         OOWXqq3dQwE1Uy40sRdSQSXAdI+IjShOghvp2/a3DBz1l2JqME5u6R+V/hrcjTE8Ws6n
         OrdCczdQiCcs0NqfqqfEkKcgogaVd86oYgA8nEPzJ64z/xnMSInWvy1q16mQgy/dm0F1
         77BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=orMOIyok7kRDOvBvys3mlNN/zVB1loDVlmW0xEXowk4=;
        fh=u/Bg0+D41UP/NFBNV0tjNEanweYy3E9FsKbXc7r/E0k=;
        b=j0ml/B55MrEuWBBQzD6bIZE0tXk5g0xpX23esiWFyqN9nXyZnB4hQV1r8K0RtWmVXx
         cGQAV2PK4BYDIztsqqOYSTi35SBJDbaOyx7++NffRbsdpRD1UpvCdy2DYO27B3JR2uTt
         L77o5vNRh+tQkJI25lfz4FC4nrNoF9MnYnD4t6rIdQewKKPOutu77zI3d3o6yIY4vwOD
         m6U+GWVLosz8WIymDZlr7WqVcQQfHYojgTqRL6b4Z0Pus5Us7JNatC1OYLOXbHR0B3Zy
         48wJeH4LNm/saHc5LSV85kD4XuDm8gwBAgFSdsxfESn09qDf4TlioA5vkO33yXHRbnpE
         /9kA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797842631; x=1798447431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=orMOIyok7kRDOvBvys3mlNN/zVB1loDVlmW0xEXowk4=;
        b=WszF8PpPZB3GeVzHRKcMb2bfJzThKPsDUKutlE/J3YlqyJer23iTqnxtWq7uUqAUzh
         H5AJaOAknVvusDEUwuSR6JDsuA1F5YOCHEbJskQ4VqItQ0uo/qL/a3DRkPTg85RfYeAH
         6++of2UtjowrCifD5PMH7OE6lLaS5R36q9+JlTkTvUTfyktH2N0lY/c99h0jxcAvBGnW
         5ABCgzeav0bqbeYUQ5qjfe5QrI9jWkpGIW8yVJ90W3AmzeXi7spfTx58h423IeqAGfS7
         GJ7OlVlPXY199cRWKvBatPNuja2Y0/TeZfJ0K6OSu95cU0SD3xabPd6qETgL+BNYb8i5
         ZPMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842631; x=1798447431;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=orMOIyok7kRDOvBvys3mlNN/zVB1loDVlmW0xEXowk4=;
        b=UofC/hIQ3jSf7JzaZZgml/ukGxQp9zzSbtP7W6fqPRY5jZETboTkaCnfcuMfpf2NZU
         1sA4Uh2dohcl4ZJ5377Ciso1tatIpMc/U5WxErGB6GgKdLnhOS14QhVJw0JUgR9wma0J
         WLqte1DTen+ZEIw0ZEPYlgA/INB222ZxIx1V0PhnaMLMVkXQ2GvnRayUmQyGVzknPZmA
         JKRDzweEyTfqjlIdGc+DrZmR4lT4DCn0gDeclKupgWgMrcduAIiEyr3dI8vYdkmum9nD
         crWAFuMHtgmxfHD05j0wNEqgX5jYNwYfCgKpumxukfyhfIf+B73w3Mc34KS3E917lX2a
         YO5A==
X-Forwarded-Encrypted: i=1; AL+hErHBoxwlLnQHRbZmXAt5gR9iHj5rD5cNmeZZc9bAmxzugumyjHfrF1FCrsi31NRnohBtgWFHoqvyfoOy2pU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkZHPIbmeI8P8HE7/9Z2iZRm9ptzWE4bOmcPgJvztOL/3PI+Oe
	jKj3i3PHOT2ZFEbgOXwP07RNUm3BxDXqXO2kbEsjSbSLU1JfsMeEfVnfltm34e2gGuwyIKw3tc0
	YedN31YT3JPDi+QMDGVsFx+xsg5z7SoP0Cip6KG7piu1PO6Mdzw==
X-Gm-Gg: AZFdTZdm/PLnPADhAvurCmWiUSGu9AZW8ccF1sADwmPL3Gj6A6b8/nVgSc986zm6ZZ9
	d/0HBzuxmwTep259LOwCaf1soT9k0VB7GSfW2RgKmCDYDcqVRH+fIca/G8Es+KjZv8u7zcjM6Zy
	//xG3nLtYHI+7GEA/F6ayz9t6sNHIInumfMiZPL84bgLt6yR44rVaBR2xvZrploqqhkZtCWuqiV
	VshQ5JL3udpAzq5n7L8xrZWVCgNJM+BIwKGtJ1AAqc6iGgg1sitz19RS+o+cwI0l9MvT6tbAR9D
	B0yG+U+N61ZZ1GSy8BwqzeELyMSa3Ue4+ZIzixszk2sVlH0Gzdxb4A2V0FeZKrfskB2FWUDRDSj
	l3FmAzE98V37jhS5Ow2G7DkS2X617BG9wMHEWcPH4vJ+eD7mx8X+dRgGq8vwKr3CHUUUSqeXJ/T
	fb1fQUdjvIq0SCDaj5XLc=
X-Received: by 2002:a05:6820:6ae4:b0:717:da:ba24 with SMTP id
 006d021491bc7-72ee962ae4fmr3936276eaf.76.1797842631409; Mon, 21 Dec 2026
 00:43:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221044404.1858030-1-wirsbf@gmail.com> <20261221044404.1858030-2-wirsbf@gmail.com>
In-Reply-To: <20261221044404.1858030-2-wirsbf@gmail.com>
From: Qiang Yu <yuq825@gmail.com>
Date: Mon, 21 Dec 2026 16:43:40 +0800
X-Gm-Features: Aa3M54p6G9zSSBRk7LhMoWI4BFc4zWoh8BQ1qP1LgnRnFziMbeyZO9GRv5iqeSI
Message-ID: <CAKGbVbvN7uA0dcPz+2O7WXgYqDBB2Q9nHHeF6JSGJvsRn7Mgbg@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] drm/lima: fix NULL entity dereference in error
 task dump
To: Li Sheng <wirsbf@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 12:44=E2=80=AFPM Li Sheng <wirsbf@gmail.com> wrote:
>
> lima_sched_build_error_task_list() derives the lima_ctx from
> task->base.entity, but since commit 96c7c2f4d5bd ("drm/scheduler: set
> entity to NULL in drm_sched_entity_pop_job()") the entity is cleared
> before the job runs, so a timed-out job oopses when error task dumping
> is enabled. Before that commit the ctx could already be freed, as
> lima_ioctl_gem_submit() drops its reference right after queuing.
>
> Move the pname and pid debug info from lima_ctx to lima_vm, which is
> already referenced for the lifetime of each task, and read them from
> task->vm in lima_sched_build_error_task_list(). This avoids any
> per-task submission overhead and initializes the fields before the VM
> is exposed to userspace.
>
> Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
> Cc: stable@vger.kernel.org
> Suggested-by: Qiang Yu <yuq825@gmail.com>
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
> v3 -> v4:
> - Move pname and pid from lima_ctx to lima_vm (and initialize in
>   lima_vm_create()) instead of copying them into lima_sched_task on
>   submit, as suggested by Qiang Yu. This also fixes the data race on
>   lima_ctx_create() initialization reported by Sashiko.
>
>  drivers/gpu/drm/lima/lima_ctx.c   |  4 ----
>  drivers/gpu/drm/lima/lima_ctx.h   |  5 -----
>  drivers/gpu/drm/lima/lima_sched.c | 18 +++++++-----------
>  drivers/gpu/drm/lima/lima_vm.c    |  4 ++++
>  drivers/gpu/drm/lima/lima_vm.h    |  5 +++++
>  5 files changed, 16 insertions(+), 20 deletions(-)
>
> diff --git a/drivers/gpu/drm/lima/lima_ctx.c b/drivers/gpu/drm/lima/lima_=
ctx.c
> index 68ede7a72..c3f993378 100644
> --- a/drivers/gpu/drm/lima/lima_ctx.c
> +++ b/drivers/gpu/drm/lima/lima_ctx.c
> @@ -1,7 +1,6 @@
>  // SPDX-License-Identifier: GPL-2.0 OR MIT
>  /* Copyright 2018-2019 Qiang Yu <yuq825@gmail.com> */
>
> -#include <linux/pid.h>
>  #include <linux/slab.h>
>
>  #include "lima_device.h"
> @@ -28,9 +27,6 @@ int lima_ctx_create(struct lima_device *dev, struct lim=
a_ctx_mgr *mgr, u32 *id)
>         if (err < 0)
>                 goto err_out0;
>
> -       ctx->pid =3D task_pid_nr(current);
> -       get_task_comm(ctx->pname, current);
> -
>         return 0;
>
>  err_out0:
> diff --git a/drivers/gpu/drm/lima/lima_ctx.h b/drivers/gpu/drm/lima/lima_=
ctx.h
> index 5b1063ce9..95cdb305f 100644
> --- a/drivers/gpu/drm/lima/lima_ctx.h
> +++ b/drivers/gpu/drm/lima/lima_ctx.h
> @@ -5,7 +5,6 @@
>  #define __LIMA_CTX_H__
>
>  #include <linux/xarray.h>
> -#include <linux/sched.h>
>
>  #include "lima_device.h"
>
> @@ -13,10 +12,6 @@ struct lima_ctx {
>         struct kref refcnt;
>         struct lima_device *dev;
>         struct lima_sched_context context[lima_pipe_num];
> -
> -       /* debug info */
> -       char pname[TASK_COMM_LEN];
> -       pid_t pid;
>  };
>
>  struct lima_ctx_mgr {
> diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lim=
a_sched.c
> index 9a1e6b9ec..2457286f1 100644
> --- a/drivers/gpu/drm/lima/lima_sched.c
> +++ b/drivers/gpu/drm/lima/lima_sched.c
> @@ -277,11 +277,7 @@ static void lima_sched_build_error_task_list(struct =
lima_sched_task *task)
>         struct lima_ip *ip =3D pipe->processor[0];
>         int pipe_id =3D ip->id =3D=3D lima_ip_gp ? lima_pipe_gp : lima_pi=
pe_pp;
>         struct lima_device *dev =3D ip->dev;
> -       struct lima_sched_context *sched_ctx =3D
> -               container_of(task->base.entity,
> -                            struct lima_sched_context, base);
> -       struct lima_ctx *ctx =3D
> -               container_of(sched_ctx, struct lima_ctx, context[pipe_id]=
);
> +       struct lima_vm *vm =3D task->vm;
>         struct lima_dump_task *dt;
>         struct lima_dump_chunk *chunk;
>         struct lima_dump_chunk_pid *pid_chunk;
> @@ -294,15 +290,15 @@ static void lima_sched_build_error_task_list(struct=
 lima_sched_task *task)
>         mutex_lock(&dev->error_task_list_lock);
>
>         if (dev->dump.num_tasks >=3D lima_max_error_tasks) {
> -               dev_info(dev->dev, "fail to save task state from %s pid %=
d: "
> -                        "error task list is full\n", ctx->pname, ctx->pi=
d);
> +               dev_info(dev->dev, "fail to save task state from %s pid %=
d: error task list is full\n",
> +                        vm->pname, vm->pid);
>                 goto out;
>         }
>
>         /* frame chunk */
>         size =3D sizeof(struct lima_dump_chunk) + pipe->frame_size;
>         /* process name chunk */
> -       size +=3D sizeof(struct lima_dump_chunk) + sizeof(ctx->pname);
> +       size +=3D sizeof(struct lima_dump_chunk) + sizeof(vm->pname);
>         /* pid chunk */
>         size +=3D sizeof(struct lima_dump_chunk);
>         /* buffer chunks */
> @@ -340,14 +336,14 @@ static void lima_sched_build_error_task_list(struct=
 lima_sched_task *task)
>         chunk =3D (void *)(chunk + 1) + chunk->size;
>         memset(chunk, 0, sizeof(*chunk));
>         chunk->id =3D LIMA_DUMP_CHUNK_PROCESS_NAME;
> -       chunk->size =3D sizeof(ctx->pname);
> -       memcpy(chunk + 1, ctx->pname, sizeof(ctx->pname));
> +       chunk->size =3D sizeof(vm->pname);
> +       memcpy(chunk + 1, vm->pname, sizeof(vm->pname));
>         dt->num_chunks++;
>
>         pid_chunk =3D (void *)(chunk + 1) + chunk->size;
>         memset(pid_chunk, 0, sizeof(*pid_chunk));
>         pid_chunk->id =3D LIMA_DUMP_CHUNK_PROCESS_ID;
> -       pid_chunk->pid =3D ctx->pid;
> +       pid_chunk->pid =3D vm->pid;
>         dt->num_chunks++;
>
>         buffer_chunk =3D (void *)(pid_chunk + 1) + pid_chunk->size;
> diff --git a/drivers/gpu/drm/lima/lima_vm.c b/drivers/gpu/drm/lima/lima_v=
m.c
> index c1b75b15c..c6058ba32 100644
> --- a/drivers/gpu/drm/lima/lima_vm.c
> +++ b/drivers/gpu/drm/lima/lima_vm.c
> @@ -1,6 +1,7 @@
>  // SPDX-License-Identifier: GPL-2.0 OR MIT
>  /* Copyright 2017-2019 Qiang Yu <yuq825@gmail.com> */
>
> +#include <linux/pid.h>
>  #include <linux/slab.h>
>  #include <linux/dma-mapping.h>
>
> @@ -223,6 +224,9 @@ struct lima_vm *lima_vm_create(struct lima_device *de=
v)
>
>         drm_mm_init(&vm->mm, dev->va_start, dev->va_end - dev->va_start);
>
> +       vm->pid =3D task_pid_nr(current);
> +       get_task_comm(vm->pname, current);
> +
This better to be at lima_drm_driver_open(). Because lima_vm_create will be=
 used
to create empty vm when driver load time.

>         return vm;
>
>  err_out1:
> diff --git a/drivers/gpu/drm/lima/lima_vm.h b/drivers/gpu/drm/lima/lima_v=
m.h
> index 3a7c74822..e0d237022 100644
> --- a/drivers/gpu/drm/lima/lima_vm.h
> +++ b/drivers/gpu/drm/lima/lima_vm.h
> @@ -6,6 +6,7 @@
>
>  #include <drm/drm_mm.h>
>  #include <linux/kref.h>
> +#include <linux/sched.h>
>
>  #define LIMA_PAGE_SIZE    4096
>  #define LIMA_PAGE_MASK    (LIMA_PAGE_SIZE - 1)
> @@ -36,6 +37,10 @@ struct lima_vm {
>
>         struct lima_vm_page pd;
>         struct lima_vm_page bts[LIMA_VM_NUM_BT];
> +
> +       /* debug info */
> +       char pname[TASK_COMM_LEN];
> +       pid_t pid;
>  };
>
>  int lima_vm_bo_add(struct lima_vm *vm, struct lima_bo *bo, bool create);
> --
> 2.56.1
