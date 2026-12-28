Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798428186;
	b=AD+vmN8pYfO70Ym10cEJ7yC3e+cw1T8KPS7VoAuCvAa9+l3bMxHrnmblQS38WyB5coy7
	 1lLKgcEROg+CS7lpTvYsYbU1s741QWZxZif8s4XUgscqFkSF6RZdcvMGlB6Xvjy+vbCqV
	 JjhijbRP4w+7+Or4hB8psfo02YH7Q9WHEl0oi5hzGZoadKNQuzLLisEGbk2Igyj7QCKHl
	 3MwV9vHLLy5LUS3e0W+Rhlsq6sk/hQixf9+fX/+C9TMnql7n1v8WezV2CLrKsfIaKRPw7
	 tWxYUMlQr/WGEKPx3k1TtXNXtVp3ZzLd8fUoxY6bi8Hz4ZrlQghCMH2fInuziE2JUwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798428186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EtdT6P+Dt7Bj9iojz07yXeAQ0kOaYbweXQ2X7qzrne0=;
	b=OX0E4lIfWqDhObMyusszVI5raEu23Dmx278YXc86ySJRXlXGrjYY7Gk7asVo2LBxW+oE
	 6NIMqYnPJBiZwonB10obZkyX4t3wl5ZbklwlRSL62N8V/55SSM1e1uaYiTab0KbF1vphx
	 3Xc7vx+Z3kj84xxaGO/jtHwbD93F2rQSwdr1CbMON8EDQD/FeyO30txUoigLHuHCDdZfs
	 xaY8qmiaOzao2MjBbndN8A23aIHMaRnSSu1QpJf9KpeFHfdKuxJL7dzBW+xwgxSn8Ytww
	 n9cgHGmy4i5EwHp579H23T7ib8eIxUYv6LJzK2cN1y3wWS3Mz2O2JggOjYKYha3x2Qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mcjbTGZg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E338606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 03:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E338606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mcjbTGZg
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86667bee4d4so2810606a34.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 19:23:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798428185; cv=none;
        d=google.com; s=arc-20260327;
        b=Hwgbz8hpK/kHFTNMIn17rlmbPVQv0cCpI22V0IFyWyLq5Gcpokp+TsnawJ8irYnF5o
         iina4JSK1/KxzJgehpjvDJjW8tKurFC9Vf/4oE+6+rGTU0qxMfEn5lJTMnQyEVM9gvl7
         2itD8ZpjkOi4idI0g1hw51oVrEVBA87izZ2wFxKVHfGNS0wcnx2UTUlcM2IcNp9Gilpi
         eltZDsiKNjX8f/OKbrISUjyCc6U5oYZETvhBvZK6OqYKlZy1ZhjN2pinvvP4aryNebzC
         KqPOnAVkuuK1O0vUVNIHXLYbvc0eS+1hPAFUntBGtsICxNNBOQw6AbBldEw90WShK9PF
         V5yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EtdT6P+Dt7Bj9iojz07yXeAQ0kOaYbweXQ2X7qzrne0=;
        fh=8vcNOiLM+vpCVd03yJoOTk0zP91iiWHFnh8tQBDCBsg=;
        b=W6QR3DKc1ZI2Lp6uQRiMjtaLTm8vVixVrtQlMCRsRKi3DgfjW9DnsWXWlFQfm140Uh
         uYNYWcsRQCHGEJBcztPpqdtv+kOYXiV2hNgsDVaFTxcTU4+CpWIYCCVY8pGR7a7BKVbq
         8+rU6R837EwyLR2ysXZvvAXuxUj+0YdB6UFM+b7L86m1Vstma614FGCGS2pJat0dw7K0
         8zeycJf6oakeOqTR5hAnTGOoiLeLuFFY4GDiU7CVt0uQmVWVPLsudeotFJ3kQkO72Az5
         e4GLeRejekYZejAY9T5kjIcjJr78kIUj6rqqPBmjIj/QX0d582smsfNhkdOzXlgxCQEQ
         KqRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798428185; x=1799032985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EtdT6P+Dt7Bj9iojz07yXeAQ0kOaYbweXQ2X7qzrne0=;
        b=mcjbTGZgMnwy4UApeKvE5vZ3EFIcCv/rdgUCBRdIvZYYVfOYEJFQtSf4M4jbNKjB+/
         mYSyzDvISRxf0J2eo6vtvCg9yc31XaWXCEb7rY+E4tUvrlh4kMlrCRJgTM05Ff7Ah2BY
         zuB5AiDodmwLDD+d0qVfXSlyH1MI8x9l+Q7Hwip4xCAPUJq7BGADSYAtFuuRLBDjaoBx
         NtWKbArq3BaIrm4xwP1jx8gKRMmi986pfqr5rzVuRzeBsE1MBFeMlFFHVt2cOPnhpmbg
         tYP52i+LUTs3JmDRaLKnmwnmpp+QlQ3lr3UDTYUm5Fg8dYNO4cxbWCQEXluti4a7holx
         XNkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798428185; x=1799032985;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EtdT6P+Dt7Bj9iojz07yXeAQ0kOaYbweXQ2X7qzrne0=;
        b=fRoMkRhnAlzh2CTEOSz7Tv8D0vS25fQosI3qL1eCXzACooIo8kOAb3Sx73fCX2NJNc
         7ho1avlb1SxLO6oqynvWreFzCaVsAxQEsIQ0WC7cu82gXSfpZhhoYrqY736Vuuqrgsyd
         CIJJs3jBQRqiMC9ZHG8gQCX/yuyzZYqsYcctFR12WstCkdjkyKLvEP3HAP+tMZ1g5CNo
         uizwZLnjUXXANOWELqwkOs8IvaJzep7mcFxbzgNtcN4gifBy8NLH1YM0S7zU4OLTpG9J
         KW4V7K4aUgnQ1gNNJtwWFqesmXqbf28kNRLO0te2/0c3obeYmEbkN6ZirA++Rr7LLepR
         0tow==
