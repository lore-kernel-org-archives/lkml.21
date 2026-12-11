Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027620;
	b=LiParldgg2mmexVSEqPA//R2Z5c7EX2EEXdEZ+tQqoXY6/29Jh78/imU+bbuDlHG+qw0
	 rn+O3zN4wjTvRSYj2vUInB8bEYO9QAFrrVUGDGw77iFaBllkBITj3G15Q/4GFNTgPYWEv
	 dKSt0Lqyj8CwZNmZblUUYjmefWC/qzayORYbBKCGDHuVXkzs3NMWIAlNDuo2p0APCVnIv
	 jkWXQtNzoPwp0BjUjflpaqALfqFQwW8b/YnGVviHTAmf7p3twkf7/KzmU9H7l1VQbczww
	 2qMQHKJn0biTT7Yt62vsOZl5f60cQDeucf/8VYRhqzrPZVig2tYj0BQZ4+wiPj4v6Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=JUHv1D9ATzQfVMkxyPBP3+lUln75dDu4qcmVEsRcwZ8=;
	b=Adgzr4cMDERaJQMxa42rLF6LIn0RUsnWjd4Bd9O619PV5PeI7RjtSKPgnzvcTB/mulTR
	 9HoQRg15ZcmhjcYkY54ghsOKZimycK7uHyIOz+F47PTpzmOKAe1rmkoidLjHElHs5At7F
	 7oQQNiq+uzazpJjUI/Bt+wAKJBfEU01dfK4TWo4KLQ1gQGP2mah5Fyqi3jhUTXtsrNuqs
	 KfKziX7cLdgcgq+k8c3aEsY8G7rAtN0cuGvTgb2uZHnc/jDZz8lLrJ+UM9SZOQ3gL3i+F
	 Xykd2hjwo9TOY0dUTirFhSsTedEox/d0c9/HayXrVtjWldhGWSLCp74XyADh9xc855g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rkQTKQsh;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 156EE606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 156EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rkQTKQsh
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b51389f58cso15004937b3.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:20:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797027619; x=1797632419; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JUHv1D9ATzQfVMkxyPBP3+lUln75dDu4qcmVEsRcwZ8=;
        b=rkQTKQshNtd58Tr0UYoW/T9BzuxYyGLNHdmkJOjmoReC4v1h49FPzHrMmi6477Jzta
         AEUlEixH4gY4GAy0b2DTxPQ8z1T6CHGn8GToI12TaG8a1uKHOfNJHEV+RT8ECe2Lcvq0
         xisPGeB20vOvonzT0Vo8t6UCMnKySwmvH8hMw/GJ3vxyDaQk/OJNUCBXVtOAGdTE0PSA
         cIjcdTJLkLgHABls6TtyCPt4bCGqHetlEy7qWzypAoVWx9GOpvprRIancFHcVvhCddHY
         SClKLFgz4ScyiCMug/fFiQS0fOZU+4jEgrScPNAy5BhABT9PZF2VHEa2pbgwC5e4viuV
         7j5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027619; x=1797632419;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JUHv1D9ATzQfVMkxyPBP3+lUln75dDu4qcmVEsRcwZ8=;
        b=VnOC/6lgrLdN0kH6AwpfYNbT9gki8ZpyZiabVClB2PK8MxRt6zmDcALA1qEUaN8jfM
         KuojlOG0iN8Ydcquee33AA/vTT9KHoqTZz0VUrTOIW/hZc4vmIK2f8GtxnTEhZHer/mj
         UFcfbrlYL9EV1P7lGW868P8crj5I3XBuxTs0osZLMI0kvu5+eG3ez1ORFt56co6dnAdt
         TP49y6vB8UxdTZtq6OWm/tZhOVVpUPYedE7g43TTDnYmhEGwXdOFZVhTaPEjyCqRShVX
         kVZGnv+TMlNxfkCR4EVD0HFmIkWDNyLo1gMjm901ad4AYG37VGvLZZdwRr2H4IhU9v5P
         ku3A==
X-Forwarded-Encrypted: i=1; AL+hErHlrx1kmuqL8a8bCRFTpiLpBObrSc5LQBo/wcqEb5RwvXJW6D6KxeVLY48GmmGNtnwujTS8BIid40UQBtE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9O1n27G/bkYB4xOnsL7cCzZDArs/mXd1gJSlbNUNN/KPuzK7R
	mfLk4fJ/BT3dtQbcoFEvpSnvpPI7iaxe3GzNdGvJvf9pasCoshM5/F4xxaPIm9JDRs8=
