Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798153177;
	b=AY05TT9DMQDDuvgVgYfEN0psaZ3hGCXQ79Y9t0ZzuOygkhJeoH16ARYyQzzkLJjuUfgA
	 g5p3Ad6AdTPp9lPrqwSS32OB2ckOiBed6aSVQ6gRSTP0yOp288EO9OtrlXHGlwktARDNm
	 D25DRkxU7WJKM2L3+M2s/NXyeSEV8PtDj+bKelh226gdaoTnf0KbKc342l9nmvHJXT6E+
	 2R/EUhPFSPVxQ6UQpmXHqVv94sNp8ykg2zQgXFAC5xxDZk0XnmaoHohpFBH1Ey2Oz+/51
	 h+KzOzprYi/ilHuvDIZZv4Udspb+m3t0aXgPS0ShZk+9dJBzCtsfbnzGeaQQQGNiqUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798153177;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=46WdM4Qw1/QrKaxVNZLxEBbfpVskEFGU8MyON6x6qhI=;
	b=yrjKrN87q4MMM0BXUGdpUtKXDiGPvIfrVKCl5cGm8TDRdzPnFmi7aHeMAch/BU/GfitY
	 Cgq6NbVdq11EdM1udVltJsf4TWncs9ZItq09PuFKJNN/mKR3a8dcTSlfWvEb+idEOqAaT
	 j2M2QUhSNSUJ7Q7kNUnxvnrc0B0F9HOpRInkASh5v6/dpUEFxjaQ6/rUT2I++wCtjnbWz
	 CJPD6bwbxN/8D4mIkskmyHsKRbBmOLnxJNwjL7jGoSyVsgmMPYDiy0GJ5ctUHqnKI4Ef7
	 AEUoRa8uKGVCKBsVSHNHlInxCdyfDIhdom6/4s9CI9xjffMR8H1n3BouGvLmAp40PWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="fWpi+T7/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Y8UeyPt6;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8198F606A322
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 22:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8198F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fWpi+T7/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Y8UeyPt6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798153175;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=46WdM4Qw1/QrKaxVNZLxEBbfpVskEFGU8MyON6x6qhI=;
	b=fWpi+T7/ABQ/Zecc0boZJI8Pmr5b7v2H3B5CuTbSimjjqMpzZi2VrKGExqkRnvxaLsjUra
	qd9NmMZhiFFDbMBYLFIcwRn181FpeV/bFDAjOk+o3WV4VDDUKrmWEROGJp48deoSWyiBeD
	RKHHY/d2Md++fug2zGu1rNwZgJECM58=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-592-II-PLdWuPgKjftScnZVuDQ-1; Thu, 24 Dec 2026 22:59:33 +0000
X-MC-Unique: II-PLdWuPgKjftScnZVuDQ-1
X-Mimecast-MFC-AGG-ID: II-PLdWuPgKjftScnZVuDQ_1798153172
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4efeee02543so1944829f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798153172; x=1798757972; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=46WdM4Qw1/QrKaxVNZLxEBbfpVskEFGU8MyON6x6qhI=;
        b=Y8UeyPt6U06OrDftniisMP0fBzOsTGJ60hrr28Tb3HxZuBZHVLBbB5wU9C6RdnXrAF
         /MdMv3oA0jr5IjtcXrhmATr0YACjRXBH9Nxb7oIjLANzFo80G30q5wNABOGZRsWkVI+P
         XlqFA0ib63I/b87DqebG+bywrS7aJgGZ3jFe1OR5tBoBj+sjg0genXYnQt0mYBa7Zyky
         BKSmXfUrrDGGCJVomScOctn8WprXh4tvlO+aZ9c/0mGdHz+mXBeCTPKRlzXt1JF49LOh
         gsnMBsikVutfGXAwjtXMPVDsKxcf4TTm8/4qPmH8QB2Wp4f2FLnV+mqBoNxbTmHS2aRA
         Ih4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798153172; x=1798757972;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=46WdM4Qw1/QrKaxVNZLxEBbfpVskEFGU8MyON6x6qhI=;
        b=CieEUNhxSKQqkQ95nNinfmQCJVUtEv/qO0lR2FnxeHc0gQVgiya0L73zCmvCEnDOJU
         BE28aTQTZYDCzqp9uLN0ydPKdsLdx5KhvKRBmaFGQF6nt3cDaFVcYjiBQ9u9zZn4r3LQ
         jWuAFya0eEi98ENGT27v4/vyi6ELvgIHbHejPS2KyzmWmLmpLWmsWNkPhMnsT1jVNAwr
         Nun31D2Ios+YgzMhcAH4ouVJno6ZXQ02xweH7Bk9SeBBRVHetPDuL1hlwdawTqqr10xr
         rZFT7to2g8nA+7/A7ilbbz7kh2s//bSNhS3Zx2WTNz9hA8AilyUQaSJbGH9L5mSDsnEz
         01rQ==
X-Forwarded-Encrypted: i=1; AL+hErHM3bQz2kTXAzhOhKvsV/r8ofig9cj33oS6rS4c0aykVO/wFkZHJwI0jpcRVjr/GYrlqpEGsLG91wI5A1w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaRdElo69CZF0+naj9UXOqxIXY4Eo/Mz+SbOMsCyVZhdCGSmDF
	NpZxM52cSntFMVFQ3bGc5liovDmcwxRfxe9rbxPk4LiCwjNqV6QkJP+5lmYVaCxnk+MdXh4LRb5
	gOj7DXnqginq9/gpiAyEzwlpQ3MPdGWx0wx34ERUaWBaCXTlj3IiFYTe/5K6n2MAlPw==
