Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082536;
	b=JN2f01sSirbQ4YqateNctJEeZ1kmHtcBn0PVxM1LHcWzdZASkun8OYa6BMXs62uryT6L
	 zClWdl/Ly/2um9d+3dqcfm/QOuTbmO7klZGHFX6s9haXYYvL6jATqBb3NgY4LgI4lWZ+f
	 nrWFDaWpWbrE7/R5iaR8RetkffnnCukwoblDOJ6FUFKntTCr/W9nlq4dLNjkKqD0BINKb
	 OT5ubXxRhNww7NRMF3MkaY+dr9wUFnr0y8geGGROq8ojRY7zCMg0n8poRo3h7M0Tdhitc
	 LnYbmHmwB55hM9W43QZ1ZWay7Bne77aRBy1AqWMCjxjtbdKMbiY5IvBRfWndYxqHryw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=lx6ucw21f09v6m+2BbDuPLfhGzZ+Y/eAsKSolJDVeTI=;
	b=tgUf0Ny/N+8DfDx6fLkhndC7yYqZPu+eqvUJRAgyHOc6o2mPA/Sh5u3TQ0epv7MgruN0
	 eOa1+YqbbDo8mTtYKXr8fffPqvI7BpAO26Ol2Gi8O8qgGS0d62eWGbnUPBtOJLWHZF3F5
	 kg3jCPZvlXKAF04q1X3pBRJf68rOeDBGgpm1jsU0AVar1yBj2SsizNfq/tsMO1sJmutfi
	 CFb/jWxVb0X8eRl/Lr6xaaGjEeozkbSvNYCe+QHwXj6JHX5NrwCYM6MZx58AyI4HP4Y3P
	 IdBdoup+HhmBPyiW6YFSckNPkBv8lPo8t9kXqhp2KceOXKaOJ9KXmVCzUEPB7BNmmLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMBXjzKb;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86AFE606A682
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86AFE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMBXjzKb
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38acbc73b74so2574124eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798082536; x=1798687336; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lx6ucw21f09v6m+2BbDuPLfhGzZ+Y/eAsKSolJDVeTI=;
        b=GMBXjzKbdgTBpep6ZjCA4oyyRj9t9ngGznatnM3/3qbPRZU8EdXFefQIMaXFnpFG+H
         kIAyKl8x/ZaGzMmZcegroQ4A1miG7DAo0UfmqjAmCYNgkSz8z6uHLX03iyDaC3Ug7vNT
         vEnp+HdohQvnYiVduq3gpdIROabhKGPTKOCDrO8Sy2VfeiswZiPkFxlAad+9di63WVr1
         epRQViA+M9xWH+WGw3TSNvyhh7WXQR98EUs226WHiKVddWLPrJGnC08RHqeWdvhU7QzX
         kIwerDUqGdeg80lFP0m7Rg7eliO8kyJNPbgrS4di68WzlrySNBwhEYEto8qHP3OjcraC
         7t0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798082536; x=1798687336;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lx6ucw21f09v6m+2BbDuPLfhGzZ+Y/eAsKSolJDVeTI=;
        b=xF8btRvictSOE97PKJhNc2s9UEunKAsBXWNbHRL2C+3isXRoyV/IsF/eVSp0eVSl7Z
         3US1jTyCIUX7T5Y+LmZfXnJXlIEwxyF81EtYNTQoW8BH9ji99US9694Hp9dA9rEJXsQl
         QTP2Dw5xqwTdCqKeaxmfEknV2aZ8nXrBvAczqX4BRXEtWXak8N6ZZ5aIhAjTAAte6xXr
         6QESM1q9D0N5M2+ps9q5mg9HrosZC+ueSgRhCk8D9FnPpkFGHzsyH1KIONYs/6p1UsnD
         3/bp0j3UOWO1qLTRr5qM2xGy0eLzVuGJ0sQlgC5/qqJWfCO/XaR1nsz9ys/joUbEbUl8
         ZiCg==
X-Forwarded-Encrypted: i=1; AL+hErGjyLweIASWYhouk59SShLzewMq4Mpiwq6yrEaxed8Jen+Wuv89Yox2+yIcNT8GZUa7+Wpc24XQpuTGxcE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwoNQjO64YMZJuFQ3/1+L2bjmmSF9rLqy2xnfGpa0Qvbd+O6TH
	x6b03GdvnJah0Z3HKpnusxUkB5R4rW0TpTtzXUd3G93YExmMeGsIwvah
X-Gm-Gg: AZFdTZcA2Zw9iE9QiPxmS9obGNpeM+wLguygUB4ZhId0wDrwSQsl+oK5Txm5TxQWYrl
	Q+k4BJieatYKu650jPO9dWPNBBiHVrNV2MsZG4Xob0qFYPldKEGOEtBZyvNIufqjw6dM+/yscg5
	d2Sm/dF/0lPUrSzhuKipbkUnJsiW8rhrf5plMVNVFZVyA4TSFQ4U1OVDIsmKUawj8vJRrG81uda
	44sa0ILGZHbtn4925q3db1FT0Khm/DXzZMTJvWjIW92m5Hutr7fGEZpDKjDQT03XGEqLmlXvLd4
	jGXER6jtrCYfFEuN33Mb8h3F6pYvrD5dD2ZG3i2LBGMrYioHrqfcZ/b3iQNgjqhht+OQakLIfwG
	4vHAx3ens5FiKEBQ8Tnrith7DwMEsTOGcLH/ECLYCQUJaS2+O9CA3XNIWwh4J641NKEGZaWW2eA
	lz7keR7bHcud9tQUIQDXVi4Bc3/sB19Vy46+QOXBfr1N9vsRpunrfJ17fam8LXBzSXtWMlT8Bb/
	x9zLOw2AtS5ufj9rjsojweHtADcnqJZZT4ZJ8qtvZKW/zG2jBKvg4xk59EzjKAy3j5/DOhqCLVu
	5OyrXojPaLj8wLaqD6M4b3jKBR84BfLN+OKURkXnsFFcDzprtw4glVjFtR2vzJVej6w5J9OHaiW
	A8jL6/Sbty0pi51b4ZSuYG3D34qs1+R98mpQpZ6yuYu22KQ==
X-Received: by 2002:a05:7301:2f85:b0:38a:9ce4:6c9 with SMTP id 5a478bee46e88-38b27905209mr12135254eec.8.1798082535537;
        Wed, 23 Dec 2026 19:22:15 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm816087eec.2.2026.12.23.19.22.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:22:15 -0800 (PST)
Message-ID: <6b2c8fe7.c3901ecc.1e4c40.5025@mx.google.com>
Date: Wed, 23 Dec 2026 19:22:15 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
 "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org,
 "Jason A . Donenfeld" <Jason@zx2c4.com>, Ard Biesheuvel <ardb@kernel.org>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: af_alg: reject partial skcipher requests without
 export state
In-Reply-To: <20261223215654.GA2007@quark>
References: <20261223170155.75778-1-zhuruofan.zrf@alibaba-inc.com>
 <sashiko-outbox-286459@kernel.org> <20261223215654.GA2007@quark>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Eric,

Thanks for the explanation. I'll drop the af_alg partial-state patch and wait=
 for your lskcipher and statesize/export/import cleanup; the incremental-oper=
ation check can then be limited to cbc, ctr, and ecb as you described.

Thanks,
Ruofan
