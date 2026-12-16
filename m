Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444085;
	b=3aFoqffUWfD2X5WYbKGa3Gw/L6KMQdCn7mbi0nu7KFsv0wY8KgyIr8ri+lXMnzlMNLRK
	 HljHIBIwvMYBfPWLdv6lUzi3aaQ5mNpADqYYoWhnk3C+x5qPt2596swSH163yWxTKhB8f
	 7t9xNQCFHltQIEvR6UWbEngXdWHkpola7Ly7sBLHqbpWF8iIyYMp6rVjdb1Cl05uEUwgv
	 WAz5Dcs2nRlrbI5HzSIeeEO+CQjGG6RUSOfsLepv0sKZrqDKmSORa9WwjLHBfMqyRsujQ
	 cZ3UDVSsZfF+/tdvmJIR//tO4dvzi4517+q1Y+PIKGS9QhhGqE+Jhc4HTwvlmFBocUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444085;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qVQ2bJNDUfMi6B+Uqhh9hy9hLa31JcZdMdyL40T+57U=;
	b=NXFFVYy5hk8Aontqm5EQuIILVHH+8HdT6J03yPvvUbGDEZ/dxXr0djeAhhWqCr/CZ5nn
	 i04HKAX3YFedzZYxT5HUiZh1rN7zbbvugPMN8z0iEg8yNemcn1eMXiAYqTtrrkCTj4luG
	 Z2miYVdoxGP5csIU2S1X8+TnJwpbWzLyUQ043f7TPVhWeFTiil8y7Mzmgs1L2l9ALTyZM
	 lBjdZmtjUqh48GJ/wXgbfoobNgMKRezmt5TI2PqqucNuE+KKln8reCqrk+rV3FP3FZXks
	 cDNLrad8X/F/UAz5klxaOIJzU2xdN5Ux9PmKk/NXVW8zA/je3FtlK0BdYgxF/SYiwgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J3TeDZuc;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="s9o/IMGf";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF62606A681
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DF62606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J3TeDZuc;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=s9o/IMGf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797444078;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qVQ2bJNDUfMi6B+Uqhh9hy9hLa31JcZdMdyL40T+57U=;
	b=J3TeDZucC73mzegCJk/vYnabktVO/xx9ooFT3lr2qgebvC2V71/8b2mgDeeN5ltqA8lsw/
	JFssy7+/XysEF9oQ9BtTrZA0lScP64+bUn2Iq37JXENdRH6KpgvurAYvXfDCPj+HE8wkLX
	oOFqWPYZDTgd7KfcD+PNtKZvRYHtUEI=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-588-k8cxeAIZPUSdDWsK05M8pg-1; Wed, 16 Dec 2026 18:01:15 +0000
X-MC-Unique: k8cxeAIZPUSdDWsK05M8pg-1
X-Mimecast-MFC-AGG-ID: k8cxeAIZPUSdDWsK05M8pg_1797444074
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so1452057f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:01:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797444074; x=1798048874; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qVQ2bJNDUfMi6B+Uqhh9hy9hLa31JcZdMdyL40T+57U=;
        b=s9o/IMGfHjgmZFUjybjhV7N+IRVKWUpaqxQdcCzog/PHj2qMpC+r/X2cKdVq6Niyp6
         P/7P+5Xtuqzk2LQPf6v38k/rMInzCInf5geY/m7Wki67wWE9ilv+yU2uXG48R0sj/mWT
         psn6p7bl9hN2qZ971L+sFgM6LYpLm40CbcxDiWRc+MMhGYWrAIsq+qzyNA/78C2mpwBC
         4F0tNfdH4QZqae9jnIOXcda6V0wUzH72uF0H6xAjco4YBBtxsbhYxAx1yZ9PZqdebxMT
         dIxeaLb4+D8Dlf6SCn5NgD0MshK0fNkk5+sxpteaRSe5ZF0K5sKUnRyHWXg5mwEvBn2J
         cabg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444074; x=1798048874;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qVQ2bJNDUfMi6B+Uqhh9hy9hLa31JcZdMdyL40T+57U=;
        b=1GhxrlNCQYR/YQYdteIQfRxZ/DyEIltTvE+fGj9Sp5p9zXDYfVnEZHBpekmeETqL7i
         tAhxYLhvidqwrI0NSXxd06uB4MrTeuhkmFuvUDLyv7aAHfoygF+JwKhKvI2WZKjrW3Ji
         e+adrXUL56K7WmtF7ZU8qpNZtDx5+shN3NUiQWp8uOaoSkI2+2e9vgXKkvuBWnGAJB9P
         JdjpEBEgPP1PapNtcIoOux/3KjXXW8S2+906oeQ5ZR7/krJeoXPxJe+xTNrCNWBcKTcG
         BOaEOUb2F/EiysHxF6htaiTO2FZNmpjJ8gKXH52f/kejsLI2XpB8PQMLaaUAEp0kxqdx
         L4fw==
