Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795994727;
	b=g6e3dLQ99oa2KiLKp2jIxLxEGgn5SPAE+PQ6xZqX/vkwZlGRWapq4sBg0ommr25ux/Jl
	 s2YE7BYoGdLesbnp+MPrUaaYMARYsuEOrfAAyMb83QS7YH8lImiVpXOE138LsL0dGRQ5G
	 F7J75PjI/pW6za86WHPc450YuavJxAutHcBFjJGSzU4mBaJMhMmmocctHTeROAJdM6EDj
	 swCZ3Pitg4fmf0j2eFEHi/lXicCY/UwL0F+mHtekxQRCTKauq4x6hzJEeygiwmHwWSZvS
	 5LI5psi4icy6k6jTI4q+7WW0pfFBmYf9AT0p96pxIV608ZmVdwqnRMOCrq8Erb787KQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6MAI4P7sUz9iWdfKU5kB2L2nDYbGcQQzhTukROUMT6I=;
	b=GCW3u6o0F8rKLwDKqFyuHcGzUOMMzebFjcU/Md1z2PzLXx4Hqn7gXDFSv9hVkIL9lb5A
	 U4yAz/t6mDzzEqkB/qIDuJBnybcBcjlO+hmmV/wEK2VAzuh/Pn6Pxw2l9xqiLSUTdf3TU
	 YpkRBJWrPmICVgy/ykvbz3aZO9yaYpNOjMMUXAJu9yAvRB1fY1YdjastiXKrArTMFYGGq
	 JtXAICMutg07I075ITtl5uWPNZTf3nqu43GSmmxUoE+lrXJB2vSsqFJJsY8QHENT9ia8Y
	 RT0j5d7i2OPh46XIpw9WZRwsgRYF8CYKc6ZVCfVN6P2LbvDi8gF7FphOj+F+oQ0n0Cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BPntBggI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED78F606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED78F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BPntBggI
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c158c4c15fso11413183e87.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:25:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795994725; cv=none;
        d=google.com; s=arc-20260327;
        b=YhTTskZbUmg428iJeXztGIpI33Stqskc1lxCK8S5Lk/oGa3MF8SErqdQnsMD2eRvFf
         pjUGIMYsHy3uWg3l+5su5Pjr5JxclxKpCldaaRhVhrLduQDr3vzE8VikR4TEq4qrfCTC
         1IXxXfCm0cw+puH2dZGjPKEk268lCbJl2vjuaioDC/PIJvPkMgEgbjibHJcX7Rvt5vn5
         c0jZXcn5Xpb2YHyIonEIVXsUNpVmK0+RUE0+qh0LZ4r+gF+L5HADLJr1i6StbSRiI5Mv
         RtNppsF/JVRdyr8Gd6z5st4FK2YA5v8LmRKrHERArj7i9k5rfI26V70CIc94RhvFKjnU
         RyuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6MAI4P7sUz9iWdfKU5kB2L2nDYbGcQQzhTukROUMT6I=;
        fh=Pp19YwhLU/T4YGfCFVbfB8MSw/nnGgiJcs1lKU0ekNU=;
        b=cbyS7nVWQ5y0wFBEGDr1NWxVBbm9YhrG3bqT3CoK5Dn4BwScO1zENV0FIwOgoq50OH
         27p4ne9yI5qdP2tlH7FPw4b5keiHhy0NNkwCVH3zQOOX0or9Eysj00qPdfs/qQ4vKhHm
         YMWt4++/CyEX/8GObp5UuBMgBipPoUweU0bTghxTiESlVHgCC2B/CX1rG/dc5NuFVPsv
         eFIsTTsanPQJhhqz3kzicnuUj1qI6Ko2VoXXZy5uPnsJ/nXD59r2v3w2CgmBKLHKoCvp
         I+eZxj851E/WB3tAB1GA96piT5yP8H6OFBPVG4XzAZXEUCnT/XhrNEKC27HHjdmH8AYZ
         Gw0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795994725; x=1796599525; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6MAI4P7sUz9iWdfKU5kB2L2nDYbGcQQzhTukROUMT6I=;
        b=BPntBggIhbG1BlUgGJO6+M8VU2IzUdvvcvRNaJ96+t0xTD1XcNBPJWnq9Jx80vN8Qb
         y47xjS0ecGfneLR5KoGQ119llvau/44f41jWURQATtNd3oxnqdI2pYi+A+pX5tZnMqc5
         jjRN8pvnyaw5h/X9tklvb8AxjK9DwjxQUo07V6NvaTntxI/uFRHuoueivecbHL82Vt4L
         CPLpiuLIU65OTVOgKUjwXpf1UgiJRKTIdtS4NMLqyCy4hxyjz/eu/65g9RVIwEFrRnQq
         ELhXRajPm2kF0bezmltBHqHTfs0B4Vy5S38aVTVynV+3OG31bBAkYn6Qax1QrtEDAr7C
         /pyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795994725; x=1796599525;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6MAI4P7sUz9iWdfKU5kB2L2nDYbGcQQzhTukROUMT6I=;
        b=WgwaSUlUfrDKIlOLe0dsbVfh8O7bHlI1Nd7Phc+eve1Y9EId+ldaaGD/JdsK1q6M5B
         T17GoXpR0FBpABPBgYD0wE0/kzlhxYIGRlogWaiQ1jkEuDTE7w/OekXlw9UmGPWNcZ9L
         G4kDkvk0aZFlSM2hHHDRAoK+tIudxzODuJiqdxth2VcGncnXFbq2psJlhsEl7iKT3nL0
         QGEWZargtiaeq6P55F8/4WDLMFtucqo9iWJy3IXaP6+KoO5nESKmJAQJgaXjfRDADBC8
         eNoComUeBlRbTV4ener3xmihUGOYjO3/QzDA7uhAsGMIansec6atknFro7O6PoGTfuPQ
         M3uw==
