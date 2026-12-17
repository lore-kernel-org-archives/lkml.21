Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495333;
	b=jXUhIIpoc54ZSRsGqdEHt03uJWEpr4Tb+BFyWCQWZLmDqo/gYnra3EpUVyyWaz4EIXGk
	 kjVyUWQu55unFNaIwgEj6W0ty2RLDm30od8H6sxn3Ti5ObnOtdh54LfAjEVrZjws9PG57
	 fpiilYILYAGb8vqwtwY6g03KCQGZtqgeaEgBn64lsC0cy+UEgmyfWv+yNDf/iMRz1lrIb
	 H9gDuDNYq3UHHlR1TjWUpgMiXK2ClIcqkmSJLUeQ0P6AmMNVt6Yg8NZf+HCD2XerZX5mG
	 3ZQmBFOOxitiCkNBuEfjXvOyRuzLihERal6U0A6ymki7pxr/pa07px0tkZhaJrxxA7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LCJAF93SS/Qbx3ZwDNtJlsVUmfLJnU1MWjSJDy5Lvww=;
	b=H9r/M07q63P4ud9Qe4/itgKXB0DoN/X1KcI683Oe/3GK6Fw3zwFAiqr9ZvgHMbPGkkIJ
	 phw2L72655ULrAwY9IplNw3nFWpJzRarrLPt3q47RWTnzI+27zTI8GAxDyeshtjrspcwU
	 LOesiU5G8Ut7CQWuyx2GJgdHoGoi6tEDbRIcC9bqCFe4S7M5Cmgya63SS7UKXDpiWwk8n
	 PGXC8AcDlOrmpOYapepQ/9zTd/s9OdcV/0zKel5xBmjOM493JiNfvzJHFQbEbKhHtGiTx
	 jRwkNJUxxelz0d4bwtJj//6C1bkBjQPb9eBzvoe6K5xVlObOe6rufJN0BG9pfdyLsfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TWzNtvOR;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB85606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DB85606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TWzNtvOR
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so270452a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495332; x=1798100132; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LCJAF93SS/Qbx3ZwDNtJlsVUmfLJnU1MWjSJDy5Lvww=;
        b=TWzNtvOR+AePGNkpmz2fCBSKxFmjTJG5tgwwkyZ0AOlCeX/sxwCmwX//Q+3yZnfgu3
         ECBOc264HF7SWPpEsOYAxYWfD+Sr5Vh/0tlJuUqQQxGeKDHCNn/mtRlYUkPNG7lYiwPX
         ajwhnwGf+GOxixi/oS8t1p1IEpV+yJp+2nEjCghQEIl5KzI9EVmXJAC8KS6obYcumILF
         lD1v4zZSE7yLTSP6abm+ATlKOb5LH8nMuKGCFO0Pww/COnTRibO08BWYNUSEihtec75c
         h/sg0/aufoonT6XHUuHKrzzeyIHnuUwdAWmsuU6ULyb/wWZC6Vkc6rSSwZ+x0mbtSPLk
         7lNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495332; x=1798100132;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LCJAF93SS/Qbx3ZwDNtJlsVUmfLJnU1MWjSJDy5Lvww=;
        b=iL498wDCcW/H/pBBCTtoHlZKPLCKEfE2Z4VdXU6R0aKFAisLZAb4tflLoVbwcP5KpN
         5SmeHJJBri7ugOG4y3zj4zheUEal7PceglXbVWYE9nHG5SeBQDfTuHZ1vyLr5cpAzTkX
         0CPm+I+MyZBQqFuFVROpKho9m+bLzt07iArILVf/sf/vE7lZDfn8mZ/XWuKXyDFZWyW6
         O8LhwuiwyVxL+dFr9D6mRJDCLLzztDW1Gms8IkilsPPRvNv/MJMKmVUUDgN6f/Qa/qD8
         7ZM/0rN+urHm43rPFFViNWsLzIU4pwwuGnG4U/RxivHXwTgUHegUDXOvicZtaKNWpI1+
         cu7A==
X-Forwarded-Encrypted: i=1; AL+hErH7POgTYXKw4BSn+eNE1mkWBLEfcRzkyd4YmFehBFPfQmS3Q5acsNA20NZCrpXwlrvn8Hsn0cG9yYEmzAE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3UhahKq+wpIzAB0pklr1F4UiVnE0MUOwZ1gH44F7pVm1NKtg/
	+/KAZSskWc6mCEjHpzGO3u/NXzv5S/S6Dkkt2valf0/1gqTVYNIkfdhWMBtzhptYyJo=
