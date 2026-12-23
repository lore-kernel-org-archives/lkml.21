Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798048074;
	b=GYmeu9Fja2V8DVqNjRQGWXl/hQnLZ1cuvDxHMZkVnjU8DMXiPHxlzG0zf1QIzQmNgByd
	 6+45msrsJ6VovquoytMlwEytCgiGG3PSuu5HsZ7j6nzxp0fhX3iUo8/px0xrL1LoyMNUZ
	 XZD6DUpw8Qu+CwWR7q4dWaceeA09Ngs7fUfIJC/o5dJpHxXMK79T5v5EdqgDzG4Y7KAEV
	 v7G1stP7CtZ8MrQLVDBu+BjszOCB0UJLSZQhXD+iiTCPupEieM0qm1Cgj0NbIA1FwBL9x
	 u3JOsXfAugnJ7DpkC1fSkB43DeJ8w38XxTwjcFEq4qFGJDxjTR68x1Dj1gPOiHVtXJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0sOV72f/31XPhxAV9tT6P6by0CfRUeCDvBeJeFP61hY=;
	b=1oHLhLNDNIk4tL+2T//ZlJXxUNYKE5fZyiU2XhiT41APpIuxGlj5TqkWC3iHaab4WTjI
	 3ioBN+AVvADRW0SzKAuMWona6AbrmY4QAwNRKcSxB0L9SwTV3Z7A+g2dLtSyrFTT6LR0b
	 WO8gt1tO/wRWg8dmWiLh0AwwoMZ1YNWeVhw5+ACE+ObFx+1w4M/XbGu4P91PvLopadxqy
	 8h46/CZeM1UG8OJDXor6Qc+zMS1vqXWTZU44ch2zb6+Maz0RidWcf6aAEUlkWq/TabZnN
	 L84yiwuNkgjAMoJSG5fkgbI2cvM912JBfQLC1aYO0EOd5DXuJOKXI/NEZeqtnSggUJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=C3ObXthM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2690D606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2690D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=C3ObXthM
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8643c9b8a28so232822a34.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:47:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798048072; cv=none;
        d=google.com; s=arc-20260327;
        b=hJL4vYiMu1ah+OKRTHYC2OeOwP3o+YyMnAv5fhC8Tt1i1+iBMdFmbkskbCdLtsCPMA
         rNcBb4U6SaFpMX9KBP+fYfWOufJZ2RL50ovW/2XA32xWaQDokSuPW5bEfa1Vl/cLviwO
         +OcOc7JBcWbEAXBrU9IXAWhnEM5egJQJ62LFYKmN076wvFtoSHiqdM6RD2l9NUqHGN0N
         vLEo9twJ/n0KXZPOuhJQoP7R/Z7WjY+ev55OQI6wv/sSwvJGUwuOSQm3S40gJLB5R5St
         nhyS/GQF7o7wXEe7LcomX3VVfUwCZ+h+n0qvAiMwj+2qX6qXGErhStaVwKwOLy/kcGYa
         pO+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0sOV72f/31XPhxAV9tT6P6by0CfRUeCDvBeJeFP61hY=;
        fh=KIhdub6bwUXOiE2SrDbSVTeqDA4JYTydIXFHExvxFxA=;
        b=rs+Gxnb8z6K3lQkRUDRrzQS+EjGUgzR4fJAxl6KgkuveFBBmu6M4BA3zkTOZI06UHc
         nGhp4et5cC9Lul19KXt1a++YqmnYjCYBHtPyvEgBbrRCA0VhToSnx6gs3k6QXNVFCgEq
         A/qAgMzpRw9nrZl7QJOPgd7fLYLeplhaFrGJb1OqlpVBbzBUo8mnQgyakya0+V4LaUK2
         J479J9CRjy8HGOMvdjBgPbSUUrFYjE3aTBs0bSu/5qExeVvEezxa/n4DG/n6owplJPIP
         Bmak+stmLvNwRsdx0i8MNDJ8LRXaDJXQBa1ajKYslo1G3kj4OAdQeY3DIsIWf2TWycS2
         NtUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798048072; x=1798652872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0sOV72f/31XPhxAV9tT6P6by0CfRUeCDvBeJeFP61hY=;
        b=C3ObXthMzEHwP42flGhpBqBj5IR3h/ng6lD1Jj6yx/rrN9fLzEUTiHSyIaXOq8+M4Z
         5kUtSdqE8LNBZ05elpcGk68Hp6XqcBHH+gyxTbkBTKB3Owzzsn0raB6WFjF4EOFV0mAf
         LO3spK8CZSP0PHSSlRDvLQ0Os55tIqWLPqrgfgOsnwzLzSqywg01pH9cewgsEfBtTht7
         vjwULw9F4Wsk7jA0zDzmQcWdOoEvVcLEKMSh05+A1cOh4xjTT6c8BvdbmdhZZRwZ4a0J
         96vQyk8GXdiV5wn3KJD/04F5M/HfEPnQI1uTxL2WXRu65omIXjqscCNVOBaGQc5deI9O
         10bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048072; x=1798652872;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0sOV72f/31XPhxAV9tT6P6by0CfRUeCDvBeJeFP61hY=;
        b=V1MKGlq/4L0pvVFBL/69zidiuKtqiwNrFzRdhkW3zpueKo/6v0BXW/i0DFTEkYNEZV
         hk8IPKLI6+NpuiC2+ZCsptPBFehIeYdx6LO3HL+u06npSQWuSZGGyDZNss3bEHW1+aHh
         w7ck3zq1r1OTKN4WYMMm6+9fMTSe7IqdzOZa9Hq8n3hp3k++FllZDQIEUaII9lsQj/IM
         p/mZmOwyj1Z1/f8QksPALoLEMtjniYwXMAy/sUmcuQ1pEPUSDRa82oGW9Zg6Jg+sia9P
         49p1wLoITARo15f9vrevqNhCAFvRbIrJfbSJ8XahfDFErKatS8DCPNrw5YQOIjXsfOKi
         RBiA==
