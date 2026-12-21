Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870955;
	b=UZhAxiKxRhNE99xQGnYnrMMlSiyAQj2yUycP4rYQ67/VHLl64BK5MdeKJ+M0nVJ0J+1v
	 BICoBuTANLHjMfkQUnbGNcn6fGu2qI4xGnuI1098PfJfVs8aGh7QFuN+/485ZxjpVB8SP
	 LeO6b26/yN1Kna2zgNPJvDovDtNNaZk0iTejG2w6P1W3Spi7tP1kKQkHkjJ9uX7drk/CI
	 M2wKtFPvk3TDYOKcZG+bFECdvaOOOV6vr83HgzKOQ4LhodiPwGhcC+efkR3iNMcjmRVjq
	 gI241JHmWwnQs6zumDj5JibUmsXuKhA5fql/jOWRvdO9m08llv0eOZfDzf1p0aOJ7EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870955;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=BgUWcIbaiEkjC16CZPLO2TaFolejm3Gswu8zmADdl8U=;
	b=33QsNzRYPfMn2iJzq3wuFzSdn2M/WeV66hYaeSrFyp3+YYBjzTfSachfpj4bfInTqkPO
	 yq4cIEEKmAx8ptI9FO1V+fVF6BMjA0TlWGIT1UZJsGWbBxBwqVBQ9lnbvzCkzJfK4ETzt
	 1+UaA/xFzogKCPI+ZYKN71O8K6479MUjFobzfiusSwOgrioxz9eeD9UyaSt5Hot5W3ztM
	 fNaBJUZxb480iD4+upJ5zpRm0VZWiPnmkkQ48tw31Ly9RP6EjgHBumgsVp8vxzPeyUOU4
	 RhywyVa5GXwFeVAFQXW6prLpN5RjgeUeIGNAkbqFvauty6+8iCT9heZjdOFzBD+/YmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IFovj16t;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VdE7bWCz;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC54A606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC54A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IFovj16t;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VdE7bWCz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797870953;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BgUWcIbaiEkjC16CZPLO2TaFolejm3Gswu8zmADdl8U=;
	b=IFovj16tWVCVerrc/CkM++0n5ihGGxNOfivx7Ix7Ub0gIUY8y9s9rNHtOt1/vWWZQ/6QYx
	m7+2+rvKBKT7PaJ+j+N8wnG5yqekXYXhI/gw7jcpj8jzNfX76A9tvcOFxXSX0CUITWXfEN
	0WU4yiLjzAHohaBGJTHbn3g5gI72fkQ=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-217-sslPU0qnM5uaM7JohR6cRw-1; Mon, 21 Dec 2026 16:35:51 +0000
X-MC-Unique: sslPU0qnM5uaM7JohR6cRw-1
X-Mimecast-MFC-AGG-ID: sslPU0qnM5uaM7JohR6cRw_1797870951
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4ee9c211e24so1213611f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797870951; x=1798475751; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BgUWcIbaiEkjC16CZPLO2TaFolejm3Gswu8zmADdl8U=;
        b=VdE7bWCzMPzKkdDgxhPO/mtoYmGqwXyrO1fAC9nkEHPEFUD1xMDPrW3u2e+2RpOHHF
         rogwzkIUt/SLvWXmYBz3L2zdvBAly9D4/EtKR3/PmpHY7s+f8C4q2yWRnpT4YgVyg7ds
         Ej08Dnr8VdEJya1or2ouLlihCYytgtizTAnZ8w6+y206AIfprO3e0magUcp6o4LDHa11
         38b4colS773Yhxit72T2NimhVfABhMxfF0/JcjrXwXz+FdZOpukTi8484Vq60seZ82NI
         2aPbLuE+ocB8jslIgIBWxkUY711dCMmW926+dvOKkJEwo53Sav4UAlYZ6op4lZIpWm5W
         0cWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870951; x=1798475751;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BgUWcIbaiEkjC16CZPLO2TaFolejm3Gswu8zmADdl8U=;
        b=GbaRnHtQ3UF4vxyxK6eXr7rHXWDMMOmyi0FCVCyD337IgS5j+5b3o/mEAD0PYWPXy7
         GZDx6rngj92qJ1ntdm6L/cuUTvF7LHoNFYCUCjzZlZnY6xa25JgZO45VwU10x2dXdtYo
         aaXjOKeHBcCA6bLVRittmmFJCh5/2/1NkLQ3wqqIHH54FWuFOPkWeuXq2wG/vZK0neNV
         TqaN4gc1C57cpcHX34B5HxGChWct4aGV0rBlD7+Llb5pbBfBCBZdMWiqlk0EY5hDVMXr
         MbakZmspMukivTWv5ECRLNjk2MEZh9f7ApTHKbXTm/Jt3FMq/umTFi9iMzdqUpfSCK/t
         /r0w==