X-Gm-Gg: AZFdTZcCx+lMS+iPItUAcqOMOj1VQ967oPKVKaGl2UtU1eMmB5C5aTPsAffEqD0qhPE
	3URGuQrmEmFCROfGl42iwEx5tJSKum3P2xs/XBPBLftXPWZzFuXC/LzF1FhL4Sh4kwoYd1Wq6+C
	gA+CkaARfH8lnt4zy9ODpzWxj0a5AHl7JROxMTIXYj7lDUvZa35ZojEaDbl4vMwt8VB5t72Lqt+
	odir2JNaC2ZeWKu5wkbVirb8RuF68ojB6vkM3jzu/SZxMU116Kqx9xkCqSj/cWbsUT6bGAA1Zqy
	6AHXZ79WwpXJQFm5QuSrIrSUx07U4lph9foMZMn6ACZIO7jrnKcPeQNX/LFTwnOl5lNrrIjUi2z
	J+tK5NnQJyGbEeVO4t+7yPcvi4nga6BTrBWl0v0htU3yyMR1EP89zNOxK2E2kFqf9GyHD0wasC+
	d6Gm5bYH0ech0NEE1gdVMxBlw2y/bxANtZJHECbyljlgLTl6MB2TLW7+mFoiyGV+xcka7As0MMj
	TpRRbfH69bDZ+m7owdgZaPzzcwjPK28WVdgaJwM2rUX30GxaYQQMwtiHTj6B1p8gQeG4g3NGjab
	1tQ9x0fwi8Sd6CguUTbsJ6UkisnbVzTDqD8kx1eh5/mirbScMwHqj/huuU+KzwaHrkWiYIt6pY4
	33Rsm3lH0kYj2ssQF7+WS3UyT6qPzubIXcPyTauiTRJ5zL7w7pUpQOyfi4B/kqhNlEhYvM0eBTT
	PbhEW9nvts+2yvxYd3
X-Received: by 2002:a05:690c:dd4:b0:8b4:e2dc:3f11 with SMTP id 00721157ae682-8b75ead2132mr19685827b3.19.1797027619053;
        Fri, 11 Dec 2026 14:20:19 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:1d2d:7088:668:af4e? ([2600:1700:6476:1430:1d2d:7088:668:af4e])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75eb683bcsm15744787b3.7.2026.12.11.14.20.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:20:18 -0800 (PST)
Message-ID: <bffa4a4e70b859e9c1a28dad0d50c934c938508f.camel@dubeyko.com>
Subject: Re: [PATCH v6 01/11] iomap: add iomap_dio_end_io() helper
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Christoph Hellwig <hch@lst.de>
Cc: glaubitz@physik.fu-berlin.de, frank.li@vivo.com, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	vdubeyko@coreweave.com, brauner@kernel.org, linux-xfs@vger.kernel.org,
 "Darrick J. Wong" <djwong@kernel.org>
