Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050046;
	b=iCriJkQuSHBAnRP/owbE4eUOyU0PMsdyzsEmg/En3K6jpJZUjeJ5ztzwfVGIbRzrRx4U
	 9LKGdE1hCFsJG+zr372t/ZqQa55t3BqGnPHHPwZuIktN0Hx16ODpwQf7YhPH0S1/+agIj
	 ZyZPRBB3PurGaLOck+SavfwYhIzVktIBZYFHnl+jRBXpPfe4vGKMtR86n5GKSrEXgNgP2
	 oz3w6pSnSKAjPevG0dOPFbcSEmbMoYQ6w1jnaVJnJAz9LFn9M3vEKLkCes4BT5uprI9Gb
	 s0nkke4fsTZg7GXr7yc1k90yOOdwsf2q+pTfVsowwYDfcgFKw2ijJ7j0z2UR1VZoZFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XAl1H+UcgV9yninv0R30uOPn4vJ/hcdJHd3Ow3fmMSg=;
	b=0NyVGQ0W2VP7vPsNtV2mX8HvmWqWKzGxl+kA4O2E5Nzc8W2cr5+QNLqHxSNhPcPzfoIR
	 RzQ0yGcZpthe5jOEVXpcGtQ+oNM0kKXTBoR3Yr2L12sqMSYlguzrHiVFp46KhROa7J8gI
	 H8godZjIsxTydZvydvVNyiSFvzxip8JIh6yliRymc31JeAA7724+XrtKhXaY4ry2U6B0Z
	 g8WRIUW9SWMkXBvaMeW6iMDY5uSWbY5rwDwqY0veY89euYs6NxlrI+9jbsHhCSFUzqVjM
	 DVhl1qXBBzuKJnRuoMzqZ/krIzftJbz/1K1xlD1Vo5T81j3TmwwcyrKbu/jM0WPezrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qriJSRUb;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A633606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A633606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qriJSRUb
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1887309c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798050045; x=1798654845; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XAl1H+UcgV9yninv0R30uOPn4vJ/hcdJHd3Ow3fmMSg=;
        b=qriJSRUbzCzISYH5wzdATnV07iN0ssK0GXN7hxhzVfGIZPEDwiUjUIyJgZ+6KSHuyG
         U9qPEBVvOIyQIu6HOUg3pGwaTXqsWIIR4VVxJfd/rCk98CkpJkWGJBFj5N3R1EPSez6k
         ntJuu/d7hlFI14F/BJ3Ppm5DCxGxEh4PR1LQ6zZvNSf7Li0kyX8FHIhvjHDC0ItrXJQv
         D1LhU2dlVnyRvh1C5i+H4lw73rDSg8KjUMdnN6aPPDfDUmx1gAAajrUymCuYtCVEvPHK
         +dnhaQXR1pWtP4eB0f+vpYRdINX1MvXjDdYxnij8PmN20MUwHUuBRmqM5tmdfnuGvV5C
         woxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798050045; x=1798654845;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XAl1H+UcgV9yninv0R30uOPn4vJ/hcdJHd3Ow3fmMSg=;
        b=BJyURCNG4WkIHsyZX+h9V90qiK0fBcMF9+6LtogbHWfe7QT7/x51D0gv7/mOE8KU0b
         RP6s4VC6usFbcLazNwIQ0yPCudsiOHZUAMJWt4MBn9sDvoeH90WzXw3Ez2q0uIuvJQ77
         QnEjf+L/JBRqzr8vqW6kinJj5t/vDEbgaFwXhaVbH/jh1IvbbvyqruJHudvtqGsDNcG1
         o5twmtaaIg4Tgbu+MH+4d986FV9vgxFqp33koMDPNwfB8WHDRC0HCGxk/cND0wvDzCcO
         Q6oNbCzO4sfqZLxS+zqLLgURW7kcrayY2VaDZVS51o+R1bvkGEJNXAhBAK/noKLbIZuM
         TRoQ==
