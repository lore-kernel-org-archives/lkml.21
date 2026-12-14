Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291865;
	b=Df/k8+giOqOLUvke7Td6pzYYKGm8ZUH7E9szxZ7R5Sk/m0ohLNyHKIf8vWBgxEXkiVeq
	 JXFdW6kcTea7xkmpPr0yLUWi2srq95uk0lUUei6w/g6PZOWeI1Cl70Cp6X/hDfLDh16+p
	 f69mkR4IyaKeO6ZtIIXA07TvILFM8QGOXqNvwRXRAolaeyqOmWUrJ8YpvQOk5jzIqpF1q
	 3PcfC7znGs9G8m0yjJmrXErxNJtBpVH5tyyxlLmQHmzmsyyRu7wBLYNsTbp/9A9Tx2u0U
	 oe5jh6D+gIvkOq7O5wtFa56jGNkptpoxmfH82tjwBuQZf2ZrsaqD84xlGtQhBw95mjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=K/C8+ctbdNvOO7d6wUDlTOhSS/tQ+HEUF1huwFSco2o=;
	b=BJ/D+BCh7ll1+/+kOePbauJPQhOrlM38qU1waI5szcGWDzffdlbqUSg17dQZWQdJ4nW1
	 4CqNgaKykujrLiltEMTBvngoiRjK+hjDhvK1odu/DXKeL8ic7X+L5HrmeuBnKovYzWb6w
	 9+I6NsgPEpna/2DUocavf0y0l82nmLVMoyjBgSUgOZz9OV9EapFQipI+tt+SKEtorrg5g
	 vz4dmJ1uAcgg4dqyR+Z/oenWGiOaBdsHTdHOOJhXZRi1sFWdsaYvO7nmLj5NswujmTi5j
	 +aKyLL3jqHXezMCfy7qY3/JwJN/ZiHkGeJsR6t1VflgOgAUieXfX+3WxgJY9ZPUVnZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OSIGoNQp;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60766606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60766606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OSIGoNQp
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so245806eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797291864; x=1797896664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K/C8+ctbdNvOO7d6wUDlTOhSS/tQ+HEUF1huwFSco2o=;
        b=OSIGoNQpXFTypp3JlnTg3fYA4goGgK169CM+tAqonljKRox4PjCSeyHv6owHiLsfGk
         cFNtxLLU3UfN+QWJgG0ryaChZuuZbPPVULT2NNcIb9b/9heVr3DPBQvXhESCsQ+o6CDn
         n8+smZJe9hvXD8X0BCKc1iKxyr4+yWdCcZ+EAlmDuQJaefttCObWezKG+vB4dwPt5/73
         mC3urzh4sXsNq4J6WX84XmuJ5V8XEELyh/QvllemfM3fatj9Prb5l+zDvdjtt6RRg2TR
         CtU2mtQEZ1ugdl2KkEPWBb49TijaPUw3DspbSTUO6K+KVZc292mek1vUHdZ6rodQKKs1
         jttA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291864; x=1797896664;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/C8+ctbdNvOO7d6wUDlTOhSS/tQ+HEUF1huwFSco2o=;
        b=KFefPMkohPAxklUj1t82x0Rk2I4k3dEbCwFIZGwoQIN2Dgc1/9oN8hR23bdwTSlh/N
         0nuGttFOLwUKIvUzcPw8jZXILjzeO0pWUO7wI1Mys53v9Zzb/MJ2ux5EryDoC2JMIph8
         X4Q+ora297W8AadT+8zrudFPwYZmwzUc545IrXMo04eKxnOrGKhFAA+wAnvRZvNl53QZ
         J+IDJnLsrSu0qMkgjWmPnsqYR+NWHimUOJaUAVJdgqta/kx6bApbVWSIMqn0gd+cYIXQ
         VD5kviSBDscUq9jhhSKziCsnxjUqwmgLtN+/yCKVeRhQ6Wu6kM1t+1mLI0opoUBpdxw2
         GRwg==
