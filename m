Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796474113;
	b=TOpasjfbM2sVsoKL6G61LpT1b+ndbMVTmE6gQNNtfLiIWQVa/CuyDodWTh/PRQMHzaho
	 EH16cSokaxL5cut0Mv6J9uv+uoMXhLfzExrZac3Ca1jvD91aXUu0xU0O2xgifOQ/JHOgz
	 3YQCsFDpSeB6FEsssYO1+YAx5u9Id9P0GB6KCcz4iOqiOUJ/6UaI7x/GKzwf81avOA9fc
	 0TXF1CxVdqFdMvZh4Oy5J9sGXbYPUpYs+atUn8zPgdmdqlSMypO3MVhTXr6EqB0E3iWBE
	 hRhHy/EtvV4Fc+1K++0QHFxQH2E2YLhGBAiB0fr+OXy4NCvYz9Ptjp8jY68Nd/Eufaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474113;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zewzjsG51vXBnDDEA1mXRMxbl2g3CW2fSn1qSXJRNW8=;
	b=HbZWlwOwumJVDW61NSAW3q/1TGqke8gkZcIJ3RRvdNi+lfItOk/tlYTJajLBf24JYphS
	 1xF3ZyEFGlf9dFXkaLVy1sQ2QJbfjaRW7M022Drxbwoj7C+XC6LwqK2CwF77N0qwzj2fR
	 cn2Va9KrQfs39QR8eYbfURKUvI8rQW/8eQP1tUWoCPD7jgq0s5dTyMJuAbqDuAvQKMWBF
	 0FdoI6vOyQvIhjUqHiYNF0lGg9ACXX3ahCxHPH1nmKzSNGQg/AsiM1+/pTBXSpM4xpsfP
	 I09KvAVzLjV7avEvdeh19T6BIulMnrbx+7mChBdrRbG0vZkY+lrEtGoMqWAFKkb8Xkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="BsWeb7r/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pOjeHV04;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1188606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 12:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1188606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BsWeb7r/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pOjeHV04
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796474111;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zewzjsG51vXBnDDEA1mXRMxbl2g3CW2fSn1qSXJRNW8=;
	b=BsWeb7r/e0ae3FRciJgXyAADgJQTngQG1Ug8XcigMmfT+2bWLBotp6YmhfZCCi/rz+pYeo
	ETllZpim0w+BsAUs4t8QegqE0+vBKKMqr7iASCw2IZEhtJQTC+dA1XJJmrKC0Hrg/x4X7U
	x7nYo5c5dQpcvKWRjNHoBiIn3HxPuQM=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-438-AT7oHDJLOG2KpZ7yV0LiUA-1; Sat, 5 Dec 2026 12:35:09 +0000
X-MC-Unique: AT7oHDJLOG2KpZ7yV0LiUA-1
X-Mimecast-MFC-AGG-ID: AT7oHDJLOG2KpZ7yV0LiUA_1796474108
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a20e41008cso13008465e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 04:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796474108; x=1797078908; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zewzjsG51vXBnDDEA1mXRMxbl2g3CW2fSn1qSXJRNW8=;
        b=pOjeHV049Q/paFthImfxr26wKwUVGSWAF1vrUUQNawZUxFTLrqw3Eveh19MflD7+I3
         WiGW4dEJw9odGMUPe7fXIWsB+czEUzQ7I8B0a3iKAJUzW6vdLP/2wkY73MClGB7I/LfJ
         TiV3IKhzu08C1XsnRtX9Z9cFgrFO/t63fC5ZNUn1yDACWrioGhoC/GAFec+4zVY3JrnJ
         b0HxGZbFgPdmnbqv5pi+rxeqKVavwfNrKutmqH0v2cyzk15kN/WUcaZ35Ukp3CHDjRX9
         tVtHNRbYVKZjqdNqsJt6Uv7y3zJ9HclX7z1AdtezVLM5kdc4kET1EooqqXwZ8ZapqZiR
         t+TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796474108; x=1797078908;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zewzjsG51vXBnDDEA1mXRMxbl2g3CW2fSn1qSXJRNW8=;
        b=xLprrgW1f3o3XnELQn/tQbPlTOgSKAxilFy3GeiDHq2YwBgNahAPi+ryY4m101cbNZ
         tCgz1/E2cjNpFzHiRqctsvdgyC69QeavqCl3On4GqSb4a3Xd9NiNi6npK7Nvxy+xejNa
         G+Q8H+UBrcB4NncnO087cZxb3N8OBQgp8KqnY7YzhxwmnDGaPdIqQY9ugohTThCq0HEe
         Ox2pt2sMepmvW+hL92Cb8E50758pIGy20+TyjfwdWYDBiuYizVDs758E6ku3ho2Qwf4b
         IvOwLtLo1cMpHOPwzk9aikpiTVlsbdOeQgRX9r5JaPtVvnp0tRRZo9pYiuS3lK4IzBYm
         eyeg==
