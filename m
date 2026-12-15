Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797303750;
	b=B3GO0ULU3QdM9UcH8/x/5WhCz3nlFLDns3odSEtZHSqLNjLx9eBIW/a5V677kIBNQrv0
	 AjG3Xa3U9nzVZyi7SGuWkLhvZAL05Z17aEKW79bAMnjv+GP1gANTz7mrlJWg4GtyDfQJv
	 HM1Rlq/VGyZ+zHhLzqBtaxAJYN7wE+IctfAeAHapw4ogKbOFfDL541+ToeCmGKQDst1SP
	 DNHOq7SHLSagAitaFf7vBNapNWv7BQuaLIKxYi5gSlwflmFlMfihRAyPDLkbC4OYolAm/
	 3dDuBUjvRjd1uYYrXYM4C1Y0kXpowaddD8/q1CQYzXmvPANmkgP3U5UcR8R49W7EcqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+pOZ+fIUKIkL3lIl5pc7LXi1IO4huQMpgo+KzDIVpNQ=;
	b=cuwPamX8WL9EgDx53zWvGcQCJaXkrof2haCS2Zq3E+SCwom1jKw08+C1wtSCxJ7fKaN2
	 vFQ4paT7tJS/q8HVdNtiBpnk0j7KkQyqZbstm0lRdido5099DbmwMzg3MMfu8UMFqMN2f
	 iT/XQvcb5PgnE5aWkP3f7TSrCmP2gC6yoNSliCwYFhoN7qK/BBpxU4QIVE9uwWFHx+mOV
	 ODJ+hj/5p+UqJl+zwMoiut0pQR763Fo4Bs20gNjWk4PqfWBOAR607rihwDGgSvAhASYxr
	 V6Y0le57D8wHOUOpximxiUtV4K3CYBLH4JarJed7yswFerHfr/auaG3FFfkx1ADsIow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJx05GeP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9536B606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9536B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJx05GeP
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94caa6bc4d1so42941185a.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:02:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797303748; cv=none;
        d=google.com; s=arc-20260327;
        b=EyU5w8KM3CN4XCKXk1WeoOmL/76csb9Wnn52bilEFvgV+ypHf16JHuAWq8MtRkIEW6
         +v+MGqDlyhF37UUPhLwVC5qh1m4yLkJlj8IT0gyWuoy1iEFuyMU/zIDamVrPc8omhMjB
         K/g1EjJt0eIHdfIXlJVmQuULvyee5yreT310kHX+Erd5qAmflZzgZJlXX6hWepv8lW7/
         8zRuDW0OQ7m0yvRHpkFZVLDZ2IyrE9KVAfUTA8m0uqJ3x/dwYpBlwqFZXdn03huQBmK/
         hdxxYWtY4I/YTLFDqqggi63av3nM7p3ZBpACRMZsOaI5rCexzjCd0sC6KMXoDU4vOGKK
         Z2ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+pOZ+fIUKIkL3lIl5pc7LXi1IO4huQMpgo+KzDIVpNQ=;
        fh=GzbT/8g4MmVJ+YXNmytR0aLPw6RsrAnLUkSrhG2O0zg=;
        b=iuHbwiSTzp6Mt4/RgibVCeb+5gV1X2SDT8a+57xILCXqE4mAZo548AvotxFDnBMYm4
         /+rOuZEaoRZHFwZfu6WkPRoylls30Jl5EErxAP5jjsyPd4SPeNi2C779Ku6JQ1gm4ymv
         QmamSQjts0Ml25PMj9+EB3ONPTXmCXUqYR2yXdKiNzUDe29hvXUiL0GNGyRfOFDprsdx
         a+2RCV7VhGunbMF1BA1FnmJX1A+Ja5UXqHLPUwSX3QuzxH8X3T/DM+iXp9fN2Qczdxsg
         H01MklK/ZdN8G3ieouarBZ4PdrLh20QiPuwYawjzqp00TTEb6PXZ5y3MzHjhnajIt2zt
         W7tw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797303748; x=1797908548; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+pOZ+fIUKIkL3lIl5pc7LXi1IO4huQMpgo+KzDIVpNQ=;
        b=iJx05GePUVtKUenx9FXv4WxqnUu+PJcT3oq0sk+sXZmZdz7IgZVvbC/LL5zisS/K01
         xR5XXRG2L7wV0BC1KF03fAw6uWF9el4GzFaSHsCgRfDx0HGoocOtfO3Y/VbWYlo2Dfq4
         JC04ElVQHOZBxb7UjH9VA2K8fXb76fEPWzgWQyOI+ilCKNWHY3gtgNvKzzoLIBx8u3VM
         JLf0EMty5K2eO8Oyu2XNbImGLP7TRuYBjxjdxXDA/J5cMmae/eI0LUv5ld2FEbS9GoNn
         voGxLYVvUGar/Tof/sIeGaL44YzffSFpYeqbFHI9Znu4Q+2HggpaSL8zF1bs9S99dxH/
         zhKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303748; x=1797908548;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+pOZ+fIUKIkL3lIl5pc7LXi1IO4huQMpgo+KzDIVpNQ=;
        b=jOuELAA0ibOUWlGEn6haIcbtOu1AFvN3G8ftzqU0V32RMR+MxPXogl24G2KMg5PNR0
         sbO5aTpO0gcRc/Xp7QGAXquS224LFs6KYNL+F2gBq2H4FhOklzfsQZJ+8YJV5JwIUC9Z
         qA3S9PgbdunJTr2Y+W/e3HbKBfsCDRlpdDU3iQgytVNLVukvmBc6t3YlMX7fkAiOHH0E
         bCYmRz6pHawwD1LrhbYH85YCNsneqWm12eCZjeuXw6dZH5uR2hoG7ds3qdnVb7X1Mf60
         Bkc0/MbwjnPFbzY1yNt/DH1wqU34f1MwkO+QvgjCy+EmEr1K8Vb+7+Y5r4PdCsyrlciQ
         Eyvg==