X-Forwarded-Encrypted: i=1; AL+hErGcaYGUrGuE9G0sSVxFbiGL7olP4ood+taP8drLE2s6U1lvackijn9Zq5K6SuQV+WvjDJr6a/vArggQ68A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuGdogfXPQgr8AwkdqBv2Q1wSh2eTJeBEqwL6Ve3bc10Q8uire
	gMxOxZr1REmhyO42EmBVatINh3cJUHq7cS6MVC0VtH7r6v7ZahLZikUnG+KzIw==
X-Gm-Gg: AZFdTZfTw+B1mF+ybbxFwfp+Iam5He+WCISBRkcnqKtD2Eh1hWyBniqc+BoZGZovAH1
	598WRle6dR+OhEKv7ExeqUDERjcHUewDyZlyAjBkA0rkqGM+6Qvb0+6zwyVwsLY0rWzZXmVnt5f
	GSgOWMv6QKxVLYTQRrHWh4CDLD9a/zy1XK563ufuU6BpocSHwIFkhWRsVWCOIPH4v+3F9c1PKWT
	RoEoC267OrtaWtETXuHy78JYsxU0ehzs0ddMLk8L8oQWXply+YmGXV3DwJ/Sr1YjlWi4+QJa87d
	pDkxsR3phYwuHrj8+QkFdLiotSor4nc9yC9F9HAipOuUsLD3mqhAW1UvearQFnjY8FnasYlQ1d9
	ezKnK0WCJGUIOnpk4SosB9AkjQoQZyoLONs8cFkXEVRYaX4fGvGcKu41cLuAvSRBDY66lPbbkQk
	h4WJgKFtdVCDQa77LXLwTFMv4WMDBFasPa6sfrWgVfwoNESTUP7kKPStHy6uS/E8tD+rWwVn4X5
	H06JeCv9Q9P5DkP8IrFhYOd/m1k69Sks3SpWXmqcbCVYdUNmo8t4c+GUtscZuAQG6YSqIr3FceZ
	027PHv5W7m2GGSuZERuyPfnrfYA/lPV1dsi1qcZ2Gy9r4stCEAoUHFAKPrc2FzEs5i9/HrA3jys
	x7776Twic2y/Xf7Sz
X-Received: by 2002:a05:7023:e50:10b0:1c6:fb26:839e with SMTP id a92af1059eb24-1c9b62b83demr5260114c88.9.1798050045104;
        Wed, 23 Dec 2026 10:20:45 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:4f41:b0b6:750d:5ed9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm33407693c88.2.2026.12.23.10.20.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:20:44 -0800 (PST)
Date: Wed, 23 Dec 2026 10:20:42 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jeff LaBundy <jeff@labundy.com>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 5/5] Input: goodix_berlin_spi - validate SPI max
 transfer size
Message-ID: <aywQ9TMpqa-b0dZ7@google.com>
References: <20261223152259.2165114-1-lee@kernel.org>
 <20261223152259.2165114-6-lee@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223152259.2165114-6-lee@kernel.org>

On Wed, Dec 23, 2026 at 03:22:32PM +0000, Lee Jones wrote:
> goodix_berlin_spi_probe() subtracts the SPI read and write prefix
> lengths from spi_max_transfer_size() without checking that max_size
> exceeds both prefix lengths.  A controller reporting a small maximum
> transfer size causes an unsigned size_t underflow (or zero
> max_raw_read/write), bypassing regmap transfer chunking.
> 
> Return -EINVAL if max_size is not strictly greater than both the read
> and write prefix lengths.
> 
> Fixes: 3aa182bbc5b6 ("Input: goodix-berlin - add SPI support for Goodix Berlin Touchscreen IC")
> Closes: https://sashiko.dev/#/bug/linux-a8b8e506-08b4-44c4-bf67-3c8ef31c6da7
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied, thank you.

-- 
Dmitry
