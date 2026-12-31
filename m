Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798689589;
	b=wW+2KzYczfpvdnqPB2tuvkUFWqAt76wBMELjBQbhgp1XL2qSiwL0rpL6b+lweb5alnIO
	 mPukKlGP0YwMCuhL4SLhH8+Rmi8Buuc5fneuxwQQQkP5dSnEUjzsb8idcseQLdXt6OW4R
	 uhR5JbX4vpBwSFOuvBQUOCxVVkze8gJJQZZ9T8yO6+wPL1KNIhwQL2NinSs1kP8Ot4kUu
	 QjoorUbOLX6tCcuvv4SxB4E92H5MO3TTQBeOBXW8yvgCwZlzUbTP8UeEIzhqI4xwvPA3c
	 3Bv7KdV6rizQ7RHxXm68amxfdwK7nCSxlplVHFDjBtiaf0+MkKqMEvn9MdJb3DU5gnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TXklymsvdVbYPE3/hZ7f1Lm4RFgdQsUmvoMHEDc4cPg=;
	b=Z1gx21VU7iV0+FbxUX9GUzTV1NAN+WubEZ85WjB1aniup4U9ThdtqvEG7bKSiwxPd1aS
	 5/TLmSft3oGf2dffPcgUc5ZDWO8/I9pQmj95RPkJPHa0nFf4HnxcH4PpggvI4E9MwVAhr
	 xFgqeDfNY6ZwDwl7seCaxbQUVikifAYh+QSdGbKkRbI+dna9zHCt+QsK7c7Aqtax9AinU
	 W84ju6U+eaUAhU+Pu2za+9qFHxLaJIR6jZg5CauO33sXDzuM4PzxjdZauvhbsDWshpAZv
	 3vc/31NtYrmOCMlL+EQbXKUn51PZmR4DuwekSEflui0VGr9EUkXnc4E1PX9NqFNceqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k13USL12;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A967606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A967606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k13USL12
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-682562fe257so3195189d50.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:59:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798689587; cv=none;
        d=google.com; s=arc-20260327;
        b=TwY7Eo3ylqaIWf8zMdAw+NcmMEGUexUxwfSmVIuY5QwiC3slHU1Ibz62k8cut0DCYd
         vK0fveWaDlcqmif4aZ0aF50q7zmLrwTMzlY7XuTtOIsA7WlOG4WP7P4xk/EtzQ7x7+Es
         EHr63jNHx6jYsZ5n+HWQOcP1UNoqq+NIzo2S+cPr0tPg9H1xoV1ILvZbdsXMMjirml8b
         iSCF7LWDQUGG7biEuSW4Ss4qjoFaUja8o3HFQ0lPpWTefrSds7NYiyPNMDgz3U1g3c8u
         t00Ac+9fXBwCoEcUbIpf/n9yOM3R0Y38vrL0gFnhRIx/y32IaZhQW2luwz9cj9sdrCio
         Vquw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TXklymsvdVbYPE3/hZ7f1Lm4RFgdQsUmvoMHEDc4cPg=;
        fh=LhH4zMQ2zeNingZ2pdroiPI+Dt77VpIhgoI4mIyjKaY=;
        b=JB+V0u9Uj+pitwgDV8TlkmGcF4HhuzbBXE1q6W6gi9KkQvRLOYY+7hLRl5PgKP3Ehf
         QRN3n4Qd0/4ZMKV+8PNJlIrr8HlVC3AyRmcc0XKFaCRsSCG9h/EUF4+91AxTVHWfCI+D
         D9was2TZe26Mct0x2WvFAvJ+syhgw5NfTxWpZq5NOzRP7TTBM3uB+zKcsyXx0BezBsh5
         SWMNINRf6HBf//9ZGUcRywU2qpayNWArb0dvK7jCW/PeNC/VJCsu4x7VWPG7lFFQJCat
         hBcP502Thxucv2AXPa8JFoFFpleOluFu+j5HT9x9r2PHfjI3Dqr0tq/d8ArQ4EsXEGZ/
         Qq7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798689587; x=1799294387; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TXklymsvdVbYPE3/hZ7f1Lm4RFgdQsUmvoMHEDc4cPg=;
        b=k13USL12+nTTeBPSTWrI27oLPNotnwZ7NQlWF9MBg1p6m7n6A7srEghHmxtOAo2fET
         atUhGaT8gaH9NviJYKD2GWOr3D8MteYT1jJ/dVKvyxsaFpDyfb9O6Ly40Cxg4pui+pmU
         3yQvEyGGIgmsr8bAMz1PQ6DdpsJDpkHT0cJ1z7ClWLuoV6mBbZmxZOe1G57NAq9LDnGJ
         91tv29ZJdeTMraKeqqjszrSKBD9O41EctwGLJKxXAfcCmKf4Qk50OdPASmikwYZxoZyA
         8LezM2vq5nqG0NoCeUPZsGo2gZy8SeBWQTuKNNGmrp4p0Zoku75AFjVKgl26RwUsS2Ra
         6XMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798689587; x=1799294387;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TXklymsvdVbYPE3/hZ7f1Lm4RFgdQsUmvoMHEDc4cPg=;
        b=0zGwQfIBrXt0gtUWCPrIugc1R0CNyq70bfdwspWTxtPExaNpMZ+yBl14PYKUNErg85
         MbOMa6zX83ZtO8N2qfrzE98MDI5okNMQ+CvLlSUL2zgzf3z9qw2Dl4x9Z0vtbHb91iSm
         JexR/9F+rlBYsgHMISitEn9RMgCvzyRZXcE8CjQb3C79fqmZGO7LvQUUrp7MtshZYEDq
         3PbJysfNIJKf5IZIv5fXlQFZxkVpE/9vwG4elqf3VJuBScgrdMMO4AvHDTcOjSqo3ZGQ
         0DRH0onn5enNu1w+y57aKrglpbqVQvT1DEhs7UY6EChfK1yXkV6SW3eO7LVRTUDVUxqW
         QYIQ==
