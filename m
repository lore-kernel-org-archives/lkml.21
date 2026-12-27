Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798364467;
	b=wWhaTmEPYb92FRTt5UlD3aE3/HaEPfhUVECEMeWlIzcS60Bmhg70+jbflZtdRDlXmMJ0
	 hdGewA5UdlsuKPSavAfFOvXFy1vJwkfjgRXVFkxwsNm7xXeP346DKeJthMMad1zlFzgKf
	 Pa9hX9pmx0AIj5Gf0ELNIuzRTHxxoN0lxvX7N+Iyqhd8efd/HiPID6EldqPRM2sABL1Te
	 VmadcpO4MIx7Kc/0KIK8R/DWA8U3kjVe7nMwFq6Kd6rLfbOQfuYSlT/fYdy/GVktc+AB5
	 Sf4V+ksmHAjX+c4oCi6F4bZVXtuYHymRxFy3lehs6lwDFRzvubJuHARSvgq6Ew+TcKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pGbV3eVJCCtVbcfQgOTIHH5mDkD4LR5eI/QyQpGCal0=;
	b=AMuaQo6b3x3hML0MTWOailwjPKnbawZe8ElyQfMD+O6raciEfWvpyeV8LQUDpkZZ1oKt
	 Tbesf5IkXErSwEqRscQlVT9iZBuvmsrf1nQbXHn0XDYWiNVvUMzHJlLAbTDBRz7tWfTDS
	 QRGQiO7OCSaDddYfL9eWNBet1HB4bCpXWAwCDbbRBLDsEtF9UhYVgVV2G9EVTgLHKHs2Z
	 2E465ovVwiQtHGJ1IlRAWSi0Ya6Sv6ZuuR8EmegyAYMqjCSaSv4qyhOdFp5FkgzgvSH2b
	 WLK4qJW0u5m1/ZXv9K0BmQYgDwfCmPiorbeFzAGVr1RNRkYShhw97wFQkSynN7anG1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xrni+gz1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC51606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC51606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xrni+gz1
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-681edb86d64so3148043d50.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:41:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798364466; cv=none;
        d=google.com; s=arc-20260327;
        b=OLquPaXB98TOprfvqiquJrHzpFku3cXNeYXZn7dqEylpgcigCJCPD4AV6CexJmNj50
         b0WGN4cMh2O6U4f3ak9EJFZH4kk6suAsU3+1jwoYep7gBp0awO2Nv3o4cfsBV/Njpufz
         0XS4BIVvW/lU0DzJgN9N4C2q3K1L2d6qBV8KtWmbIXUqOVBrGv58ddlizcHwTfMUIJXj
         O4WEK7Q4sy63FKueGR/I7yDbLq8gmEiCkOJqKKoOQM74e72WJdKhGbmdtayj7gOYOaxZ
         +TLF+uUYGnMhWaEaqnhgwbI5lSQL+eZIIca0OUUDumpPIdy0yw9uxDf9/p1FtzS0xWnH
         oKPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pGbV3eVJCCtVbcfQgOTIHH5mDkD4LR5eI/QyQpGCal0=;
        fh=6XGb6kjZlM2VZHIHq3vdiAXdk0rnsLK+9C7JcA/7gtk=;
        b=LH9sGzlZcTupy92lbHSJc8RfHlWfvAw0Br0CdyM5LGSPO/Quq8BR6dVAp1vUifEsz2
         bPB1LomtLzpyqOGzMGLxOCQzT9C7olI8/vwF79X5ts9udHDhuh1W9IVN4kGSfNFP1mwF
         fZYEYRrLa6EbtmUN9Ka1kzZIhqcVLHO+oWfWLdMMcxZC8nqHW3AmmxBzFNTcnDv8Riqc
         Lk+1evHGGRfvLFDKnjD/gR0MqsV4sKMhkno3ebDYWEqNqruKoaPY/Ms23S8KKrzwDXi8
         FOdM3qM0mMReWRetrVXUbbcmtONkZUMCWJkK6I/6sbQ+OMqmgQMdvcMerp/akrpcuML0
         DYMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798364466; x=1798969266; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pGbV3eVJCCtVbcfQgOTIHH5mDkD4LR5eI/QyQpGCal0=;
        b=xrni+gz1M5sgUTMKHeTbLvAMvFj3E8aRoxsBuvAfSlE8/wblSpTo7A5CHQXpm5VwA0
         zclu/Cjgr7/VC1y40PmgIeKSA3alzsAbt4Y2ZxUDFxuWae+5vo3iDsPrtAxS5tjy02GE
         hnSf5taEo/XvEr3bSRN0QWKak66iulmTO4MkEDv7eoaCmp/PYZWd8fPb31ksfTWcyEuX
         kh64RgtVVxAz/eKjvsB7jhkT48P4DSXZYZAUOG1T6UbcvRP7QNPYTjl+xCkFYJlnEYLk
         HHnQB8Wq3b2jauAM2zhGu+T2Zno5b1cRLr4agXMXy5EuH/vj14WNAhex7RHoWoY2Hxih
         GKww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364466; x=1798969266;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pGbV3eVJCCtVbcfQgOTIHH5mDkD4LR5eI/QyQpGCal0=;
        b=p94/1y/UCJbGoxLaSDHUI0uhFEoQsMi53Bco6QvOy3A0TC+tmb9kJI+lpW+SvYXWmW
         ogobUaGt/Itu06Y4x1ioLijaXq9cYXR2q7/Bc9TwPbeGJ4ES88FklBFFXG8+q38F4ONy
         r1o7ejGtUudFpH2O1hylxJ+RURC+kUW6SFWomLNSTuyziT0FwJVqIhOrFsx6O/o3va36
         hNSDMFokfnkAILAj264XLuvVF2/aYrmv6Oc7IrzBF5mKY7aw4ylfDwRmNzEOSGgY24My
         gN5diQMCqTD5hal6ftZ/yNWHGGpo83nqyZkJw9Q1x4paM/rPwcKWZr0e6TPg1QDZBS40
         QfCw==
