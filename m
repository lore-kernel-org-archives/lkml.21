Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342652;
	b=Ps2BtF6/XgofaQhmvfBlAjzC/sFGpQdpiRfqAopKmqNOcRuKdTH1/a4wKpVtif54i+zC
	 cC4oVGznqY/ZmEKmiY6ilA/1IhwNQgc2Z9RKgAGOwL4A0409bSYOVUnWHZiAPhlAEkBZD
	 dtYK3Qn58jVwJse24B+Fy/NpV7hLf++3vDrQ01tkzbwikei/zC+BsuWKlhGQSwoh1Ymfp
	 nAHxx0z+s9iScpwMEMS2MkBLTOWP4GP7TZt9WApvgfOCXGMeL9LZDKcyeZ0A8MzuK/f7l
	 nRnIQ1Xg+HNL7pNFaEs00vMADrucuHj1snm6ajXiAsL741PnK7C/RthJptP9SbtGKiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zqTSEgYrCAfRzarCneHfD6WlDbjEMMY03jr+4UpAGT4=;
	b=0lsuKq/zBKzapZhJ8XLpZ/E0X5h2BPDj+KDh9xuVRxpqX/sXzbV5xGYE1fiHR0hn6BRz
	 4ZfxhxkLTfpAO91nWnq0cP8y93TIkeJDkaoKf/Kl49ncPqzaAegVhYNUNTJz9f/KzgqtF
	 +USBBsUm16Sam9IzrVd1CYVX90t7BNIcP8HL0yzEDpypqUTVRh0Cfg6JBoyyELLunX4On
	 jC54E7dp+wLkJEi0iBxhJKF6nKMVnteH73HsAjHCRqNdKZhLK2r55JHpppb89Kbrn1f9X
	 oNZw34QalTzciyXpoTorRTFXxrTGrfQw3tejLAnZ0INcJ2xZoo6bLED8gLzWDA/JvDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=O2V9qkeD;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71227606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71227606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=O2V9qkeD
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so464220f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:50:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797342650; x=1797947450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zqTSEgYrCAfRzarCneHfD6WlDbjEMMY03jr+4UpAGT4=;
        b=O2V9qkeDyJEuOHi0bL1W8EwaFesn0TjXcE3FFkY2TuiHT+wTlYGIGfVErX8G81TSPa
         sFtcCRg2LSJ9WIyG+bAWGNGMfDOy2Hs5jg4CcoOmKWhxTLh2WLhnrir2LpZ3V0wVgm6W
         Oif4DRkj2cJTb05ST9FGj7949Hgi/ExeAeknxbwJV7Igb9xjuihi/EN5PwtnJTYKkUIp
         9RtPhObZtYqsIquxUpoOgruQAUsM2kHbAAjyJUNhifFt4f854RlhA9NEGX4P6lF4kR6n
         tz3VfSh8nJ0rKKzBvilUvIDEG06DTpe96DYof0CWGiCCgbNW0b6kG9oeJKKq4duqK0rm
         HlLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342650; x=1797947450;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zqTSEgYrCAfRzarCneHfD6WlDbjEMMY03jr+4UpAGT4=;
        b=MU+YvLZoeHT4qcQGPM+9vY+eUBrvyYgYw2sGmBuAJwunaBCs6gr3kkvA8T6K8v35Xg
         26MyH7UPSmhI96Yi4e2TXGaJUqPkUdledh7QVZCRu2gzSYjAX/z2A5ZKs3rekqNHRHqf
         0gGxYS05KU0t+IGE4mX4qwqUV9DKB2ItlI1jc8+UrAB5ucqBslGjYu7nfm5nv5lq064Z
         nzmkbCcgH9fIhhuTQCRk/8H4z/LbjCmFNuM+1ETTV3rS4QnTHM/lcmvGrXfh8COCg7bY
         OwfaZt9N1BGplmtkT0QanJHXXMakPxr6qbfqwvvvQTrWJ1f8aSEnE0bsZhdwxBRZLKt5
         i/aQ==
