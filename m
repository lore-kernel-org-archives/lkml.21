Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524033;
	b=s5Y+fn0ETCYhCZAdZ5AN4Y4kpNQ/gYWfZE1dU6aOyQ4X3xfxUbWS7y32gzc81/MjMJI7
	 PB8/LFqw6FRRa3Dkl9nVT/Lp7yJ8BJWyp+cBG3Xeo0m/DxdrrBt7rzapOdUACw/4mhlz/
	 y27Lq40pf4kswZZGh/yTQ412e+ML7qqyCvYFgs/tdpJYHzqrLQvUUyIFKQNSHDCEVIGRY
	 QnMC/bE5d1H0Tr692DqT1r2NvHBpIfFkE6XH6vsmmis0fik9zp+fE7LVTInOSYMo+DtKQ
	 COg0PN9O8gmVubVSx3VK+yKjdFqoR1hhTnbzBUWLNtBLRSFuj75fhlZG4f2uHVUmMwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=79pvYwUM4T85fryZ5JSEqPEJx1jvv9zOnYbZQn2u77I=;
	b=iUF5evF2CxTYdv6SsfjLONJKFHmxuwRbrAe3V1e+BAObUP3Gf/wCl1mx787lkKLlk1Vx
	 hSHJ+lDAcbooa0R+OICqmMx2By9wn7K4m7NE9YkOTmIQvvtDbnzTMPAnzKLKXrlTDUTNB
	 EZHnV8jAS3/vT+2cd2Ntpe1/FA17LI3wLCJSgtkj/n3GupYMGsZSlzwgmlY9rmgi7eFFT
	 wbfONMvCpLME0bqUEx06vyH9/eT11MngPFj5MD/DzAruwbnBmG5l3+ELl4umpc03ZlTZW
	 x3WBV+RRuD5so8Cec3icyhrdvr11YPixcE4QypGzEQraP723bIPK75N38cIiX9ISKRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raspberrypi.com;
	spf=pass smtp.mailfrom=raspberrypi.com;
	dkim=pass header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b="NfHGI/Rm";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D493560A2625
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D493560A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=NfHGI/Rm
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-50a68a295c2so681023fac.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:13:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524032; cv=none;
        d=google.com; s=arc-20260327;
        b=GPaW3uFTuFSbXTwSoZfYyhMLdHrxOi7RyoFtrqM3z21dJbW7NLT06uqKSpCG1RMlET
         8CdnsSRvsUcMbZPAmjDlB2XVjNAbrBVOyosiMbB+esOfwVTTPVi/zlzloFxO8SOag76d
         xmdfb9nAtRh4lWck/mOFai0L8cdPZLN8ch0wejvzK1SADFqpTuc2bICOWNi35Ij1aXm+
         2eF1wkD+DMYutOhh/CHwMWHfMEbvO5/6GEgkVPeVgK17ZKXiUFWuTFm8tji5uVtPS9bX
         C0otJEqD94SOYMSWkvgGzDS6GXeOLF7/Psam/ad3v34YUg7GNZQQyGyQTjWedp0B5bjb
         Y0Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=79pvYwUM4T85fryZ5JSEqPEJx1jvv9zOnYbZQn2u77I=;
        fh=exAy5SpxTlfhHxnpVTe0q223XGV1QUNroA3ClksEPvs=;
        b=sS6oHBEOlKoN5igN/5jLJ3ULcJsUpyuLWxbSCLctR5yOn3YKrIQ0tRs5PH8yTGNJba
         rYn1Dk+6Lqmdx/QZMp7ldeBD0/cTU7xy1GIFdd9CKDQC6T/dKPZ8iZtUssE04F2EXDVT
         reExtmhEUiF5ov647rw/480D6MolL9gQwYJ4S/zdosYdhyHefC6MdNkuhx3hvAgXG8mu
         zvuw0BOJg7izjPYZH7LGALBOwhWGvKSPU0drsWJGMAyveUYeOdsd/R3OPjHv8RsSaNcu
         duTQFNkpWd6hInxpr14+pvE4ry693Z8Ki7Q0FfVt8E850bx1+/BkdNc+TmlIV88pb38w
         mrug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1797524032; x=1798128832; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=79pvYwUM4T85fryZ5JSEqPEJx1jvv9zOnYbZQn2u77I=;
        b=NfHGI/Rmm9998W1fYZBGFzd1MWKv6hrWrX6xPOGGa6rYGTboKCRe8nxM67s7F2EEub
         Q4afEJUGSU/PN4aAcfp1KNlGxIDaRUFhrCi4aL7lpplbXErW5xzaiI6m1e/oke6qSD7k
         XwjwKM2mgEnJfSEF/BgN31XDTpuXhm4Ju6wJjCM2ppZMyK5DuzXcGJHqaUoB/VjGIzKy
         nu7ltqd5X9FXhIqqcc5zTw8ouAl1Akd+9rHURFmyfIDH14H7NBVnlNbboxIO/NhSyH1C
         5KcoG8YborfTtgd6Kxfyu0eV6l898ioZfSezob9yEeYWcQ2vsPDZPjArO7sRlZOhbf91
         xrEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524032; x=1798128832;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=79pvYwUM4T85fryZ5JSEqPEJx1jvv9zOnYbZQn2u77I=;
        b=CRLUdJZaMe7ZVop8WeOdsFlxCEmD0xiq98fOiWKkkYx5/QUJ0ibzUpsuZ9sPp9j+S3
         zzz0clczbULbDk8BO6T2TEmiaMomjLQYgwedofnYPtajT2BxL0zf8l8ciPBlbJFp31xt
         qN6z+XYBv4a88XuSE0wVm7PqOeB6NbgdYfsIKsBrIBPMzMCtgzq9RYfCP8cNI6qxe7du
         iHFe04rXcovXk/AV8av+i+plUDarJ0wj+fy6KdsON/tm9UO2sHi++v1eqGjhkWPij04W
         YVB/Wka/D1pbsSWeLFD+7Bt0f3LRLcGlHRY0KXzthqbxmsOe3/tFfT26jzy1fc2Cc+1K
         rsFg==
