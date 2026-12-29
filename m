Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798539435;
	b=qOCssFdRgkHrMDIx3W2hgMC7lT9spVhZC9lFnRW333dixEFsJ/87VNR67fXesEByEnHz
	 x46JeRQ5RyvFempbwLYFjQ5fF1uaaa5aSVajZdU6jkhxIJwVvY2baqPCjvqCswyhWI6qe
	 NOg0wQSwmRVgYs/wGJ8ciD1YHevVzglQbGbQXevk+SjjYXVYGjQE+BO2zAlvmjSpXa10M
	 T3dx4Y2hH38eDZXzNFB9mdxCs+SH2MToos1Nn7L7Y2alGHJpGPuTWi+x6AvaLbZ1rAAvh
	 /VFxPSN21ztKP402TvkHZZS0T2d1DX7lFxx1FNO9QKnnMD0EEkw2miDi/HABRjoDVbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=eRfAOSTXKMVBekO4kgz7pyHJCjXXGhOKD1S6LI7/7QQ=;
	b=ePmSmarfTP0565fGVXvacfWbbRNTJe0Bl6G0Qz3E1ohuSTFqpVzjAEohoWNC7cQdCB7/
	 xZyc+3OX2n2zHKhj7e/WdiwGRgIk78s47TkvJ2ThiUCQuZR/5oClJvjyzZLyhXNrpSqfH
	 My/0/htLdSz6WRDGJ+HrJcQN3JfXAO5b1fojJOoZn6694eWc41rbVI7Cc9a4kFt/0t8ys
	 Td1GZtII4HHyai8oSSd21fIYan3sBvCMUMPIZ1gQcSxMHQIa59DZfFz0woraVyrIozah3
	 014DSFOUUQSE2TgxdzkotosOZPhF96LEtqXqyIGglNGDUYbVUz2TVGZAj5LUlRka+5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hf1HVvIT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF95606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF95606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hf1HVvIT
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so3715602c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 02:17:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798539434; cv=none;
        d=google.com; s=arc-20260327;
        b=JjWog4QzzyEZkFnIfhRjKSL9E7i4m/3L/2rHFHrqVSmZCXZlXR/ktjF5+KKRu7JGoO
         HIatpcrUOSlODLR9p7z7cb2M8MwdqvnLd2n8ovVxGc4Tk2lI+bCV5dZcv9enJxDaynPJ
         kLwziWfVi3vrIKR0Itkw//++XAWiRUMTAuK/JOheKNYdf94wV8VKWecoU5To2qI0nPBR
         5HEvLJuKp8cJEjaiEPgWrEsxBU9MXVEsmKy3LIDP2BAJn9YLo2M513N0qpbF9cOPl+l8
         y2wmFCq1Kxbuf7J1KrCDgzIK0uGYe6F3qpxbqbgqUyVgOucv9wgCezU5ScxG/lsEx5eF
         rbxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=eRfAOSTXKMVBekO4kgz7pyHJCjXXGhOKD1S6LI7/7QQ=;
        fh=W9/lIF3bhFstpsS0ZQ7A7E9xuLosu+Ra6XlykM5gpHU=;
        b=FFUlx44HvsvBRJ7ZCRK2AQ1p7HuhAHfYlg83P8SN5SYZzjc536w/M2zzFvsoym4MUZ
         BKVVJDY2DiRgnsFwx80wmLPtg6PZc1NzS81SK+/B/nakmfLUfMBgb8tuwxGnCtaZ4Ed3
         3m/faexPs2uLZLRbgK1FO6JaSx2oU8b3Wj/QR9PrK6/IbFxJJq5ShqBKWU0Tu47JVPw9
         6XZMoJCYcYl969zXcM5YUoNrHX5DMX/iYG+ywZY09J3QmmPpmYOa3bIrd0/Th3WDtVLS
         i//eMjTWph2UjUDTI8DszLmHYBP37W2oLowvp8SOzOH9aiAt2E2ck0PxyZNcjTYJW9zg
         GoOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798539434; x=1799144234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:references:in-reply-to:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eRfAOSTXKMVBekO4kgz7pyHJCjXXGhOKD1S6LI7/7QQ=;
        b=Hf1HVvIToSyE0Sg2VwwmxQ2AOlWQ161kWKV5eowh9Ohz1MRw/XLnBHl1kkm6r3+vi+
         WWfHTt0s45OqOqpruBNwYQ1nOcvcnMgeIMbg/k5FZG9fKWbkl8LRU/XCRPqMWNFuDb/F
         NfV43z5/bQxNLmHfXXnYx6GQSBDQDwM6a9aTqAugv8pKEdSNwH7/REDOkDkGN1jzkAjI
         5XbCA60MZVrwMzwhNbzo8AseshTAQbw/qis7vatqLid0j3gOOKEO0u6qw8eGIu1B07yW
         uSV5PRfxjTTZa0GRjr81qWZMX+06nIqimxOHydhewmSpkj0tvObf+2yeuFAczs64Jxx5
         DJZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798539434; x=1799144234;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:references:in-reply-to:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eRfAOSTXKMVBekO4kgz7pyHJCjXXGhOKD1S6LI7/7QQ=;
        b=xIfxM4tGGn+5AhvYXHjQDucNxqWd9rx7KbzUKpIRp34MIKOzhksvP68tk+ALJeikwC
         I9WmWOEd6wC5YbDhxHZj5dSbZidRFzqu9EenWcm/i8DfP47DvG7baUvrhjlFRSwxpXIV
         i0uxyJBje07SRCrkz3oNhzvtlgBFHjpg2Ik/Ztq7qpoTQbkmK7wEdMju4/E2fsE7uhR3
         HBBWjl19S5vejIeea7LGwp3uiV/58rfMeVIrGACRTNVoW3mYjb8SoM+FTpmbIuPfxf43
         zjd9qnerIBWLIt6N3XdgJLLjnhnnjtJmBwVLgxK14CtZejIk9XDVmGnjv4+Gdoj8IvQd
         yJOg==
