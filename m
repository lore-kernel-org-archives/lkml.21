Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319452;
	b=C4s+OeWxonxAaRERLMsIMNDwm9XcuQeJgA0HfpCBH0T0J9J538G7e7017KXhPJ+A1H8j
	 xk9CdyMu5mjYNQvD0gGtin2ZSllIjqBfz4M68JRWIBEzxmbHCDaLSimwfRKrXxgjXzBa4
	 lT8iEFo0UwmABKzdWvOoNNMBSAgnJ6S+ccduskJGAhrkEfO5JMpGzWD2kSYhx1n7feIMM
	 N5hE/E1Nt/2K7sgq/VUtQvtSMLsKmQ9/jMv8yBciH1GdeCS7aWcLAHwuLVNKGdzEKAHHw
	 fVE920wbjnFW4WxAZ0tSeTtZRAzoWPWtuqsso2GKXbtnzMfNDcrkhJQcvoGJsWLcMjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319452;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZQ3czM6C2JOxxxle3p12Ars3p8vObi7I5+541ztQfLc=;
	b=OtUzfwrzcOA31T8KLToJPs7l513brWEHyPXD/CYaNSVmCz5YeBREB7dEyNkkxRk4XJfN
	 3Fjjk14gfZKFFL1KVLnFH3uBTKCGbozh+uvWZ+qGNAMqr6s+ICCcn8CoKDOTSFv5DmlDp
	 IPFktXxhrSVFyvTZcU73u8g0YcmTD/2NtfpCC+CLzJDtbCo84rYQAdKSXY2qkUu2zu2ns
	 UWxImN28ye0vBl9vORkGqwpJ3xj8UoZXKIQUclUzQV0RJzKbrzQwchf1MbUrXLngZKxw9
	 GuDUOFmOmDYCo9erZmiECa14bZHW1kivU6Nm64TLb4jUXoWcSG7pkBOnJnSTOieKfuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Otv5GTsa;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Wtx0rv3a;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A62606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A62606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Otv5GTsa;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Wtx0rv3a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797319450;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZQ3czM6C2JOxxxle3p12Ars3p8vObi7I5+541ztQfLc=;
	b=Otv5GTsatTG0dom0JV2b+uGAiKcVR8XNoOc7sgot3x7E1Q9YkU9CbNSa9IAbrbTj36y/Yb
	UXiBfJ0UNAqKDOwPKZqdHOxd4rAjvAYBdSxWaEJ2Mrgi0tMriq9MJKvHO+O8QvPUSHjdO1
	1E+jqu94146Xuvx5FK6mUFBdI3WTy/c=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-637-uK35IzbKOd6xLPnrgcuy3A-1; Tue, 15 Dec 2026 07:24:08 +0000
X-MC-Unique: uK35IzbKOd6xLPnrgcuy3A-1
X-Mimecast-MFC-AGG-ID: uK35IzbKOd6xLPnrgcuy3A_1797319448
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc3441999fso6214175e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797319447; x=1797924247; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZQ3czM6C2JOxxxle3p12Ars3p8vObi7I5+541ztQfLc=;
        b=Wtx0rv3aTARHhOgGhEiry3hPWXgtXZ85TS4zTBMOj+2SGNXhtCp7wFfS46NJuzZtpU
         rlTGPL+ObEuEcmPw4k9UWUM92c6N8nmgow2d0LgWBkVnQNlm5CsE4AL5ksKRJinDFi7D
         PO4fXh5Mw82cHF/+u3DMMDq9+IMPkWpVHSEcqhvhPDLyJRRrT6NP5tvD+ZuLdEfzi6Ob
         QkzXZK6mbRRxWabxyH46EOM8KpZkdVNE5RXnZmP7fz0hOwE6iDxZmxFKaQwsHoCgsq3M
         t8KNTW37UxfT7wDcRFA1Y20Rim2IGtUmjRe0fetB+aQWmXMc17beI/PwQbeTncy00l/9
         TiWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319447; x=1797924247;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZQ3czM6C2JOxxxle3p12Ars3p8vObi7I5+541ztQfLc=;
        b=bzE1NtYaC8A0CfOWnAMS9Ex1Dz0d4UuDx3zGHL87i+PWs0/XblmsP1I603ME3YdQ4/
         TDBIkcPEiSXMTQ71vLWbOjWxUQICpYKfsyEL19GUQqov19zeauV2RWLvgiolpVs88BrZ
         W/QI+ZkfNdoUmVYCiwWqZSz4Zn6POEcDEbuChvZdaB5iFXHnENaUItYqwC++mC0QteZi
         AvJXNz5EN7i9U9EPmzBTSJ5pDpv5ESnJU/tlmlG8TyIUHDWWo+0JK/ouwVC4MEfU5TsJ
         jEbi2S3Ldrk0DfYByHRkq212QcSYBEsNIPXp4xld+qGeBlOl103RnB/IXAWDhBspLgTD
         +lZA==
