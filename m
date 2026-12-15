Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797305665;
	b=nQaEL3jh6qVJaIOGAmdPziGk7on6vVzkB8nnKuFx5jfOpZje2G4EyaMW6rITxyhe9GQa
	 c+TWyjC+MlU5KuR2KVqpo0vyZxdGbzIg2PSOhga8wY/KqdlgiceoLF9ifS9T0uoG4cckQ
	 H5gkQPGtB5rMzhrx5BKlJ0yN8xm242MIS3R1eTNP8tjD8GUVnpdRsKBGxMikyVRi+atgn
	 3zKuFrjYiE7C8/m9RYCEeJNKV2lF/B/dIO92vrLG4C2y29nntDKRC9g6rPfDuxmzsvKP8
	 d9MwW4Goo3eMiUdsUYEvs0Rf9T0N4eSxFy9KOUm9c5XWZ2QH+YoS78Db43eFPZg1cDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0go0St9XL0kkq7v0BOzhYX6e7cSFMCdMdLQ9p8qilAc=;
	b=BRf9b3RXEmlMjMd2DoYUNjWaQbKjElydT2/hmLrTUHKXozEQdXprr0v0+AIUvNnxNvI3
	 YlRdpJ5IzjIHwzkq8/95VgSXzw2YOaN2jYL7bSuhKvUgrBAmNkcSoZsLi5GhKf3wOtjlk
	 +WibKmcuJQcWYgeHGJ/4lBiVbrtCvHx+5+C1URSr1S0uACPCFzxW/uNCztKRiPYOya/IW
	 +pv9dy+L1EaitTBN4ffRI3+Yvco8swhQAch4hWEz3Il0LVrKHheYKRSWCQZC6oOEdd3jk
	 VjavQ3tfNGALLx+VyPI56xckr8/f+Wnkf6BGEP0rUDMRBgmEvpXLevOLDBXE8fh6asw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0bgJ17G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA57606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AA57606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0bgJ17G
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93f20b304c0so22334185a.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:34:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797305664; cv=none;
        d=google.com; s=arc-20260327;
        b=Y7og4MgMD6QDbZiaLgzYagDpZXEFURdxbhXTjgb5g/GCIGHPja2xLywLwKP9P/XUew
         BvLe0lf38lcx7cx0RdW02Ov0A09eIxmo3qrEScwu68fnH8Iv44MdfBEtnkBLP3U34CJF
         SrAvjnsnFP0H/DxindPOz8PifglmG0eekxS1dL1fQlEmqmDx6FDM/caaD88FpmnyJ32R
         a5XmYatV3ihl7tlBXZGNbMQ8xolQX70yeMAk4Z1UMl+aojXQ1rfSU2D9iRYo+hXbK+zF
         FNPQ5M/TNUzpda32yBczRxNWQTuaJiBxcVb3IAgq3AmxOlVGeSvZ8OnHd5/FpDgrHEmm
         Ap9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0go0St9XL0kkq7v0BOzhYX6e7cSFMCdMdLQ9p8qilAc=;
        fh=zjyqD0Vaq0yNXBWHx6jfWqvxFyEY4q4F4/tQJQdYWXE=;
        b=AziiKQLBayT5Pje7e1VSqwG/X6h40NzJhAc7zbt6HJ/jJDTBtB8U6g9BMyp4rvMTRE
         IiLmGaOv7rT4SxjRnd/Whqn2VRxUlz2KVCCT8EMh16rLAlH4WvMt3pJ+xaY5FpDSSchm
         F2ZEN2pyL/MR9mivNtMNb96BjfPA0TEMJH32EDEHtQrRaF6A0aK5dujRShnJFTNJ94Rt
         0+32b/jPoPPy5TiRSK+nxhjWgZJJqLTJ+01hIAGso8gckdKWcdg5PX1Mx4un/6MRQbOI
         u8pqoUMuFoMP6iumAOqy6SdX3i8CBs5Xgu68dUxznNWS6neLaI7XSCL40nMZtZVZSVfo
         SA5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797305664; x=1797910464; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0go0St9XL0kkq7v0BOzhYX6e7cSFMCdMdLQ9p8qilAc=;
        b=k0bgJ17GKT3Cfs2Mx48VNRf+/ceXIHVVr0GHHWWcRA7eiVz3J5WSqXw5ExrLViRemu
         vJdbURr6eyBMRMDzeOtX9P4jTfhMKUfZTPT5EYJk82hIfx5YkOF70yJuhLEklVTCnPUW
         GQRl594nNTGzE4SWkvF/dnsr64fLd+ilgn3n/gj1uregXYU29newaTyuY2bcJL6A3seg
         R7cJp+WvbEsYY9kz/THTpeoR4HoEMTvOfw/VJfIHKl6cJ64IslkWqW2vLoUVH1bEtOBj
         1+dkl6c9EIS6mV7Zekguv/q/kQztIExSg8HJvmc0GKNIbaDTtSTd4uTCuL1BBKUrTKGp
         nxBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797305664; x=1797910464;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0go0St9XL0kkq7v0BOzhYX6e7cSFMCdMdLQ9p8qilAc=;
        b=HrcGvxF4msJkGyvyR1vG2/0NxRsWz1bhBGJqRnM2q18WajxwZiwUfSN01KdDxxY1kH
         yvUpVGecdVfuJC6pGcC0Ewdusez2XHvPXmIjFHZvaGiA39KkQls0zDJd66aUWZddL0QK
         4hQKB7MQDwF70xJf3lND01A0DExfLbwUF1ICG0ZnZIzlO7uQYaf8Rmp/IS5rracYgPtB
         uDvwWEMCxZOXbN+vSXbGyp5RRasvKJr4nAQeYYC4g1G5spcWYhAXqyc9vLgiXArVWiGc
         4M8t1Es6pjP4bsf4jigSCnwuKEWqoo2BHBhiYH2ISj5NPqN0xEJlR75ZH07N3W0TelBQ
         TG6w==
