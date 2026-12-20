Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809429;
	b=0q6NiDRVeHo0VLrEAr+yEFRVz3IvIWPRZitw/AsgiR+kyJqUxK0GVEEdB9/gmiQLxpaK
	 6q+Flf4nNvfxF/+dCfK9NK7LZA0Rfv7XXrpQwXDaHsYBAVA9l9y26J4+U87Op5Wwc8N6w
	 D7xW3GaYh+07VhFB1U7hQZNl4sfSmp4IBitl1B1s5pMy8VMJqPUaz722i2ppk6SOx4Ofj
	 pcIccxJzxzitsI4sEXeJIQegYs21FVJRUaB6bgBH83qDd9iLFyCcFt/O0pm+WOXwtiBqf
	 36tBYLgs0JQEbpgmRb1TNvcT6foYfP8OKpKDQmt4W45ZKRwWx+VNEALvl7lMbG7yRZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809429;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
	b=27pHE4Y0gyshuQ/JQnRLp3u1IEJlIO1e5mzk3kVUEiEc2XJ9pOX1AwJ1lt5dDSHJE8ux
	 klo74VjLeDXRBVLlnCGq7BItV8o/iEIpnULv3RIvUuKkfauErg7ABgCoRAQ0A/xBQePNk
	 hNvxRFmvi90rofY2ZFsR3w+q9QKhKcFRC9bwvY3nDFZ5tzWRcAadsnTf6AZ+9qV4/wkSd
	 HZ2aBxpzzAVO6Z3vLE+o5bn58rBcAY4/fP2wu0HX7vUvosr75l6q3ZtvdeScmR9BV+l3M
	 ZezeRQwJcGT1KtDQDwXKpaBWUzbpS9PoMzBXhKKkG7wKiYQuTWuOKUZO+lkjByDvL3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N2UtRlmD;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iDNZzVhj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC2E606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC2E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N2UtRlmD;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iDNZzVhj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797809427;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
	b=N2UtRlmDo/r/DJThtwvcazExFE2CodI/jHGuW6K796hZHZM8ZM6d4KtaD7iuX0HFNQ08Gc
	wFYQJqfDmuUSZYPb9rlcgzOhp5EFJGkraviSX8Ks6+Uil29Tuhm4KNRhwDViur806JxwXp
	AKD+G0Q3+ZvaQpSpQzk49kd78jxGNao=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-680-1-Fsphd6M-6DnQyBKdRetw-1; Sun, 20 Dec 2026 23:30:26 +0000
X-MC-Unique: 1-Fsphd6M-6DnQyBKdRetw-1
X-Mimecast-MFC-AGG-ID: 1-Fsphd6M-6DnQyBKdRetw_1797809425
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bdb38a4f5eso8502475e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:30:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797809425; x=1798414225; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
        b=iDNZzVhjOFxQCZzEp5Ai+CtmiLDLXzfdIb+IdyCtgCsJoCQIV/3YM8XXGkN+sEQ8iB
         T6I8vZ6EI/6enU8m98VqnZ9Zj+j807Oa28Becjl1lHOBjiLuMayvWh4CkMbAoVhwr3vh
         n0mKrcsjTZvoUW0UuaFQPGnygbCxQLzw1OtqXufG8a8h/e+PBEpm1a42Z80ghA3CzBJw
         /7v9zE3NFM7yK962KHap7wQ9/IgNyVhQkBt6hFCFY/L/jF1AIk8EUkJIrhxfgIDWmqGj
         yzvoBjD5X+Yy401oxfFn3BVELYmuaKEQcT2Uyca13ir0czzgDv2CSkfBQIkbdj/zzgfc
         D7RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797809425; x=1798414225;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
        b=E7JLNrrCAGd2aVxHqzjLMLmNe1bnL01EVsWr5mzrGUgOXOSOA3Hp4ic1TJOkS4bV6m
         drpBPVDTy55nW5kB4uvnb8syqi5hToaw+HtKOWugP9ixLTjEplB9nEaoSh2b+EzGG13V
         /XWSqD31UhhwdG3NPXKp0slRLDKXm2zj4xnPg1QnYb/EMiVl7Teya8j0LbCdWxEvgjW7
         VzxAtkEVHUZEIIFRqOuhFqU9YrP3eHJD+eJGd8DZ6vXrno7w++Pvp7HR63mmWz+GL23B
         /RWFkD61k0UkHacBmI6YK5uk/6OnEhIqDy7AJMZ5vEW66hZxYs+CgE3rC5kHCtYkFOdz
         DTcg==
