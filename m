Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868991;
	b=Iqox8c+WlIemuogVkUpb+V7SxUlld+l0HUmVznttq/drIFBLWHKEMwKmdCIKghGdanfA
	 HSFHHgTAakglr/jIsruqqc00x1jmYtOX1Rs22Rq4CRTpBsfZHbaIOyLoTgJ5ldqTX2BJ9
	 53blB7AJB26PLsG91FvhR8YIOppfRw4VG8ZpHndn7s0SFvqOo4oLgaOFqQBITAzmPQOkh
	 HNswuDN2eAXkn1qMxtWq/8ExhAY2qPfEW5TljeJlSkqjdC+nbwvsP7N6flKulcC9ty3J8
	 YbKbWcR4qTcu2FmtGVPO3W6wVJKqq2tJF3ScC1wr+5Hja4yg9syFkfvNmw0/OlHuHdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868991;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fuWK+6Tbm97Nqh/2NSWX3U4ZCnN8B4uceugbjG9qd+Y=;
	b=XtFFazPPlpxn3Lvy2MxAjBqRZkr/w5DqO2PHg8KOFgRm8Yu4S3EM/lj50NKBVtyVQXER
	 qoQ0hPKaaYDYzVb3OEwzp+mZHcZ2IlesoifxauLiqSkcYfclzqAouGGjCBvQg8HF+EeP/
	 TB5Pg5CmILI6ZpEaO8a/jR8hLjkfGJLuM+tfk2nq3eV9zW/9k207uFselAHDt5D5CGlrA
	 VX0cRESJSSnjWEv6Jbu15Nop5yx8AmsR8HNIBOUAhhIovkfFzsDX8dDwkiZ4omim3bF/l
	 6Xa/cNkdFn2brzMNM3+2o4XjQkIwJKTJXB6WjNZ2b8WpIHgE+3/ar5ORc4Qh5eJcPmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OsxttRrs;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sBbcmS6n;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B077B606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B077B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OsxttRrs;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sBbcmS6n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797868989;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fuWK+6Tbm97Nqh/2NSWX3U4ZCnN8B4uceugbjG9qd+Y=;
	b=OsxttRrsf1z8I3sd3tD7TdUmp64bv++T6aFcmK7KGoYr9zngmKMG8r22hcvVWIsFipNTtj
	aDYinbVNb99DzIRkrJMcqFALvCw44/c3fyNDKOFWAvHfhuyVWGoUoUUwc4fPpKfzg6tij+
	9G29ZOBrmXGMoRgp0s0wnCsLabCbCec=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-101-hNQBADsZPnyVpe1lHBtMFA-1; Mon, 21 Dec 2026 16:03:07 +0000
X-MC-Unique: hNQBADsZPnyVpe1lHBtMFA-1
X-Mimecast-MFC-AGG-ID: hNQBADsZPnyVpe1lHBtMFA_1797868986
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bbc325f62cso26996645e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797868986; x=1798473786; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fuWK+6Tbm97Nqh/2NSWX3U4ZCnN8B4uceugbjG9qd+Y=;
        b=sBbcmS6n7vPnuv8+F1E/2fxMgWCyQwR19wqT8//U8tzgC3jKJYl75xYHRfBXcA7V1t
         7UQCDiWUnezGbzwQ9xjv4UOkGAbUb+JL2j8Kus0DvblxSlq8hSawxOcd1xg2ho209vdl
         YJdNYVjBw0Fxli3lFXt6oDCSsr2y8Muqe+Kmey6ZcZb5MN67F8aNZBKFZ8hddJXkTq/i
         EZDEju0pPIDdSWGWr5Kv0vySAoYFuAQxEzHz8inL7HiZ1ScDzKloO95/iiS14J+1JJhy
         pMxtz5Wdu+gUD2V4VAuzW2AcocOrKFGW6pnYgV+2Z3/2x096/SaRxRQfUzc2P8KrXUYN
         AcGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868986; x=1798473786;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fuWK+6Tbm97Nqh/2NSWX3U4ZCnN8B4uceugbjG9qd+Y=;
        b=piwfaIEmoaVpBW0FbcDKKM1NJLa2dmhwcTNACxrkP+ZXAuB8M94x/XDt4UOlHYZbcl
         FmER6wGHU18m0H0IpPYbNBMzAhrnNuoRq5FAYwublgfXJ+Umn+vLg1febZItazjNWePD
         wc+496ELSAY55orgzUVCUbQUXcF9BfTaviTxNGfOy9wENFsK55Xgz3qx1BBKCQ7INSPp
         QqoyghmmQqn7Ni0WXho+JTDbx4uREvbqdljp5gm6W1Fq4FaBDH07MBXlSejkRPECvUiD
         UFxuDd1jn1sl61vXsaZxRsCAa1XHGt7mOZaYhAsahB/p/+ph50Kw7YITgWf+Eo/3Rob/
         9sUg==
