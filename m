Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283542;
	b=lLhh0s9WqNDTe3CvDvOEehphmnxVs9aofgz7UWhXvsMiw2aXMhfwV4RX9ws3fobSwuLF
	 8ZqvjqqDMF+ElCuJyW91EvRinWvcQ+KaegoF8IgLO/f1QR6b8MZbguB2Q/zFi9gfPeSfZ
	 MoL6XUhH5peyhuMWqA467CAhO6nGvWNvTlWhQR0qiqjhjaN/x+dkGNHZqdq749IoEyVb1
	 Q1RKC/oDllU6AdEFHUTNAyrsc6GyaVWsWoRSnxsAySYDFoNcGxXhElrYldxeeE8WXburC
	 bABAoq7kfoaOSrXviPPDuKoeJkx94tHEacbSMYEPsGZpkWfrcbs2zF1DOyA74vmzNYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283542;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9LDrxtiiCIHDgiHxLXWq3hfbiCtUGUfKBLICsCS+BI0=;
	b=dqGxtfqchZHTIQMD0vcCj2wi/os6SgVXvQIRBBIkOekQB8giRE7eZgf57vbfL+tbLTHY
	 CdFHfIfOtTfzmVVwjISfI/5JoFe7fP1HeHupfjVgQ10V4afF65XwtzNoWTZ6LvStlKGu1
	 KK35zz28lyCDomW7AJo3H9XQdZ3pZx52BQ50J/tJItl9LfnIkdUM8G09q0Lmqtf4gy/4D
	 mr6xe9dZ/hh2Q/bKwr5IrGssxZaLbfh6KNWokpuU5RYCz2+VgwoiJgegTvuB/TKrYB39S
	 k55dlOV2sPLPaf11AQMAioO7ogalN5snQNAPKDMv4dKChTklxc8NRvjbk7i2IeXyVUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=i1lE+KwM;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dQhQ2cgR;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DA0606A680
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78DA0606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=i1lE+KwM;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dQhQ2cgR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797283540;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9LDrxtiiCIHDgiHxLXWq3hfbiCtUGUfKBLICsCS+BI0=;
	b=i1lE+KwMkooPrH2WZFuwouy5EfjYXaEd/8bk6M24tnHrU+hkCUtVJXmtmxr2dXf1r3+2rM
	MXScCokKbnD9YJrArs0ZLErmV/y+/kyeaIx0WHJEYjw49nK1w2PDaUbyq55mrAxcQ7r0WC
	Rm8Sb2uOwEDsEg1hspCScGyhVJfxDQ4=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-79-1CsmOdt-PBGczuyk19R4Sg-1; Mon, 14 Dec 2026 21:25:36 +0000
X-MC-Unique: 1CsmOdt-PBGczuyk19R4Sg-1
X-Mimecast-MFC-AGG-ID: 1CsmOdt-PBGczuyk19R4Sg_1797283535
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48c6a1d4034so43015f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797283535; x=1797888335; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9LDrxtiiCIHDgiHxLXWq3hfbiCtUGUfKBLICsCS+BI0=;
        b=dQhQ2cgRkRSUEnysoySf6loSrD7aWnb+7EtfsoKFvNzyEgD56ab5IETYKfCGO/rE23
         NMCbxn1uloE9S3AilXFO4Dw3VjvUVZewIaeBrybZmuv++6zHgtfEoJzEr6+fMA47stqy
         R4xmSfUUtYsMemeZLVMhX5rbpqqgAbsov1PbgJqnklEF5M7+AvZnHCdSTvBNaVVctg+m
         jZo6b9p0k4r3JFEMg1W7mekpF7/uvRx2IsM1WT+C3wmUiX/PH1X9IzuexuaeE2vyFml+
         FQlYbNLYp/lGPTZe6iUFi2/83ZRWjg2nRUST9bqKUjWDQjj1XrlxL2U/WyPkpms6414y
         OuGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283535; x=1797888335;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9LDrxtiiCIHDgiHxLXWq3hfbiCtUGUfKBLICsCS+BI0=;
        b=DMPLdjJoismxLC0M4IEXbp0IS/skA1q3Mjn9KdTv00AIQ+d8mEyGpONS6CHlxRurhY
         hoby0YAexgGa18Qlmgq4tzm7/7rjUSBCACfsd0m8uRc2DoWocEjxZN0fignYm7rzTLgd
         dA3UHhxrV0kwjMjUXpYfCvpUh1dKosTiWBJXb3zX5XZJ5aTODaoGJ1hCvm6U11DJMiZ0
         Zh4VopQ2OHq8vLlsD+TpcFkZitTSJOMWMpbIO0MD14t/boatz/SJEMz1iFQOPxc7+wNh
         KWGBlADb0s5mX8Pzbmw96PJqGFUILeKJmn6Mmhk+Lmt02QDjXcDryxSqOeBufC44A6r2
         Z/Cw==
