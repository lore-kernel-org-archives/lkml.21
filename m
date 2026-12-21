Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869073;
	b=3diZb3kdlFWTPHwo7p6KB11O2iQt+e7Tcvw6Fkzk5lzHgJYPnZX12YaaCT0iK1N0Vw/M
	 Dnze7L+Qbfy9yo/OCYwFfx91aKUmjWWShhozKb0p80wgSAQnNi0Qpzbf+4XT1eGuq5PiQ
	 OHdCrnVldtVjqBEz5K+tEStqA4bUhh/atTNu6YM88QyvQ7eZ0biUrIuKxar50euwl1BpW
	 gRTZMAf+qUF8J84DhqSZiIW6+FYMCCo+aRfwvwqWktPWLHArDnKvFIeOhYtHdsRB2S1ss
	 EDiRF+mZOmH7JFvWLSOjCXJjXtd9lahQP4TFtgM6tqDh7tWmwAKsFmSo4mkK/XcUygQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869073;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JrdfwTXzKuG2tuZTtb+ih85Yw/b56WU3zC1uO0G4574=;
	b=vm3PidFjjx0+Z1KrLpVmpf/mIyZptCttOdwwC8+1Iv37PSBOeBHR3BA9jL+LRElhEMEt
	 G1x0Vy4FC28aYdYC3bQwcNxK4sBHmGxwL7x02OSE1Xu/a0UB5Q4Ii33rsQga9UtKmvYxv
	 Ih5n85aUs9kYQ+CkbQVhVc9KvBUujg4Q6jXiu2UFmNd7bYdcjX+miKEb6ghIIP4hxScvH
	 iO0woqIuuWR7zTZuBe7C/Wu0nu7SX98t9pb0k64eX8UXPsZUJJPeZL128lqMCPTwfQ5zl
	 qNGA86KCDl0V3NlsKDgfmjavy9fOrWvB7QydBh4a4/qbEKbVQVOKobONzj4AkicD6Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IVR9x5tu;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=g4R4p6H6;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896DA606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 896DA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IVR9x5tu;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=g4R4p6H6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797869070;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JrdfwTXzKuG2tuZTtb+ih85Yw/b56WU3zC1uO0G4574=;
	b=IVR9x5tulyPJhWgB/KfaEVE9GUq1/3vevZOiihR9mNtH0foBizVnkwkbhJ62Khar4swR/j
	5uNS8wBappaSAg1cuWxlASs5+vKBV13CIcgFnFIrcVi3M3wOnFvJpUlf5gJW1+vq7Wc+nZ
	UGPL5SMJ9IiMW8R7mjFcJB3UfMy4+88=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-91-MhE9TTlvMB6BSTyaZVwpBw-1; Mon, 21 Dec 2026 16:04:11 +0000
X-MC-Unique: MhE9TTlvMB6BSTyaZVwpBw-1
X-Mimecast-MFC-AGG-ID: MhE9TTlvMB6BSTyaZVwpBw_1797869043
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4bbc86e1eb0so3427328f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:04:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797869043; x=1798473843; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JrdfwTXzKuG2tuZTtb+ih85Yw/b56WU3zC1uO0G4574=;
        b=g4R4p6H646lPQOcudIteNJlxQ/mcHNdUmO0EzPW9b+raGgeTdDNgCcME1S0Y4nGGTD
         SQzCpR3io/gstExsrNAzbj7LuqbqOjYWYmDyISvigiM/1GZ7hs36KW264YsohweECS4A
         T6S2NVhrwgXJEKVVGpBPXZ4fqLjL4tQSFFB6SPP5xdm5WZmmVFYUBD+iwMAMceWHj7VZ
         uBy3INr9bu8bq2WwbamYtvvG9WlmDyOFtegCnb1Zq7HZhlko0wQJbJOgYsaFk1Pr9X3q
         jNORmrQ2zSALvLR0/qEQl9TqK89YdfqVXRxguNsPKOj6aKp0V3vTu7gjZSxhCAf1AbG2
         yIVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869043; x=1798473843;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JrdfwTXzKuG2tuZTtb+ih85Yw/b56WU3zC1uO0G4574=;
        b=Wc7CmGxKHO3/WkMCTdo9cl1hleJym8PkCzCEGYdbUFTcvjPTr8aPwL0LNkrP62qpIr
         gfHm2V/8XzsPF98BQbjjlhvX2ff8bziuZWlF30lH9MDhSaA5EAUj/XL3ohx67RqVKsZ6
         9Rw160Tb2l+jSgMdOOWlWf7l/uBb2TpI9WCFsQGtZZI5ggcBtZCdGEqaxycTd84I1udc
         8o8wVQd2dBnNbTjPZ6gabymEvAaX9VLYhpbyI2PWZhcuPT5srqYfyp0QfxxspVuyXzBg
         T1nYPMmr3DD+0OYJ+K0VmKbPMgWGI4ukCZOPJjBP+i2DBeaWPXesdzoDp7kIIdn5Ncw8
         Hdfw==
