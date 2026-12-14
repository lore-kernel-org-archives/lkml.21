Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797234281;
	b=FWz1tLtxzccA2QohgqdchynIA8YvaghZWf0PtwXCRIY00POe7RhA7GgOOQn9nkPnAO1k
	 t/gJAUReLREhm09kc7Tc8oOACcgtvD40xkm7PsD/BnW3Z6O51IUOEPZg2wy9bLstjdjsc
	 qMZ2jCK6eMcPmLtMaLbf+53iELVNKnAcZpC5jujoRqcuQ0UnA0Mra+ykxT7jfHW9vtsNR
	 Phat2FZcQ1uvZ720RwfIPSZaD66MpkCkveLlGHEHx04XipedmJCqclQqCRtS37I82PcEC
	 UqpYRr8/5+55WdlvpAvJ3/zirUFHkAmNDR53Qc0vG7kvZtO7FaI+j8lw2qMpw6jslcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234281;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=qx/7Tm/F7lzR/AhowmxLzIxKAcI9tZK2IgPG2irQHdg=;
	b=eRxwskAcWnx5aoUj1jznC1C3n3xtqrORY7kwQBIXsjj5hqtUiclYNiFR5HID0JGAkS9u
	 iSbUGxxaXNTVidV4o1WhgaTX3CRa8eYGZXqWGAjVfbXjGaGYBE+Mxcg3puulVln/DwB8s
	 b2g6Q+O0lgMZRsTZkaomQOfulBPDWF369rL2sEOlfLII5aeD+bhDU7kYtJroSwfjpRXOm
	 +loY3eRjPnys0GXj0UhTAYrcUUjj02FXlqZsQ3MHGNSarOKZk9y6VJM9096jpZKQ51s/r
	 qi89Gy13pAxOyL++Bktvg1B9ZQaklGqylkhi4VSQ0mRUBybgyggn9vAp8K//XO8lSlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IB9JEDrU;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DSn0Rort;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC40606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC40606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IB9JEDrU;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DSn0Rort
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797234278;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qx/7Tm/F7lzR/AhowmxLzIxKAcI9tZK2IgPG2irQHdg=;
	b=IB9JEDrUR4qNxzT/26FVNfaKz2/Mx8b/wNfpuKOjM9HqAJVYNrdb0ToMWt7dayQEa/Qak+
	eWBn8dZNFh4s3eNkloBS6wR9fOwzWUTOJvKiW6/A5O0preAnioC24RnGdZvTAxxiziFrfC
	87gkX8U3q+gKj9EO+20pnlDMWgWCOhk=
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-65-iZ52UdPSP3Oj8FDKu3Q1Mg-1; Mon, 14 Dec 2026 07:44:36 +0000
X-MC-Unique: iZ52UdPSP3Oj8FDKu3Q1Mg-1
X-Mimecast-MFC-AGG-ID: iZ52UdPSP3Oj8FDKu3Q1Mg_1797234276
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b4bb8bf464so45966917b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:44:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797234276; cv=none;
        d=google.com; s=arc-20260327;
        b=Reiku5/e/ECJ12T7qAfQGF02oM5e720UQvT0HOKF2ZsxUzLuUP/qo3X3Jp/3OBKYTV
         1XK13Vd1Oc28d0xzWvLECoZ+Ma8TTUac+hlzvYDZ0X+QEmlu8WK/WXCdVuzkEewB/3b6
         F0inoI+wt3MqW6+n3S0cJDBWt6eV2jWTC1bApfcbc2QRqzEo5AG+lKfnqhh2lpEgcOJD
         HDLPqZn+Ayu/6q6Hc9Qw9D3/kRy9rkRKmXfVuYNmK/ekxIuszt1jD7E6c+4uLbifPz75
         Qcuz5zKYpFJrt5urAzxxR+vXfmouspNU1i2KLjhZdTsQCWlB2c7/nUrGLL9XXlHZ3FxD
         ZZfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qx/7Tm/F7lzR/AhowmxLzIxKAcI9tZK2IgPG2irQHdg=;
        fh=lwxu5C7lcZYuutLtzxb4hJKfdJuslcdP5zcmlQRVyKg=;
        b=pezOoWqrT1dEx+Ofx0hMKIPE8CK0ckXL1jP+CE9dG1Zu54/ofNbrROqBMO8ochTAtU
         Ng04EPHc+ZuM3OJ9N+b8rE4rGvH4uuxLQFwoeD85w61LmE0oVVr9gVF4qi/oAgbKdWUE
         iHiJ1K/acW6J5VxAkkWODERecygsAUIgGDMdELuRuJHsgOJxdPIJvhwbpTbEX/L2Zr4c
         1uYrgqgy3DIoL6PMFu0qVvZiQ4DfNCHDjtS4xsSb4VVwCB+CtF+aLvhiPCDN+KEdTUJ1
         rAXltmShKU2AvtsRXDs+oJqIzOOjp1z+lKQ1FgoZyCVna2Fv0V8ZQdkpOgiU4AkfHuRa
         A1+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797234276; x=1797839076; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qx/7Tm/F7lzR/AhowmxLzIxKAcI9tZK2IgPG2irQHdg=;
        b=DSn0Rortk2Of/ceDdNDFvyJ3GvCjcMXVnPRuGxwkVPdzVfVpvXYKCxqPNlCKQDJmiL
         /+HTUC2s5AttpWEoweeYKrbrU/uP0nzy8ZDtpaneEfNaXJW9eyL6Z68HUO5M8xLH4y3s
         BlfNrFOn3EnP7xZmaJtNsed3TktKL1U3CwrA9hlT7iPUd7yqSoti2eiR00B8F+3DMqef
         nL5N0rnt0gtSpllmvmKQQiP2entoOIOp54dYUJ58rvQX6oEcYpSFo4llhxnCJCx84PXj
         Dfgr5u4QCMZ4oXfZwvAzfPE+WLrNqRtfFd0gtJzE3dIUu24yTGq5Cd3DkTIh1tV56yLf
         +kdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234276; x=1797839076;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qx/7Tm/F7lzR/AhowmxLzIxKAcI9tZK2IgPG2irQHdg=;
        b=BZeENqtbD24UA9ljoO6YlBDWeAZMezmAPaLpvWc3fnHFkiguzGHHr1heuCs2Yl8uHI
         2MjeZctzJDdAw+Te4wzJ1L0MYSIaT+f5zGfxPqA1q2CDcR8tVcaCqNXlM0Ognm2vYHkR
         2ToI8Kai5zSSE4LGCaoPwxqjli3mnDs8jzWNnOhZgZoMShsepLgUnJQ3e2SjKdy7AFwg
         ifHITufIKkcggf6bUpxo2rf+lm6OHCBgbm05hp5QgCn9kaenwOTYMJBYXSa0WW7bPBG2
         mAffwuMqnQQTnZECHn7OEiFyi6jgxyvB4WyhK2LFUJKXRJcUJppkY9nxGa5D+XYBP1/R
         9bbg==
