Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634284;
	b=YD4uYsi+5H63ErR2OUvwIopJV46VkFJfm2BT6HeTuSDwCq7OZUw7Pp7qQRz0Om7XP+f6
	 bk1cQnmR+e1xv+ACHl0VSEVc+pZIXPM/MJp97eQjnDXlpk/N3r2bNu8WYWEWj7dP/AJfD
	 vR5wBJycaz6LPBTfxOw8VkpN/X5pwZ0sv2xYTiOR+zTbJJbA1Ru8LFPPJiotB7x1mIMyP
	 yzC7J+Sq39gcJUqsxQTW1bcC7XJCpCul1SQYLmxgSt9NsiNUjIGXtaFmHPpEu1WrEqjpD
	 yEIAPIyh9Hwd/IleCRgm3j+yGnou0OMltcCN4Kq94E+9eXNoUxifjLOmDx0y+HOgGdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kMUU3OufZq2FmXOQcZh4MZ4X4r7UYZZUcSTgbfXA2MY=;
	b=4e9BMb0CtSUxAhbcqK0uPtIh17l5lAWCvslWncUlrcqvMQ2IODXvi3GX40aBe3nzhFGW
	 X/zi3HWyHDcsmbxGFyyB/hKzu0AZHPKHifLUzlOuGDRb0uiKTdhUmDmU80mBky3aQME9q
	 3OF1hRP9uI1dvCfBxjG2d3m4ifgKNkXCrAvGi7boCnJQf/mY3IjOhNUjfDCd1axNtGf8I
	 oSHqubmiuEtq73GD0ojz0C48bDyxfW5STIaouiIEL+m3FJrW5pwmG4i8yR4B9pqA8C/Mu
	 9P88Dq4sMT2RDCuYXcDSnyVBSsTv9pZw5EpKoaf02IPFRKrG24fbns3Dadond5yonng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vo3rTNgK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A264606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A264606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vo3rTNgK
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7db65148c9eso135562137.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:51:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797634283; cv=none;
        d=google.com; s=arc-20260327;
        b=GUUxtL1OhPicQmvTvqGVijy9GC+wVBZWB0mYjmPYa/TJiBDfZCgHIB3zbNVgdmy03+
         1gPNJVhb1wqUF11R9uaAQUb4TfIosHFfp/SDSEBrh6lPgDU9ScK3KofrqTp57BqZHOPU
         zJn6IQ5+JqRa28mUpMjyYsaT1NmfeLtL/1vnbZFEweDSW8Kj5TNaN/E41Dod4I+duroD
         nx0wn0z7eS5DEd+vV9RwPcSBZ+REUggxvrvhtpaukDSWtGiCeaDSYJHRnrd/x20j2V9B
         lM/lb+jv4jq5HDj8Uzq1grjTzYOEL+X2PanxAYIbNUpL/znOrO1/2CUrVctJvI/sLIgC
         5BRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=kMUU3OufZq2FmXOQcZh4MZ4X4r7UYZZUcSTgbfXA2MY=;
        fh=2eJ9ZcNF20mne5YhFB0Do4v5/GadLswUwOLVAqvgklk=;
        b=OWPyKXIHAgGGPWydJO8TYXWukXcMQoS9oHjZy86dgv/Uf3Ev9tshuqRZNbEXQfiYQk
         uWsQwHEBRUvcQvSVv5IzYnMeMIAB7wbQDFXShq6gu4Sc+20iD89TaDgm3jAHPESGi46S
         onDHDdnddN6W9z4D38fw/XfuiSEm+fLz+wBGuJCtOfZNsHz8QLUDy3/aL49oJ0THG4LY
         VAdbFBPNbq+jsAbkqtPGmLzmNc8aYbbj/gf7vIruiwM5h/M80YEiAOyHfbraE0Z9cPdo
         g8sQLkYgfoqCP+6unVXkYuZso3EJIiRWyJVv72zx8LBDsw0RKqsBJYdLgAz/T+e8yXob
         ZntA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797634283; x=1798239083; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kMUU3OufZq2FmXOQcZh4MZ4X4r7UYZZUcSTgbfXA2MY=;
        b=Vo3rTNgKw+XR+SrcfTRVk+0Mnf0ySSAxZuIM9SkpWnXs27tgvAoV8OfFL5/NRF4RuE
         EKFoDhcoM5hVPYbuzQfpEV2h40Hk4cmmrV9P1C4dIq7vRCZ99H6iVWZ4tMg2yi5TbW5v
         imzvdwMkAu4FDOUb9elkFckCHGVwe7jiEjqMAr8KIEiRIO0Zu6cABGmIoc5oW6odscI7
         QACCMSuDsv8vVlcPLkvAG5Sz6f2Hxpa3+BYWGx+jpgpohJS9C/VPG5zL5D3ybKje6lMT
         i7JZ8bWQn308PtJdsFSaklLJ93BbaDvqc4+K1zwBj7iFXFd6n1vVAhcd++K+2UaSBRWN
         hKbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797634283; x=1798239083;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kMUU3OufZq2FmXOQcZh4MZ4X4r7UYZZUcSTgbfXA2MY=;
        b=ng0yP8nqNqwqoCycKD9bW3r4ouIgF36WR8vPpNZcz9RZ2wpx7wIsZkb+wW4h1musUo
         Mid128ShukU2djCBMTPnA8PNEhrAFlzXH+k5bcjAE9Mw3m7qIFz2BdtMy4CmcoQ+d1n8
         ZpbW2ClrSYBaIJHMUtIuItEoqOqi55vNj2DYJH74ghYPbNBBQl4EI3aTLZbo80xuBDUE
         R/Vbtm8lyQEK0+XObAU+ebcXxKz4U+WLKHLzWvWx57YSu6W0A0NwJz/joGmAKfyjEZIM
         /EWQj9MofV0BJx8gigFoBi11+VyGLMCaWuxa+CpmxYL1EYqUFoaAlzaPZxS6rT3Ed+PZ
         By1A==