X-Forwarded-Encrypted: i=1; AL+hErFA85a1aI3Ulfs1aOinFFtYWS+y70M55MtGBQHuXXisAjFpAFdaGJ/UsoMEYJ1F+M6+pIB37EEuW8VMdMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjiticvzSgjaVDJZhlvsywia+tNKOpSc4tWOOePJzvZT4ClSBv
	SSJIzt1V/lROV1d1/WzufaqQE9JC6mI7aVzvjy3GJ8HBc7xK60EjYYz+wWMAu0PIceelLnsJpYn
	kw/sEPkZSMmAqQmvas4agjvXTWHq/Vl8=
X-Gm-Gg: AZFdTZfQuTlUBsujFC4ANd9KkX825SS8o0/d8t6WPnbQ4HPo8q7y3Jdu4/4tDcOfdr/
	PALzJJBRPnAMERV6afhVWU4opV3NcA2ywz0YtwIwTQTD55bOGat4GYkhBHo2vl4YC2K08V6MjI6
	LF6Z30FFzU4I8N5AoFzOS+eDU6lQTeTCZMhp1EzfD1VqPs4zc9u2IHBHnq4OsXzGB0fvcxjxn+b
	GaXXzmqpZFS0/bXlejVy4awJlQkS2DntbqDxT2xkKg0k4kg0VyikR+gEF6qm+HFZ1wbDQOdJnX/
	R6BxomMZwwOsv/CLHeiSbc9SE+J7sL4nlyT3fJQPKunblH6+6Hwul6xSkBLcwruCWt6js+4iNkP
	te487GEBPjNDqoSec2DtxNdprNCZs7grPhHr/o55Fmz73LjrGjN5TrDf8yewq
X-Received: by 2002:a05:690e:1186:b0:680:6897:4585 with SMTP id
 956f58d0204a3-6820eb02bf1mr5744261d50.22.1798364466385; Sun, 27 Dec 2026
 01:41:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
In-Reply-To: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 27 Dec 2026 18:40:55 +0900
X-Gm-Features: Aa3M54r3IWfPJv8095T9iusC1vQYrEPNBKQAjL1eSAlkj4C2jYIDI5RdSEuLS1Q
Message-ID: <CAKbEzntKow+LmHOCjZ_R8Yc=8DKjsRSQpjRY1vw9OYLayHNOcA@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] drm/imagination: Fix deadlocks in the GPU reset
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Alessio Belle <alessio.belle@imgtec.com>, 
	Luigi Santivetti <luigi.santivetti@imgtec.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Sarah Walker <sarah.walker@imgtec.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Donald Robson <donald.robson@imgtec.com>, imagination@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ryan,

On Sat, Dec 19, 2026 at 2:32=E2=80=AFPM Ryan Brue <ryanbrue.dev@gmail.com> =
wrote:
>
> A GPU hard reset can deadlock with the IRQ thread, with a job submission
> and with the job timeout handler. Patch 1 is preparation: releasing a job
> or a free list takes reset_sem, so it must not happen in the IRQ thread o=
r
> with reset_sem held. Patches 2 to 4 then fix one case each.
>

I was wondering about how resets are handled.

pvr_power_reset() is currently called directly from several places. So
it seems that callers need to know whether calling it there can
deadlock, and code that must not overlap with a reset needs to take a
lock.

Would it make things simpler for the callers if, at some point, we made
this function internal and only exposed a function that requests a reset
on an ordered workqueue? If other work that must not run at the same
time as a reset (e.g. the job timeout handler) also ran on that
workqueue where possible, they could not overlap, so I think the lock
and the counter added in patch 2 would no longer be needed.

Also, are you preparing a new version that addresses Sashiko's comments?
If so, I'll wait for it and test it on my board.


--=20
Thanks,
Gyeyoung
