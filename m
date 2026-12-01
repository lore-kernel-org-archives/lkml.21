Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796146696;
	b=rJ0IAS4nM9rQI8wwJ3v7XlhByZIVKfdc7thuld4bq2cIvjP4D/3D/fwXevF2WEiA5z1B
	 dLtTHK6yqycZextQqe8HNYOBaXX4sR3cDOiJZ9bR+ZG2tMjEqjY/RZrCq7ZcNONTxFBA6
	 kGW5SbMvgWtiAb+4d2CF6gLqp7T2lonMX9oaeFF+IjO4ybFJ6tpZto+RN41JIiSFXUVFT
	 N0CPHosN6bTucxPNDJx08axL7Sg6Q7+P8VXGZGp+6FaENcghWnj7HybN9YrIGaTgq1FkK
	 bZUI2QVNeSE0frZK8lKFOW/K40kaN8MkfJyY+YBGLq+Hu6pdLXRWY5FN/8Ku6mJqJfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
	b=dDhw4r39rmCpr5vzzhu4I38haN0O3VVpChorUG4yrjc2kIDCYWwbZXGDp5cuaUSbg+so
	 NdFNW2pRKPh2z5+WLB9UKpx/1Pa4Oza/ggDs+E5dz7k9WgWgeJX1MOF2CDed48lqxHdBV
	 kE5nRdHv8MgGAY4iMP/qeXHpWfU+fBgIjtMxl0pXVAcCFSrtxMLDRcwfEMlyv8YIiotaU
	 uYEuW81NxQh0ZXs3+eLTKpNnwUrfLmg1uQbV1/bkczYrqja2Vnc6Ils1Xo1RWIEJiiiu0
	 E7Oj0/lkK9ng2AQV1WGbqRlkE5kDSvK6hU//kjDSZ8XgNOl4tTPWNS0+8MloIwzUTfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=em4lBWG2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0BF606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B0BF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=em4lBWG2
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ab1e5a01a1so8980061fa.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:38:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796146694; cv=none;
        d=google.com; s=arc-20260327;
        b=PptLYqwbkqhd2oSaE4QpCuHknTrRfQNPXYgK+mWtU8qEvHiCi1b5M216BYftuWBUwI
         Kqibqm7tjQ2LQkU7lNn1pDNqeGkwJ54O2qxki/iMXEycvy7YhVr61GqI3/critvjpaVI
         Ii1BDwIu2qP7+bFCiFMaWZvxnAu6ByNJGjJzQMxbKothGWHf+YkctdihrRZAbdaiorbc
         tui0IMk6nzpI2qxaB3u97DInHcrhlykSILYOIJ6FTJPh6q7z7I6c1djX9jqtkDC/BUez
         2J1YuUaMrV1Zb/268xT0jtPyAftrEx+tznYOmT+W2w5cQEvFyVlusiKuFdwz4wvJ/5z7
         gTag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
        fh=Rfy+DAzqCEEOgBE/L0yfXJf8S/KEIyJvNK1Pcdzc1w8=;
        b=oU8WzZ+0AH+wN8KxzsNciqP7GLXjpsiyXo6X37D+PI+/jMf3gv6HsSoiFe3yz6B/8W
         KtT2bJiJnxSHWgUvGtVndc6kKLsSwe8zmjQDbhmO0QHfzpAIUsE4c9Bg24JFQkyosEtG
         EKjmyp0qA7Q2+7GNvl0BWM+xL7uUMd41Wp6FeTx/s9Bl6jUQwKglTSA65wTD7uqOhcQ8
         NuRkOXa+eeoyEAwx3j37LMS5tQkpwvNDK7J9J99XCT8RBBO1EMgZQ2dzmUc6g00aPdJD
         XewcscGn4HvDNdqiRgZl/WdeuJht/yspasxxNH4mtFMcUip6OvspvfvaLCHVSbVtGb0F
         rlFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796146694; x=1796751494; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
        b=em4lBWG2l4gau4TmtMAk54jq5g0XAgGc4bBmfz2yFx0sse6SODXsEvjv9X/s1xp3/+
         7epS07DixrvbR+MYBQ2KG6dwsqxMQpnqgD/4BJoRK0R7ZvOsrs1FUdRZCQV4t0Lyz8Je
         f389F6e7Y20UxkZSVxPIi41ICgE4JwhwyB6+KvKxNcZmHtZiCIW3gZDga2R3YH96Nrat
         IAEp1zsSNQF/qU9V6CPUVFZQLuNMyrR/NJ/RC0nVwcFZT8XRP1a604D1UWALbLNZm20n
         ewuZbOAeEIrD/kVwHUltISYpjHcy/C0pT179hwqJncBZBS8IWbm9Eu+Np8c9lHlbTriM
         aAXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146694; x=1796751494;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
        b=XrDU0Rzyu3L6airYKgV2neHJ5xpah4tofKK4Oj62AuMqreyoHlcRVnWczeUMEVKijw
         1qMuzUJ1fH7vsF+ytPOQwf67tTYdFjm2FbIvI6GrPQlwWAH/3+/EqUESwDKk0I/4iFpM
         KELuAh6evJiVky7EsvqJFXtSJ5IdhyLSIkDrBX1N9DMBPbGGvK6/Xx2uQWSj17rze/2p
         qcHRKCgVdk0fOd7md3RQizDFhg6zEfuti+D/ZtPv/JXYpjvRUQ1rkGcMGG7dhPSkbzIN
         ixAeNNFaqc9apaF21kNJoKlpR16wsrNm5u7cPUZnNJ+5wlwBMAsE50ooDC93TBqel0Af
         3o7A==
