Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057489;
	b=D3+/rUCiCRj3dywXjgkHVDdaksS52+zwG583u4uk5jfyT7XB2Z2/J0UWwaeaZDImc8aT
	 PzEvfWm9TwLs82ptcw/G6D+NfOTfWm7xvEzaLoPcLPpTDgRDiWV+SlVLETtLfUlEevxAQ
	 FwnW8HbJHvO8T27/3HBjndN6LC7sW+Vb07uhyXR9xXdy3hv1abWBbnX8auVwyzEOenC1l
	 CdrGKrt4SmmG2uqH24x3dB/dMAfXOcvXnVGggu5xtfwn/cg7Hma6BJtsU75KpxmPam2ST
	 OtLzUyJCxLQOWNB/fgoXnql6iD3MBR/jz9YJ/jvXwA7NWVGjdaEJ1PF8KkPJ59ivu2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zGVy0mURIyj1HGYbtecLITlIuJ4KxhMiWmb1tMBE268=;
	b=J2Dsa7wcYRgVN9gWqs9Hqqe6Cz6gejAQR/+wXYF965nWrhKv3h+TFEBNbNETvH7ITYmr
	 Avp/XeP7Cc+YcnNaV7oK4tnyREQ/VRdTp79cTDXigslAkmg7c1D+Ix5h3kp8OxdtPqOod
	 kx8HVP820z4igYrUo/pnMZgzSTuV0Vce5D74l/uIBpZepVIxMgFoUUHOfReYlJSxx0q6a
	 BO7/sQsD3L3Yd6Skkc6jH4XrdfR/8twyhdhkezKfHzCEJIBhVEbloJcDH/ipHdZ8iYO10
	 zR9wEdXCUxkBtvdiu/5GoqAfTLKvdsC+RIWLt7Nf04Pd9T5hdkgtLj8GT7SJAjVNoiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=obVUQGPG;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8194D606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8194D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=obVUQGPG
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-926556efd5eso10771446d6.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:24:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798057488; x=1798662288; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zGVy0mURIyj1HGYbtecLITlIuJ4KxhMiWmb1tMBE268=;
        b=obVUQGPGg3o62chlPB2a+jpu3wlffC1soEvP11foxAU2Ranhp1kooS1J17eSpezz4L
         Yq2rBSvIeBT+SDnEL1MDDqc1WML4UBksvKDt4VGJ/1sT8DuV27QI9GigsU5VR844uY51
         RAuPUQqkwXjIIQF0qeql/VXrnnTAHBlz1IrDK4nRMVJUM1o6hGmfmfWWqbqytc+tOOut
         CgaPl+G5jGG4AVZj+PSWmVvdliiaFIwhS0p7cYKREm0pe5eJQi62kkP0ldswG/F87A1W
         k+QArPzdxXOSlsxuq49nC8QASENP3hWDa5QxURMtcv3DkYc8uLeWMTdemzmtOzmT+iKE
         S9Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057488; x=1798662288;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zGVy0mURIyj1HGYbtecLITlIuJ4KxhMiWmb1tMBE268=;
        b=D3fSIM9to11GX4aiaf2OUphETlLkMm6L4Vmv24tY/blv72Qpsp337XxVEIyDw4Y2yf
         Hnqkr+TtPz0R02pDhfm0DQDCvwl3pGiWnUxOk5rJ8AlbibecjgPVxQIlITbkKqG/gI6k
         FNo+2/4SSVLMiW4kI0qjl2AkogKcGv+DF3E8kvzKmWja7i6cqd630fn4u52TH3XzdXEc
         UGFScPMwjIje7N1RHOHbOq2WOV1JaVi3HfiMOhVouGTYVBXYzH3f3dhFgiE/y6zj9/My
         Xdop0AqyV9+fMyGPXAoQ7yQsodHFAziAly/fL+EGei4WrSmZ1TWfHsLMrMZM6wpLo5kd
         VQRA==
X-Forwarded-Encrypted: i=1; AL+hErHDpiuNancrKuomz8zIhFGwsWx6iK0ws446SNhuBh/y2KlX7mMxuMT+SYUyX/X3hRf4+3CTGdiSKhg/hlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHmae/UWqb6F24nDT0y3+N40pQSayfEK2phR/IC0GKRarWdcl7
	mVOeSy/5MgG7SAfVK3NZNKlttDz1unWtPHiBMHH3PH4gLbiabVTDCamwJ//kwFzL4w==