X-Forwarded-Encrypted: i=1; AL+hErG4Gd5N8ZgcUMlFEbM+noLcyMoh+Opi8Q2ojSPXJOMOLHoKzww+BRrdPbO0+u/aQwRNpX8Y4u+sqoUE8I8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1OoB6MaFRowybV3mGBkixnhrcEMsET7H3c9I9KL2KLrE+qz6Q
	JVVx0k/aAWvq+76Exf4CFU9MgDfx6yKTMWAT04J72WgT6qTk59Z3S9hz0jzjUL9rqCYLv1sbJSW
	4PxKqpy3s5MQBbNrFg8lzgq7fS/zcc4vffZ0zfGOGpwely7lzdKXT47DJ3AkLU4HyUffFSng0Sw
	==
X-Gm-Gg: AZFdTZfcYUah0Eu60uZl89pNPGyOf+x67oc0y9oljeDVgPK/gqdAdkykR8QUDmjdvhk
	XMsaLJv5HYe5sY1uVOD9RwBHiNEzr1bxWivU7QuxVP05/UCzUq7nZYTwYqr1NIHhJaDfGFQtQnn
	eWZXEIMQDtedSfhHM/KMz57mWd4fVsruR/jTav0Yib/ZtOkPkDj1ZVS907fQ9Jo9exdJxPD7/W+
	AhVlzQqeEvFVZNoAOC5Dml7+ZyC/6FJdpYQ8tTmkdxYgdHR2SWHRA7/XvNuUmnCXZcMZiAdkUZl
	pbugVb7VdHeDkkPY/YcneTRUAD+he1PL5X5mOsvgjvOUnycGL8vJ87RiOaXeq5QfHosam0Vd3qI
	LUnlGgJhV09Uo3fW6374wLb1Ie5GkDJI88pWq4G8Rw9iDdDVT4b0l0w==
X-Received: by 2002:a05:600c:4e52:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdb28ccf43mr125111275e9.30.1797868985940;
        Mon, 21 Dec 2026 08:03:05 -0800 (PST)
X-Received: by 2002:a05:600c:4e52:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdb28ccf43mr125110465e9.30.1797868985237;
        Mon, 21 Dec 2026 08:03:05 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e033bsm17839468f8f.36.2026.12.21.08.03.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:03:04 -0800 (PST)
Date: Mon, 21 Dec 2026 11:03:01 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: James Widner <jameswidner2@gmail.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Yishai Hadas <yishaih@nvidia.com>,
	Alex Williamson <alex@shazbot.org>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>, virtualization@lists.linux.dev,
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] vfio/virtio: Clear device state buffers before DMA
Message-ID: <20261221105824-mutt-send-email-mst@kernel.org>
References: <CANY+HFeWL9NCaXnUeic9xu3BcTfqp4OfKhWXOcBznkdEgVXRNg@mail.gmail.com>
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
In-Reply-To: <CANY+HFeWL9NCaXnUeic9xu3BcTfqp4OfKhWXOcBznkdEgVXRNg@mail.gmail.com>

