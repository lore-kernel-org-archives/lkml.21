Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795946588;
	b=b+UvZDah95/PX7c6OSWIAW6Vld7bJEg1IoIfVpICLjEL0bSQbjB6JmFJmyRJOoYPpa8W
	 Cp78iC5eWY8viFNIunCh1FStRCZn4Z4yiQk2UjlD9WLkPRatxfAJ/z8JU4LDlia6dmZ9F
	 BvqeHo+a0DPb5REY75c2tA0Jr8pwHQUmeZPYagXwYa043smdlPy/ZqSbJv6MheWBZA28s
	 sNdGfGW7lJkldzNpj1s6rzfOjLygSSYk9BQ4rPqUu9fIUsVMwHTnIJyZtVnYL8h+jgrCM
	 EvQlV8iBLjF6g2vogfQ2ELPTxFl3NFgg7ao6qXEa+SrHYHZpF1Kvk/CLMPk4PxhgCZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
	b=IrRB7wKGOoczdfG8/Wb3wwZp89CwBVmUzmN+Vkmym0Aa+D4ecExw1cAzv+1QHOAATivz
	 yfUjyrNaE0OWySEaLA4lX+z3QyczpDWQat2B96/oc6HYcW6r0cWzzOQyhvlJgLvIa1OrE
	 J9FCaiPsra97b2UzmmwsvjG7RW2sRswbOXM4hC8HV4e5oUi5E1fy8wXWI4P+EqbpcyEun
	 UCqQZDIKNDHYuK7Ewrt5nRvACp9qdXSljV/O8V4QGz5q7fjiH4XMbQB23UKp5ar02jmAq
	 nYiklrZHeKEXMVSL+8VFfhegj4aL5c21FR+TjEMSfiESWzQxNfkE57yQEOgKi2oO2Vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E91D606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E91D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-93f20b304c0so863828185a.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 02:03:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795946582; cv=none;
        d=google.com; s=arc-20260327;
        b=UbVDZjfAWyTUNoxhvzfO3S8H+8e1Kg5CW+PEXCyemyl8yHMz5t5yeHegaYlsFRjPNf
         FVtde6VudmlMrwukeYAGtfxshpk1i5sjpkJJ0pQAkz3nhmeIm9GeuK+0TGsTo4L47OpY
         LOcC+KlEoZdVlYgfIwrCtb01QeXIvVej8zKE9MU0B3TN01UHQq5iYZyYEeUSSbDtOh4E
         63Ms72jVuTc+Ray5hzLlYMG0q4NwobbwbqJ0UA2z26Q4nOTuzCiGBe57czfdi6GyOWQ0
         XzdAKLX/qnb2BLap9jNRdv52VFKRCTjsqIsd6qCI5Oxs4InucPHgFZZFgorvW88vJsZ5
         8B+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
        fh=fjZVhXOow4eRpDAeyOFlxz9B2ziLi/X281PBxocP7x8=;
        b=ixqTsSLExVHMDP+ZpzgEN58ADVsDqbnQR3Ktm0S/KJ7g8L+UWtDqWrzx3TvaBYGz7n
         wiCVPLD5OBA6OebYCmv/fqdttQms1I+LwWylr1FWUqcFWS2V6Lk5bZiMgjpEIQ9+O3tv
         U/LG/r4oduIWkdaO9Esriv0IfJccnMR5IL/RNJ1qnrQRtm5PQCJrG/J9T1nty4Uj0B3x
         MUgX3dtXVhtMXddgwouD+a+8u0KeFABJMNGJERZgH91mJ0zGuFEFNbK5aZWy4oQ5Pof8
         JttSJc6RaWVRPNFOy0r7M+F0ChhkREUblUpbavIKPy4kB+Zk+uZBqqbZMCF30uAyVEn3
         k6jA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795946582; x=1796551382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
        b=TRApcy4IPpYImom3G9v4YLlp49KyK4XkjwqNZUw8pRY/wJUBMgl2QGwEDCmLFbVI7T
         103bCSRVCtV76T0FCNVVUzjhx8uBTl3dY5Qi6Ho5G30FwgyW8sEmXx4gC/UAT8jPQa+C
         riWO9ww/uuHBx72DOGnbUQf0ZmoGf5NlLepea8jhW5UA+IQ/oPj7gBfx3FSl7hvbZlon
         GdEag1J7nHyu/3xmt+DYDIbNt33/M0obT1DfX3K5Ym0MfchGPpNCHQ9RfFmw37K7bVMF
         WNYIMnIsJrmWyIAzF8kELYwM9Xv1kmtsOqtAB9PKxdVK527ephhHsfZO32rjVGrS/D4v
         Onjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946582; x=1796551382;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
        b=Rtb6ZAPYAffkD8R2MBBafyx3HpyFCNn8jPna3H2zMuDPuBdAahTdB0hJbEfCZaTL3L
         TSxuzmwtAMwkXBy2gUL2FAf6qDydKaVPMueqpaQNSMpQvdjUj+BbcV8mVLXPm8AfBib6
         z4goZ3QmLZs7yPNwB6xKa84QpWmZgcPslz0JE11spsGR49jEjeFxdRFFYvjTuPreVO4i
         TLEvgZ2sNP0apJLW0thnemJjhh5Tbo1+AL5xnJJNrPK1KiBLyNHfimeutRqPsHu7F65i
         RwGu7T76E3f1KppRbZv3CK+S8PoIJGItedX0XVkWimyLdpUbE4fobSvUP1koQbnU6o+B
         vkjg==
