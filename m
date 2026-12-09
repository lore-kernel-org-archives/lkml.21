Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775328;
	b=zZMFU70pFJKb73N4q4wby9CmPeYmFDpt7RxldwIoSb6/4yBYkF222l8mIxW5+MLCgQIb
	 uOqudD9KiIlSi28/qTMoPPgJfrxMJXkFNyuW2UWr/wc9uwhrXMPETUzlphQuSfX9tgwZU
	 BbUsHJSoZu1qVfhJ0eTE5BCxgQ2Dhq6KuasyEHpVLblGIpzYhvLgD0nvwD1773gkUiwzZ
	 ZjuJg+IeVGFokThrQPzHgdRsSO8OtLwrqtrBkLEa7Pl0+OzPOibgE3cZlwLoCBjwyJZfN
	 WCVw6ovRcLcsHAYa/UBXehN/t1rPDU2fzW//qGc+lBPvW8/j6eezmpxf/r6/CR41Buw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775328;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4kYboArKorjqRk9l/EpRh74S9n2QeATs/xw7mTVYYAc=;
	b=CJNqrfD1ZHMsGmGSrH2tcm6VnXD7qyvoA7y5ZV1NPSz5kCyrwjieDrw2ZG9ss5ZL71zB
	 JwA3Egg/ZGrTfpf+6BvpH2MhgnHtZeDAcSgLPrmEBOqEevyHvGuLhcfsamKWhtY9tQ4Hv
	 MxQuR9rJYovtVD+wWeCsOh7l9G2PaoxszbKrj3/xKC+CYiiElTKVRgMWLH4mqYIFcyGhm
	 YP9NpMpHmfbjI2XtPtD4O6mw1aecRsuDhsKJC5aYU8JA4Sj95fP0uaaNNvrpEPhn5sM/m
	 NaSKxD/DLLcWhN4S3quPQEoNnk5q0bXSdFhSMQ0oYUwL/9/43dx3vdh3P1r2t2EJEdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K6h6jNwC;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MMcS1yZC;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4B9606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4B9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K6h6jNwC;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MMcS1yZC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796775327;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4kYboArKorjqRk9l/EpRh74S9n2QeATs/xw7mTVYYAc=;
	b=K6h6jNwCdX3/FGZUhwJj/LryibbEUBQY2/gC645hGvMcAKPhTODsBh9fRvlHs/dCuB5rlA
	ecW1da3mH6IshvBg9oT5rbHe1jo1fR1Fff4fQDHmuFg+mVhHIohevR+AQH1R/XGVXMcApf
	6bZ7HtMm7uZ3rcA5knUZ8jIe3+Am8WE=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-12-cVxg48SwPlSJddTj33LO3Q-1; Wed, 9 Dec 2026 00:15:25 +0000
X-MC-Unique: cVxg48SwPlSJddTj33LO3Q-1
X-Mimecast-MFC-AGG-ID: cVxg48SwPlSJddTj33LO3Q_1796775324
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a204ac318aso542515e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 16:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796775324; x=1797380124; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4kYboArKorjqRk9l/EpRh74S9n2QeATs/xw7mTVYYAc=;
        b=MMcS1yZCGrpi3DMGqUcvi5/ABuPny2/KL8bsZ9vmKqCGGmpMRAWRypkjq1pHxR+9lX
         jCYMrAEJr0Kx+Bob60kY8ybPij4qI8ACgtbkXXaU87m6Wq2zJu8SBH+NUTy75YwqgHMh
         rMVeUG1+ZSkd+zb762pIBpilTcdFGOzB62KyBubEiW9RcSrnSsDw0K4x5QHWyDfIIzVB
         0p8JjI5cwRjyk+sZi+ZScucUHLjZN7hDW7Nx/q8usj4F3WF1e++YCZI2G1IO5q+OeivZ
         S6G4av6Bvws4PQt8/I94og/OR8xNmoc+RZP498YKC9BhhTI9hvFGjRh953xFvZXAmWtD
         OhIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796775324; x=1797380124;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4kYboArKorjqRk9l/EpRh74S9n2QeATs/xw7mTVYYAc=;
        b=0QeWGGWdSOu63b0B/gdlexatyGVmms+/l0HjP+CuppAKPZVKBKfe6PDo9UGH8YWGxN
         fIw9VBirzXTsHVl6tEwALB5CpObV3rwduKBpUBSy7cgV5wlGTkPCRN9dUKzF+GRhKyay
         ziEyXn+iBuGXW3hhY+c5lrJfzz3mUkzsyBUUEBY4JysOS5eIkWIitUR5FmT9CsMJY+Ug
         Joe3vw/++SCvJYcj09OSxo2CeDGHBBQlvaZCDnaFICAZKtcgXvTHbrcDDwgmVBf4KcZO
         tC3PoyvnOKVsvFsSUp9qb51jsGT7FHRG+XacfS+AjOWWwyhjAViJy+jMUM/NTod3C2+F
         70Mw==
