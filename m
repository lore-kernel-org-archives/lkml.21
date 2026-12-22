Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940932;
	b=IbpDSyV4SEvHHofjuPL53X8rvlUg/tVFKuI023OytxC84tVKEhJoOb93vYJH3VHuIlUU
	 UU+0/oVMZ09SWIwYhclKDnWXF0mBMAuGZulV9jmU9Ickz4Owan3/kTk7m490CritfDwhh
	 3/ARqxTuV8zvJYGWLyME07a9+X3OGRBXeX7jS0zRITvi+0AZAEiS8I6D55JIvZOhj3PXo
	 TSjxt/F0qq/arlF/SDdMsyXHBkSmTngJ97kpDLplYLAiGF6HlyXbhnuy0UsDHuMJ1Cx9I
	 Ct0EGcgBlgbM0E6Wj+1tYDmsHVYU3nIlQz3ylxYbsNH+oAhqrIjuC3qn+hZtp8VqGfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=D3gX3nxhYJCOn8QlRTQIIJXZQ1rw4X5xROClyIxACC4=;
	b=GzN5L1k4F/AqjxpZ9b/1C0r0ej81pGyImxCRPSZnciqjRzDZirUzvUDwKGawMRm0FyFv
	 v6sRTjwVi2S5Y8t5COpIiNh1G26KADaQhpBqPV7y7W9kOuIPWhbYzYNxtqWYebMgS1eUu
	 HXJbsnl274aTu9695p5+Q7Ra4UTDb4pTdPYrwfsPPhSKxFx4Sx5c2V5JbsMpSBEwIuud4
	 5syC06dhQ4McLJEaqwkQOVNThDlhYL8IjIp9HapUoScFxa0R7hc05DYUnX0NkKIZCP/SR
	 HfqGOsETLzd80WTA9N1c8upZNGEcit85txLqDnNXJ1R6xs7o+M+kEsvYJ+z466Y9BaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UY64z4ug;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C071606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C071606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UY64z4ug
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f2468a852dso372078b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940931; x=1798545731; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3gX3nxhYJCOn8QlRTQIIJXZQ1rw4X5xROClyIxACC4=;
        b=UY64z4ugnbJjOKhAVan44OPKWgauXssEg7R952TtKF9CCjPz1SzXICSnFonTF5l/LB
         iooDX+EXvASnBU7uEo8a3RPr7dN4ydIWqTxEmVVQWtpu9SZx1m9VZcVx7/NPFtRPXe2J
         OuK/8ZcjrY7Ob4nAS6R+rWFLj2Jr57032rcR6IFqmx3tRqTdl4OZUv85mUjj3GmbcTjW
         Ok7hPHeUUy9plbdFoYfCkfop8rPrp1eEQ+vVJMdB3DKpAOlEkzOk/HiyKejcQ24pflDl
         /eT6Zmn5cEr8B1OUOL+1nyKWjqzru+wAMCDgxXwZFqnfy6Ykcel1ozzIBNy/3hGLaX+g
         gARA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940931; x=1798545731;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D3gX3nxhYJCOn8QlRTQIIJXZQ1rw4X5xROClyIxACC4=;
        b=MGuWebCs4HDDEs+iHcdPiI+74+HuwKIcz0eiCuNfezD2lHX5nhlFEJotUbj16M6s/a
         3xSstcinjPky7wAjjxNyytQJ2Mukl/XJyh0J5s30EImiIdt6fkVHR+LAjtR2o5VuqnsG
         gQdNSqXU89HlWkbup9yPnvWrjtDYV7bmfw+UctFEiS6FCBdZfP0ADtfsm/BoX3SVfTHp
         cNReyMIvhaQnYE42ebRr/pITgGjAtt0Yq4fwg76DFYewmsTCIik8mzWMyWxHRCuSsFNF
         bZcjMGPf1JPtao0z0ZmB1GZBNLiI0TBXrb++FH6/T4X/pNzlRaar7lFoyU716oSmbzqx
         Lotw==
X-Forwarded-Encrypted: i=1; AL+hErGuExuS8GGwUkZTlLGjV2Ri3ktk8FCNCj22Pw37WOUDnwUbN8+6PIv9f+1FqkTfsppSZMSnHszHCvZlc6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlER96s4VK2gcQni5rGVEYjcxmHYm+/gGBqUi1IgrRNJnOIhxw
	n8Ds9Ehspz75tmV3jhd9IW/7sfzfkKzOECvD3JbfnWQNr8dkNdvfzRMl