X-Forwarded-Encrypted: i=1; AL+hErGC/yVTzJmNkXml7lWc4FIV8Bj3bF/gQwLdYvGLRtS6BZfmBlxq8YOUVaYu2B3twEI8hD8FEr+6g3poxwQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5Mjtf84vI4jolHkKrbLJN9CjLhVp8K5Irhg6IJwzOJTVyrSAU
	SCDQHwdZs7kOVEAsQBzT4HbARoUUJxipk1nyhzTtpeuW50wXBCn6s7OTlMxOuTZ8PeyjfPrd4cf
	8VHASFOk73aJ3FG8t8NR834ltJod0A50RkEUa0X1Kg8apDkwyVH6PM8boZXSbU6PtGA==
X-Gm-Gg: AZFdTZef6zrSHSNwNmqpQyrrIjWxJsWLuADyb/cjj02DqUMeCfiIMBxrDpaxQg/A23D
	V2AMpdqw54EdedZWojrYXiho+Qg41G4oy4yk3A+ZENRtOC0Gbge2AcERWxwLu1Ih0VCoUVh0SH6
	xABtRI1PhqCMlry9jHhAhqS+3R+hPSj4A0S3/Pr0IOyYsSe0abFlbGg8hpOyF9P2nCQ/0alVmx1
	VhdgfG2ecaZcbCJ3Zzn+Gjk5iYaQ+tN5QEdcTL1/lDgbqMg5e+KuVYb6wU1UAQCcEDgaE79Jd6I
	Rk85cO4YF3QveE+6Wi7kkk2rVeY+/PUPuXLT7fiVMrn968XYgAlNPc66STinPeMd7Q1vtrK9J9S
	M890UdRp4C/6DT+KrJXZxKEGGb1YRgxOEL+ibNCP7Sw==
X-Received: by 2002:a05:600c:4f04:b0:4bd:8802:bf39 with SMTP id 5b1f17b1804b1-4bd8b66dd48mr25768155e9.0.1797319447367;
        Mon, 14 Dec 2026 23:24:07 -0800 (PST)
X-Received: by 2002:a05:600c:4f04:b0:4bd:8802:bf39 with SMTP id 5b1f17b1804b1-4bd8b66dd48mr25767705e9.0.1797319446762;
        Mon, 14 Dec 2026 23:24:06 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm54772075e9.3.2026.12.14.23.24.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:24:06 -0800 (PST)
Date: Tue, 15 Dec 2026 02:24:03 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
Cc: Amit Shah <amit@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rusty Russell <rusty@rustcorp.com.au>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, Jia Jia <physicalmtea@gmail.com>,
	Stjepan Poljak <stjepan.poljak@gmail.com>
Subject: Re: [PATCH v3] virtio_console: treat the ports as unplugged after a
Message-ID: <20261215022235-mutt-send-email-mst@kernel.org>
References: <20261214023313.477-1-zhaimingbing@cmss.chinamobile.com>
 <20261215030407.370-1-zhaimingbing@cmss.chinamobile.com>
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
In-Reply-To: <20261215030407.370-1-zhaimingbing@cmss.chinamobile.com>

On Tue, Dec 15, 2026 at 11:04:06AM +0800, Mingbing Zhai wrote:
> virtcons_freeze() frees the virtqueues, but the ports keep their
> in_vq/out_vq pointers.  If virtcons_restore() then fails in
> init_vqs(), the driver stays bound and those pointers dangle.
> 
> Mark the ports unplugged in the restore error path, like unplug_port()
> does: the buffer paths already bail out on !port->portdev.  Plug them
> back in on a later successful restore, make remove_vqs() idempotent,
> skip the freeze() teardown when it has already run, and guard the paths
> that dereference port->portdev unconditionally (unplug_port(),
> resize_console(), splice_write -- the latter even on a plain unplug).
> 
> Fixes: 2b8f41d84699 ("virtio: console: Add freeze and restore handlers to support S4")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>