X-Forwarded-Encrypted: i=1; AL+hErFQHFGhmXkDYgUkH7Sg0T0bJtnU4FJZl97qkcdgxeUT8FrKu+VduUKslmCHmai5w0ZnFfuFA9SLIaOTU+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhwWOdmkpyjgOtYdZm9Ri2wNm4gxWOaEhD1JxLloTmqO6xW0D5
	CTuZHq2LMJp2bKOnLq0apyt1vffH9ZROmTLmZ338NboJzUw7ntB0sXbQFnmrxQjHKEMgfEhssYr
	z6NIYMWSI0Him6VNKpuk6IAgAoqy6qDU8AHzo/jhlHjLLPKcG8U2BsWz9CqlLJYjbGe4uC3TtbQ
	==
X-Gm-Gg: AZFdTZfeZyWUF3o6W5bH7malQ4ByIsj+g8Z3agrYCxwy4+4+P8BeqQlMWwmVl/yX6GQ
	uNbYBDstIT7tlOrkX6ZJHSFpmz4mP9VULluWDyiOwFDR9zhWXEX6Ok12cMesajIPvm5bRkdihXJ
	mJPVbPkDgRPvYn8lc7SovXIGog8zaqhSgJ0J00qKncrAC94pfzxsFAWVi/3FZrOHdQUH2BGFTyN
	vBsi+RhRT1eDVKkjd7MQbBmy12clBZehu8Rnjvxha+WFR1lB4iwAi9bmUnuRMwZP0ItYWty2KgH
	gTZgN29k3v3sq2FkQEsgSGvToli+Qj+yPk7Xl6uNEU/e1h1FC1jphP4u8lntfuyh7HTwz/+vdJy
	5sHIGMuIJuHCP2UI1iURrUCQgvMIPiW49ph77ARpx59+4lRsw0TTlNA==
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23281885e9.10.1797809424814;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23281405e9.10.1797809424301;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm85777955e9.1.2026.12.20.15.30.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:30:23 -0800 (PST)
Date: Sun, 20 Dec 2026 18:30:17 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org,
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org,
	brgl@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com,
	alison.schofield@intel.com, iweiny@kernel.org, jasowangio@gmail.com,
	eperezma@redhat.com, xuanzhuo@linux.alibaba.com, jgross@suse.com,
	sstabellini@kernel.org, oleksandr_tyshchenko@epam.com,
	baohua@kernel.org, xiaqinxin@huawei.com, m.szyprowski@samsung.com,
	robin.murphy@arm.com, u.kleine-koenig@baylibre.com,
	driver-core@lists.linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, xen-devel@lists.xenproject.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 06/10] vdpa: Allow untainted use of driver_override
Message-ID: <20261220182928-mutt-send-email-mst@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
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
In-Reply-To: <20261220231616.2142382-7-dakr@kernel.org>

On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
> Commit 539fec78edb4 ("vdpa: add driver_override support") added
> driver_override so userspace can choose which vDPA driver binds to a
> device. Without an override, vdpa_dev_match() matches all vDPA drivers
> and the first one to probe successfully binds.
> 
> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
> rejects matches via driver_override for both drivers by default.
> 
> Set .support_driver_override for both drivers to restore explicit driver
> selection.
> 
> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>


But can actually limit what is the override?

Because the reason we have these is just so people
can bind virtio-vdpa as an option.

It is not an arbitrary driver.

> ---
>  drivers/vhost/vdpa.c         | 1 +
>  drivers/virtio/virtio_vdpa.c | 1 +
>  2 files changed, 2 insertions(+)
> 
> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index c912ac40ca37..44efe17b297e 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c
> @@ -1761,6 +1761,7 @@ static void vhost_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver vhost_vdpa_driver = {
>  	.driver = {
>  		.name	= "vhost_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= vhost_vdpa_probe,
>  	.remove	= vhost_vdpa_remove,
> diff --git a/drivers/virtio/virtio_vdpa.c b/drivers/virtio/virtio_vdpa.c
> index f9559b6b2e0b..47b745ff2a49 100644
> --- a/drivers/virtio/virtio_vdpa.c
> +++ b/drivers/virtio/virtio_vdpa.c
> @@ -534,6 +534,7 @@ static void virtio_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver virtio_vdpa_driver = {
>  	.driver = {
>  		.name	= "virtio_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= virtio_vdpa_probe,
>  	.remove = virtio_vdpa_remove,
> -- 
> 2.56.1
