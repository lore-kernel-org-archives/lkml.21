Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827683;
	b=4ujklrKxVMQUbA1e9tBMsICRMHLIcc/SmKsxRcaupv45E7WXT/0kgPuurA/6W+m9mFM8
	 PmSpcgALVZ5qf+GPM9Ov7xoI/ivJMrwgXaffO2HeNhRX7+wtkc2kQak79pkRbm3VAeepm
	 sxhVUbgo4SIiQiHrvZ1MQ0lT5A6zfe5hRkUhfIoedMQgT6biA2xRUzfTwSk8HE0CcSPaz
	 imR6UQw7MSH1w2iqWVvmTtmBsYlu6nCewTLfss7MjVsaMZzJSFrONKerRPcY/Mckzdtv+
	 q3/GEPgRBm2OtUqyjH8eZxFZi9FtKipJCafvcWBrZCDe6lEJBtgErKHaqSaNK7f7DfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827683;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qUSLpn5kKUxqiyUCgY61x2lYHy6mphb9wQ1RH3rGZnk=;
	b=3/XY+l9PKZDD7C+uZmZpOzcgwxolUh9ogDQXNv6u9nBWaUqW2cyUja4baRVyIPNZW0Ju
	 h3LyJU5YNSDs5fXuClIC+Q27GF86cQuPTjtJarFMqK1rk3vMF8G2kbNN11Z9Xr0bSHM8Z
	 5W6/1XBtL4IIu/LYxCF2mssXk5mQ5Uvtyt00Fv81g6O4d6pFZ+2e8T4RsHuu5nW3KQ3fy
	 Y2CJQ2aWjN8u3/2KAblXMhESywxcpozGJ7DVpnZgr6DN1S6QY4VmykqgDvtImvBBI8Wyc
	 t1E3tNm7NkQzvvApEcaxan0u5XSykms5kOo1b2b70tEWiSyGXF0nRHxaG6mR12X+h2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YGG965le;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IDNg5YtM;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A5F606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21A5F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YGG965le;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IDNg5YtM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796827682;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qUSLpn5kKUxqiyUCgY61x2lYHy6mphb9wQ1RH3rGZnk=;
	b=YGG965lejQAyWEs4PJkJvdJ3n4qCiD1A6Dwhk2MseFrBl0N6uBFcnRZ/n+xlNfqlNT88Zb
	pRHyOPUvMURvyaMZYMXpCdQ0xLzS1ZUOQwhTP3ZsMmXUqko+wajsDGX4DEglD6TLkFyF0t
	qXT6qf3Qxgy7JaJlTKM38d9CsO9oaNA=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-28-sXGZhLJ7PXaqvd1ENW135g-1; Wed, 9 Dec 2026 14:48:00 +0000
X-MC-Unique: sXGZhLJ7PXaqvd1ENW135g-1
X-Mimecast-MFC-AGG-ID: sXGZhLJ7PXaqvd1ENW135g_1796827679
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a16dc2323cso8954075e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796827679; x=1797432479; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qUSLpn5kKUxqiyUCgY61x2lYHy6mphb9wQ1RH3rGZnk=;
        b=IDNg5YtMLYGCLSAO9FRnBJX0saOPyw72IogEKs+mD3iIZ9p+9cw6fGsUogEurnm9Z/
         BTIxKh9gORVPw0Id0cUluFRFV/dZERgfwMBmPlGjRI3Qi9LV+328EbbZqCoVOpRWqwL5
         vUEbz8R57ltDUTo1gik4475dkAToKK0XDDX2X6tRe6NzB/m/SmfglbTF4hrWx/8z/lPh
         yWy4utwqF+M9sd9+ncn5REgQe1FwOb56gZcyAtN2ar4tbn6JHh//DIO68okNPUDz7pkG
         +R24D42Tn78n/Cp5eMFHLPU3uElYWY246H54uzf6VemLW+1JcL7DL8VKi7VQ0eZJ78Lh
         ykUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827679; x=1797432479;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qUSLpn5kKUxqiyUCgY61x2lYHy6mphb9wQ1RH3rGZnk=;
        b=oDd2f4anC6t1NEbioYH5A2xj+F/XQyfAcYcfv912cqv0j2xnMCd1bGF0eq/iWkeSPJ
         LPoygL6edbLVOx4MZhnL9l9YrfPlNPyWoa45qtwOkH5JdFkmkA6gKxneyiLoeAv99KQL
         BzhiOJK8OUb/N4R/eHJv/OwrazlHf3C77ww8ONem76dRD7lgtsEeJqfTnSnQCdsKbYSD
         +a82fx09E5v6RaONopAOOon4hh08WjlNM6NGStITYW5Zf21w9fZbAjG1B8TfGcDuqsRB
         bLBYKM9qTH0W8gryuAnZV2YqWnp2v98IbRXgYYkIgo4i+rKB7IObDRtIU89eSeAcfPxA
         SAlQ==