X-Forwarded-Encrypted: i=1; AL+hErEWFolXmAJ7AMZr1Tb3QlppN3NZmTlEk/6PpH1qm6Tl5cnZ9Mmps5Y04Af3Vkf3b2wnjo6Ctkr8tPLGlEw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BboAn9gHOhDIONqHZORxGXmAjTRfaIn835dM5DwfhwL/c8wgD
	QbeUqFo4UCPPG7tvcJf7ZjtYHQOQ6e/OYDmNp0xDZVs/sKeA0iMcINJNLrlxMiZpukX721v8GlJ
	jE61aD6VIKxXaYKF330CPHE434+o5dZQEKbUwbmYsQXkUv0xRBHPy91sjlEb76+fyFQ==
X-Gm-Gg: AZFdTZdCmZy0GUy4efWDcurnnOpSTSPm/L0en+U7ibHKkX/oPanQb/EFmEpkR+TAYZ+
	JcKTlftaiy71pdEJqOCTab7gi0lUHFXQV3ExhgX78/RKdhjVq6Ug18w8OJudTpUKX4kaam18JDD
	zqKas1xcEACZhr/RDhJdSiZ3Tspc5JwvoHoTFXmNnZOZZWsC9nHRXX/BFquPUYL0XHO+thm4Rqe
	VaTjiyyeOPKWiCkCqUXAZQX2EWnOZvoQ1PwsvsIjDh+qmq1B2ksKuXjCkGdBeEYQMgOFUzH9b0F
	wbHZ4zr01lEukQCsjTAtfu5u8DWXFY3Q5P0RblFS5o0+OwDlOh+7RnYwKNEmZoSxZ2j5PBbDgTj
	EOBDsma/GDTPuqvYLal1ikTqK376/YMnc0vs+wPNRJAE=
X-Received: by 2002:a05:600c:314a:b0:4b7:6aac:7406 with SMTP id 5b1f17b1804b1-4bbeb6ecd1emr87626635e9.3.1796474108136;
        Sat, 05 Dec 2026 04:35:08 -0800 (PST)
X-Received: by 2002:a05:600c:314a:b0:4b7:6aac:7406 with SMTP id 5b1f17b1804b1-4bbeb6ecd1emr87625905e9.3.1796474107539;
        Sat, 05 Dec 2026 04:35:07 -0800 (PST)
