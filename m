Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797049069;
	b=0T74lA0lnwko1z+t6GHO+3Pt4fScmO3RQ7yp8vCTaKPUhj9yHl8sZb+Wv6lmWw5cx3E3
	 EHdYUCukDkNBUgjm1EPoVseSKJ7n/OdLQ7bmqeQN3P1V4ic68YvQdG4Dok8klrMh1LQzS
	 ldN1ii5iSdseQzr6oPldouvejdOgsR8056bCG8SXnPvoUFnHUAkQKVjH0/oCCYCz3bHiv
	 xSFITaJEYTSOZkNj+zoz7mHOEbRVm9cvpHPrAh29TdONWdsfO4CH0KRTVD6ipzMeUd9NB
	 E9fIvEX0LJVY4Fwl7DBi692QApANTp7VGR3nrUkq3H+dUzmqahjVMtWfHlIArijNuBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jiKu1cVxwe8wYykVYVwN1rmNzKLIy02Ve2EdN1+OhVY=;
	b=s42beBPn/HLGLI2qKi7Kdja9RZYiv8vfBTemK79UaOSw7PFKxECOatCewfrqvhYToNPn
	 R8ah48dwjOQh66oER5oyrUKZ891WS2y7NDwibitemslTDF4nn7jYza5GXJwDcLXj9zOlh
	 eiooJbOTAB87O2m6bVFd5hDZYW4e6MU49gl8sLwWtHUDwlke6/mkw1yzL5zhJWN6p1v4w
	 9b/V5cHc56gA8LQKsNX3uSSbjdN+k4I0XTIeFkq0UDapdHyWlr+Bof3sLUKhB9XVO71w0
	 WlUC6YXSDzsvS9bVCpPMMzi8ZWb+EuFkoXQrjEj5YKNs5eNep88I/KzclNco3Ji4nJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=UOtpmyDO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A2D606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12A2D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=UOtpmyDO
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-863eebd2ebdso299828a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:17:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797049067; cv=none;
        d=google.com; s=arc-20260327;
        b=JZeSW1yKOkpYm1KArhtCUv6MpLp0pvOZ3pV4sJpmcL5XAY03G5Ww/9jrMja7lO9GM9
         DRDcP6HQgdgPr/fIFZs8/0vOD/I2rgkJ2TcHbTBuQiqbii8EkxjzQpNQYGFH+B4uE0r8
         7pRc6+axmlDgTB/gd37UD67/f/c3RFQBm6icavwVaPvQHDrOFPUI+N9u0I93MSTx2VBX
         8dVOdKGRavpHCJJ1NH98+wfvDQAN+qsRhapTGlU8SHcxC8ZLXyVGI0JPy0352vQ8w9Pz
         45o2hJwj/VuOXoxGg886o8yfsN/5yGGmNaCSQW0qBeobbzctjVVwcFHmPwGIg99f1ype
         94tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jiKu1cVxwe8wYykVYVwN1rmNzKLIy02Ve2EdN1+OhVY=;
        fh=CGfzkXUILfRSv9UhEhZqYQT0lJhoYl+VXrbq+DtqFpU=;
        b=Lc8DgfJHaokCiougtoNP4+/Bq1cqH3C9O7h1W/2Phn/ULqsTQ1nKSHVXnx+rcskeip
         KbkvdgaO0oNMWvUDpgKFr0Oii4zdTIE2Zit2TFRuiMBrPonBRrbLmpgn/nojSLOVQ6lf
         S0QXidKXk+gSweEu4jQJYlxyJUpbn6kiLUDALCZ7mIdWgy9CVX2O+Gh//jMy8vfKlbPx
         DfBCoZKnhamkVPwb6dr2vP5C6Wy1btBonwiQSLh7Pp3TahfV0lgOh/92bGEnnEn8QnF3
         l+sLr9P4wE9gKI+hmsa3ah87ZQUcEEyk9/UVH/sc95g4EuhhfNxu1ez9495AvTZyOe2F
         pGvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797049067; x=1797653867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jiKu1cVxwe8wYykVYVwN1rmNzKLIy02Ve2EdN1+OhVY=;
        b=UOtpmyDOlvJTbQT14pnKMwTOHHx7Y0e19bEHh7sZef6BG5vQnfPQvmMCuQNs3GLu6n
         7lA4d5ajpSUA2V/oLJj/Tau1oGmp9iBLhdYBndsy6utV0H5eQFDvaieFXAjeIralRPlQ
         lA7aPO8l9rFozrXbXZ/6+VzjU3f9px+Cn/i0CUf7fzEJGYUH3NoI5sDXEGnkrI2534e8
         qlRUmBuSzIrEDEJcsGWcvrYZvDaf4f7VwvKplxDJsmR3c8UZVbO0KbYXGN7BJDLay/1m
         j/cVNWAffUiU0cnJ90hZbCg077uBxAmXtlT6ydIg2nVdFPF2QXF92/D/kOrb7fVQv9su
         +Zuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797049067; x=1797653867;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jiKu1cVxwe8wYykVYVwN1rmNzKLIy02Ve2EdN1+OhVY=;
        b=L7ZhhqbRTFLYJ1n5vAs2+QLMSx0KzamuGENGsSPNP4CuRcma6fOmvf6NlqKMAqgUQ1
         7HJUVGov0+VTXADcOvrR13KayUzaLQR/Uqw81UyKaAmlu/3GdIYMTglMmq6Vzzu9g6ea
         byTILiPMS19V+gjQtT1LHZIoLCNlTBm6NrYTA9fLPgRWEGS7rO617mDT1kC9JU0yuTm8
         IWGqFAtBb2oZ2cvR2z/nIP30ldElOq7nsJYGpnUYQqgnWTVGc/ooAOMp7gu0XLxhQ9nX
         snRqqw742WVyDQPidzB8aO/9zkn2SNbrn+B1nfQBo0C1Ds+kssb3y3TqMqtUeTti04z/
         uFXw==