X-Forwarded-Encrypted: i=1; AL+hErE0agjC0JvmaO+pBnuzUinjnjCkjUq7weUO2dmWLNgJ18Zpv0GRqBG6IiuF/WeNK9fcoMJySososPp6qhM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc0LG/8aCMmND3LccdKwCOHl7XYGk6P/g0kV1qeE31TO6RRPKA
	YxRaLLVPkODBwCusqJ0m5W0EgCg/9k0A+NsBZAal/LkX4pJ/em7GhPGz/QiD8Z7TMJh/h8OQ8BH
	iINj8vWLzc+Oil+klo24DzGLwrI4PkRmvE2W2rFQ=
X-Gm-Gg: AZFdTZd5fb90R6a3zBFlCYnSI7mX78zksKiResa7pVJwLJIrx2a0SItvy0BH7UQV+Sq
	F7hFNQcEzYgYwdQgVNaOUBEt4lNMx5Nmb1eU5jOqAis1UW9BBDFiOP2V5tSCessjeHPVjZ3C1yB
	Cz08jfKBS0GjfdU3ueKEJjnQDKwE3UHLjP85FNY3ebgz9KF7WqSxUxH2NTfo5mUANTRbIcB0iPK
	0hLsgAYLkDVudHvMs1XwyfTOvMcuYn7FXg5gFwjXooVjKa44wDVKyd0XvYoUbXt3kt47n7LGV5w
	z23/o8L3n+9AYqVuBnvN7oL6eYrv8EgrQ2nWozea8LtDiczOYTcCtikk/GpBnSqTdkMK+ky7hC7
	jiHYBQvaUaR34sobhcYpiEDpwlmMk0WUJ4OQZzV/nx4saLsFaicXR/PrWeZ4nTgYD/R7nYbQwx7
	0+mYS8QZsoHiv3AoIcS0q+cdh5SLvC6GR1fAiHf0/lEtvx3krT3ImsAjcwRS8EHuE6Da6qKmbYX
	M5d+/E2ER5fIpkzSr9YI2ZqiyeHPw==
X-Received: by 2002:a05:6102:259b:10b0:7dd:89a7:160a with SMTP id
 ada2fe7eead31-7dd90338e08mr28442137.1.1797634283146; Fri, 18 Dec 2026
 14:51:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218193133.34932-1-ayushkumar2.0ds@gmail.com> <ayWo9Z3M_zi_3ghE@ashevche-desk.local>
In-Reply-To: <ayWo9Z3M_zi_3ghE@ashevche-desk.local>
From: AYUSH KUMAR <ayushkumar2.0ds@gmail.com>
Date: Sat, 19 Dec 2026 04:21:12 +0530
X-Gm-Features: Aa3M54q33vSx6UUe645VtUkqeBLvgb2jdEeeX6NdKK2aB0V97KfTfFixidiB6J8
Message-ID: <CANGTaSrZjKvmrJ=QW5KBid9yXH-D=+i2BTSsc2CLkFEGTyRJpw@mail.gmail.com>
Subject: Re: [PATCH v3] iio: adc: ti-ads1100: fix unbalanced regulator disable
 at unbind
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com, 
	andy@kernel.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 19, 2026 at 3:13 AM Andy Shevchenko wrote:
> > +     bool vdd_enabled;
>
> Can we use regulator_is_enabled() instead of this?

I don't think so. It tells whether the regulator itself is on, not
whether this driver still holds an enable on it. If vdd is shared with
another device, is always-on, or is the dummy regulator (as in the
warning in the commit message), it returns 1 after runtime suspend
too, so the second regulator_disable() would still run and warn.

I can add this to the commit message if you want a v4.

Thanks,
Ayush
