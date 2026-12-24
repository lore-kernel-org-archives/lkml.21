Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117228;
	b=PiyIr+50xJ3X/IkqM59cccXClQ011IwIXZeo+pwTkbX3ySrhu4/jjwwkGhKSWoRlUl7R
	 2jlEZ9kggdptpK9m8U42NQ7hdDS5Dro7zIoZBMtAO5Y4PJc0K54UpZ8gqEhn9naBU8NEM
	 Dd5XyWR0dKKz+Peu7coM2BNNJkYPlJxA1M8HiEjL2BtE4Uq2JzAlmNlQzVs9yvY4+FRJO
	 seNcpxP+yWFXXL8/JAzheREQSB6bG5clFRoB3/1uK3CJHQED4Mm19+f8Fu04HLAeicvkV
	 RAbFDjuEEcuqNVb3BF6bo+CRUNiWIwCsRD7K7ICd4QfbsSqhqtB/1DiostW8Tn6efSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SN9ggoJNh38cqWGCrvybky31gzMalhrpbjZ5AuLv/Mw=;
	b=jBbDBdtRBBhApCCzIbYc3Cm14zWRwVQXkdYw5nx8nKZ901hgF9r4jegrSfFNH9BgXMYL
	 EadBiScEsom8wTPCmQRtGQHB4Y5Bk6DARAY13QHafs4QckOIAmbIFMsUyzt/x/9kngwq/
	 tHaIFWevstgG/Mq9Ohl0u7Zb5kPUKgFHiBIMDzjbWj53GvNhSC7I82ooEvWR6GKK2KUJr
	 /wcQ/GzPVrYP5Waz7ys/t3rdNZ59cvoYJruCMKGCSfX40JEZX3jAf9CLvobC5xIzhJ2km
	 52h3hzFGD1iP4rzTc238UaZ3zjf3Dajn7w8K3H2Cq/bhS/PaCoMreRCXUnMZJrJk9MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=i5yC6N1e;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1438606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1438606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=i5yC6N1e
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c566b9e2899so452844666b.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798117225; x=1798722025; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SN9ggoJNh38cqWGCrvybky31gzMalhrpbjZ5AuLv/Mw=;
        b=i5yC6N1eXTONhSy1f6e0S0FhbhGZDcRN1ObriCWFXtbFomV/dYgzM91JWn4XoROrIF
         zeOO+68GKUWGuGFXgt0IKJ1dpsbRBujh9TP3z2V9UQOqIXtlZdRtFznLyiVjAUBmLYMl
         sin29iY5o/ak1XEfkTnoFLlhhb9QQozeh6aaqirU+hulW2VEZ/83F9uhUh23eVBMoVT6
         /n9/5n6cUxNAq10WuBudzEiHnZG7nr23Ajuu66lrcZu+HMdACwu//XeG5C7I2P+fIvIz
         nX/ZbTZhBqfd8qE+ZhtOPqQQ1a7BSSUtb4jujnRnVf0IHzWNBVMvsG2uXSCLE3R9PSuC
         EQgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117225; x=1798722025;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SN9ggoJNh38cqWGCrvybky31gzMalhrpbjZ5AuLv/Mw=;
        b=gYjsR/95GWK+t2uZJnBW4fqG/hOs4utz7zFqcAvXIuHlx71Y8nuqMPLSvY3bT2uLVR
         elU7EgZBWJgL0xMIjNVQHQOJwuHvgsiZRoAN5waCBNfWen9Ufx9Tb8F/yw9NE/SewsS+
         o36YmNjy7O8nZyZaXPae4DuNGEfLK6VNSApaXdFVumvmb3CckOpsjFSbZdxfarovcxis
         P5GFzXYelXV8CDrc9Us9d/rCBGMDa2MpRuYGL7RWzywU9KJpdbhjGXV/ZUjrqoTVEnkB
         2rKfusGK2dpNNqfO1ktHH25TJ7sJD9CX0kMwODLe36FZO6aSdU0NPFgZWGFU36qC8/HT
         llBA==
X-Forwarded-Encrypted: i=1; AL+hErFGwivq2sWlzXrl9mFUO6wTIoY1H2qsxZ6z0r1Ce3USXOmmABB0ffcLEBFgWkmMnYZpxxmlph60itD4CRI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfV5Abwn4PZTkKXklpeeLsKFEe9aEhaXmGMq+qBQV9+FYsrGLP
	FJ33+z7lk6+XjPX+ZRRaDUiHFMWD5m4I/wE7NRfbX+dakRH5Sh0YVnF+9DKFGs2rkw0=
X-Gm-Gg: AZFdTZcoRTNu18WV80S0aADzkNwd2cbOmAY2j9RYdQvmreFL7O7qD1873PgQsuieMX0
	Keo9SFeuxV1tl6/8i3tqNEALWpgbDcjB/EthLdWdIY2BNUxH8k2a7HODuYZlrGpCqR8DZE9wIq0
	UgmIUIle+Bht6lu+fiUhyXDXWF+0h4sFeQBopq9Jf2cI8XM99uVwKSWMn9qoe71OFt5H6Upscuc
	w6uo1B7Ap5jKp6JNAiBhwmBSKyX+MC9EqmBTd09bwmvK7ibTPgO1iZy6LjSVymL1Ipe2NpF/0s9
	VKY1FcrVaRI9vWQl8+QcbjOUB4v+g5qA3kL4dC3vA8MPoJWF2Dw/cOG9EqTGi6LEOYesSBXE1PD
	G46qpzR5msgIFgdeeBJ6OWexxL8UzLUnfA51yrKRmq52AnJXrSYiPTMBpnfY6CHepo5PALFd08M
	/bAlK/UKVaQP2zP5vNfmt5wmhiFXRTVzTkrPUpryoPxzMDxiBQn9+jO6hB7pi5KKupZNYuW1/ve
	5w2CuafhSNhqMCw7a+NSsPI8M5weZQJJDhMnjflC20n9eSD/WmOVOMTmNW+nXfCXg0U4aGRi3AQ
	fd2JC99CpeIU4srKqo8BMjEtqprR7od0wWBkMH5AxF+KiOUTW3fpaU35nKp+DmA7lxLb3oK2fd9
	rh9VXvVyv0SMlNBclCavNUA+dD+p4J1k/Nbtxuc0EV8DTbqlh7VnRvMJhPrcsPCvZ4Cl0BC0XbT
	FCpQgjmsU=
X-Received: by 2002:a17:907:96a7:b0:c52:6163:706f with SMTP id a640c23a62f3a-c59ea94ad94mr559783766b.45.1798117224896;
        Thu, 24 Dec 2026 05:00:24 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626ff9dsm13043746b3a.40.2026.12.24.05.00.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:00:23 -0800 (PST)
Message-ID: <e5cd775c-9bfa-495c-affa-67ef5c9b61d5@clyso.com>
Date: Thu, 24 Dec 2026 14:00:18 +0100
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
Subject: Re: [PATCH 1/3] ceph: move the MDS reply result clamp to a helper
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261221134958.810317-1-max.kellermann@ionos.com>
 <20261221134958.810317-2-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221134958.810317-2-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

On 12/21/26 2:49 PM, Max Kellermann wrote:
> Since commit ec8d583469ed ("ceph: clamp MDS reply result code to the
> errno range"), ceph_mdsc_wait_request() turns a reply result outside
> the errno range into -EIO.  The async create and unlink callbacks read
> head->result as well and need the same check.  Move it to
> ceph_mdsc_reply_result().
> 
> Cc: stable@vger.kernel.org
> Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
> ---
LGTM.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
- Xiubo