X-Forwarded-Encrypted: i=1; AL+hErG3OVqP5v6aoDbGlnd+fGYp0GKhRqWtz6Z1pUJBmk8WboOOrHhvCYIvAa8yT79g+jfzzOkjJofMjJfypfc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjn51cZTTd++eLIEdo97fe3TqPWUkLJEkkLVb14xEdtsZROqTT
	hz0BHj8873U8KiMmAUZghwUDdfOzgV8Jb7ZCL7fBwTpNUuWVKUALiTXo1BDyAxGGd893hyvBNPv
	kxH1/Q5+wfOhUqittoKSO9C6e9EkBy8U=
X-Gm-Gg: AZFdTZdjBJq8p96kcvHLqFUoEXVKGjcKp/mofvz5TsXfsMxytNROrZyw6TbCP2n9Uh3
	GBUfT9xBzQ/2opnoahFcmop7vQHy+V2PmZPuNO5ZDB1TFmKmGxzmcvIpAenewMqsmatKleuOqUh
	AbqAD2S5zivb7LC5rF/qcREiM39gXhLi6IZPUgF6tVjw7K51HQHRRmAGvoh+hMWQDEIUO0fRhx7
	BGsmjmPI/fTlGrChBonots/GPLdTc668xF5zLIHhQXXbW8KpmLcMCiQR7rTAtImOVD289agkOss
	x6Z4opQjV5xPLEYt7iIKGFc0MZT98tSDe8WvPsmha8NyboSv8a0jvFnXI1weaHaKUVw3PCT1zyC
	yMO8ErjUkxLfwpqMqwC0qYvMcvz7Ncxj58umma5ltrnw+hMmiy9vL+P9HEmbrx2GNo2C1efwreR
	u887aZCFUb72ZM3h3QhIU=
X-Received: by 2002:a05:6830:4120:b0:866:bd9c:b73d with SMTP id
 46e09a7af769-866bd9cb9b6mr9626693a34.25.1798428185105; Sun, 27 Dec 2026
 19:23:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221101642.2175315-1-wirsbf@gmail.com>
In-Reply-To: <20261221101642.2175315-1-wirsbf@gmail.com>
From: Qiang Yu <yuq825@gmail.com>
Date: Mon, 28 Dec 2026 11:22:53 +0800
X-Gm-Features: Aa3M54qTLIX1QAg0l-HZXzCqnvODLNCU2C6o0fbs3hAtQsxYH9SOPwtn0jFe8qU
Message-ID: <CAKGbVbsUpCsScWiEeyG=uzPFyH+p8tXtCtMo8TC2afppRbTdgA@mail.gmail.com>
Subject: Re: [PATCH v3] drm/lima: disallow sharing heap buffers across VMs
To: Li Sheng <wirsbf@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-by: Qiang Yu <yuq825@gmail.com>