X-Forwarded-Encrypted: i=1; AL+hErGMpTPnUVUnRHdu6KduwHW+DWdDvow+kEkqhlujUDd+weYMKUAj4BJI+G3/PuM313Q3+t35Oe3x5Tymf3k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1Eh/S2zBg/oBuSlQG7pyUprVKawW1VO08nWI9fNUA7vBDiJCJ
	ZPhOmiplggsFr7DbcsxaL3C+Ax6ejpIxxqxfkzne3uG4MmXEPtkE8zqoDFIUmefozDLwbZkigEQ
	xumHG+1pj9cQhUDGq+bsP+MUfkjOGCok=
X-Gm-Gg: AZFdTZfeS/rO+5pnRHmcpQQSleSw1JXdb1yww5wYmsFc6CST7SYom/+oQxi4R/auLp/
	dMii7L0hhhJ/wJo1zns5CVTog8UrYw9yYffjS46UhAz/s0Kt9jqiIjwlpDLu9GBea5BSxuV+4kc
	TfofMReLjxuo8V2UOVqh6NAU6TxfCr2hT4+XVSWU4ImWKNU8vWvU3Z0dQTMmGlafEWJpANctVM/
	6cvW5h08Nu9oTN3hW6h06eJtK3W0F+/G/bMIUwgKSO3RvC+tXaaiB3keUGppZD2TuCE1+VQXcKs
	dkml/UvSJQtwJcnwbuikEg65fT8ssUReKZBZsQiZrMVj7q1YkHikBDEzJ8wGlGBKmfNpigcHoIF
	StvLGBc+tUphehWDpzUFQjlT6V+Mb2m33zqhGRyZ6xfZpKAf3rit8E3Jd/ztDY5qhU+HRWMc=
X-Received: by 2002:a05:6512:23a4:b0:5bf:df58:d669 with SMTP id
 2adb3069b0e04-5c1bc69bf2cmr14058384e87.1.1796146693640; Tue, 01 Dec 2026
 09:38:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com> <KlrStotqSi2pajqlEaiobw@gmail.com>
In-Reply-To: <KlrStotqSi2pajqlEaiobw@gmail.com>
From: Arun Iyengar <aiyengar1990@gmail.com>
Date: Tue, 1 Dec 2026 09:38:02 -0800
X-Gm-Features: Aa3M54pRVZQFRxV8viczTa1KUlxHPFtyMAcfBlbD7pP4OysX3h42MBZ9E4giaZc
Message-ID: <CAEy9hNXVgYK6gWCzrK5eh-_SX8Q-UyHkVn7RLEncGqUszBzJAA@mail.gmail.com>
Subject: Re: [PATCH 0/5] media: staging: cedrus: bound and check the bit
 reader setup
To: =?UTF-8?Q?Jernej_=C5=A0krabec?= <jernej.skrabec@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>, Paul Kocialkowski <paulk@sys-base.io>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, 
	Hans Verkuil <hverkuil@kernel.org>, linux-media@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>, Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
	Dmitry Osipenko <dmitry.osipenko@collabora.com>, 
	Nicolas Dufresne <nicolas.dufresne@collabora.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jernej,

On Tue, Dec 1, 2026, Jernej =C5=A0krabec wrote:
> Which part of stop sending patch series you didn't understand?
>
> Nothing of this will land in v7.4.

I am looking through my e-mails (me, the actual person, not any LLM)
and I am not seeing any such message in my inbox. If I missed this or
I accidentally deleted this e-mail, my apologies - it was not
intentional.

If you would like this to be dropped, I can re-send later. There were
also a few other things I was working on vetting; if you'd prefer I
hold off on those too, no issues there.

Thank you,
Arun