On Mon, Dec 21, 2026 at 10:51:39AM -0500, James Widner wrote:
> The device reports the length of a DEV_PARTS_GET result. It can report
> bytes that it did not write. The VFIO migration save file can then
> return old page data or data from an earlier PRE_COPY result.

So what? Sashiko seems to say uninited data leaks to userspace?
But I simply do not get it. If the device is lying to you about
how much it wrote then what are you going to do about it?

> Clear each new buffer before the command. Clear a reused buffer after
> a complete read. After each clear, map and unmap the buffer for
> DMA_TO_DEVICE. This step puts the zeros in memory before a
> DMA_FROM_DEVICE map can discard dirty CPU cache lines. Yield between
> pages. Free final buffers after the read because they cannot be reused.
> 
> The submitted scatterlist can be larger than the size in the metadata.
> Accept a result if it fits the submitted scatterlist. This lets a VF
> grow its state during PRE_COPY. Keep the pointer to the marked last
> entry while the driver counts the scatterlist capacity.



Can we get a summary with motivation in cover lettter and commit
logs and not blind repetition of what the code does?


> The Sashiko review identified the old page data.

Battle of the bots.

> I built an x86_64
> kernel and tested the VFIO save file in a QEMU/KVM guest. Five cases
> passed. A device result that exceeded the submitted buffer returned
> EIO. When the device wrote 16 bytes and reported 6000 bytes, the
> remaining 5984 bytes were zero. I did not test physical virtio hardware
> or a noncoherent system.

So what?