X-Forwarded-Encrypted: i=1; AL+hErHQaRwvUTff9kRgncg5PCmRlYuYXctbRqrJqInT5Auo6jpzT7MAF3rC+p2dEXfiE8900oiBQTo5EeUDPME=@vger.kernel.org
X-Gm-Message-State: APuU4Z93pJDJV0IUBtpRfrvNXQB+ETecEvW1zQp6VZujs30JGP54NUus
	Ix9WeNWQaV6C07TscHBk4Sv3Nnfn66G4fVS5hOPyRc0MnEp2J8oCU2xRBiKGPsBXNPWyoDNqvcR
	BVKoHyuI2CoULHRHR6KarFlP1QYzZkJ9a4IwpiNfyDlXIwgfyNnrxt5h7Y9MryXLwzaLzzWwYHA
	==
X-Gm-Gg: AZFdTZf3zqqGHKDu8VhOehk1hJQPLTnz7kFcDu7yanLXvDAN8eYZ5is0XB5ltbBJnk1
	BFF9NqI3GJf9q7zChFlxPihwnfNaMGJYj8cVsAyzI0mDlVr0ArO8ecghOcOLxymoM9kG6opc/6G
	hcqewsQwcFKY7Q5xZA2u+qsrokuvTIOVJN5KeQFZB0sd4n4xrbxasUH2CjRrgm79SpCIUk1GjJD
	3StgVE/vsDqrh834/zsY5BlThZahDe41QpEfhkq3CfrbqUrXs5pjlGZwXNND++Gk6azOjUxyzK3
	UW9pc/I4onMBaXYDwVbxk0cPEUd6InvoStVXYSHQYYkOMVVbEgR6jYDFNgJDYkw/h/zCHrSYWZd
	Rwh7nhr51X2A+fR8dBRoiDBwdwZ5YWPm08IipDhnM
X-Received: by 2002:a05:600c:698c:b0:4bb:ef0d:80ea with SMTP id 5b1f17b1804b1-4bc0ed14adcmr56185975e9.8.1796827678770;
        Wed, 09 Dec 2026 06:47:58 -0800 (PST)
X-Received: by 2002:a05:600c:698c:b0:4bb:ef0d:80ea with SMTP id 5b1f17b1804b1-4bc0ed14adcmr56185645e9.8.1796827678183;
        Wed, 09 Dec 2026 06:47:58 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11c83ca8sm40450195e9.1.2026.12.09.06.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:47:57 -0800 (PST)
Date: Wed, 9 Dec 2026 09:47:55 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: physicalmtea <physicalmtea@gmail.com>
Cc: amit@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] virtio: console: fix use-after-free after failed restore
Message-ID: <20261209094722-mutt-send-email-mst@kernel.org>
References: <20260416233753.134082-1-physicalmtea@gmail.com>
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
In-Reply-To: <20260416233753.134082-1-physicalmtea@gmail.com>

On Fri, Apr 17, 2026 at 07:37:53AM +0800, physicalmtea wrote:
> From: JiaJia <physicalmtea@gmail.com>
> 
> virtcons_freeze() tears down the virtqueues through remove_vqs(), but
> remove_vqs() only deletes the virtqueues and frees portdev->in_vqs and
> portdev->out_vqs. It leaves port->in_vq, port->out_vq, portdev->c_ivq,
> and portdev->c_ovq pointing at the old queues.
> 
> Those stale pointers survive a failed restore:
> 
>   virtcons_freeze()
>     -> remove_vqs()
>        -> del_vqs()
>           -> vring_del_virtqueue()
>              -> kfree(vq)
> 
>   virtcons_restore()
>     -> init_vqs()
>        -> virtio_find_vqs()
> 
> If init_vqs() fails, virtcons_restore() returns without rebinding the
> per-port queue pointers. Later get_chars(), __send_control_msg(),
> control_work_handler(), get_inbuf(), reclaim_consumed_buffers(),
> __send_to_port(), fill_readbuf(), and splice_write can still reach those
> cached pointers and trigger a use-after-free or Oops.
> 
> A fault-injection-assisted hibernation run that forces init_vqs() to
> fail reproduces this as a KASAN slab-use-after-free in
> virtqueue_disable_cb() from virtcons_freeze() on the subsequent PM
> path.
> 
> Clear the cached virtqueue pointers when queues are deleted, guard the
> direct queue users that can still run after a failed restore, and make
> queue-less open/write paths fail immediately instead of sleeping or
> succeeding against a broken port state.
> 
> Signed-off-by: JiaJia <physicalmtea@gmail.com>

