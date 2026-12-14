Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249268;
	b=GUck7t2McbMpSUCFJjmA6nI/Lk5lmMBPOlGiQxhNk8BNn31E8EMRbddwsJb9UsnuEQtu
	 xgklt/EoWzx3Oa9Z6iJ2f6pSSe6N6NuTBMbjrsAmXEqKbGVIq2J2L6kyLMJVsCE67nNcB
	 i/iznyRxiJlvfTVWupmR6H9qXaBcd4OGC2S6iglwHJCq3DNKNRqbEpkuxIJGP2Zs9NKrb
	 sfqlTSdNmhMcItIdgj0uYWLHKj6MAkyDgcH6qtlkkwXeV8WF5ybImc4oHVl5yCpKzcpm0
	 J5WQatKJOFPwRBbclo0NqVJLpfQ1FKdTdvWiDDcGm3veDbajsKKy8S1lOj94bNs29bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249268;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=+yPf/JDD3MhekljUuIyCb3AEKEFvtkPO5HqxLxWwwEk=;
	b=5VDyQKu2PrWAlAUIeezvfYMJLx3+HucDLXdyo1f0gAP1aVyU8lQvcOxuVSIeDnSF9unC
	 VyEIR3IYgJj1+ClSc4UKQrTGOpg3w3yfLglyflUiMBIzj0SZ5ysw23U9EJ+6FP2gj0o+R
	 yr2nKCxU3+xAR3Y5zFpJIe3oi8apra0QaY8wjTLxy49zT0MG987kWGM1hDDxQ52QO/fjE
	 5HKSs4awWT4RaH7kwomehtiQ+wGAbnTywAiu/E7Hbft2mQZDg+hlt2dSA5kNbfDGMIpGd
	 REo2vgWeYdpvYKCDKGbxQ7BtcLpbbXM3hBKhoAWNB0Dfuk6Z++LjZCOb5e3kgxmFeWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AKxM9v+A;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kCBKMU8c;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECE1606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ECE1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AKxM9v+A;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kCBKMU8c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797249266;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+yPf/JDD3MhekljUuIyCb3AEKEFvtkPO5HqxLxWwwEk=;
	b=AKxM9v+AooEFVJh/XqFBoSs7NiVT959KT0hy995idZ0ow2JQGMJpXpuwjLS4FY4fTClqlD
	fzRiUq9q6zs28NTCEOUbj40l1jA845P7yrXicmEKF5R/oirCbotRjCjm7jF2f6Jr0V1MeI
	tIn/hSa9rsXRnGrHJnN2CRUFkAPIUgo=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-518-YPzuVjMlOMOdhvtnRQdRag-1; Mon, 14 Dec 2026 11:54:24 +0000
X-MC-Unique: YPzuVjMlOMOdhvtnRQdRag-1
X-Mimecast-MFC-AGG-ID: YPzuVjMlOMOdhvtnRQdRag_1797249263
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a16dc2323cso23131175e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797249263; x=1797854063; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+yPf/JDD3MhekljUuIyCb3AEKEFvtkPO5HqxLxWwwEk=;
        b=kCBKMU8c9hNfqgTRxZgcVdi9VBQZ4iZ76vKBwf7+Dao5I5lvrvi0NzmrSz9/K3wsSV
         myI261g1lixM0P/nSSatwc4N2aHZ6h3VheRBVNL3QQaaxh4tcgmmtyslbKQHxAtzKX8j
         zIBFtuamVtR+GFtFMLb9INwoU3apsQajmxhEcsedqr93zJGlIqxsVutKAmM+395uQ7E7
         mV1B7DHSGrXjdSl8lXm6sWhokF9rdRZU5HC2ySnpRxssS6OhHibkpVBSu20a3TejE+qg
         HXtXk0b4orvcxP4WnE3rAZKeinHqGaNHJ5v4UAcmEsdIlAhmcEFMUu1YghTp3iA9Xzzi
         8A5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249263; x=1797854063;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+yPf/JDD3MhekljUuIyCb3AEKEFvtkPO5HqxLxWwwEk=;
        b=Lckn3flHrxnI2t4/Lfqb6GF/NNldzNVFDugR86rpY2xyGQtZigapcJhJiSZrcG/giI
         nWvxRbvf2v3tbynAOixHUsTD7/BY84A3ij7mXVCe+a0X9k4r27qgIL9wJowcPlnG+nix
         C7VlJjECeOtpJfSbJTvygnTLbmkpfVGUHLlcUeQSdFehx6AedbyPos1UBuDZoZrS1+rs
         GoZFc3UKzY7sEBooAp2HvmCSktLwE6G1xKFchMlIHRaunWmT4mIoO14C0MtCQXRIvGyJ
         gV+h7DfiE3FKze27f7GPsy78fyAjHjVjBuB/k1yxBa5sNG7cTzqZ5+blQQDrMyuVIZhj
         zqXg==