X-Forwarded-Encrypted: i=1; AL+hErG1PgEFqigFyMSxhPmvf4O1+Sxd3LGciqc2gWsDi/g8P+tJs4sveO2yGqW2WrIrB8xMM+IXMlBpGAQlN8U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUTvK6My/5KtcsR1veg5EqhblN7xZjyrOJjAiK/W+CXfiD5D+u
	2QHM9t4Fo4F12O893G1fj7u5xhv4ZqH63f0Jh9ZcPJi/9b43iBoQQVhq3UKnGrrG+C8Mi59ZGMF
	qFi0RQw1c1sbVQ64DvhXUEfMj9ZagqGHaNNBQwnHqzA==
X-Gm-Gg: AZFdTZdM+aRdjZcK0MEDeko3Vr8iIvAPAgD5JYSOevInNNPxXU102khw9wtU//VtGY3
	JoLdKkmEnWeoTXLJI6C3oOEpgEZRAyFY9fR7GhmiDBZNB968oDr+QaQUqWrorLV8UV8bKqlgFRm
	k+MQsZe0dTyRa8WxyE/H2RK0MFc7FmAFqTvm9d7Osk28a95VcBaKAAg06foO4JCR4//OHZNeQvs
	Sn25Z6ynWopyQ+J5Od2bDCfsDsEf9rUrbHc8b/NbvHKNcwBgwHVnlPsnvSV9mlYtEijwaZVXMYd
	gPDfjA2vjcPEuPRbq37aCIp138AzdYdzP5DGgqd4nv1E1S99DFmBuw1ccQZhSlLm4EYR9o821yF
	zH25mCC6zKMxe2c6UXFra+6xAmnbaLBOgemCv2SjmsDE1neeyKXSzWtGlKH3/TEeu25bVIUhGRi
	qCZT40UjoaqfSCi0WqrWxsy+jmdg7m7cCArzJo06YqLWnjQaA7a+xON0sgRaTVA3pWoxgI3LrP3
	Dk=
X-Received: by 2002:a05:6870:b3e3:b0:4a6:a925:e13 with SMTP id
 586e51a60fabf-50c8c1a8f3emr1864545fac.14.1797524031697; Thu, 17 Dec 2026
 08:13:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214171834.68328-1-0xbeac@gmail.com>
In-Reply-To: <20261214171834.68328-1-0xbeac@gmail.com>
From: Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Thu, 17 Dec 2026 16:13:35 +0000
X-Gm-Features: Aa3M54prDSuFJ_EJJ8TEIC7fbU-ssOUt_gCudnnLIVa-wE9iDrJlJWadmrns8OM
Message-ID: <CAPY8ntCxu_O4XfTt8nv6bC3zD8-axsLG8o0uE2MPPaZO63=TrQ@mail.gmail.com>
Subject: Re: [PATCH] media: bcm2835-unicam: Fix refcount underflow and double
 DMA free
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, Dawei Feng <dawei.feng@seu.edu.cn>, 
	bcm-kernel-feedback-list@broadcom.com, linux-media@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yuansheng