Seems way too intrusive. No simpler way to handle this?

> ---
> Runtime evidence from a fault-injection-assisted hibernation run that
> forces init_vqs() to fail with -ENOMEM:
> 
>   virtio_console virtio1: virtcons_restore: init_vqs failed: -12
>   virtio-pci 0000:00:02.0: PM: failed to thaw: error -12
> 
>   KASAN report: slab-use-after-free in virtqueue_disable_cb+0x20/0xb0
>   Read of size 4 at addr fff000000417c848 by task virtio-console-/1
>   The buggy address belongs to the object at fff000000417c800
>     which belongs to the cache kmalloc-256 of size 256
>   The buggy address is located 72 bytes inside of
>     freed 256-byte region [fff000000417c800, fff000000417c900)
> 
>   Call trace:
>     virtqueue_disable_cb+0x20/0xb0
>     virtcons_freeze+0x1f8/0x208
>     virtio_device_freeze+0x98/0xd0
>     virtio_pci_freeze+0x28/0x60
>     pci_pm_freeze+0x94/0x1a8
>     dpm_run_callback+0x118/0x4e0
>     device_suspend+0x210/0xa40
>     dpm_suspend+0x258/0x628
>     dpm_suspend_start+0x78/0x88
>     hibernation_restore+0x28/0x188
>     load_image_and_restore+0xd0/0x118
>     hibernate+0x2cc/0x430
> 
>  drivers/char/virtio_console.c | 57 ++++++++++++++++++++++++++++-------
>  1 file changed, 46 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
> index 9a33217c6..05887bdb5 100644
> --- a/drivers/char/virtio_console.c
> +++ b/drivers/char/virtio_console.c
> @@ -464,6 +464,8 @@ static struct port_buffer *get_inbuf(struct port *port)
>  
>  	if (port->inbuf)
>  		return port->inbuf;
> +	if (!port->in_vq)
> +		return NULL;
>  
>  	buf = virtqueue_get_buf(port->in_vq, &len);
>  	if (buf) {
> @@ -547,6 +549,8 @@ static ssize_t __send_control_msg(struct ports_device *portdev, u32 port_id,
>  		return 0;
>  
>  	vq = portdev->c_ovq;
> +	if (!vq)
> +		return -ENODEV;
>  
>  	spin_lock(&portdev->c_ovq_lock);
>  
> @@ -583,8 +587,8 @@ static void reclaim_consumed_buffers(struct port *port)
>  	struct port_buffer *buf;
>  	unsigned int len;
>  
> -	if (!port->portdev) {
> -		/* Device has been unplugged.  vqs are already gone. */
> +	if (!port->portdev || !port->out_vq) {
> +		/* Device has been unplugged or the queues have been torn down. */
>  		return;
>  	}
>  	while ((buf = virtqueue_get_buf(port->out_vq, &len))) {
> @@ -603,6 +607,8 @@ static ssize_t __send_to_port(struct port *port, struct scatterlist *sg,
>  	unsigned int len;
>  
>  	out_vq = port->out_vq;
> +	if (!out_vq)
> +		return -ENODEV;
>  
>  	spin_lock_irqsave(&port->outvq_lock, flags);
>  
> @@ -684,7 +690,9 @@ static ssize_t fill_readbuf(struct port *port, u8 __user *out_buf,
>  		spin_lock_irqsave(&port->inbuf_lock, flags);
>  		port->inbuf = NULL;
>  
> -		if (add_inbuf(port->in_vq, buf) < 0)
> +		if (!port->in_vq)
> +			free_buf(buf, false);
> +		else if (add_inbuf(port->in_vq, buf) < 0)
>  			dev_warn(port->dev, "failed add_buf\n");
>  
>  		spin_unlock_irqrestore(&port->inbuf_lock, flags);
> @@ -777,6 +785,9 @@ static int wait_port_writable(struct port *port, bool nonblock)
>  {
>  	int ret;
>  
> +	if (!port->out_vq)
> +		return -ENODEV;
> +
>  	if (will_write_block(port)) {
>  		if (nonblock)
>  			return -EAGAIN;
> @@ -786,8 +797,8 @@ static int wait_port_writable(struct port *port, bool nonblock)
>  		if (ret < 0)
>  			return ret;
>  	}
> -	/* Port got hot-unplugged. */
> -	if (!port->guest_connected)
> +	/* Port got hot-unplugged or lost its queues. */
> +	if (!port->guest_connected || !port->out_vq)
>  		return -ENODEV;
>  
>  	return 0;
> @@ -919,6 +930,8 @@ static ssize_t port_fops_splice_write(struct pipe_inode_info *pipe,
>  	 * regular pages to dma pages. And alloc_buf and free_buf must
>  	 * support allocating and freeing such a list of dma-buffers.
>  	 */
> +	if (!port->portdev || !port->out_vq)
> +		return -ENODEV;
>  	if (is_rproc_serial(port->out_vq->vdev))
>  		return -EINVAL;
>  
> @@ -1039,7 +1052,6 @@ static int port_fops_open(struct inode *inode, struct file *filp)
>  		ret = -ENXIO;
>  		goto out;
>  	}
> -
>  	/* Allow only one process to open a particular port at a time */
>  	spin_lock_irq(&port->inbuf_lock);
>  	if (port->guest_connected) {
> @@ -1047,6 +1059,11 @@ static int port_fops_open(struct inode *inode, struct file *filp)
>  		ret = -EBUSY;
>  		goto out;
>  	}
> +	if (!port->in_vq || !port->out_vq) {
> +		spin_unlock_irq(&port->inbuf_lock);
> +		ret = -ENODEV;
> +		goto out;
> +	}
>  
>  	port->guest_connected = true;
>  	spin_unlock_irq(&port->inbuf_lock);
> @@ -1141,7 +1158,8 @@ static ssize_t get_chars(u32 vtermno, u8 *buf, size_t count)
>  		return -EPIPE;
>  
>  	/* If we don't have an input queue yet, we can't get input. */
> -	BUG_ON(!port->in_vq);
> +	if (!port->in_vq)
> +		return -EPIPE;
>  
>  	return fill_readbuf(port, (__force u8 __user *)buf, count, false);
>  }
> @@ -1666,6 +1684,8 @@ static void control_work_handler(struct work_struct *work)
>  
>  	portdev = container_of(work, struct ports_device, control_work);
>  	vq = portdev->c_ivq;
> +	if (!vq)
> +		return;
>  
>  	spin_lock(&portdev->c_ivq_lock);
>  	while ((buf = virtqueue_get_buf(vq, &len))) {
> @@ -1869,7 +1889,11 @@ static int init_vqs(struct ports_device *portdev)
>  
>  free:
>  	kfree(portdev->out_vqs);
> +	portdev->out_vqs = NULL;
>  	kfree(portdev->in_vqs);
> +	portdev->in_vqs = NULL;
> +	portdev->c_ivq = NULL;
> +	portdev->c_ovq = NULL;
>  	kfree(vqs_info);
>  	kfree(vqs);
>  
> @@ -1882,6 +1906,7 @@ static const struct file_operations portdev_fops = {
>  
>  static void remove_vqs(struct ports_device *portdev)
>  {
> +	struct port *port;
>  	struct virtqueue *vq;
>  
>  	virtio_device_for_each_vq(portdev->vdev, vq) {
> @@ -1892,9 +1917,17 @@ static void remove_vqs(struct ports_device *portdev)
>  			free_buf(buf, true);
>  		cond_resched();
>  	}
> +	list_for_each_entry(port, &portdev->ports, list) {
> +		port->in_vq = NULL;
> +		port->out_vq = NULL;
> +	}
> +	portdev->c_ivq = NULL;
> +	portdev->c_ovq = NULL;
>  	portdev->vdev->config->del_vqs(portdev->vdev);
>  	kfree(portdev->in_vqs);
> +	portdev->in_vqs = NULL;
>  	kfree(portdev->out_vqs);
> +	portdev->out_vqs = NULL;
>  }
>  
>  static void virtcons_remove(struct virtio_device *vdev)
> @@ -2094,7 +2127,7 @@ static int virtcons_freeze(struct virtio_device *vdev)
>  
>  	virtio_reset_device(vdev);
>  
> -	if (use_multiport(portdev))
> +	if (use_multiport(portdev) && portdev->c_ivq)
>  		virtqueue_disable_cb(portdev->c_ivq);
>  	cancel_work_sync(&portdev->control_work);
>  	cancel_work_sync(&portdev->config_work);
> @@ -2102,12 +2135,14 @@ static int virtcons_freeze(struct virtio_device *vdev)
>  	 * Once more: if control_work_handler() was running, it would
>  	 * enable the cb as the last step.
>  	 */
> -	if (use_multiport(portdev))
> +	if (use_multiport(portdev) && portdev->c_ivq)
>  		virtqueue_disable_cb(portdev->c_ivq);
>  
>  	list_for_each_entry(port, &portdev->ports, list) {
> -		virtqueue_disable_cb(port->in_vq);
> -		virtqueue_disable_cb(port->out_vq);
> +		if (port->in_vq)
> +			virtqueue_disable_cb(port->in_vq);
> +		if (port->out_vq)
> +			virtqueue_disable_cb(port->out_vq);
>  		/*
>  		 * We'll ask the host later if the new invocation has
>  		 * the port opened or closed.
> -- 
> 2.34.1
> 
