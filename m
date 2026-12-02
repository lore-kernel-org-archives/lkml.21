Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796199384;
	b=unE0I2PlOp9wOM6lOJg0zB2ec2bNlNk1+cIchARq/C0RvCJnue6wjzOYp5gC6XK0PZBO
	 oGKTlyEW2q9vJZqsCLP1krtZhTRykUFtBqBBvCUv5YRUpJv1lN9mRYK62ZdW2XdCvt3pK
	 KxB187jUR3I8434SlT/oD8UQ5zjx0i+ZAeIJ2dCJeJ7U3QfjmBhjQrSLSDyyIFDkheq3l
	 mmMsuphDbG+nzQp3jsZk3LYOt9RKqfXdA/j3zFOVXLPaKFEDC4bfQoqjLt2CICRNoiheU
	 Kd4q4juOcKlIKzLncD2mSMnsF8A4olzuteWFdIuL9Dxf4n1NzimWg0vUkaeVM7yQPAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199384;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
	b=ESYxgPxywRyosgy4UvDx9VH2GyMr2/8KXm++LGZTfQ0dkeci1gYJsFbsALLONehDfEyY
	 ZtA3w+k6RWJHzlzmmy1DU8IeFiHR6NtgTT9cA8PWsHhQwTO5QaDSkCcVQbvylZmW4jxs2
	 uUsbmZcJQfdEIEvDRyiQBw4rfSuh3QVw1mtLKGljNEu6mhYZY5Mb3Pm5SzSR4kett7OUs
	 qkcMGtefdFbhhds5LCrErPiqZWOqKcLnsF0b2nJQsDeQxav9ybcSxHDpQK33GZYwsfOqK
	 ZFasmqF8VrczlhaDbcpbtcWMQzukkpDCEjpyRSabwDTxWHbPFdlFtGuHFeVZ0nmwhfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bXFTdsgs;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=e1mbb+CE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF0B9606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF0B9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bXFTdsgs;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=e1mbb+CE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796199383;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
	b=bXFTdsgswJF4NmYzHV4IQXTLV9W96mAhder+NYHt9Kj5defkuwNyOwHz6L4ScxlzEf6DOO
	eA0KuHYhR2xtadKYG4Yu36MuX1kGVTyPPMZ2GG0DctYGRYLYoJifmoBGMGzqV3aUKQBrKW
	IUnYgdjwuByzHxR14Ycl5CoEzj3m+hk=
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com
 [209.85.128.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-352-Ng-W66MUP52Vi75kOibvVw-1; Wed, 2 Dec 2026 08:16:21 +0000
X-MC-Unique: Ng-W66MUP52Vi75kOibvVw-1
X-Mimecast-MFC-AGG-ID: Ng-W66MUP52Vi75kOibvVw_1796199380
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b0e878f574so197645367b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:16:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796199380; cv=none;
        d=google.com; s=arc-20260327;
        b=Z3XEhfS80FayGyygIwOenJ9fyY+/Kw0rzGNFyYFG5mqhL35tPTlCLttzprTXgRpelU
         BN3T71/ZhSosHFyeJXLu69y4DakriALhA5Zd/bl+Iq9lmLZMQ2Fzw7H0En68X9C8+gO2
         2f1V8mZ3qWzIFmOoKAgrk+9WylcfZq/qYtHdGE8PfpkJEUWScQOpFOfySNwyIv1cnYzt
         CtJdnMKdHmD5RLfqtYQsLOy8qdAnbrZaSofS9N82hk9OZusNK3FAzmk7ZZH57+FAJBnp
         LdCJ20H+UQkmXg0hzqhmUxc60po5A7TvejE4PIt/f6uESltmXUAOXhX6Mx/jq2ErmVST
         ODpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
        fh=gQ082sWGxSRlTYxLKIkJnRtb/cmGBASLouHz6K4dCvU=;
        b=H9Lje8fx6zgED9zAvALvaZuXdxYQVVzkiq11qMG5HZEBJp7BH0sgaryp9lpPQ5BfAn
         3C5RxuPesEtnoICTfJu8JFjpcFRlTBhGV+TSIwlIESWv8mthrF/aNUTIzc9UBan7AKuc
         uIEKp+oYz3TQ57kRMFLJ5VmBfjO6QWtaa/MP0fYwnHjbHlcUBQvFYTrTOOits2b6NwV+
         xiAHAsok2d7gjJhO9EsftfEmk8pyznFRujCZyegcCjQCdlFFLj0rvGTjshBaaj0KOySy
         4wzzLrvvh8rOQHdP2pSuP7TCe6sDr583FQxMli1o1bmmcOfGID1n3nUP0s2HYz4x9Z9a
         eCQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796199380; x=1796804180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
        b=e1mbb+CE7iL2cJibHpekL5p6JhFEyjO/yuzZs2R3spKbRBAUBXO888XMk+/rC9RRmw
         U0tK1k7h3o/qCRxlELQVQh+eOHXaK6qQ+jPhCWrv7a564T4+Rsbbi/L+DjWseqkTO910
         n6ehPzl7aRTBQfiJJQFM2dj98CEZFUJkWA0UryQi4qlxV8PsV5WLNNFTPcMkZNkEQar9
         kGJsblD6UD0ZJz6LsJepyXfbyWD4AijULefZCBq9KKdCtut77NqtoaVrQZNQqcuFkgVu
         HUrxLAHxfwwqGuIVqocqIFTsqRvHoL2R6LPvvfam6w9s7yEa4QFppuj81//dK5K6aKgu
         Tgzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199380; x=1796804180;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
        b=rTikAnv0hk2bNoHTq2sG0aJTOK6WOJMr3iAwSRdh843mHoy7Ebn4/lToCQNduV+btj
         hn9YyQnrcAYUS7GBRdSSgXMNWj4MgeOrrQITzZsBkAqBe5mgCotVLUAhauRvd4zHlW/+
         jrADjTT/DGdhim3cd+ceOVyVAkDyEoVamfy7XVJToSTrQv5T6f+kzsKoVzyF5tb0B91N
         D1/pn0+WzZdGZFM1pDPpYBDKVq4XFfNeAXx63AlutJ1E60QoTNQuRMcZXyL5FTU94Wqs
         U+o1c+N80hpgFMNbHURTV4H2T9Q2GqrQN99t8NBJ8nrYt04cmEIpd9sXKpWuzFW3Sk3F
         TtpQ==
X-Gm-Message-State: APuU4Z+oHZaT80gPsv2b5ONUrak/SFIV06khMedlrcuoB0k51daqt43+
	2GBtGy8Kah2QudxVNqunR9BcmAHIcIsySm1YSb8XMVfCLLLpSwNXcV9x2M54vRFP5jX7Uzpp+PR
	hdwJ4Spn5jCSuHMDFrKSovL0fP0E/9KAL+kcAyJC0/9gfbwuckMNc0z8K4P9rV9Q04h+hR5Owa/
	UF4C0IHmRdWbnCiW7iYeWcE7MjyysCIYtoydWjC5Jo
X-Gm-Gg: AZFdTZeTQcqoMxBeolmU1QU8dhAnrzEgLwAwAPHmzed27ArMp7NdEeOjsxlzj4CQf4g
	mt/GOtOKS9akcFgZsWDMwro3fqziLWwkmBq0jBZXJGKa09RrQRInoJNOZP2AnJ4BKJEnEjINMHn
	7QXQJML+Scq0Yp2cKQLdljY+QL3mrb102q+bJnSZr5EpyV62NDbzii3/+R1R6Kjf/IzzkmZ7HuD
	3VEJAhFNjow6mk1T0P2MV3dqiZ4170DptH7d4QapR0CS852QTCYjhj9wLk=
X-Received: by 2002:a05:690e:d5a:b0:67d:bcde:a161 with SMTP id 956f58d0204a3-67df4407a4fmr12279895d50.16.1796199380369;
        Wed, 02 Dec 2026 00:16:20 -0800 (PST)
X-Received: by 2002:a05:690e:d5a:b0:67d:bcde:a161 with SMTP id
 956f58d0204a3-67df4407a4fmr12279882d50.16.1796199379745; Wed, 02 Dec 2026
 00:16:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <66327153423e98bd10778bac1f29c26ba633e02a.1796163071.git.mst@redhat.com>
In-Reply-To: <66327153423e98bd10778bac1f29c26ba633e02a.1796163071.git.mst@redhat.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Wed, 2 Dec 2026 09:15:43 +0100
X-Gm-Features: Aa3M54odycDvkOWTZ7RJ_Fntoov0bkonKFVNZdjFCEsvn5GiqpDNAhiAUaA2-TM
Message-ID: <CAJaqyWd2ZaZAie1-=-CFc0_L2LTehKvgV=cMA3cq9KiJ9qxxsQ@mail.gmail.com>
Subject: Re: [PATCH] vhost: reject used ring batches larger than the ring
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Seohyeon Maeng <bioloidgp@gmail.com>, minki@morningstarsec.dev, YanXin Li <fadouse@pm.me>, 
	Jason Wang <jasowangio@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Linfeng Sun <linfeng.sun.dev@gmail.com>, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 11:19=E2=80=AFPM Michael S. Tsirkin <mst@redhat.com>=
 wrote:
>
> A compliant driver never has more than vq->num buffers in flight at
> once, so a batch accumulated before used->idx advances never exceeds
> vq->num.
>
> Reject used count > vq->num in
> vhost_add_used_n()/vhost_add_used_n_in_order().
>
> Cc: stable@vger.kernel.org
> Reported-by: Seohyeon Maeng <bioloidgp@gmail.com>
> Reported-by: minki@morningstarsec.dev
> Reported-by: YanXin Li <fadouse@pm.me>
> Fixes: e2b3b35eb989 ("vhost_net: batch used ring update in rx")
> Fixes: 4afb52c2af44 ("vhost_net: batch update used ring for datacopy TX")
> Fixes: bfcde6b64769 ("vhost: fix dirty logging for in-order used ring ent=
ries")
> Cc: Jason Wang <jasowangio@gmail.com>
> Cc: Eugenio P=C3=A9rez <eperezma@redhat.com>
> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
> ---
>  drivers/vhost/vhost.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index d1831f4e09981..a00151932e4e5 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c
> @@ -3181,6 +3181,7 @@ static int vhost_add_used_n_in_order(struct vhost_v=
irtqueue *vq,
>  {
>         vring_used_elem_t __user *used;
>         u16 old, new =3D vq->last_used_idx;
> +       unsigned int total =3D 0;
>         int start, i;
>
>         if (!nheads)
> @@ -3189,6 +3190,12 @@ static int vhost_add_used_n_in_order(struct vhost_=
virtqueue *vq,
>         start =3D vq->last_used_idx & (vq->num - 1);
>
>         for (i =3D 0; i < count; i++) {
> +               total +=3D nheads[i];
> +               if (unlikely(total > vq->num)) {
> +                       vq_err(vq, "Added %u > %u used heads\n",
> +                              total, vq->num);
> +                       return -EINVAL;
> +               }

Putting the check here returns -EINVAL, but some buffers have
effectively been sent if the for loop ran any iterations. But the
caller cannot know how many buffers have been sent. Perhaps the check
should occur before the for loop, ensuring an all-or-nothing
operation?

The caller is already broken if it performs this operation so this is
a little nitpick, but recovery is easier that way.


>                 if (vhost_put_used(vq, &heads[i], start, 1)) {
>                         vq_err(vq, "Failed to write used");
>                         return -EFAULT;
> @@ -3245,6 +3252,11 @@ int vhost_add_used_n(struct vhost_virtqueue *vq, s=
truct vring_used_elem *heads,
>         bool in_order =3D vhost_has_feature(vq, VIRTIO_F_IN_ORDER);
>         int r;
>
> +       if (unlikely(count > vq->num)) {
> +               vq_err(vq, "Added %u > %u used entries\n", count, vq->num=
);
> +               return -EINVAL;
> +       }
> +
>         if (!in_order || !nheads)
>                 r =3D vhost_add_used_n_ooo(vq, heads, count);
>         else
> --
> MST
>
