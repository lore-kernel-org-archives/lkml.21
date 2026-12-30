Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624889;
	b=QlahEgMsgum1KTV/Z7P9ooa5E0E9pFzAHjAF59EFZcyFCISpaInCJIgfyvUHLsVZez3G
	 6uyKRPI6IqWpQBviGrRDenW9IILr+7yqzWwbIjiuW62Wmii4pag45D2skYpj7HuhwOrK6
	 cWRt/W7YLcAjpfLUJAkhZ6cDhqBBWW76K9PaYWj+CI2xnYCow4niiOTrqbsjY9g7TMj/Z
	 lwgL6y7atH1ben6KGSjuL/72Hi5oYhv9ZKmscaUYE0SDffdvovxLbMK+jJ+Rt2P8l1/9C
	 5b5dxum8noSgQS+sc05C8p7xyCZyx48yCB3dKf0sOR6FSwfl9pHDVIIPspg4VatB6mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624889;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aurpnZkr7hU6WfhcQ6YR4FtekMumULSZItT7lYGKG8E=;
	b=bZMLWB+h9wJXrHXhpKBJKBMKEFQsx/RNmybljZcR9CqAdpZra5ltjch6sLPhQ4L4D28B
	 WECoHfiO5LAqGoYtU8kVnajod7SPdyUYYWDKed7ReVlxjjt/EX2nmxg+wdybAJ36zjo8q
	 pJAlDVZFrK2uE/UpbYI+Y1ZaNZTVptZ0ezJNQIRidLrbw2oeHBd2QnSv8SdDxyiHPLgPj
	 d/xt3Hd121WloXK8wyp082Cy1iWJ/SE3gv4j0Q9+akXwg0yJKLpSs9rpnf813lR5CxhVT
	 VosHEI6MqwJCZKH8KizwnM0R731b1eQFqfyvl3CuxHHXhrlQg4HwzXpk4z3AYv7gauA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LkypJvsb;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aXOaEVu+;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C18606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C18606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LkypJvsb;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aXOaEVu+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798624887;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aurpnZkr7hU6WfhcQ6YR4FtekMumULSZItT7lYGKG8E=;
	b=LkypJvsbR+4b+EqWoE2FhxCg4Q1dDDsCqvrvqNu5CVFkLNTU3HklcQJgxgiuFbRPBtcjdz
	00Pn62T3dDNQSRp5nGxDVNe11nqYyburrILvHpHBcOjjhRy7UMCdxNuiwOBj1Axix6kINv
	gmkstzv8o7jgZ2vU9cY/UWSq48o4sq4=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-131-Ngo-4bccOjePfl6mMsIWew-1; Wed, 30 Dec 2026 10:01:25 +0000
X-MC-Unique: Ngo-4bccOjePfl6mMsIWew-1
X-Mimecast-MFC-AGG-ID: Ngo-4bccOjePfl6mMsIWew_1798624884
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a204f135ffso40502135e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798624884; x=1799229684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aurpnZkr7hU6WfhcQ6YR4FtekMumULSZItT7lYGKG8E=;
        b=aXOaEVu+Zw3YMQ9MUUuOXwF43Cfs26+aK8jtXBU8YSGy+uZHGmvlKpdRBxmx37hn73
         joSlmfDsOWgevhVNAJL1D5y0IOPtinVSA6kjRe5gXgKwJfzRmiTW8vP9nXTzYKF7DL/1
         TkkMsWI/yoggQuwa8ZpsSSiN5d/LA3gyvS5w6rzw1/xSz5j7r+5pM52CGgD9YUROUGtv
         hyL2tO1Eu1tyCVQulXmX12zcj5XO3Rk23LXHMY/cmT5+hYVqBIIXgdgNiZYaz5L6jWyq
         Va/F5uPuUikuJrZo60IUB3W6rvymJcDxcHU1SIQQqlUl7WzGdnt7vdTZMX1iqSkx8qP7
         Bvmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624884; x=1799229684;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aurpnZkr7hU6WfhcQ6YR4FtekMumULSZItT7lYGKG8E=;
        b=o9opIfKfxEJMdCNgc+VHjvDIyUSApDo6TptdCsV5FzVdp2Ee91jOT6mEmi4/wkDy6u
         VsFwAGOgQbWWW2thD0ULB9Vk2KyazJgDsVBcbdTwdA7M1w/lFk/JRTj1FGeM1Tg/ws/C
         smIAWmWJgkbbmIzFJD9nc0yvUBT8CHAcBLj/zqxY7regur5b3VZw9mZFnvgxdto55YqK
         SE/QGKL8XgHq0qPvO75oCHnaqiaaqzT+HQp/a4YhwfhUi4i6D7k3BCHk8dv5mOm1BBmh
         kS2Xt1RfYq48gSG8NsxJvl4tZQTmCVgJEAANPCOvl24L1m6V1nR9FAnfi06lvGm1r7Ab
         tYTA==
