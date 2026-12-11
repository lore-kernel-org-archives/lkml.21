Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994985;
	b=R4UDJjbIAjO1mne1bqJqNxVWvfobCrU/p8O9tdWwNS/70YVu66pYsb2/8zMWLSy9RzbX
	 r6dj8dcLNZL9VhepEgPsUyxdv0nZaxB3YPkH0l9qtXLyam9LGRuuytxBDYklwmHiCfCGS
	 VCvAUbGt90fnURH80dIxF5+9uVcv5bmKhq09FwRoxgJLY56jnunyy+6mcUC3s4JbTRC/4
	 5m8sjwOZIZN7kQdGsVQRDTfYcaFp45ZorOUnvzYvhIGhYT0FwhdahgstNbIUhvT4uS2q4
	 Z9W+WNBj7irWXpnWFXbE3Mwl/vuHlfhbaqMF4KXa8M4zZBhU+49lJ/JdKYVoY8gQwGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rCctpLZr7iIZaBbnzjYLhE13sTsJQHPux42RmKjbTIQ=;
	b=VKQJFsSAyRJVU4LO0h3TiXWDrDz1HNNdf7nJAZHl3bjd6k0aU0vGMd3/bQCg3qKfJYB7
	 R2iMc4gwPgXPz7CUAffVO5Eu8OIJZIbBjVsfwoTDneTN3E4N/afy9AA1+cKnCx5MwGUxX
	 3DtTd3rcylaPMSgd4Ab28jMiwvmrmVnCbzINcuUz4FPPgrqhuEFMZLJUW9/7mgYvZjMhZ
	 2VwXq5nRH5DhOYtixLfobkWIlsyQPDGi5uvAHFmd/RRvoItuYRfGzCs64IDz6LpJrKo2y
	 Rukhsp089b5iyX85+DVW9E3aA6+seAonl/rYFOcxZV+896Yveir0E6K7oiUh3KRN9dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHYcmtmT;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FFC606A339
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15FFC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHYcmtmT
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso642545e87.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994983; x=1797599783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCctpLZr7iIZaBbnzjYLhE13sTsJQHPux42RmKjbTIQ=;
        b=HHYcmtmTgpEDukEIikdE+sUMpYzybsqMVwtClhrMYbVZ+f5LpPL1b7QHYaJb7prUUY
         F48gqgyWuB41qIEXnaGpa+ePuhH9i9QfwuVRQ64nTwAEV6hRe2WmBnB1XrqrIpWo212x
         +YwxAIGkVVT15gZPFVEsd5J0JxdOGcemZ8O+SF849jvtiavRMNJVk9ahk5QkK+UElQER
         CWTGEaKo68HhKiUA0K4Xj7L9E/xrSTdlzy1fR9OYCPrHRjrwxccRscEeS5VcQwqby0tY
         UNkNDeHXy8VHLm4cehn1OC6QoZlZ1iWY0rtpSz/Tw97hdSCeaAq/Jjr5Am6Mgr5NxTUO
         j8LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994983; x=1797599783;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rCctpLZr7iIZaBbnzjYLhE13sTsJQHPux42RmKjbTIQ=;
        b=yaw8hqdOx7iZB/mIvpGYjmPd1z5asuEajWK1VQ6XZPYqc394iGRXFhyQLfbYSTM93M
         vGYFyRb4z4H1ME3FNUwI9pbKkNRdFVUavCtqioBhqXLL+mPOSr6j4rw2IGSLMub8CnoO
         KJut2KY7RD7j5sMZHfstGIULCZ0ouU4eVMw2zEWTlU8LcpuFlh9DfyjDXvyCiBHV43ED
         YJRoej9NR1bMV1zAAfgBswfPvIoZUf02PWjW8ria2JcP/LdmkwQsDuKdhmnN2a8Kkpri
         y1KmuaYrFF7b0TzT5A6JrKp93lhbNTRHZdYiV7gM26IVJkXL+JpW2kW+0KqfRrngqKW6
         mjnQ==
