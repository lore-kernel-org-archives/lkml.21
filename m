Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798217586;
	b=EgQfkEdRWRx+qZZXlYOc+5zokGVKJA+tvNgGIATn5MbByBokiWRoMJEGH46IWKL7+fBB
	 bfuCMv9Gw6Ua+IVVCibthyYoN9xXwoav3RvV5So/HB7LqxzBbspREvZasSLxt4F2PyUMI
	 gWqOLnG1/m3Mr9zlHsfJ6RIO7e8J5aiLeeZuFrIDj56YURZw09AXSfuoSOubaZqVbfS+l
	 mEzkajyijLVlSavA4xzWwqjtaR9OdiLHtOaHBA51jLAnuGafgU+HBi5FK8n970hTu6P+D
	 ksvwPz0OjeQw+/A/q9bZz+NY0d0o+XFE+iijdP2J7hZRmXBNdoAxnpskE/W1uoseOfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2dEhZ1pNjV6YiATQA4h9IWpOs4RLRkKikuHIlUQddv4=;
	b=UdvpXh9oXBgsnLWsILGSCSBehAP8f9QyWmfTbjYRiM1O58nVwUgJjBxCmhIurVF3Zp+f
	 DywAbvJ6bky++6yXaVtBoZO+AJvHlJMnYHj4P70vUZqUSqI3Z6qJvQ9M1v30i7sBGj1XY
	 QAODb9FEyFHXMcnbFof2uhwbZN2ksQCLzAvawMQa65J5Fb3bz6nY+D3mRrFN7PUgGvb9O
	 UWZRxQiVXOUi8ZNMi/y/z5w0ObfSLskUMMeLI3fAzNADXeZrsTXUt8rQ95Yo7HSVEqVhK
	 +AZn6VadQaQ7XJc2cbyFRHWGaepZit9L19lr+0MAIFyzI78ct/w6SmgnNvDbjkLZtug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RM24vPzx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E63606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E63606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RM24vPzx
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce46f965939so115819a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:53:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798217585; cv=none;
        d=google.com; s=arc-20260327;
        b=pUO754xsiohuxyww+ddHSLI7UnXtL4panhihlB/KzCYaUr7N4My3/J7dP1T6CuCYDC
         P67OtZYxbEeh5BAtSil/6aLKV9yVgeF+mcvqdqLsTjC4HF6k3Qs3hc4v+KKQpr+P2Hpn
         fqG8wh3koBMGOOP03u5/cZLol0unbgtTiFCAg5IPXnfvIenyAfDe/DLALZ10pnS3ZHLQ
         ypBuxOkpfZ74iLL3NKINP+QizH7vmHG3Ms7NzdgJTUPjMIMeCVTk5eNHv5/nWT9vnS7f
         ybmJ2w6D/O/w2XLehGniqkxVF6WuBIRdTsYmjli1u4sHspJ4rDmbZPjDR/0B/iXq2UQa
         Uv6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2dEhZ1pNjV6YiATQA4h9IWpOs4RLRkKikuHIlUQddv4=;
        fh=DZVZU8mNvxGfqUs72h1Wlp3XLe/vSQLKCCYLyaxW9Rk=;
        b=HE9zncA8hjhmDifv/Wj4kwPUDHI+kuGf3Tb+/u2ElxCgQ3uONSReJZFEGuQDCfh35d
         WfblHhPql+xrtYWikOsp07MHeWQq0RAufh49DsHrHK/BGVvkIlVtyyZ6C3Qp29WpFBK5
         vcKSyVjEkis2WPlVFmG1tkpHsvTYGrawRk8D4N++Kjjfa+RsHSHwZxoLz4WOsvOEVz0u
         0j/3CvJ8t7z6CvDd1LMKJQePCgbvsxIbaV4ix0JJONmc0+haVAdn/RdtdOpcOh6C9dNs
         YL4Gh826P+dpMIzlukk4X5EXw6u9WaIuGyks4Pw3HHL+8y1alwZV/kFmOthS/wiIbvzG
         odQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798217585; x=1798822385; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2dEhZ1pNjV6YiATQA4h9IWpOs4RLRkKikuHIlUQddv4=;
        b=RM24vPzxyxt3xI/z+3zKfsc7eZaaE/5iazoLTelZS+daWRBa5HXaLVhUMqpE0UZhEm
         GK1Em9cGOgwX/kTyCBYNsPJVQaDPhrX9xGZjfqVVy3cN6DPE2gJ4d5uBgRdOfAsXBJHv
         gZsde5u6DAhg36K4eGKeusjgt3A73IKmlML8CSXvG0Y1HmD0Nvi0lVE36YorExwf0v/d
         RdCPJVVrAm5Aoz7gmwTK+553Sr2OGfjCmh2cl7aqtFsyEso+jhbNKlu8WtEWNcLg14WN
         mFubqJ8cVXAFYGoaGVKeAAfvbpBdKdExoHK51ILQ1XC7FSeaaw8juaFuxNUMtofIyKHx
         cGTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798217585; x=1798822385;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2dEhZ1pNjV6YiATQA4h9IWpOs4RLRkKikuHIlUQddv4=;
        b=Fmw4gGDwKapwmgGj1TKmfQnnWO0smVZCQwcaSrRGISY0hLlyMQxyXKpKoS+CkbLKmw
         43x7gqEFaJgCPgEFRoGTBCZnqKagjAjPWsiiu7RgkTNJ2V/NhpyeNKTEBVA90p/Ztj5N
         uVyEf0+r+a43nSe/AAh2Y7SxHhucMN6hC9HAfhCY2MWWAHvfjhp7aPjNDAfw0gxpjrGB
         260iVocUF59fhzeogZGpOEUtHXSnq8aCT2KUfuQ1QqAS8D+VSvd4LTuc3Ysg1msfY21L
         AKMydKv3VZPEry0lGCAP1MZuYcUslInLs7I4nNpJV3fmdMx8o9oHw2wAFhqg09Fk+9Pt
         nzWg==
