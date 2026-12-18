Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797583951;
	b=BE19GsBP3PdJyG9uA9VcmeDK+SMBHkzf8TL1vnuvNzUixajBN226ERC2a2U7clrZdlqz
	 +jS5rYt76M174ztX0Idq/sf2CZAScdOH+BNgJoAXwgvKfti/TrDmUuVfvpiSHm48ODngj
	 uskBeySJjFQ8L8ZOQ3zAXp83mw8r45j0yRX38N5a8BHldpKva0WhXJyFKPHdFCXgHo5nb
	 n3wTD1vG5ignNRmYYyQfY5MaI1o7sXeS0cEEKpafRbPYuVhrCoZcuuYX5D1m6A57HfCrl
	 jGgFI0fZfEeMIs2SnJmfKjHqFCgtcwqmJfmdwlK212OfkdM9o/nMFECouWUAGcpoYhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583951;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=bu0TPQqQS1X7P79Li8xwOA1cYhP7MvpVotNl0qyvQrA=;
	b=totW8HWn8Gk+bue+Yctab7QDiIkTCh5t3MqvFJHhwHjOfIAKH0H2R81WzaeJaz8vHloq
	 LLTigOKMP8Xw9nzfjTiayBgkRYl313qG0gFb7UH8ja822hH6hdCudVcCZj+n0R3GZFZ00
	 YTz1ZBPHnInVEE1N2A8MwWr2Sfn7bY7O5J+tzWRsffQJt0dBlw5aOY6A5MEC8+Jg8+7A0
	 x6YOX/gmFUYzlqLGzhEGLN2mu2Hecq+CMAnDdDZvO8hRg4d64W0JEi1N7Baa1IsYqvV2T
	 Ma/oa5C5v+5t5WeNfA+xnrwhA5bEV4DgrRfQ8ZFelpdLhxaMemeA4uVt99tMmR3A8jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z144YgYE;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B7L8aSZk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D76606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D76606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z144YgYE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B7L8aSZk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797583949;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bu0TPQqQS1X7P79Li8xwOA1cYhP7MvpVotNl0qyvQrA=;
	b=Z144YgYER07cHhpP6upfWAv45AB7KGMTTZpkqoXtou7o5/Q+BRCDyxiXV0LRxbZ+qJPSPX
	7DnFLZgd1OXPtsEnXAn8srJ7ZTev54tSVJjvKfY7k/k5ZdAQOI8xVhO/tDok37W1U65E4n
	nZISb5G5ZTS0KPhKtXVP6Ha2CtmreXg=
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com
 [74.125.224.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-503-GSa3Da-qNdyVbtOtp2WNmA-1; Fri, 18 Dec 2026 08:52:27 +0000
X-MC-Unique: GSa3Da-qNdyVbtOtp2WNmA-1
X-Mimecast-MFC-AGG-ID: GSa3Da-qNdyVbtOtp2WNmA_1797583947
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-680b486ec1eso2614991d50.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:52:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797583947; cv=none;
        d=google.com; s=arc-20260327;
        b=fDyufJFuH1i8QmKgVrzHikzvUTktRWMbhfeWNDcFciEzaifgcEinRp4KMAf1u3bthM
         0lNDD4+DWA/LRHoK8KkcMdZbPqhd2khStnzA3NxmPcLWgr3Ry72EX5fvmhpc1aUIChuT
         RZHUfH0EcP5DwvIC9Sb0Sks7VBDVZ4I9Zm4wnSnFUc0fgz3gvuNIQlq5QZnzWxzddGqr
         g/SboHygR2ekAty5qZJLPmnI1xscFE1wLBgFHBw3JvWTFzdBSfO0DfJFNyk+k9pO1vw5
         07hbsDG2XiH6uJgvcvfN8Ufi9OWYK2mgnIPUH2VOiZjbaEBlvcVon4mGbbq3mo2UUXiJ
         dWKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bu0TPQqQS1X7P79Li8xwOA1cYhP7MvpVotNl0qyvQrA=;
        fh=yVFiI4MneV6lMyIeonmz+TeDZtz2ydmRDZDfQPEYnBU=;
        b=PsmqfSeoaBzQ72rD0Df9+/MNEP076S0UEfLuCDYwjjXCEFGXeML9xNSee3ZvttxRgb
         0RbeHaakow7a5VaijwAgWFttsVwR9DYrHSMMrJ6Wp6usIIbolapJKnwD17mE6lG5RtWf
         vlx/3ed1T7EooPo7dEjmXAHHDSypi55mfjhqb1fRvzkophLZrWZkQ+1WHcp4iUQ5ISjS
         v6rwj09lstq6ovt7XLkV+Gm/mPMHCiB3Gz1Z7raSzjJPtZdVO9K3+KxzocIbI9pZUDZY
         uVsC/R9M62Guky2CzeU0NZObx9sHtFrkV9MFwkGr3rWQobhmEq56k8n9GLSb8pwpaUxc
         qmCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797583947; x=1798188747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bu0TPQqQS1X7P79Li8xwOA1cYhP7MvpVotNl0qyvQrA=;
        b=B7L8aSZk3Gy47dEltJktfdTaKHjtyBc2jeIy6li5EG+fpz3BEDI6ZLI/dhhCLQczwf
         KBB5elJY5DNF99n3BJXODkU0NEfPzFypfne2lFffuZfoCu6heB/SJfQSY3a7ZIv8BRiz
         /lsIRGxweRwlpqa05IjvY0aqaNExMHicN5daZ4bGgyCQ1dD9+P4AG7oGTCOdXX+fLfZH
         GKxs0f9crolv56FDd40rSoys/NO6LaKNN3TrMT1LC2IAFh6KW24g8iy04zYvEUKTkjwy
         HAUAwx5S4VmE4rLj46+NOvLfd4UffGBGKJ+0G16XeX0X6l1WRkEg2B6iJmjmCwThwvyw
         hQOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583947; x=1798188747;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bu0TPQqQS1X7P79Li8xwOA1cYhP7MvpVotNl0qyvQrA=;
        b=YT7rVjzkqBSoypCA2V+LTB93kMq2HwkVV6VZ0PiI449npVJZqv2juhL4APbePwpCvG
         ucOilQ019mWTkTfV7eQe57e4PQIDq/ZNGJ4ZxrwuyH+2WgAaLzB/y0A3ra6Vm9ouNn38
         GiJnE74WuIFXPHgRaFIiq2Xs3MnIGEM6YfwFsnDARwOZ+pktSzzwejrgYcGevPiLyFEN
         U+rzocIWs0DLxm71DC4TwsDHOOaX5Gq9B4nDSlN94nXrTb7czbCgzG8T8dOdXdXu9ZFO
         KKKwN/3HLKRBKQR95WDO1CeD89fxFuc+SIixr1/irrqVlHKQskCG5dSk3Zgn9pNZu3F7
         ckxQ==
X-Forwarded-Encrypted: i=1; AL+hErHZnc4HJ36vVULyQYi/9jzVqVryXIMDiS8+TUOJoOMS+jBxax2RvkQtt1zkh+jMf/Af/bZgc+qLt64LEgo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFh13M7mWe84VNxb8G+Vnz5LL8M00d7L6Owsrwvp0OClAXMsdsp
	DAJns0hnN8QDLIecO5LGxzHYIBxwE139myrU9OFSPsEpZVq6n+Ct+WUfXp2htSd5pGVmCRxYsk3
	KiOn0copp7DdjpsmBp2aERz7FUPwVYx4R4ceFm+mksRqq79cpch1zaqAtVXS18H9aE65VLOtvWB
	Dif+UdMySBvo8Ytqfs9ti2ncnzApGe4KMP0phYpF3r
X-Gm-Gg: AZFdTZd8nkuPItQ1X427ZhSgHv8Lj0pq8XFeHnUHE32O/LQcBnWLBmpxbRgMAwZ3yTt
	L3+4XAPF6w/YFl1vUU5g385azzic3a3wc7/b/JPvkkNM2HWaGVsOmO3O1NY3g0OGc2bd2zthWKH
	ifj4tqlPcminG/UfJaeEkUO57Zn5CTzhv54DAj9TmgIlygoRZv1wTAm7xZm+eeFB0ly1KYKVGRr
	JGaJ2VuEgWqtvFNPGCrDefZicb3DF+gR4jyu6WIWR8k0vLsT8kIwUvXcF5pNqdrDf6zPQ==
X-Received: by 2002:a05:690e:1301:b0:67d:c638:4a0e with SMTP id 956f58d0204a3-680bd377798mr2300385d50.2.1797583946618;
        Fri, 18 Dec 2026 00:52:26 -0800 (PST)
X-Received: by 2002:a05:690e:1301:b0:67d:c638:4a0e with SMTP id
 956f58d0204a3-680bd377798mr2300374d50.2.1797583946221; Fri, 18 Dec 2026
 00:52:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211142519.94248-1-bugs@stellman-greene.com>
In-Reply-To: <20261211142519.94248-1-bugs@stellman-greene.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Fri, 18 Dec 2026 09:51:49 +0100
X-Gm-Features: Aa3M54pZGOzXxi7pZyUlFtaS9Udc7Aoc8N1U7i49EpqQKc4AKwqK-VflVQaVYlQ
Message-ID: <CAJaqyWfSGLeL-8Ny=zk4SQeWdugjWSAt+jnCF0QTtLeLKQkghA@mail.gmail.com>
Subject: Re: [PATCH] vhost: log all IOTLB segments of used-ring writes
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 3:25=E2=80=AFPM Andrew Stellman
<bugs@stellman-greene.com> wrote:
>
> From: Andrew Stellman <astellman@stellman-greene.com>
>
> With a device IOTLB, log_used() stores the segment count from
> translate_desc() in ret and then reuses ret for each log_write_hva()
> result. The first successful call sets ret to 0 and ends the loop, so
> when dirty logging is on and a used-ring write spans more than one
> device-IOTLB mapping, only the first segment is marked in the dirty log.
>
> Keep the segment count in a separate variable.
>
> The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
> Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
> OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; both were reviewed by me.
>
> Fixes: cc5e71075947 ("vhost: log dirty page correctly")

Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!

> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Tested on mainline b3b75d4f18c4 (after 7.4-rc6) in arm64 QEMU with
> KASAN: with dirty logging on and a used-ring write split across two
> IOTLB mappings, the second page was written but its dirty bit stayed
> clear before the change and was set after it.
>
> A reproducer is available on request.
>

Can it be added to the vhost tests?

>  drivers/vhost/vhost.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index 241a2e2a6e24..2fa4e8a46a41 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c
> @@ -2625,17 +2625,17 @@ static int log_write_hva(struct vhost_virtqueue *=
vq, u64 hva, u64 len)
>  static int log_used(struct vhost_virtqueue *vq, u64 used_offset, u64 len=
)
>  {
>         struct iovec *iov =3D vq->log_iov;
> -       int i, ret;
> +       int i, n, ret;
>
>         if (!vq->iotlb)
>                 return log_write(vq->log_base, vq->log_addr + used_offset=
, len);
>
> -       ret =3D translate_desc(vq, (uintptr_t)vq->used + used_offset,
> -                            len, iov, 64, VHOST_ACCESS_WO);
> -       if (ret < 0)
> -               return ret;
> +       n =3D translate_desc(vq, (uintptr_t)vq->used + used_offset,
> +                          len, iov, 64, VHOST_ACCESS_WO);
> +       if (n < 0)
> +               return n;
>
> -       for (i =3D 0; i < ret; i++) {
> +       for (i =3D 0; i < n; i++) {
>                 ret =3D log_write_hva(vq, (uintptr_t)iov[i].iov_base,
>                                     iov[i].iov_len);
>                 if (ret)
> --
> 2.53.0
>
>