X-Gm-Gg: AZFdTZeX1BnEOLzTSX7M0IuYmWcJlYO7xuqdBNc33gT+58sEKcj4qKnZ7VKJgXAoEQr
	EZb5nVLPnrUqOAAS8/efg6QivdCo+XdzrAry/m+KqBXtQ7/xibj3VVctd9vAbWXItSFb6gJ43ts
	IfzznrMHGicFSNHNKJh7FNW56OQuHRK8pJ7EtRwn2drnRE5bp9HVgcbF24Jgka3Q8wBMCeVfbf9
	fmoQVx7jOWmMMWfMgawVet5EuUNAl0Jm3CcBYnD7ixtid2tml9g1s3c/7p3oJ0mPMf4cB+GHuhz
	MZF+BKik1zSK3PMogvPRN3nPqGLryIy0Ap/tXqdWgX8A40UrqCZNpv6JW8nLH6UD2T0ITh1FoJ3
	honEZBB+Oc7egfrBmwDreN+kHvdt3YDDksRkt4jE0qllHT1x5mzEKvX8LHIFV18vsziNECvwHBC
	PiDJ7+VeqSJ3+tugYNF6dm76vxaP3n6FaLIMgIBX3kZ1y+ZLpJffEVLzGITw5tLdbA1Huefrn6g
	AWXiiH2PFg7QVIwKpnJecgdodm8z37F/MVEl0r1Zvq+0kncEJWj1XHhqcqJ542Sn1OdggVTvLYh
	jliRilacgMj+ylW5lAX/3Cll2u3PYbyrhHMiFVhLNd6SDy0kl5p3BS5LD6kWe0eGEE99AuiROas
	=
X-Received: by 2002:a05:6a00:3d0c:b0:8e1:40a4:f0fa with SMTP id d2e1a72fcca58-8f274ddc692mr1472915b3a.23.1797940930830;
        Tue, 22 Dec 2026 04:02:10 -0800 (PST)
Received: from [192.168.101.188] ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm8427766b3a.35.2026.12.22.04.01.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:02:10 -0800 (PST)
Message-ID: <b5e20c01-0029-4a91-95ab-8a0b450fcb17@gmail.com>
Date: Tue, 22 Dec 2026 20:01:55 +0800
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
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add vendor prefix for
 WalnutPi
To: Conor Dooley <conor@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Maxime Ripard <mripard@kernel.org>,
 Andre Przywara <andre.przywara@arm.com>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1797812116.git.iuncuim@gmail.com>
 <3cc7f62fbe7a2e19d7d9a777da87e1e8018834a4.1797812116.git.iuncuim@gmail.com>
 <20261221-detached-santa-a2c2e1a3a8e4@spud>
Content-Language: en-US
From: Mikhail Kalashnikov <iuncuim@gmail.com>
In-Reply-To: <20261221-detached-santa-a2c2e1a3a8e4@spud>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/22/26 04:15, Conor Dooley wrote:
> On Mon, Dec 21, 2026 at 08:45:31AM +0800, Mikhail Kalashnikov wrote:
>> WalnutPi is a single-board computer brand of Shenzhen Lingyi Electronic
>> Technology Co., Ltd. Another English name is Shenzhen Zero One
>> Electronic Technology Co., Ltd. Add its vendor prefix so that board
>> compatible strings can use it.
>>
>> Assisted-by: OpenCode:DeepSeek-V4.1-Flash
> 
> These tags are nolonger used.
> 

Got it, I’d missed that

> We do not add vendor prefixes for brands. If anything, it seems like

I was going by the recently added ‘teclast’ entry, which used the brand 
name; I’ll correct it in the next version

> these people (based on their alibaba page) use "lingyi" as their
> shorthand.
> 

I think I’ve seen that page on Alibaba too, but it’s a different company 
– without "Technology" in its name.

> I looked at the walnutpi.com site, but nothing there seems to mention
> lingyi. I did see mention of a 01studio though.
> 

"Ling Yi" means "zero one" in Chinese.
Today I asked a company representative what the correct English name 
would be. It is Shenzhen Lingyi Electronic Technology Co., Ltd. I think 
it’s best to leave that name.

> There's two company names in what you mention, I doubt the walnutpi
> brand is owned by two companies?
> The latter seems more plausible given the stuff on walnutpi's site.
> 
>> Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
>> ---
>>   Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>>   1 file changed, 2 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
>> index 5471a06f93..f1d53eaf9f 100644
>> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
>> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
>> @@ -1887,6 +1887,8 @@ patternProperties:
>>       description: VXT Ltd
>>     "^wacom,.*":
>>       description: Wacom
>> +  "^walnutpi,.*":
>> +    description: Shenzhen Lingyi Electronic Technology Co., Ltd.
>>     "^wanchanglong,.*":
>>       description: Wanchanglong Electronics Technology（SHENZHEN）Co.，Ltd.
>>     "^wand,.*":
>> -- 
>> 2.56.1
>>