X-Forwarded-Encrypted: i=1; AL+hErEVI+lqUJ8S4WbDh+64NiMugKTGhsJFm+UbcKKKSAwYYOm7tpDUteP8lBkZ03EXbaKOPUM9KYv5qa2L6Nc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6S9OVLTJUNm+3JnvWD/BK8BxA39GE0IjieFJ9zyKbNlRPWM2z
	350LEJlcoS/6Tql/ycmraW5PheMT/WMQbLV+B1Z2/asbR6/ptgvMOfMmDCB6STQlCmVcCSija98
	SMSG86HIIKXvxPXlnE/T79H0nWXBgbV8Zl6pPwKL9Jw==
X-Gm-Gg: AZFdTZd0+22LtaS6hZT6eHeHr0QncmIQVjJ8OcUBrOyyyiEoYSawR76W7mKMJkiZxP0
	V9K8TGQh4CZ5m7+o3ijYsyt6avCslJhCgbJgJBxU0GhCVX0Az9WquTnCOWVU/8bpzoO2L6t/K0P
	SINUdzvkheFnwV2/D4EF0PBPDgPA6ZZuJ5+oTYo/q5V7RGTOVT4kulN/6zmh/ZsXG988UuLG6Jn
	R91+gEDIBr8CbWiDiJgbAtMzdpjZXdEHMVfF3EBKRhsTrr2SRBnHswCUBM8bIOpv7i7nDg2bspV
	sPl1iUHkyr/X+B0QqR42AYyGIy3nq0VYFqF21QYLKkFVDMLhAcDArryDWBR1WSouaKKW5OegaD+
	O0F9ZSUkx44aaM9MC3oliNXyQaOM7yjjl01O3vw==
X-Received: by 2002:a05:687c:43c1:20b0:441:21b4:c9ee with SMTP id
 586e51a60fabf-4fda3caf41fmr1403658fac.1.1797049066918; Fri, 11 Dec 2026
 20:17:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-update-hw-nodes-arg-v2-1-e07646834b0c@kernel.org>
