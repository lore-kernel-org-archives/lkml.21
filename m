Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797822800;
	b=xpFLJOWMefzO/Ik3AUyob7t+67BVP22FlsKbcXqV08vaE9dEgeHhqZq35Szpte4Gr9PN
	 JMYvi/5sWoXaPAaiAka/0PjLuKzFt1nZSOEY8tC5m+j0rlSHYdC9q9GH9EQfIGRZ4dQ/u
	 KgaF05OkBoHIyUaD0I5/2H120VuxXSGsKETEQNXkZbe+tZ3+k8TFwJIYm+iYKdsdSmjWf
	 FCP8eu4avL5NNvpCKlvaSJ9TP/DNqs/6iUfIokpTDttNI4ORLc65GaaAzV6zY/xv2lBXh
	 EIUuYkEOhKdP1x1zgzsACZXWMRwZGUdd8zBX7Ln9vHj1KtwQuxKqsqYClvHdijGwGyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qVVIVQjH5XLZ6t7qFIxFWboO5fE/jO8FMNZIFO+CP48=;
	b=AM+aMq1LJvZtziCQ8lylY4snu9qmCURnbFQo6JP8RcNIIXkMKpHb5xJ3jTW2mKZmzGnz
	 YBExjOysQuh4X07KJUeTbSRWi7eTXdcfUpYzel39rAC0wGhxLoZ7pDDYizDpqycf+78JH
	 4y8SRCm9Zzou8V1LFrtbiGnAtAGqp2Te95VNzeWR3WbpHuuIj6JU1H2EZg3nZq6uoGsFg
	 bjwHGM/NildX/EbXaMu/BWdNC0gQwOvUJaQHjzifEHgngBZzTBCCaHbsZmGTf0CAhkbuc
	 M7Y4ClzxOtarTv4XllQssVZlQ1kJOL4LETmX6vbBYfbho17vkKpN8+YY71xLZeOXibg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LzPn9lCB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A302E606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A302E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LzPn9lCB
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8643d4fae53so1426392a34.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:13:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797822798; cv=none;
        d=google.com; s=arc-20260327;
        b=pY8xX46Q2CBWBrWHhVPazXHSEYZOw1LmO8ws0xHeModnG/4IWm5Zs1hZfQKfIc24NU
         PcMSywIYDuCOy7eCp2B66KFeewpKjkonPWlmgNvhd7bVEjBJ7cuwnqwO78s1N8eumf3b
         cQZ/FmwmD91h7A8Ja2khsIQUfu8RBFQZ0g5H9pnE7uTQX3S/7ooiphLLp9rlzJNUbqWC
         hBKmSQ1MAen7xOkgqWe6iCqfDBvH1ePHw5XoAuN8t/DKDbHKD1iTNTNf2oTFPoo32YYF
         HrI11NUAz1+9vhH9WvVuK98C1SxHvB3p5irj6IQFn/oOC2fbkOcfo1A/kaTF1eWJIMzk
         ZpCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qVVIVQjH5XLZ6t7qFIxFWboO5fE/jO8FMNZIFO+CP48=;
        fh=P85LCqLQ5vQoBwpp0WKacY3EyvKY+r5Xg077aoO7fIc=;
        b=LWQKxYfIXUXCgoG0JinH3UpX5ZwLiAIiI78zcL9CUZbjSAmOB3Pht3rdoA/k7VLNTs
         Ky26JGD1Mlh85llbhjP064Jf/55odfG1PcULT/WVQhc/MGsGfGJ2T0Fu1kwA8U3KuNoM
         2ABU/4JhRLdMymi4fynDq5/5Ql/FQ07JffAt2O3qi5SRxZwLqsSwWHhXRW/gBsf5IRvF
         pkje1O3Ym0oWbH9qF5yYr0DROJHpoMcd3fvJwOKFMItoktFemHGEb+dksFNaAAAnyQFx
         GdLjiWqiphvu+7U1QVy1H0XWhvFnh7NkcSLU01B4viIW42sdCK2LanRymo768jR/0UWC
         0KFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822798; x=1798427598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qVVIVQjH5XLZ6t7qFIxFWboO5fE/jO8FMNZIFO+CP48=;
        b=LzPn9lCBYC/jIY0ttVESfsrYo1+2jOtoFIVVuo6RHewalsQPv5vKcHPknctiHY3rsF
         WoluCZ7HETFuX2mawjtUrPEZjlObWNRRoUhBRr2/EArp9CtT/NSNHvNpHRMnhYpo0KS6
         U68dl7fm+j9IS+SNPfWqYzi1w+1tVh8+s5TfU4BgfRg/DgaYEFptxdijJ0o3EcXRAp1E
         zPCzMuN8hqXyct7DyuDJzN0EVEwdmErcKj6u/1ez7/FkdQaM+TQOD3n38QryXAC+tf9b
         nLfYW6SAznY4go2cpbyo8z/XGnnXXABmGqj6YuWrX/wj/IlL4admwZOr8rkAA3bknpSQ
         B8PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822798; x=1798427598;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qVVIVQjH5XLZ6t7qFIxFWboO5fE/jO8FMNZIFO+CP48=;
        b=hZXasVn7EwM/GNOqpkMx+PAVTcjjXBmXqiWbI09k/xXtPcl2ineeAiGz2793hYhki/
         MJ5wBGsXZlJZX1PTvlxvvQOlkumLppq6XoJfYq2Ush65cpw2Bnwe/h5QC5Oeo/abZfDI
         briIDfsNhEzynu34cVqrCMMx5JEKnl9b5gNjLvRajwus+RgI1DvKbvrhhBj5V4faf+X9
         cfWp4oRBXbfe8qZYhnoW56vSOnArOiPeIh4s1wPvV7nfAa0mKCzu64hV3e37PWb+HvzL
         X9EmLI+wITF7bEZ5LkDOWUlS33t4KzLLxvtzdV5udlkp85BOm4JqY49k3wDRjzRCQF++
         YVKA==