X-Forwarded-Encrypted: i=1; AL+hErGV4lt40k+KoO0razbz4kZ8Dbh1N5MMISjpCnKQKLADT3519OAUQ6rU6tg6EKedq49Y6wcLNQe6WX7nACU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPp0xE2OZ+Gawjx3C+Gwh5G+apLdP424RPY0MsFf4Fay4pHB9W
	wM26PLuoI062IqjIIRrfkKoSRU/n76v7Li5n4wnziLDFjDoHoS1ys6/0Fy9VF7nByjOW63R8/Kl
	5fvqV0DlsCW+WepgGNkPbMrJxfq8wF8rnpCVK1tcU8PK/c6IJInqgBX1K4MqyVRDYcA==
X-Gm-Gg: AZFdTZcq8FEXmHDSyIqNBSwgNlfsgY00PeiCJSD1DippdY5KupgRcz1kwofUPSMKEzm
	B61MB6WB10QIu8v4/6EhoM21C+wifC+3dLzn5ojsRgBpBlYUC2dHgkWl3xrlr0LT0FyFF2ivf5e
	bSSJtf9UbalrAsEkoCkBBfyOQ/8Z2o2XBLl73BzfCJ0vaAQvZ8s3srSzl1e6WfCOqcoQFi6/if6
	QbctGITqrvGJ8KGr2fKSqxv6p2nt4fjKYUWplaBHVnXATn0VIe4PAbqKmuP0FGWYOy5VZF9ROnb
	qsGNfhUd5WrOYHN/ttuKxRpUd+V4zJOQ0J4c6e2TdR8nwS2m6i9suMxi2VV4++Jc94l35kHAop2
	3hpulaMujY8yXgrEAcFCmT4w5jgB2todV62NBGV+Sswhl4ME5I3Yl
X-Received: by 2002:a5d:584b:0:b0:4e1:af87:644e with SMTP id ffacd0b85a97d-4ea58d32872mr6974937f8f.1.1797444072826;
        Wed, 16 Dec 2026 10:01:12 -0800 (PST)
X-Received: by 2002:a5d:584b:0:b0:4e1:af87:644e with SMTP id ffacd0b85a97d-4ea58d32872mr6974830f8f.1.1797444072116;
        Wed, 16 Dec 2026 10:01:12 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm6990469f8f.31.2026.12.16.10.01.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:01:11 -0800 (PST)
Date: Wed, 16 Dec 2026 13:01:08 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Elkin Cruz <elkin@google.com>
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	virtualization@lists.linux.dev, linux-can@vger.kernel.org,
	llvm@lists.linux.dev, irogers@google.com,
	linux-kernel@vger.kernel.org, kuba@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] can: virtio: clear vqs[] on error and reset device in
 del_vq()
Message-ID: <20261216125638-mutt-send-email-mst@kernel.org>
References: <20261216175511.99239-1-elkin@google.com>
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
In-Reply-To: <20261216175511.99239-1-elkin@google.com>