X-Forwarded-Encrypted: i=1; AL+hErG8pDu2In8vQjGUAmtfc25z/qT37hQJa9eGkumkO3ZzOluyZC2JrJvVzvat7sxNaXqYEEkHlQMhoXLb+Vw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4qZx1odKk9rYSiuOaBr+0UeQysv83K2UuWOthh/umF7mSvrYU
	IMWVXG83IeABH1Oq2zMZU1YujxraZJr5D1KBJFoQFnflZ4tSAZsWFbAaR0mFvRYVZ6bWCbWY2sf
	1aMwFVEVzSkO3cp/6mmnoBxaqX+8YZq7JZfte6tJy4w==
X-Gm-Gg: AZFdTZeZWElFbeBNWprMaExYIgo/zC5R5NRKFZ8LTnOZ1JUMEfEny0L9BsUKKB3CI3u
	zUVXOaP8zwSy+AgskfBPFfzMpPgWMOlPWQXGpcTjNoMpWB7sWUwEWOBY7raPsA358iiNDMjryUw
	m+q6zBu4zFgcoLHIMLPiFJfEPC/JH2vRF5IahQfCMtS8ADxLal+Im1c7Crnbdq+llvi9Rro1F0R
	sutZhJaqvEf03BN4vCGch4PPhEdmX13PEA2j7fmGo8U4CJfkH4k4PgIfGmUlWFEMA8/n8oedW1R
	c/DXN2yq4LfcwVnavCGJDvnr6RU+xoXzZhWshUgJvL+Z/vzR9bPn6ExkaYxPdHh3PlDh9haDK4P
	RnPrRhev0WvEXP6bqh1WZZzMxvU3762DdERtkLLPP781bgrFruPaMCMLFIUw7jFMe4A1xtdJ38P
	BFhDtGY9SRWd+9iK/9qT9sJtoNN152P0brm/Yly0vC
X-Received: by 2002:a05:620a:8387:b0:947:8f04:1c1b with SMTP id
 af79cd13be357-949ba7e4216mr4863537485a.3.1795946582229; Sun, 29 Nov 2026
 02:03:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023-thames-v3-0-3ab40aa17157@tomeuvizoso.net>
 <20261023-thames-v3-7-3ab40aa17157@tomeuvizoso.net> <93a8d4f5-fcbb-4fb1-a601-9503c215dfa6@amd.com>
In-Reply-To: <93a8d4f5-fcbb-4fb1-a601-9503c215dfa6@amd.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 11:02:51 +0100
X-Gm-Features: Aa3M54prkYx1d2s0G0ortxXu9zHoF1bc_-aVPDtAWe7JsSStISzOXNWU4ZYeCkk
Message-ID: <CAPsqS2TuMqariZXAHj8tCX7MYjcLEif7J0zQXVZLiYvK7uX3cQ@mail.gmail.com>
Subject: Re: [PATCH v3 07/16] accel/thames: Add IOCTLs for BO creation and mapping
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tomeu Vizoso <tomeu.vizoso@gmail.com>, Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
	Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, 
	Chirag Shilwant <c-shilwant@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
	Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, Robert Nelson <robertcnelson@gmail.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Jani Nikula <jani.nikula@linux.intel.com>, 
	Tvrtko Ursulin <tursulin@ursulin.net>, Markus Elfring <Markus.Elfring@web.de>, 
	Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier <mathieu.poirier@linaro.org>, 
	Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 11:07=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 10/23/26 08:39, Tomeu Vizoso wrote:
> > Creation returns a handle and maps nothing. The client maps a buffer
> > with DRM_IOCTL_THAMES_BO_BIND at a DSP address of its choice, as a
> > Vulkan driver would; the kernel enters the mapping in the page table
> > of every core, because we cannot know upfront which core will run a
> > given job.
> >
> > We use the SHMEM helpers for non-contiguous memory. Contiguous memory
> > comes from the driver's own allocator, which aligns a buffer of 2 MiB o=
r
> > more to 2 MiB so it can be mapped as blocks; only the GEM DMA object
> > and its mmap and vmap helpers are used for it.
>
> How exactly do you do that? IIRC the SHMEM helpers can only do 2MiB alloc=
ations on a best effort basis.

Only contiguous memory was aligned in v3, and that doesn't use the
SHMEM helpers. But I have remeasured the performance impact of
alignment and have decided that any gains are not worth it, so I
dropped the custom allocator and I'm using the GEM DMA helpers in the
soon to be posted v4.

> In other words you don't get a guarantee that this always works and when =
memory is fragmented the 4k fallback must work as well.

Yep, thanks, now that I have dropped the 2MiB alignment and am using
the helpers, we allocate contiguous memory if at all available and
error out if we run out of it.

Regards,

Tomeu
