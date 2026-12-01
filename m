Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165678;
	b=SKBkfFeG0v82R+FFRDZbNfWTDbzhduqs5Z8T8KGlSUjyToN2RkVSnXAWU8XawiljiBwu
	 iHPuTP6aMNReDZRt0NBdRW9sDyEPWubN6iJg/SRCUiS99Oslnwp/OuYSHZZGdJW4H5XDA
	 ihm8CHvO8FdP47gwfMb16lRsyqdO1dFNn+yjInSLyQ+CivjoCkVDb92ii4Ruk0FcSV8tt
	 WR7lrlFMWCLSPV0r4CzW8/y810pE//d+xj9VrgNCnsvunw/uwG0jHdNvhqc96IynCH3vF
	 +hNdJIvmKKgDdREwmgqOQq8qLB9pCCkV2TWZjbRBSx8zUWnZDlwfDWkNPV44I2IjEWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=g1ZUHihGrhKv2ZCApjfj+b1dLXUOj0GtQ3bjRi5AKCU=;
	b=qUOohrTvH7yNCdzZAsxrz0Yt0aDWvxHlKrqEnYjBg54BXrO9cak9NqtGYkXqyBxKVAdv
	 kD9OE0/bK7qpli94pkmuABhwbdNOtIw0vYPG4SKR7rnDB/N+ulRa9XC8Zb5OKnwn8B0MR
	 6sQLypu3KLgFDFu3OmsrM6BSk2c4EpL672Tv2zjxsM2WYCbSB3Fkw1WSNxDZn9eIqoju0
	 GYySqc5WhJHCenJ1sV7lPJ3Ms9yTzNSCYkvyg8VGERviCfkWbPqSSWVUFOW33k3DXV46J
	 qsCrwFcMOzVlH9UnfkxlFdzfow5sjATrZjiglNzGHbkJBVzgXW2/mpzPYRPqwzbZRKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJ3QH4QK;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 38207606A323
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38207606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJ3QH4QK
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6717994c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796165677; x=1796770477; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g1ZUHihGrhKv2ZCApjfj+b1dLXUOj0GtQ3bjRi5AKCU=;
        b=gJ3QH4QKELB0+DsXDzZaJ6C3O+RFp8qsubH5kcjxduWdQYTQccVC6Va0Xza7ltwBOf
         jzlogx2Xn9pDijK2e9ch2Uiod3OX685R6L4CD5rLYJG7vNv+Eap3eL9MoWfXkDGeSvEg
         Q7xa8d5g2dXvfTSp94Vm33Hn+VFR5QAovxJDfIASVVkF1s4W97696xWGKj0D7/ftSGUS
         bPbHsYch3SVuOkfprXFBmBUiA7U08ATcz6rmVbMqOI49qZUnpeS/zOti1ggdWs7kwSfj
         5OJGf1vLx29NtCa8TSdMlKc6mQ0T2Teu8zmSYjLZRn+BQswshFWy74x5iEraU4zUbH8E
         q3qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165677; x=1796770477;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g1ZUHihGrhKv2ZCApjfj+b1dLXUOj0GtQ3bjRi5AKCU=;
        b=H4/53rc5P1QhNVuirBxT4mdNcHuubLgjThj/x5PjKC2GiydSuE8+b6LMVLhDATRj1f
         3PqFgt6cZEhJGji3qIyeg7AzRBNei9nq2uOYtOxRe3o887MlxyiEmaHx2LieNFv0p78m
         gE+dt4oEv9gyawB5A42/3Ug0SoJ01bfNHtSemdr+gc9PUTVyrUF+3O0IwIQe1Q6gZqEv
         YAneJosVqcMTXnWeeot0YClp+o/Y4Hpq3XXOLjd0bsIzEvk9POFy2NnD1xDGDJ5vFcN7
         ZKhB6Gb33IX9gWFFVWBGSz+t7tnqr4mT6/Bx0SQW25BAp54nohJnOZ+Ftr68qbD1Z7R7
         kFCg==
X-Forwarded-Encrypted: i=1; AL+hErGjJoE2FcTr4wt9xeYBWUUphzZYdkMmuBWp7Rfr5RgQR4/7+pGTmroDez49dX8OhPZjswxfbIWqaysIhVg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KxzTouA9wP0FC4BYpgDWExDVXCD5JgXrDPvVj5zZ2wRwNNINQ
	j5D8P/rgvBXKgCQTl06y4bMEKhgz39TKUAHoFQ79kNnd1LXhHpcbMgXw
