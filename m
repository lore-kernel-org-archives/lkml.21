Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798296359;
	b=bIjogHB0dCqgmDIpFKPqJ3jwh3sQONaZZWYJjeCsLzKThQwMFBmPsct2acVsLoE2CfG3
	 4Pyt0SY+y/2pf6SFygyGT1p/5ozeYplBFIYOF6f2OysBLdO5luZyX0p24GzP6k4dqvczj
	 Ak/gnHQUJ26EqKKTqjw+CV/l8muPD851GKdDrHMKSKZQlvfwWAsXFMdmWni4iiHlLIZut
	 9vKust7XzsOQK0c9BiBaMjeScnayqLAMGoXC2uimdnj8Vy2iIJ1IrPWiY30SWKuDDI8FU
	 gaTtiz32PvqbP0X78asznuOGyP3wdWYKynvRE7HF5nFbxg0uuoQDq4qXFbglkjsnA1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798296359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FQa5t4cEdIxiP2ct26XBDV7TV8Au7vdkZcdRKs0fTVM=;
	b=B89omKQ1ydu4qHf572Dxix/hIq1WvaqrOjFDdZHbRCXzNuTNUoQw4RpPwyiwePV/rw4L
	 HKqY3LpE7hfzRFY33VteMbV6gTdH/mv4jhwWsZtJSUNL6KsGBPyURVCArr4cSfrAAeU0E
	 qW4FA+Ao5SjHR6NasgAzjBchBvnyZTyesBesJgO4xqGJUvCyRA05rN5sA+s86Brtvb+vo
	 tmuwPBDr1jjkLET8bP1FE04zLE3ik9bLMtC7TyZw4oOiz4fmzPBAxrg0sEUMdc6QEWWnD
	 O3XubFaxyN36qh8FArUz8omzWnyACgmAkytuLtIEm+PnIOvBwd2ytZ7DYbUsMHSKIjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSp6S7Jz;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7697606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 14:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7697606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSp6S7Jz
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eff4ed9feaso498509f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 06:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798296357; x=1798901157; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQa5t4cEdIxiP2ct26XBDV7TV8Au7vdkZcdRKs0fTVM=;
        b=JSp6S7JzFClhSRdSoUL7SUb9hGLg0gAJCBRdsVWEu/QBc+vcG/i7To6Wrt4Jfv36xv
         2xrebLLvQ06rvCchdhq4ze8hNj1RjVUpz9AkO1Gr9xHXhC3rjr4bshZUzdvO+g0kUVM+
         dYstCq9yQFMhM2ruew3+YNI805xdGyAjP7wQyriOQaeH6zVLHV4VkRdaH6cQZP/5N7dz
         FdyR6lLVIt6yI2LJEgGGtYdtsPB7raNWjSgNY9KZstUsBkzlv5HAcIjQLDXh6YWLoh96
         XflxJP2LWmRwqjEW4nusPqvupWdKBwhLu9/oEVQGc8ODB9+iiBvbqvN7+VDmg0B7LMJa
         G6tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798296357; x=1798901157;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FQa5t4cEdIxiP2ct26XBDV7TV8Au7vdkZcdRKs0fTVM=;
        b=JeolCvgVbweES1RmId+GOav29asw3nW/So3S2ldCY79hFWgmv2ofxRT4+6l9rKz0Sj
         Es6ie2517YiC7NXVRWZDe7ltjCSI2Ohhekglz01dUpqMP9EKFUtReAheQX1vhMSFdLud
         fGpcNTUP/efLJRgC0fF8LsTFl4DXGiIt9dCezrKbed1SPfSvYrpd5fJlJOROoflOC9Rf
         GBXumPyFZZ2KmGxHbtHLkErTyAtVNgRAUNoc08IYCl4jjU9ITjV5ihBax97PM2wX7Vfz
         QwI/z4GVrCVjYE5hA+nTdTSqQxply6Ud1JxvJtC2r25zd/X+hFoUN7RTOQUqYrJZ+BLh
         qoig==
X-Forwarded-Encrypted: i=1; AL+hErFgMDraM+5/jvD8PeW1E7VCK5PoxiuGG/2TqSZU4qtdill78Y/BZHWSXUvTaR/4rwS8MQYySA+iyHa2u1g=@vger.kernel.org
X-Gm-Message-State: AB4q+uH22EqqhKYRq1T2HEy02xr50F3pd1r+/7hCLs0qrVGMSCpX5DVv
	qJ2XGwIwCp9YOVqp/YSRv8bJYT0wmhkQjkcTWqWhW1aAhrm1LN5NUv4+
