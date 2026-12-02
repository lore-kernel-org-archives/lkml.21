Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207661;
	b=uywNaUs87AzUz3vwpKttMSMvy2/UQBlw5zwlFWQM7abLieCP+SvOI2cGfHUS3uXWk80P
	 ojiAIRxPWx46ZQ7ROfYP0XcG8sfIZrY4/EjIqMKNtkb7nN5OfVmXYv6PPG7grEvNicfT6
	 M0xSt0a7ve3r0rMI1MvI69WHSAxpA8LYE0Edpu+YRotFc8m+0Hnnf+1FRD9+mAWR1tPt3
	 cAiH23RYGfNqzMD3EMUjm4kVqwW7d2fm94wBGHOVapED9QnIUOHPxV7mCqVdI8rbMoc7C
	 sK232m8x5qJm3/c8aVMCkcM09fobvlolRjZTgY6iRmTfc05MC2iQ4rST8M+QLjLkD9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=V+1zRS5JZRkqfEZBSG6xC7kI6eerHdl0RvAKyXX8M40=;
	b=BM23PYy7iWCUjFQ/Jb3SEeAW5Nrj8MZe/YH7JuSOiR/eeyVYeZK8evuw9zRWms+5de4G
	 mQhCdlML9L+ZJsSAGORUFnVvxcmENSv1ohEp+EPR05dYYNpQDG8vnLfoKvhBk2P3ge+Iy
	 Q4l9k6sT0ZvWYMokzc3HZYYuGL9hwudXY7xMmpKq6v1gXqEeoKKfRKjy/SyFxyjakCjUP
	 o7orGJ7b5pCTZMGW9fWfnQkecQxjy1vuAs1TO4BPG1+Wg7n74r90ZEAqKFBNGK8IPjqoA
	 e8tEUltF0qAwIlFezfXQOoBKuQsknk/LcmreNOkKGbutE3+pWCIxYs4tjQYG8F8lR3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pvKyLYwB;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B46F606A330
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B46F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pvKyLYwB
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so11808864f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207660; x=1796812460; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V+1zRS5JZRkqfEZBSG6xC7kI6eerHdl0RvAKyXX8M40=;
        b=pvKyLYwBB0UKqjFElkvqFShLCYRuT77tTpN8N+gzNwWBeXt/MnFqeknrf7gKYqO+5V
         8KE1aNwSScI9l3BJ9fAbsBjQZBk0oWkUjCSTAENCFmk5d5LZxi1/gqZGxZZoVPr6Y1Bb
         OR/G/5cGC69UzC8GQL9GxBVXcw/7h04HjnPqPqPt9gkKR7vy82u/qmSzkbnbRrIbcs6Q
         OsxmNlDJ+mtH1EfNQwbzsL1WE4VF1zp0kcQuULdQJHtZrktfwFpMY6kiSk3RY0iF3e0S
         qMh7HT9tYetZ9+P/BfSVmX3TTDOWK1n73rwyAebU9Cg+3TiGsLFN5YKwEpAgtZFLOyzD
         ERqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207660; x=1796812460;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V+1zRS5JZRkqfEZBSG6xC7kI6eerHdl0RvAKyXX8M40=;
        b=mlSmu1F6ewXXyP+doug7aMFFHQhCRBAvCGCW5jaowUURia5aWuL29Cus9zrXMT3EgH
         2F0ju3OB3WKmq1BpqcRsKA+ZNx4cP4Oy+pKTHhhpOqMXJD63ya+p7p4EEYcmfWmmb0fz
         H1/ED5bIFok2jtHvDHEtT95XDxTcE72UMpmrr2yvYMz4l57DwAjsut5gO2FyWbvKRlEH
         RWUDML4RSubDae7rJv0L/DoNWOsVDfTjldcfUnQ0VA/cFBEY2PWw5s0/VSmCJy024yaO
         7F1mb+q36EiLLs61v1eVIg+BHbcOcSU86AgB4T5+0z+woRTH90f1RP8SqLT2AuORltG6
         7x9w==
