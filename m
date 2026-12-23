Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017076;
	b=1I5MaER0xMYxpSh3BZWY0KmbKeeyQDVPeyJTxgiI719xwLOg58oxuXIbXMD0dqkkBFn1
	 daR1bH+Wfjo0F2NzQad1GiXYZGAtvCmc/SMsd5s1+wwbe4YWDn6uMPrWZrp8v6SAjnm5x
	 AWS9kvY4E14SpFooAjhZMDXobWSjl7HZsDfTX4uL9/heydAq8DUjI34UC723KfUhnf/od
	 nRV+hjC55cD8mC9GcW/8g6SOxsyHcx+RZWcUYx4J4hJ4MYjCGPKtGIJFlx1yEgbPDqlJ5
	 OtxCJQrG5bX4iMcrGoWaqydWKrJivDKjJMuvnkK7MrvG+aunlx+82hqrsxaV/B5Nc1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=YV1wy0vLBbx+aHkiOb9nkaz3kRRXl/jt1peWTUAK1Os=;
	b=QMidsI8EKbGxKWvSWr5FLOVqb4Glno80TCWj8bWzMsRbq7j4QI3B9In3XdjuJ68a4YB/
	 vBSO26tab8bGC+OyQjILPNtXI3c60z65SeaAtggG3ryIamaBWsYWGiPKwD5Afph8I9RtI
	 mVn5Pm0bTeC/5JZVdR2pV0HR12+PviayJ5kGfPEadkj9NJ5556F9B0CevGuu2lcvmrIfz
	 t6gSzFg7mw7AuKIGJGvqMvGEuMLqUUgQnlrViKwmeGuPlVpxWf/XHsJ/j/nB+bJE5aCrV
	 +0VZao070PzKZOJpITtWFmAwsVSI1X5FxmJ11CaOInizSKzFDOFnCkAYO3vM+nxA5nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Ywopja/4";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC053606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC053606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ywopja/4
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so12727325e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798017074; x=1798621874; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YV1wy0vLBbx+aHkiOb9nkaz3kRRXl/jt1peWTUAK1Os=;
        b=Ywopja/4DNnEpEu7OjPeHKk7A3/H//Nr+Ws3Sx+3doq40cP+sfa5HznxmMLwMr6+Ia
         GbwZHWYhIVdOzV/NVANmp3Qca1qEX/a8A7q0YxvfI88LeP+mNWTkufcvF/kB2o5MLSG9
         omJnul9r8i9KRiav7ntP0IiC8rYC8RmT66p6aPK6jpA3p95k3n+DaMX9/Jef5K7qarGJ
         pJTrtWrSs/3/znDmaakjWYB9brBmch+NdzMrh0XcWatWJmntJzVfdp3v/Cqyolwj+He0
         v+OvH8zWCodI9C3Mlwyt9Kr8zBR/EpdikBVevTXlTva6hHPW3qYkRuip/duyPIe3Z3A7
         8t1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798017074; x=1798621874;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YV1wy0vLBbx+aHkiOb9nkaz3kRRXl/jt1peWTUAK1Os=;
        b=VT0O1BpCMIuvYEVOWh5BeAaihGmMP2NsX+g6FE7fCUOT+/c0gpY85vsslcmkKtDZ5u
         bwH+UetviJwwt8PPDFEfZGr9YnhYbhDXqTVsztKpPPi5Sre3dbVTdFpksJu1WUAv//dJ
         0JZ2FjmQFZFJkm4ZM9ap+oIgVQeXlwMxHD5+NE4o92csVPzA7AJX51FH6IB2BSehmoHR
         8tUdNzQZcGORIlLGERP+waB6sdkXEhF4Bnu85weqnVYd51MZz5sjALRtKQnbv2viIGBY
         vj6gi5PtWV29pY9jvQfQpUcI1O+a5HIxWkgL5G0MyC82AIjh9Ot1EpiWVz454nHdwceX
         IWPw==
