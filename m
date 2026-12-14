Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245725;
	b=3ARWJN/F8KajL1jezp/AdjDvyomZY1k7zo6oGkHDxY2+yj0qdBHVSgvkygO4+bOoObh+
	 ipAokKE8C2mOngrA3nSZ5rtphWGuW5LMxqNYROr3bbJwJApULKL7DTBcXkDKd7Bi/k835
	 BBi4PAcMsVijh+5OdwV8vQL7SS+Wdbb+vEkvkB93Ey67rvXlOldCqzTvGi1q5vWhCIRof
	 xARBttbN4OXidTN7JO+3JW27SHy+AwAkOcIStFjYcNDIpjrwUk3RtGyd/czfNa125EDTB
	 cFz384C2GJEb1b9o4SMPmrwzH1KfDNaE4C6gEGOVzW69/p/bCNpE8MOV3UlGKS1xjeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245725;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=E7U6umjpvvTkig2nbLlc7WeSgf2yRdVxWkGuAnmhURw=;
	b=NJ30Mfy5OJZ+w1oNoNZiIXdArauh4bTNd4HmPBMmEf47oIpv+m6FWcnPDCUjEmLJr3aY
	 x4Tjj3lorW5+LbQK3hQ6avyc7SF73EwSa2CDBTrCjPt+8+Dxl09B5Bc4zj3LJ1IzgcZl/
	 U72T6BWWatKuP2VnqmBmuqoTwyHxcVeB0d9xSjXVCuRin/cRpYbnXQVQAuhZjiTteoU2w
	 VnAY4wU15qG2GRW0qlnlZlgmODVlGdSfNorYaRUvjMkta9SS9sKhxyXrHEOcNo+heYLV1
	 FQko8mRW+oJbIGnZtq6WFMzeqCX4yw6E0HZaCpzmJ22AWJpi4iuPvTxQ4F387fr4kLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LdV2glEn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=lOcgb0kt;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63170606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63170606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LdV2glEn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=lOcgb0kt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797245724;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=E7U6umjpvvTkig2nbLlc7WeSgf2yRdVxWkGuAnmhURw=;
	b=LdV2glEnKIaHfTkR+CKXpvka/+CQCKy7u/rIsvT1r4quRHXvyMYq6hlBZMfcRu87Ns2Lnz
	tPe/NgQpXeBF57URKIHGeDzDSjD9Af1/AHldnuwq7ptQvGIqeVm2VvPPZhte9jxsW+0puJ
	9Ye8BmSbQQIu+YetJaDwCFi9Dr9CToI=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-561-QfVGcL3HMGKhQHhTR5sgZA-1; Mon, 14 Dec 2026 10:55:22 +0000
X-MC-Unique: QfVGcL3HMGKhQHhTR5sgZA-1
X-Mimecast-MFC-AGG-ID: QfVGcL3HMGKhQHhTR5sgZA_1797245721
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so24772805e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797245721; x=1797850521; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E7U6umjpvvTkig2nbLlc7WeSgf2yRdVxWkGuAnmhURw=;
        b=lOcgb0ktvkz7SrzLFHcp20QxSEkwRN3ZpILWx6JCb4A9pt+WjdbhXUTlMmM8vKB/nj
         dkVUE5hePEjSe/4bWCTm7Jz5WKEeFWsQ/I5zGR6Ve+B95lFxHGPKacH4St4fO+Moti9V
         jMxV/2aubsviWq5HATY8tKTmbzA4ly3wWLV+ZRkioZf5w+KX+OiLMRD/GZcCsMFGzxFK
         v0xosr9UOMgbx9N7IBVhV2mQxfFV/GBs62W84Jf5U8Wxn/kYX8noMjqDy4fVdchSS+LK
         Ao+vaIFvxANt1zycxBErN1XO8gfze/3V9s+P6k7JSekhR7OJ0ZFrLO/9rActp9QTuhLq
         jR0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245721; x=1797850521;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E7U6umjpvvTkig2nbLlc7WeSgf2yRdVxWkGuAnmhURw=;
        b=HUK6dLn5RtvjV799dop5l3h2uQt5saiu+zpnRzcgGFnsyFvBbYbhvR+IpiQEJXCHNL
         OLpWZ8TBV+SBBtCYJAvzRBXDzV+NrHhX/GAMCfV8fovS3Gu+D0omP0fVqH75R3KiRkn7
         JSZIgRXg58ZP3RfVX3d6ducTX2htPQc4lDaIvJgP3jmoegyL231J3tTSA19ee2uzYzKC
         PcGN7EtXueODv+seFGBCqHTkT7JmmjTnOway+XM2x6XAmtPWLzBLZfUjGWNJ4vP07fZE
         9GVJIUUbctjRSwVR8QVuz5xRgTtCxu/C5SKapVdCoF9ZyxfjwVuKsFspcacOQ2T7ovXt
         /Qvw==
