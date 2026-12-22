Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976728;
	b=NeAbt9bMZD9oZbKC7/77xWN3RogIwQvuWfjdBDOpWyVmfgBJh+LN8QwiB39J3+L3qGYr
	 lsXKSLy2LSpOhvn8GJOSg79d7ZZAz3GmvLOcRnKYEonI+OmTh6Ut1dd1Fe/nPxNKkhk+y
	 xSP4tBLJAM58ypDppbDUxiFjN7SEpDtm1CgiVSg2nCzRlQDhLmT0HQpjo0Xl3Pddqd+PL
	 V/rc8SqoqeVJ06nQbwpWaFy/k5xeYFOHmBkjQCMI/l2ef3P3nquqZNnVyIoD9OSFipLqe
	 bQV/sx22rJ6+z6GrpcjsVg6J2YNIJlxIhCqmJBfH/dGa6eQuUMSQPw2cwtXCRylZOHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976728;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=wS9Ni/THMQH8oLZitH8xZl+mudP1aYQhRW37mdCs9/0=;
	b=YCRCI7nx6cccvOObkpo4RozgOtckFKJG/NfXWoT246K/u5Rubel6IlEJ+tZAGugOo07q
	 uy2L1y7SyspW2z9/mDOMBK6fwYJDkwIuLDiuhlshifkPJqTiUf2JfwAQBpWlOD1VfLmGl
	 kg75ON9YXmio2CjuvHh4YN8Os3OiHpFZShs4PaZuIWjRSK9w493LQsgGPBHr5Xq0lUkS2
	 +P2FhBa3/5vLmjxxDnA3MaF5hAGG20E2u5RbJhdYGhyGr/EZD7DdP7v0N9GnSBtwJuXSf
	 r3mz6hapX3llmDdxiMvc+HwnaU44ObNMIFSqIUhknq6u+x3hmzzWJ8tPZF/FC+v3y5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YAY839f2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XT9vpgRi;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8850C606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8850C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YAY839f2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XT9vpgRi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797976726;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wS9Ni/THMQH8oLZitH8xZl+mudP1aYQhRW37mdCs9/0=;
	b=YAY839f2uTLHnCsbylXpBPp5h1qv83BmseHnFLTg5tgzueNQu6f08TrewVe0cG8LF6Iv9h
	KUgGlaT98zUsseXaU3lRHvjGCTiKIWOGQ3R0EeRObK9vGNnwqBzFvtqnsUmf8wqpGUJ3O0
	QkEBeF6tbQi405qvS5/6+5yoCh8p0LE=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-438-DwvymYwdPcSlksNp6ad9uA-1; Tue, 22 Dec 2026 21:58:44 +0000
X-MC-Unique: DwvymYwdPcSlksNp6ad9uA-1
X-Mimecast-MFC-AGG-ID: DwvymYwdPcSlksNp6ad9uA_1797976724
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a17741243eso7971835e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:58:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797976723; x=1798581523; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wS9Ni/THMQH8oLZitH8xZl+mudP1aYQhRW37mdCs9/0=;
        b=XT9vpgRiz37r6r++9bjGH0f+s/m1IYWWMcSZ27y0namj0cd4A+pXsY3x21pnQ0ECh9
         lSIgeh6XYhN0ap66BBLYfk7DfwxRZLdMxszqhErWSu8xh5Cmgrl7ObGw0mHMz12k9AIn
         sPwGo5Tw2WDLQIuowT7HhrZKlwOk8cZSwAIWT4Jeeb6E9XnvpD5T+8x3H+oxn3K2XM+S
         CXRv6fSvNnl9fCjEQ6+b1PQPqQGsKfRbdUnN+O4NXehhFm5c8j9p2uZD8H34iOo1ixCh
         DO2/Uj9zzIyx2n2d0EGiayK4N5vHj1QAdhsdHJm9zBqs7E9GUP6XiHbpR9Nh40Yz586X
         XVSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976723; x=1798581523;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wS9Ni/THMQH8oLZitH8xZl+mudP1aYQhRW37mdCs9/0=;
        b=OhdKO7xYWvLqFaM7KgczzldGWfyedv/5c9eqBGAHS88DXNyh4Yx0GZo0qv9Fyw8OJb
         h8KFv5Xis3ix3IBto0x0c4HdoRuz5U7FjN+NEcOaHlHg0XznUD7+2Fd/GFQmunhApj0Q
         hTtO3G5uUQgJPOxn7y3Y3bcIDfgSlT5dVO/9fNCrqSqdgAl1msWikBVPdLngTxDs3azJ
         4i7PIKdfpkHcEcMFOlKX85Awghb1nXWbog2g3lKpdiBqlIi+H5ducvbtm0AAy7xJvd3b
         D3Tx3uOIWpzLseABJpr45hTcxB5Bq3MAyyefsMokeO1FKP/scs6XSSchrQOWxaAnZfTH
         6UMA==