X-Forwarded-Encrypted: i=1; AL+hErEYinmbpL1z0fm2ZTJvqT2sS/3GiGb0lTX3hEzzf90OPXXfzfhbIB5fOwXfF0J7Y85Cjg7V6hhvNS5zW1c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XGN/djG4IjqWuZeCWERIoC7Ot6BUMVVh2jRrYBbT6ZWfDWEBt
	61WE3tNUON1lyYD23dVujX6Rg2gyE0ScQh5OJZ0X9YdhnmjfssOw9OJTnVcmWid7o5Y=
X-Gm-Gg: AZFdTZcku+V/mG51EZpBpA98neHPii605cgfzdt//fQZULb02O9oGXxTKIRoCVOf7iZ
	onljyc2QpEsjEYN1FF9sjJ5CuAmKxR0YpbXGGW8ZduMKi1hOlujEBOHFYMr8yBmNzA5zYPBQ4Jd
	pCLJZV8oy5Aq/7599lh7wiGRoKOm3hUMGviw+H04GRw5yOHJTqnZAW88vkBPZwNUgZV9YvMUAEz
	AetVW0xm3ByfQXZE5sE379/t+l5WTSxTaU1BjzH9lnnwbWFoy9yE+3yE6zS35hDztFZH7rqqiZR
	Ie2ghlHWF9oNB9834OUlC9ecF8z5XuRHryECOYJcgrZYXgQDwU+x9OEW2HYO6n4E8+yxaCeiuY8
	qHaVq8+kzUjvzS72A1Y5DmHh2M+N2FILSfDUXit6Yv6VK2c7a3/Fc09CyyI0OJSKFDeKRTc1epd
	ahD0NDb0Hk3k8LsXSjBYiCZBUEQ3PnzbuspECN9iXby27234djF36Fk4H+R2zjDxr8i8Mm77cZW
	iuM3JUrSpRrl5WtrRp6myOMQW3+9wNTuHLaoVGlvtY+aJRetvFW8a+3TeYpzcoCvgyyTQlXnGr6
	n05OmnCS0bWVSk5Q7vWyxejCS7aKjcVeb+Djr1IUIin5bbWhUz0fXfLIh+2wgpiVwgyUOPuG1xK
	DqXxolfzvnLXkCB6KBPu7siCsO6X/FsVn0Ck5xN7U255LEMOP3Kn47u91+fI7Au9nqTBEOH8vYr
	GrzZWcLtremShfHuer307jxdm1UCfXfNEJ1xPmWUuAjB/+87JZkrcMgJ7T4Vsk3U7IhBujaDPLZ
	d7XYBFl625vRJg=
X-Received: by 2002:a5d:5d0e:0:b0:48d:f831:2681 with SMTP id ffacd0b85a97d-4abb7d465a9mr88769959f8f.38.1796207659789;
        Wed, 02 Dec 2026 02:34:19 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm75012151f8f.49.2026.12.02.02.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:19 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 00/12] wifi: cw1200: add XRadio XR819 support
Date: Tue, 02 Dec 2026 11:33:35 +0100
Message-ID: <20261202103335.2-reply-pablo@aheymans.xyz>
In-Reply-To: <20261201160713.20869-1-pmazzini@gmail.com>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
	<20261201160713.20869-1-pmazzini@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 04:07:13PM +0000, Pablo Mazzini wrote:
> > It is licensed MIT OR Apache-2.0 and builds the three files the driver
> > requests, xr819/boot_xr819.bin, xr819/fw_xr819.bin and
> > xr819/sdd_xr819.bin (this one is pure calibration data).
>
> These are the names the vendor firmware already has in Armbian and
> other distributions, so on those systems the driver loads the vendor
> firmware, which then asserts on the first WSM_SWITCH_CHANNEL_REQ.
> Could the open firmware use different names?

Good point — avoiding a collision with existing vendor firmware files on
Armbian and other distributions makes sense. I'll rename the open
firmware files to xr819/boot_xr819_open.bin, xr819/fw_xr819_open.bin,
and xr819/sdd_xr819_open.bin in v3 and in xradio-open-firmware.

Thanks,
Arthur
