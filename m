Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499506;
	b=XOiDmaErOp03NVGL9gHOOlol4IdTCfHUFbQbqcVDM86cp1J+vCSaCVCywZV3hdarDjkQ
	 OSxmjYJ2l7EvEhW5k0Zjj13kxYau1Glpq99j2Cg15UmlJ25Ms6/4UUpKdBUVy8Ua2YphF
	 QwpxCA1sTGP2/JDflaZlsQnfbLpERHBqO/OwmEU63w2GFEFlzZ2iHBLkj+RQ6D/PCAk0e
	 PUs0cT5inQcxXJiJBlPsDOdbe4EE5NN/MsX0RRPZClsqaTKLKW7P8/n0ui1S1UwrBK5HB
	 z6OsvrNXKzgkoBeYlupf+6aD51iocoHlZUTXSTuO6MVgqMy4QA8PkbJc6vSvgH/kGag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499506;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A6f0pDbB7V5IpY+PMo1yizA6oHDk/5J6I3VinZK3/xM=;
	b=d0cUTUeCXG2C6lJvCopqkX6RzxdKhlDiPJjhfT47v0BdfJqAVjFz0s7LVV9VKvn7IIV2
	 iHGC92K+H75fY+Av9Xsa5btYBLhIFwXCClDNBUza5fcJu2PoUCFOTIr7B4hW8LHizMbv3
	 Vix0ARDmCYWSc3iUyoGehMrFKSO235KiisDjVafpaPGA37liTFMVYqCX5KEn5ptT++U6e
	 dICvolZkWpXv6Z+6o/l3RpJzI62H7qJo7fKcFH40/VmRV1i23iYgAnsT4HlHUFRCSuWqY
	 SnkwDNCvKS2tVKlIUFQU0kpUK4aR07wsANMWMIzE2b2UvCDtkg7RDvMiG+CdHWFPyNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NLjc6DxJ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GSjpJSPp;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1861C606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1861C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NLjc6DxJ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GSjpJSPp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797499502;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=A6f0pDbB7V5IpY+PMo1yizA6oHDk/5J6I3VinZK3/xM=;
	b=NLjc6DxJpXqHO0BTyDRMS0SVSOMmtGKw1Wod5To3+Qk7WkWYG9IqRGtA/4esjOtgPLZAPV
	ozFu8bJqQy72oVMD5YBhzDUerR7R3F+TljxEFPCVQ3k9/1KgipksQRRS3J0ZcbpEp6nXfd
	Z47XR2zo9Z22lMj+7ggYLfiP/N3bCts=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-648-MrVBluE1M6y5SQA1Hcew4A-1; Thu, 17 Dec 2026 09:25:01 +0000
X-MC-Unique: MrVBluE1M6y5SQA1Hcew4A-1
X-Mimecast-MFC-AGG-ID: MrVBluE1M6y5SQA1Hcew4A_1797499500
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4eacb184f89so348327f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797499500; x=1798104300; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A6f0pDbB7V5IpY+PMo1yizA6oHDk/5J6I3VinZK3/xM=;
        b=GSjpJSPptQGNnskGsRhhJ/Cn0VTy9M0/8sB7M15/8UxeR/KKtK1nzHgNwMYj4j8pyo
         hk6QL3FofOLLVEEdftGGmQ8HglJ7AgUdcGYZZ3lh2x0d92jrNN0xNYbVpkt9Tv84Fi5Q
         eHa0cAug9gczaRdb45NPDzs2MsekvcAx265NwxkXHJOTHTsD39Qd11aZWSMNw4And4IX
         wQybONvCdzsVjUECrRZ/DeTG9Oo/DFQ+nPdGAuLHzq2hqoBVtzVxISJ+uhC1Ww2+iXHt
         n/BVe8zDQ5DLRiOHtWaajBLTj8TXkwUXQsw4jY2nVmeuD3x2XmDFZsQd3a89yyj7CkOS
         5BmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499500; x=1798104300;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A6f0pDbB7V5IpY+PMo1yizA6oHDk/5J6I3VinZK3/xM=;
        b=W1pxPS5f/TG5ra1EoEiYSaDzKnV7/5YrX3Qgo5ivu375HAw1DdaxV9B07rzvJYcFs+
         Cb+wTrMNpJAUtUDvtJIGq0/x/HuitE1HGnoJ0EbgZvOXfzp3Cah8eeR3OXclSVnVtthK
         XpVVGl9u+zqK45OImWVziLVblvIFEg9VS212SsTn51hYqJtm30qcnCeRCpKeJBsKSr9i
         xjODgr6MYXnKLSMX0par+AGap325H/as0fSrQBXR6HTaFc6B0f2xKQ16jOLjr6hZA1Dn
         dwG52bFSaQA+pwDJuDrmvo5g5G6Gn8Y8I8HbinpXBRKT4CJ0olhty0nGfksC+HWsa67c
         kvDA==