On Mon, 14 Dec 2026 at 17:18, Yuansheng Yang <0xbeac@gmail.com> wrote:
>
> unicam_async_complete() does not take a reference on struct unicam_device,
> yet its unregister error path calls unicam_put(unicam) after
> unicam_unregister_nodes(). Dropping the baseline reference acquired in
> unicam_probe() frees unicam prematurely while the async notifier and
> platform device remain active, causing immediate use-after-free accesses
> in async unbind and unicam_remove():
>
>   BUG: KASAN: slab-use-after-free in __v4l2_async_register_subdev
>   Read of size 8
>   Call Trace:
>    __v4l2_async_register_subdev
>    v4l2_async_nf_try_complete

Agreed should "unicam_register_node(unicam, UNICAM_IMAGE_NODE);" fail,
but not if "unicam_register_node(unicam, UNICAM_METADATA_NODE);"
fails, which uses the same "unregister:" label.

Based on a relatively quick reading, the unicam_put should be in the
"if (node->registered)" conditional of unicam_unregister_nodes. That
then balances the unicam_get in unicam_register_node succeeding.

> In addition, both unicam_register_node() on video registration failure and
> unicam_unregister_nodes() call dma_free_coherent() on
> node->dummy_buf_cpu_addr without clearing it to NULL, leading to a second
> free when unicam_unregister_nodes() or unicam_remove() runs:
>
>   DMA-API: device driver tries to free DMA memory it has not allocated
>   Call Trace:
>    check_unmap
>    debug_dma_free_coherent
>    unicam_unregister_nodes
>    unicam_async_complete

Separate patch please.

> Remove the unbalanced unicam_put(unicam) from unicam_async_complete() and
> reset node->dummy_buf_cpu_addr to NULL whenever it is freed.

There's no need to describe the patch changes seeing as they are
inherently linked with the commit text.

> An earlier unmerged patch addressed only the dummy buffer double-free;
> this patch retains that fix and also removes the extra unicam_put() on
> the unicam_async_complete() error path.

This is irrelevant for the commit text. Drop, or put after the ---.

Thanks
  Dave

> Fixes: 392cd78d495f ("media: bcm2835-unicam: Add support for CCP2/CSI2 camera interface")
> Link: https://lore.kernel.org/all/20260515152529.1007540-1-dawei.feng@seu.edu.cn/
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
> ---
> Notes:
>   Compile-tested with `make W=1 drivers/media/platform/broadcom/bcm2835-unicam.o`
>   (0 warnings). Reproduced the DMA-API double free and KASAN UAF in
>   QEMU/KASAN using a DT overlay and kprobe failure on unicam-embedded,
>   and verified 10/10 iterations pass cleanly with this fix.
>  drivers/media/platform/broadcom/bcm2835-unicam.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/media/platform/broadcom/bcm2835-unicam.c b/drivers/media/platform/broadcom/bcm2835-unicam.c
> index e7c708cdd7f..2832fce0ff5 100644
> --- a/drivers/media/platform/broadcom/bcm2835-unicam.c
> +++ b/drivers/media/platform/broadcom/bcm2835-unicam.c
> @@ -2362,6 +2362,7 @@ static int unicam_register_node(struct unicam_device *unicam,
>         dma_free_coherent(unicam->dev, node->dummy_buf.size,
>                           node->dummy_buf_cpu_addr,
>                           node->dummy_buf.dma_addr);
> +       node->dummy_buf_cpu_addr = NULL;
>  err_entity_cleanup:
>         media_entity_cleanup(&vdev->entity);
>  err_unicam_put:
> @@ -2381,10 +2382,12 @@ static void unicam_unregister_nodes(struct unicam_device *unicam)
>                         node->registered = false;
>                 }
>
> -               if (node->dummy_buf_cpu_addr)
> +               if (node->dummy_buf_cpu_addr) {
>                         dma_free_coherent(unicam->dev, node->dummy_buf.size,
>                                           node->dummy_buf_cpu_addr,
>                                           node->dummy_buf.dma_addr);
> +                       node->dummy_buf_cpu_addr = NULL;
> +               }
>         }
>  }
>
> @@ -2510,7 +2513,6 @@ static int unicam_async_complete(struct v4l2_async_notifier *notifier)
>
>  unregister:
>         unicam_unregister_nodes(unicam);
> -       unicam_put(unicam);
>
>         return ret;
>  }
> --
> 2.53.0
>