X-Forwarded-Encrypted: i=1; AL+hErGNRrF0sJnLv+0sIX6996QYNnAg9o44fyPoIKG7um01h9+UnDpKGSobKVTC/acR3z4kNKCENUihMhQ47Xg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hL94fXLbd1e2NYIXrU7vEH2K3TkhJETIPuD897H4VBh//9JnT
	OIpEU+ksH7e5hJCthEqI3m3JslXa1YWZ8INMiV3hyFXI4qCrWiuOGe5qUkge22Z/suugFPryzG9
	OAwmTWvU404hJXaPXFY6CnSfDlu+6n5pZMsQ62xOzIpzOQgqJwQ9oDREf9w7s3HrnOw==
X-Gm-Gg: AZFdTZeRk6t6Mkfd3URvHikTLC2IAO8dI4IDbP0asyRkG9TWMclLji8w7uwthxon/0+
	pRDVVqp+6QgEZlIx9uvzvwDLLKSp8Y+JJdayiyWR/4UNzca0XAw6rfGAEs0VLSlLi5XUxTOipxI
	QzjHgbY5olVILf09SldzilvITCKBkhABcdRwjSGeeiP1zAQBsEEqjRzuecp8hMYgrnu8wsqkMzg
	KV+88euVDbS8ZCPZJcwccgflwf4Wu5Wxo5LCXpO+GQBXQ23UG3H4HHKzsOdm7eKFmoV0qdudY9q
	aNpCX2IEdIdTCRfj0nL3hZk2yCMAYB4RwqURsZCVwr5LbL0g/yvrGu0F2VFngOcygp4G0Y06PpC
	me1BCtkTlVXKdlo8KhT+JB3AsoDuYcn7Yw893QXAu4fXi2T8+X9zWFhBkMGzNYHn21EIfFSRsAz
	fOzcFXovAwSBjzilAl0edo2PXPpTuNGP/qsUmAwBI=
X-Received: by 2002:a05:600c:b8d:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bc368171bdmr114331735e9.1.1797245720713;
        Mon, 14 Dec 2026 02:55:20 -0800 (PST)
X-Received: by 2002:a05:600c:b8d:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bc368171bdmr114331285e9.1.1797245720258;
        Mon, 14 Dec 2026 02:55:20 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cab3sm9417193f8f.36.2026.12.14.02.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:55:19 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Mikhail Rudenko <xyzzy@yandex-team.ru>, Ard Biesheuvel
 <ardb@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, Thomas
 Zimmermann <tzimmermann@suse.de>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Peter
 Jones <pjones@redhat.com>, Helge Deller <deller@gmx.de>, Hans de Goede
 <hansg@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-doc@vger.kernel.org, Mikhail Rudenko <xyzzy@yandex-team.ru>
Subject: Re: [PATCH v3 1/3] efi: earlycon: unmap framebuffer when the
 console is unregistered
In-Reply-To: <20261210-efi-earlycon-v3-1-126a3425417c@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-1-126a3425417c@yandex-team.ru>
Date: Mon, 14 Dec 2026 11:55:18 +0100
Message-ID: <xlv1zeu8nnc9.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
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

Hello Mikhail,

> EFI earlycon currently unmaps its framebuffer at a late initcall only if
> the boot console has already been unregistered. With keep_bootcon, the
> console is still registered at that point, so the mapping is retained.
>
> Move the unmap to the console exit callback. This ties the mapping's
> lifetime to the console's lifetime and releases it after console writers
> have stopped.
>
> Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