X-Forwarded-Encrypted: i=1; AL+hErGkfZVKKt2XjmbT3+/FBVJYerEBFydvxs3ZfT4u1X6ucKBOrEuWrTJ6JgTaz3NF3SGGTceWFz/SRp3cz0s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IyJAMzaEfcs2bYifsm9ClHDlD10IElK/sQglYj3XGjQZXwoWI
	/shh7zcmVdMHiAL+h5WwsX3iUDqPZSxDxjFXytjShCRP/szHhYblLuyUvryFIoEayUeWbYnGAmK
	K04B47sS6hh4yc6tES4yJdx3z8U9yBMHADsqvhC8=
X-Gm-Gg: AZFdTZcZ3T3ahCmxdweIsU47jjdAi3FL1QrTp/Fjyaz5qzjMgTHk2YGP+zSmyHy5SOB
	oTxKz5pxkfv6cYdz+rQK1IgwTa58Uze7mR9lximzDYDFBjPgvxxcEYgDpPW37Xr7axplzBrr5Vs
	RcfI5JRDGqssa+txvG5IAvIVq/Isvc3L3WrfIJ0oXuUXOC42fLHn4Hc++1PdDF5rgWrhPxxbRiP
	v74O7Xv9UJvuBkvIm5LyT/EH0qCMgWnk/1RHJqHOhyMkBMQsn48lehchSQmpqFl0PrrDW7Psrae
	RHVZKggeieAX4QQHIVLc2wCBTCvariVTHvUAGhqVjrYu2XdCpWHNXUvgal0cqGFQhsI9qEAtFfR
	THeN75Xjocsoub5Zt6qPe9w79p0+q4zOYAZZd
X-Received: by 2002:a05:620a:2415:20b0:94c:9f1a:ccce with SMTP id
 af79cd13be357-94caea82b6cmr117130085a.48.1797305663521; Mon, 14 Dec 2026
 19:34:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260416233753.134082-1-physicalmtea@gmail.com>
 <20261209094722-mutt-send-email-mst@kernel.org> <20261214203840.863456-1-stjepan.poljak@gmail.com>
 <20261214162436-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261214162436-mutt-send-email-mst@kernel.org>