X-Gm-Gg: AZFdTZcBiEGSCjn3Hb+Ea+jxCSoiCzPB4i1N/4cJi/zXubpy1rIWo4T0xOAmkA3zwHO
	8bRoTrJvwOja+s89hbsEZ1mZLtBhztH/V1KzX6IU9iN4c55N5K/25e6DvVdhmTjfDDtnn7iqRr+
	h3f4i17/KyXZnMUDVi0YwE6/4soBWWdP2HB5ABcWTJd/5W91LG+Ll1t0IIs2VXAAfGx9pQRjNmE
	QSxfNUPPtZcq0OZqco6gZ1epiHj0n991lavc7pBye57um/pGY5fmISzUeNxlzHrXZnMGsmegc/M
	wNmDpC1LrWtlzFv57ktPGTtLdTdE/DHSRhkSN8MBpxhWmQqbIEaIFzE73hGpEkEfDF9B2cXJQX6
	ITCPM5sZSqQEdX6Xwm2AqB00BlVJiSFye3Dse76KBYl3eX39YLxuEU5UuEA+Fz4x2GecyetK8ry
	gMCxD1Ltg3fpVNLwvpu8aU1zyyopoGmWPcL356iOR9q917Tl2Jix751yczb5Ze6Omw1hSRmpcme
	yjKj5p1T2VNN2bfnuAKpwurEVObv9luU6XO+xuGfIKvVL+SsDoW9SvAHRjlxtivGZbzOCoAoYqg
	XxNZYZgy4tyK5a2taodUoMaAuuzn4KJdo1lowdglftMegEvmdYp+0plM84NMSudAqh7y
X-Received: by 2002:a05:701b:4502:10b0:1b5:3616:5968 with SMTP id a92af1059eb24-1b556898b59mr37877893c88.14.1796165677256;
        Tue, 01 Dec 2026 14:54:37 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2b2:524a:9b40:57c6])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55682d301sm90659595c88.10.2026.12.01.14.54.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:54:36 -0800 (PST)
Date: Tue, 01 Dec 2026 14:54:35 -0800
Message-ID: <4649eef33d3524e43cf5ad871653f593@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Michał Kopeć <michal@nozomi.space>
Cc: linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jikos@kernel.org,
	bentiss@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	allencl_lin@hotmail.com,
	tylor_yang@himax.corp-partner.google.com,
	felix@kaechele.ca,
	dianders@chromium.org
Subject: Re: [PATCH v6 1/3] dt-bindings: input: Add Himax HX83102J touchscreen
In-Reply-To: <20261011181633.1778969-2-michal@nozomi.space>
References: <20261011181633.1778969-1-michal@nozomi.space> <20261011181633.1778969-2-michal@nozomi.space>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline

Hi Michał,

On Sun, Oct 11, 2026 at 08:16:31PM +0200, Michał Kopeć wrote:
> Add the binding for the touch function of the Himax HX83102J, a touch
> and display driver integrated (TDDI) controller. The touch function is
> connected over SPI and shares the analog supplies and the reset of the
> display function, so it is powered and reset together with the panel
> and has to follow it.
>
> Co-developed-by: Allen Lin <allencl_lin@hotmail.com>
> Signed-off-by: Allen Lin <allencl_lin@hotmail.com>
> Signed-off-by: Michał Kopeć <michal@nozomi.space>

There was also a patch posted earlier to support HX83102J over I2C with
Himax's custom non-HID firmware in himax_hx83112b:

https://lore.kernel.org/r/20250220130749.2019419-1-mastichi@gmail.com

That is the same silicon, just running different firmware and using a
much simpler binding like the other HX831xx parts in trivial-touch.yaml,
so taking bare "himax,hx83102j" here will cause a conflict in schema
checks.

Should we use a separate compatible for the SPI HID variant, similar to
"goodix,gt7986u-spifw" vs "goodix,gt7986u"?

https://lore.kernel.org/r/20241018020815.3098263-2-charles.goodix@gmail.com

Maybe "himax,hx83102j-spifw" or "himax,hx83102j-hid", depending on what
the DT maintainers prefer.

Thanks.

-- 
Dmitry