Received: from redhat.com ([2a06:c701:73fa:9a00:793e:eac1:d749:dcc7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm10676773f8f.34.2026.12.05.04.35.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:35:06 -0800 (PST)
Date: Sat, 5 Dec 2026 07:35:04 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Peng Fan <peng.fan@linux.dev>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH] virtio: reset the device when probe fails
Message-ID: <20261205073228-mutt-send-email-mst@kernel.org>
References: <20261205-virtio-reset-v1-1-c2203390b005@nxp.com>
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
In-Reply-To: <20261205-virtio-reset-v1-1-c2203390b005@nxp.com>

On Sat, Dec 05, 2026 at 06:27:26PM +0800, Peng Fan wrote:
> From: Peng Fan <peng.fan@nxp.com>
> 
> A driver probe can fail after the transport has already enabled the
> virtqueues. virtio-pci only clears queue_enable on a device reset, and the
> modern delete path does not clear it, so a failed probe leaves the queues
> enabled. Because register_virtio_device()'s reset is not repeated on a
> later sysfs bind,

what is a sysfs bind?

> setup_vq() then rejects the still-enabled queue and the
> device can never be bound again.
> 
> Reset the device in virtio_dev_probe()'s error path before marking it
> FAILED, so a failed probe leaves the device in a clean state for rebind.
> 
> Signed-off-by: Peng Fan <peng.fan@nxp.com>
> ---
> A driver probe can fail after the transport has already enabled the
> virtqueues. virtio-pci only clears queue_enable on a device reset, and the
> modern delete path does not clear it, so a failed probe leaves the queues
> enabled. Because register_virtio_device()'s reset is not repeated on a
> later sysfs bind,
> setup_vq() then rejects the still-enabled queue and the
> device can never be bound again.
> Reset the device in virtio_dev_probe()'s error path before marking it
> FAILED, so a failed probe leaves the device in a clean state for rebind.

why is this repeated?

> 
> My test code as below, two parts: a test ko, and a userspace program.
> 
> ---------------Driver-------------------------
> // SPDX-License-Identifier: GPL-2.0
> 
> static bool fail_first = true;
> 
> static int vpt_probe(struct virtio_device *vdev)
> {
> 	struct virtqueue_info info = {
> 		.name = "vptest",
> 		.callback = NULL,
> 	};
> 	struct virtqueue *vq;
> 	int ret;
> 
> 	ret = virtio_find_vqs(vdev, 1, &vq, &info, NULL);
> 	if (ret) {
> 		pr_err("VTTEST find_vqs failed: %d\n", ret);
> 		return ret;
> 	}
> 
> 	virtio_device_ready(vdev);

This is the bug, is it not?  If you call virtio_device_ready you must
reset?


> 
> 	if (fail_first) {
> 		fail_first = false;
> 		pr_info("VTTEST injected probe failure after device_ready\n");
> 		vdev->config->del_vqs(vdev);
> 		return -EIO;
> 	}
> 
> 	pr_info("VTTEST probe succeeded\n");
> 	return 0;
> }
> 
> static void vpt_remove(struct virtio_device *vdev)
> {
> 	vdev->config->del_vqs(vdev);
> }
> 
> static const struct virtio_device_id vpt_id_table[] = {
> 	{ VIRTIO_ID_INPUT, VIRTIO_DEV_ANY_ID },
> 	{ 0 },
> };
> MODULE_DEVICE_TABLE(virtio, vpt_id_table);
> 
> static struct virtio_driver vpt_driver = {
> 	.driver.name = "virtio_probe_test",
> 	.id_table = vpt_id_table,
> 	.probe = vpt_probe,
> 	.remove = vpt_remove,
> };
> module_virtio_driver(vpt_driver);
> 
> MODULE_DESCRIPTION("virtio probe-failure rebind test");
> MODULE_LICENSE("GPL");
> 
> -----------------Userspace code snippet------------------------
> static int scenario_probe_rebind(void)
> {
> 	char dev[128];
> 	int ret;
> 
> 	if (find_virtio("virtio_input", dev, sizeof(dev))) {
> 		vlog("VTTEST probe_rebind SKIP: no bound virtio_input\n");
> 		return 0;
> 	}
> 	vlog("VTTEST probe_rebind device=%s\n", dev);
> 
> 	ret = writef("/sys/bus/virtio/drivers/virtio_input/unbind", "%s\n", dev);
> 	vlog("VTTEST probe_rebind unbind rc=%d\n", ret);
> 	usleep(200000);
> 
> 	ret = insmod_file("/test/virtio_probe_test.ko");
> 	vlog("VTTEST probe_rebind insmod rc=%d\n", ret);
> 	usleep(500000);
> 
> 	if (has_driver(dev, "virtio_probe_test")) {
> 		vlog("VTTEST probe_rebind FAIL: first probe unexpectedly bound\n");
> 		return 0;
> 	}
> 
> 	ret = writef("/sys/bus/virtio/drivers/virtio_probe_test/bind",
> 		     "%s\n", dev);
> 	vlog("VTTEST probe_rebind rebind rc=%d\n", ret);
> 	usleep(500000);
> 
> 	if (has_driver(dev, "virtio_probe_test"))
> 		vlog("VTTEST probe_rebind PASS\n");
> 	else
> 		vlog("VTTEST probe_rebind FAIL: rebind did not bind\n");
> 
> 	return 0;
> }
> ---
>  drivers/virtio/virtio.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/virtio/virtio.c b/drivers/virtio/virtio.c
> index c8be1a3f479d..bf3ae7210456 100644
> --- a/drivers/virtio/virtio.c
> +++ b/drivers/virtio/virtio.c
> @@ -362,6 +362,12 @@ static int virtio_dev_probe(struct device *_d)
>  	return 0;
>  
>  err:
> +	/*
> +	 * Reset the device so a failed probe does not leave enabled queues
> +	 * behind (virtio-pci queue_enable can only be cleared by reset), which
> +	 * would otherwise make a later rebind fail in setup_vq().
> +	 */
> +	virtio_reset_device(dev);
>  	virtio_add_status(dev, VIRTIO_CONFIG_S_FAILED);
>  	return err;
>  
> 
> ---
> base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
> change-id: 20261205-virtio-reset-20cdadf66a6f
> 
> Best regards,
> -- 
> Peng Fan <peng.fan@nxp.com>