On Mon, Dec 21, 2026 at 6:17=E2=80=AFPM Li Sheng <wirsbf@gmail.com> wrote:
>
> Heap buffers are intended to be used by a single VM and task stream,
> and lima already rejects pinning, vmapping and mmapping them. However,
> they can still be shared with another VM through PRIME export (including
> importing it back into lima on the same device, which bypasses .pin())
> or legacy GEM flink/open. When a shared heap buffer grows, another VM
> can hit a scatterlist use-after-free in bo->base.sgt or a NULL pointer
> dereference on vm->bts[pbe].cpu.
>
> Reject exporting heap buffers in .export and reject adding a heap buffer
> to a second VM in lima_vm_bo_add() while keeping same-VM refcount
> increments working.
>
> Fixes: 6aebc51d7aef ("drm/lima: support heap buffer creation")
> Cc: stable@vger.kernel.org
> Suggested-by: Qiang Yu <yuq825@gmail.com>
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
> v3:
> - Instead of serializing cross-VM heap expansion with bo->lock, disallow
>   sharing heap buffers across VMs via PRIME export or GEM flink/open, as
>   heap buffers are only intended for a single VM/task stream (Qiang Yu).
>   This also closes the cross-VM vm->bts[pbe].cpu NULL dereference noted
>   in v2.
> - Link to v2: https://lore.kernel.org/dri-devel/20261220105010.1509884-1-=
wirsbf@gmail.com/
>
> v2:
> - Resend after v1 was not received by the maintainer.
> - Keep lima_vm_map_bo() name instead of renaming to lima_vm_map_bo_locked=
(),
>   since it has a single caller and asserts bo->lock via lockdep.
>
>  drivers/gpu/drm/lima/lima_gem.c | 13 +++++++++++++
>  drivers/gpu/drm/lima/lima_vm.c  |  5 +++++
>  2 files changed, 18 insertions(+)
>
> diff --git a/drivers/gpu/drm/lima/lima_gem.c b/drivers/gpu/drm/lima/lima_=
gem.c
> index 97e1dc541..2a245adb4 100644
> --- a/drivers/gpu/drm/lima/lima_gem.c
> +++ b/drivers/gpu/drm/lima/lima_gem.c
> @@ -9,6 +9,7 @@
>  #include <linux/dma-mapping.h>
>
>  #include <drm/drm_file.h>
> +#include <drm/drm_prime.h>
>  #include <drm/drm_syncobj.h>
>  #include <drm/drm_timeout.h>
>
> @@ -178,6 +179,17 @@ static void lima_gem_object_close(struct drm_gem_obj=
ect *obj, struct drm_file *f
>         lima_vm_bo_del(vm, bo);
>  }
>
> +static struct dma_buf *lima_gem_prime_export(struct drm_gem_object *obj,
> +                                            int flags)
> +{
> +       struct lima_bo *bo =3D to_lima_bo(obj);
> +
> +       if (bo->heap_size)
> +               return ERR_PTR(-EINVAL);
> +
> +       return drm_gem_prime_export(obj, flags);
> +}
> +
>  static int lima_gem_pin(struct drm_gem_object *obj)
>  {
>         struct lima_bo *bo =3D to_lima_bo(obj);
> @@ -213,6 +225,7 @@ static const struct drm_gem_object_funcs lima_gem_fun=
cs =3D {
>         .open =3D lima_gem_object_open,
>         .close =3D lima_gem_object_close,
>         .print_info =3D drm_gem_shmem_object_print_info,
> +       .export =3D lima_gem_prime_export,
>         .pin =3D lima_gem_pin,
>         .unpin =3D drm_gem_shmem_object_unpin,
>         .get_sg_table =3D drm_gem_shmem_object_get_sg_table,
> diff --git a/drivers/gpu/drm/lima/lima_vm.c b/drivers/gpu/drm/lima/lima_v=
m.c
> index c1b75b15c..3ec9135ba 100644
> --- a/drivers/gpu/drm/lima/lima_vm.c
> +++ b/drivers/gpu/drm/lima/lima_vm.c
> @@ -109,6 +109,11 @@ int lima_vm_bo_add(struct lima_vm *vm, struct lima_b=
o *bo, bool create)
>                 return -ENOENT;
>         }
>
> +       if (bo->heap_size && !list_empty(&bo->va)) {
> +               err =3D -EINVAL;
> +               goto err_out0;
> +       }
> +
>         bo_va =3D kzalloc_obj(*bo_va);
>         if (!bo_va) {
>                 err =3D -ENOMEM;
>
> base-commit: 55a36ac33a2cf0f64477c5d51d10a70b7a7e39df
> --
> 2.56.1
