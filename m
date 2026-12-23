Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797995306;
	b=JBh69hGBnAOQnbyMExzWr5MZtt7OD7QLY8uv4GjtM4Yh8Gc3sI+84tQPZW0yKxnptU3O
	 L3U/8arr2At7RTVyzgAsqGBxvxKvVVof9LU24WXnWH9n5KFjiRvxF6MizoRxLSbx6D7ep
	 FI+BvaYpWFIPc+9XJtZFQJli/yNdNyy2UPQ289YMsls94Ig28NdAY/53LvmtfZqyYhQSi
	 cawoeB93kOCtgZ+3gS/k8pFDO8qxN/fCuJatPJA27RUuWKAZnnVNgbATqGm+A5RGsuaWw
	 J13OABmiLf7BeY7uQ7FI/HiaG5qksMU4rFdD115O14bUGG8HlzjMzK9FcIo+KRf7g4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797995306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=woYCKAQpWYc3UXf2WsQGIYUl5VDKCZYlrf8Gk/ORf0c=;
	b=1jAxC8hq3wiFTweM5SWuBFMapn05D0LzByfHxz51wdQyId4o27u/XwdmEL37dECjLREN
	 9ejEySvy95tjDfrv8sK1xsCt22rqYeN2qtAqheQMfVlirTLftINitTIMCekDOfUE5VbCv
	 LSk53YaSgP2Rxgr8DXfr5lRHwFqfWsOugQG/iBvy3KlbfBCMgatXSRK4siR5ENFtgtyTe
	 1tc6KnhZkGhxVQSehvBruZHDeo/KiCygx5GubxxLRhzrMgWTAokIsB2nt/ZBRH55lW1zE
	 UtZ0lPldHl7R15OE6wJfB8jgmYSYCetLYB/SiAxRhfs9o3BVLP7AZ10w2bzhgKeAffQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M94OOHEC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA0E1606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA0E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M94OOHEC
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8654b652497so880373a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:08:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797995304; cv=none;
        d=google.com; s=arc-20260327;
        b=HP6DnshCeg+EXWmUaunFZW42BMtjXoYhC9/9fWD9GjGZ5Nn1GsWFOCyB+PUGrfnRbE
         49R4wll7HWzqGFg7NMobmLOMb26Pv/zho++mSN8O/wP6tv5WVLmDlOwbQL4BGCWIElWs
         GTvX4AuUM3Xnjm9NAwetR0pZ7Vd0Di+Jf8ZEdvZh6oZnXDY4ZEvg16h2OJFGIwoi+lPE
         FMod/WU3z539htpQL6CMQHqL1sWjVW+9huN9GMUEsidzsnCfVVz3yrRbdllMJw0r1ReA
         3uoERCuKldEqONagHD5EyTtwAYQ+qxdJwRysO9iY038cN7CjNobRHcKM6VQUbSVpzUas
         powQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=woYCKAQpWYc3UXf2WsQGIYUl5VDKCZYlrf8Gk/ORf0c=;
        fh=itSFQ9ro9dSmLUK5IWAUiI8dHVBNbTNg+Ph20rwTqjQ=;
        b=P2s7Cmu2p2a+8kA2Djo1UQC6bmUtw6/kfNrffIaeUYvr42rU+05pwMMRbTvJ2vWLqj
         CbyTIzxcrm+ucJuURZpob13hI++HjTJY0hKz2N57gToAsffNcYmW+g5kxffhLqWdvh8r
         g6OAPaPH18RupIZ/8qYJ4anwB8OM+TTBNyrPclQrdZfRzht8BmrtZTiu0jQULgWdr8sk
         Wr1ezYSvzrx9dIRA8qwJ/w/Zon7iXH4J41kKhvFrVK6edoLAZVlWGAYL2U5tW2fcQMU0
         bVmOhyIcibdmgiZJhkvWca6odI0X1t6Ly5JBhTOjWPoiAXIhywvCPfOMZfOVE8LqJS17
         7B/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797995304; x=1798600104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=woYCKAQpWYc3UXf2WsQGIYUl5VDKCZYlrf8Gk/ORf0c=;
        b=M94OOHEC5mLOZkQnp7ZzjkwRZ9TLJdS0F473vobTSB0ezwmHnfMLuvtoITVZAUAs7n
         3G01DMBA/OrVB5yqgDltl4h2RFKsee4JrIP2IFJYSNrVoqkT1uJBKdWL9ziYmIdSWjzu
         ISJr+e4hntcT/7BD/snKFDzjWCfrYr/tW2OILBF7aNkI2bjvHGObuDLfT+C0EPGHgRjK
         YyVbl/neg7zVWXWWGZIGaVCPuL8Qs0sRfjVIas3IW9zasI5Wmbpx4MMv7K8pVUlYwG/O
         2bp3DFLUWsckdQ4VRP1jxNbjdN8pkN+LYEQ4n+NIfPxa0spA/HwCCI1ws9DuDbShZChu
         ehlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797995304; x=1798600104;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=woYCKAQpWYc3UXf2WsQGIYUl5VDKCZYlrf8Gk/ORf0c=;
        b=yodTYsZZ5+mihuW8D9Xqld2PIA6QKPT1tai3gmVnhvaD8hRariWcXR1OQ/0n/rgKeD
         sYtuD0psfW2IKEusnBMdfd85T/IbVtHIlDHOudjcXLAExDa6Vg2wC5N0tQYGUWd6RKJE
         mYOpeTi/e6HDWEquKVHCv53KEI/3fUI/kLKZ5J+7rvwrj123auL4TbjqeqDB3jXLDu2k
         ja4I5PFjE1Jka/lK2/lFilzvdp/cBZ0HPKm/kRslNlPVa/czDKyagnxRH5/mSW8OFgxr
         EIT9WRaTLA3YL/Xw9BIWHzgTK8+zocRhx4ml3He3RSmIOhFjM2jU6ciK6FLrJO4tPcGe
         jNbA==
