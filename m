Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976433;
	b=wBrVQLXjiv4XeySHTu/HohUYK4jfer5P7ObvFI8Zmna1aSum4i7OBkgFQu8C+M0H0Xm2
	 JnIiNLsLm1rQEwnsnHY89nREue1nRRsuRMPRmwcZnt3zl7nlCt3k0EvLbJ+pjq598UHzV
	 S1ipnNenBvY5SERoThVRE7Ud5jJjLHbq6u+ZnMkEq2s9ko9f6QdXlHdLD7ZgC5mANcBB2
	 tPp0B36Ol8AVcuk407+pR/ZaJm+qmIm8xyTQM3kTouOKc2A2mHWUigxrTjKn9nBKWi5MT
	 Ds2oYue6Rvl2rU4Ix4UXJwj2yz2E32ar1v7PdEN2t7FJjG+Pk5qJsPM04vihDS++k7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976433;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=/cA523nRqQhvclArcdTHDqMcaPXHkCFu4NbMnqrjUuU=;
	b=ymjaEyajhadGQtfkboo/OSGb+pYOsWz/lKrWGlO9Z2pDyhz3WF/jvo5QEH80bnY/2lAa
	 pjHwQ9WMRLYkxcAFEUi1RtbiJkg/JaskPS20GcqLHTNltiTCFUu4pQ7YVxWyDTXHAOi4H
	 OBoXKDTnYXtSRkXn1Iztk8WldSX905JDFuPYTWDtGj6i7mruZpCZoSLTiOCZyw44IjQdp
	 yDKT/dhoUYAKyzcsMSSscOq/weLNCGZ8g2Mo0buGm+ukCYXdmcJHWjBLHJpRGAlzh7hl6
	 ugKTHHlR1BTsUdPFuVX/rrBY9wO1gzQH0vUKhqzgdIUarnrJQgvYwC05CiUbcsTDmxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hFQzK2eN;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TQK68EFK;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C44606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C44606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hFQzK2eN;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TQK68EFK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797976431;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/cA523nRqQhvclArcdTHDqMcaPXHkCFu4NbMnqrjUuU=;
	b=hFQzK2eNfWeWXK0aItqTngS7RaLZSbBeM8zMbTQZksYZ/9ejuRx54hkTqdkiQvVoejX7II
	K27SEk0DiPWnRday2VTRzeau6YWjt19Iki10Q+DVBthx8L0PJPsYKDxPJkhJFprnKmbq8+
	eYs/tWYINxJWsn9S02cw7WkBBqcHS5M=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-662-tG-eXgnuO6q8j7K7p2n7yw-1; Tue, 22 Dec 2026 21:53:50 +0000
X-MC-Unique: tG-eXgnuO6q8j7K7p2n7yw-1
X-Mimecast-MFC-AGG-ID: tG-eXgnuO6q8j7K7p2n7yw_1797976429
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a009f82bedso9406755e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797976429; x=1798581229; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/cA523nRqQhvclArcdTHDqMcaPXHkCFu4NbMnqrjUuU=;
        b=TQK68EFKuPajDQfsnpWxE+OF6u8FL9WS9GQ9VRSEc6gGYnIXc8c+r65IwBXiN3IkTS
         TOzEXO5ShKknGEb27SOHt4QFxx5f49AONZ8mR9BSMfPkrzZz9PHmzIfPNL2m/M7isqR7
         iROObP4HVkqjTV2CJ61x/SjiCHHG5VqbvIX5MeiECCYxrre0dC00ysH+l7dQLsp0dTwY
         eIA26wdXOvUZKu3n7iZE/0yUfhNi5XjmitCyNYWpV7nBzMLQ1D3vwcKOFik6I+zBN4v+
         mfgOGPCC9Ko8sBk3GLVIYoWenPh4atjOr375RJjkq+viCyddieJd57DhrN8qbdMoSPly
         rElA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976429; x=1798581229;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/cA523nRqQhvclArcdTHDqMcaPXHkCFu4NbMnqrjUuU=;
        b=19GaQK6S7dImrz+AVQV5e5vp6hehQHTUOvj9S1q9SDo6YcRMU/iynaEjPGnDm6dcG8
         hZHmJAPco+8LveW2HwJptuoekbTqQYPGfmaOc2+YEZO/2lqBwpzoB1cc98YAVMhgFJfv
         u7l/PQJ8FVSgcL/wh4O5gWVPmg5g5DWWI/XdVg1qjzTbyQBaa3kvViC9ORINI020DFte
         ZyELd4OAADRRMswvjHUqpdbGWU43J7oNs3XUWjf5qhnSx4pYXp1oVro5iw3YmQBCIADN
         enZJxyV9RYhgJ9Z8yRwgIO/R4VOsce4vUaldW0wDTrRShHokkk1W1cCsLa+pFVLnxAwn
         IXOw==