From: Jia Jia <physicalmtea@gmail.com>
Date: Tue, 15 Dec 2026 11:33:45 +0800
X-Gm-Features: Aa3M54qozIaeiBx5ImpamUMuhivUfynbZPJCrI1Q5tDFsni04yEGC2uTAwdjbT8
Message-ID: <CAJwVaMJk8krJSabevOb30ApiiHXFWswEVpHNSY2xXbUd_Rmm_g@mail.gmail.com>
Subject: Re: [PATCH] virtio: console: fix use-after-free after failed restore
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Stjepan Poljak <stjepan.poljak@gmail.com>, Amit Shah <amit@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> On Mon, Dec 14, 2026 at 09:38:39PM +0100, Stjepan Poljak wrote:
> > On Tue, Dec 09, 2026 at 09:47:55AM -0500, Michael S. Tsirkin wrote:
> > > Seems way too intrusive. No simpler way to handle this?
> >
> > FWIW the same stale port->out_vq is reachable from a simpler trigger
> > than a failed restore, with no fault injection: unbind virtio_console
> > (or hot-unplug the device) while a port fd is held open, then splice()
> > to that fd. virtcons_remove() -> remove_vqs() frees the vqs; the open
> > fd keeps struct port alive through its kref, but port->out_vq is left
> > dangling, and port_fops_splice_write() dereferences it in
> > is_rproc_serial(port->out_vq->vdev).
> >
> > KASAN, v7.4-rc1, x86-64, CONFIG_REMOTEPROC=y (without it
> > is_rproc_serial() short-circuits before the deref). The reproducer
> > opens a port, unbinds the driver with the fd held open, then splices
> > to it:
> >
> >   BUG: KASAN: slab-use-after-free in port_fops_splice_write+0x431/0x480
> >   Read of size 8 at addr ffff8880028c8220 by task repro/70
> >
> >   Call Trace:
> >    port_fops_splice_write+0x431/0x480
> >    do_splice+0x8b8/0x1e90
> >    __x64_sys_splice+0x146/0x200
> >    do_syscall_64+0xda/0x4b0
> >
> >   Allocated by task 1:
> >    __vring_new_virtqueue_split ... setup_vq ... init_vqs
> >    virtcons_probe
> >
> >   Freed by task 70:
> >    kfree ... vp_del_vqs ... remove_vqs
> >    virtcons_remove
> >    virtio_dev_remove
> >    device_release_driver_internal
> >    unbind_store
> >
> > remove_vqs() is the common teardown for both your restore path
> > (virtcons_freeze -> remove_vqs) and this unplug path (virtcons_remove
> > -> remove_vqs), so nulling the vq pointers there, as you do, covers
> > this case too.
> >
> > On "simpler": you have already made wait_port_writable() the gate, with
> >
> >       if (!port->guest_connected || !port->out_vq)
> >               return -ENODEV;
> >
> > and both the write and splice paths call it. The only reason
> > splice_write still needs its own
> >
> >       if (!port->portdev || !port->out_vq)
> >               return -ENODEV;
> >
> > is that it dereferences port->out_vq in is_rproc_serial() at the top of
> > the function, before it calls wait_port_writable(). Moving that
> > is_rproc_serial() check down to after wait_port_writable() -- where the
> > write path already sits -- makes the dedicated splice guard redundant,
> > and it can go.
> >
> > That is just the one guard, though. splice_write is the only caller
> > that touches a queue before calling wait_port_writable(); the read,
> > control and hvc-console paths don't go through it.
> >
> > Conversely, one part of the nulling earns its keep beyond guarding
> > reads: NULLing portdev->in_vqs/out_vqs also closes a latent
> > double-free. On a failed restore init_vqs() frees those arrays in its
> > error path, and a later unbind frees them again in remove_vqs();
> > today neither path clears the pointer, so the second kfree() is a
> > double-free.
> >
> > Having reviewed the whole patch in detail, my own view is that this
> > breadth is necessary rather than excessive: it is one fix against a
> > wide, staged teardown surface, not several changes bundled, so I would
> > not hold it up as too intrusive. Also, any attempt to simplify, like by
> > using a single flag, simply ended up being more complicated.
> >
> > I can post the full reproducer (a ~40-line program + initramfs) and
> > test whatever shape you settle on.
> >
> > Thanks,
> > Stjepan
>
>
> OK that's more serious to justify the complexity.
> Let's see what Jia Jia comes up with, though.
>

I posted v2 earlier, reusing the existing pm_freezing
state and dropping some checks from v1.

It may not be much simpler overall, and I can't
think of a better approach at the moment.

Thanks.

> And can you confirm the patch fixes all the cases you saw?
>
> --
> MST
