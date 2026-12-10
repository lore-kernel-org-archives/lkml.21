Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883173;
	b=q1H/Ldtmi1K7q6PI+4XKeU7tua5NHo//B1UdrgywYoUqfAg4mabaow1CAg588OGoOslQ
	 DYUl3d86sNFVY/vUOAwoaIrRsgHnEO0XvaTRLswmFWB745Re8CeOTm+61apKlsyW53rWb
	 EkA13g0+j3N6nYrAjIHzscVEhRpLwOYSmPbLOjD/z1HMJ5T+eqBvTihtsrh6PYN57Lw2U
	 ZdTXKugyMGYU4Ws5KHyNKA4ctOoyXD9hoz2EvTJbh10GKVIJo3zurE3ozHIJd2M2J9oZy
	 WOe6sSlDr36U0PJimxqtDeuPq0RZP2Z2S+doB/kge3aOIaXJmQYpu/pKS91sNMh13jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IRtlGaipgRwcOwYt4/fJfDydOoeHjIvfi9G80ATAaWg=;
	b=oQRbA8YnqvxSNcvRS/mcsz6fsOzYcsJ7l71CzqlSWJsSica6QEsv8jgUCt4vXRtLTCjL
	 KZ3muihvQEd6PTZkmtAHiOP5Ri7m9TZ/tDcBzaJ6/GIIdrvfAKz/t7FUajUNVj5fjEwiN
	 7c53QldGkkfKFVxWr2g1J8d0XGD36d8xoBCPnk1+4+fsu2wMoZ0eV1E/GYm2wFQFiansB
	 7zSes/Pztcx2utR7uJ9dYFIiDOrCK8/pBxdGxeqsiCIN/0BuXLx61vVWGCUvK2/4XWkea
	 Nwc1iexVRV/tYWfkk0wYLABsgWhGuNd0pLDh+D9GQnDctcpktASRonr5l7tlJO+1++g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qMUeH+fL;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49833606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49833606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qMUeH+fL
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so1493228b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796883172; x=1797487972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IRtlGaipgRwcOwYt4/fJfDydOoeHjIvfi9G80ATAaWg=;
        b=qMUeH+fLKIGFq0RYvh6Gi9QsaBiQ3dSD1XkmDNJcXaCzFUawL7DreomO71wBrwS36A
         dHXfcRL0Ibt8RpfONbaGZt7zL5eq81dxIoHpXdqY+pikukHI6e5zbos4GtcBo5KigONB
         +pTrADFsVMqdKBbTdUBkV9gsbBlPOMBexERbGDfi2rEYQ/L7GT4iw99dFop1CgDENOfF
         rd/0gwwseSKLbXqbcmC/kibCF8is1MECvI4BQhmSdG2N1oQzcpbRTnt0drXkh/i6Pnpv
         RXuMp/dW2k794NVRk5nQzUkzzVYqOjcBsiaPbGKOl+9WQPcXOr1zWEVFTMANFkv4q3Es
         SvlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796883172; x=1797487972;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IRtlGaipgRwcOwYt4/fJfDydOoeHjIvfi9G80ATAaWg=;
        b=mJlTziI3F+Yfo8yi2LL6HJqeKgqEf7iUDk2uE7U2py+TFlc+/kGfdVhF1HXd4MbeVP
         b/A0j88esa3X69LZWf8eub4Eu9diIfZ+JoJsN9Flh2z69qHj7wwBikIT1NXpt/K9bI4O
         LGeUVoBusfUHs/XxmnPqmoQAfNyL0pUil4MjJFkj6lHZ5JQRs73R1g9AJUFK/CPn8Qv+
         Kg2E1BD38uDg1p3MbV1as5oU3pP+ZwTJEXSFLGsTUrGQzKvERirTiSYq9EZ35T2RM6Y6
         Vaw2jn55WqU3fHkN3S88DmN5qHZ3KzCn2ltmqYYdSEt77uMlLxORv2CezvW/ICIQrW5X
         q2fA==
