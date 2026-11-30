Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074311;
	b=DPGkhi59CYQ6sekxgCxAWV/d33XrETRgSQ4UZrKujzZC2k23EBPNZVwPitYL2K2attxM
	 OlSNUu+AeWmTLJebxo3oev06frWNUleBsLD9y6tY7/0crZ6YjsMygA6lKa2du2LR5rq5Q
	 32L5pAEQ16Wie84Qz2Q/bvLKf5UzOOsDlB3I9IBmy+s+c0aCjh2lyuuVn7AzShWJ4SvCa
	 tVy0kHga/fxfaw6mD1ylhHEEDSn0S3bAav7ta3j3iwR7ngtH6EDx/zTLCyrxmJzhsx+6I
	 a+uw71Wq87OUHQuhiLnzjoq8KlVFkjZNCz4IuxsDUeBta7ZmpWpD/yGvfWKAZnuP8pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LCwNoHM8jPJm6i8r74BABz6DXGAJUdkJa0EeiU9AWrE=;
	b=yiaUzyHSDHa6FzbZtGBwnttZKu8ebo0abpKmjkcgjf4790CNZ0utLmhz1BlVRJh5RZlq
	 ozIXJiH/Z5dF3VxxwZ8t1dOqyfd0ZATBuOEe8zJHKUvRjjCg/6T6ddbgBf7nkoEvCVT7r
	 fOZQs54dZGmeGoLNBxp7/lHOAHF17lEkchbCFwQUIHOHrqK0r3Le5KQdEVzuw7eDpgKXj
	 zb1B0APKkzWUYuPHundiYnFIwLy/2GDxc8yT/dh8el9OGc0ixVGo+R5lm2dOrbNSHczDa
	 0WRh1jI/yJxeSutyXCbUzmvZD29PI/3dcTC56hoCVZTPpvQNRfWHAaurP4gxF0GArEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zp00ZdgB;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E160606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E160606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zp00ZdgB
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so3826341b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796074309; x=1796679109; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LCwNoHM8jPJm6i8r74BABz6DXGAJUdkJa0EeiU9AWrE=;
        b=zp00ZdgBpTQCU1RoYfS1VV9Qwq8Be8egzICxQZCdFw5JZZ1H0PneDd1to0g9TUuftf
         M/KnUr1BEx4un8IHWYO6cNKiGp8HSFMXZWlY1MMuJIO4MZiNl3eq1JRvoqDzkcdCbhLY
         ZaZ5ljt1fbKVvTIgF+xdIxPhIwa6NIVJKbD1WqSqcsKWprcF8SF7wtCAIeKVegQwk9Ds
         f6LAY91yUs+7oOPO1/p5hOvJWEAP7qjPEg/t6g9P/ieo09Mq5TO5oSOH/Xqx7ctaobw5
         r6mxSv4qd7nr9Cs7mSpBtTnCK0+856eorR3OAeBOVlW/C+9TN7MGLtu8vhxV1dLt6tjT
         kMiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074309; x=1796679109;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LCwNoHM8jPJm6i8r74BABz6DXGAJUdkJa0EeiU9AWrE=;
        b=ClpQ03pIgOjvxzrvQbGz7UyBLITUl3w6lOUwejT9nlukVjZindeaRUeRZW+CV2ABbq
         45GiQB+ABB7vt/h3GqOXaIyTm3uTt/iuZsp0IcHASy1V9KzNGSg0xE+WH1rMkKseK1u2
         YB2Fv1OC1QNoY+mQttDj/YJm4omcNF1BgMjSssjuLaX1MZ25alImSiz9vZS/KjY503sC
         QMcpGOMQdE8ckg1c2n8qZo1pZyL4ikymhGyBOgg1Tla/bv8NI6+gRZuozJM8q/bML+ab
         YYrrelJ05Pf6G4TkDvgu3lGxEv3CdJGTzbaIf6cPtLpWTjnYzt8roiqUGgGVA6Sg1dtF
         3TeQ==
X-Gm-Message-State: APuU4Z+YjbPlwQJO3vfoXmlsNgt0OT4OGsfsjAFVZiVrbhf7/ZBGez6Y
	KiG4DAUPgEm+d/1EyroXLMgWyX8LrumojiDbxsdXUsIND+XfnNok6SF056botqocxVI0bZNL9Wg
	5F5n/CdE=
X-Gm-Gg: AZFdTZdoiqqyEK3HGs9XkmO2Uw2924CwN30gfuM5nXgtJUJY0flTWgmk+fPuQPDm/6+
	MWS2mPnQTuEVO4QsDQRNw+CCgSVoDrk3ygjH2DdJJ9HUrM4/L9QNnsH3tiJZNDKmKPszwFsKJlo
	g8KACttVzepPH54+pVcDL5uMPcxP2Oc+UT7m29sZRsyEAv4ReZR8Qjwr3nhkzwRsqL1vZ9YX+Vb
	rRPF2Ve0JySSGS1ToOh8MRGotJtEd41veVzvSpc/ybX7vRMhuQZZ2o9QleRI8u/M2VAiBTvWzmS
	xBmmpZHUj44zU09z35OeNrHOm/U35GLH7nBwO1tV2mjP1SjX/ekV7xnJsU16j29bNccNyDYsat2
	oUeOTV6FovaEfyp9KUWNAPv4Sx5pMEA8yqN9TVnAl0tsPnzkv4f7skt3bVA52fQZz2RH6M6fgyl
	kJHdzfq751pxHbeijAa9fL8sFPL1Oz5qorYXrcBeJZOt+kgNsh9p/h3+biVklhmdXoqhyM6i6cT
	PWa2Jal1QLcNm6IB4YAk7O57fbRjw9FbqkkEzIgTM6rowWpOah2TWcHsuIi0w0qJOIqhAuS8zXS
	ybV4AxNKpN+vrHT95cny4bfRHrL5TSodlQF72Pb9Ld7fh9jtwCcGXOA009EJyvl/78IKGqRIf3A
	zlnU3aguRr8MXOaH3OwC4psDLPN04EX+gwRMTQQXuB0zIn0Po
X-Received: by 2002:a05:6a00:4518:b0:89e:f2d2:1eab with SMTP id d2e1a72fcca58-8c87cf2a12amr30045138b3a.42.1796074309418;
        Mon, 30 Nov 2026 13:31:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87420be40sm18201004b3a.57.2026.11.30.13.31.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 13:31:49 -0800 (PST)
Message-ID: <ab85e3a6-712f-418b-b4e7-2d83dda1d61e@kernel.dk>
Date: Mon, 30 Nov 2026 14:31:48 -0700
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
Subject: Re: Missing signoff in the block tree
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org,
 Bart Van Assche <bvanassche@acm.org>
References: <aw2P96WO6h2OxKj7@sirena.org.uk>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <aw2P96WO6h2OxKj7@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 8:02 AM, Mark Brown wrote:
> Commits
> 
>   a4e944437cc9c ("mtip32xx: abort commands in flight on surprise removal")
>   6e6abd40417af ("mtip32xx: don't mark the disk dead in the irq handler")
> 
> are missing a Signed-off-by from their authors

I've dropped them, Bart do you want to resend these properly?

-- 
Jens Axboe

