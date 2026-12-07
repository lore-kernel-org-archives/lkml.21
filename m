Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636048;
	b=BoslX1G2eZQ/Qmk04jCkXotYM3ogVv0/TG2AwDkpW8vf7C6sEhPTmwkS8qPKQ5e4cwU+
	 zsqNnS7Rct2aMfipDC0mQ4do1ymrYABYJtDG2IVV9M0JLMiTlw53sMo670WjmfKzckRj8
	 QhsUbcG2XSezWIlVnrg9k81L4a4ODvsxZJIssMaNOG2kRgq/YBIThOZq+D3ZAdUrYCywR
	 m+/ZEcD5JP+YFn9waKkuI38S2DA+MErJyR+xPQkk28ZHB38GvM7sBcx9CQqCWjt8yn0Gc
	 aToSQzulhfgXfkeUQb5WVBpuSLRwlDSKhaiYPqtR7gBTlgSp4bFnhCEDBzcHmXYxJxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636048;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 From:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+i6Lt/d6S0ICJTlmFPZKv4k2REzPer7o7GXtqBV6TzA=;
	b=ZN8uTcACVO9AwctGabqaWHNDqmWtW8GxB5qjgWpNjpQsEEWvRz59fpbQt9F1Ex9uogn/
	 tbLzUkaxe3dZ2FtOtvGSDriOA+dMfQqQ4shespLJ22ZNupxnS/8QNCwOq31UcNBZWxiZp
	 Ba4jJqlxS4hDn8rzJy7piuO7VQY9wwo7qSPpg/v46+9jYU1rq2pILv79+gigltty54Mb3
	 N5IkairZtpnpcTkMKh02FgKdbp1Lkryse9RhhR8XWTwxGSIzU8HcdkphAOzjZ32MP7IFY
	 e7Qt3dsyYFfPnvMwbytPZD2EA+xTFfTMhdEmifYUMJc+eD7/OV5KatmQ+rjYoAOHdsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hBQCENc4;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Rn9cffgp;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A061B606A33D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A061B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hBQCENc4;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Rn9cffgp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796636047;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+i6Lt/d6S0ICJTlmFPZKv4k2REzPer7o7GXtqBV6TzA=;
	b=hBQCENc4bvJ35H90o452fX88btR5S6kQk2CWkxQHfyRoTr6fCECf1USgU/Z17nwnbt8aox
	K/0gahTaSR51XVGzbL+P+U+3MS6+uQjKUwfqtv3cABaEK5KdSQJErIpnP0VYDyylzkw6Hz
	C5NCLrVIhoTS2CVtrTcWbMKTBKIarcA=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-77-jW7GHVHYOt2pNPzEmiTNWg-1; Mon, 7 Dec 2026 09:34:04 +0000
X-MC-Unique: jW7GHVHYOt2pNPzEmiTNWg-1
X-Mimecast-MFC-AGG-ID: jW7GHVHYOt2pNPzEmiTNWg_1796636044
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4cdb04d7ecaso2344891f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796636043; x=1797240843; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+i6Lt/d6S0ICJTlmFPZKv4k2REzPer7o7GXtqBV6TzA=;
        b=Rn9cffgpcRxTmrA8jjAhcPcCfvX/kS93aXxQnpgJOxKCSDWbRknMMQM6zGhXYFssUi
         FZcHYr5wloNyEzxrqq4nYd32wtekjfKfTlkK2K8siKz573d0TueogCnvC9isfKy6oaqZ
         vmWLmrXxJn+GMR1nmk4toH37glSHHH3ykXaDPqin5H/+IvBqHROuZnUHk2Tqu0awNP9Q
         yNleR3SnafWFB+3FyIX//kJ6I5o6RGnJRjOsIR/EAlFhJpCsZXPwqaekNFx7223xjx+v
         XsYJtnd1dVh/PRAaY1gFdq06naLHtzOos28oU8hR/4smZNFeAYy45lOXZ0j4FjWvs3y4
         ivMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636043; x=1797240843;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+i6Lt/d6S0ICJTlmFPZKv4k2REzPer7o7GXtqBV6TzA=;
        b=ap8OKLpz40/frvfeXqd20+QBQ3t+Mc+smmHJEsLcEFRAMyQS2BJz4YgM+BHwXpf7Za
         TODlIk7sTAYG1zXAqNefG4j/+GzEdtBHMgLa2Fj92QktG1uSpRpLVTA48f+tmKDjCGPU
         atiCuWSRpZpQ8SinX+oEGeO8Wr9fSrWwhvE1PLbq6vOw7MXnieC5n6inpRqL2cMi1VOP
         pmtFdmQAEF3ZFnIO+OXhQsWmIq9ChmOYm9fur+IGjOFVbPo0U4R28jvEQ8XjWK+UaeYI
         jGaMtXkVhhExFtwYGp04v+d380mcpRzw4fHHq1ETwuJ6GNigO6tK+Vpdgiufp+dvAKOM
         K43g==
