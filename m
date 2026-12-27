Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798374901;
	b=TFS/Bnwzuyl3fEvXrWkCOl7YgdlWoUIzAGU4vbAgW2QDuzEPL6rnfWvaXMbIvAR/cFoz
	 grsX5T83dMbJoYKLL1KmB/xAIvMMwx95bzVMiixB5IZNH9GE1gDHcheeANsgS2b4Wu1m9
	 q5q+qrFxQsfBxmJmg9wn2NVkqZ8QaxZZgj4lVXSsBK66AwGKTy6eJemUPyC8UjfvKlnIz
	 kBOeObG0kJpDom4q5B0A7tRBCjTpzSPtuivmHWk0PpLp7/IaMYNPBHRlIjlza/ExVk6dC
	 mmW2h5eQVIjPFxP59yqIUZ2BoyzWezjRMH8HEbZupKkeqEcOrm5v6Cpwr2bWq+6dH8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/7g8ATsgmI82jCzU1nhafunOYjF2hWmxzN3NEsNIwDk=;
	b=V0otllL/Ev1LFKjL+FjsuhjhvHVEkw2tXnlW0yVKuoJdOFdB/3jQHsd/hxFpDPiI3TmF
	 L5lByX3lgD+NzHa2zoOJGlfZHEvRMrm9B1IsUDymv3UOV9gesyLRJ3h+1aS0UO39jzpXX
	 N7UYo//C0H9Q8xKJOA+hEyxPUmPRaW/1g8lrWFH16JOHTWMWqmGgRhceJt7EUDf+MlPfn
	 fvEIZpTeUHYs8izrI+0z3HT8UjMRfbCYV69oggR/fRF4ew0kKOTLuTVoVscQmvkKcy18+
	 uqYtbMXIOA6C4DdYXphCf9H2DHvYpS4uKFnGKasYVk5nHL8W4BJlLflEaJDLDWZIe6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VzHgef3y;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57BEC606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57BEC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VzHgef3y
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso35609705e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798374900; x=1798979700; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/7g8ATsgmI82jCzU1nhafunOYjF2hWmxzN3NEsNIwDk=;
        b=VzHgef3yvndbEL3bLtbC+kM8VWjrYr6VqOmQADUAkl0jCkT4D0x/3A2TY85pfVp1XU
         Mni2LrCDfo8FYN2oXmgDHnqVPLHTh6xExSMUvvt+bDM1bVcuZ4N+LEA2BLV7p/lmCaB5
         aLQoCspubNi4rT+Ri9YnpVgR7Ui/sIQDL4r7ZNd7n7pnoeR9gZ8QnUrTsbgwVq9yYQR5
         W/Xp1DwQO1jrLEAPoR7bfQOT99kuCXnPpNxKwAQtoAlzYKZiOtSlXlp/I42L4JRnw6BC
         5FVIoTS8zpzDGTvC2qn84Qasyzfsh8itkywg5o10BOKXgmcVS02mDizQQa8CHOTQ85wH
         4pUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798374900; x=1798979700;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7g8ATsgmI82jCzU1nhafunOYjF2hWmxzN3NEsNIwDk=;
        b=euJHgAjwIShhtgFV4BdOlnXVRZF47pHiYq8ybaA5aoVwa8n6szF+CqmJtdhXxKBYYi
         3mmTEYZwsTsjOnXw20UxHhXR1+43eyL8nbOBjSZ9nP1jALcB1NPlFwo+voiFkbbfPwFT
         KWmF9JIN2MsVM2KYYDNnOslXZsWqs44gDGl84ATHShDZXkiwxGbqd3PRiSgbVE1xMn2Y
         eRSSxx58T9PyKuBNVs+OTdl/KCfI2ulYnGR6BZ+OUujoOSKn92vvsBs/pM4pd/ClX5gP
         sclDzNOIKURrOMBUfNKcdzjA0LNEd5lu3dQOjMiUbvvO7geLqdEftY+etjCbXcipM21X
         L3QQ==
X-Forwarded-Encrypted: i=1; AL+hErEay1AbtxArE/sO/VfFZLy5/YYp/UVIikCDPCB90VUMBIOMtiT1A7PccB8bk3fOvHohaw3gdsnF7qOVO0s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHg5Z6SqeFYj43W6RISJXhJlsLuAUwOIdxC9rTljZtHiTSQpB/
	McjwNffbZeenf+64asR3s3PtMp4R57zJeW0M4PN9S46J9XMdAno8d5zn
X-Gm-Gg: AZFdTZflptwLgaGtAgZhfyUhJwwzS1gdl+aQO4fgmvB63F+O3lAgCZ8l+tYel7MfMaa
	JLs++UTuq5LUX0f5+Q5iNBYb5zravI0lPdmSURR28hdv03OljpN33CyHj5kUJyIpSGkcrBwDK3s
	pdbJXJywHwa8X5nMacm2ak0KcT5Y+HyKm1CSS9WsnFrbtCAhh3250MPgJ9+qr0zYo+nKJ7rGfEa
	Jl1aa2H0aVos6G6B1MOX8ArsxOozZTGpAbyOFQnerOfOcLd/so8X4NxdqhscV02Uopsy0yTK3dd
	UT8di6oXSFjZBb9fM/5+F0d/Qg28Zw/0qXoQyzlTRcIHxNFLT7bUgkj1tCAPhpP62r/3anCQ3Bo
	LhotLtJNPkIRXYEGWx3R55jOWM/HEkh3UbFX0r0fCShPNXsmgx4uMCXfOSONiidCqluvjGNhtxe
	FhHwEJI+meWbhBZLaLe2EboCTzh8O4QxFt+bSj0iapHEClDmQgsp0157Iqnv2zdL3t2D+ch++/U
	lPYvB/YLO6m3d8BfRmOGlJZZQOiRaM0cYKta7wOF2BtXhO7iG9FP8HozCX6N9gIkYYTpej9pONW
	KNaHWXLoONUSyY6HOdvokYorSPK6UX2JCqKc1WXfr9A5V4z+v9bZ4zFXN2a3Fk/vWQuXzoUF3+t
	iaGag20caBJc=
X-Received: by 2002:a05:600c:a08b:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bdcf8d692bmr265554775e9.19.1798374899681;
        Sun, 27 Dec 2026 04:34:59 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm436098845e9.13.2026.12.27.04.34.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:34:59 -0800 (PST)
Date: Sun, 27 Dec 2026 12:34:58 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?= <linux@weissschuh.net>
Cc: Danish Khateeb <danishkhateeb03@gmail.com>, Willy Tarreau <w@1wt.eu>,
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] tools/nolibc: fix strtol() endptr when there are no
 digits
Message-ID: <20261227123458.616728e1@pumpkin>
In-Reply-To: <5351a421-0a06-473f-a97d-8466eccdeb15@message-id.t-8ch.de>
References: <20261224072826.255416-1-danishkhateeb03@gmail.com>
	<20261224110815.3d13a9fa@pumpkin>
	<20261224121351.2748-1-danishkhateeb03@gmail.com>
	<20261224150233.07b3d84d@pumpkin>
	<5351a421-0a06-473f-a97d-8466eccdeb15@message-id.t-8ch.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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
Content-Transfer-Encoding: quoted-printable

On Sun, 27 Dec 2026 12:51:59 +0100
Thomas Wei=C3=9Fschuh <linux@weissschuh.net> wrote:

> > That will also solve the problem of printf("...\n") being converted to =
puts(). =20
>=20
> Which problem specifically?

If that happens the code fails to link.
IIRC the solution was to define 'standalone' - but that removes
all the compile-time evaluation of the string functions.

David