X-Forwarded-Encrypted: i=1; AL+hErECB/EX8UAbHto3b+9INbmEVvyxVO8m3sd61jskTRduRT998ojBwt40alCRUkH3O9EMMOtkST9sQzuk9kA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG047x6ZARYzlZGHRM37sjvyxwBFZABk8OGOerua1IBBPUzmXuH
	y+GWoIrzSXIkLSO65eUVIhyqHfpm9eHCs6xfLQ1bNHNNW86jlGox0tcrLiggvbYWPCDEgDwelE/
	yvfQ383voEkIFwB2UMFrhXh70mIT2CUA=
X-Gm-Gg: AZFdTZdmWed+PkLyul6lyEErbNB7N9D000p//NVYAxMOjgrvJqQ9EGPh0uysA0XPDeX
	iO8LI9trW2k3AyoIozg4fq/oDyuZuCY5TIKLDj5seClJZ99zC37XWteDseWQA9ZKdA1b3wTXG/P
	g9m3FUM2zVpkqVum7uiBywovsShkEjswq/We1JaeZ5b1AaLQIEBPZr2A28WuXtWei8FR3JFWm1C
	j7WF1FacBOsKDAZOLoWAh/R+LqJr67Ozzb/4IT4V5ATck+n2EpeygHWqWnngy7LNfhIbzEHDOMi
	+K8Gl/e5ewadBlaQ3zN98gBLxIoSPP3kpkoZ4Bh3VMyaRXB/SGXXEkrRKy5xOUg5Cp9ZBcZ/yKc
	ZbnyKQCxkO1Oactq1gHReZwZbrSnWEetM9WiYalNIrINp9ObWkr0rz3jGDuzMjsGGiq/pywxlKD
	9zeIm038/YUumWRgVVSIom33fEQz+GcC3Uoukz+OCjfbDyDpdOKA==
X-Received: by 2002:a05:6830:60ce:20b0:866:5cf7:d32a with SMTP id
 46e09a7af769-8665cf7d42dmr2043465a34.19.1797822798305; Sun, 20 Dec 2026
 19:13:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220102128.1492541-1-wirsbf@gmail.com> <20261220102128.1492541-2-wirsbf@gmail.com>
In-Reply-To: <20261220102128.1492541-2-wirsbf@gmail.com>
From: Qiang Yu <yuq825@gmail.com>
Date: Mon, 21 Dec 2026 11:13:06 +0800
X-Gm-Features: Aa3M54ofFLGjva5699vCvMqLYdBLYqHxwXDO0rFlggL_U4wSBOIsNJpimq5h5Tw
Message-ID: <CAKGbVbt0uNgbYsJ-ovCt1Z_ZKcy9M9p73DV6+95ttFA7hTE4vw@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] drm/lima: fix NULL entity dereference in error
 task dump
