Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226038;
	b=CZA0RWg3ZBDYnoVuVGw9pABx4Iae15mmZSFvInWG1knDHSR6hL8X38liLCyOBIw8nWPD
	 Sla+XCGOdiOet5niNbphho3DTADrDWBcHcrOrlZUDE3uHqEQYLTcWCHkNqTmEMsKr44xq
	 ZM+qr49ql1e7/xhrdO3A1Oivu2kaJYaZO6UMEoD6cYdQSUA4kpDCalfSfJ1KxLmWtqIBM
	 yZkoFlKVa3wPMwrW2Ixp3y+MY45GShOmbRlIq2+59pvk4peGJzOU5UUopP4X+5h0dLIJT
	 qCEJfMq7/j+eW9k8zCW3TcvkvyTbR8cRNAvTD8j0Xlles0T/kJnZLr9KFYBYsBlxKlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=q4tFh6yShJVbNzFdELsFS40dNnpfMyxE159AmcOZSfg=;
	b=cWlZIUoxC2fGD5YALb2azGq1+SSktHad9DMtS+N1+1+7oenEJBxHy4u2jE7Y6loN9WqL
	 N9XOV8XMeYdyPKhxekOIXtSEEQZlMo7XM/NWrUEukHrLNx68LJUugJF2QIf11d5vFNMtE
	 B430ODOJFJOQPDEv3pchdFun/PWemQF4PClDgXu1Gt1cRks42gwRP02EBjly/lR4O3tsp
	 yhw4fBvhwfuP8Mp5kNtYUSYh1hWhscsrLFzonXgHoLr/8rmvPKXwPyiSADFrPPPEvonZ4
	 E/iZsaZJZ1+AKOJx5S4kX6EzCABiGX8k3+EOkJ+sFb0N9PGpxGozeqVKj8z6UGG9Y+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=H7OeYwk+;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8A3606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC8A3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=H7OeYwk+
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9212a5a66f8so106596026d6.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796226037; x=1796830837; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q4tFh6yShJVbNzFdELsFS40dNnpfMyxE159AmcOZSfg=;
        b=H7OeYwk+ZCpO64RQPAjFgVA9m1P579XTpbxE+oa9AVFpzuJ4Lz5aYJV5+eZwYGjhO0
         1qCHLaTvykde7ehFOMPF8scJ1ZDR8FsgdLzeyOd+BegHiExyOmx/GIAIp4sw6WmL3lk9
         ZoBxhK2uk9cdVSIoJSR0cmFRmlaJXXCW6Gg48NIbRnRakrNzDOVSpTEB7ssoV/9YUYlu
         G57a0q4BpU3aetRm3caAAstcU+0rlN+9HjQRz2porDB7kOAB0vS0toCFDaj0C8w/Sqni
         EHo/gyCigLNeZ/aMp+pCJ2XY4585+U4iOo/VesxF5oQkz8TUYDzWzk5DW/ICdL/Gmb2i
         Ub4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226037; x=1796830837;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q4tFh6yShJVbNzFdELsFS40dNnpfMyxE159AmcOZSfg=;
        b=AuHzhFL2kEFmbe9Onm14BbzJrXLHZALWXrnzmxtulRsbiP66yUqCB76nwxYKAlDIMc
         0mfgIxpGBfEqD9QHb92c35lk5Rg1+4tXvKnT7vn/6mM1A0dJq+FYs+uAtbD/5IB3hszq
         lDjOAoFQxe9vPBnxJ+gamAN9ACoLCORvHnJQLhhrzLxK0G/hEBUM3+sV7aP882+f49tn
         m0Jy3OzgIbmE1fXoEU90XY6LOhdDOxH3o97e5Ah90f2+SrxUmK5IfcJI782uStnLSRMu
         ZvIHDpCUHo0MrpCXwTgz1coFP8oppnt5XTNhqmZKgBmKvSysBZ4qzDPrFzJzdqLbuf8B
         LReg==
X-Forwarded-Encrypted: i=1; AL+hErFNUyO5ujBq5xCizo2186rhq6FHw42R39GoxZC9VPU+q/1I7Sbxsb3pQT3bs07YoZZq8k7K30DHlNvIxpY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SwksILa3FwDYB03AHFb/H12OnNbX+ghDbiXs1TJ1SbgM+4Q3x
	Bytugkii+gjWhU8ZW/jfTokIIzrtYqNF76lv4ocsAazFl+TaKA8qXoRiLBumRpCnng==