X-Forwarded-Encrypted: i=1; AL+hErGbWmG84MmscSVKYHT3xe12Ac/IWVXhHgY6ddWqs6FNE4AnAGgBAmYbJHhFj6OiRnEJOzK4BXLMm1ikzpg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkkDMZ+c1peNqv8RraoL2MsBvnGz9AGqwT+q1sxcIo9m02HuDF
	zCTpbo8R0/3j3D9zPHOr4xoxfiwdobgi+48b+cNlm/sXglg/kXnSH9y2pebaIMn9njfMhEnOaQQ
	aQRbRRkdn4w/iATafNu4exCBhorxOHzYdXxDIaUMqJ+bpoitXvFKS1G7ESt7n4DNDUWSfw88osr
	XiD0r+ZSOiF9n7Ogtiy6dKRjwC0EjrSQxc9fYS2fsh8eOKHK98mRc=
X-Gm-Gg: AZFdTZdVUDWbjKMxDe/NiqoOweTKOBKveFHUEoZz9TkZOSWycPaF2G4HqM+rd5n0bDr
	9Zd8IJuRnxQgeyOmHTLm2GN/fxDjyHA+XajLeqJ4g1PBbkDjy63WVsVyp41rv4FijtOzjnUCUCo
	6MFfGe244jwvqsLH+JrLDEP9SLCcCaCmF+WKNTOZ2V8Ogr9dUNutxqe2GK1cesjOUIgGJcYI51h
	QEC1UwJGvtQ2JHD5Iw+ag6F/lLt3WB1hAkSrc2p40Pkqq3pWBduad+tYYQ=
X-Received: by 2002:a05:690c:3481:b0:8b5:5e99:b04f with SMTP id 00721157ae682-8b7775d3634mr22172657b3.37.1797234276243;
        Sun, 13 Dec 2026 23:44:36 -0800 (PST)
X-Received: by 2002:a05:690c:3481:b0:8b5:5e99:b04f with SMTP id
 00721157ae682-8b7775d3634mr22172507b3.37.1797234275750; Sun, 13 Dec 2026
 23:44:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <DM5PR20MB213465BE22E7311A0E6F8305D2512@DM5PR20MB2134.namprd20.prod.outlook.com>