To: Li Sheng <wirsbf@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 6:21=E2=80=AFPM Li Sheng <wirsbf@gmail.com> wrote:
>
> lima_sched_build_error_task_list() derives the lima_ctx from
> task->base.entity, but since commit 96c7c2f4d5bd ("drm/scheduler: set
> entity to NULL in drm_sched_entity_pop_job()") the entity is cleared
> before the job runs, so a timed-out job oopses when error task dumping
> is enabled. Before that commit the ctx could already be freed, as
> lima_ioctl_gem_submit() drops its reference right after queuing.
>
> Record pname and pid in lima_sched_task at submit time and use them
> instead.
>
> Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
>  drivers/gpu/drm/lima/lima_drv.c   |  3 +++
>  drivers/gpu/drm/lima/lima_sched.c | 17 ++++++-----------
>  drivers/gpu/drm/lima/lima_sched.h |  5 +++++
>  3 files changed, 14 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/gpu/drm/lima/lima_drv.c b/drivers/gpu/drm/lima/lima_=
drv.c
> index 9a0eb1092..ad6536707 100644
> --- a/drivers/gpu/drm/lima/lima_drv.c
> +++ b/drivers/gpu/drm/lima/lima_drv.c
> @@ -154,6 +154,9 @@ static int lima_ioctl_gem_submit(struct drm_device *d=
ev, void *data, struct drm_
>                 goto out1;
>         }
>
> +       strscpy(task->pname, ctx->pname, sizeof(task->pname));
> +       task->pid =3D ctx->pid;
> +
>         submit.pipe =3D args->pipe;
>         submit.bos =3D bos;
>         submit.lbos =3D (void *)bos + size;
> diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lim=
a_sched.c
> index 9a1e6b9ec..5e418ed39 100644
> --- a/drivers/gpu/drm/lima/lima_sched.c
> +++ b/drivers/gpu/drm/lima/lima_sched.c
> @@ -277,11 +277,6 @@ static void lima_sched_build_error_task_list(struct =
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
>         struct lima_dump_task *dt;
>         struct lima_dump_chunk *chunk;
>         struct lima_dump_chunk_pid *pid_chunk;
> @@ -294,15 +289,15 @@ static void lima_sched_build_error_task_list(struct=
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
> +                        task->pname, task->pid);
>                 goto out;
>         }
>
>         /* frame chunk */
>         size =3D sizeof(struct lima_dump_chunk) + pipe->frame_size;
>         /* process name chunk */
> -       size +=3D sizeof(struct lima_dump_chunk) + sizeof(ctx->pname);
> +       size +=3D sizeof(struct lima_dump_chunk) + sizeof(task->pname);
>         /* pid chunk */
>         size +=3D sizeof(struct lima_dump_chunk);
>         /* buffer chunks */
> @@ -340,14 +335,14 @@ static void lima_sched_build_error_task_list(struct=
 lima_sched_task *task)
>         chunk =3D (void *)(chunk + 1) + chunk->size;
>         memset(chunk, 0, sizeof(*chunk));
>         chunk->id =3D LIMA_DUMP_CHUNK_PROCESS_NAME;
> -       chunk->size =3D sizeof(ctx->pname);
> -       memcpy(chunk + 1, ctx->pname, sizeof(ctx->pname));
> +       chunk->size =3D sizeof(task->pname);
> +       memcpy(chunk + 1, task->pname, sizeof(task->pname));
>         dt->num_chunks++;
>
>         pid_chunk =3D (void *)(chunk + 1) + chunk->size;
>         memset(pid_chunk, 0, sizeof(*pid_chunk));
>         pid_chunk->id =3D LIMA_DUMP_CHUNK_PROCESS_ID;
> -       pid_chunk->pid =3D ctx->pid;
> +       pid_chunk->pid =3D task->pid;
>         dt->num_chunks++;
>
>         buffer_chunk =3D (void *)(pid_chunk + 1) + pid_chunk->size;
> diff --git a/drivers/gpu/drm/lima/lima_sched.h b/drivers/gpu/drm/lima/lim=
a_sched.h
> index 1a08faf8a..b6ee5294f 100644
> --- a/drivers/gpu/drm/lima/lima_sched.h
> +++ b/drivers/gpu/drm/lima/lima_sched.h
> @@ -6,6 +6,7 @@
>
>  #include <drm/gpu_scheduler.h>
>  #include <linux/list.h>
> +#include <linux/sched.h>
>  #include <linux/xarray.h>
>
>  struct lima_device;
> @@ -31,6 +32,10 @@ struct lima_sched_task {
>
>         /* pipe fence */
>         struct dma_fence *fence;
> +
> +       /* debug info */
> +       char pname[TASK_COMM_LEN];
> +       pid_t pid;
>  };
Save process name and pid per task will cost normal usage performance.
Better moving the debug info in lima_ctx to lima_vm as lima_vm is still
kept per task.

>
>  struct lima_sched_context {
> --
> 2.56.1
>
