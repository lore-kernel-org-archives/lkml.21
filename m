Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582275;
	b=zTKlZ5gjCn7X8M6UcTusBimle2SkvDtPGAf8faFGdFpet4xOcmzL26TzKHfdPsHSL93z
	 49ZCoWEREYjcWGv3sQY62RNY668QzYIkPsP4HZ9wFaedAYA7pXj9zc3Dwbshd8WZ3vRpp
	 yoHVu8iM+YdKHSmaMMxC+NE4MR44gmaujQGf/TN+uRJdNlt7yCXDV7qTgDXDnKYF0UMqF
	 XmPn8n2FTFG4oEArhUa1cghCYqEYDKNuF1cHWfPnmoVcllL1zCdYaYSIJsCT2ujsrPT4+
	 4mqivm9gEmYj2KZ8CnjJGLevCyq3clvU/XTS2Mvqpg2PmuEvJGrrWDHzB6WI5QRvTeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582275;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=QWsQdV10djPK0HCRn3fBJ3gQnmthWQrP0+p5jaGqa44=;
	b=Bz/3KKD1oEfQj8ezmjVDkAgV5jZonZR7fJ0XWMCXJuh1/9RQ7jwIHgzvcOlcmrv6Ini9
	 IIqpMSVLvDRtGSMPeh53EZoY/hUiC/sE55lYp73v6udCNxGtUJNklDoxx1foB6n+IFR4F
	 D7NwL4XcVxYkdwKVRxh2YimFqDiVmbaIcbip+5WOVZ3rGilQV1MQioHbgEbB8iPlepkmq
	 xbQUNRjh/KBb8SgSKkdbyKVMqFsmUGQaTZU4wwOeINcmCkdoCmiozd4wRilWQ3C9kAGcj
	 dDXk7cfSGvITAXoyTkfWqPNIb+COa/67VzJ+rph9luzBb8V33wrJvpGES+TMWoLqHmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="IvKUODT/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WXSbj4fN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4830606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4830606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IvKUODT/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WXSbj4fN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797582273;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QWsQdV10djPK0HCRn3fBJ3gQnmthWQrP0+p5jaGqa44=;
	b=IvKUODT/P5URsuafzD/4i5D60KHErv0D/yhlLQflrmOxlbcxNGwr9KZf3zKtZaVv3zvLFD
	rw6/jJ7K4M7dxMjpZAOEXcMFBwTnx+YkiLaltgab+jEYJrxoiGOP+nBZ5U5j58YK84IzZK
	P51GZvtI6CfnaPUito8r9LNstbl3+68=
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com
 [74.125.224.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-344-V7DaR3nmPtS3fcMaMHB4Ig-1; Fri, 18 Dec 2026 08:24:31 +0000
X-MC-Unique: V7DaR3nmPtS3fcMaMHB4Ig-1
X-Mimecast-MFC-AGG-ID: V7DaR3nmPtS3fcMaMHB4Ig_1797582271
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-68039e1fcceso640061d50.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:24:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797582271; cv=none;
        d=google.com; s=arc-20260327;
        b=MzNUUq7Vp2rz500PPPP+59nBfOIKbjo0be2R5al6FpMZ7EbIc3k4Wg/byWH5cOUnLV
         gOwPmJ3Xe8s38HGcUE/JrdQFXlIi9oaawE2XTp93ebq/h+NIyuwR2uYcDzwUyDv7qwOG
         ZWcgNwxb9Nap/YzWFEFj5A+FWQeK6XmG613botr9bzD2idG2lb+cpU0+Iq0a8DS8MNid
         Pp2rPw+aBic33VBJLzrYefabRfabCpHs5poi35W/HyyZklzx4bvoTjiEwHVqz2TCYH82
         +1a9S0QHDZr/1ggWhuNHjRiZIRNajKgCbmE/kNe7YXQ3iZp03q9OhfDbmD+ntKn6v4/z
         xkYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QWsQdV10djPK0HCRn3fBJ3gQnmthWQrP0+p5jaGqa44=;
        fh=ttIFHAbdKoEUfdPOV9Ai47cFXyGE5U+1plQlyN8es/0=;
        b=k31N0sNimI59uA4rXR9PItGC3wP3VVl4L2DBJnwixPYg0yU7VQxYHcz5XxQWJgRh9w
         45k2OLwZWgYG/J7OEjdgsvPRBg1n/CuVKTdJ1IO1L/MUNDguqSWRAbHgdm3fAH+ToFq7
         Z/NaChxRyNNOSLQgs4BehuDz9J6Tw7dAoq0fMBMgwzUaN7zO4r9RkdfN5SVwzvBFA1Ex
         FVWsEHW5oVbjE7MWRlZdrxgvSLwLRfcpSc1CfWWXvBSMqR0mcI+b47hQu/+l/3aLdgZ4
         ZKApEzoCXlTcJq8L52MBH0uOZfdLhfCznPFj8+KHKoANhMj2Re5ciZmxTVAtTTDsJmWD
         GGKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797582271; x=1798187071; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QWsQdV10djPK0HCRn3fBJ3gQnmthWQrP0+p5jaGqa44=;
        b=WXSbj4fN3u1DYguoflx3TpjS4wH9S0OUf1voGsSGW7W5lRdW+9NVHEkN5lxnsKbsgW
         y1bgi+smPVDT2uAaDoGHFVt7yGyZtr5/czz/QcGl27FaLIVx6SQx+2tLQowgEhEimyNL
         S993fX1RKVVxJsHSGD83WJNu4Wvswthmio95uJU/HdFS0IM9VUfjqPbJJx7fPLzVnaBJ
         akxl+SV+NRAVcDfboykzZ8hjXTlc0l1UIHq4gUn0wykEw+Eig0SncxKe0uPwH7Ag0fK1
         e1K4s02mln3l99Wf9P+mIPQ5Cjs3cA8jQlO7pcSZGScsvoXbW25WHU33vbCw3ObDyGMb
         5sBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582271; x=1798187071;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QWsQdV10djPK0HCRn3fBJ3gQnmthWQrP0+p5jaGqa44=;
        b=fCZ7KaJhec1qO5XaH4tbnSQFRrewZCnniDW4le/Jp7o9IukerfUy0ryH9MNnYvNQdB
         vWNqHyIau7V7CDs8iuiv/t7gZsAlsMo9w1mbFN5nrOcrYTwwIuQpXJt+dJh2AL41L9ey
         KCzPs6AN1sr+aRxGTrUaG+r4RWOcBRjF+OD9e7s/aV2PBtdgxMO4gy1tiPIwFUctlRMB
         ckGNj6NanQ++tUvSvD9iRBJHke/hhka9B98fclx8xPq2x3NEJKr0uEscIbKRatYmaZV/
         z2yMlI/lX0HLdGbYoSYWDtOsLtyRT9fDL44kj/D1tzA8vVXL/gPHQrRlSzr+0/KGOM+i
         4Q+g==
X-Forwarded-Encrypted: i=1; AL+hErGsuQKsOqTZ0va7VYt2P4cZrl4CHL9qvjBE9kGh3oGWRvsRDgCO0oay5tiT/THcb5e64FXZEJ6TWByB1jA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbxLmIOpCWsjQAnfswrvFsi/bzPBhTMFP6JPLdIPFxnNHSJYHU
	Wsj4e0qsIlDo6GIGXvXk5xwvjG9U/d7PjF6awkh6P3foMTWVHV0LY4sSHeKhEiFSt1+yo40AZ3U
	rV1p+xjo9aPXaudFlKsIwQlr3zbgV9gff9SEetFvDXbs/6P9CPJ/LA+t1XpCSjEl+wBs6rfvxI4
	ElLYT4HZZGJM2w+owa3MnGPmuqv+0lPm9qc93C4GGn
X-Gm-Gg: AZFdTZc8UfZOjqFFiFKp3wVVMtjLki/aZVbZT2mJ67EjDNMzVk5FFL3cWozJ8ySzfKN
	iI+8dDiZFkQ53kkpBBy5zpo9jOMtfZwY7BEZmyuRp1jln2pqM5oiZvcidqCwxtyP6M9oY9DRmDI
	vndbn8jzSYniLPzWHFOK2eGGNiJPYca2UfFZ++78sjU7+501Ux4rGX6FN3hlTaDOsdCW31ofOnE
	hHNyWuNBxSaLZE1N5+rAsrNzkLb3ZEy1UIGq2xqhl3KKYvAmnroi2rmq7OqzVJrGjCXkw==
X-Received: by 2002:a05:690e:204c:b0:67d:a27e:bc3b with SMTP id 956f58d0204a3-680b4f12a2fmr1817970d50.21.1797582271224;
        Fri, 18 Dec 2026 00:24:31 -0800 (PST)
X-Received: by 2002:a05:690e:204c:b0:67d:a27e:bc3b with SMTP id
 956f58d0204a3-680b4f12a2fmr1817966d50.21.1797582270647; Fri, 18 Dec 2026
 00:24:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-vduse-bounce-rollback-v1-1-df63be90b05a@bytedance.com>
In-Reply-To: <20261207-vduse-bounce-rollback-v1-1-df63be90b05a@bytedance.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Fri, 18 Dec 2026 09:23:54 +0100
X-Gm-Features: Aa3M54qOab6nqpdzDqhooy6EY_Kp9lYgb8wO4096jmq7Ys3Otlxlm2nqUpdjFQE
Message-ID: <CAJaqyWcw84hsT0OxdqPzHJdQcVdooqLDyN0HdhbJ612kVqEhYw@mail.gmail.com>
Subject: Re: [PATCH] vduse: Roll back partial bounce mappings on allocation failure
To: lixianming.19951001@bytedance.com
Cc: mst@redhat.com, jasowangio@gmail.com, xuanzhuo@linux.alibaba.com, 
	xieyongji@bytedance.com, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org, zhangtianci.1997@bytedance.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 12:52=E2=80=AFPM lixianming via B4 Relay
<devnull+lixianming.19951001.bytedance.com@kernel.org> wrote:
>
> From: lixianming <lixianming.19951001@bytedance.com>
>
> vduse_domain_map_bounce_page() registers each bounce slot as it goes.
> If a later bounce page allocation fails, the caller frees the IOVA
> while the previously registered slots retain their orig_phys values.
> If these entries are still present at domain release, cleanup warns
> and skips their reclamation.
>
> Unmap the registered prefix before returning -ENOMEM. Compute its
> length from the starting IOVA and the slot where allocation failed.
> Leave the bounce pages cached and let the caller free the IOVA.
>
> Codex assisted with comparing the upstream error path and drafting the
> rollback and commit message.
>
> Fixes: 8c773d53fb7b ("vduse: Implement an MMU-based software IOTLB")
> Signed-off-by: lixianming <lixianming.19951001@bytedance.com>
> ---
> Validation covered clean application to d849109353ab and a W=3D1 build
> of drivers/vdpa/vdpa_user/iova_domain.o.
> ---
>  drivers/vdpa/vdpa_user/iova_domain.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/vdpa/vdpa_user/iova_domain.c b/drivers/vdpa/vdpa_use=
r/iova_domain.c
> index 8acd0672f..cb5d56d48 100644
> --- a/drivers/vdpa/vdpa_user/iova_domain.c
> +++ b/drivers/vdpa/vdpa_user/iova_domain.c
> @@ -110,11 +110,15 @@ void vduse_domain_clear_map(struct vduse_iova_domai=
n *domain,
>         spin_unlock(&domain->iotlb_lock);
>  }
>
> +static void vduse_domain_unmap_bounce_page(struct vduse_iova_domain *dom=
ain,
> +                                          u64 iova, u64 size);
> +

Why not reorder the functions to avoid forward declarations?

Other than that,

Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!

>  static int vduse_domain_map_bounce_page(struct vduse_iova_domain *domain=
,
>                                          u64 iova, u64 size, u64 paddr)
>  {
>         struct vduse_bounce_map *map, *head_map;
>         struct page *tmp_page;
> +       u64 start =3D iova;
>         u64 last =3D iova + size - 1;
>
>         while (iova <=3D last) {
> @@ -136,7 +140,7 @@ static int vduse_domain_map_bounce_page(struct vduse_=
iova_domain *domain,
>                         if (!head_map->bounce_page) {
>                                 tmp_page =3D alloc_page(GFP_ATOMIC | __GF=
P_ZERO);
>                                 if (!tmp_page)
> -                                       return -ENOMEM;
> +                                       goto err_unmap;
>                                 if (cmpxchg(&head_map->bounce_page, NULL,=
 tmp_page))
>                                         __free_page(tmp_page);
>                         }
> @@ -147,6 +151,11 @@ static int vduse_domain_map_bounce_page(struct vduse=
_iova_domain *domain,
>                 iova +=3D BOUNCE_MAP_SIZE;
>         }
>         return 0;
> +
> +err_unmap:
> +       if (iova !=3D start)
> +               vduse_domain_unmap_bounce_page(domain, start, iova - star=
t);
> +       return -ENOMEM;
>  }
>
>  static void vduse_domain_unmap_bounce_page(struct vduse_iova_domain *dom=
ain,
>
> ---
> base-commit: d849109353abbc32a3a10bbe65678b8f878fc099
> change-id: 20261207-vduse-bounce-rollback-5aedaf3b7f19
>
> Best regards,
> --
> lixianming <lixianming.19951001@bytedance.com>
>
>
>
