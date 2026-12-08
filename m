Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737126;
	b=ihO901orlB7BLVCT5egFRO6FAexf27ng8wc5PTkTJBEqzsw8bR0jiakMXr9kn5gVSLSI
	 Q5bV87c4F7ILsRZBfePgA3dBesUGJRPLRgQaPqBCYtViYubc/qK+aKa4/V1IP8G7Addwy
	 vTXqHjLJscNHQDKb94kfrfwL5BbEFUHtRfjwfPJ3uUiZe5PHeAQ/cur/vCRGgzDdJePp6
	 dJNPgRikzByt1/+s7dkfG6Jn9zkiPWpLjW/0Yny4dwyxPXEfWNtKjt3XXY5NQKj4dPwrI
	 auT3Oe1H387cqrYSZpPkvlIu/v0S1QZaWK5yCosAUT/rh5leF0a296FWK+svwu58ibQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737126;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ht52JUNi+A/E9Z4OTVyGP3/phwaQbh1mnY/ySf/VhvQ=;
	b=B28ID/WrdLjpJXjBQ1nP7OuOk/xR3w96smw451BJ6rlhT32P0lHVPAlBQg2J/6RdVULT
	 9x6Cmfv/8eCjESEVKt5HjNwjUQjDTxU/7mrBsVfXqj+aRpiNj9GG+TINhAN3jFcA7JDD1
	 Wfl4zhy+mW/YRMvMkaTDwb9DiUW2IBExB8ZkaifcZW4sHWRZNknFFUwpCRQdxLYVY9muT
	 x0Z9xzYEF0toILgMkdlACSFX3DzT4x40oXn1thE7SHxvdxAE/sBJC7T/j7/o8LHvYc9ia
	 N8/jKj2sOB9qTiFqLLsl65BSz573M12gwxePn30DCMMUdwy9JW06JxYlYGaWEDFd+2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AVjpOsj2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZgYuWUVW;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13910606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13910606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AVjpOsj2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZgYuWUVW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796737125;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ht52JUNi+A/E9Z4OTVyGP3/phwaQbh1mnY/ySf/VhvQ=;
	b=AVjpOsj2NVH8qS2i+O+CWMtoDihQW5uwuwCArJ6gXb9P2C9GcOJ6ZWjgj6lKsdzAxXPgF4
	MW99UegdQJV6Y00dEHmFqfzvlnt8o8Yy4R8oulwNGq62cyAa3tnB69fDkvil7UZTsGLQ/D
	1FXjJcofD2m3zn4M7UzKqRKAR/ZhNXU=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-151-wOZs64TgP--w57jE2thtaQ-1; Tue, 8 Dec 2026 13:38:43 +0000
X-MC-Unique: wOZs64TgP--w57jE2thtaQ-1
X-Mimecast-MFC-AGG-ID: wOZs64TgP--w57jE2thtaQ_1796737122
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c5276e8e301so427799366b.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:38:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796737122; x=1797341922; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ht52JUNi+A/E9Z4OTVyGP3/phwaQbh1mnY/ySf/VhvQ=;
        b=ZgYuWUVWhbQdsA7Rh+PkLcMXibRr1vRSC8XONW8S/bZ3I4cs69BrUfLn23QUaS22Kd
         lxjIj5sM3dz8aOn/j2F1tMxMOk4qMDrrjdkN+dCbc9Xvxxsa+kwe0YAcWzhUT+J/A+q6
         dmF5wV3U0JjaAPCaVnrLUTbeZQ8E89QXIDTFsQhXfniyMu36ipbhrAgborglRT/94For
         hbQ7kja4TxXvTIERB9wa6exqOL6s4aH3QTdMQrm7H/bkhNv3HIzbVY6MLOE50xcVFAWG
         Vjmh6hfexaeEoWUfnCDqGax3sMd7awEgei+nxAeudHMtjYuwrlGS0nbk164Swbx14DM9
         653Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737122; x=1797341922;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ht52JUNi+A/E9Z4OTVyGP3/phwaQbh1mnY/ySf/VhvQ=;
        b=0I7UV7nvmaIGj0Gmio4kO4HpQnAsxwyPVJpa6bzCflknS2lU+5xO3IrWrYxacaqyHW
         xyrDopDxoi9geHC7T/GwnKa8b2Y4rH2bpduqhyqmQPLclnj58IEGko8vkTEeMvrRFb/m
         bZz+ma7ex+ckxEtR5gqqVTlw+DXoPB/fY6C3+w34qobgFtniGIk5yMfEiUMkL5tUH9PQ
         FXXorXlkckfr2jKvtT7KHhdO58AIcBlUDWJNa/S23Yht5PK2MQm/RGUZcJTrdzremja6
         Luc6Q9rM6mOmnLkF6HQlzVGGmH0OATh0Azcn4XSoposs6AdoGLkQQRPGKSmpsWVkq6la
         8Fpg==
