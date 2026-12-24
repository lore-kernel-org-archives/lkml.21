Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798146764;
	b=1+lbn9jaKTYtfkktx7mAA1+CX6vEwf94nwhi85NxwW21xp/1MzAWkBJH5iGIXVDXRTS6
	 7kH3CogrsNC9S520Plz/8JNwypZz1kyzND6uqWlCXRupQcUzopnyfE/qbgCXjCYBNWIJd
	 k5m+K6mG4YcFoZXz9qWmB5+0OArRDpio4g51ED3zm2b5zZ4XTyya0rLLI9cJAjj0lnZom
	 gUgY2c76PgxnIUI0l2iiJj+YVtxvrWRyESoubrSEEg5F5NPSeCB1o6A3kHTzVB5cDteqU
	 C42jkfLoKeCgzVMSJ4iyQ5KQguDksnwdMreV1dqcSq4rsOd3ypKVZtdFE5iQty+f9yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798146764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FoIjCOh1Pi/qAGLkHItA+4iW8BGV4t2D3CS2SG2yksg=;
	b=CDmUhMIcR6poSAcrTbX3hsrTxHbSR0v+SsnS0h5hlDDpPapqnzN7f2Q7JNzMEOEZhUe+
	 Ry/Vhxw9rzDe5TPCWDIYu1J5XySV5nI43CLbtjmQLvS9FdWB/gRZV0thuLOF2L3ZAnpbx
	 EXMOIYyoDN3zfM5f12zEzOXL51ksgLeaf1FatADUISW1sbLX0WFliu0ZwvLxXNfB1ssCI
	 pBRHo6Qz8/1eQrWNyCxPiBSUDNrsQvLaLgUBNBaVqa9LATJ/Yv4VO1OFiy4WIj9eb/Klg
	 DOL20i6ruipwddwhgHOXY1uharuEMvlAZygHCwj6iink/n/6uKQJsNmWTRwa9Y7jnbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DNIdYo/2";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FCF606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 21:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64FCF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNIdYo/2
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so3411882eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798146763; x=1798751563; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FoIjCOh1Pi/qAGLkHItA+4iW8BGV4t2D3CS2SG2yksg=;
        b=DNIdYo/2akzZu0mMYu8BKY/3O/V/HOzG2o9kkkNg875rxiutoC5hzRuz9V4HMnOTU3
         KHN0xsZzccygkKibWHFStX5esHQstPPPiER6UZrGYzW1dfmq6MKpLaSxfy6qhqP4YqmG
         240toOJRLd8HlR05djQy6amEoELBw6Q/OSJWPZG2tB+C150j2997SQ9GsumDEgiNJMUh
         Fjl5jnJC1SxfxjwZOYkPUswVnUEEw5Ko3dESruo6UrlZiRWhhIHrc+cid5pYKwXnRNwD
         WC0KEC/OQj+Oi8gVv/KtVtvzr6xM5hG6WV8DwYCZXuVYadbPtItOZeC18N9kB+tN6wK2
         iIEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798146763; x=1798751563;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FoIjCOh1Pi/qAGLkHItA+4iW8BGV4t2D3CS2SG2yksg=;
        b=tJk6W+cRdNvgTefrD7nTgU4TWsV3cuRAs0xO4YGcj/2X8nc3IaRRW3NF7tO0DA6zdK
         AKJcVpxrc0rYNNaA0IT61HHwIVKuU8CvhuEuJ98IIFAPAiuNG/jOI3/LGR19NurjHRxh
         NLFnC1gRlXQbn2Hv7mdI8RfNv1AiGa0BchkhGJE/2bn+c7DoiwUBHmbgNBLPQzvPb/Ai
         kopS4aHeHear/7SY05OMp7NNwKqiDsGDAJ3m/gf1OHwL3EGdtuA6z4MLLix+hU3xEBhb
         C+G4vQ+4f0eSmpbXxTrNFvyS9TFFETfxmu6wjzAYPPxM4KuoV25Sgv3p90m8vblDC6d4
         0mhA==
