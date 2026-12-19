Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797667346;
	b=2Fac/vPYSm+I1KiYGOgA0yk+Yay+qKXh/cDVcrDF89iroKAtJgLHiruy6FQAg1ciytqH
	 W50Ms5K5j1DxIiILIJalCWi9IGAxRrOa9YX+dWiB1hnVronkTWbhuFQi6vCe3pqBdvA0K
	 dg2XHJEaLUQCjAwML9+eXvfLc+aRErEHINXXoFkLpQS/yxZQOPIvwcnn84s4QMjldB+aN
	 AQWZUDNomocljrzRauX0r6hijHwxte16+pO1P5KNrG07eyvDoayQjVpld5B9VNffTCB5G
	 gTLrMwin4O4O+MS1pQUKgx0lxfdQKqfcJ+dYwt+sE96zVSzxZa4FR/Am0GnW9tkJFOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4Srg2tO5LDMHzDlkpWFab1gFHqQabFLnPvLNzJ3yEck=;
	b=KJae8KRz10Phwrm5Mmq4kcgUSMN4yw5qP7fPBEednPFp7QGCEKIAZMZWtB5hnAeIfKuz
	 Pp4txfdJ5d2gPW73txSGl/w5pmjeaDqhPi2kIzPgE4exe1Iwqrk27uu/+npY6qwdWJZ1R
	 Fn6o8e/Ka8a6d4VVUnaG+aNvPTB3ZdGacc+11Apj5qOj2CKeIxoM/lZX9h+O5fcrCQq/q
	 ZPAX021bde2hMLRdnhyH2RJBbDwA1ZkDEC5cxuwl9C+txLspo+DHYJjahT093tAf+U+PJ
	 Vld0Prpel0phHu4F7Nr39GTejbpu8BPMuiGjnIxNU7r3mZGNk4vx6M4pybZuKHMdSAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KgU8pk+a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D12606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68D12606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KgU8pk+a
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b7c5cd6c67so26942477b3.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:02:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797667345; cv=none;
        d=google.com; s=arc-20260327;
        b=JEQjxlA5B835RZeEUqNTile1iv2P4SBFU8IFs4j0gzXuLCLWaTdUU7tgE35jnmevml
         zzGJcbdkhHkR5Xps6BGY+qjf3N5ADpJ/MpLgZtS/slIELXUy8qk9YSx9x012JFd5JhHQ
         Mu/mOxUj8rPTqw8Dh8RPoxeh8atphknYW2RInAHXyirrN0hlswaRfv8D3WxKNiIg2QGn
         2jgF77UdzQ7oBIlsv8XqpW8eRCbW70jGRIoJNBILA1YDuG8VSQ38bq1xTPJpKsz4nUsL
         ayVeTQU6r9KRpkFGQ8BdNmG+MIxe25Wa/khw1iB+TTjBlJMlJgJMjZdnUejLRJOOKURo
         XcHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4Srg2tO5LDMHzDlkpWFab1gFHqQabFLnPvLNzJ3yEck=;
        fh=9r+9gS+S4/f6vTPObdDv20xthBbw/823o0mkKJeEP/I=;
        b=SFCwNT4SooLqy1pDMJYBoHiLs9xwyXRQoECzR1GDRYi13njj5/mmBDQXmCiST6hvzP
         tlkb17Cf9HYgWV24j3+io78oi7Ol5PMHeJjoBDd0cGZOmMr5zLCr3mtpOHdvFPFOY+3n
         mmwNzT12cO/awfKJ2hNCO1f3GIQwmBM597DsTF6ECc5LyzA1Play/92QFbo+S3y1jIyb
         ZKjMe8YEO6eQeZldYEteieZv3Goq51yk1v9XqU6xhqYRSW4CrFymOUKOa+XVje8TN0HV
         0yc1Bn91xPfj7EYX1Wz6QBjKrRbPo9Br+k7FRwEExIfDO2dgbjAY2XAnwLpN4YG3LH+0
         0FZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797667345; x=1798272145; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Srg2tO5LDMHzDlkpWFab1gFHqQabFLnPvLNzJ3yEck=;
        b=KgU8pk+aiS2qlYnsSVNiuX+UEtHO33i57pRHGbSDveSzwiSN92vUatsQdubq056+w2
         kzeEWfxoMagmNF69xZkZwmnhRYtESW0i5+54e+rXatNiylMmUyyVLHK1Ulq3Wpqdbqj4
         v10P9IQEA+6RkuN9BVlSL3G6wCj2yvZhJ9uM9L3IGTbjKcFmQLv+O+odzoQzyEL0TNMz
         3rhUv6WCNPD11fAnffaK2Q+2fmHxWrsqpF2XdY6NUrvmV+7BflcUmNHY6Lk7UisLVXtV
         apDU2ecsY4Dqm5rmeJgDLw7ndT6efni1CKEaG/JsoTB4dES83R+fWZ/YuwmXvCGkeeyc
         tyFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797667345; x=1798272145;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4Srg2tO5LDMHzDlkpWFab1gFHqQabFLnPvLNzJ3yEck=;
        b=W6kOgDlDMbxmj6Pxm60IdL8sxFii89dgwLhMnfsMarWM7zVbG5zkjiACXmjuBwA+f/
         IJb2N634wupegzGUhkkKJQ50Jal5b+B9muk89ff2gmEFXOuV8KXeh9hvLGTOcpEhyk/n
         dOz+wp52SuH5eAADD6/Rg4NyZYFakJpt+bndouikQVsYFB2wVsrhiUXcoUV9P2KU57GW
         AQgLxFTQDVs8FKG6ZDf2frfBP4vWo5saO2pVG4YNcZPFLoSwTo/Yq/dCGN1S/3CjO0gO
         ITi2lQu5rrj5mhi9M0VPTvw0PFY+cfHGSM4LhyPeLgNB5jiu389lBSDrWpPWV7qpN7hF
         nydg==