X-Forwarded-Encrypted: i=1; AL+hErGTnXSo9200qcc/178ue9YGajopYHaMJ2SHxo81NX7NHGdu3k8td16ta0NAvHCl2P/Mef4ypzA6xM8heLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHg9/3AJkbrx/klDxPf+spG2ZGQeFqej4zhjT0p0aTmPvArNowR
	iKRcSsHknToyOPtLW6cAJVMugMvQbwLjmojpiHJemWVZIxIfw24xVNsOwa7vaySpGkcV8a/erha
	1pMb3nOZI0fHkywyv6On5u01HC3Br0jfS/mcHEw==
X-Gm-Gg: AZFdTZepULgPjFTwh1bK2UXNXxNI5rz5v/1iNnuCBHBjxVzZrQYD4zwqdSbhc8yfxAS
	vyTSxVy4w5ui+k1bC8wHt+4mSnFOdlkxYgEocgkWOpCOmg6SezhUWpWuT5TEWFYjWNeeF+snp5D
	6xndevChub6QIUd0agczO/YZfx0CKY7uEy/qF5dYiWJZd/xu2e+JDoZRyzyJyHU9fQDT3rxPd4r
	2soxaxj3Ihf8cAWKn5DE9+DuEh3NFWHemZf5cMHh/N8xmxXSULUmbrRZh1oOxCKxY9mzoUzyQGZ
	L4OgGyF3Z0DpHV5wSK9YgSnWFO40MgajdWtLLxoYY6OewPjzxARu0oHikdjCaEoIRw/hNLxHmF4
	td/a4QI26zKta6JZyXE7ekw4D4QVLdnmWjEZHiHSQ1GgVswNCVYEfYqL6rw==
X-Received: by 2002:a17:90b:44:b0:3b8:af5a:a9e5 with SMTP id
 98e67ed59e1d1-3bbbb22701amr9728541a91.10.1798217585405; Fri, 25 Dec 2026
 08:53:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261108-b4-sm5714-fuel-gauge-v1-0-c659b6c0884a@dxdmail.cc>
 <20261114194800.503418-1-korryasdlerto@gmail.com> <0704b88a-c805-4277-94e6-f3428c548f89@dxdmail.cc>
In-Reply-To: <0704b88a-c805-4277-94e6-f3428c548f89@dxdmail.cc>
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Fri, 25 Dec 2026 18:52:54 +0200
X-Gm-Features: Aa3M54rx5pzDT1w5yV6NIDz8TRfApz2jP2kLot9sI80tXlqBjsZ6B42dOM8Jqk4
Message-ID: <CAARotkcJLk+N689u9Bd9webFYCU8wWsrFLAGDD9Tb++e2QNS+Q@mail.gmail.com>
Subject: Re: [PATCH 0/2] power: supply: Add Silicon Mitus SM5714 fuel gauge
To: Nizat Mikayilli <nacht@dxdmail.cc>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Nizat,

Great to hear it is merged, thanks for the work.

I am busy with other things right now, so I cannot say when I will get
to the TEMP and VOLTAGE_OCV patches. If you want to add them yourself,
please go ahead.

I have charger and Type-C drivers running on the M52 in my own tree,
but they are not ready to post yet. I will Cc you if I send them.

Best regards,
Asdlerto

On Thu, Dec 24, 2026 at 8:28=E2=80=AFPM Nizat Mikayilli <nacht@dxdmail.cc> =
wrote:
>
> Hi Asdlerto,
>
> > If you're interested, I could send a follow-up on top of your series
> > that adds TEMP through io-channels, and VOLTAGE_OCV from the gauge,
> > once this is merged.
>
> Thanks for testing, and sorry for the late reply. Yes, please send it. Th=
e
> driver is in Linus's tree now. The Tab S9 has its battery thermistor on a=
n
> ADC channel too, so I can test it.
>
> Have you started on the charger and Type-C parts? I can test those as wel=
l.
>
> Best regards,
> Nizat