X-Forwarded-Encrypted: i=1; AL+hErFgXzY8mg0A4deDQmZKvZq9eIFLat/SSTGlklx+SEI5KmNPvXYa9LZbFe0yqcrV5xwdSnbkasIbtBNAf5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEayLXCbCk4f7CepC6zkLoNr+pkubklNJl26zsFD4T9e+rJy1ys
	HpArdNRAUZCtvymZSoxNzkwXvUql8EYzvm6fe20kAHElmJIABSdHR0k89cCgho+bGaCEEZ+iJAa
	EK4fE7+XtKdE0fGUj7BJ5NAjcwtOTuNrgi4V9moxsbJPxIKzLnBeVBKWeKijEcAgmsg==
X-Gm-Gg: AZFdTZfvLamJV/yKFb54F3SMHGJupW/IwP7yfDpCBw5IKzUDHyQucYxHMtIjXvhbr1H
	76+mMW+xcyxTb/88yR+4jJVYtIZrhMNjMEAjT03PJaHRNMqZJiwPMKxs/+5nSR6zHDVj9W57g4x
	KgCFGE+E9jVJrhI1x1bsfTfu4IO9L+MWrYP0YTAQKCxh+DqRN+akHW81R00vwTs1Ri7QuWmxJ+O
	qPzAEER2ITHqIubJIaQ7K9wPHxV+D5Ei8ZzYR6NmlAJniPgeiGaoRH+C1mFjvSSCIdAb0oLGscD
	zeuua0//WibuHJOokq3X0WIWTYYHP6j5703b+IJs9Tzq9Qt8M/ivHHtV8tJ4CHTK1aCJX8la08U
	7jCfJBIVSQWc/120NmbEgDkGVcpWe/8ZQHK2U1S8gdt23Zdn8gS2XYxHdDJ+XpSaPjTxRUOx5Op
	GkD2xWttsgMhUBF0Yo3ti7pG3utjGKrdxaAW043lzK4DlehImQdFDjVWJr0+iW53H+dnP3BWFNh
	QA9TlKJ2ZPoTGLqvgYMDlURjUn568PzbLTxCFqp79D6tUmembupUW9OXRPPXhlz9w==
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdcf85be6dmr405100145e9.4.1798624884514;
        Wed, 30 Dec 2026 02:01:24 -0800 (PST)
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdcf85be6dmr405099805e9.4.1798624884153;
        Wed, 30 Dec 2026 02:01:24 -0800 (PST)
Received: from [192.168.1.99] ([67.218.234.114])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm618246305e9.2.2026.12.30.02.01.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 02:01:23 -0800 (PST)
Message-ID: <096bc191-dbab-4085-93bd-80d9229db336@redhat.com>
Date: Wed, 30 Dec 2026 11:01:21 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/5] dt-bindings: phy: add spacemit,k3-usb3-phy binding
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Inochi Amaoto <inochiama@gmail.com>, Junzhong Pan
 <junzhong.pan@spacemit.com>, Chunyan Zhang
 <chunyan.zhang@linux.spacemit.com>, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-1-afedf9d632da@redhat.com>
 <20261229-curvy-fervent-quail-bded4a@quoll>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261229-curvy-fervent-quail-bded4a@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 29/12/26 10:19, Krzysztof Kozlowski wrote:
> On Mon, Dec 28, 2026 at 03:23:12PM +0100, Iker Pedrosa wrote:
>> +  ports:
>> +    $ref: /schemas/graph.yaml#/properties/ports
>> +    maxItems: 1
> 
> You cannot redefine core properties.
> 
>> +  pinctrl-0: true
>> +
>> +  pinctrl-names: true
> 
> Drop both, why do you need them here?

Ack, both points are addressed in my tree. I'll send v2 in the first
week of January.

-- 
Best regards,
Iker Pedrosa
