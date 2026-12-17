Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511638;
	b=bt2MzePM8Nn9AIFbfih+uSCCVUEMhQOW3OPJY1ckB/+dA2qbTmjmv6H7YKXWWT4kvotW
	 J2cGAY/JdxKYI5qj03KG1dp5tWT6qu+bS4ZUf9ejLgeYUGHzFq7Ut7OauFi+bktJ98EeL
	 r5lajq29sTMGS9PPRHEKcQkGqnxiDeIyeWkxnFBtJEWw52akOGWyQuzgTRWta/49AilgN
	 1PNkRRP0EON8QIE04gWzO4surZkDzc8JXJGOTdoYuM4y9PNYOCCcv7DXW042qE5eT7DoW
	 4hz/L4ozlQbejFMa8Q84gruRqBUXaMc28XDHpnAed0uOBOYCplkEXC/to4Uu8UrP6Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511638;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 From:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VRKRIBSfhRYyy/SPIzTKzcN1qmkD3iaHOFhLHkDH7oE=;
	b=p7GAkOydn7OTLy+Qdf/2itI8Y97FMrcmnEXut07l5Lo/6Pja4mvn56omWOrl8ZLHTwd7
	 Dq5YWU4gJVObXXaYDnCbzUJkyO0IzMpDxgLQoR96vUmq7UBuoBGMGcGDmST9bL5IDYxbk
	 SKHU4715p+XIqos0RQjXiQbSkKeLeXQZ4df6FiNp4Glq9uQnF/9yDfxrehN9RhZnql2Vx
	 FvOfrsHo4wm0KSq9Mw2Is0oWz1gdDnCRMjXIJ32CkpsMaQL05071VsBqbETIx0EcolTrA
	 jwW4YMdYUviU8HpIjWAJhX4dgXIK5eA3KlwY/i5ahGTIETpzXMFuMQTwBecMh9dF77w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FCDyG0DE;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UhKyMaqw;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81FD5606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81FD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FCDyG0DE;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UhKyMaqw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797511636;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VRKRIBSfhRYyy/SPIzTKzcN1qmkD3iaHOFhLHkDH7oE=;
	b=FCDyG0DEentYsTXXrjcbyoytJn59/SJa2vyOaFau7zVy8mKJE3iJjSURWP2vZU7Zyw/S2w
	jQXBrhIxBaRnUgVJQfFGV/+z9Bg9BJpE/f9XS+e6ui9b5nM4WY9paNSX8oUWa8RmM6rDBC
	w/Fh1UBvoubHwH8zyLxqTm8EqwmNuPU=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-687-Quu1UtJwPbinfx7O9qo5OA-1; Thu, 17 Dec 2026 12:47:14 +0000
X-MC-Unique: Quu1UtJwPbinfx7O9qo5OA-1
X-Mimecast-MFC-AGG-ID: Quu1UtJwPbinfx7O9qo5OA_1797511634
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-49337a224a8so413709f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:47:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797511633; x=1798116433; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VRKRIBSfhRYyy/SPIzTKzcN1qmkD3iaHOFhLHkDH7oE=;
        b=UhKyMaqwOnTk7ReWI8594z8/aK08kXfCctBhmCTQXJt6f2uhtIjY3CBww7jH1r2ATk
         zdKOQYiGarpHVqKqfeCV1VyMfkppjsfCYx3OthjljRUk0CJr0BQYrB6QtNtSiynCMR3R
         dIvcqGBezC2qYN7kbbSYJ45vJQZgfdn6aBvSd2QwAPvS0OkU9TVf6p+LfTmIYL6DDS3q
         PH76khzaxjzA6W7IYbZD4Hi66IoMPFRGJTCfo+YF1DC9COgwRvo8emNrnOpi1R5wx+hy
         4Av2otJpkj6WACqdNZrglfByvKqK3AiWGWgtFVFsloTh9DTMvlclvihXUYWHevBeAAN/
         8JyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511633; x=1798116433;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRKRIBSfhRYyy/SPIzTKzcN1qmkD3iaHOFhLHkDH7oE=;
        b=GneEBg7UUrcqfmgkiQxurZQQphu5yTPGQek5oisHz95a4MpxovwBnzhTI8J0B2X/79
         dR8nyIiBA2Y0NcW01epvFA3UIcqJ5qiZZWpIRv397RQd7ixIkBKLDYfaescBtLEuo9tG
         fU/gugzvzs91MuhuagsRgFNhlwuiexs9lLMglaXKIqDljLiTKasjFmNWGsHVn/cyuc/h
         /XKeuD2flGvSOr6TeJfWHXpuqNT6gyGTdcpPOz0DJPqhDeARh4cUT/2j5WPK2z+9wD0Y
         9fpsIZMiHBNw0GhbPOdT5SyrLL2l1Uv0FJyCEQTQaLi7Fo73zRe48Vg6NrHC27oKQeUf
         fFPg==