X-Forwarded-Encrypted: i=1; AL+hErHlzJT/fS0NaTeAbZycNBElXImH++IGFlK8JPpqNhQGKkSOoViffQklF4vlXse/s40SpgRic4/SXEI8Z1k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLYpzj7xeFzAZ3XsQgwDsSRdhqMiVdFMXUbrgcOB+RcLRdy5Bw
	jADQPV6LwX/T7Lnt3/sqU9Ups93qRwTWITFm3sHFD0DyXL1VMg4qZTUWsluxqvSjyIXjHJnnQSV
	pZwGKCDcvslzXvYvoMCFJbfIHC5W+gNI=
X-Gm-Gg: AZFdTZfqP3MiTtvV6k7Gj812do1QXjMO2cyno96K2aXLgbOyg7j7c7TLyjixajb+I8i
	lOI6VUe7WemxUPvcwOKQSxQ1EtLkzoAA49rqZp8wVSNsANqCi/CBdf88zF6wtPI2t3XlKdvKlUm
	rqZ0PF0uuFuqcB7TJJHvkZ0tWY5q4gghoBogjSiUYnOweDdh4XRh/1qao9yFiSe+abq9jvyz/zJ
	UJwsIgOcY5/Z5GtwXUABtWFsj4mjY5T7LhH8JQxCc5omWuaARQ4o0loBe+FuZP8zqMn/tjxbqpS
	CWZVNw8EjXTgEmUuUKRC4PIQPqYBydm71s9coW5gOrI0TXqUiI2+JSXZbyEgreSnxsHoAuLV0iC
	ormbllnPCS1tYC+C/8vQn07Vlsf3QWp6xWFWQgSge+SPAtuMSEDzc2mMnteDgG0MzGtvRFGJWeV
	MIEYZ0jFEOg+72OPxiAKa86w==
