Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797668903;
	b=oYLiifJ7kVKSLKwoAwm3sTocKJ+IyY2/aXfq8km2zExL5rQh8DA0eehchbILQy9p49Q8
	 rggCj66Ozbq7bCN5qTbb43+Nzm56s9mdPP4C3F7fd7/UINRv2diI7pI/W37rHdnStNjKx
	 6ba/2wXf91CuMRKEuKmZkM0Y4tPgMhovrD1x/STnP2V+c50Vu9ntZMecIK7AAFktFGHWm
	 2frimlp2tK1uNLOZt1miJo7jP331HKSAKZNQ5T20vy5Z1lt3sUWegyKDrx6eDINfg/bRT
	 Z83iyj+pvx9jRi0wNG8Ev+GigV4cQ4A5GafXdZvByobBd+3UjOj+CSGwpAFpOQtN3RQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ir502M1Lo9H0Eo2VqkY6VOHUIE4ej9UHRky0/hOU8HY=;
	b=36W52eyJ0iNU79yclHxq12xjoX4U4E+qMUYT/TU4K/eLv1Yz0WdLv2y4ggeJcOqEGzpI
	 gReSE1Cw7/rJ3YRaPKiAT8k6NhByCbAvH4SqdhYhn4jtcNuaJUC8YbymcXl7J86JsqBv3
	 Rhg4VGER8KH7cdbmJHY+MjDR9fxdAJP/QPXPF1kCjDqF5CtfW4NR9dMqJDV8Rm85vC1T2
	 dgWroEynVNw57hFgRXSvt1epJi67ZWeLpgv3w5UyL625hIMRtMRZPromLm16jVgbZqwCw
	 DqMHt1Mm+hRgLwBItTVtsdHGVDgc1WXbQma7gUEhPlLTPBRWqFQW4/MLBzOv2Lx+XVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5ulL0qi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1799606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1799606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5ulL0qi
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b5c0d8a835so25711007b3.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:28:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797668902; cv=none;
        d=google.com; s=arc-20260327;
        b=dA7u/C7Mg1WwQ/36jYU8wIWIgJFu68fbe6LKfc2m1CiiF3Q66NVYKCzqzvp3Gua5EP
         dzqW0CXXE5K3c+GYo2LmvnShdWELl5pRpQVreak4/vJTiRbLL92CKnAQyCrJn+tyas4E
         QmgQShiPtLzJoYZtqF4g/loLqj8tm5qX7fdoBJq92LZRPI5Z/4ZigZ/8Oz+cE9q77Bm7
         IsoL0pyfGnwjIGhHkhpCYo2Wp1iX/pR23DbsHqU0kgRyLcAhZC4BCo+fc3HLcFBUG1Ie
         NMKV937JoD1G9yK/kZTlvLWK4U64argU7honk3r8+dnSm06Mn+fWFl3PC3X4ALkDbIXw
         Ql1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ir502M1Lo9H0Eo2VqkY6VOHUIE4ej9UHRky0/hOU8HY=;
        fh=+q+Kl4/sirSoXz8sOfpeCpyVp98AyYD4kKCixpf/NqY=;
        b=OWC+iAFot0aX7XPkdLAPlrNg1QCwcHpoigVZjq7qIcFdS6zexG4H4W8T2BRR/eohJp
         dnQUZERkkGgJThFEnQh0LB4fqaKT94Eqe8Y9KXlC6h1LXllKdgX9wPOqunFOBfXKZcFU
         WQkf+mrVhTKuYw28JbThldOuEtoVY2Qx3BJy9T1i8CIHgzmYvvjljCauoHILqPWq33BJ
         iNXIwFzeNskWDK3E5hjWNOdpEkDE7wNer4ZQNJStyrmilW+FcNYhF5ZDjk5ztClALt3S
         ONxbsN2tLWotEfv0W0b5xK/ZcaAuTOK0bYI3085zWkfcAeQReApa346W3jfVbarDiHLo
         fFoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668902; x=1798273702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ir502M1Lo9H0Eo2VqkY6VOHUIE4ej9UHRky0/hOU8HY=;
        b=U5ulL0qie8M+iL5RCRNaf0i/h5OspZdYBim8yEEmwYNoJW2V1Brqy8nFlTt5OWL0M/
         oldGoLb+lOXSVcyPpRX+HvHQreYX8Mh6AeLAZf0bpAEvG06+gZOSnvi0Lt9dJGOfYBDq
         OImvB9mPO1W15DIB+yEmJxPM3M1VR27qxHCFYOeANjl0cPGd78FIFQbLCZiUvekk9nHS
         Rcja7x14ozPWU/6LzTRi5WFOJGhCMlzJA6tuWTjWPB/irXPsVO4XB6Ks7htLSGA06Avr
         obEmF0ZEh5Qtrs3BndxFeeShRX0WnqArudLF3Y7WG8ZiPG3rVTH1alLi0Y26ZnNYzR3o
         sRBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668902; x=1798273702;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ir502M1Lo9H0Eo2VqkY6VOHUIE4ej9UHRky0/hOU8HY=;
        b=sr595GdLFohwhuu5s/F8igv+CrLisKyw9dH5UEHQJuK35QEb6Dx86u6d6WBqsFfSOI
         /mPSrZ3B6N6VNnvAkovwqVIDaIflBa3TfZyOzqluN4KaUE6mNauYsZ6AH+wkJSkFjRCX
         QWirB8PdtQ+Kzwt0gGukwiICPRlQL1jbZqlQkB+D4YNE4LpgVquYtDRtqSw08LptBNbT
         4uI6C50Wz9XITcL9fjuOBTr17wUIYoxBpNR35HF12WGi8JzuKvFiU/eY4Ji5Uf/dSxOn
         K8t4DzyY893Q2yYVkU+lP87CZtTq7U1BfssJO+M2kwwfYwv7wm4Xy1o+HCGyx+LxEzYT
         6Ljw==