X-Forwarded-Encrypted: i=1; AL+hErGycBtnAZoIZyuAhkvbXt6kNlQAvxK7LwdWHM87ruu0POjE1Z2HuFGPiHZq7U+wG9ItNGwWOFyT9co3G90=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+GTlmqEaghiFhCxt7LgwPTtUB3VSvzDbCcsVimWUpjMrCWSni
	tlJSrlIlPztq8qBDPrwtAkSAfP+qr7AH3W5wLaCsQlh65J5EahjV5G/MKZ3xLKxo172RneBzTXn
	G+yEszhDH+faz2X0gvrBAOnIBavHrbZcZeG2Q0LPrnN8sSrDCCJM9FBan5mNSSfpHKw==
X-Gm-Gg: AZFdTZfGZ2N9wa6jHovy7fRW8pnK++m2eZdmPp9m0UWqcuH9Sr72OMMdVYyARt/F5I2
	v7E7QKttzzB3JDk9huNv0rC38laqLl4M9JLCPMqbJCaL5F1q7tADlabeCaQg1ouzKF3eouEL/o6
	Oxs0YtUtXEdyWVpC5tw59OlsESRZjEsc/g4REQqJZRTD7mdA+C260lXlvBUM4/3h1hvjwoDvU+j
	CnUvxXfl4kokS24LbvZOw4buqlI6f97zm5cbnFEAGaXoU4XWgTFJmjQ41bhnxAbL2m0dBT+BJiA
	+Z7KCRVp4z6dSCi5D98KMDtlhiAFlEbGDu17mS7VyjxCuJfpOZZ/Ki8fpkJYrTzBgTyhAOKG8fC
	BSPqxPLVVvFjoeZ3tQxW84wmbQEyCt5a5eUfoLKGWLmfZXvXs0HbWNKn+qCou0E30rFb1ipZG2t
	LaMatGCiJrkQ3j+6pnuxZfC4WfABjFsXyUR45urYOkZU6EGN4FYSe7bLY=
X-Received: by 2002:a05:600c:c174:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bd9e0cc8f6mr27220025e9.12.1797511633628;
        Thu, 17 Dec 2026 04:47:13 -0800 (PST)
X-Received: by 2002:a05:600c:c174:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bd9e0cc8f6mr27219725e9.12.1797511633201;
        Thu, 17 Dec 2026 04:47:13 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm227683625e9.11.2026.12.17.04.47.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 04:47:12 -0800 (PST)
Message-ID: <0377b52e-3f4b-45c1-9677-cfeb2c7d4cbc@redhat.com>
Date: Thu, 17 Dec 2026 13:47:08 +0100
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
From: Paolo Abeni <pabeni@redhat.com>
To: Alex Guo <alexguo1023@gmail.com>, Wei Fang <wei.fang@nxp.com>,
 Clark Wang <xiaoning.wang@nxp.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>
Cc: imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <179707892888.2591688.1855358136182186576@gmail.com>
 <a306cde5-ef77-45ae-90d2-cfbf9deb9365@redhat.com>
Content-Language: en-US
In-Reply-To: <a306cde5-ef77-45ae-90d2-cfbf9deb9365@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 12:55, Paolo Abeni wrote:
> On 12/12/26 13:35, Alex Guo wrote:
>> The NETC switch keeps FDB and MDB entries in the same hardware FDB
>> table: netc_port_mdb_add() simply calls netc_port_fdb_add().
>> netc_port_fdb_dump() walks the table for the port and reports every
>> entry it finds to the DSA dump callback, so groups added with "bridge
>> mdb add" (or by snooping) show up in "bridge fdb show" as static FDB
>> entries of the port.
>>
>> Skip multicast addresses in the dump, as done for sja1105 and in commit
>> d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()").
>> The skipped entries still count against the loop limit.
>>
>> Fixes: 46d6407692c8 ("net: dsa: netc: add FDB, STP, MTU, port setup and host flooding support")
>> Signed-off-by: Alex Guo <alexguo1023@gmail.com>
> @nxp: could you please TAL here?
whoops, for some reasons I missed the earlier ack. Sorry for the noise.

Paolo