X-Forwarded-Encrypted: i=1; AL+hErEmzSOoOGrT8hbNKPlVBK+aDKcUAR+XWwlm0qroS3LTjuVaDT1XNdIo9Pnv8xbSDL1K35/B7Na9/jfV+j8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbtu91BfQE/iXzsMAHsfdvmswTGMkB843wqbjhLqlEwLdUnX8L
	iwsZ/Z9b5fm24ZAzTvdkhZl36PhVJdrMTEdmNN+H3gUG9vhm5HAx4L41t6N1umCFwOyV4h30GqT
	3cCyX6Rss/Jy3EASd7bdvXr4u3N3FclaE+Iqo9T0buGsZ/PmrHJnqo9NRxINHd8eNwA==
X-Gm-Gg: AZFdTZdBDK7arU7HtwVHA9q8CySspqMEaVb5hm7zXahUl0FpXqpzvBGcnD6fITJbbI9
	bvvc5oBTAe9/MyKFbBmwK++7wimgPaY9eS6aytkeTOeeTvD8wRRNOu5CSizChJko75DHzsuBHz6
	TCV6GLSFE0lAL2xMTQd6ILiKEowU4VZC/Y/1qnMQgnkVXjWhn+kE+ydU3Iooml/OdNVwe7TU9qM
	n9nLO18empPpXBukJ+slzByLGbwSmSY3TtVk266PyUYdOdTTkNOTHO5cLEIPjEvDQOTz4O0tKew
	At6c4nGfhlPXtj98GbjFfXMt+85cuQz1ybjEYoOZHFOPh0Ol48SIQQ0s2c+L6Je9QFaQtgoXyjI
	P3hqGh4eHH0jsC2EKSDn/0o+jZpYWpLHOd/hrXjeFvg==
X-Received: by 2002:a05:6000:4381:b0:4a9:dcdb:2e11 with SMTP id ffacd0b85a97d-4e55a212899mr13041656f8f.41.1797283535207;
        Mon, 14 Dec 2026 13:25:35 -0800 (PST)
X-Received: by 2002:a05:6000:4381:b0:4a9:dcdb:2e11 with SMTP id ffacd0b85a97d-4e55a212899mr13041612f8f.41.1797283534661;
        Mon, 14 Dec 2026 13:25:34 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90487d2b9sm498963f8f.52.2026.12.14.13.25.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:25:34 -0800 (PST)
Date: Mon, 14 Dec 2026 16:25:31 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Stjepan Poljak <stjepan.poljak@gmail.com>
Cc: JiaJia <physicalmtea@gmail.com>, Amit Shah <amit@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] virtio: console: fix use-after-free after failed restore
Message-ID: <20261214162436-mutt-send-email-mst@kernel.org>
References: <20260416233753.134082-1-physicalmtea@gmail.com>
 <20261209094722-mutt-send-email-mst@kernel.org>
 <20261214203840.863456-1-stjepan.poljak@gmail.com>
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
In-Reply-To: <20261214203840.863456-1-stjepan.poljak@gmail.com>