X-Forwarded-Encrypted: i=1; AL+hErGD70pT+5r5x7mOjDccT/wifCd8rmU4ywATuZVvOoG9ndBOomMpcILbqjK14yHmlYBtMW9J+j1amSWtd7c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lpAE8xcdBDmi6MbArcgBcNwy05fddH/1GSAaBj6cPL/JyF5+q
	xTTe+C1ToZvbZUfMW2n38Qim9jFdmpgxv8XJis7+Ld67QGoa2wImFH+M55y5TeQVxs2shQyBiB/
	VG2rlfrEARCEm8gm0IlPp8+KysuFqzOmXU5LW51Tqhjx/LyHwXCQnoNNnZnRELhju1g==
X-Gm-Gg: AZFdTZe1WPnPopuGXXPm8Cps3x54/cyQR3KVjh3ToYpC73KMTS48ZKvOrYnklcba63E
	yru8/myp1BUCAmUZSxV7P2/9eorQSKwFg2MngMlgMZpZe01mQpumWtieVV4y5zJBmuA7OiWtyCv
	2u0Bgr5FMlaJFeGyuN9QVxzcAwTc4+YmZlF2YLvHwbiAsmSZZp1/WRmiBQZd20XcjzYAMPJots2
	4R70P1+7eYbhMeBGFAulCtZvkJnqIgXREJwijEw0dczmYH01sWGUZuGWpryjyuuZQRW03qCXroA
	bTCqcx7FgkIKbH6cO25OK66egpYC6DjYKp1nPqdg1zofcRpXbjyd23varUGBd0A86DtVgRo7R+X
	1jTLK47eDpEoOUDbOehVGQeGidZ50uF7pvBQnSAsP3RbvK2PO19xZ36sxa7Z+BEpIyxpeUEPF8a
	QUz7mdyZjZILuJOaGDG/FbgJzpEtbxNCz6pRzsIF1SedU=
X-Received: by 2002:a17:907:84a:b0:c55:8da8:cd4f with SMTP id a640c23a62f3a-c558da8d29cmr54604666b.2.1796737122456;
        Tue, 08 Dec 2026 05:38:42 -0800 (PST)
X-Received: by 2002:a17:907:84a:b0:c55:8da8:cd4f with SMTP id a640c23a62f3a-c558da8d29cmr54599766b.2.1796737121951;
        Tue, 08 Dec 2026 05:38:41 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4def4e64ad8sm2877052f8f.4.2026.12.08.05.38.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:38:40 -0800 (PST)
Message-ID: <2adc9516-07bd-4280-8023-b21ab4dc905d@redhat.com>
Date: Tue, 8 Dec 2026 14:38:39 +0100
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
Subject: Re: [PATCH net 1/2] net: bcm4908_enet: keep the RX buffer when the
 refill fails
To: Kordian Chmielewski <kudzo51@gmail.com>, netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
 bcm-kernel-feedback-list@broadcom.com, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 linux-kernel@vger.kernel.org
References: <20261202095611.156840-1-kudzo51@gmail.com>
 <20261202095611.156840-2-kudzo51@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261202095611.156840-2-kudzo51@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 10:56, Kordian Chmielewski wrote:
> poll_rx() refills a descriptor before it passes the old buffer up the
> stack, but bcm4908_enet_dma_alloc_rx_buf() writes the results of the
> allocation and of the mapping into the ring slot before it checks them.
> When either fails, the slot is left with buf == NULL, the old buffer is
> lost while still mapped, and read_idx stays on a descriptor the DMA has
> already completed. A later poll takes that descriptor again and, once
> its refill works, hands the NULL buffer to build_skb(), or to
> skb_free_frag() on the bad-frame path.
> 
> Allocate and map into local variables and update the slot only once
> both have worked. When either fails, drop the frame and give its buffer
> back to the DMA, so that the ring keeps going.
> 
> Sashiko's reviews of the TX ring series pointed this out. I have not
> seen a refill fail on its own on the hardware.
> 
> Fixes: 4feffeadbcb2 ("net: broadcom: bcm4908enet: add BCM4908 controller driver")
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>

Sashiko drive-by, broken since day-1 are net-next material at this
point of the cycle.

/P
