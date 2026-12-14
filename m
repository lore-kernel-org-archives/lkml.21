Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253700;
	b=ToEWMDUEcCIOh8wLWOrQFIdOIapU0nJK70RzaUG6f+dH9BTo3gMxLGe3T3iqNLYziOni
	 rjCKoiFGp4TpW/H+T5OXbcurmKLd856BYZRZAuwS9tqwJohz24d/3w7JYmoNG14HH6jfr
	 Qo3YYAi+ry1yzWIKAu//UZk2EJKUaMvlxhFgG8m+y3avv1TbwaGPK8O7KrNSRV/sdDq2Q
	 GDeyDX412zYOQkJqhSy8/FtRLXmLdYUkLHMgiD78y5WexeyVqJDQ6qJ/6Fs03pMJhMKDp
	 ylqpARzOVxkBuAS8j2H6lCDyStDRN1kN5mU2aeh2245jn92S/dmFLvnbQ58w9lwDjcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253700;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=DjFF/RUDAb1wix4sB0nEfp56ZILScPhDQNYsNt3w7Lw=;
	b=Jogi+INRTqzXvthR1o6yZ59QDHQ2L1RahnYZ2R9qc64sUVLoONdZ75ucZfd/z74zTIVR
	 3eRzanOQiE/J4aUKKuWtGREPJxaI93xD8OoUx5tzQ+ovd0windnCKJsfgkkn4VBkpSxYr
	 i+T6garqe+87snotLQRM1NKMaBy7wYxMcrMzLESe78lA8VvBLW8C/f/G+wzXoJAx5Rt/N
	 jHbHbTKbZqJQsiNKpJHUtOjNKZM0lLxPKjqO/TJiiP6QPFec1Lg0aQsvfAq/tj35Oof5Z
	 +/PcezX424zpiW67WfO1bzvBW/5tvbMSHAUL5KMikX4SY+FlxUm3aXtlu0mTxWx5XAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=arsXUlLM;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=drbnOqPh;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF232606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF232606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=arsXUlLM;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=drbnOqPh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797253695;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DjFF/RUDAb1wix4sB0nEfp56ZILScPhDQNYsNt3w7Lw=;
	b=arsXUlLMljNObkPJfOYMDRTYr2Jw2Xt6Cw2CkLq0ioiiCrwVPtpVu2J4uw6uUjclBoYFnl
	rMDiGokzxIHw7/hMkOgfNFAIZEGF7VP9nYBH2jQCVsZYMbIZD02OLcocQJRulzyzWx03yL
	+d3AqflsmdgrUuGuuMJjVyWaPXXWr3g=
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com
 [209.85.208.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-452-V03YOFHKPQKovLyqoyfJqQ-1; Mon, 14 Dec 2026 13:08:08 +0000
X-MC-Unique: V03YOFHKPQKovLyqoyfJqQ-1
X-Mimecast-MFC-AGG-ID: V03YOFHKPQKovLyqoyfJqQ_1797253685
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6b896e6ec64so2151425a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797253684; x=1797858484; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DjFF/RUDAb1wix4sB0nEfp56ZILScPhDQNYsNt3w7Lw=;
        b=drbnOqPhQR0A/g7MZ7TIa4soKuCPbUlMgSUhBogg6tP4JP7UtyY2lDy6z5nrmoukST
         6NkNaO46a9OIJTJrKX6gWCvyQ/fYRjzmFeMRTUqHEVY8YzqRDovldcCP5Prqq8yXhSGv
         30weFLIGD1aARXCqpjX7/90pJ1A8zHHb/6YoNesfmTGyjKhC9YgcJUKF9P0qdbFV8Zfh
         4OSeFUF/tRBo/8Riamtu34LdkMp6wywKEl1EkZsTM8H9gOauqvRhZTk2aLtQfD37ApYE
         3iA/FIZAWSyDWNcgvEbPYhKgPiF3M0VhjYJOXS0PtjppxDTg8I9JjUKI3olQaGX1c6DV
         faSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253684; x=1797858484;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DjFF/RUDAb1wix4sB0nEfp56ZILScPhDQNYsNt3w7Lw=;
        b=xSeu1Ueo4PJFZg4ZEbG1HjZZwh5jMdcHtEkVLZOFRIcS6Hvh2e1uoFIdBudwWaaOvs
         Qmqe3GuB/uVkSbM7Sz5CkarEIwCpjC1gCNBwLd0miIBEdVbffqZ5GB//REFxPLIu2MD5
         R2aqPnr+CgS8Ehl0bZl+D2PeqN+Zc4NrxW/Q99me/0TWW7iERpDWP1og4tBvWo6if0+Q
         XbW2/QzsUNfGLaGnO+7Eb20lOPx6xTDQXantuAruEXCRmQvoM66HJ/AvygIwod4AstUc
         TATRtDg9iUAdggUL2G+MpvIbRMGwEJVKMM9oc21ExwTpZKLjnbuK53ztz3ovM9Gcu1qn
         ANXg==
X-Forwarded-Encrypted: i=1; AL+hErEE91GDh/Q40323gAbGpc3VsQ4gKDVDjWXEma0bdpxYaIJZVH4w+bg1y1CtpNdoYqGUxU77ghe383LjONY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEa1FOVMUyEC57sUXCKwlTRw71/4wRglsZSNB5NrwjSsZpxnPh/
	6mvHcynCzOsZGsWxm3ywo2yCjvPAs/7kPzfmbn68PnZnCAAg6reClJxQoiGTi1uNaBqYsyMJvSt
	rZ9TNrlNsSwdWCNoUexj4b1bhQ+Om91lEhqta7vnN9ya1cMsaiA+4zD8ubmICu9Dznw==
X-Gm-Gg: AZFdTZef9WdB6g4uuIDHC8ammlZxa1sBsG5V9+koItPijtRgKmLeFMrHN78ARI/wwy3
	YRGeeml10VVFRGSA0JhiuEJPBQtUgJEYXCyVAPlEKJbuc9pQcO7kEh2wAUh5kUtv10QMv9bGKYt
	EOdp4IrPlffTemvesO8cRgc4TYgMJRm7XyCwWdY2DCucdP11SblFc/Q6etpHsRuOEN6e6Oknt2S
	KB4vCBEUjtU6yf+QJqX6YnEGEBuaBUlpWGDJjQW7BmfJB25wBBxNduVvn2qr1yYeXwBxYmHVvws
	kVx8kMu8lxMgMWLkat65zhdQ3P/sDe0iEOYVRgcA1y9L++vA3SGpmB6Y/FPP3YsK4HTwu5g49fI
	L7fTjaLlGDRxbK66m7phxgktlxCMn+1fBmjVP3bQx3Kgh5++4HLP/sjdVImkDSXT09VDTXYe0h4
	DYtuDgU4GD9dfc7uvsFmrONfi/j/m3tH1Cu1sdATY=
X-Received: by 2002:a05:6402:5512:b0:6ba:c8f5:180d with SMTP id 4fb4d7f45d1cf-6c3c649a372mr3237485a12.19.1797253684310;
        Mon, 14 Dec 2026 05:08:04 -0800 (PST)
X-Received: by 2002:a05:6402:5512:b0:6ba:c8f5:180d with SMTP id 4fb4d7f45d1cf-6c3c649a372mr3237454a12.19.1797253683604;
        Mon, 14 Dec 2026 05:08:03 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cdf9sm10349741f8f.39.2026.12.14.05.08.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:08:02 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>, Phong LE <ple@baylibre.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Andrzej Hajda
 <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>, Laurent
 Pinchart <Laurent.pinchart@ideasonboard.com>, Jonas Karlman
 <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Julien
 Chauveau <chauveau.julien@gmail.com>
Cc: Paul Cercueil <paul.cercueil@bootlin.com>, Nishanth Menon <nm@ti.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Luca
 Ceresoli <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v3 2/4] drm/bridge: ite-it66121: simplify getting the
 chip IDs
In-Reply-To: <20261210-drm-ite-it66121-log-probe-errors-v3-2-aa52866e5416@bootlin.com>
References: <20261210-drm-ite-it66121-log-probe-errors-v3-0-aa52866e5416@bootlin.com>
 <20261210-drm-ite-it66121-log-probe-errors-v3-2-aa52866e5416@bootlin.com>
Date: Mon, 14 Dec 2026 14:08:02 +0100
Message-ID: <xlv1ik0wnh71.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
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

Luca Ceresoli <luca.ceresoli@bootlin.com> writes:

> Simplify how the vendor and device ID are computed by using
> get_unaligned_le16 instead of open-coded bit operations.
>
> While there, also store the IDs into variables to keep code more readable,
> and also to add (in a following commit) a logging line showing them.
>
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
>

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