X-Gm-Gg: AZFdTZfKsPfCiAoXSYLW9flmFoF69dd1ZodhmdA+gom7aVoj56gOUlzQJBaEf2HRIra
	ZdD61A6G843g1+z+9ut/yimo6UV8+UZbNRnMjn8QUbypNwPlohKX669IrUPrcn49fitVe0QvM27
	XgJ6BhmCYBhlDWZjFd0uAF3uvprAhu/GVWulFUapsdar+cDOf4xoqZhqD1VkoSPgxCWxQax/VMj
	GT/yLRIlQJcoyHWgz5V2ynnnNookekeaYVHw4ZpkeSRBX5cc7Hfcwi+St7Zoledi5L2Qzs4+CXJ
	H0Hy0Gu4wfWEnPh3/S5E7JJvLGmoO2A+q7808cFhY6tGjccUgEJ8fd9mPPmyaWVcRk/VLdRYssj
	dsdPXiwPgpahdmmiqJGkspCv5AwjJrOw1NEWd+VCBpdeTDztwLrIZdg==
X-Received: by 2002:a05:6000:4313:b0:4ef:7564:2785 with SMTP id ffacd0b85a97d-4f00e1e75ffmr20242717f8f.54.1798153171938;
        Thu, 24 Dec 2026 14:59:31 -0800 (PST)
X-Received: by 2002:a05:6000:4313:b0:4ef:7564:2785 with SMTP id ffacd0b85a97d-4f00e1e75ffmr20242697f8f.54.1798153171456;
        Thu, 24 Dec 2026 14:59:31 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm20465732f8f.13.2026.12.24.14.59.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 14:59:30 -0800 (PST)
Date: Thu, 24 Dec 2026 17:59:28 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Mingshu Liu <17868388227@163.com>
Cc: jasowangio@gmail.com, eperezma@redhat.com, netdev@vger.kernel.org,
	virtualization@lists.linux.dev, xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	byu@xidian.edu.cn, Mingshu Liu <26031212613@stu.xidian.edu.cn>
Subject: Re: [PATCH] virtio-net: ignore announce requests without
 GUEST_ANNOUNCE
Message-ID: <20261224175623-mutt-send-email-mst@kernel.org>
References: <20261224154417.75606-1-17868388227@163.com>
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
In-Reply-To: <20261224154417.75606-1-17868388227@163.com>

On Thu, Dec 24, 2026 at 11:44:17PM +0800, Mingshu Liu wrote:
> From: Mingshu Liu <26031212613@stu.xidian.edu.cn>
> 
> virtnet_config_changed_work() treats VIRTIO_NET_S_ANNOUNCE as a request
> to send gratuitous packets and to acknowledge the request on the
> control virtqueue. The acknowledgment is sent through
> virtnet_ack_link_announce(), which calls virtnet_send_command(). That
> path hits BUG_ON(!VIRTIO_NET_F_CTRL_VQ) when the control virtqueue was
> not negotiated.
> 
> The driver already rejects a device that offers
> VIRTIO_NET_F_GUEST_ANNOUNCE without VIRTIO_NET_F_CTRL_VQ. It does not
> check the feature before acting on the status bit. A device that
> offers VIRTIO_NET_F_STATUS, does not offer GUEST_ANNOUNCE or CTRL_VQ,
> and sets VIRTIO_NET_S_ANNOUNCE in config space therefore reaches
> virtnet_send_command() and oopses. The same path is present on
> mainline.
> 
> One observed configuration is a device with MAC, MRG_RXBUF, STATUS and
> GUEST_CSUM, and with status set to 0xaa. That value has
> VIRTIO_NET_S_ANNOUNCE set. On mainline the failing path is
> virtnet_config_changed_work() -> virtnet_ack_link_announce() ->
> virtnet_send_command() -> virtnet_send_command_reply(), which hits
> BUG_ON(!VIRTIO_NET_F_CTRL_VQ).
> 
> The BUG_ON executes ud2 and oopses in the events workqueue running
> virtnet_config_changed_work(). This happens while the guest is
> bringing the interface up. A malicious device can therefore oops the
> guest, and panic it if panic_on_oops is set. This is a denial of
> service.
> 
> The virtio specification allows the device to request an announcement
> only after the driver has negotiated VIRTIO_NET_F_GUEST_ANNOUNCE, and
> that feature depends on VIRTIO_NET_F_CTRL_VQ. Ignore the status bit
> unless GUEST_ANNOUNCE was negotiated. Link status continues to be
> handled as before.

The real problem is that accessing the status bit unconditionally
means device can't use it for something else.

But please rewrite commit log not to be so verbose.

For example how is it relevant that status is 0xaa or that
MRG_RXBUF is set? It's not.


Post that, and I'll ack.


> Fixes: 586d17c5a01b ("virtio-net: send gratuitous packets when needed")
> Cc: Bin Yu <byu@xidian.edu.cn>
> Cc: stable@vger.kernel.org

And yes it is best to backport to stable simply because otherwise
it is harder to use this.

> Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>
> ---
>  drivers/net/virtio_net.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 5eef2c3..0e4e9f4 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -6369,7 +6369,8 @@ static void virtnet_config_changed_work(struct work_struct *work)
>  				 struct virtio_net_config, status, &v) < 0)
>  		return;
>  
> -	if (v & VIRTIO_NET_S_ANNOUNCE) {
> +	if ((v & VIRTIO_NET_S_ANNOUNCE) &&
> +	    virtio_has_feature(vi->vdev, VIRTIO_NET_F_GUEST_ANNOUNCE)) {
>  		netdev_notify_peers(vi->dev);
>  		virtnet_ack_link_announce(vi);
>  	}
> -- 
> 2.34.1
