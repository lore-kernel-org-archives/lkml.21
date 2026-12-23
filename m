Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024000;
	b=papKTdsPYpv6m+OpS/3CU03adYDO2A7WK8fzPmSp/VYQO6sLIo4gnxVuFd0eQ4A5DXkq
	 8DySRM21zdEAvN2qUi3o4jw/OTrLT7Dh7mCnElXIkV3RX+KmyUAbRcbKipFwypZYsLM1l
	 tmAnJoaFL4qoQyBwKNNThGrTwAVNVntGLYVkqUbU4NLw+7cWV0EPbY9EJ7ok8WmBbVJgB
	 RXgWaG+i3lenyz9WndPdC47g22coY/P/aktt15dPYmSVXhNWaQDMfbg6rXymOTBqdoOx3
	 u5sQtLrkMMX2KBzYc9HRpOjDwCZMJUnR4WIMcoMrTVca5WAafctu8WtPLkVshC4PF3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024000;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=eL5MipO9NmxajILmqn5NyGoL8BV4cNv5/09pPUBRswU=;
	b=kmypAaWu4zw9yraO33rjgMIlWRvbX5N2BKrkC6gvyPrSuWqorOrKyUUcA8mp81gOH4G/
	 JEcfJWVAdPjI/RaRGT/NTYlS8rMW08LTDQZEZC56BRCbeVQET1ro3LbSav9A84Y0afhfF
	 FJHRHBcj9ykgmtCw+87d0KOsNrTpsDF3f1rXRSDRtVLZtpqHwjNr4EqoIVvmBaknGxehB
	 gifjSc606t+yOZ95TotnbkvKYbksmuEPmrq/Dz/xs0RM06x8IYNISpJ6OCsJsBU4U2Hbo
	 ICIYW1BTQCqScWkK8nWjfU4ucBE3kC3/ulD8BzCIJ/N9TxShtHYxhRYz/XQnm42UzvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LAhcwAZx;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kOusnLfm;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18118606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18118606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LAhcwAZx;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kOusnLfm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798023999;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=eL5MipO9NmxajILmqn5NyGoL8BV4cNv5/09pPUBRswU=;
	b=LAhcwAZxXTOSx6ExA495f6Z7DDc0eLdna2Zqxu3Y+tHg48Suj/fsKHa9nIGjCM6yOhJWpT
	BLjesEpc33/hxAhsPfQERTnCrv7LDSsjXCgRuNa8iU9skDXHAPNGi5wwdUyn1/668T5jvc
	hdseo4ekAn1broRpzuRP88YhOcWF1Os=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-211--qtG-oWEMdydWvvPBE_Hzw-1; Wed, 23 Dec 2026 11:06:35 +0000
X-MC-Unique: -qtG-oWEMdydWvvPBE_Hzw-1
X-Mimecast-MFC-AGG-ID: -qtG-oWEMdydWvvPBE_Hzw_1798023994
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bd8f9a9742so9418665e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798023994; x=1798628794; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eL5MipO9NmxajILmqn5NyGoL8BV4cNv5/09pPUBRswU=;
        b=kOusnLfmiyzymsimreE0XevJl6AV+pOxD/gjt+xKgxAy1EJLi9vz7nHtmdI31TUygQ
         /QAHhiD033f+xxVvXlH2pFJfoMK+Dnpry1NfG5Su5jgebt5KdFQx8lrHHAZzMEc5wlpH
         8in3yFZqYlxYc+4qcD5IkKEp4WMMgpKQ5Auqo5app3nbBnXXEqVmeh/uZ00/5Wi8sZ59
         HA+JergOQRIjFLRB5XqcYZ1bBbvd1zAVIkNYPJokJbd7cW0ncFpkDeXPHfWLGzgjlO51
         PjzSGzvMGSXlbVifHZMqjv6VLTPS/Ht3S8izEHXgiSa381kN6nTGil2R4Bz2BZRKFQW3
         RRLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023994; x=1798628794;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eL5MipO9NmxajILmqn5NyGoL8BV4cNv5/09pPUBRswU=;
        b=rfW74xe5KJSf0WT57JIMGgUlM3/33uQFcngEFrBg4sgx/19JOypOU3qJBWkme4WTlW
         dCaXM4UtZqakQb4UqPBa0tW4+kUa4IR4jE8+I9rA/IIK/xZiKh5q8GDVh4w3kGwp2sch
         Xle2PqhmlFoslRBjRyxbOtewvsVt4iWJe4fQRoMGOgZEth+VIjaNSigD/xyGUpwfk+YE
         RicPZyudE1qYCRhtjC5zIDcM4tG7nNl7EaVr1H8x6mC3ie5fzEe3I85lo5Js2PlYDJCa
         1iGWECF0GMv9H+Ms/lVR203tUEPt1ahRsPmRuKIVEDi/7lA3RYemZ6rVe1jjJAm/XPLv
         Kw7A==
