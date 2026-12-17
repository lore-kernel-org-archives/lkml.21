Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508510;
	b=TQ8l5gjiHFascxkIBiY89NBer8YAU6PbHumiZcUAMLTr/BFEjZK9kcvd8cbaUZ0tgdVg
	 ZXRZx9vIsxoXjGWWmqotrZJh+3gOskyayGgVWCq10oMsEjP5VAsRWTas5n3bvkoaI6l9U
	 0Du3nEeFcnossOI7cBJrM+4RMisL+V1C14sQbnW2z+pkiOMnsTe15CIL3BO7MfOPWmrGc
	 5cRsPqAGtYLp8txZM4K+k2vl+Rkl07f+w2zE+/6WHSF5UAzHovz8fPRHvrj3IBxnNyfus
	 5DE/4DWOOaOAhlS2yAnYsC+Che3WQC+N7Eix5s7x5H3fH4o2WVLqz3okaTAA6n37/Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508510;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tZ8AoxSGhpchYWz/2PYYrJ6NyWQh9W4+dBSqa/fnTDs=;
	b=VCTWbyNnPkJPod/0vcB1YZDI/fhsmJZAGgkn8lLGDW4quibOV0/l7YC3ZOGFINqO97YE
	 YlvhtAoYBd+U3BMxCo/WnYcqcz/RjVzJWBt0hlWjdfhcZV0MeOhAEoNZZZW509sMFguII
	 u3fjs9gKL2cq804xEpUInvBAIwXvKc0lger5xwzAQX1Lk0xtu/Cjooi3ZHrm278qV/Ohf
	 CLxcvDKG8P0NPVaeUILuZcrOP+zbwcw1h87MsqORWjGznqX6iz6nwo+pVWaJSB821DlkH
	 bwqW6U4L82mIlfYu7R3inPygxnrqpoq+wf5bMCy/sLu8QHAer0f2JBIGwXCBgPEn53w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aI1gyVGi;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=isX31dQR;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC72606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aI1gyVGi;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=isX31dQR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797508508;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tZ8AoxSGhpchYWz/2PYYrJ6NyWQh9W4+dBSqa/fnTDs=;
	b=aI1gyVGi1QG3HKRFYJFROxV/cVtZTINvS6sQkiTgssWMzzCs7RMDRfxIgHiRgPY2/UrWK4
	HQHxoz7x10kCtYGBZ3CDxMbUWS7YiA6MZf0yXn510/9oAEhbX0h6qXwBLqfpbFxLoghNny
	XzTAJJyk93RiSc4U7Lro1NFepoAdFP4=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-67-udqusOeQN7CWf5jR-D5_VA-1; Thu, 17 Dec 2026 11:55:07 +0000
X-MC-Unique: udqusOeQN7CWf5jR-D5_VA-1
X-Mimecast-MFC-AGG-ID: udqusOeQN7CWf5jR-D5_VA_1797508506
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4ebfadfc453so344357f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797508506; x=1798113306; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tZ8AoxSGhpchYWz/2PYYrJ6NyWQh9W4+dBSqa/fnTDs=;
        b=isX31dQRTq4myuzSYMiMaXwCGANWa9fuF10QaiHNiYtLmyl9XlD8Tw8kb/T36HQgUC
         PZV8JqgbdmibkXcWrk/TYZnWarTEfI9IkSF4DMjO80OppSTJBCXaQfA7tsaD6zoWnb2d
         VIQ69SKWYt0MxoJ6wz4dChbAfHXoFjclKU+FLN0dvinTt4ivgdwD3krwzzBb05hOlcCW
         Pod/NYImhVKc+op35w2QWUAU0HRH278nnFWZAZ1bkXPnxdMA5aNd0CfYaMIs1SR39OQ0
         vePJ+7IXqRO9ZeMOR6Tv5vD0rSox1qWN7bw8upX+0yAe6DmpQTlGsK++H1+mD1hnxtJx
         A2BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508506; x=1798113306;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZ8AoxSGhpchYWz/2PYYrJ6NyWQh9W4+dBSqa/fnTDs=;
        b=L4RnIwt+1hJeHOqznnF2gzAgS3UzBtctiOs9pCWTDLirxGd1nWBIGTNI7LgGatheow
         LL2KNs4Bgj8eKuRT08OwOZdm1VAg/ROkED32pZkVCEasA5cLgIVE6XoFQdJ76zaAQLjV
         NbFFx6Q0nt3etOwR6ft4SUdt8qNnYAV9q+dRgiYyOXzKgMCO936fRUoiFXD66pMusY+T
         1JJ37qWaJYT6VSPWYWHESItkq49c4x2EHw8Qz4fPc7gWOBV24fjoTmeQyec86VuO7X7R
         4qKqHanmNpEmVKdXmKnDTKZfBWp4Lkb0JNmBrM73MzRF+oCoW4pvhI0EY9TRK08c/TMv
         hAHw==