X-Received: by 2002:a05:6830:44a6:b0:866:58b0:e6bb with SMTP id
 46e09a7af769-8668405b402mr3449453a34.27.1797995304211; Tue, 22 Dec 2026
 19:08:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221101637.2175315-1-wirsbf@gmail.com> <20261221101637.2175315-2-wirsbf@gmail.com>
In-Reply-To: <20261221101637.2175315-2-wirsbf@gmail.com>
From: Qiang Yu <yuq825@gmail.com>
Date: Wed, 23 Dec 2026 11:08:13 +0800
X-Gm-Features: Aa3M54pZr6s7HdJNo-_FR6eWLwIYom7r2YbVGYIavgNOm2g7a5K0sqkQKvlxpaA
Message-ID: <CAKGbVbs4oHfc7CW-5JcRZzyT=kXBZAe_vyezHqCKNA9M9xSj5g@mail.gmail.com>
Subject: Re: [PATCH v5 1/2] drm/lima: fix NULL entity dereference in error
 task dump
To: Li Sheng <wirsbf@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-by: Qiang Yu <yuq825@gmail.com>

On Mon, Dec 21, 2026 at 6:16=E2=80=AFPM Li Sheng <wirsbf@gmail.com> wrote:
>
> lima_sched_build_error_task_list() derives the lima_ctx from
> task->base.entity, but since commit 96c7c2f4d5bd ("drm/scheduler: set
> entity to NULL in drm_sched_entity_pop_job()") the entity is cleared
> before the job runs, so a timed-out job oopses when error task dumping
> is enabled. Before that commit the ctx could already be freed, as
> lima_ioctl_gem_submit() drops its reference right after queuing.
>
> Move the pname and pid debug info from lima_ctx to lima_vm, which is
> already referenced for the lifetime of each task, initialize them in
> lima_drm_driver_open() before exposing the VM to userspace, and read
> them from task->vm in lima_sched_build_error_task_list(). This avoids
> per-task submission overhead and leaves the driver-load empty_vm
> untouched.
>
> Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
> Cc: stable@vger.kernel.org
> Suggested-by: Qiang Yu <yuq825@gmail.com>
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
> v4 -> v5:
> - Move vm->pid and vm->pname initialization from lima_vm_create() to
>   lima_drm_driver_open() so it does not run for empty_vm at driver load
>   time (Qiang Yu).
>
> v3 -> v4:
> - Move pname and pid from lima_ctx to lima_vm (and initialize in
>   lima_vm_create()) instead of copying them into lima_sched_task on
>   submit, as suggested by Qiang Yu. This also fixes the data race on
>   lima_ctx_create() initialization reported by Sashiko.
>
>  drivers/gpu/drm/lima/lima_ctx.c   |  4 ----
>  drivers/gpu/drm/lima/lima_ctx.h   |  5 -----
>  drivers/gpu/drm/lima/lima_drv.c   |  4 ++++
>  drivers/gpu/drm/lima/lima_sched.c | 18 +++++++-----------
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
> diff --git a/drivers/gpu/drm/lima/lima_drv.c b/drivers/gpu/drm/lima/lima_=
drv.c
> index 9a0eb1092..99f533fd8 100644
> --- a/drivers/gpu/drm/lima/lima_drv.c
> +++ b/drivers/gpu/drm/lima/lima_drv.c
> @@ -3,6 +3,7 @@
>
>  #include <linux/module.h>
>  #include <linux/of.h>
> +#include <linux/pid.h>
>  #include <linux/platform_device.h>
>  #include <linux/uaccess.h>
>  #include <linux/slab.h>
> @@ -225,6 +226,9 @@ static int lima_drm_driver_open(struct drm_device *de=
v, struct drm_file *file)
>                 goto err_out0;
>         }
>
> +       priv->vm->pid =3D task_pid_nr(current);
> +       get_task_comm(priv->vm->pname, current);
> +
>         lima_ctx_mgr_init(&priv->ctx_mgr);
>
>         file->driver_priv =3D priv;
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