On Mon, Dec 14, 2026 at 09:38:39PM +0100, Stjepan Poljak wrote:
> On Tue, Dec 09, 2026 at 09:47:55AM -0500, Michael S. Tsirkin wrote:
> > Seems way too intrusive. No simpler way to handle this?
> 
> FWIW the same stale port->out_vq is reachable from a simpler trigger
> than a failed restore, with no fault injection: unbind virtio_console
> (or hot-unplug the device) while a port fd is held open, then splice()
> to that fd. virtcons_remove() -> remove_vqs() frees the vqs; the open
> fd keeps struct port alive through its kref, but port->out_vq is left
> dangling, and port_fops_splice_write() dereferences it in
> is_rproc_serial(port->out_vq->vdev).
> 
> KASAN, v7.4-rc1, x86-64, CONFIG_REMOTEPROC=y (without it
> is_rproc_serial() short-circuits before the deref). The reproducer
> opens a port, unbinds the driver with the fd held open, then splices
> to it:
> 
>   BUG: KASAN: slab-use-after-free in port_fops_splice_write+0x431/0x480
>   Read of size 8 at addr ffff8880028c8220 by task repro/70
> 
>   Call Trace:
>    port_fops_splice_write+0x431/0x480
>    do_splice+0x8b8/0x1e90
>    __x64_sys_splice+0x146/0x200
>    do_syscall_64+0xda/0x4b0
> 
>   Allocated by task 1:
>    __vring_new_virtqueue_split ... setup_vq ... init_vqs
>    virtcons_probe
> 
>   Freed by task 70:
>    kfree ... vp_del_vqs ... remove_vqs
>    virtcons_remove
>    virtio_dev_remove
>    device_release_driver_internal
>    unbind_store
> 
> remove_vqs() is the common teardown for both your restore path
> (virtcons_freeze -> remove_vqs) and this unplug path (virtcons_remove
> -> remove_vqs), so nulling the vq pointers there, as you do, covers
> this case too.
> 
> On "simpler": you have already made wait_port_writable() the gate, with
> 
> 	if (!port->guest_connected || !port->out_vq)
> 		return -ENODEV;
> 
> and both the write and splice paths call it. The only reason
> splice_write still needs its own
> 
> 	if (!port->portdev || !port->out_vq)
> 		return -ENODEV;
> 
> is that it dereferences port->out_vq in is_rproc_serial() at the top of
> the function, before it calls wait_port_writable(). Moving that
> is_rproc_serial() check down to after wait_port_writable() -- where the
> write path already sits -- makes the dedicated splice guard redundant,
> and it can go.
> 
> That is just the one guard, though. splice_write is the only caller
> that touches a queue before calling wait_port_writable(); the read,
> control and hvc-console paths don't go through it.
> 
> Conversely, one part of the nulling earns its keep beyond guarding
> reads: NULLing portdev->in_vqs/out_vqs also closes a latent
> double-free. On a failed restore init_vqs() frees those arrays in its
> error path, and a later unbind frees them again in remove_vqs();
> today neither path clears the pointer, so the second kfree() is a
> double-free.
> 
> Having reviewed the whole patch in detail, my own view is that this
> breadth is necessary rather than excessive: it is one fix against a
> wide, staged teardown surface, not several changes bundled, so I would
> not hold it up as too intrusive. Also, any attempt to simplify, like by
> using a single flag, simply ended up being more complicated.
> 
> I can post the full reproducer (a ~40-line program + initramfs) and
> test whatever shape you settle on.
> 
> Thanks,
> Stjepan


OK that's more serious to justify the complexity.
Let's see what Jia Jia comes up with, though.

And can you confirm the patch fixes all the cases you saw?

-- 
MST