X-Forwarded-Encrypted: i=1; AL+hErHGNe721/CAKRWEiUuo0vWL1WFTNlB1wzRq6QeY00HF3r+wgJp6wttH2IWeTAuxD0TXNhaGEvd54VKdPKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8x+0altu2x3zkBz0qo1vlsEs/U2lBWHAH4EQqJFGWX+8NOpiI
	uP3cN3TJzcavmS1CnQMEtNvHljk8cj/iJihL049bz/p9hHelMJ+caf6v
X-Gm-Gg: AZFdTZcGBcNN7CY/5voGoqnoOGtfX1rOgoHMaCAVjSPAnCkpWmyswYeK3ZvIjuBv42S
	R69Ph4l3qQcfFpMXRRdJr8LRbR8zUW3dE3W+hp2xQ6c0N73dnd3bh1P5xT/SLCfEj2RblIz9RWt
	K0CzmRPnVsrsZs6rxl3hJ6G6lyNYedige3BmEXoXJ/BhRkZS1z+NTqmECZstxVLfnT7riTcVdAm
	yaOUF0fXqXsp3viX3WroORO0t8hL6uggMuak0n9CXMJgcsqURg3Kmnp+yVexjapTUZfGHSYYw7b
	KVLPpR4oyYcxuniJFgJ/OmWiqotqKujvSklP2o+KQW4VSUQr1R9JX9vhfLqLcI0XX/aaYkPRnAH
	bWtecKRM2RJZR+0mAIiViPufB2qi2qgin17u6lSioV6L79wmoxY25/D3i9c9r4He40/dYErJpEw
	XrAYfsvsR57cPzkIAI1CSqfUOGEGi3GW2NdKGz+nYm4NX5VKs07YP4KcV+ZEO6bP6RHDb6I29bg
	yI3r4TOShvzuddUw0EQmS8qmbJ3pyV+vjMV7Uy7ko7Wj4ZNMgcr6aueOUMzGhbVi9zVJJpUkSQA
	4XgTYA1DRZBU1EFOByeTb/pcHwFMAAQtTetb9tutJhFgiQsK/bt01KcdGc65gOaPYTe+9rEKcmV
	R90XFBA+NwlJCTeq6Qcvj6LyYHFYS6Tv08vLh4T5gA5TK+lpODFlz98yifbLTidKP20SrxBXKDP
	Qy5A9qIcQ6r8cGYOJnosZK8+cI9EN0KN+3OCkKESrA06EkjA==
X-Received: by 2002:a05:6512:b9e:b0:5c3:94a3:883c with SMTP id 2adb3069b0e04-5c5054a1382mr699421e87.4.1796994983100;
        Fri, 11 Dec 2026 05:16:23 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a20511sm543388e87.41.2026.12.11.05.16.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:16:22 -0800 (PST)
Message-ID: <27362b48-fb8a-4be9-99e5-0f28cc6f5265@gmail.com>
Date: Fri, 11 Dec 2026 13:16:20 +0000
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
Subject: Re: [PATCH] io_uring/zcrx: reclaim returned fallback buffers before
 ENOMEM
To: Jens Axboe <axboe@kernel.dk>, Juanlu Herrero <juanlu@fastmail.com>
Cc: io-uring@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org, Yedidya Feldblum <yfeldblum@meta.com>
References: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
 <axbrxm3vDONVez0e@devvm8761.dkl0.facebook.com>
 <842aa028-26d2-4629-b48c-57764d43c790@kernel.dk>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <842aa028-26d2-4629-b48c-57764d43c790@kernel.dk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 17:29, Jens Axboe wrote:
> On 12/7/26 10:25 AM, Juanlu Herrero wrote:
>> Hi Jens, Pavel,
>>
>> A gentle ping on this patch. Is there any additional testing or info I
>> can give to help with the review?
> 
> Queued up now! Fixes looked wrong to me, I changed it to:
> 
> Fixes: 825f2764919f ("io_uring/zcrx: implement device-less mode for zcrx")

Let's not change user behaviour without properly assessing it first,
please. It doesn't fix 825f2764919f, the very same commit explicitly
says that it's a user's responsibility to kick the queue.

Juanlu, is it an issue you've seen in the wild or is it purely a NODEV
enhancement? I had plans to improve NODEV, but for now it's a testing
feature, and it's better to avoid changing it in a way that might
complicate optimisations for the zero-copy path. I'm not strictly
against the change, but I wonder what's your use case or issue.

-- 
Pavel Begunkov