X-Forwarded-Encrypted: i=1; AL+hErFfvekBvxV39aL0Th+XKZO7ubK4eE7fCg2xjZuSVVeHcb2ZAk+stprQT4ULeDHYPQ/oYS8thqOypg/omnc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7IGMyrUzwld37SoGuBO1OMXFNpjujvPfBIp0Wa3wAYmxn3VUF
	KkWSlDlXmxVu/PTiIUD05GuM7x9LZ1RPHfLyj5rhYZeedO12hpkOi16OcINdeX63lI2HL8BipBC
	EdYwAFYsFE+0IVrz69q+9evRrRrVeGmSqnGsnhJ29NST9omiEZJLloMqiJ+uxMMYNxQ==
X-Gm-Gg: AZFdTZdehd5XiAjE5QLdByzWwkBLQKba+YuPEiXzLrqkW1ksGT8jt0mo1nESXXKi1+X
	26jsnJ+ReljOXcUdDlKSECKCtSL56FxuC2f0ECiH66iQ4gkPQ5JW8fcJ/qvD+JGWMOLZTXYYj7i
	pMY/ZbjaysvjXv7K0i3E7Bbi+EV2oqb/zY+pKCdUyxHo/PlqBBZbvRKOPQdr2IiPYcKsllI5HF9
	YQwqS4XWpwzhM1/Uz3snPC8TSs8GMsll4BFTcYYWZeTOKB+psjuW4DFjqqXDtxcuw05yzoooVW3
	KXfepLzSQXWK+Qt1Cz3m4DCN1dASvL4d7nR8zDW07sf4A59zhcqpB48ltaRdTFme/BtGFxEkNvC
	nB+eUZpVBpfVTde1vq7xtinvAlXyHGv2/Y3BqYQp3mYxZpnJm4TB6
X-Received: by 2002:a05:600c:5247:b0:4bd:8377:c230 with SMTP id 5b1f17b1804b1-4bd9df451c4mr21313865e9.4.1797499499593;
        Thu, 17 Dec 2026 01:24:59 -0800 (PST)
X-Received: by 2002:a05:600c:5247:b0:4bd:8377:c230 with SMTP id 5b1f17b1804b1-4bd9df451c4mr21313285e9.4.1797499499028;
        Thu, 17 Dec 2026 01:24:59 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348a0basm87028295e9.2.2026.12.17.01.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:24:57 -0800 (PST)
Date: Thu, 17 Dec 2026 04:24:54 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Zhao Gongyi <zhaogongyi@bytedance.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] vhost_net: make the XDP batch path drop bad TX
 packets like sendmsg()
Message-ID: <20261217040410-mutt-send-email-mst@kernel.org>
References: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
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
In-Reply-To: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>

On Tue, Dec 08, 2026 at 11:58:38PM -0800, Haishuang Yan wrote:
> With unlimited sndbuf, handle_tx_copy() batches packets as XDP buffers.
> A packet that vhost_net_build_xdp() rejects with -EINVAL or -EFAULT,
> e.g. one with a bad virtio-net header, is then retried forever and the
> TX queue stalls, while on the sendmsg() path tun rejects the same packet
> and vhost drops it.
> 
> Drop it in the batch path too. -ENOMEM still falls back to the single
> packet path.
> 
> Found by code review. Tested with a bad packet followed by a good one on
> /dev/vhost-net: the queue stalled before, both packets complete after.
> 
> Fixes: 0a0be13b8fe2 ("vhost_net: batch submitting XDP buffers to underlayer sockets")


More like dc9c9e72ff3b?

> Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
> v2:
> - Drop patch 1, the oversized frame is now rejected in tun [1].
> - Reword (Michael, Jiaming), add the missing \n (Jiaming), remove the
>   vhost_tx_batch() call before the drop (Sashiko).
> 
> v1: https://lore.kernel.org/netdev/20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com/
> [1] https://lore.kernel.org/netdev/20261208064041.21819-2-zhaogongyi@bytedance.com/
> 
> The issue was found with the help of an AI coding assistant.
> 
>  drivers/vhost/net.c | 9 ++++-----
>  1 file changed, 4 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 4b325e771645..438a0ef11a75 100644
> --- a/drivers/vhost/net.c
> +++ b/drivers/vhost/net.c
> @@ -824,11 +824,10 @@ static void handle_tx_copy(struct vhost_net *net, struct socket *sock)
>  			err = vhost_net_build_xdp(nvq, &msg.msg_iter);
>  			if (!err) {
>  				goto done;
> -			} else if (unlikely(err != -ENOSPC)) {
> -				vhost_tx_batch(net, nvq, sock, &msg);
> -				vhost_discard_vq_desc(vq, 1, ndesc);
> -				vhost_net_enable_vq(net, vq);
> -				break;
> +			} else if (unlikely(err != -ENOSPC && err != -ENOMEM)) {
> +				/* Bad packet: drop it, as sendmsg() would. */
> +				pr_debug("Fail to build XDP buff: err %d\n", err);
> +				goto done;
>  			}
>  
>  			if (nvq->batched_xdp) {

The only issue is that we have an existing buglet:
sendmsg failures are retried but they increment the
dropped counter in tun.

With this, it will happen more on -ENOMEM.


How to fix that? Probably a sendmsg flag saying "do not increment
on ENOMEM"?




> base-commit: d7125270506fc835861b11c289d2202fea9fc777
> -- 
> 2.43.0
> 
> 
> 