X-Gm-Message-State: AB4q+uH2I022vW5ZJK0nfNHQza4yeJzHfH6iINiqA93HXJUe7StpYrLS
	LpRpUlIu/0z+HrapsDGf9X4GJZ51Z/EzX9M3JueJU4Lqlw5DKO3Q+o0IeC9gRb2pb4AKJb7SxcR
	B/LPpLhMFmu213BwNPns+bCx3jP4yXbUCmWDdN2Thfe99iyKe0XS35IBZ9Lxg9h3VFA==
X-Gm-Gg: AZFdTZerZDCF86y0SXJNwaMRtD1Is+0CX5UfnGm7vhrJjq3joAETdge2ugQU2s2SwGJ
	DJwGui4HdLrIseaB+JHVxVjyrgKqMLr+rCYNyZrwm6OGF1TjZ6WM37R+y198YGLGAvVkj3XdqiH
	leX6YF6i2RFYkNwfR/8OZwc1qf37sYF2TBuaJ90Gt6U0LffTaJuiV6vLF80ka+ue6VNM0dh1Qs0
	1P+3vStfRSAanh3sa2kY3lNqojL1KSzRTEdsVLTXErmJDbUMxQ5Nj6tGmY5W8cwZteFMGN+LhID
	StxEYEnKYRbNCjEvfnNk2CwqOQw3b2H+yaZZDh/FckVPpusz/sloR0ZP8vdxrPN+d/N0Qy8G1Yr
	O6zj9eho7fuj66twtZ9ocPA1Og1x8vpeYd+T1lqV8ybBf1aZM43XTi19qOE4SBgQQbYuVqIDKBC
	WZKwzvIDOah7yFIbuaOZFCyWkvb+2pS8dQDdaptZ8Se6uo2NANVA==
X-Received: by 2002:a05:600c:4747:b0:4bd:c2a8:797b with SMTP id 5b1f17b1804b1-4bdc2a87b17mr60368715e9.21.1797870950591;
        Mon, 21 Dec 2026 08:35:50 -0800 (PST)
X-Received: by 2002:a05:600c:4747:b0:4bd:c2a8:797b with SMTP id 5b1f17b1804b1-4bdc2a87b17mr60368175e9.21.1797870949966;
        Mon, 21 Dec 2026 08:35:49 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm234378135e9.0.2026.12.21.08.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:35:49 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: linux-kernel@vger.kernel.org, Maxime Ripard <mripard@kernel.org>, Dave
 Airlie <airlied@redhat.com>, Peter Robinson <pbrobinson@gmail.com>, Hans
 de Goede <johannes.goede@oss.qualcomm.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Luis Chamberlain <mcgrof@kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Russ Weight
 <russ.weight@linux.dev>, driver-core@lists.linux.dev, clabbe@baylibre.com
Subject: Re: [PATCH] firmware_loader: Expose requested firmware names as
 sysfs entries
In-Reply-To: <xlv1fqxjfplu.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
References: <20261017142826.2668881-1-javierm@redhat.com>
 <DMK7KD9A3LR1.25UWRP5SLKQDD@kernel.org>
 <xlv1fqxjfplu.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
Date: Mon, 21 Dec 2026 17:35:48 +0100
Message-ID: <xlv15wwmoal7.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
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

Javier Martinez Canillas <javierm@redhat.com> writes:

Hello Danilo,

> "Danilo Krummrich" <dakr@kernel.org> writes:
>

[...]

>
>> However, I can see how having a queryable history could simplify automated
>
> Yeah, there is clearly a gap or otherwise we wouldn't need for example the
> 70devicetree-firmware [0] dracut's module to query "firmware-name" properties
> from the Device Tree that was added by Hans, Dave's proposal to add FW group
> MODULE_FIRMWARE_GROUP*() metadata to the Linux kernel modules' modinfo [1] or
> the Fedora [2] effort to split the linux-firmware package in several RPMs.
>
>> tooling like dracut. Has this been discussed with the dracut maintainers, and is
>> there a concrete plan to use this interface?
>>
>
> I haven't discussed with the dracut developers yet. I thought it was too early,
> given that I didn't know wether this approach would be acceptable or not. I do
> have a dracut branch [3] though that I've used for testing purposes:
>
>   $ lsinitrd /tmp/initramfs-hostonly.img | grep firmware | wc -l
>   11
>
>   $ lsinitrd /tmp/initramfs-nohostonly.img | grep firmware | wc -l
>   61
>

I propose a dracut PR [0] a few weeks ago and the consensus between
the developers seems to be that would be a useful thing to have.

One of the maintainers even approved the current iteration of the PR
but they likely won't merge until the kernel bits land. Do you agree
that this is something that will be useful for Linux to expose ?

[0]: https://github.com/dracut-ng/dracut/pull/2833

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