X-Forwarded-Encrypted: i=1; AL+hErGZOid57NHomqL5mc9ywWwvmrhd7xqN+PSBIHNinRRBXsPkrowIxACCPBYDz87gT5N32kUkwody3YH0g/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1P3P1FqVxWr6/aVafdxiRuwBw1bMIvEEgxuigyrsHOGZuo3yr
	SeIAU5I2ECl6R/4pLesb2WsMOo6qi3R2kA/byXWDs2+L/uDa51+EzvbUPsW629psntSFH+n/E+Y
	tQ+B/QK7lmLh1p1bxXchYudfY3jBsLsXPvMI3Gx5u8g==
X-Gm-Gg: AZFdTZfsTISJKaLZWN4gcj9Wceg8LoAsi3sZF3XaGpkC4DzIC+JzaSBFhbdk0ujACni
	rUVcLN9Wt0e/+IUh6z3Anr5xCR2v3LH1jMz+3Oj741GU9PoCBQ6XWPHWErO4N4c5Wa2ZdqX/ssG
	K6bQPwN+N6zQrkc9eoeaR/5gMZjFuVphfzKWzWvZOcq4BIhN183QZ9j4y6l/WbPlkPGPzx0CHQs
	HVgmd59+KBpuzGBJlGfWwtsr+1yN5TihVvXp6rDy6NuTWxNMS9OrfTliXZCf0vUbonaUNsIrVKk
	64F2SqBUp3nZE3xS+8XIWhGDMyEf3vK6HvsW4QPbO+pt1jWv/Hq4dGJqG6Jgu4VRwzPbIe+w7NL
	xs3bRbiVi1f66nFBkhQAtFHNnPc4CMXyrDltPnvfBiOP20spbWdPu7XxHNg==
X-Received: by 2002:a05:6820:a284:10b0:71a:ef18:ef3 with SMTP id
 006d021491bc7-73ab46a8bbamr5386675eaf.0.1798048071838; Wed, 23 Dec 2026
 09:47:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261121042743.1139584-1-csander@purestorage.com>