X-Forwarded-Encrypted: i=1; AL+hErEHvvFbuzPTwLgVDk/KryixHxkGB/H97ae6KPlAxEqITraBiHJir+wIrzu2xNy8I9DYvF2CNsRyP1L48T0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JQqEg23voZQXn5P1EtnQk/4RjvQFceoeob2ypQ1HTf2FnOZdM
	hNlUFUY3mqQn7e2qA4kwbxsIR8x/NQB5jD3BXMmke3d0RCrotzPhwgb23MmptuQQQGZbkasq5Pj
	kwBkWvKwn4DhMcJzEl3mWZgnkFqtSc+k=
X-Gm-Gg: AZFdTZfMxerJCSLe//HbsJCMw5Tq340ci1JWghy5idg0SJSDjYpN4cqus/lmmOFT5xf
	OgmfSrN71tX/nEL6nz5opVijb3V2lis6UpQgoFMnNq2EmmIkRTzHMEarWcYMMAS3BhC2ByTA4PR
	sC469Zldkrp/uKJ0CDIA5/X5n/A3IBZ/bEK3iwqpBS8FidtszMGlA6UbNw4zl9/+/VOZ3RaSuLM
	3XhJKv0ZkyndzQB7F/N6M2xUaKnCHaxYz6YK0ToHMg+VRBVzeMKH8k9lWMoSqa4yPn7CCj7RMaG
	I0B2FzmscsMvuafsfWinqmVpFC6uv/DP+QDhLpQXy4NZp9OlUFrKUcomlJNUHh9g3u7hXjpiaJ0
	sxlrjSRV7IgqR9VG3On9LXwmUM7kHs1AmpqduK0ByB1NnWZmwZyptf17++w==
X-Received: by 2002:a05:620a:2890:b0:94a:a962:df8a with SMTP id
 af79cd13be357-94b0038ea73mr1669331385a.60.1797303747518; Mon, 14 Dec 2026
 19:02:27 -0800 (PST)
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
In-Reply-To: <20261214203840.863456-1-stjepan.poljak@gmail.com>
From: Jia Jia <physicalmtea@gmail.com>
Date: Tue, 15 Dec 2026 11:01:50 +0800
X-Gm-Features: Aa3M54pqeT3hMm3PeDNggDTLe_8Un_fbXRaickLMP-ZbTxjIulXQn1bzYVhdk40
Message-ID: <CAJwVaML6c1aanqCu2Ww7h5sbBn1FZ4Ohs-D0RAc+m0HFNjX2Mg@mail.gmail.com>
Subject: Re: [PATCH] virtio: console: fix use-after-free after failed restore
To: Stjepan Poljak <stjepan.poljak@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Amit Shah <amit@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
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

Thanks for the pointer and the detailed review, Stjepan. I'll try to
reproduce the unbind + splice() case as well.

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
>         if (!port->guest_connected || !port->out_vq)
>                 return -ENODEV;
>
> and both the write and splice paths call it. The only reason
> splice_write still needs its own
>
>         if (!port->portdev || !port->out_vq)
>                 return -ENODEV;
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