X-Gm-Gg: AZFdTZcVNAQJC4KRe8W84RwQRWe0GmQlli4kq4nSHAi47oR6eufA/k9hR5JHR1b9kDk
	cqypcBtbwzl/XBXRmeH6I95tDj5xfRsbtxAHyFkSaYd25uB930IkynvavUu+OCPPiwcjG32t7CB
	UHBV7d6JQoRZdALpVQG+5ZEsKlJ/oDc0J2rfXD1PvMORtYG/yMoMpZBHlUzI3QsKDrC2JHBraIT
	AeZ8QhAlzV677l6WkA2oXcYzGrj/mjQbkyJLsl6r22PquPk5jwVddsg/8ddoRrwU4gZ0z9n0Kcj
	wQIAcZwW0ldIPKWxGz5ECmD+jiJiDEJQks/CbWTCFWVfx0h7VmRr3P4ksBI9nYG7UsPp+0ExhLb
	4cgz7+3LqfySUsNByqrhiCH7J9Mxcwu8QNoW7731rb3Zb8iExdbZl5NyuHFXITkeFjPsFO/JzpS
	uoOx+CuiVjCmO0LX3vN4/CNts+u069TZKUWWpDGt45duC4gwbmuCWXreacNAO163QqDMbHjqNdS
	kdxzz/D8gPOcDJ6hJPNbGBKzL6+8mhWjDllgTHl91o2Ao3ZWSVE48k3pfwFBBjCTtHWeS9dRISo
	Fo8h9e+4f4Gt+NWNkfqrWJqvGtXEOsVwtiMbmOkra51D56Zfd1/4NTQooLDUuOxj48B8wSFb9nB
	ZUAhYbTWIssZ2SBrluI7BPLa7Wf/v/Y3Az/K1LhLGyNde6JGdkh3Ttf1q6QVr+spxqg==
X-Received: by 2002:a17:90a:58f:b0:3b9:4632:5772 with SMTP id 98e67ed59e1d1-3b96fe3ad33mr651026a91.16.1797495332319;
        Thu, 17 Dec 2026 00:15:32 -0800 (PST)
Received: from ?IPV6:2001:fb1:d9:ff42:b9fb:663b:514f:bfcf? ([2001:fb1:d9:ff42:b9fb:663b:514f:bfcf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm15257440a91.11.2026.12.17.00.15.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:15:31 -0800 (PST)
Message-ID: <d0a18e6a-f10a-442b-bf4f-fafd40d7e146@gmail.com>
Date: Thu, 17 Dec 2026 15:15:25 +0700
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
Subject: Re: [PATCH 0/4] crypto: sun8i-ce - add hmac(sha1) and hmac(sha256)
 support on H6/H616
To: Eric Biggers <ebiggers@kernel.org>
Cc: Corentin Labbe <clabbe.montjoie@gmail.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, linux-crypto@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
 <20261216195526.GD2008@quark>
Content-Language: en-US
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
In-Reply-To: <20261216195526.GD2008@quark>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 17/12/2569 BE 02:55, Eric Biggers wrote:
> On Wed, Dec 16, 2026 at 06:34:24PM +0700, Woradorn Laodhanadhaworn wrote:
>> This series enables hardware-accelerated hmac(sha1) and hmac(sha256) on
>> Allwinner H6/H616 in the sun8i-ce Crypto Engine driver.
> 
> Has this been tested with any specific kernel feature, with benchmark
> results showing that it actually improves performance over the existing
> optimized CPU-based code?  In almost every case this style of offload
> driver has actually turned out to be slower, sometimes by a lot.
> 
> Also note that SHA-1 is very outdated and rarely used anymore.
> 
> - Eric

Thank you for the review and feedback.

I ran tcrypt (mode=400, klen=20/64/80) on H618 to compare 
hmac-sha1-sun8i-ce against hmac-sha1-lib and 
hmac-sha256-sun8i-ce against hmac-sha256-lib,
and as you expected, the hardware offload driver is slower across all
tested sizes.

I also ran tcrypt (mode=400) to compare hashes offload driver that already 
exist on sun8i-ce against CPU-based lib, sha*-sun8i-ce against sha*-lib, 
and as expected, the offload driver can't outperform CPU-based.

Given that, I'm curious about the longer term direction. Are we actively
trying to phase out this style of offload driver when it can't outperform
CPU-based code, and how should contributors think about existing hardware
crypto engine like sun8i-ce going forward?

Regarding this series.
- I agree that SHA-1 is outdated, so I'm dropping patch 3.
- Since hmac-sha256-sun8i-ce is slower than hmac-sha256-lib, I will drop 
patch 3 as well.
- However, I would like to keep patch 1 and 2, enable hardware padding,
as free up an extra sg entry is still useful improvement for hash that 
already supported by the driver.

If that sound reasonable, I will rework on patch 1-2 stand on their own
and send v2.

Best regards,
Woradorn