In-Reply-To: <20261121042743.1139584-1-csander@purestorage.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Wed, 23 Dec 2026 09:47:41 -0800
X-Gm-Features: Aa3M54qB7PoVQn300uL5jJgXE5POHhoCiH_0atxNZ4gh0wZrNRVzqW1zEDdAtMo
Message-ID: <CADUfDZqBdrpOzL5rqx5G6Bj86-Ssm3XNSkwY85zfVJg7_sqpiQ@mail.gmail.com>
Subject: Re: [PATCH v2] block/t10-pi: deduplicate blk_reftag_remap_{prepare,complete}()
To: Jens Axboe <axboe@kernel.dk>
Cc: Christoph Hellwig <hch@infradead.org>, Keith Busch <kbusch@kernel.org>, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jens,
Christoph has reviewed this patch. Do you think it's ready to merge?

Thanks,
Caleb

On Fri, Nov 20, 2026 at 8:27=E2=80=AFPM Caleb Sander Mateos
<csander@purestorage.com> wrote:
>
> blk_set_{t10,ext}_map_ref() and blk_set_{t10,ext}_unmap_ref() are
> identical except that one updates the PI ref tag from virt to ref_tag
> and the other does the opposite. And since blk_reftag_remap_prepare()
> and blk_reftag_remap_complete() just dispatch to the corresponding
> map/unmap functions based on the PI tuple format, they too are identical
> except for the ref tag update direction.
>
> Combine blk_set_{t10,ext}_{un,}map_ref() into new functions
> blk_remap_{t10,ext}_ref() taking arguments "from" and "to". Also combine
> blk_reftag_remap_prepare() and blk_reftag_remap_complete() into
> a new function blk_tuple_remap(). In __blk_reftag_remap(), use the
> value of prep to select which value to pass as "from" and "to" to
> blk_tuple_remap().
>
> blk_set_ext_unmap_ref()'s check to skip setting already correct ref tags
> also had an extra lower_48_bits() that blk_set_ext_map_ref() lacked.
> Either approach is correct since the check is purely an optimization.
> blk_set_ext_unmap_ref()'s tighter condition would skip more redundant
> put_unaligned_be48() calls on a theoretical block device with more than
> 2 ** 48 integrity intervals. So keep that tighter check in the combined
> blk_remap_ext_ref().
>
> Signed-off-by: Caleb Sander Mateos <csander@purestorage.com>
> ---
> v2:
> - Avoid ternaries to compute from and to (Christoph)
> - Rename blk_reftag_remap() to blk_tuple_remap() (Christoph)
> - Rename blk_set_{t10,ext}_remap_ref() to blk_remap_{t10,ext}_ref()
>
> v1: https://lore.kernel.org/linux-block/20261120064806.752251-1-csander@p=
urestorage.com/
>
>  block/t10-pi.c | 73 ++++++++++++++------------------------------------
>  1 file changed, 20 insertions(+), 53 deletions(-)
>
> diff --git a/block/t10-pi.c b/block/t10-pi.c
> index a19b4e102a83..06d4eaa6d292 100644
> --- a/block/t10-pi.c
> +++ b/block/t10-pi.c
> @@ -434,73 +434,36 @@ static void blk_tuple_remap_end(union pi_tuple *tup=
le, void *ptuple,
>         }
>
>         bvec_iter_advance(bip->bip_vec, iter, len);
>  }
>
> -static void blk_set_ext_unmap_ref(struct crc64_pi_tuple *pi, u64 virt,
> -                                 u64 ref_tag)
> +static void blk_remap_ext_ref(struct crc64_pi_tuple *pi, u64 from, u64 t=
o)
>  {
>         u64 ref =3D get_unaligned_be48(&pi->ref_tag);
>
> -       if (ref =3D=3D lower_48_bits(ref_tag) && ref !=3D lower_48_bits(v=
irt))
> -               put_unaligned_be48(virt, pi->ref_tag);
> +       if (ref =3D=3D lower_48_bits(from) && ref !=3D lower_48_bits(to))
> +               put_unaligned_be48(to, pi->ref_tag);
>  }
>
> -static void blk_set_t10_unmap_ref(struct t10_pi_tuple *pi, u32 virt,
> -                                 u32 ref_tag)
> +static void blk_remap_t10_ref(struct t10_pi_tuple *pi, u32 from, u32 to)
>  {
>         u32 ref =3D get_unaligned_be32(&pi->ref_tag);
>
> -       if (ref =3D=3D ref_tag && ref !=3D virt)
> -               put_unaligned_be32(virt, &pi->ref_tag);
> +       if (ref =3D=3D from && ref !=3D to)
> +               put_unaligned_be32(to, &pi->ref_tag);
>  }
>
> -static void blk_reftag_remap_complete(struct blk_integrity *bi,
> -                                     union pi_tuple *tuple, u64 virt, u6=
4 ref)
> +static void blk_tuple_remap(struct blk_integrity *bi, union pi_tuple *tu=
ple,
> +                           u64 from, u64 to)
>  {
>         switch (bi->csum_type) {
>         case BLK_INTEGRITY_CSUM_CRC64:
> -               blk_set_ext_unmap_ref(&tuple->crc64_pi, virt, ref);
> +               blk_remap_ext_ref(&tuple->crc64_pi, from, to);
>                 break;
>         case BLK_INTEGRITY_CSUM_CRC:
>         case BLK_INTEGRITY_CSUM_IP:
> -               blk_set_t10_unmap_ref(&tuple->t10_pi, virt, ref);
> -               break;
> -       default:
> -               WARN_ON_ONCE(1);
> -               break;
> -       }
> -}
> -
> -static void blk_set_ext_map_ref(struct crc64_pi_tuple *pi, u64 virt,
> -                               u64 ref_tag)
> -{
> -       u64 ref =3D get_unaligned_be48(&pi->ref_tag);
> -
> -       if (ref =3D=3D lower_48_bits(virt) && ref !=3D ref_tag)
> -               put_unaligned_be48(ref_tag, pi->ref_tag);
> -}
> -
> -static void blk_set_t10_map_ref(struct t10_pi_tuple *pi, u32 virt, u32 r=
ef_tag)
> -{
> -       u32 ref =3D get_unaligned_be32(&pi->ref_tag);
> -
> -       if (ref =3D=3D virt && ref !=3D ref_tag)
> -               put_unaligned_be32(ref_tag, &pi->ref_tag);
> -}
> -
> -static void blk_reftag_remap_prepare(struct blk_integrity *bi,
> -                                    union pi_tuple *tuple,
> -                                    u64 virt, u64 ref)
> -{
> -       switch (bi->csum_type) {
> -       case BLK_INTEGRITY_CSUM_CRC64:
> -               blk_set_ext_map_ref(&tuple->crc64_pi, virt, ref);
> -               break;
> -       case BLK_INTEGRITY_CSUM_CRC:
> -       case BLK_INTEGRITY_CSUM_IP:
> -               blk_set_t10_map_ref(&tuple->t10_pi, virt, ref);
> +               blk_remap_t10_ref(&tuple->t10_pi, from, to);
>                 break;
>         default:
>                 WARN_ON_ONCE(1);
>                 break;
>         }
> @@ -519,17 +482,21 @@ static void __blk_reftag_remap(struct bio *bio, str=
uct blk_integrity *bi,
>                 *ref +=3D bio->bi_iter.bi_size >> bi->interval_exp;
>                 return;
>         }
>
>         while (iter.bi_size && *intervals) {
> -               ptuple =3D blk_tuple_remap_begin(&tuple, bi, bip, &iter);
> -
> -               if (prep)
> -                       blk_reftag_remap_prepare(bi, ptuple, virt, *ref);
> -               else
> -                       blk_reftag_remap_complete(bi, ptuple, virt, *ref)=
;
> +               u64 from, to;
>
> +               ptuple =3D blk_tuple_remap_begin(&tuple, bi, bip, &iter);
> +               if (prep) {
> +                       from =3D virt;
> +                       to =3D *ref;
> +               } else {
> +                       from =3D *ref;
> +                       to =3D virt;
> +               }
> +               blk_tuple_remap(bi, ptuple, from, to);
>                 blk_tuple_remap_end(&tuple, ptuple, bi, bip, &iter);
>                 (*intervals)--;
>                 (*ref)++;
>                 virt++;
>         }
>
> base-commit: 6e6d4b23e92742a9f56008beb35c20ed4902611b
> --
> 2.56.1
>