X-Forwarded-Encrypted: i=1; AL+hErF0RME5cqgROvNk72LU0VxySieXhxQpl7/k7jHOBCNxQ854N5yNxLHrSOymBpimRJlBp/cOI/bOPZDjrGQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNw9OPCZUqVES+qq0hukHBxxfhmSBSH+eKwyYOIO0NVyU9IkVC
	2q73pwKuGxDU43cb2/5ZnIf9v28A187y85qQqIHbD+XOFYFtwYw2EnAgwVxjVgwp1Fy4puHdYjM
	GGyREsQC5Q/Ux8qaJwiH6Bt94Vhvfh0w=
X-Gm-Gg: AZFdTZd/YDYpopXnBXFIXwFu0zeo8CtE6kbUKYZD9Mekkb60MJiiVEx9pMK5p8GWOna
	41JgbyzKzluYYnpJdKzCedLX2aLWhCKqVNj9+B5KpGG0RDUOJRwCWuMhmQxLiv6rhCWBn6LzYRW
	GO6RbBwAGhgfrIzVwzTvk2L/qjKGhvFUraT5KhWs7JYGpnUDUH/x/gBqDgEcU/Y0HN5XNa5RdxO
	0MpNXQctmHGlnHLD8XRtq6CUfLbdGl2C/1TqgTpVM0EKS1v18WgFo+a4zsl1gZG84f8iZ+y8VPu
	etiMgJI3r7UiB5iYeForKA9qsILRqQRe/9PPR3Iyyl0UR0LRmqu3WC76GGXg+JOaWJdn0hMLVE8
	VsHcu9e0RU9YJdjJ1nJpGiM4e+4q0AHeZTKHa+tCHM5qPy6+2aG5olDOutM96xOjwfxGsBm7KGL
	0zRKnbr2fBlTY4wCETFg==
X-Received: by 2002:a05:7300:5415:b0:38a:c0ac:7432 with SMTP id
 5a478bee46e88-38b278338b7mr31866983eec.19.1798539434342; Tue, 29 Dec 2026
 02:17:14 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 29 Dec 2026 02:17:13 -0800
In-Reply-To: <20261229-glorious-groundhog-of-triumph-21a248@quoll>
References: <20261228-b4-hi3516cv610-i2c-v1-0-73099003ab35@gmail.com> <20261229-glorious-groundhog-of-triumph-21a248@quoll>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: yf l <lyf98405@gmail.com>
Date: Tue, 29 Dec 2026 02:17:13 -0800
X-Gm-Features: Aa3M54qpqScJxg6jupGDTxnkOP3J9gmKxJ1u_xFFQFeoKibOmm7YKcB-xbpPxOM
Message-ID: <CAGB8mR_+gGNV=iiecHkUVTOJgoSK9p6rgeB3pp4xNSLgrEooJw@mail.gmail.com>
Subject: Re: [PATCH 0/2] i2c: Add HiSilicon Hi3516CV610 I2C controller support
To: Krzysztof Kozlowski <krzk@kernel.org>, Liu Yufei <lyf98405@gmail.com>, 
	Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 09:45:43AM +0100, Krzysztof Kozlowski wrote:
> On Mon, Dec 28, 2026 at 05:01:02PM +0800, Liu Yufei wrote:
> > Public TRM: https://gitcode.com/HiSpark/Hi3516CV610
>
> Where exactly? I went to above URL but see no TRM.

The TRM (SoC User Guide) is in that repository under:
https://gitcode.com/HiSpark/Hi3516CV610/tree/main/docs/zh-CN/overall-archit=
ecture

Specifically, the I2C controller is documented in "01-12 =E5=A4=96=E5=9B=B4=
=E8=AE=BE=E5=A4=87.md"
under "Hi3516CV610 =E8=B6=85=E9=AB=98=E6=B8=85=E6=99=BA=E6=85=A7=E8=A7=86=
=E8=A7=89 SoC =E7=94=A8=E6=88=B7=E6=8C=87=E5=8D=97/".

Note that it is only available in Chinese at the moment. I will update
the link in v2.