X-Forwarded-Encrypted: i=1; AL+hErHbUn9X7oe2Oidh5AE9qLSyLhck1l3hmorTt5m8GdvHqrmOl10EwGKjeRhjczfNiQUMw4TnvTojR+nhPTI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnKhIVQioDuHu/cfkNUePToYUnbTz4pdk1fZwWeqK7ENt8z/y5
	DL0HaND4TVcqNCq/2DBzQ4kBFE7v9oIsLZXzu8EKytQrjqKWuIzMvUD7/4VJx/8yunkqlCRHPdl
	uZAnpSnQRa9tDKgsOPsiipr+dXL/7AgUPSY/Wld98fNTgoY/TOMbX6ro2IAHdrQX2iw==
X-Gm-Gg: AZFdTZd/AGpbGQ2xoMY9s/cpv48aHqQE2HkysAcezm0OFLo+TDd08sSzORn9wFMU28J
	pzQFjd3CPlZoFsWK2dNEbiROdx6xDv4GDVjrYB2hcmYPq7xc06xeHpllCfwJQEqAfUiHR/obww1
	ouKpuWSmVm0LYlnKRebC2dzs0rvvXGFC41qtvvHkA0/wZuhNK/uG6Kxf9kjLZA9pi999kFoUwW/
	rxovvv2BxkN8AzkZTAlfVg1qZ4BwnN9ZN6LMlbsEU429kIKevp3YlPdwtzlHx5yFuLwkwwtafLk
	ayyPn2MDgxRtGup3aGuqS1ILecdSarhcw/BH5tnMFdTeRZekcolGS7IIPXYKDOL/NCm7W73h5Xi
	no1yyASlR05OxN4Kg0hHLgczkdGqoNQnVKiUb70A8gIeSSDSa0w2zHhB/kuWSlfybOgre9mkXRp
	EhfY3+REHsWRpc7ZfyiGfQKGqK3oVZpysHf4fCCsJRZ+g=
X-Received: by 2002:a05:6000:470c:b0:4b7:66fb:b092 with SMTP id ffacd0b85a97d-4d1ec16d4damr19399026f8f.48.1796636043579;
        Mon, 07 Dec 2026 01:34:03 -0800 (PST)
X-Received: by 2002:a05:6000:470c:b0:4b7:66fb:b092 with SMTP id ffacd0b85a97d-4d1ec16d4damr19398976f8f.48.1796636043143;
        Mon, 07 Dec 2026 01:34:03 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8e3fsm23843142f8f.42.2026.12.07.01.34.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:34:02 -0800 (PST)
Message-ID: <97be4cf3-edad-4028-983e-e7fc2054e780@redhat.com>
Date: Mon, 7 Dec 2026 10:34:01 +0100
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
Subject: Re: [Linux Kernel Bug] INFO: task hung in ops_undo_list
From: Paolo Abeni <pabeni@redhat.com>
To: Jiaming Zhang <r772577952@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>,
 linux-kernel@vger.kernel.org
References: <CANypQFb9VpwKA2ipZ32fddoehVvn5fBKqMYGOwXPjNQ7j3N_RA@mail.gmail.com>
 <fac2f4e5-e00f-4d71-9588-a34760ca6021@redhat.com>
Content-Language: en-US
In-Reply-To: <fac2f4e5-e00f-4d71-9588-a34760ca6021@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/7/26 10:32, Paolo Abeni wrote:
>> b/drivers/net/netdevsim/netdevsim.h
>> index fd5599cd3bb9..550681106290 100644
>> --- a/drivers/net/netdevsim/netdevsim.h
>> +++ b/drivers/net/netdevsim/netdevsim.h
>> @@ -474,6 +474,8 @@ int nsim_setup_tc(struct net_device *dev, enum
>> tc_setup_type type,
>>     void *type_data);
>>
>>   #define NSIM_BUS_DEV_MAX_VFS 4
>> +#define NSIM_BUS_DEV_MAX_PORTS 256
>> +#define NSIM_BUS_DEV_MAX_QUEUES 4096
>>   struct nsim_bus_dev {
>>    struct device dev;
>>    struct list_head list;
> Please send a formal patch for this, after reading carefully the process
> documentation.
Whoops, I've seen your patch after processing this message...

/P