X-Forwarded-Encrypted: i=1; AL+hErH4kHDQvWkdeOiqTkDT1JlaezpuNH8Wi9cUhYgPA4fOFWmIbSEl5TBUxjqyWBIUjI6GcNvxyT5uvBN9cdo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBfdmHBkWvYQlgPZXTqDmz+KPdMXG4b9eK0aU1akd0YynVREON
	KrDmDRie3YX8qpUyUQn5CO+GAnSv0q9Un23aLNDrbzriao96C2ofknvs8gtf7GwE4BhRYTPE290
	uF/qfZyBqxfO/SGB6dptzPfbajgU4Omo=
X-Gm-Gg: AZFdTZfEa662ESlIrnWt7sh31paWF9indkeTEtQwCdx40767ntiGxraVxi5tMiPfIjX
	O0NGmOU1ZODte3UHvV/jG0ABn0ukzcDEAtxDrEdS6czVfjsfL+OA/R2SMqMJ/VBRu6JqGXI3LsG
	Mwek8qmgf+iotAXYhaNwcLZtTdRlJ23qlfBVNqiIhqGA2E9Q8XUz2e+wPWsinbnejG3jkMaee1y
	x2a3djt1i7Z93WO2qEU4TWuWoeOGzHFyYBXzjA91UXtH3WxYYiSk2qlxoSJLTAICerCYMrQFHSe
	omjJHwRYYMZlUCzO/AabLkqB2ClLDobewFmG7sdkWh/H6Y7UMwJK2VBoL5DPKtICzkGY2b8j/yR
	dG1KM1tc8HjF0f0HUFeaclclCNtgQa2wyWGJjypsz53ifcSxqzvmozR3B5R4ey2HX+ZkS1tMDAC
	dy8oXHgrU=
X-Received: by 2002:a05:690e:23d1:b0:680:ab94:103e with SMTP id
 956f58d0204a3-681d9e81fb1mr219643d50.25.1797667345244; Sat, 19 Dec 2026
 00:02:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com> <20261219-pvr-vm-bind-v3-prep-v1-4-fc2a400f9e83@gmail.com>
In-Reply-To: <20261219-pvr-vm-bind-v3-prep-v1-4-fc2a400f9e83@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 17:02:12 +0900
X-Gm-Features: Aa3M54pCgRimdw28gK2ly23-nVvNzZRwOJwepuIKZ1nwJ1ELMQTrmuQ9O_JpbnA
Message-ID: <CAKbEznubEXDKxWGcF-NrtMT0wBJk1soC1fjz-ZdwLeHVv=_Gfg@mail.gmail.com>
Subject: Re: [PATCH 4/7] drm/imagination: Fix UAF of removed VAs before the
 MMU flush
To: Alessio Belle <alessio.belle@imgtec.com>, 
	Luigi Santivetti <luigi.santivetti@imgtec.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matt Coster <opensource@mtcoster.net>, Sarah Walker <sarah.walker@imgtec.com>, 
	Donald Robson <donald.robson@imgtec.com>, Sumit Semwal <sumits@kernel.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
	linaro-mm-sig@lists.linaro.org, Sashiko <sashiko-bot@kernel.org>, 
	Jiwoo Kim <arpe1618@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi all,

> The unmap and remap callbacks unlink the removed VA right away. The
> problem is when that VA holds the last reference to its vm_bo: the vm_bo
> and the GEM pages can be freed as soon as it is unlinked. But the
> callbacks run before the MMU flush, so the GPU TLB still holds
> translations to those pages. The GPU can therefore reach the freed pages
> (use-after-free). Defer the unlink to fini(), the release stage after
> the flush: collect the VAs on a per-op list in the callbacks and unlink
> them all in fini().
>
> Also fix a missing flush for maps that overwrite existing mappings. A
> map can also need an immediate flush: when it overlaps existing
> mappings, the overlapped parts are removed. However, the flush
> condition only checked for unmaps, so the flush of such a map was
> deferred until the next job submission. In the meantime, the GPU could
> hit a use-after-free. Flush such maps immediately as well.

Sorry, I missed polishing the commit message of this patch.
The message I intended is as follows:

The unmap and remap callbacks unlink removed VAs right away, before the
MMU flush. This unlink can cause a chain of frees:

  unlink
    -> if it drops the last reference to the vm_bo, the vm_bo is freed
      -> if the vm_bo held the last reference to the GEM, the GEM is
         freed

As this happens before the flush, the GPU can still access the freed GEM.
So, defer the unlink to fini(), after the flush.

However, maps defer their flush, so a map that removes VAs by
overlapping existing mappings reaches fini() without a flush. Therefore,
flush an op that removed VAs right away, even if it is a map.

-- 
Thanks,
Gyeyoung