> Link: https://lore.kernel.org/all/178835473723.3394541.8002424749068111766@kernel.org/
> Fixes: 0bbc82e4ec79 ("vfio/virtio: Add support for the basic live
> migration functionality")
> Cc: stable@vger.kernel.org # 6.13+
> Signed-off-by: James Widner <jameswidner2@gmail.com>
> 
> ---
> Changes in v2:
> - Clear new and reused buffers before the device writes a result.
> - Sync zeros for DMA and yield between cleared pages.
> - Free final buffers after the read.
> - Accept results that fit the submitted scatterlist.
> - Keep the marked last entry for the end-mark restore.
> ---
>  drivers/vfio/pci/virtio/migrate.c | 57 ++++++++++++++++++++++++++++---
>  1 file changed, 53 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/vfio/pci/virtio/migrate.c
> b/drivers/vfio/pci/virtio/migrate.c
> index 5e47f3495..cbe44df73 100644
> --- a/drivers/vfio/pci/virtio/migrate.c
> +++ b/drivers/vfio/pci/virtio/migrate.c
> @@ -4,6 +4,8 @@
>   */
> 
>  #include <linux/device.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/highmem.h>
>  #include <linux/module.h>
>  #include <linux/mutex.h>
>  #include <linux/pci.h>
> @@ -140,8 +142,33 @@ virtiovf_alloc_data_buffer(struct
> virtiovf_migration_file *migf, size_t length)
>         return ERR_PTR(ret);
>  }
> 
> +/* Keep unwritten result bytes zero even after DMA_FROM_DEVICE
> invalidates caches. */
> +static int virtiovf_clear_data_buffer(struct virtiovf_data_buffer *buf)
> +{
> +       struct pci_dev *pf = pci_physfn(buf->migf->virtvdev->core_device.pdev);
> +       struct sg_page_iter sg_iter;
> +       int ret;
> +
> +       for_each_sgtable_page(&buf->table.sgt, &sg_iter, 0) {
> +               clear_highpage(sg_page_iter_page(&sg_iter));
> +               cond_resched();
> +       }
> +
> +       /* A later DMA_FROM_DEVICE map may discard dirty CPU cache lines. */
> +       ret = dma_map_sgtable(&pf->dev, &buf->table.sgt, DMA_TO_DEVICE, 0);
> +       if (ret)
> +               return ret;
> +       dma_unmap_sgtable(&pf->dev, &buf->table.sgt, DMA_TO_DEVICE, 0);
> +       return 0;
> +}
> +
>  static void virtiovf_put_data_buffer(struct virtiovf_data_buffer *buf)
>  {
> +       if (virtiovf_clear_data_buffer(buf)) {
> +               virtiovf_free_data_buffer(buf);
> +               return;
> +       }
> +
>         guard(mutex)(&buf->migf->list_lock);
>         list_add_tail(&buf->buf_elm, &buf->migf->avail_list);
>  }
> @@ -185,6 +212,14 @@ virtiovf_get_data_buffer(struct
> virtiovf_migration_file *migf, size_t length)
>         }
>         mutex_unlock(&migf->list_lock);
>         buf = virtiovf_alloc_data_buffer(migf, length);
> +       if (!IS_ERR(buf)) {
> +               int ret = virtiovf_clear_data_buffer(buf);
> +
> +               if (ret) {
> +                       virtiovf_free_data_buffer(buf);
> +                       buf = ERR_PTR(ret);
> +               }
> +       }
> 
>  found:
>         while ((temp_buf = list_first_entry_or_null(&free_list,
> @@ -363,9 +398,12 @@ static ssize_t virtiovf_buf_read(struct
> virtiovf_data_buffer *vhca_buf,
>         }
> 
>         if (*pos >= vhca_buf->start_pos + vhca_buf->length) {
> -               guard(mutex)(&vhca_buf->migf->list_lock);
> -               list_del_init(&vhca_buf->buf_elm);
> -               list_add_tail(&vhca_buf->buf_elm, &vhca_buf->migf->avail_list);
> +               scoped_guard(mutex, &vhca_buf->migf->list_lock)
> +                       list_del_init(&vhca_buf->buf_elm);
> +               if (vhca_buf->migf->state == VIRTIOVF_MIGF_STATE_COMPLETE)
> +                       virtiovf_free_data_buffer(vhca_buf);
> +               else
> +                       virtiovf_put_data_buffer(vhca_buf);
>         }
> 
>         return done;
> @@ -545,7 +583,9 @@ virtiovf_read_device_context_chunk(struct
> virtiovf_migration_file *migf,
>         struct virtiovf_data_buffer *header_buf;
>         struct virtiovf_data_buffer *buf;
>         bool unmark_end = false;
> +       struct scatterlist *last_sg;
>         struct scatterlist *sg;
> +       u64 capacity = 0;
>         unsigned int i;
>         u32 res_size;
>         int nent;
> @@ -568,22 +608,31 @@ virtiovf_read_device_context_chunk(struct
> virtiovf_migration_file *migf,
>          */
>         for_each_sg(buf->table.sgt.sgl, sg, nent - 1, i)
>                 ;
> +       last_sg = sg;
> 
>         if (!sg_is_last(sg)) {
>                 unmark_end = true;
>                 sg_mark_end(sg);
>         }
> 
> +       for_each_sg(buf->table.sgt.sgl, sg, nent, i)
> +               capacity += sg->length;
> +
>         ret = virtio_pci_admin_dev_parts_get(migf->virtvdev->core_device.pdev,
>                                              VIRTIO_RESOURCE_OBJ_DEV_PARTS,
>                                              migf->obj_id,
> 
> VIRTIO_ADMIN_CMD_DEV_PARTS_GET_TYPE_ALL,
>                                              buf->table.sgt.sgl, &res_size);
> +
>         /* Restore the original SG mark end */
>         if (unmark_end)
> -               sg_unmark_end(sg);
> +               sg_unmark_end(last_sg);
>         if (ret)
>                 goto out;
> +       if (res_size > capacity) {
> +               ret = -EIO;
> +               goto out;
> +       }
> 
>         buf->length = res_size;
>         header_buf = virtiovf_get_data_buffer(migf,
> --
> 2.43.0