X-Forwarded-Encrypted: i=1; AL+hErFwn6lPMvPtxQjsYAV5JbziwsnRBQf4Tp/azsFB7Ko7poU+SM7T9EkqHgYx2eh5sZG90bWvWWNrG4wt3CE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0AH5q88kOIlEaZPwXZP+GjQ41VFv+30Fl3yYQdJvlaayLroJ8
	MrQ+1D8RKx1LHjdV1lMHkNd8+8ocFZtI35iiRC6xQ0Ye3Or7KDAjWPDw5kGVhjFLS8JVR136p75
	HjsVVtMZpB0ZGIaq/53HjrCy9BveLwpB5UaX0Uuq+pR6XPjnVIMcULlsnM+Np6FK2cA==
X-Gm-Gg: AZFdTZds8TdGZXrpNZAFjViC/NFL4tFM77g3MH84foirfXLtCEf4DINN5qG50UpHL6G
	Xr87ESsWQ7OJ6s17R8dn9oLHRi5lrr9+KJPJrSgCNyhEHcF1/RE8XYw4rYVQ4+tpkZJASKa3YJz
	WUYaeGiSQUfIovwNT/3wx34IMPK/WI/ei3OZlSu49jrQzFnxH6q8kM5itXvvPSFw11MzdOetIcP
	gUptRNf80aCFWqaDpBMUEEVqyIYPZb1FodQqD9G3t3podeD1n1fPTOwV3fuPTpzgvIyiGanuMj5
	0YyjbJz6OpwGBf5KGXqW6Tnk9IIatdrgt0TtR81eiUbbyhDtIG8G6Je+dPZ1NgoRCSE1OkGReFy
	dbRc6T2YmR14TB3XSscWVJpyQCf/2C9TpZ1QUyj40zZTZjwSD3KaLQusHYjfbMpVJcTJElXlPJU
	OqkAYVM2IClzNNDm7p1Y4uVO37MaJElTCU8gBQerU=
X-Received: by 2002:a05:600c:540e:b0:4bc:1d27:6912 with SMTP id 5b1f17b1804b1-4bc34d95d1amr117358775e9.34.1797249263019;
        Mon, 14 Dec 2026 03:54:23 -0800 (PST)
X-Received: by 2002:a05:600c:540e:b0:4bc:1d27:6912 with SMTP id 5b1f17b1804b1-4bc34d95d1amr117358175e9.34.1797249262487;
        Mon, 14 Dec 2026 03:54:22 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261266sm10289425f8f.46.2026.12.14.03.54.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:54:21 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Mikhail Rudenko <xyzzy@yandex-team.ru>
Cc: Ard Biesheuvel <ardb@kernel.org>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, Thomas  Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Peter  Jones <pjones@redhat.com>, Helge Deller
 <deller@gmx.de>, Hans de Goede <hansg@kernel.org>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-efi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v3 2/3] video: acquire firmware framebuffer apertures
 before mapping
In-Reply-To: <86pkv484q5.fsf@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-2-126a3425417c@yandex-team.ru>
 <xlv1wlpcnn2d.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
 <86pkv484q5.fsf@yandex-team.ru>
Date: Mon, 14 Dec 2026 12:54:21 +0100
Message-ID: <xlv1qzfknklu.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Mikhail Rudenko <xyzzy@yandex-team.ru> writes:

> On 2026-12-14 at 12:01 +01, Javier Martinez Canillas <javierm@redhat.com> wrote:
>
>> Mikhail Rudenko <xyzzy@yandex-team.ru> writes:
>>
>>> efifb and simplefb acquire their framebuffer apertures after mapping the
>>> framebuffer. Move acquisition ahead of mapping, so each driver claims
>>> the range before accessing it.
>>>
>>> Also check the framebuffer size against the memory resource before
>>> simpledrm acquires the aperture.
>>>
>>
>> I think is better if you split the simpledrm change as a separate patch.
>> Usually Helge merge the fbdev patches and the simpledrm change will go
>> through drm-misc.
>
> Yes, will do it in v4 soon. Should I keep your Acked-by on both resulting
> patches (that will be simple mechanical split, no functional change)?
>

Sure, fine by me.

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