In-Reply-To: <20261210-update-hw-nodes-arg-v2-1-e07646834b0c@kernel.org>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Fri, 11 Dec 2026 20:17:36 -0800
X-Gm-Features: Aa3M54p2Z8M2XA_Hdrb4PsEoMn1q1h9RvnAdEc3swHKh9l8rh7QNjVsykrbVvLI
Message-ID: <CADUfDZo5kdDQUQj84LVF02+v+W0Otpwhbx3emOUD6b1yAxw96g@mail.gmail.com>
Subject: Re: [PATCH v2] block: change arg type of blk_mq_update_nr_hw_queues()
 to unsigned
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Bart Van Assche <bvanassche@acm.org>, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:22=E2=80=AFAM Andreas Hindborg <a.hindborg@kernel=
.org> wrote:
>
> The parameter nr_hw_queues of blk_mq_update_nr_hw_queues() is a signed
> integer, while the field nr_hw_queues of struct blk_mq_tag_set that it
> updates is unsigned. A negative number of hardware queues has no
> meaning.
>
> Change the type of the parameter to unsigned int to match the field.
> Cascade the change to the static functions
> __blk_mq_update_nr_hw_queues() and blk_mq_prealloc_tag_set_tags().
>
> This is a cleanup. It does not change behavior for any practical use
> case. The result is the same for all values up to INT_MAX, and a
> hardware queue count above that is not realistic.
>
> This change is motivated by upcoming changes additions to the Rust block
> layer API. Rust has no implicit conversion between integer types, so a Ru=
st
> wrapper for this function that handles the queue count as u32, the type o=
f
> the field, needs a cast or a range check when the parameter is signed. Wi=
th
> an unsigned parameter, the value is passed as is.
>
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
> ---
> Changes in v2:
> - Retitle the patch, it is a cleanup and not a fix (Jens).
> - Reword the commit message and drop the claim that the signed type is
>   wrong (Bart, Jens).
> - State that behavior does not change for practical use cases (Bart).
> - Describe the Rust motivation in the commit message (Jens).
> - Use unsigned int and %u in the fallback path of
>   __blk_mq_update_nr_hw_queues() as well.
> - Rebase on v7.4-rc2.
> - Link to v1: https://msgid.link/20260608-update-hw-nodes-arg-v1-1-19aba4=
40b32e@kernel.org
> ---
>  block/blk-mq.c         | 17 +++++++++--------
>  include/linux/blk-mq.h |  2 +-
>  2 files changed, 10 insertions(+), 9 deletions(-)
>
> diff --git a/block/blk-mq.c b/block/blk-mq.c
> index 5ae22d556540..65835caa2922 100644
> --- a/block/blk-mq.c
> +++ b/block/blk-mq.c
> @@ -4857,10 +4857,10 @@ static void blk_mq_update_queue_map(struct blk_mq=
_tag_set *set)
>
>  static struct blk_mq_tags **blk_mq_prealloc_tag_set_tags(
>                                 struct blk_mq_tag_set *set,
> -                               int new_nr_hw_queues)
> +                               unsigned int new_nr_hw_queues)
>  {
>         struct blk_mq_tags **new_tags;
> -       int i;
> +       unsigned int i;

Pre-existing, but looks like the while (--i >=3D set->nr_hw_queues) in
the out_unwind path could underflow and loop forever if
set->nr_hw_queues =3D=3D 0? while (i > set->nr_hw_queues) { --i; /* ... */
} would seem safer.

Regardless,
Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>

>
>         if (set->nr_hw_queues >=3D new_nr_hw_queues)
>                 return NULL;
> @@ -5171,12 +5171,12 @@ static int blk_mq_elv_switch_none(struct request_=
queue *q,
>  }
>
>  static void __blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
> -                                                       int nr_hw_queues)
> +                                        unsigned int nr_hw_queues)
>  {
>         struct request_queue *q;
> -       int prev_nr_hw_queues =3D set->nr_hw_queues;
> +       unsigned int prev_nr_hw_queues =3D set->nr_hw_queues;
>         unsigned int memflags;
> -       int i;
> +       unsigned int i;
>         struct xarray elv_tbl;
>         struct blk_mq_tags **new_tags;
>         bool queues_frozen =3D false;
> @@ -5232,9 +5232,9 @@ static void __blk_mq_update_nr_hw_queues(struct blk=
_mq_tag_set *set,
>                 __blk_mq_realloc_hw_ctxs(set, q);
>
>                 if (q->nr_hw_queues !=3D set->nr_hw_queues) {
> -                       int i =3D prev_nr_hw_queues;
> +                       unsigned int i =3D prev_nr_hw_queues;
>
> -                       pr_warn("Increasing nr_hw_queues to %d fails, fal=
lback to %d\n",
> +                       pr_warn("Increasing nr_hw_queues to %u fails, fal=
lback to %u\n",
>                                         nr_hw_queues, prev_nr_hw_queues);
>                         for (; i < set->nr_hw_queues; i++)
>                                 __blk_mq_free_map_and_rqs(set, i);
> @@ -5274,7 +5274,8 @@ static void __blk_mq_update_nr_hw_queues(struct blk=
_mq_tag_set *set,
>                 __blk_mq_free_map_and_rqs(set, i);
>  }
>
> -void blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set, int nr_hw_qu=
eues)
> +void blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
> +                               unsigned int nr_hw_queues)
>  {
>         down_write(&set->update_nr_hwq_lock);
>         mutex_lock(&set->tag_list_lock);
> diff --git a/include/linux/blk-mq.h b/include/linux/blk-mq.h
> index 1a2f8d48adc4..57b113e9da43 100644
> --- a/include/linux/blk-mq.h
> +++ b/include/linux/blk-mq.h
> @@ -977,7 +977,7 @@ unsigned int blk_mq_num_online_queues(unsigned int ma=
x_queues);
>  void blk_mq_map_queues(struct blk_mq_queue_map *qmap);
>  void blk_mq_map_hw_queues(struct blk_mq_queue_map *qmap,
>                           struct device *dev, unsigned int offset);
> -void blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set, int nr_hw_qu=
eues);
> +void blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set, unsigned int=
 nr_hw_queues);
>
>  void blk_mq_quiesce_queue_nowait(struct request_queue *q);
>
>
> ---
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> change-id: 20260608-update-hw-nodes-arg-940ecec0380a
>
> Best regards,
> --
> Andreas Hindborg <a.hindborg@kernel.org>
>
>
>