X-Forwarded-Encrypted: i=1; AL+hErGETCB3hy9w60YEOc5UA+cWue/Mksotdm8m+Xp8b14HQ+gzfNqad82GBD9nEEa+8JSoUCjBdXyiuZxFuYg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+dQeCjycYUaKHI6G+wkh7O/ycy+/ASDCRnnAcMoKucORoLXh2
	WGdR/JwChzgTErfJOMY3EoCky/DF4dzT6wJSozXyx4b4RMN7u0cjpU+vbtyDwKev2+l8lAqktpP
	/Uhbuyla82kYm2P67RHHqtYQXLNTa74qRDoBy
X-Gm-Gg: AZFdTZcKFtNXb3ZLgsf3pg78fZ9ly6jQj4zb2GWKr7N2q+G8XeSqhxq+rQnsMhFZ9OS
	QG1RCLewQg73e72XeiVziEhk56M3PqOJYgzPHMBebz8p6vTPP6l+xSJfCbKwg7b0mITbk+mx+VM
	Y1nqys9JAehuvUZsyetufvNmD2diLH/HdAT7NvNRF7z+nuAcPAGwjDJibQbtt0uXTSvqkk1eGAV
	vH/ESFA9C0+pU3rFp/kPZz6Jx8QDne57IpEzIyS39MdYl8XqlEPnBnMOranQlHfP1yPdoYactjz
	SRMPrQvn5o3tU24kMWUJUvbx5f6BnR/A1aIKf/Bw0/zfs4L0WvvUoO9OFhDohCyQGDULw8dJw/A
	HngVuPG+n0NFWbd1uKREClf8xl1i+i3UxXb9XLui1D9lqunSAdRsXNCRzl5Y=
X-Received: by 2002:a05:690e:4144:b0:682:ab5:ff5d with SMTP id
 956f58d0204a3-6820eb77d11mr8939487d50.42.1798689587589; Wed, 30 Dec 2026
 19:59:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-img-pm-autosuspend-v4-1-dfc0874198e5@linux.spacemit.com>
 <CAKbEznvSGVet-2BCEsZXC_wKGbcJeNBQu0mmwLXfONzyVYDVTw@mail.gmail.com> <DNW9GDTGF0SY.W15ZJPBALMR9@linux.spacemit.com>
In-Reply-To: <DNW9GDTGF0SY.W15ZJPBALMR9@linux.spacemit.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Thu, 31 Dec 2026 12:59:36 +0900
X-Gm-Features: Aa3M54r9vk6Vh-ngQuUpzWj35J32l3riKeSCaS8gbHmdoNFxYOJeMQpPAsxYSrk
Message-ID: <CAKbEznsWfxcOMNviAtrtGHNbXWXj0d3Yzm6bFu3EM7gViNGL9A@mail.gmail.com>
Subject: Re: [PATCH v4] drm/imagination: re-check firmware idle state before
 runtime suspend
To: Baihui Liang <liangbaihui@linux.spacemit.com>
Cc: "alessio.belle" <alessio.belle@imgtec.com>, 
	"luigi.santivetti" <luigi.santivetti@imgtec.com>, 
	"maarten.lankhorst" <maarten.lankhorst@linux.intel.com>, mripard <mripard@kernel.org>, 
	tzimmermann <tzimmermann@suse.de>, airlied <airlied@gmail.com>, simona <simona@ffwll.ch>, 
	imagination <imagination@lists.freedesktop.org>, 
	dri-devel <dri-devel@lists.freedesktop.org>, 
	linux-kernel <linux-kernel@vger.kernel.org>, 
	"troy.mitchell" <troy.mitchell@linux.spacemit.com>, 
	"Brajesh.Gupta" <Brajesh.Gupta@imgtec.com>
Content-Type: text/plain; charset="UTF-8"

Hi Baihui,

> Agreed, and I reworked it to:
>
>         WRITE_ONCE(pvr_dev->removing, true);
>         pvr_watchdog_fini(pvr_dev);
>         drm_dev_unplug(drm_dev);
>         err = pm_runtime_suspend(drm_dev->dev);
>         if (err < 0)
>                 drm_err(drm_dev, "Failed to suspend device (%d)\n", err);
>
>         pm_runtime_disable(drm_dev->dev);
>         pvr_device_fini(pvr_dev);
>         pvr_queue_device_fini(pvr_dev);
>         pvr_context_device_fini(pvr_dev);
>         pvr_power_domains_fini(pvr_dev);
>
>         xa_destroy(&pvr_dev->job_ids);
>         xa_destroy(&pvr_dev->free_list_ids);
>         pm_runtime_enable(drm_dev->dev);
>

I've only looked at the suspend part so far.
My understanding of the planned v5 is:
1. The suspend callback is guarded by drm_dev_enter/exit().
2. pvr_remove() unplugs the device, then calls pm_runtime_suspend().

These two seem to conflict. pm_runtime_suspend() ends up calling the
pvr suspend callback, which will have the enter/exit() pair. Once the
device is unplugged, drm_dev_enter() fails and the callback returns
early, so pvr_remove() would not power off the GPU.

I think 1 is right. pvr_remove() is the side that always unplugs the
device, while the suspend callback is the side that has to check
whether it has been unplugged, so it needs enter/exit().

So 2 seems to be the one to change. I think having pvr_remove() call
pvr_power_device_off() directly, instead of going through the suspend
callback, might solve this. What do you think?

--
Thanks,
Gyeyoung
