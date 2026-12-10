Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941489;
	b=onN1+xSvMp5ErCY41HGb4QJRbF/dK0u9kDyw1eaidVOIxAV9QQPlzg2GOBEPJevj1hp6
	 AQ2UPDAvcFoEdXd1imsY3i6VzGEEnk9fu26mD+WJwvIOxoR6g7Hemh4+aaU8noU1GYea4
	 53F+vHIvitx8BT5dBrRTcw/MIYTM7qR33svCAP7VkHvBbVuR6vZTkzT5cl3kAtCCinel5
	 fx8f9zGbtktP4EIJEmMVUEKbnTmk3Q99vrJuRTepBtgkF+Jlh8WBmIjkjU0aSuOlomAdM
	 KErqQRHdhVb15BAqAQuTik67kmOinW0ts/NTjxamlZhDesrePZjjWHSQs9fpMim8Bmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yzWQ3RR6SRr+3Pldcrfg1VhXy7pv40Kjs1QsA2A1dUY=;
	b=pZceA5OGCmh89FRlyfl2whxeSyymmt88IqQKGqEgAGe/J/yrHi+Hll8x35CutH5xIcED
	 nRlzqRJlW2vzJs9xsAxOIzXb+1rD4faj4784DeS1dPSG1H4jRqxA9oGVJ2n4qsF0V2aS6
	 ArbFGg4HzH38AVB8O/xia/dJX8bRAVF1mnbQ3UoPXLXsMqj/2TEBvx8z4dQCIT7ri7wEn
	 MdviJpdhV6tuYi2mgBSrzFzQrA6kabo3G21oz3nVisvO9PPl52uYLITlXuJu/8VxIzWOI
	 AJCgIxhVWGpPxUEcLly8yZt1KqjMpGjMfoQO3qYg8Po5HbfeMNqRZEW7HPOTH0WQmtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oo9Q4UIp;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E0C606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E0C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oo9Q4UIp
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso736325e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796941487; x=1797546287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yzWQ3RR6SRr+3Pldcrfg1VhXy7pv40Kjs1QsA2A1dUY=;
        b=oo9Q4UIpPiynWMrJvVXfBvCcqIx8HenSl6cDCC4jwVWRmmZe3o7YAUgfB9bGazdP2D
         nOf+07CiAUgIcVPrM4+hRMe9Ly9xHkgCA4nhg9qobWsHBFDt438YjJwdtaMAYx/jIfsm
         DfNfBt2gPKu3nFojLGOXl1WYZU4Knxk2VZLw49ozg2oN4ox3ZIA0nKGOVAMliRPczvv/
         X13rVZbwKbsKGKC0udxVuWvQvgp6Luk0vajXiKI7TEawUjDrRFkIWDl887oIQxbwTX9q
         +mF5EhapP7J36R/jlVfts6jZzvqPp0nPPKNFDVGZjBNvuOuPpz3ir/2HMsAdLO1cJi6I
         q3Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941487; x=1797546287;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yzWQ3RR6SRr+3Pldcrfg1VhXy7pv40Kjs1QsA2A1dUY=;
        b=r/EoifL8xcZwCfAA6LvK6utYQxTB3vVyQ73hhKK6RKZYJINvvAiGb3nLAO2xVgmr4m
         EzWkAd8k5SQeFzVPEB9LpLuqkoSAUKK/9flFWlV4m+pn5PyLbdOnpsgReMcmGQ7iey1S
         +VV4p72rN+o8RdfqqC+vnQWRePktvfB79ywtIZbxUGXptzTTGy4ObOqFXCWcXwKVbsmR
         8wLEeo/w7RipyydiFIwUsV2NxRgNiIbNx+6HftnjhluztxUyKosw3t5h9QU93hiLzjBp
         YPQB0m9s1kKhlYmvdP+gAqlB5xLn15ji63TBnD8m/x2ed/Rl6h/DEMIO74WhCNGzJBnS
         CZnA==
X-Forwarded-Encrypted: i=1; AL+hErG2MNzm3z6edQ+w2GKcZcXdVLnu8cpHraCR0/xh2agka2WjG3ydYWZtG747kkQFv98IMDIiKLbc7jS8XIU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5b0KGSwxbmOmAtbot3vOwgHLeCh/0oG/TvvD56uaf+y8vTYU7
	xS8mghlS478YFDWo5DPw3A0I5QeMNzOPkuD7uqvllM89C9TmviSSTsxvbI4X/nZcksE=
X-Gm-Gg: AZFdTZfMqtbgnD/ixhn+R+T4c4aurEF0IJ4CqxbPu9Rxg1SftQus8vDrQTXqgREfWxA
	F8+Du49aaMzlyb5ZHnf3HZIBz9WIIOGRkv0YheUHn/CjonJUNDLcoq/Z+IisfBJw3Ua8ncHFUeZ
	lM+86CFUoe0IhHYH+11cldSE1oeo5EOmeQyxhq7DS/oksyDUG3YOwrTbf6vTLZvVlJLDYwat+R8
	JwdHY3ceENYck7KcSRamj47TdMiDPPajyVL99etBSn7ehTxBbXu5OITPnoxkSpKH58FBqDoiuWf
	mM4dvK3eH1Mk6X+JBbk9J7mPwTyC1Uia2uYlDzZMMfcd7cuFlfKQgq8KjGIh9i3fSNsls2jg7YT
	cnt/Nx++WI2vn5r2NOmuI4yVFPwdFc9QVl4PBy9PIm/TBhQKGSmarMk3PigEn6UagIncqbf+DI5
	cOTWn0xnI6ldVV5XFfsVh4InCkiK7McTB9L5SbQ4SWRGSdpNSlHpQx1V1YyeyZYUQsWzWBOrwis
	ixpZRu7KMUmftjxLbB+tq4XMGUfgllagE2TDztn4d33iBaf7CNJot7TvYqRvIu5zJ1YjiH0Ir73
	fRW/HL4cI1Cd512a65h9SKuqf/rqB7xBYGS5nneg
X-Received: by 2002:a05:600c:6995:b0:4a1:e00b:a10b with SMTP id 5b1f17b1804b1-4bc27a450b5mr12502415e9.7.1796941487576;
        Thu, 10 Dec 2026 14:24:47 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b366csm1213197f8f.16.2026.12.10.14.24.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:24:47 -0800 (PST)
Message-ID: <27a8580c-99f8-418b-ab60-190f2e64706f@linaro.org>
Date: Thu, 10 Dec 2026 22:24:46 +0000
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
Subject: Re: [PATCH v4 07/14] media: qcom: camss: csid-gen3: Report the
 hardware SOF timestamp
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-7-c271022b4b0d@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-camss-hw-ts-v4-7-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:53, Loic Poulain wrote:
> The CSID latches the ARM architected counter into TIMESTAMP_CURR0/1_SOF
> on every start of frame. Implement the sof_ts operation so that the
> value is used for the frame sync event and the buffer timestamp, instead
> of the time at which the interrupt happened to be serviced.
> 
> The register pair is latched, not free running, so the two halves belong
> to the same SOF whatever the read order.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