X-Forwarded-Encrypted: i=1; AL+hErHSOqR5CiPTjp15PNX62EQQzgcjcbdeMcY5xavcikiP39yhwnJ8iOVTnoc2dYvssjbhXP090zdbRaKYTyI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZcxzQcugUiaKcaNPIsKtz7bNSlDonBDTxyS2NNKin7qroKBm8
	qu0Bo6e2CiwCLU50FF90lFCHe2nVuMX2eMjsf9z5ZDUNE8DzAi9+vTgL5V1kvUetu8pz8s5k09j
	VUKIYW6NgOulxbMoBrQ6JDjYLQTbYYNt5f8OmCmPrbs7ZRahgw1Qme4PdiN2KSZ79DQ==
X-Gm-Gg: AZFdTZfTwBO+Yq63MLnishQNmB1tJHMFJpshuGm4dJlV7hTxPA7epy6qfwt5ptdWXU7
	rslCzMIeltgnNN1LbCZ/yMPLMruFcLjFLFdwQhsQj2mQ9dVHWUoHb98aOwz8pYftP538EoueoJr
	3yj4nbfDWi877xGnSxXxcGrTjeFuXxQ9DhNUxy2kfYsOE5AOi/XrbGHJREj5JE27xJy0a4Ow071
	8YMrAkKPOJVozK5rH3gfV3l9ybaIWVvUI9AT27g+VuR5i9XrWFc769rbWGesIcUEP1gNHqqno8W
	U1UsfAcC2wcCGWEWFw2RZNxSlNBGosUv3dsu9h+O3ZrdmG9lrxZkeX+qt6nkN6vmQxHfN+fiWih
	b/+LmH9MAo7mfltWTi7FItJ3XHb4dyFKLADXUZh8Byv89MXxPUuK6UQ==
X-Received: by 2002:a05:6000:144c:b0:4ef:f2c9:d644 with SMTP id ffacd0b85a97d-4eff2c9d6a7mr2706811f8f.50.1797869042635;
        Mon, 21 Dec 2026 08:04:02 -0800 (PST)
X-Received: by 2002:a05:6000:144c:b0:4ef:f2c9:d644 with SMTP id ffacd0b85a97d-4eff2c9d6a7mr2706765f8f.50.1797869042052;
        Mon, 21 Dec 2026 08:04:02 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm18326948f8f.17.2026.12.21.08.04.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:04:01 -0800 (PST)
Date: Mon, 21 Dec 2026 11:03:58 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Yuho Choi <oss.patchbox@gmail.com>, g@redhat.com
Cc: Gonglei <arei.gonglei@huawei.com>, Jason Wang <jasowangio@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	wangyangxin <wangyangxin1@huawei.com>,
	virtualization@lists.linux.dev, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] crypto: virtio - Disable the data queue done work on
 remove
Message-ID: <20261221110339-mutt-send-email-mst@kernel.org>
References: <20261221155142.705582-4-oss.patchbox@gmail.com>
 <20261221155142.705582-5-oss.patchbox@gmail.com>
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
In-Reply-To: <20261221155142.705582-5-oss.patchbox@gmail.com>

On Mon, Dec 21, 2026 at 03:48:42PM +0000, Yuho Choi wrote:
> virtcrypto_remove() cancels each data queue's done_work before it resets
> the device. A data queue interrupt that comes in between queues the work
> again, and the work then runs on the queues that virtcrypto_del_vqs() has
> freed.
> 
> Use disable_work_sync() so that the callback cannot queue it again.
> 
> Fixes: 67cc511e8d43 ("crypto: virtio - Wait for tasklet to complete on device remove")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>


this one makes sense.

Acked-by: Michael S. Tsirkin <mst@redhat.com>

> ---
> Tested as described in the cover letter. Before this patch, unbinding
> the driver gives, 3 of 3 times:
> 
>   BUG: KASAN: slab-use-after-free in virtcrypto_done_work+0x1ba/0x1c0
>   Read of size 8 at addr ffff888004b44000 by task swapper/1/0
>   Freed by task 168:
>    kfree+0x129/0x3c0
>    virtcrypto_remove+0x2e2/0x470
>    virtio_dev_remove+0xb1/0x1e0
>    device_release_driver_internal+0x32d/0x520
>    unbind_store+0xdb/0xf0
> 
> With it, the callback no longer queues the work, 6 of 6 runs are clean,
> and binding the device again works.
> 
>  drivers/crypto/virtio/virtio_crypto_core.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/crypto/virtio/virtio_crypto_core.c b/drivers/crypto/virtio/virtio_crypto_core.c
> index ee83bf6568f0..65a941eef956 100644
> --- a/drivers/crypto/virtio/virtio_crypto_core.c
> +++ b/drivers/crypto/virtio/virtio_crypto_core.c
> @@ -500,7 +500,7 @@ static void virtcrypto_remove(struct virtio_device *vdev)
>  	if (virtcrypto_dev_started(vcrypto))
>  		virtcrypto_dev_stop(vcrypto);
>  	for (i = 0; i < vcrypto->max_data_queues; i++)
> -		cancel_work_sync(&vcrypto->data_vq[i].done_work);
> +		disable_work_sync(&vcrypto->data_vq[i].done_work);
>  	virtio_reset_device(vdev);
>  	virtcrypto_free_unused_reqs(vcrypto);
>  	virtcrypto_clear_crypto_engines(vcrypto);
> -- 
> 2.56.1
> 
