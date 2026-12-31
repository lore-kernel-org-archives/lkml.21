Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706044;
	b=dDjkU56VQrM+hzEG9Hld1Op9nk9ObDLMK9P58khOhOwIYqC18FTAGgBFx7IggEV5mDEg
	 dcxuxudmZInC0ccq7SeziwLCSTtGDqYoV2w8bR3Qfd8s0ODb5Kcm3AogVdmGTZiSESow8
	 ZzMD5XEQr8eaHF4xy7Lpr7Ab8HNYMJXaX/H+38O61H7HHPDMfUzQZhV6U2nbTMfnmk8vG
	 zKHYlM29rSXrf2pYphLwJ3RF0FAFFzIyw9sdIqg7ddMToBL1IpOJMVe409hh2uGanNdzT
	 BQ77KHuH8PhJntlEcSkknFddF5LjRzb+85Ko3R0LJuSM9jUQ58LFXnweZI1ZQda7SPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706044;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cVjbc4m8ipGKL1f+GVItlrKX9fvVWPS6DJbOy6H29YI=;
	b=xvtj1I8H23OYlnBYX8x5/L9FZlbviVnpJRWoJ6AHSjOmTEQ0/DSApjnLwiIMtaIFRvRn
	 UX+s4ES+8RIUOsMJVKpnZWHH9HPgoUGRhqC5fCDyrfBEQjawlOjCBZhT00ikUZ1xkMH5U
	 KkdD5+g2l4tV9azn7Fysp2wPnvxnZFEX6fXKjr9WX3pSnQlF7LEfShxvKNkXgYxlPE/gX
	 fTpwgVdzngtskjVaH9bmhLxw+WMFH25RLwm3jesck8KORwIn4ZMkfBvUTZBTT6F/+sfL/
	 NtRCPru3lL8o2lW1F7inqzebwOdXAvfSk0Qia4mXpehDj4GrI/Uh3djjJCmRw3h9qww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jKI5OEw2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HdQmHMsz;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18FD606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C18FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jKI5OEw2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HdQmHMsz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798706042;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cVjbc4m8ipGKL1f+GVItlrKX9fvVWPS6DJbOy6H29YI=;
	b=jKI5OEw21uT+0bR7JHBn20ry/1xTV+m9dyy5OakG/EN2MxIl+ISCzZ2GFTp0xGa6v6Fgmw
	yqjvL8/+o6Rowmmx8ebHbb8Q0k6oqQMs9HIAXAWhFfMJnYIKO4ox8u6Y8B2MDJovOi99/f
	/b2Fbb/V2e+c3SHw2JGB3lWJuU3ujAc=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-683-LAFLXm-hMI6l-d2PLtxE9g-1; Thu, 31 Dec 2026 08:34:00 +0000
X-MC-Unique: LAFLXm-hMI6l-d2PLtxE9g-1
X-Mimecast-MFC-AGG-ID: LAFLXm-hMI6l-d2PLtxE9g_1798706039
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4ba01393800so47833915e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798706039; x=1799310839; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cVjbc4m8ipGKL1f+GVItlrKX9fvVWPS6DJbOy6H29YI=;
        b=HdQmHMszTYG9aIfu4f56qnl1DgcS3nZqN/mK+xH4SeidIS93CRIgPMf2+hDvlV6EPT
         ih2KQLR15Z+ng8lVm2sLusMKWIpbdR+NyvuyWpGUfIaWhUXOEYi9MQu3rk3+cKEeicSu
         sTErcUrLVF+MHWlCzxD9ITuMhoORaorT1GUo4pt7nKqorr8QhTtDUkop5w23VsbNzTeb
         tJbXosvxNoAO6Y+tXh1dYuWitZ54wjz3OkXseIwJw2aDQqZTVnckK8sI3D9TJBDu8KtL
         7EGLt9+9g9NMfjQ7OrlDCcNDCqLKMQUvol0bPZZxeqDv+oudQTeukvQBKYfDB59+U5Nf
         EgZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706039; x=1799310839;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cVjbc4m8ipGKL1f+GVItlrKX9fvVWPS6DJbOy6H29YI=;
        b=jtg9uCj9bBKYG80VFZrOyDOlFIQmYD54EcyLrmr7TvJ7cCHGEWuqv34A8hwIyd49OU
         8eUzGW6GvIY43Mk4KMZ2tk0GJZnjKRzdtNkHJy7uObNydHJVDWjwC6h3b2Eqi4NH+n7x
         uUhoka41CJ0JwrO5Rx3IQnuMhVd2rgYmc9y+DSX0cg570OQXOY2t8SxidnNNesXbwHYT
         K/liNKqO8nADjjdFFpc+8qrnomKaZ5etAlkYJkiDZTvSuVqgZcC7SgdiE3E66SfUWAit
         uMifzVEkHG9OoFfNfnAfInKwYqMRV5y3lWxWiEFNlrDtEzISvddn2C3mt/nAJjMx7/pH
         PsGw==