X-Gm-Gg: AZFdTZfDeOOyFfoCPhtoMA2Asr84EBEHZ8swSJ1ltcEJiuqNwn7x+pf/Un5QxvABzI5
	QqD5tZvo1Cnx+KFj+9+xVZvdtsLMUDJBGbP7duYSoscfC36GSuKDsHLA+NOQhUgveduOmiczq6q
	R5d7Wb/uBVUG+lufV72eZevrBomtZkRJCBIIQ73BL7Nw2swHwv/vp6P/1khlp6rvU7Quj75rZeQ
	vF3P2NjF05ZvAQ+GAesz9h5eE+Z71edSBQFt9zEWpvN/tBjWXTHzy/H2gqV0GL+LtE3L4/wYZeU
	venZvLxi1IZ6NC+Y41ZgS/z0Ts/rs9UjfSTLcqj1dlbePySLLBaz9YIcylDcZfW6cwxycxtkR0E
	OM7XjnOiAWwiCeBfhq5rpnKzmGcIjXtTkir4KtEycw8o18vN51SrkZ028xoo3Q87M0FGVN1NaHr
	cluCw7au2fZfoK8OH4/QONv+SrYASektAPavlOERq1IL7exo/IOC5bItyW4zjF7pmmgMR/9cduJ
	tqnBBJoH1ZPdDms4MOqnqQ3XqpqzUXk3YKTcZlAFAcsK7ON0NASlbCA0j+f4DzZgcTp62JfK7EG
	CN5PJPC0J6YGjLWUISQRnZVxASXY5A0oawLIOAX51td0pD8=
X-Received: by 2002:a05:6214:320f:b0:921:3541:ed1a with SMTP id 6a1803df08f44-9213541f3eemr698653646d6.32.1796226036485;
        Wed, 02 Dec 2026 07:40:36 -0800 (PST)
Received: from rowland.harvard.edu ([140.247.181.15])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d383asm352252106d6.22.2026.12.02.07.40.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:40:35 -0800 (PST)
Date: Wed, 2 Dec 2026 10:40:33 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Artem Dinaburg <artem@trailofbits.com>
Cc: gregkh@linuxfoundation.org, mathias.nyman@intel.com,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] usb: core: reject SG URBs longer than their
 scatterlist
Message-ID: <c8227ea3-c381-4d38-bfc9-bc8311a87436@rowland.harvard.edu>
References: <20261202041214.97186-1-artem@trailofbits.com>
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
In-Reply-To: <20261202041214.97186-1-artem@trailofbits.com>

On Tue, Dec 01, 2026 at 11:12:14PM -0500, Artem Dinaburg wrote:
> A bulk or interrupt URB that uses a scatterlist can request more bytes
> than the scatterlist covers. usb_sg_init() copies its caller's length
> into transfer_buffer_length without comparing it to the scatterlist,
> and usb_submit_urb() does not check it either. xhci-hcd queues TRBs
> until the requested length is reached; after the final entry it
> continues from the last DMA address and length, so the controller
> transfers data outside the mapping. A USB device can cause this
> mismatch.
> 
> Reject such URBs in usb_submit_urb() so that every HCD is covered. The
> existing scatter-gather check is skipped when the bus has no SG
> constraint, as is the case for xHCI, so sum the entry lengths for every
> SG URB and keep the maxpacket check conditional.
> 
> Found and fixed with AI assistance.
> 
> Suggested-by: Alan Stern <stern@rowland.harvard.edu>
> Fixes: 86065c2719a5 ("xhci: don't rely on precalculated value of needed trbs in the enqueue loop")
> Cc: stable@vger.kernel.org
> Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
> ---
> v2: Move the check from xhci-hcd into usb_submit_urb(), as suggested
> by Alan Stern.
> v1: https://lore.kernel.org/r/20261201202438.32470.9674.04-xhci-sg-length-patch@trailofbits.com
> 
> Tested on mainline 19cc08c1a6a6 in QEMU (q35, KASAN): an emulated
> storage device that makes the driver submit an SG URB longer than its
> scatterlist now gets -EINVAL from usb_submit_urb(). 1 GiB direct I/O
> over usb-storage and UAS on xHCI, usb-storage on EHCI, and xHCI with an
> Intel vIOMMU showed no regressions. Built with W=1 on mainline and
> usb-next.
> 
>  drivers/usb/core/urb.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)

Acked-by: Alan Stern <stern@rowland.harvard.edu>

> diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
> index ae0d61b5081f..2a3b317f2de8 100644
> --- a/drivers/usb/core/urb.c
> +++ b/drivers/usb/core/urb.c
> @@ -493,13 +493,24 @@ int usb_submit_urb(struct urb *urb, gfp_t mem_flags)
>  			urb->iso_frame_desc[n].status = -EXDEV;
>  			urb->iso_frame_desc[n].actual_length = 0;
>  		}
> -	} else if (urb->num_sgs && !urb->dev->bus->no_sg_constraint) {
> +	} else if (urb->num_sgs) {
>  		struct scatterlist *sg;
> +		u64 sg_len = 0;
>  		int i;
>  
> -		for_each_sg(urb->sg, sg, urb->num_sgs - 1, i)
> +		for_each_sg(urb->sg, sg, urb->num_sgs, i) {
> +			sg_len += sg->length;
> +
> +			/* Some HCDs need whole packets in every entry but the last */
> +			if (urb->dev->bus->no_sg_constraint || i == urb->num_sgs - 1)
> +				continue;
>  			if (sg->length % max)
>  				return -EINVAL;
> +		}
> +
> +		/* Don't let the HCD transfer past the end of the scatterlist */
> +		if (urb->transfer_buffer_length > sg_len)
> +			return -EINVAL;
>  	}
>  
>  	/* the I/O buffer must be mapped/unmapped, except when length=0 */
> -- 
> 2.55.0