X-Forwarded-Encrypted: i=1; AL+hErGj/Ea46jIOlaoboDDGHMo/qxpjCxxefOpfbeID8MnALYa5AXBAqS+hZbHLN9B8KOBmFH36BruXof9A4BU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/W/FDmKS3VuWvtMkGE8sMDFEOCEj5BLIZJzHvePem6sdn4bAP
	kSVSvf+eMKIBw2vVy16S7t9AN5uUWkvu5v7EByl4ZjIwMuEqrk6DjLUo
X-Gm-Gg: AZFdTZetYChne8AEDxZWF9v4+bSSmQrT52ElCyxGVA+FDar3blZUtNWNhILgd2BeO7g
	RJ3oWR34cvQPu0dHIJXST7KgxGiYAUKCqfCAsMwN+bbwoO9k2/rNpCNIGiR3nUcIu9fJPnbGiGk
	T6zMz+597Ci9z5y0vSfYOTG7bnM6vOe7WUtuSBVpT5g4wkAgZWJADnGGbiZTfOQ+aMxC/Hg3LTT
	Enjq3gXI6yeqwMDsZFhrgjmNTF1KFO8Ysfir3jyNYs9G+rAfEVylTsrJJFbR8xCQGy9vD59KsV0
	64Wp4K9a4mIKxfZcOvP0ZTBfYbIqM2DY0/Kh6/cMkaUPq6z6DyluZjONIQFzgmI20nxwmarFhg4
	Jz51uTDPO2voZFokDwAcW6ljx2XlcZ7Z04oJd9iwnH1RiSBbE+FixVhKV+nsjDGDOYZifS8xqg3
	5eNCS1hhuReLY14FvVsNDL9dzXWxOta25T8AZGgCDUX4KEonEx/FNYS7ERH1YAiKyqhRd8yTpJY
	BeY7KcKOTTBlxpGPi7u2+tPhY74QOZvIGxDbNduRN3/X1KjarzE09ZzOzXOnFOeKRcpWkhmSAtt
	5UANItdMyD7uWuylAtupksxi68gFFmzn58p+8lxCCWGJmIiMlulA2undbB9Ip9BTqKYJhstuSEj
	nQbcchZ8XtsGo+Mptl/4jD/thrQfPVJpOMwNlU3IhGwpmHw==
X-Received: by 2002:a05:7300:f691:b0:38a:b193:6151 with SMTP id 5a478bee46e88-38b278cf5bemr15180583eec.9.1798146763298;
        Thu, 24 Dec 2026 13:12:43 -0800 (PST)
Received: from [192.168.10.126] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm8774941eec.2.2026.12.24.13.12.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 13:12:42 -0800 (PST)
Message-ID: <fe1a8e46-19f0-4bca-90f3-e9075d9dc42a@gmail.com>
Date: Thu, 24 Dec 2026 13:12:42 -0800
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
Subject: Re: [PATCH] MIPS: rb532: fix RAM base/size detection
To: Gabor Juhos <j4g8y7@gmail.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Phil Sutter <n0-1@freewrt.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261224-rb532-fix-mem-detect-v1-1-78cc15b01cde@gmail.com>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261224-rb532-fix-mem-detect-v1-1-78cc15b01cde@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/24/2026 7:37 AM, Gabor Juhos wrote:
> The RB532 specific prom_init() function tries to determine the base
> address and the size of the available RAM based on the actual value
> of DDR controller registers configured by the bootloader. However
> instead of using IO accessors for reading the DDR 'base' and the
> 'mask' registers, it simply casts the remapped IO address of those
> registers to a 'phys_addr_t ' type and uses that for calculating the
> RAM base and size.
> 
> As the result, it always registers a memory block starting at address
> 0xb8018400 with size of 0x47fe7ffc (1207861244) bytes which is simply
> wrong.
> 
> Change the function to use the readl() IO accessor for reading the
> actual register values, so it detects the configured base address and
> memory size correctly.
> 
> Fixes: 73b4390fb234 ("[MIPS] Routerboard 532: Support for base system")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>

Reviewed-by: Florian Fainelli <f.fainelli@gmail.com>
-- 
Florian