X-Forwarded-Encrypted: i=1; AL+hErEJsWz2hY6nyYsGpJkHK2kVSer9nO9XBcbP5CHu2sRhbMN4bMXLc8cFgYWfqfwmqd60727XHdYXL8jagNc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXufId5uXPxXfR+O/UT/+4hCE7z2Oa5JfijFJ5xcmedymI7VgJ
	mqvBFpeIakTJNH790nML5414fMRVOudORJF2/qkVAq3geuCKMTBaAjbO5qVf+bnMzKEw1ygv63v
	bcoiLtee8XdBeS9bdtc2tescB5rLoST4bqm7LIzXbvhPMfAiwtOTfz2oyD6KOYs2avw==
X-Gm-Gg: AZFdTZeP8FaixPd3oJPIgFwZkItAJyFrqXzph7fm/53fYXVIhfrvcXAcn/vCh9GapMS
	dxkFAlfjoXI7uYSgAUwW5pBVit/Aoofmip7JiQeWr6ptl1EB5Ta6rXdfN0FjAC1FgiU2Uj8y/f5
	x3R2EpcsjLPXKqPFbhjCvaPnzqsXZfNnIw7I+GIGzrpI1UGJcGLLdwUJ+cskKRlasp6uq3+/nW1
	o7Ym473RqWELPkocXC+wJ5ZUqcgdGO652qW60mJuvXKFySCucCX1EogBrJRLhfYYlkeSWvaKHZ1
	WGvWM1D37v6RfqBDTAFeC593cSh8y54zeHz9o2Ppiz0hKHG5F/xkjs+0ZUTMjOBQo8g+MyG51CT
	kqDAb1Nnv107Zs3B+p2FeB0BYkt3CL9xjqRZ57RHNzsYt7gunXQ79p/8Ulna9d1MVZHjAIcxYe9
	ieSEptzYjlF9DNrOB6pU1A8i2/ioIeewTy/gGsIT1pzWpPdk46EA==
X-Received: by 2002:a05:600c:a47:b0:4bd:b99b:cdc4 with SMTP id 5b1f17b1804b1-4bdcf85bd9cmr69063715e9.2.1797976723470;
        Tue, 22 Dec 2026 13:58:43 -0800 (PST)
X-Received: by 2002:a05:600c:a47:b0:4bd:b99b:cdc4 with SMTP id 5b1f17b1804b1-4bdcf85bd9cmr69063485e9.2.1797976723071;
        Tue, 22 Dec 2026 13:58:43 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm7416595e9.4.2026.12.22.13.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:58:42 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Fabio Piparo <holofermes@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Amit Barzilai
 <amit.barzilai22@gmail.com>, Mario Limonciello
 <mario.limonciello@amd.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Fabio Piparo <holofermes@gmail.com>
Subject: Re: [PATCH v2 2/2] drm/ssd130x: Parameterize ssd132x family and fix
 SSD1322 support
In-Reply-To: <20261222145500.513462-3-holofermes@gmail.com>
References: <20261222145500.513462-1-holofermes@gmail.com>
 <20261222145500.513462-3-holofermes@gmail.com>
Date: Tue, 22 Dec 2026 22:58:41 +0100
Message-ID: <xlv1zetxm0z2.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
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

> The SSD1322 has been in the match tables since commit fdd591e00a9c
> ("drm/ssd130x: Add support for the SSD132x OLED controller family") as
> a member of the ssd132x family, which was brought up on an SSD1327. The
> two controllers share the 4-bit grayscale pixel format and many opcodes,
> but the ssd132x path cannot produce an image on an SSD1322:
>
> - Command parameters travel on the data path, as on the SSD1351.
> - Several opcodes differ (display normal, multiplex ratio, contrast,
>   and precharge voltage).
> - Each column address covers four Segments instead of two, pixel data
>   requires a Write RAM command (0x5c), and pixel pairs pack
>   high-nibble first.
>
> Keep the SSD1322 in SSD132X_FAMILY, parameterize the shared ssd132x
> helpers through struct ssd130x_deviceinfo (keeping buffer sizing, pitch,
> and packing at two pixels per byte), apply col_offset to the column
> ranges, and add SSD1322 init and contrast helpers.
>
> The init sequence follows the Newhaven NHD-3.12-25664UCW2 datasheet,
> including its analog settings for the module, with the default display
> clock set in device_info, contrast applied through
> ssd1322_set_contrast(), and dual COM line mode enabled only up to 64
> rows per the datasheet.
>
> Signed-off-by: Fabio Piparo <holofermes@gmail.com>
> ---

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