X-Forwarded-Encrypted: i=1; AL+hErFDpo9ZIlAHJ7xJ1L06TnbRMGd6UyLhuXKsaK/V1OlMenAZG3CdrgAqdQ82rKAchDHz0hA/aY9FOM7CAUY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGH7fae0vAFNdNCjl1PJADRNLesJER31H3gk9BSgyvjHzvUOUL6
	8d3hEP4tKvtZJZGzMbjcsQEoBmLyJNVp3Q1omDa7xxEUosPChoEkUWoJgrIA8LCQTKgNpV+Ezn3
	NsZi3G9mXA5Hb/C/KnPk9Rn8rFY/dmNq+Y3md1YYqxqd86bjwieh4ewzdrpQ4ervBsQ==
X-Gm-Gg: AZFdTZc0tIZIEfANM4bwbXKPzwexaPV/R2YxzZuPyv5lH6rgLI1R4fNwWHzik1TCi1X
	B0l8tsHNq56jt0fv2bDO0heAsUjNHWtLA637t3xOsYFrCIqG71i5426VM1nUW4Em//SBL4ufFo5
	oICMMQ7CBxcI1hZxBFHaHqapCq1SqfHaP1xIQFbhVUcUFsc+9pHObszFv3epZ+ytUK0tNTSwkI0
	dqjR9wqZyW/9sDFEB1oZ0z6cxC0lcn7Nuwud7GkLlFG0NJYdYpyK4NBbM/8XWZZHXBnOR3890EO
	o05SRGWOoxZXz4uOH60Rfl0iJ8PcbxmZtmtpmu82IYuFdGdWzpO5BR5o0OJlHy5RB0Zv8PtMDBl
	MrCscR1WWqFppqICqhy6yDlXbKTOUMT2CRn457/D/tuzLgJsrkdYI
X-Received: by 2002:a05:600c:8716:b0:4bd:bf26:70e1 with SMTP id 5b1f17b1804b1-4bdcf8ddc4fmr445060565e9.28.1798706039324;
        Thu, 31 Dec 2026 00:33:59 -0800 (PST)
X-Received: by 2002:a05:600c:8716:b0:4bd:bf26:70e1 with SMTP id 5b1f17b1804b1-4bdcf8ddc4fmr445060155e9.28.1798706038776;
        Thu, 31 Dec 2026 00:33:58 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm922088845e9.5.2026.12.31.00.33.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:33:58 -0800 (PST)
Date: Thu, 31 Dec 2026 03:33:55 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Mingshu Liu <17868388227@163.com>
Cc: jasowangio@gmail.com, eperezma@redhat.com, netdev@vger.kernel.org,
	virtualization@lists.linux.dev, xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	byu@xidian.edu.cn, Mingshu Liu <26031212613@stu.xidian.edu.cn>
Subject: Re: [PATCH net] virtio-net: require CTRL_VQ for DEVICE_STATS and
 CTRL_GUEST_OFFLOADS
Message-ID: <20261231030828-mutt-send-email-mst@kernel.org>
References: <20261228065653.506891-1-17868388227@163.com>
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
In-Reply-To: <20261228065653.506891-1-17868388227@163.com>

On Mon, Dec 28, 2026 at 02:56:53PM +0800, Mingshu Liu wrote:
> From: Mingshu Liu <26031212613@stu.xidian.edu.cn>
> 
> virtnet_validate_features() requires VIRTIO_NET_F_CTRL_VQ when a
> feature that uses the control virtqueue is offered. The check does
> not include VIRTIO_NET_F_DEVICE_STATS or
> VIRTIO_NET_F_CTRL_GUEST_OFFLOADS.
> 
> Both features send control virtqueue commands. Without CTRL_VQ,
> those commands hit BUG_ON(!VIRTIO_NET_F_CTRL_VQ).
> 
> Reject devices that offer either feature without CTRL_VQ.
> 
> The issue was found while testing virtio-net feature combinations.

This device is out of spec anyway...

If you are bothering with this, maybe, instead of failing probe, let us
begin to disable the features to downgrade gracefully?  You can still
print the error.


> Fixes: 3f93522ffab2 ("virtio-net: switch off offloads on demand if possible on XDP set")
> Fixes: 941168f8b40e ("virtio_net: support device stats")
> Cc: stable@vger.kernel.org
> Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
> Cc: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>
> ---
>  drivers/net/virtio_net.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -6739,7 +6739,11 @@ static bool virtnet_validate_features(struct virtio_device *vdev)
>  	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_HASH_REPORT,
>  			     "VIRTIO_NET_F_CTRL_VQ") ||
>  	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_NOTF_COAL,
>  			     "VIRTIO_NET_F_CTRL_VQ") ||
>  	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_VQ_NOTF_COAL,
> -			     "VIRTIO_NET_F_CTRL_VQ"))) {
> +			     "VIRTIO_NET_F_CTRL_VQ") ||
> +	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_DEVICE_STATS,
> +			     "VIRTIO_NET_F_CTRL_VQ") ||
> +	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS,
> +			     "VIRTIO_NET_F_CTRL_VQ"))) {
>  		return false;
>  	}
>  
> -- 
> 2.34.1