X-Forwarded-Encrypted: i=1; AL+hErFFZnUmWSJb5yg4LTIx+KqUti4Tj0T4h68YAcld+npN+mEQY9zITmhA89pabI6DGkcduaqizuoX+aFzKRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbePoh/RjvhhZmEQAClAMC1w4wV8E8CjgKxa4WKzXJ++TK7bs9
	7Y5vFg0hv7ZZPUUeCgQvMWEZjT/W14n9GFzLsiS9ykcXnb7tngxpE/cpOY6HOSxxMrZlLHlROpA
	EPbEqYon7fxCNNezPuJL3ARRQe2fsIkw=
X-Gm-Gg: AZFdTZcMlptjFWMnJEQ9RWiJBKCc1pzL/pSTt/Ykfq5zxIan8u8eBn7OUKJUkY0gxSr
	vEHUa5iIIGwiaISNb3zErHWbA1NRJyMvcX+OykBDJwhtpjiiQuJFvHx42FRLbLOLjaATj6Gj0po
	19lrEVZuxpVHEsm1gwugZMYgkmjnX24ako7o19rf7E3xqaE0COjVxKWE37zLYooF5fpskpnIiE4
	CPU1SfvsYd9MzEtRdGN7hl0QgwbzxgndwESLqwwUf8EFNDDhL5x5Bzbe376ab1eZatoKtWj+o0b
	Vu2mQa2dtaBcCgDmGuGP+LDxs54ZQXtagppuqV0z79XQmYs8NwEhBGLuYwFD8lo6WiQEowUcDwJ
	7VbN0a2D/vkrXF6gYjcZ1j7h41T6irKwLNPetVx8vqCvxfQnt697DiBwdhgRB1/ouhJyZWHO4HW
	RecJYe7w==
X-Received: by 2002:a05:690e:47dd:20b0:67d:bd3b:3b63 with SMTP id
 956f58d0204a3-681d9e968bbmr229984d50.30.1797668901886; Sat, 19 Dec 2026
 00:28:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261114062448.1513-1-arpe1618@gmail.com>
In-Reply-To: <20261114062448.1513-1-arpe1618@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 17:28:11 +0900
X-Gm-Features: Aa3M54oiGD1mv8wRB3H_s-yb0aMN-lswpI7zqzYYraNyP18Xk_2pOlqttVM6GPg
Message-ID: <CAKbEznuogFvBj1zys3R-DkGP+D3O0N8mTWq_1=f0ptfkSpzzwA@mail.gmail.com>
Subject: Re: [PATCH] drm/imagination: Flush the MMU caches after unmaps done
 by a map
To: Jiwoo Kim <arpe1618@gmail.com>
Cc: Alessio Belle <alessio.belle@imgtec.com>, 
	Luigi Santivetti <luigi.santivetti@imgtec.com>, Donald Robson <donald.robson@imgtec.com>, 
	Matt Coster <opensource@mtcoster.net>, Sarah Walker <sarah.walker@imgtec.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jiwoo,

On Sat, Nov 14, 2026 at 3:24=E2=80=AFPM Jiwoo Kim <arpe1618@gmail.com> wrot=
e:
>
> pvr_mmu_op_context_destroy() flushes the MMU caches right away for
> unmap operations, but defers the flush for map operations, which it
> tells apart by op_ctx->map.sgt being set.
>
> A DRM_IOCTL_PVR_VM_MAP over a range that overlaps existing mappings
> unmaps those through the gpuva unmap and remap callbacks, with the op
> context of the map operation. The flush for these unmaps is then
> deferred like for a plain map, although the page tables that the
> unmaps emptied are freed in pvr_mmu_op_context_destroy(), and a mapping
> that is replaced entirely no longer holds a reference to its BO. Until
> the next call to pvr_mmu_flush_exec(), the MMU caches can still refer
> to the freed page tables and to the pages that were mapped there.
>
> Record in the op context that pvr_mmu_unmap() was called with it, and
> flush the caches right away in that case as well, before the emptied
> page tables are freed, as is already done for unmap operations and as
> the comment of pvr_mmu_flush_exec() requires for unmaps.
>
> This was found with an AI coding assistant, which also drafted this
> patch and its changelog. It has not been reproduced, and the change
> has only been compile-tested.

My understanding of the context is:

- Unlike a map, an unmap must be flushed right away. Otherwise, the GPU
  can reach the freed page tables and pages through stale translations
  in its MMU caches (UAF).
- A VM_MAP also unmaps the parts of existing mappings it overlaps.
  However, the flush condition only checks whether the op is a map
  (op_ctx->map.sgt), so the flush is deferred in that case.

So this makes sense to me.

Reviewed-by: Gyeyoung Baek <gye976@gmail.com>

FYI, patch 4 of my series [1] fixes the same issue while reworking the
bind paths. If this one lands first, I'll rebase on top of it.

[1] https://lore.kernel.org/r/20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e8=
3@gmail.com

--=20
Thanks,
Gyeyoung