X-Forwarded-Encrypted: i=1; AL+hErGvAehHmWnuT4o0WFKgTuftIhQc3ahpHqgpXSDlGVfPQGOVGEX89dITWvgoLwFQkCrHfItCOW1mcK9S6QU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVTnPJ7rdUBty10KdIOY2kUGwkS3LymAYBSmEmcrsH3nZTddXH
	XtQDW38RZ0HWkFJjEz3gOENC6z46gRokrY07OcIRpnr6gzex8BBIpZXONERRg+eyyjZU9jRE51f
	oSoFDHxS0Ul0tw8btrJYxlh3ZN7WGmQUKEltNQrNQwrHSNbwTSYHoVcvnlCABl7skig==
X-Gm-Gg: AZFdTZcj/g1KwHAIjKT+mvi7yjOUFI3XOrEeTi6RKghrQJoMCuOSF/4U57pGs8foc11
	WNtzxhN8W97QRzbmT96Sykia3ScghgKwmW8AOaSTxyq3hhgLfNhGb+77laXVlKsan3mDCU2FFbR
	P1yDTrRhKZHzp0Ia/5jydqUQj1+5h1FKX9A0pBR7Rqz2svInjBfYPKYH4Wckl0yu5wBmncXr2jY
	IREJR0lDA+syFiKP4+XRu97Y2nk85HXNGRjD6DP+TJuPa2XiSgIhYTrATpXVuHgzOFXVW8xSfk4
	7TpXqws8IcCTV7hpuuTpOmzQJBJqf+tSX9oa5s5de3MzZR363pA+IhJT9IVDSnauN+EAt8KAj3Z
	52R0uB+C82yaBw4bV4aAZs5XpjCsmbAOysoLVLUHcCabBv+UK6TO3ffX3rXXcCvJ6ELG6A2WVmj
	ZeciWLSwys2bKtIshQEfS9yqExAiLhqMYwwTGWIJDRkT7591wg6Q==
X-Received: by 2002:a05:600c:6287:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bdcf80af8bmr98146805e9.0.1798023993799;
        Wed, 23 Dec 2026 03:06:33 -0800 (PST)
X-Received: by 2002:a05:600c:6287:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bdcf80af8bmr98146165e9.0.1798023993302;
        Wed, 23 Dec 2026 03:06:33 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm309578385e9.2.2026.12.23.03.06.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:06:32 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Fabio Piparo <holofermes@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Amit Barzilai
 <amit.barzilai22@gmail.com>, Mario Limonciello
 <mario.limonciello@amd.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Fabio Piparo <holofermes@gmail.com>
Subject: Re: [PATCH v2 0/2] drm/ssd130x: Make the SSD1322 work
In-Reply-To: <20261222145500.513462-1-holofermes@gmail.com>
References: <20261222145500.513462-1-holofermes@gmail.com>
Date: Wed, 23 Dec 2026 12:06:31 +0100
Message-ID: <xlv1tsk4mf2g.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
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

Fabio Piparo <holofermes@gmail.com> writes:

Hello Fabio,

[...]

>
> Fabio Piparo (2):
>   drm/ssd130x: Move init and set_contrast callbacks to
>     ssd130x_deviceinfo
>   drm/ssd130x: Parameterize ssd132x family and fix SSD1322 support
>
>  drivers/gpu/drm/solomon/ssd130x.c | 484 +++++++++++++++---------------
>  drivers/gpu/drm/solomon/ssd130x.h |  14 +
>  2 files changed, 261 insertions(+), 237 deletions(-)
>
>

Pushed to drm-misc (drm-misc-next). Thanks!

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