X-Forwarded-Encrypted: i=1; AL+hErEwYED7ZAvdIc5IuJhNJsNEbMgV3ao1I2DH4RFqzxG+XPXMVSfrSchu4nykn0PYYec1OUZxZalf3nj10I8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Ppw5HBppVbdVuXgOKzE2ZRhpKzuVCNkOYtyI0dFOnR6u4IyNn
	SMDHJf0tWiLIhp/f1ZtqA65ASnrCGEWmrr8r1uNw0mDq17sASlzGTrZTvaMGoI0RaOS3xA/SYbH
	WsIEFvnS5r8D2tnL8EE+7p1EAeydETJs=
X-Gm-Gg: AZFdTZcZbPabAzQXHLNgbcUninxbemNpIV9KF1c8whWmAvXlAb+3BOqerzbMhGyzAob
	ZOUymrwT6jeNPevUkk5F6EdE8bdiJ06t59mSgpgAE6oL3YUqYzOQy4migGUW3otpbEfalDonCoh
	4rp2hlboeZSKyLc5aV3vnXYbTZaYPHsNJ8m/bBx5Dy3bgwWvMFt9TZqazWGqLBBnKJ58X+nmM6d
	0oW3shviw4StYeY7oZf1WyfbQD92T67rwhwR2vwxeKOTL/ldtVrogkrTCdnr77q7NFtK9OIuxBE
	SuKWCNLxajqZmJDbW6GMH+eEapAP4s9hma5tae45Jz3SZFGDFRcyb3lMfaanuLIlFE6f0lQoIPY
	jFQsl8bzkCwXLzKMyJHZMnp9Ek1z/phuqt3EP
X-Received: by 2002:a05:6512:3993:b0:5c3:36da:61a2 with SMTP id
 2adb3069b0e04-5c336dbd284mr2438864e87.30.1795994724856; Sun, 29 Nov 2026
 15:25:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129184024.1092604-2-oss.patchbox@gmail.com> <2026112954-oops-pretext-8feb@gregkh>
In-Reply-To: <2026112954-oops-pretext-8feb@gregkh>
From: Yuho Choi <oss.patchbox@gmail.com>
Date: Sun, 29 Nov 2026 18:25:13 -0500
X-Gm-Features: Aa3M54pp_jJtiqIyyB2vWQbLvfDGWeldayesMSjTDW5OIJfg0Yd-es1UmcQLSOc
Message-ID: <CAGG=RgB-GKZFLsUSvDNO4ycRxfKhRPMT+10ecumpF3ZDHfR=yA@mail.gmail.com>
Subject: Re: [PATCH] uio_hv_generic: Close the channel on remove if it is
 still open
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Michael Kelley <mhklinux@outlook.com>, 
	Emerson Busson <emersonbusson@gmail.com>, linux-hyperv@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thank you for the review. I should have said this in the patch:
I used an LLM to help write the patch and changelog. The test below the
"---" was run as described.

On Sun, 29 Nov 2026 at 13:59, Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> > +     if (atomic_read(&pdata->refcnt)) {
> > +             vmbus_disconnect_ring(dev->channel);
> > +             pdata->keep_ring = true;
>
> What's to keep the refcnt from changing right after you read it?

It cannot change there. uio_unregister_device() clears idev->info under
info_lock, and the uio core only calls ->open() and ->release() under
that lock while info is set, so neither can run after it returns. I
will add a comment.

> LLMs love to add boolean flags, are you sure you can't do it without it
> and just properly use the reference count logic instead?

You are right, it is not needed. The refcnt check in hv_uio_remove() is
enough, and I will drop the hv_uio_release() part, which I could not
trigger.

> > +     }
> > +     put_device(uio_dev);
>
> This feels wrong, how is this code working at all today without this
> reference count decrement?

It pairs with the get_device() added above uio_unregister_device().
hv_uio_channel_cb() uses info->uio_dev, and if the file is closed right
after unregistering, uio_release() may free the uio device while the
callback can still run. The reference keeps it until
vmbus_disconnect_ring() returns.

> And why does pdata have a reference count independent of uio_dev?

It counts open files, so the channel is opened on the first open and
closed on the last close (cdfa835c6e5e). The uio device's count also
includes the registration, and the driver is not told when it drops.

I will send a v2 without the flag, incorporating your comments.

Thanks