X-Forwarded-Encrypted: i=1; AL+hErET76KMN2u9a08Jn6lvuKYxT/f+LG/b5w6zO3K/O0G9oWL9i39koMyB9l8tWYep/Epx2do7nh4djemrWp8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hED6beZ3xRkQkJg0jC566ikiON0Sv5yDAQYh60hGaQVKwyX3R
	ozFy446tfN1+LcvcOF0TEb8X7EeRwccikttmLY7VBvFo8ebPiS9mx8HGQp2eaR9tzy6TTibfHLJ
	1MYseK+Ua51w2Nj+SUXJ6IeLLQLPwHloDn+8aTQbzs2O5NAiE9JjjZfxAYQrEG55How==
X-Gm-Gg: AZFdTZeThowC7jTAed0b13rNgsDu77A/kubi3oRKTfg3tim3asTwKVtWzrdYuR4Vr20
	1Tvy2Odop8RjWhyDfFGFr3NY3JakthdbIpmIpKYFuEdELvt70WmnWWyigXF/1mMS3H82Ybnyufx
	j5nRuJSTUBnbZgWkRg+AZAk+buVbuv7i27OB9tpTt4da9joiP04D4MUhsq81HHK+JzcWlyV3WGc
	FOkJUrP2d6edspEQ6squdwLraJZV19KFaGX5x9q0noH85aN82hxSPWEXvbmIsWzZPMy961rA+IL
	Xfg59osWi8PbjrOfUj2KDS7HAN8FYrmZdgZdFgpnBMKhDy+zd1ReQUZTgGAaizApa9DlUpsrykb
	tlX5dfcZQPvkWwMq7ZIgqdQOCMsMXdQcWqG+h3Hch
X-Received: by 2002:a05:600c:3114:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc0ed2dfffmr22004875e9.24.1796775323979;
        Tue, 08 Dec 2026 16:15:23 -0800 (PST)
X-Received: by 2002:a05:600c:3114:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc0ed2dfffmr22004425e9.24.1796775323495;
        Tue, 08 Dec 2026 16:15:23 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3adf7sm116765195e9.9.2026.12.08.16.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 16:15:22 -0800 (PST)
Date: Tue, 8 Dec 2026 19:15:20 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Elkin Cruz <elkin@google.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	virtualization@lists.linux.dev, llvm@lists.linux.dev,
	irogers@google.com, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] virtio_pci: clear vqs[] on error in
 vp_find_vqs_{msix,intx}()
Message-ID: <20261208191342-mutt-send-email-mst@kernel.org>
References: <20261208234408.1910503-1-elkin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208234408.1910503-1-elkin@google.com>