X-Forwarded-Encrypted: i=1; AL+hErE6w0Rg7NeKYpiE6yizr+Gu/EvL+G1/6BQiQj+lPpxPsWxFZ84i6t8ZXVvGETlTrk620H+1dCNlsLHQgU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNd07/TDZxgBuCncpz7I68TUd/09LVIPrsYAj3GuqMdawEDLnJ
	xq0L1QXKEMMB0tPD5gtWqXUlxpMgfhgnxLfkyTZTKwSDkUpooNpSVWXfKG4LMyCno8bHiAWNHU2
	AkcPiVNMb/VuJyYLIKiiY2c6TDn75xq3YMQoeFYtuGZdAlqt/RJB2Q49OjrWL4TXTnA==
X-Gm-Gg: AZFdTZdI3u0HyEmL76H6+X4t5arcLYJxTw/0NjPc7u8hCdMErHr1Ascfnqds3pKqKJw
	zEG54MTqRwzp8Er/5mT0QYAbbgba+4mIAEF3qiccNWrqT79HmfZnG+ApWKnoxrPtmRIIeO3t4uv
	rcKvolDPK98ZxIahhD7QUlpU03KscZkX0i5R6biKBPUqdnBrhAdQdituwM2sGNloyQOg93hcsRD
	0tOQJijs3AJ1VFNz6qSvzuumCJ9Iq4BaNa7AHimTQ5QlGTN78JQtcyZIeAFlug7S70gZO/d56ef
	PxJ9uSP9PqAf7r+uzYhlD800AUmia6atAB6LAAWU73LLrxq9YLplv8w/CNN+X8tOSKA476dIzAs
	AH60YlpBvnYJvQQav2RkhfLv5op2EGrLdz0Az/Lc8XhJl8vManuY9SxkYL/QadlhHmL1CIMEtfe
	FiG8J8jVNsoAOYovUzyETiiLqcuBG8XTo6Bfmt9dI0TbKKdrAqGCqXtR4=
X-Received: by 2002:a5d:5c89:0:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4ec1f2a116cmr2744016f8f.37.1797508505899;
        Thu, 17 Dec 2026 03:55:05 -0800 (PST)
X-Received: by 2002:a5d:5c89:0:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4ec1f2a116cmr2743963f8f.37.1797508505322;
        Thu, 17 Dec 2026 03:55:05 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm11578021f8f.43.2026.12.17.03.55.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:55:04 -0800 (PST)
Message-ID: <a306cde5-ef77-45ae-90d2-cfbf9deb9365@redhat.com>
Date: Thu, 17 Dec 2026 12:55:03 +0100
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
Subject: Re: [PATCH net] net: dsa: netc: Hide multicast entries from FDB dump
To: Alex Guo <alexguo1023@gmail.com>, Wei Fang <wei.fang@nxp.com>,
 Clark Wang <xiaoning.wang@nxp.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>
Cc: imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <179707892888.2591688.1855358136182186576@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179707892888.2591688.1855358136182186576@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 13:35, Alex Guo wrote:
> The NETC switch keeps FDB and MDB entries in the same hardware FDB
> table: netc_port_mdb_add() simply calls netc_port_fdb_add().
> netc_port_fdb_dump() walks the table for the port and reports every
> entry it finds to the DSA dump callback, so groups added with "bridge
> mdb add" (or by snooping) show up in "bridge fdb show" as static FDB
> entries of the port.
> 
> Skip multicast addresses in the dump, as done for sja1105 and in commit
> d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()").
> The skipped entries still count against the loop limit.
> 
> Fixes: 46d6407692c8 ("net: dsa: netc: add FDB, STP, MTU, port setup and host flooding support")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>
@nxp: could you please TAL here?

In any case this looks like net-next material as this point of the cycle.

/P