X-Forwarded-Encrypted: i=1; AL+hErG3JOKr0RMICGBem/3I+jLyomAY9Ocn8D5lUJBoZ15CtbUYjvenOFNDDQNycDfEipzyjmOgXIYtbjDRaxM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVjN210GHVyfwNlVFuSrXoxVPJNUr28EPmcrm4+a7KOwwQwN4Z
	W3tEk47s7I2F39yDjznTpR4E5E0cSc1p41w4uAJKDHU4W9e1FY1JYr33
X-Gm-Gg: AZFdTZdmqrNMyvkUFVcN93eMjNbhkV7wchLUgqaHyUHQBOTKwOFYOYqCmqskPAdSL4s
	/PO9nPeCzAxnjtQcqN4mvVX+MeGPE/wBAa/L2IgmZICzj1c1QD5hPfIVsK0C0zXrMne2mkwVP8K
	Ac2SZOIjcy0dCh9GZfMpd2/614E7V4exghdss8JSAKqkBShx/X6EKpSotW8n1+7RYH9wU/ytY00
	0vRZxUtgfR0Q/NP+zbaThZ2J90/HxRrWqmfxWXBsJaNDJxgL1mj2sCufbAo/TYhrOfFcFltqA/z
	z3QtjHU83ffXIrD2Y7nv6YBO2oZc8AkElwd0VKfco4DPzPECJJq6Tnp1MKvoXT4FxoPaB4OToCl
	O5Xz2tBj4brt/annv2Tf391F65vaH4Mah3KxVlNEyXuTV8FUAJ6uLmXVQgCiKaR58bfWNPuzBVO
	MMs9eGRqzDl2ynf7pK+7iE5xipIvDsFlHRhzrsG1KbOY9gsgmVdXvFTsYudr14tfmvJ9RBwUAC+
	9gCW2rr0gAGU5Htul8q1rA4nA7fI8pcHVC8Uh0CO+q3xX34ygGheuCCe+QSX2I9FpEyqOtA/+I+
	uMc6yw1fb7I0S4Ee3r/PytHrEyCH3KgMVDe/Zp3jJ7n36nKAxBhq0j5LqjdtkgRVZJtMX9FfMMp
	2T0oWzEfxzA==
X-Received: by 2002:a05:6a00:1494:b0:8e4:6372:e22c with SMTP id d2e1a72fcca58-8e4fdb4c34emr5596668b3a.38.1796883172515;
        Wed, 09 Dec 2026 22:12:52 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e63e9cb7ecsm1331066b3a.57.2026.12.09.22.12.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:12:51 -0800 (PST)
Message-ID: <e75c8dbf-3742-4708-8665-2189d0bc5b77@gmail.com>
Date: Thu, 10 Dec 2026 14:12:47 +0800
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
Subject: Re: [PATCH 1/3] spi: ma35d1-qspi: Drop a pure software limitation
To: Miquel Raynal <miquel.raynal@bootlin.com>,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Mark Brown <broonie@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
 <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-1-e5066ad2efe3@bootlin.com>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-1-e5066ad2efe3@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On Wed, Nov 18, 2026, Miquel Raynal wrote:
> Link: https://apc01.safelinks.protection.outlook.com/?url=https%3A%2F%2Flore.kernel.org%2Flinux-mtd%2F20261030144108.2211604-1-miquel.raynal%40bootlin.com%2FT%2F%23u&data=05%7C02%7Cychuang3%40nuvoton.com%7C4856747dbc1d47e1ecf408df457b9152%7Ca3f24931d4034b4a94f17d83ac638e07%7C0%7C0%7C639306069209928459%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=DjlE6a4YnrEtufhSuar9zul2T4hgmPs9S83mdMlDcPA%3D&reserved=0
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
>   drivers/spi/spi-ma35d1-qspi.c | 13 -------------
>   1 file changed, 13 deletions(-)
>
>
Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>


Best regards,
Jacky Huang