On Tue, Dec 08, 2026 at 11:44:08PM +0000, Elkin Cruz wrote:
> vp_find_vqs_msix() and vp_find_vqs_intx() write the return value of
> vp_find_one_vq_msix() and vp_setup_vq() directly into caller-supplied
> vqs[i], and on failure call vp_del_vqs(vdev) without clearing either the
> ERR_PTR() stored in vqs[i] or the freed struct virtqueue pointers in
> vqs[0..i-1].
> 
> Virtio drivers that tear down virtqueues across freeze/restore (such as
> virtio_can in drivers/net/can/virtio_can.c, or virtio_transport prior
> to commit 2a24ba1694f1 ("vsock/virtio: clear vqs[] to avoid a UAF on a
> failed PM restore")) clear their vqs[] array on freeze and re-populate
> it via virtio_find_vqs() on restore. If vp_find_vqs() fails during
> virtio_can_restore() while the device remains bound, a subsequent
> virtio_can_remove() or freeze calls virtio_can_del_vq(), which bypasses
> if (!vq) return and passes the ERR_PTR() or dangling virtqueue pointers
> into virtqueue_detach_unused_buf().
> 
> Stage each virtqueue pointer in a local variable before storing it into
> vqs[i], and clear all populated vqs[0..i-1] slots to NULL after
> vp_del_vqs() on the error unwind paths.
> 
> Fixes: d2a7ddda9ffb ("virtio: find_vqs/del_vqs virtio operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
> 
> I am trying out new Clang static analysis checks for kernel bug
> classes, and they flagged this code as possibly buggy. The findings
> were triaged/fixed and commit descriptions were drafted with help of AI,
> then checked against linux-next (not runtime-tested on hardware).
> 
> Thanks,
> Elkin

If a find vqs call fails, no guarantees are made on the contents
of the vqs array. Just fix virtio can (which is very new)
instead of this mess in core, please.


>  drivers/virtio/virtio_pci_common.c | 33 ++++++++++++++++++------------
>  1 file changed, 20 insertions(+), 13 deletions(-)
> 
> diff --git a/drivers/virtio/virtio_pci_common.c b/drivers/virtio/virtio_pci_common.c
> index 79d3395f3705..fb68c7cb7477 100644
> --- a/drivers/virtio/virtio_pci_common.c
> +++ b/drivers/virtio/virtio_pci_common.c
> @@ -387,7 +387,7 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
>  	struct virtio_pci_device *vp_dev = to_vp_device(vdev);
>  	struct virtio_pci_admin_vq *avq = &vp_dev->admin_vq;
>  	struct virtqueue_info *vqi;
> -	int i, err, nvectors, allocated_vectors, queue_idx = 0;
> +	int i = 0, err, nvectors, allocated_vectors, queue_idx = 0;
>  	struct virtqueue *vq;
>  	bool per_vq_vectors;
>  	u16 avq_num = 0;
> @@ -419,6 +419,7 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
>  		nvectors = 2;
>  	}
>  
> +	i = 0;
>  	err = vp_request_msix_vectors(vdev, nvectors, per_vq_vectors, desc);
>  	if (err)
>  		goto error_find;
> @@ -431,15 +432,16 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
>  			vqs[i] = NULL;
>  			continue;
>  		}
> -		vqs[i] = vp_find_one_vq_msix(vdev, queue_idx, vqi->callback,
> -					     vqi->name, vqi->ctx, false,
> -					     &allocated_vectors, vector_policy,
> -					     &vp_dev->vqs[queue_idx]);
> +		vq = vp_find_one_vq_msix(vdev, queue_idx, vqi->callback,
> +					 vqi->name, vqi->ctx, false,
> +					 &allocated_vectors, vector_policy,
> +					 &vp_dev->vqs[queue_idx]);
>  		queue_idx++;
> -		if (IS_ERR(vqs[i])) {
> -			err = PTR_ERR(vqs[i]);
> +		if (IS_ERR(vq)) {
> +			err = PTR_ERR(vq);
>  			goto error_find;
>  		}
> +		vqs[i] = vq;
>  	}
>  
>  	if (!avq_num)
> @@ -457,6 +459,8 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
>  
>  error_find:
>  	vp_del_vqs(vdev);
> +	while (--i >= 0)
> +		vqs[i] = NULL;
>  	return err;
>  }
>  
> @@ -466,7 +470,7 @@ static int vp_find_vqs_intx(struct virtio_device *vdev, unsigned int nvqs,
>  {
>  	struct virtio_pci_device *vp_dev = to_vp_device(vdev);
>  	struct virtio_pci_admin_vq *avq = &vp_dev->admin_vq;
> -	int i, err, queue_idx = 0;
> +	int i = 0, err, queue_idx = 0;
>  	struct virtqueue *vq;
>  	u16 avq_num = 0;
>  
> @@ -494,14 +498,15 @@ static int vp_find_vqs_intx(struct virtio_device *vdev, unsigned int nvqs,
>  			vqs[i] = NULL;
>  			continue;
>  		}
> -		vqs[i] = vp_setup_vq(vdev, queue_idx, vqi->callback,
> -				     vqi->name, vqi->ctx,
> -				     VIRTIO_MSI_NO_VECTOR, &vp_dev->vqs[queue_idx]);
> +		vq = vp_setup_vq(vdev, queue_idx, vqi->callback,
> +				 vqi->name, vqi->ctx,
> +				 VIRTIO_MSI_NO_VECTOR, &vp_dev->vqs[queue_idx]);
>  		queue_idx++;
> -		if (IS_ERR(vqs[i])) {
> -			err = PTR_ERR(vqs[i]);
> +		if (IS_ERR(vq)) {
> +			err = PTR_ERR(vq);
>  			goto out_del_vqs;
>  		}
> +		vqs[i] = vq;
>  	}
>  
>  	if (!avq_num)
> @@ -518,6 +523,8 @@ static int vp_find_vqs_intx(struct virtio_device *vdev, unsigned int nvqs,
>  	return 0;
>  out_del_vqs:
>  	vp_del_vqs(vdev);
> +	while (--i >= 0)
> +		vqs[i] = NULL;
>  	return err;
>  }
>  
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 
