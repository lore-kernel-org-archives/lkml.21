Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414766;
	b=vq40Nbf+9ElNqD6OE3AWr2jdObLptH9xPOtwlllXsq4KQFh1HYQVVRwuqHKTTOqccPh0
	 xWEXAUvlJSOKMPLgJsx+59U17BB8eCoLMjdeXGnp7tQOKZ+UBGyWtdLKvLbXDxq+gwPR4
	 0FZk3wBHBuxMxT/xKRhEFXHspK0zLI9KJQyIwXwIGerB5k1y3mw/eSlekdWCl/zZZF2T8
	 PX0Sr0ZpTfQZjkx5xwfOOvQl/i7CrYVGh+4BosAjuZiBt7W+YJB8MYkw41WYJpETM+mT6
	 JUkDzzudxJSHrrvlPFeB6iB0TotflkoBiN8W6gkCKqoKhvEBdwLWMDLM8tKkx0OKj/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6X7CmMVUk76SLCxQ3i3TJjHmAVgJH0P8XdGjgow9RDc=;
	b=Qr8vbj1RuFwEweX82i6U1TWNo2X9G4BLgMkv1p9Vgf14qQwHd4wnaoXmmJUg8cdlXPP1
	 b/sy3VLowho9ERJ1fVymrfIiT5FGVNBL/qrZEb3eWkvyeya1wiKmicICFAQmmXbHsR+x/
	 LU0UXkC6gw1Z64lNoTk5Go/wxh+R5H7Xk7Iiue991CUh8Q7CdFnNDsPpkuLhAA3IWmPRt
	 bW1G7GJC7PfsAl13C3KYirItFn4hQF1BkM1bgmxzQlk+pCM2dlJ17pTCr032gFWsMAKmA
	 p6u2O80A1o9HozA3cBkg0szxr10xhEc+oNhaRPopJtTAGWlHKZHtqRsbgFY5aMTIK6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DDmNulrL;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C96AD606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C96AD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DDmNulrL
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-170135e43c7so2829823c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796414765; x=1797019565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6X7CmMVUk76SLCxQ3i3TJjHmAVgJH0P8XdGjgow9RDc=;
        b=DDmNulrLykcwpYKRVRjuSbArTDPh8v9WacTHBYIY88FEV/BBMtjWfby10ZyRcbNELM
         MZdoTurKx2qKOuvv7w72fgeYsPhpHFNQC4fN+yKfAqts63g5xJLKddizSY4WDS5EErFD
         txWIf26/lNd7vahDjU2qIAyf60XvT363SRZOpQHkvfjXkNS3lRQq3AfBJ1UdrOCz0q0s
         v7Vdwvp7MVg3+a1kXXUztp5dQRe49u7Hb3f8WTu7Y2tmMoyfwkjMpZgriGWa2C43LCqN
         kunTRK5ytpqizuCQ1G95PTU56IENZUwzzfHJfmp4sPSb5KiEIuTdo2O4a7hF7ex+v1Fb
         qfoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414765; x=1797019565;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6X7CmMVUk76SLCxQ3i3TJjHmAVgJH0P8XdGjgow9RDc=;
        b=FD4uT60NYYbbHTuBP4cvGYikIVZEOhD4ewu0wa1VlEbhS6ddSznG49qafsSlIDj5vA
         u6HZhV3lDN5Psz5dIUTR9AZ+LyGCfNz7sL+/HBAWNfg9xwkCp1VIl8Q/7R/X00ko2gQP
         eBL7KM8kAZYfkb0vGoJqp0KcptyWb7du4xzu0QZDuzHfEDELD8VH1X/8DPW/+dVrHOYt
         aKA7lo8sjnd17k9uSKJsR+C2yZTG/FEWpBToCU1vTvuCdfyTtbF+f+nYpgXWNl3g93mO
         MYH5/Z62XQklPHMfuNLbLZ5hOyPy62FIBjouHCeVA62sqHx9Vi6BLoz4fVe3DdCaKTLo
         jFEA==
X-Forwarded-Encrypted: i=1; AL+hErFZK9NkNO+4GJVLsEI7Fw2cj5OSW4/xOiI1lnV+sBoVp9+Vl0yU7bedxHzbAgdl68wcwst0D0brOJlnXmA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WbTx1DeSYD8+bnJdeetSp1PGAf+fX3J7O8meJvgbdiHcWUhDV
	cHwPn/pfKdBZMw7tUs0t9Kffx+zjmZU0e/JjgpT8S+0Wbt3HYlm9feCN1xMagsSKfDY=
X-Gm-Gg: AZFdTZdW8xVwabBh3HUcLfzPOjeRgrMfOLmlxCNdnpqFHrV7ZkMQUsbNkpdRW60iQpt
	OEFYVPNgqi3debipArQREQA9wRkdtl4z6tbFUPhDYNp8U+IWf1BIiwX5PL43vVfgu1RUT+Pq+2f
	n75Z2TeLbRxhY6rpRY97cXfMeMXvan7lMeOgllV/MB2iN8MYJuDNUKfFe5j8B2mj7Nu+pTVc0U6
	UKrJbJtgJLl0J+vY7meKHCSo6/1V9MrvZtVApn1VcQxHNihh5WtrMUpR8H6pTnc9Lq79BGFWBxm
	ZPnKdZm1Cnp1999OMfQuLcMryd9Z++HcDnxvio8wP3MSAoNOYfrUb2V5OwjH8pxz0gZDGBTOwbr
	VuvtbIvIYv+1W3RlSI9Umpx49KoWjMtwVpmPzx/B76OqwOQzdXl2dE/v4NeSHEEOREz0f8tIeP+
	isfE44As2YMOld8G5QaKvtbrAGJnbMLSFeawGfxQHY1p686DNfItvGPkLz1T1kgTUo+dQflxDQW
	UN/QwWJ9enNwGaFrskMYL+vmWf3klUFoB4GHmiRG8mwGqb59YZDQiUDcB3y5wDjw2Q81/KT1be1
	+lNX4M1stoVNdZefocJzbihXKbSeW/SAyaVeJHizVnKmyUNc4QmIax8D02d+h3kcXnFZcGyi3Au
	bkWgeJyzgOfxvvF/CLd16wXWUOdKi1FdU6UASgBG0rGI8LLg=
X-Received: by 2002:a05:7022:1715:b0:1b5:b252:cd68 with SMTP id a92af1059eb24-1b5d70e2b77mr2754832c88.15.1796414764676;
        Fri, 04 Dec 2026 12:06:04 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm10311399c88.8.2026.12.04.12.06.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 12:06:03 -0800 (PST)
Message-ID: <9ec17dcb-9a7e-451e-9937-e016948c5f35@kernel.dk>
Date: Fri, 4 Dec 2026 13:06:02 -0700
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
Subject: Re: [PATCH RFC] block: rnull: use range locks for uncached storage
To: peder.bergan@gmail.com, Andreas Hindborg <a.hindborg@kernel.org>,
 linux-block@vger.kernel.org
Cc: Boqun Feng <boqun@kernel.org>, Benno Lossin <lossin@kernel.org>,
 Gary Guo <gary@garyguo.net>, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261204-rfc-rnull-range-lock-posted-v2-v1-1-05d1181eea5c@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261204-rfc-rnull-range-lock-posted-v2-v1-1-05d1181eea5c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

https://lore.kernel.org/linux-block/0987f045-f31c-4866-b044-8305c7fbbe74@kernel.dk/

-- 
Jens Axboe