X-Gm-Gg: AZFdTZf6Z82CXu88ZxFj8VP4asNMBhwRPBusGGK3Jn6W+5LpmLjfUbfg02gkLupWnHS
	xSN82Mp2LAaA0wu9gLhA4ilWCHnEe8zXYfWvvkt9vDK4V5KiBQMkitV7SgcOedqx91pUujeg7mh
	yvu1e7z1l3lxiyrUEN8hfdMFps3Nwlvt7Dnw84JOi4urCe9y0xARPANqqCyir236RjsDB//sObf
	WkhdkFPEYQgB0NaFKpy2iLfPAkAK0UoJFnCyf4A7mzJbo9+/Kd3wLyvL8u3hgQE0CXB6Afl8fw5
	8+FKyQ+L8qSH7e6WaOJCKNxaT+XbTEB0Sp8Pz/+AhDt01UmFOTegBcsek79wmfy0Kzn74qRis/c
	EOmkvx6rX+WNCBBiJ4NAor05Ny5enDp9WGWkPTrxFHEcWdkNRTACjZpC9F6mroqedfZbE8ojpQG
	AghD6qY4yC1ndK8aqITGzZR+ZzwyRgz3JbWcNdMXiUNJPq/J23a/9EY/S0T7Bn1heWzvbVwHGKK
	b5IgMQ7prNn8NeeVGhicAdhn9qsQuUrrUNAcU2dGhaR9+dKVpFjXJSgR2JQ/NAiXZ9BrVbLfB91
	/lE1t7ODDZpqw4Y4HMvJA62IKcxNvBicJVLIKf9BiaxmTcpZlGnRQgaS82PMfuvXhkxskb4xddO
	HavhA/xe82XY2Eu4vZg==
X-Received: by 2002:a05:6214:c4c:b0:924:487e:d783 with SMTP id 6a1803df08f44-9249fc5ac32mr127314706d6.3.1798057488363;
        Wed, 23 Dec 2026 12:24:48 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef37f30sm113912316d6.33.2026.12.23.12.24.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:24:47 -0800 (PST)
Date: Wed, 23 Dec 2026 15:24:45 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v11 5/6] usb: gadget: gadgetfs: prevent ep0 event counter
 underflow
Message-ID: <a080914e-b26c-4c54-838c-6398d0f4ebc7@rowland.harvard.edu>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-5-a3b194680dd5@gmail.com>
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
In-Reply-To: <20261212-gadgetfs-ep0-v11-5-a3b194680dd5@gmail.com>

On Sat, Dec 12, 2026 at 11:41:19PM +0900, Jing Lin via B4 Relay wrote:
> From: Jing Lin <kayano050408@gmail.com>
> 
> ep0_read() snapshots dev->ev_next, drops dev->lock while copy_to_user()
> runs directly from dev->event[], and subtracts the snapshot afterwards.
> A concurrent disconnect, connect, setup, or another reader can reset,
> deduplicate, or consume the queue in that window.  This races on
> dev->event[], can drop newly arrived GADGETFS_SETUP events, and wraps
> dev->ev_next if the queue shrinks below the snapshot.
> 
> Dequeue the events into a local buffer and update dev->ev_next before
> dropping dev->lock for copy_to_user().
> 
> Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jing Lin <kayano050408@gmail.com>
> ---

This patch seems to be fine.  Probably because it addresses such a 
limited and well defined problem.

>  drivers/usb/gadget/legacy/inode.c | 27 +++++++++++----------------
>  1 file changed, 11 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
> index 11a15040e..e0657b395 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c
> @@ -1278,6 +1278,7 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
>  scan:
>  	/* return queued events right away */
>  	if (dev->ev_next != 0) {
> +		struct usb_gadgetfs_event	events[N_EVENT];
>  		unsigned		i, n;
>  
>  		n = len / sizeof (struct usb_gadgetfs_event);
> @@ -1292,25 +1293,19 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
>  				break;
>  			}
>  		}
> -		spin_unlock_irq (&dev->lock);
> -		len = n * sizeof (struct usb_gadgetfs_event);
> -		if (copy_to_user (buf, &dev->event, len))
> +		len = n * sizeof(struct usb_gadgetfs_event);
> +		memcpy(events, &dev->event, len);
> +		if (dev->ev_next > n) {
> +			memmove(&dev->event[0], &dev->event[n],
> +				sizeof(struct usb_gadgetfs_event)
> +					* (dev->ev_next - n));
> +		}
> +		dev->ev_next -= n;
> +		spin_unlock_irq(&dev->lock);
> +		if (copy_to_user(buf, events, len))
>  			retval = -EFAULT;
>  		else
>  			retval = len;

I guess it really doesn't matter that the events get consumed even when 
copy_to_user() fails.  Not much we can do about that, and it shouldn't 
happen in the first place.

Alan Stern

> -		if (len > 0) {
> -			/* NOTE this doesn't guard against broken drivers;
> -			 * concurrent ep0 readers may lose events.
> -			 */
> -			spin_lock_irq (&dev->lock);
> -			if (dev->ev_next > n) {
> -				memmove(&dev->event[0], &dev->event[n],
> -					sizeof (struct usb_gadgetfs_event)
> -						* (dev->ev_next - n));
> -			}
> -			dev->ev_next -= n;
> -			spin_unlock_irq (&dev->lock);
> -		}
>  		return retval;
>  	}
>  	if (fd->f_flags & O_NONBLOCK) {
> 
> -- 
> Git-155)