In-Reply-To: <DM5PR20MB213465BE22E7311A0E6F8305D2512@DM5PR20MB2134.namprd20.prod.outlook.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Mon, 14 Dec 2026 08:43:59 +0100
X-Gm-Features: Aa3M54oDeSWORePw8dCcKo8IOMYaT6nKEWYXRSG51dca1_sQ581GeDPqhkdV-Is
Message-ID: <CAJaqyWePjhbO7ASSyjXWEGbdKWCfO+cKzbbSvaDVR=KYcv3OGA@mail.gmail.com>
Subject: Re: [PATCH] vhost-vdpa: check DRIVER_OK before mutating vq state
To: lite luna <NicoleBarnes6102@outlook.com>
Cc: "mst@redhat.com" <mst@redhat.com>, "jasowangio@gmail.com" <jasowangio@gmail.com>, 
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>, 
	"virtualization@lists.linux.dev" <virtualization@lists.linux.dev>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 5:41=E2=80=AFAM lite luna <NicoleBarnes6102@outlook=
.com> wrote:
>
> From: luna lite <nicolebarnes6102@outlook.com>
>
> vhost_vdpa_vring_ioctl() calls vhost_vring_ioctl() before checking
> whether VIRTIO_CONFIG_S_DRIVER_OK is set and v->suspended is false for
> VHOST_SET_VRING_ADDR and VHOST_SET_VRING_BASE.
>
> For VHOST_SET_VRING_ADDR, vhost_vring_ioctl() overwrites vq->desc,
> vq->avail, vq->used, vq->log_used, and vq->log_addr. It also resets
> the IOTLB metadata cache. For VHOST_SET_VRING_BASE, vhost_vring_ioctl()
> updates vq->last_avail_idx, vq->next_avail_head, and vq->avail_idx,
> along with vq->last_used_idx on packed rings. Returning -EINVAL
> afterward leaves vhost_virtqueue out of sync with the vDPA device.
>
> Check VIRTIO_CONFIG_S_DRIVER_OK and !v->suspended before calling
> vhost_vring_ioctl() so both ioctls fail with -EINVAL without changing
> vhost_virtqueue state. Remove the duplicate post-call checks.
>
> Assisted by Antigravity and Gemini for analysis and QEMU KASAN testing.
>
> Fixes: a09483c4065f ("vdpa: Block vq property changes in DRIVER_OK")
> Signed-off-by: luna lite <nicolebarnes6102@outlook.com>

Good catch!

Reviewed-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!

> ---
> Tested on RISC-V QEMU with KASAN and lockdep enabled using vdpasim_net
> for split rings and VDUSE for packed rings.
>
>  drivers/vhost/vdpa.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index c912ac40c..968a9d0f8 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c
> @@ -748,6 +748,12 @@ static long vhost_vdpa_vring_ioctl(struct vhost_vdpa=
 *v, unsigned int cmd,
>                 if (copy_to_user(argp, &s, sizeof(s)))
>                         return -EFAULT;
>                 return 0;
> +       case VHOST_SET_VRING_ADDR:
> +       case VHOST_SET_VRING_BASE:
> +               if ((ops->get_status(vdpa) & VIRTIO_CONFIG_S_DRIVER_OK) &=
&
> +                   !v->suspended)
> +                       return -EINVAL;
> +               break;
>         case VHOST_GET_VRING_BASE:
>                 r =3D ops->get_vq_state(v->vdpa, idx, &vq_state);
>                 if (r)
> @@ -810,9 +816,6 @@ static long vhost_vdpa_vring_ioctl(struct vhost_vdpa =
*v, unsigned int cmd,
>
>         switch (cmd) {
>         case VHOST_SET_VRING_ADDR:
> -               if ((ops->get_status(vdpa) & VIRTIO_CONFIG_S_DRIVER_OK) &=
& !v->suspended)
> -                       return -EINVAL;
> -
>                 if (ops->set_vq_address(vdpa, idx,
>                                         (u64)(uintptr_t)vq->desc,
>                                         (u64)(uintptr_t)vq->avail,
> @@ -821,9 +824,6 @@ static long vhost_vdpa_vring_ioctl(struct vhost_vdpa =
*v, unsigned int cmd,
>                 break;
>
>         case VHOST_SET_VRING_BASE:
> -               if ((ops->get_status(vdpa) & VIRTIO_CONFIG_S_DRIVER_OK) &=
& !v->suspended)
> -                       return -EINVAL;
> -
>                 if (vhost_has_feature(vq, VIRTIO_F_RING_PACKED)) {
>                         vq_state.packed.last_avail_idx =3D vq->last_avail=
_idx & 0x7fff;
>                         vq_state.packed.last_avail_counter =3D !!(vq->las=
t_avail_idx & 0x8000);
>
> base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
>