X-Forwarded-Encrypted: i=1; AL+hErHqmk1C88rj/cQLrP8jV36igPWf5TYipq5ctJCRSOFfv6hmU1EG0Rzzyv4FXxBLOwsSzL7aK6HIyMYzNYg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiAiCUrVUurj6N+wKsu+TZ9oxMhF0DffrbwGwAwSn8kjOdwMxm
	69XgMgb02Sm/fXNl9gaD84+t0ffWuiW1WoHbRm272zBhJCFiGY2zi2CDBymdZFBlCkQ=
X-Gm-Gg: AZFdTZcku0xBMlEqO9Gpx4E6C0LO3jpUWnaUa28v2I+2cMviC9PTRUTCb5y+eqQWw85
	9Tn7Ly5NgZiO1UOOTYWsPM6AKeQCoWAP+5BkeZegTxmsLQMcQP42gpawB+YPwfCPL8LtchVett3
	Iln4aFRYTv8UNW7g3xbD12hIVmJPDnniFtrjwjJOfmJ78wT1cmlfYZAfFhoi7XXZRY7ziDnUW/+
	XnSSPconFk+7kmEdi2srXmEvrQaX0snilHiH/FTzSZwx93V7mkQXFsy6IgPPJH61Sd9CcAc7IB7
	yV6dAcmRAnoMA5JMW7WF6JZ97ORU5kY1GoDMOO0xYCBUnr9ZQFKNO9ebvqx04w13tX5M8HjZ7uZ
	MlMIJjr9K8giYrGMlE4B4VSLFo61ebsKxwlasn9AeMlFAEfsE5zCy5ICX6wvFHE78XLfFLhtQok
	xqbZILZ1LrLzQrxE4MqhMlJSv56k7Q+Nh+agg35tH21NNgYSk8F1eubdCrptnAWkQBGZ7W514vs
	iI0vbfwqbuzYQ0fyX5SrzCSOZGFUQ4Ulf5K/ksHE9oeabLiJC8qgFtfooVyqIh7KxK653r5wfgf
	7x6qfm6OliJAoDjuNdXBdYdvBccsbCcsvQ+tYCCR+UUPu0+xBawqYZIHwHG8TtWC4DhNbH/lBdY
	lvByO8lqg4W0+JBHsm/N0sOIAG7YO3NgKZHGWxMQWBT0t+7/v
X-Received: by 2002:a05:7300:be14:b0:386:8bd2:da2c with SMTP id 5a478bee46e88-389fc7ffa3cmr8991077eec.2.1797291864339;
        Mon, 14 Dec 2026 15:44:24 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm304551eec.6.2026.12.14.15.44.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:44:23 -0800 (PST)
Message-ID: <4ce65b2b-62e3-49be-b612-69cc9fc17572@kernel.dk>
Date: Mon, 14 Dec 2026 16:44:22 -0700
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
Subject: Re: [PATCH RFC] HID: hidraw: don't block on later segments in readv()
To: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>, linux-kernel@vger.kernel.org,
 linux-input@vger.kernel.org
References: <1n6n4093-15rn-r4ns-1pn3-653s56o33n45@xreary.bet>
 <a3ab8ee7-8b9a-4145-9acc-9baa804f3990@kernel.dk>
 <34noq418-5os1-oop0-3011-736o56q64r1o@xreary.bet>
 <84a64544-6479-420b-8468-a756bd7ba294@kernel.dk>
 <672rp3sq-19s7-n9rq-0s04-qrpnp40sqp37@xreary.bet>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <672rp3sq-19s7-n9rq-0s04-qrpnp40sqp37@xreary.bet>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 4:43 PM, Jiri Kosina wrote:
> On Mon, 14 Dec 2026, Jens Axboe wrote:
> 
>>> Yup, I agree. This behavior only occured to me when I was taking a second 
>>> look at the read_iter conversion.
>>
>> I had a v3 coming with some tweaks - since it looks like you queued up
>> v2, do you just want those as follow-up fixes? I can send those out.
> 
> Yes please, ideally on top of [1] so that we keep track of development 
> history and avoid rebases.

No problem, I'll do that.

-- 
Jens Axboe