Date: Fri, 11 Dec 2026 14:20:16 -0800
In-Reply-To: <20261211081743.GA28433@lst.de>
References: <20261211010633.502503-1-slava@dubeyko.com>
	 <20261211010633.502503-2-slava@dubeyko.com> <20261211081743.GA28433@lst.de>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=mQINBGgaTLYBEADaJc/WqWTeunGetXyyGJ5Za7b23M/ozuDCWCp+yWUa2GqQKH40dxRIR
 zshgOmAue7t9RQJU9lxZ4ZHWbi1Hzz85+0omefEdAKFmxTO6+CYV0g/sapU0wPJws3sC2Pbda9/eJ
 ZcvScAX2n/PlhpTnzJKf3JkHh3nM1ACO3jzSe2/muSQJvqMLG2D71ccekr1RyUh8V+OZdrPtfkDam
 V6GOT6IvyE+d+55fzmo20nJKecvbyvdikWwZvjjCENsG9qOf3TcCJ9DDYwjyYe1To8b+mQM9nHcxp
 jUsUuH074BhISFwt99/htZdSgp4csiGeXr8f9BEotRB6+kjMBHaiJ6B7BIlDmlffyR4f3oR/5hxgy
 dvIxMocqyc03xVyM6tA4ZrshKkwDgZIFEKkx37ec22ZJczNwGywKQW2TGXUTZVbdooiG4tXbRBLxe
 ga/NTZ52ZdEkSxAUGw/l0y0InTtdDIWvfUT+WXtQcEPRBE6HHhoeFehLzWL/o7w5Hog+0hXhNjqte
 fzKpI2fWmYzoIb6ueNmE/8sP9fWXo6Av9m8B5hRvF/hVWfEysr/2LSqN+xjt9NEbg8WNRMLy/Y0MS
 p5fgf9pmGF78waFiBvgZIQNuQnHrM+0BmYOhR0JKoHjt7r5wLyNiKFc8b7xXndyCDYfniO3ljbr0j
 tXWRGxx4to6FwARAQABtCpWaWFjaGVzbGF2IER1YmV5a28gPFNsYXZhLkR1YmV5a29AaWJtLmNvbT
 6JAlQEEwEKAD4WIQRVwwtrZ87KC0La2wQ5XNnC34RAdQUCaBpd7AIbAQUJA8JnAAULCQgHAgYVCgk
 ICwIEFgIDAQIeAQIXgAAKCRA5XNnC34RAdYjFEACiWBEybMt1xjRbEgaZ3UP5i2bSwayDwYDvgWW5
 EbRP7JcqOcZ2vkJwrK3gsqC3FKpjOPh7ecE0I4vrabH1Qobe2N8B2Y396z24mGnkTBbb16Uz3PC93
 nFN1BA0wuOjlr1/oOTy5gBY563vybhnXPfSEUcXRd28jI7z8tRyzXh2tL8ZLdv1u4vQ8E0O7lVJ55
 p9yGxbwgb5vXU4T2irqRKLxRvU80rZIXoEM7zLf5r7RaRxgwjTKdu6rYMUOfoyEQQZTD4Xg9YE/X8
 pZzcbYFs4IlscyK6cXU0pjwr2ssjearOLLDJ7ygvfOiOuCZL+6zHRunLwq2JH/RmwuLVmWWSbgosZ
 D6c5+wu6DxV15y7zZaR3NFPOR5ErpCFUorKzBO1nA4dwOAbNym9OGkhRgLAyxwpea0V0ZlStfp0kf
 VaSZYo7PXd8Bbtyjali0niBjPpEVZdgtVUpBlPr97jBYZ+L5GF3hd6WJFbEYgj+5Af7CUjbX9DHwe
 GQ/tdXWRnJHRzorxzjOS3003ddRnPtQDDN3Z/XzdAZwQAs0RqqXrTeeJrLppFUbAP+HZTyOLVJcAA
 lVQROoq8PbM3ZKIaOygjj6Yw0emJi1D9OsN2UKjoe4W185vamFWX4Ba41jmCPrYJWAWHfAMjjkInI
 Pg7RLGs8FiwxfcpkILP0YbVWHiNAabQmVmlhY2hlc2xhdiBEdWJleWtvIDxzbGF2YUBkdWJleWtvL
 mNvbT6JAlcEEwEKAEECGwEFCQPCZwAFCwkIBwIGFQoJCAsCBBYCAwECHgECF4AWIQRVwwtrZ87KC0
 La2wQ5XNnC34RAdQUCaBpeTwIZAQAKCRA5XNnC34RAdew7D/48vw8dfTLcVjp4j6qUH9rOuXp5A2b
 jCEPeI0oOwRdqkyiGzUfUprHM48owvvye5u1mUZnKp8BWDDsjX4ddmhdloY0+6ecRAG73xlWMFKVK
 4P5XGnHU9A2JOtRhnOWQfPTgFhy69BSYyOeG3e5J+xPyUUBeHajbMVPKnD10NMCx8Ux1D2bv8OWbv
 3DvpUNx9D46UhBmkwIfrQWBkr0OGD2AXFfPqo08c3jcJMOAEc2vBI08Fij9o1gHwP2suFaG0X6jUN
 sy6KPOKg7TVMXtMzxNsKGyFxC1pG7lv+oaEBT6TJSVs/pm71ZrOezQANRzvBeXNUixWienTdAEG8a
 x4uOf3EF5WvYUhDiY8XBJyRv2ZnKJmBxZ3jPStadSuh3Bmo4mNgRVpFXrfb7h8oJC1l1WGdJa9aWi
 xUedku0/nH+nZMTqrtWYkXoLxaMswVM5S4f3pYKd7VlHxtlZiQ95RqQd5uWYcEN6xaSvAO3Cs4Co8
 D6etTHtKPcx1+d0x6BvkBvqNJ5yCiuzPPnKE6E0ss52KKvQt3injPyfe8ffofbW4s2nlEL1s0DoBv
 JslCebuQ6+Orb/Sl6zictIsv3XMq3jGFeZcDg2hXzngOC255+b0Z/To7jINTxYQot8jCOJQOLplxc
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-11 at 09:17 +0100, Christoph Hellwig wrote:
> As mentioned multiple times, I'd much prefer this to be called
> directly
> from the core dio code if no ->end_io handler is set for writes.

I am happy to follow your suggestion if you would like to share more
details with me. Could you please explain your vision more clear? :)

Thanks,
Slava.