X-Forwarded-Encrypted: i=1; AL+hErHzuhvuIQTszv29tIfECmJar5NRUZzn0bSF4CWffgwZpaoPArdcrMMN8f/TCMt917rS/j/+pEq7+7HAY4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCrf/XaH8r/mDkHJ8qrW6kKEMheYTsfW/mHRdDq9Qg4sFuDExO
	Ok+w50iXuS42BZAmkFh5RIKptyMQTTZ7jpHAMFe+dz5rizWqqPfbsRzN0/tK0CZVYWW1YvEs6E4
	kyz++lX81OsJCAz534/6OYOqYMuMmhVNGwyLO3xFUIwPNq9eU5bUHO8iw/bImzUuvAw==
X-Gm-Gg: AZFdTZcs+xgdaHa5T64onqUjfqo1ITSMBr5ua1UwC4kV+LMTOTMLpOgKY4FPEtIjztB
	+CRo5E1PO+3o5TFAI2BM2SIdjNEJ1/hUD4YRu5aoXeU35nyomP1tdIJkyFx8R/XOjFlQ3cBJndI
	KHwTX+9VeARtUWKvK/WBjE2T+sp/6+KcRrp4b1AEzBHIA2AFbmnaJFc0c1OYjWhY+OdYsj/SBWi
	vGE0PXVBC3XEgfcs47hjMarD8ukTeSRClNeuCCGi6yeKiinM5YvYO493wUtBLmgtz2RHfCACb6B
	Rwzp1UYV7C36ZZjSIl044unXHddfA2WYq3aoWrToo8l/EiHlDxqHtxjckDj5yyuSsFepEVCxirH
	jlxbNXC7zEI/6jjDJQQCXLnhZWNdc2+okn/cTm1l3py7nTM11tuY3KUqPHKkhQNeHlPRDrjVPnF
	415+NzWm2GiSOnDJP+s3u19EJqw38uLJWT13R/ngNT6P3k+lnmBw==
X-Received: by 2002:a05:600c:470d:b0:4bd:96bb:ce59 with SMTP id 5b1f17b1804b1-4bdcf8e3af8mr63796275e9.26.1797976428695;
        Tue, 22 Dec 2026 13:53:48 -0800 (PST)
X-Received: by 2002:a05:600c:470d:b0:4bd:96bb:ce59 with SMTP id 5b1f17b1804b1-4bdcf8e3af8mr63795985e9.26.1797976428155;
        Tue, 22 Dec 2026 13:53:48 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm8738275f8f.47.2026.12.22.13.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:53:47 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Fabio Piparo <holofermes@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Amit Barzilai
 <amit.barzilai22@gmail.com>, Mario Limonciello
 <mario.limonciello@amd.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Fabio Piparo <holofermes@gmail.com>
Subject: Re: [PATCH v2 1/2] drm/ssd130x: Move init and set_contrast
 callbacks to ssd130x_deviceinfo
In-Reply-To: <20261222145500.513462-2-holofermes@gmail.com>
References: <20261222145500.513462-1-holofermes@gmail.com>
 <20261222145500.513462-2-holofermes@gmail.com>
Date: Tue, 22 Dec 2026 22:53:46 +0100
Message-ID: <xlv133rpnfrp.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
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

> Add .init and .set_contrast function pointers to struct ssd130x_deviceinfo
> and wire every existing variant to its init and contrast helpers.
>
> This removes the per-family encoder enable and backlight update wrappers
> and allows controllers in the same family to provide their own init
> sequence and contrast command.
>
> Signed-off-by: Fabio Piparo <holofermes@gmail.com>
> ---

Regardless of your SSD1322 patch, this is a nice cleanup and has merits
on its own.

Thanks a lot for following my suggestion.

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