X-Forwarded-Encrypted: i=1; AL+hErEpbCkVJJb818ImHa8NDXmRiVijP1C35lvYCGWuXFymoBusbI1eJt+bEcHiglPxeYp5Utb+ElxHAILJIM4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+Z1/gx7gzneqegJEu8l6sUcZwL1m2fhjkAEVvtqryLa6EQ0IB
	fvJPv4A5PImNcwvK0SjTunzNY6bVsP0AsB+IrKvFvRO0ecc/hAbitFwXHFTAM2Aj5yU=
X-Gm-Gg: AZFdTZfqdYn8y7pU6XWYQ6M/UzbuNNLCHE1wHiUg57Y8JxZlCQy/7rVF324dCReizoO
	E5wu1k115hQQZY3nV43clZqShBfePLSLi3BSwno8QyW7FTA0o+a6Wc1vR35MG8rsGrQZW4oWXZV
	XmZwBxZBJOCXWGkjD6dhJS2RvihzgVnZPKoovHncjeZ8Jl2+CK+BYYWFXACbpY9fkDouIUuEyON
	grJtmACzSDWOQlzIvRtaW7UpioUGuJC2GBCJeQeWjd0HoytBGFL+WJCmOftgBDP4ehY/vXhT8H0
	NTIHbSbWuT+Tl4qtt7Mgkut9UVtJ7u+Z5rP3EbbI1Vd69j6gsq7lFKCKdBYLtQT2lVob42fuDRA
	DEOEXgknzK7M75zkx/ygn+cQV4Oopb/dakzBojcTZ2pHR7Jr+WnvK8c1JwXR9mi/c4mZtnx1lwg
	+iRzJyLuSEe6tTv6frRCSS4RwLH0NgftjHLX3pBTlLRJI5w8CIOc97wvj/N0MlwcCF/c2ROPo8Z
	RlUtEjlkPGdInZdAoiyCk6/KSGh77ze6f52RMC33RYdKQKi5XU4wwbYfxWp6+OPqiCHsSj7oQEF
	Tfz+FTxlcVgT0Dh8qCYjq+mJM0i3goeEuQ4aKMAmV6Uv5jl9uTOojD1Jr51OQ+tx/0dpCg==
X-Received: by 2002:a05:600d:8:b0:4bc:2730:fb32 with SMTP id 5b1f17b1804b1-4bd8c196d1emr31791925e9.9.1797342649782;
        Tue, 15 Dec 2026 05:50:49 -0800 (PST)
Received: from ?IPV6:2001:a61:13e1:c401:a828:8c66:1cc:dd18? ([2001:a61:13e1:c401:a828:8c66:1cc:dd18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm65590575e9.5.2026.12.15.05.50.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:50:49 -0800 (PST)
Message-ID: <3b0b3796-5c35-4d26-b853-52eecdaf2574@suse.com>
Date: Tue, 15 Dec 2026 14:50:49 +0100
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
Subject: Re: [PATCH v3] USB: cdc-acm: do not delay TTY write wakeups behind RX
 error cooldown
To: Chinmay Singhania <chinmay.singhania@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261210164524.16269-1-chinmay.singhania@gmail.com>
 <dc60ce79-976f-49f7-8e96-288df8296b27@suse.com>
 <20261211160432.89872-1-chinmay.singhania@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261211160432.89872-1-chinmay.singhania@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11.12.26 17:04, Chinmay Singhania wrote:
> 2. Checking test_bit(EVENT_TTY_WAKEUP, &acm->flags) in acm_suspend()
>     mirrors acm->transmitting for the window between autosuspend_check()
>     and acm_suspend().  Because RPM_REQ_RESUME is already queued on
>     acm->control in that race, removing that check from acm_suspend() and
>     relying solely on the PM reference works too.
> 
> Would you prefer a v4 that drops the EVENT_TTY_WAKEUP check from
> acm_suspend(), or keeping v3 as-is?

Hi,

please remove the check. We really must be clear on which races
can happen and which cannot.

	Sorry
		Oliver