On Wed, Dec 16, 2026 at 05:55:10PM +0000, Elkin Cruz wrote:
> virtio_find_vqs() makes no guarantees about the contents of the vqs[]
> array when it fails: transports such as virtio_pci can leave an
> ERR_PTR() or freed virtqueue pointer in priv->vqs[] on partial setup
> failure.
> 
> If virtio_can_find_vqs() fails during virtio_can_restore(), the device
> remains bound while priv->vqs[VIRTIO_CAN_QUEUE_TX] is non-NULL. A
> subsequent virtio_can_remove() or virtio_can_freeze() calls
> virtio_can_del_vq(), bypasses its `if (!vq)` guard, and passes the
> ERR_PTR() or dangling virtqueue pointer to virtqueue_detach_unused_buf().
> 
> Clear priv->vqs[] when virtio_find_vqs() fails, matching the cleanup in
> virtio_can_del_vq(). Also move virtio_reset_device(vdev) ahead of the
> `if (!vq)` return in virtio_can_del_vq() so a subsequent unbind after
> any failed restore (whether in virtio_can_find_vqs(), devm_krealloc(),
> or virtio_can_open(), after virtio_device_restore_priv() sets
> VIRTIO_CONFIG_S_FAILED) still resets the device before
> virtio_dev_remove() checks WARN_ON_ONCE(dev->config->get_status(dev)).



Please rewrite commit log yourself. I just can't read this style
extremely verbose and skipping important detail.
Format to follow:

	Currently ABC this is a problem if DEF because GHI but JKL as a result
	MNO. To fix this do PQR as a result STU.


> Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
> Cc: stable@vger.kernel.org
> Suggested-by: Michael S. Tsirkin <mst@redhat.com>
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
> 
> Changes in v2:
> - Move virtio_reset_device(vdev) ahead of the `if (!vq)` check in
>   virtio_can_del_vq() so unbinding after a failed restore (find_vqs,
>   devm_krealloc, or virtio_can_open) resets the device before
>   virtio_dev_remove() checks WARN_ON_ONCE(dev->config->get_status(dev)),
>   per netdev Sashiko+Claude review.
> - Rebase onto next-20261215.
> 
> v1: https://lore.kernel.org/r/20261214224801.2508494-1-elkin@google.com
> 
> I am trying out new Clang static analysis checks for kernel bug
> classes, and they flagged this code as possibly buggy. The findings
> were triaged/fixed and commit descriptions were drafted with help of AI,
> then checked against linux-next (not runtime-tested on hardware).
> 
> Thanks,
> Elkin
> 
>  drivers/net/can/virtio_can.c | 15 ++++++++++-----
>  1 file changed, 10 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/can/virtio_can.c b/drivers/net/can/virtio_can.c
> index f67d0bf09681..2326b9bf4813 100644
> --- a/drivers/net/can/virtio_can.c
> +++ b/drivers/net/can/virtio_can.c
> @@ -778,10 +778,15 @@ static int virtio_can_find_vqs(struct virtio_can_priv *priv)
>  		{ "can-rx", virtio_can_rx_intr },
>  		{ "can-state-ctrl", virtio_can_control_intr },
>  	};
> +	int err;
>  
>  	/* Find the queues. */
> -	return virtio_find_vqs(priv->vdev, VIRTIO_CAN_QUEUE_COUNT, priv->vqs,
> -			       vqs_info, NULL);
> +	err = virtio_find_vqs(priv->vdev, VIRTIO_CAN_QUEUE_COUNT, priv->vqs,
> +			      vqs_info, NULL);

so init directly with the declaration?

> +	if (err)
> +		memset(priv->vqs, 0, sizeof(priv->vqs));
> +
> +	return err;
>  }
>  
>  /* Function must not be called before virtio_can_find_vqs() has been run */
> @@ -792,12 +797,12 @@ static void virtio_can_del_vq(struct virtio_device *vdev)
>  	struct virtio_can_tx *can_tx_msg;
>  	int q;
>  
> -	if (!vq)
> -		return;
> -
>  	/* Reset the device */
>  	virtio_reset_device(vdev);
>  
> +	if (!vq)
> +		return;
> +
>  	/* From here we have dead silence from the device side so no locks
>  	 * are needed to protect against device side events.
>  	 */
> -- 
> 2.98.0.rc1.299.g237ac43ce3-goog
> 
