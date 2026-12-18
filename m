Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594422;
	b=txvZ5Ft/0bDqn6xZHY8BWLSF6VIVqYfUi5O9wQY/DHlrBoEoGZoPdqciXtr7aGIc7m+g
	 wi3LCpqGQa4KuqrQ42i6ZJL5SFxg87HXESYSA/2wv25Gz9o2oolIIQwFVBQrwsv/2SqFQ
	 qUVLGFFcY9wAn7wT4wfCnFFCqUCbDuwMiy2hLT+MZghdYmA2MFtH73t9VCNO09hZn/MbY
	 NjEdZRdKHASSUB/9vX/BpoAXNxBh1dDusRO5dHH3RXbNgVtMSdXjh3yFX7zBxP56f/EvB
	 G0YMyRDRLhC1jfg4xyZETQyU9jcGzlNM7w9EymUxmGZJ33Nwqbcb4imu2OC2MqvrCwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594422;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=AMKFB/AnGgnUeyqRqO8JApyfowx92Ej7RMichwYfiGM=;
	b=qbz5JgZgfnKpIGR4NUwo9rmRTvHPJYYg4P2HCu2UWbj3E437P7VV8xImnCZS5y/MVzq5
	 JPkpirFAix07B5ehqxjeEyHL4FgcvbipgPL8iRxap2IStWbYnrhbnEESbmx2XyK2xNHjg
	 yJ5Lh7bLaF1i+iao8T8fjGT01oS1dK06dos6Dj2+zPToSOEk3zGbuXculIt0TBTyhcCHK
	 HluDSsWMeYa7qsqEPrKp3qzLh5glEzrgo++98Ay6siuFUK5NnfoFjTDTk5S+XwuTxcrtP
	 rmrrOhF8itPD3fN02fDhv0LrwrL70mrEaieFYVgeNR/krQnMBxawd1QH9OpJfkpvVpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Sz6JazOM;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC12606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC12606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Sz6JazOM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=AMKF
	B/AnGgnUeyqRqO8JApyfowx92Ej7RMichwYfiGM=; b=Sz6JazOMHB+zYPWdJ2Hi
	Hh08WvONLZTJldqmDttUAWP/naSulTTSOycJIgc/Z/HuEbbDtbJGRCcKgx5Onj83
	BaahHQVgwXH8g78znm7TiCdqto/WeI30TdOkzGYWtYZ1kttvIGSY8ohk7QQOyD84
	HnFJprdUYR3zha7RffeOG7oN2BeSZuw5FFXO+sKtTskGUb4QOe/Xb1jFdRyjy1mn
	TesN96sXwkzstUjFxMsGwMiLoyI9SfS7P2TH5FlUIwpUmKWHK3lBzMVBhRzSkZdC
	NDLOmLPj6zmCb66zUqbF3XkQEZQAsLsZGpp820T6VRaVH6zBw3YERG+mZ3yuCoOO
	lg==
Received: (qmail 287813 invoked from network); 18 Dec 2026 12:46:59 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 18 Dec 2026 12:46:59 +0100
X-UD-Smtp-Session: l3s3148p1@yx/QEOdigsAujnuQ
Date: Fri, 18 Dec 2026 12:46:59 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Luc Bertho <luc.bertho.kernel@gmail.com>
Cc: jdelvare@suse.com, andi.shyti@kernel.org, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i2c: i801: Add Dell Latitude E5510 to accelerometer
 allowlist
Message-ID: <ayUdM1lltr8CJVOQ@shikoro>
References: <20261107222911.36830-1-luc.bertho.kernel@gmail.com>
 <axswrTeuVHPLjFzF@shikoro>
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
In-Reply-To: <axswrTeuVHPLjFzF@shikoro>

On Fri, Dec 11, 2026 at 12:07:25AM +0100, Wolfram Sang wrote:
> On Sat, Nov 07, 2026 at 11:29:11PM +0100, Luc Bertho wrote:
> > Add the Dell Latitude E5510 to the i2c-i801 driver's allowlist for the
> > LIS3LV02D accelerometer. This model features the same accelerometer setup
> > as neighboring Latitude models, enabling proper sensor initialization and
> > functionality on kernels ranging from 5.15, 6.1 up to 6.12+.
> 
> Useful, but with 6.13 this code has moved to
> drivers/platform/x86/dell/dell-lis3lv02d.c. E5510 is still missing, so
> adding it there is still a valuable contribution. Do you want to send an
> updated patch?

But if you prefer, I can also create such a patch adding contribution to
you.

