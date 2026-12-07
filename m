Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796608770;
	b=jCxkLg5+YWGVfEMRYs+VB+AiGpVrOIEOj50Lo6ib8H02O9eMaAM3YVdvSS65k45sR5O7
	 Hxji7WS64QrIa6BGga4R6JFIs0FR7YraPBLQ2xo76ijU47mT5+P+DhP+L46/MAh/V6Lr7
	 js2s28JQTZhb7glb8IbdvSRMZsNCkCuY4qVt7H+5fu1AnLIoQLJURk/xaQwBz3GYbu3iW
	 XEjydkxkMvBEeDXYohsoxdxAINXeJcDsfL9s9szk9sLs/RHKTvw2sWe7dfrM/F7S+HyzA
	 XxcQ8pGf+SNYuLDMaEWM9Hyul9d3kbo2T9Fg9ZeH+HNUUARQR8O5RFsUdK2vkf7JVTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608770;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=wpxCAOydmmAp2dpRRZ3llDRVvSKdk7iZwmlWK4mx8qg=;
	b=eZChwshOJ5OMg7EzPEIkKG1psI3TehXpoqjv67l0Bs0O/Y+rWg0sAVoAOYeQCdRZHYY4
	 0C2RG9Q0LJ6eWtxBZ5Xr1rl976gqN88WazYLUGMxSvnAdPCO+xmwdWZhOmbAuFn5FQOtp
	 Y1Wcvf2qDNJ2NpMXcSjHYSR0i92cZi6ILPTV1W/5WYUXnRBleT+3Cfa7V3mJJBhzzsJAL
	 2FKnDoeYsHsrbHSuehtRUpckx3wsneXaZOUcD04wniuNuqackfdecWIn4Bus0cXTFnIQ3
	 I2uSLoDb2BGer6JoDUKRKqucoEgdhfg5nhbzBvAJag/41RUc4WyQPOazpXiJ0yE4W9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O6p76la0;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Fx3tLPym;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1492606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1492606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O6p76la0;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Fx3tLPym
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608768;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wpxCAOydmmAp2dpRRZ3llDRVvSKdk7iZwmlWK4mx8qg=;
	b=O6p76la0fqABwxxWujOZVC+SISHstSvmMZaV8OHRMpUuFY9CnpGGEJyWQnSc8g66MwpoFA
	cx5curxbJy5L33a9ffoows4J5Yi2R1bsj4mCjNPFSzbyzV1tbQJNpz5nOBtA8JJri+B7W2
	owJuKWufXcOno8xB2fEUhxkfRn09tRM=
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com
 [74.125.82.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-367-Zf7gHbQVP7mdqDnUj1QZXg-1; Mon, 7 Dec 2026 01:59:27 +0000
X-MC-Unique: Zf7gHbQVP7mdqDnUj1QZXg-1
X-Mimecast-MFC-AGG-ID: Zf7gHbQVP7mdqDnUj1QZXg_1796608766
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5fa8e99so8788640c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 17:59:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796608766; cv=none;
        d=google.com; s=arc-20260327;
        b=NM7EBj2B+wrWrmpnzbob29ejTl3iqw7HdYHvz9Ga+oU5D7G4HH77B8LfQvynDPi7C5
         PJ264XFZFtRfalkRe8rOuNnY7I3RfV9h4whzN4cPmLRGPpNd4CD2+6SXKp8El6QWHXpG
         cRvIemOhZNhfKm5JuVilOk0NHF4G1UfF5/GbKQoPxduDFgWotEA/jqs4JJ+0bqXvnr8M
         do4fR2N9y09okCxFP50AycfxQYH9ZHHMqL94c0pJwDXX+i2D/Pqm1yIPphmnTdRjJPtH
         Pb9XQKTHpUUgPdrEYOvIaDjJHhTSfy3jjUrOQb9MyBvxGrueQN20Ibwi0p4q0TIWDyaO
         UiRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wpxCAOydmmAp2dpRRZ3llDRVvSKdk7iZwmlWK4mx8qg=;
        fh=/BYZ87WLCr5Qwt6WU0vNa1hmU/9YCGGNbMITYNZksxg=;
        b=AU1jt8vML7xBN6w9EyUyw6YtMhat0rVidU0IeaKr8BqnJBEXw+BLqjjU0O9ZPwm0eF
         EcA32HGN0T1zF4Rw90HeV60bRHRuJr6crWyWpzoa00SgHuOw/JLmaaow6/P68hZogiJL
         3uGSAZb7MloDXgBqOj8INRc0RcNwixiyv8G55U9bD6ochmjprGtyeroQlURhFtWNsgZP
         2zZrgapNFsDJI6+PxS4vlsHCUhzy7oYJLOpaoazTX7Gp8RfapqTRUEx8n9YTrGxXl3jT
         9NWas8R3+SkhElkOeO1qSnahzUqu9KFwqWKyyfNQnChxxnUG713Oiv824UFIqq+UpMzY
         yfdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608766; x=1797213566; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wpxCAOydmmAp2dpRRZ3llDRVvSKdk7iZwmlWK4mx8qg=;
        b=Fx3tLPymLANKwQZDmXCsXvwTKewMiS2v2DRdhX8/jy6+AHhD4AYYUfWZH6ljkkEePE
         yrAKEB8xm+iYeT0N9hBFdTb0tfrtQVvt3OKmwUKl43YHuVKPtOIZUP+Jdrwn+hIxs548
         fp1yxNd7vQyUMUlOGTaDOLeITWUCebtEXNbywaYIWU9jG/8YH4xHeNMDhkpXo/S53zw6
         AzlrX21DuECBJAIDe4eSFk5sdaWCeYPm50pETKcQD13M1Vs2QKxLHjj9cwHxy4bA5yQf
         5iyhZexUvpRKcc8pzCfnh/DOx1vfr+/8l6swOz4NBfX+Ju1sUDKcCgsCxKCDupFbAurq
         9GiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608766; x=1797213566;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wpxCAOydmmAp2dpRRZ3llDRVvSKdk7iZwmlWK4mx8qg=;
        b=kfzFHqwDeGt4Zz5DOuNQ3h9y3Kq3C7pg0ddZRzk8k6gbB7kqpX9CT3A5ObeUOr0/f1
         PNNhpgliUG4ZvDUzZ6hsHUPebm51raJw0DbVgstBB0sMrzaQp5ydJnzdNRxHCwXMMfmD
         ZuomqV2F9IMsP2+ZZAdIB2+brtZeQ+qxXATFRzWdZ7eyKfoorTTmUB/ZQnzxJvg9gm/U
         vIX+MKtL22+jdsTOvqA0bSuLKL9sQ+5mfcdcqAl47vsEKNSQk5ebZ5rZ/4lKFMLU1Q3d
         wtVZpRyNTaPBUWUn8rfsNPraAAMl2EiRzP+GcGG6NJdstySMnFtU1fqKyFIu0UEJymmj
         N+FA==
X-Forwarded-Encrypted: i=1; AL+hErGkaxgy4Ks+CbwAE6Q+ehpwESUqCWeuq+Nj+3BVcwxABQggZ6ZMXVtnacPJ7IP87jp4Zw070l/+aVurt9M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7Jcr9rJt7WdkrRQ7bxxkbPNfhByVwPlEH4IBDjdgrl4Lo5yQS
	SkeumBecKViMaDUWQO6GCBA1tuGQbCTACFv68JdufsFq//1rsgHv+l3IXSP4mno2dHX4sE5KVam
	Z9wq9V6YLP7AmDk0etJ3OiDm5DGlwbtd0xPE7iJ0y9nwrSErScJRU11/WLMONoSLOtEWf3NgKtb
	hYWI1n07PChU5q4fACdRbJRfL82WzAbKkmqtVN2HIO
X-Gm-Gg: AZFdTZefWXhm5uHMTSb6nZ+YYnUyzsB+V6CK2ne9RG/msv37C4BodGU4FOEHldoF5tB
	oQXCCe08dbIYEdU7gGzXioKu7t9/RrF2iS+S5xu1woMoGlMQlHf9pJxaDb69kBD3yOSB7zMsFqo
	m9OO3jgeijdWNstARxw++DV5YnKiZ6eeF+JEeq3HjEWdNMsjocglUc2sgx7ncY/Udz8/+9jQNpb
	27HAvgqR/aWG+rv
X-Received: by 2002:a05:7022:b150:10b0:1b5:c3a5:3e6 with SMTP id a92af1059eb24-1b5d6fd1b65mr9465270c88.0.1796608765879;
        Sun, 06 Dec 2026 17:59:25 -0800 (PST)
X-Received: by 2002:a05:7022:b150:10b0:1b5:c3a5:3e6 with SMTP id
 a92af1059eb24-1b5d6fd1b65mr9465235c88.0.1796608765422; Sun, 06 Dec 2026
 17:59:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261021-nouveau-edid-segment-v1-1-101dd5aa3ecd@sudmix.de> <c6120042-0982-4a19-a90b-6459e3ae4ad9@sudmix.de>
In-Reply-To: <c6120042-0982-4a19-a90b-6459e3ae4ad9@sudmix.de>
From: David Airlie <airlied@redhat.com>
Date: Mon, 7 Dec 2026 11:59:14 +1000
X-Gm-Features: Aa3M54rtSfiB1htb0IvxJaB4vZsAfGIMG8JVtxFW6WWAo8DTXp1BaCT67UJ22gY
Message-ID: <CAMwc25pJqDz5fn=zumNfFCzYfGRAKHK7JRMU_+Gfep4w6xmc7w@mail.gmail.com>
Subject: Re: [PATCH] drm/nouveau/gsp: skip address-only I2C starts with MOT on GSP-RM
To: Joe Finzel <joe@sudmix.de>
Cc: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Ben Skeggs <bskeggs@nvidia.com>, dri-devel@lists.freedesktop.org, 
	nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 9:43=E2=80=AFPM Joe Finzel <joe@sudmix.de> wrote:
>
> Hi,
>
> gentle ping on this one. It still applies to drm-misc-next and mainline,
> and it has been running on my machine (RTX 3070 Ti, Dell AW2723DF) for
> the past month without problems. Happy to change or test anything if
> needed.

I applied this, does it affect needing this?

commit 06bb2e5c71e9983519929a8482bea89da6d80ad8
Author: Finn Zeruhn <fzeruhn@icloud.com>
Date:   Fri Oct 2 17:28:33 2026 -0400

    drm/dp: keep MOT set between messages when no_zero_sized is set

Dave.