I am confused by all the warring patches here.

How is this related to the issues reported by Jia Jia
and Stjepan?

> ---
> The bot review of v2 found the holes this closes: unplug_port() and
> resize_console() dereference port->portdev unconditionally, and a
> later successful restore never plugged the ports back in (in_intr()
> NULL deref).  The unplugged store is now WRITE_ONCE, to match the
> READ_ONCE in __send_to_port().
> 
>  drivers/char/virtio_console.c | 29 +++++++++++++++++++++++++----
>  1 file changed, 25 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
> index 69046ae583ba..9cc7dd98165b 100644
> --- a/drivers/char/virtio_console.c
> +++ b/drivers/char/virtio_console.c
> @@ -935,6 +935,9 @@ static ssize_t port_fops_splice_write(struct pipe_inode_info *pipe,
>  	};
>  	unsigned int occupancy;
>  
> +	if (!port->portdev)
> +		return -ENODEV;
> +
>  	/*
>  	 * Rproc_serial does not yet support splice. To support splice
>  	 * pipe_to_sg() must allocate dma-buffers and copy content from
> @@ -1205,6 +1208,8 @@ static void resize_console(struct port *port)
>  	/* The port could have been hot-unplugged */
>  	if (!port || !is_console_port(port))
>  		return;
> +	if (!port->portdev)
> +		return;
>  
>  	vdev = port->portdev->vdev;
>  
> @@ -1522,9 +1527,11 @@ static void remove_port_data(struct port *port)
>   */
>  static void unplug_port(struct port *port)
>  {
> -	spin_lock_irq(&port->portdev->ports_lock);
> -	list_del(&port->list);
> -	spin_unlock_irq(&port->portdev->ports_lock);
> +	if (port->portdev) {
> +		spin_lock_irq(&port->portdev->ports_lock);
> +		list_del(&port->list);
> +		spin_unlock_irq(&port->portdev->ports_lock);
> +	}
>  
>  	spin_lock_irq(&port->inbuf_lock);
>  	if (port->guest_connected) {
> @@ -1962,6 +1969,9 @@ static void remove_vqs(struct ports_device *portdev)
>  	struct virtqueue *vq;
>  	bool multiport = use_multiport(portdev);
>  
> +	if (!portdev->in_vqs)
> +		return;
> +
>  	virtio_device_for_each_vq(portdev->vdev, vq) {
>  		struct port_buffer *buf;
>  		unsigned int len;
> @@ -1987,6 +1997,8 @@ static void remove_vqs(struct ports_device *portdev)
>  	portdev->vdev->config->del_vqs(portdev->vdev);
>  	kfree(portdev->in_vqs);
>  	kfree(portdev->out_vqs);
> +	portdev->in_vqs = NULL;
> +	portdev->out_vqs = NULL;
>  }
>  
>  static void virtcons_remove(struct virtio_device *vdev)
> @@ -2188,6 +2200,9 @@ static int virtcons_freeze(struct virtio_device *vdev)
>  
>  	portdev = vdev->priv;
>  
> +	if (!portdev->in_vqs)
> +		return 0;
> +
>  	/*
>  	 * Block TX paths (put_chars, __send_to_port) before resetting the
>  	 * device and tearing down virtqueues.  This prevents races with
> @@ -2245,12 +2260,18 @@ static int virtcons_restore(struct virtio_device *vdev)
>  	portdev = vdev->priv;
>  
>  	ret = init_vqs(portdev);
> -	if (ret)
> +	if (ret) {
> +		list_for_each_entry(port, &portdev->ports, list)
> +			WRITE_ONCE(port->portdev, NULL);
> +		portdev->in_vqs = NULL;
> +		portdev->out_vqs = NULL;
>  		return ret;
> +	}
>  
>  	virtio_device_ready(portdev->vdev);
>  
>  	list_for_each_entry(port, &portdev->ports, list) {
> +		port->portdev = portdev;
>  		port->in_vq = portdev->in_vqs[port->id];
>  		port->out_vq = portdev->out_vqs[port->id];
>  
> -- 
> 2.53.0.windows.1
> 
> 