X-Gm-Gg: AZFdTZf1VTPAO6++ncbsTobq42j93rj6oCIPZPFfze769bpYfm9T2lRbJGCPrkpOFrY
	Ci5u62t1zQd/vTbySbCUlMGHzqP4Z075SBBEu7hSQZfyEoj4Gop1rpJ1F7oJiIA+dYA4K1Sa/LU
	UobnDQYhDsJI/RvDnWkDYuskduNwmEMPxaEi5HMM6umZ6HKgkKi6Brw7zkuEy8KPj1GhbndY+WF
	/96SQzu2btEsfoytuGPuYh1N5MV7vBcMVg5AQaNBNzd5COAwayWgQTmKkdEdnPC145ift+ArDSR
	xMCQLonrdIJ81hfCxAPxfm2SyStscbCi7TN58mL541taIxkzmlV4LzEgEDTk3tuhpdGM9BzxKhN
	dZn0INUYM9AsG9HsuN6HqMpQydqQJfrQJLBi3W0P5zVSaBulby9A5abpoCMspD0Df4gj3UXB/QS
	w5fxYmPnw3WHtgAI3GVzXHfm2MZqPFoZh8tO3qwJqAiwLe1K3mHLvEFMbduQRLSw4yxbIHCrwfJ
	wHH8Yr1xKcqy58EzP1XLSPNDFTNI6fwz0OgEgfvmhR21bEsLGBc6WOzKKek9xIDWZmOEvAAgf8u
	zxoFry7pVUYDhotbfqwNfFkMPToVptOlVOlQ5U6VvhKvUfvUOaoaarhPpx9xQqFThuFoz2Dnesx
	22n4Qc8g1TqyEMdmczUHn9RpFWxHRQzVuIHk=
X-Received: by 2002:a05:6000:4559:b0:4f1:4a84:2964 with SMTP id ffacd0b85a97d-4f14a8431d2mr11960461f8f.2.1798296356973;
        Sat, 26 Dec 2026 06:45:56 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm51276410f8f.20.2026.12.26.06.45.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 06:45:56 -0800 (PST)
Message-ID: <22194e12-6ba8-4330-b73e-81ebcbf4b6ba@gmail.com>
Date: Sat, 26 Dec 2026 16:45:55 +0200
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] tee: qcomtee: Allow shared memory above
 MAX_PAGE_ORDER
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
 Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org,
 linux-kernel@vger.kernel.org
References: <20261222-fix-qcomtee-contig-v1-1-9714b986324d@gmail.com>
 <09f650ef-31de-4e02-abeb-67216f6cfcae@oss.qualcomm.com>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <09f650ef-31de-4e02-abeb-67216f6cfcae@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Amir,

Thanks for the detailed review.

> Since the allocation size is controlled by userspace through
> TEE_IOC_SHM_ALLOC, we would be exposing potentially expensive memory
> isolation and migration operations to any client with access to the TEE
> device.

I understand. I'll drop alloc_contig_pages().

> I would be inclined to use a CMA-backed allocation for large buffers.

Here is what I have in mind for v2:

- Buffers up to MAX_PAGE_ORDER stay on tee_dyn_shm_alloc_helper().
- Larger ones come from a dedicated CMA region. There is no fallback, not
  even to the default CMA area: without a region, or when it is full,
  the allocation fails with -ENOMEM.
- The region is a reusable reserved-memory node, so each board picks the
  size and the memory stays usable for movable pages when idle.

As you noted, CMA already resets the KASAN tags, so qcomtee wouldn't have
to.

What I haven't settled is where to describe the region. The qcomtee
device has no DT node, so the scm node looks like the natural place, but
it is not a drop-in: the binding only allows memory-region there on
sa8255p and sa8775p, and qcom_scm takes the first entry for its own pool.
So I would add a named entry for qcomtee, allow it on the other
platforms, and make sure qcom_scm doesn't pick it up.

The default CMA area would avoid all that, but it is shared with other
drivers and wouldn't give the upper bound you mentioned.

> I think this is worth exploring further, although it would require
> additional changes to the TEE subsystem.

I'd leave the dma-buf support for later, as a separate change. The CMA
pool would already fix TEE_IOC_SHM_ALLOC for existing user space.

Does this look reasonable to you, especially the region on the scm node?
If so, I'll prepare v2.

Thanks,
Andrei