X-Forwarded-Encrypted: i=1; AL+hErGwvYsIP7wMrUt97yWhuPmsXC4s6WP/eYSL4lKHwptKJBMWpAiyIXGsfSIcPUlRHopqasPTc04gdKadwsM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKYkIcJTmpF+5Slr36sXqpORiAz9QL/eRuh2gSzAqlkikqUVAd
	hPv7090cK2n0q9GB8ciHaL4zsFR/ryYhdrG11D/XA6niasq+Q89R1nXVFlKeTSmv5J4=
X-Gm-Gg: AZFdTZdNPYUBt10hCrxsfSPI0t6RSuDnDGQjOVj+nCOFAhlclD6izAZKU2XKq7ietRn
	74d6u0ue8IetEyqh5LeARMpp7SgFzH00mWuadhuRPinMO46vOll6lvpfD/tDcW2SHkKyjIBGce2
	Y5ApSD931ktN/BDQ1XulPTXawaVVgylVk87foFsmIQ5uva2Gd3bnYALBLxXfCpYwPOXJkJ8WHdl
	UDH65FYBCk9Opd96i58oWSde3yyDfTuDSaP/tUI3+Pja/vmPuOuTkvGBCkFs9fYR4qb74cyOlUq
	h73uoYuP1daVKvNn5DGxbjs3bQPTx6BUO7FWFMBrB9HUFB1tTRXTQj2yv93QeCYzNjNMF+xWH+g
	jaRMOpbOn7G3PtR/0PjnLratIcEKgJfvYkrOLsbz98iVtK/ee/jNRxqu095L9yKlwRgP8714r8+
	VS/Lw0JjRrn9h66tBw8O1qYNTJqTf5cWDIzRBR+7Xt6vo6OgHyLQfOEav+Nca+jAaERMEpvfARo
	Hr3N+pzpGC9hvVLF2wTIFebiclTuJK7mOnYgXJAKt2F9pkghLFEg5P2YMxJb9qfi5V2kcPuiGF6
	q4MXJ+D6ADWReHkY8ykbIGu9+U3j/eOO61zJXNnVe05ftHSg8qfTb/4=
X-Received: by 2002:a05:600c:46d0:b0:4bd:ceba:e606 with SMTP id 5b1f17b1804b1-4bdcf8d0975mr93901035e9.23.1798017074041;
        Wed, 23 Dec 2026 01:11:14 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm116187585e9.3.2026.12.23.01.11.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:11:12 -0800 (PST)
Message-ID: <97fdf54576e6a422e89432801766d0d763256fee.camel@linaro.org>
Subject: Re: [PATCH v2 00/18] iio: adc: add Samsung S2MPG10/S2MPG11 power
 meter
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Jonathan Cameron <jic23@kernel.org>, Andy Shevchenko <andy@kernel.org>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, 	mfd@lists.linux.dev,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Conor
 Dooley	 <conor.dooley@microchip.com>, Lee Jones <lee@kernel.org>, David
 Lechner	 <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?=
 <nuno.sa@analog.com>,  Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,  Peter Griffin
 <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, Alim
 Akhtar	 <alim.akhtar@samsung.com>
Date: Wed, 23 Dec 2026 09:11:59 +0000
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-17 at 22:34 +0000, Andr=C3=A9 Draszik wrote:
> The Samsung S2MPG10 and S2MPG11 PMICs, used on Google Pixel 6 (oriole)
> and Pixel 6 Pro (raven), contain an on-chip power meter. Each PMIC
> measures the power or current of up to eight of its buck converter and
> LDO outputs, and of three external rails sensed across shunt resistors,
> using a multiplexed 12-bit ADC, and accumulates the power samples.

Andy, Jonathan, thanks for taking the time to review this series and
valuable feedback.

I plan on going through your comments in the new year.

Thanks,
Andre'
