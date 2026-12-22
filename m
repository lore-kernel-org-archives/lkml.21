Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963576;
	b=sbtQ0JoA9y7VLeX2ffduhzPJeeO6Yv6oV0eugvyq2ILja/ez6JQ0cAulidR0fk2t/Ib+
	 qPYamZ54SrUEilSDEOvJOWOO0n5b4LeAyAe3H+/gcXHAUIWAdbl3j6EZyd6FUP9vRBnpG
	 uzd3xgmzMWD+9au84/2eUmoVbFc3sbnAr6hSZa3Oq3d6iFV57rNopUy6wdLu2enLLPmRO
	 8ujCc0t/2LIlwpB1rQoRld9Vnw40S7yZ2GxHtB4Tp98SRavdpJFs8XBYV4bV8UEHGl+nz
	 TddOr8QcoymZhy2wWsByJPQHN6S02lhgg7Vp8+FJBuk5WeMNHU0gxlPIJaVGc9sJpNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7Gq7u/JgxjdSfu6qRXbS6HBeXXq1aUcS2tk3FxC7L08=;
	b=aO7ZL/McTCln2NaHa9q/SEYfEhlBXn+p+Zu2AGjoK9ZiVXDETFm/oWyfGSk1G5sXBA0S
	 GO9qh0O4ONkPn9YYxAWPjdB93jBYcJE3jBZi6gGLgx4xa9N56J+4+e2z8Yq/DTgLYYoNM
	 M6aqtG12sWRmx6yKz9L0I0jsUJH0PToOpHcFhaYjvU9DJjbOLbPfzQfW4q+d/CfXBRb3T
	 X6TI4jXr9EVPDfT5WlCtjQN2Qr/KsOmQlswQ0DcqKDfO4fqkf54ehT0ZC8aKP/6kce7nO
	 qLa6LBnn23vuVdld+ZL3GYRanCSu2bLAaWbvGwGEHhqBl3W/9FLclIFX+Ue/wlE9SOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lA1vkWCn;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E97606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E97606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lA1vkWCn
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa699ce1cso1963269eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797963574; x=1798568374; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Gq7u/JgxjdSfu6qRXbS6HBeXXq1aUcS2tk3FxC7L08=;
        b=lA1vkWCnHTX7MHGNTn/XAO7Vrivfa0uWJRAHGb9vxC4OBOKpUlf6eo9P9oqd31lUzw
         oVT12ypaV5fV9lOKmwpYf9QF2bjyrh6ygG9zC6Zau8GLqsg22TeuAU+y5zVHafowQO1+
         zwOk4Fa+DQF/waOJ/YZ06dgTqQWDkxfM+4lE1GW2XfYmw2JC9oqsL4ryViwm5LR0JybN
         mAybcjjvMz3IjNfHsSr/N2XP7ea6WF+e5FlPXa3ir0jSsqLppuEzadosrcpfEtWJMayJ
         hCxHi1EfLk+tvPKzXFcCub152EAQMYtyOjF7NgLXGe2rr4nrp7CxeGEacU4EcvPKmm2E
         Emeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963574; x=1798568374;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Gq7u/JgxjdSfu6qRXbS6HBeXXq1aUcS2tk3FxC7L08=;
        b=VCFJFGlU65TsbezWfzvVI9JbUa5VlGkJwI9nqmpoV6yhqiKK4izYolSorMsgvtTaBX
         yMm17xsmocrdienP85vg1ybvh3Z8v751KfKS1AaQVGpU+8QxmH3BrTxn+xj0Jsz8CLCT
         pQHKSZc2TCKcCajCL8Zn7pjkLFxe9QzFqpit6ON/dm07NgKqGvE20gDYOWWwm+VCM2ak
         fuzJirsrs7tg0BAIMtyKGqVqXVA5f0aWrkLVfnpiR8Q8JASJyEuCv99zC474ZgN3Qk9W
         SizcY1yb81T6JRHmzd+bZ02Z7XqpP2k0VitEBpZOjzbDMVTHUJnuTAe+yjmJGW2wDCfp
         TQDA==
X-Forwarded-Encrypted: i=1; AL+hErG74Lj4IhzBBgfcjhpY7s8BbAg42YuCkxusyMofoG/iNjNEirWmSzq/icaNDTxuzlDvFsLzG//p9x6GcQs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRu8FsENIXzLKzm/IRgTrut1Evy4FECsBO787iEmw6r8gcBOzo
	t2Q2U0tOboa4Lv9ImZg0Z7/mj1nVLP5Y9GATKWZWW5OOX41/BX7HSVFCpg5R341bib4=
X-Gm-Gg: AZFdTZdkt9TYxpn8h2K7OVDV3BEqdA1unyHlNdp6kUurJkWW4xck06qwMbjDK4kAeOP
	AwT4PW3/Kx3cKRQcDkqDEu5xlpsjjlqgSOrq6HxpoyaQrVLmQ2by8+4LFpI0d91xKprJdfEyZNE
	UkzRqWJxXZ7SdtuFQovCIBEyggR5PosnQHhBgQIap0u429tdDrY5femkG/CjZEcqZZs8xFzSgQg
	DFGc9Y9WHh8wVHx/y7MP7AG8SCdO47pi0+kF4PTm8wj9ARSxtFho/eXlmiPWJ99hW4zukmpL0vW
	kb+Bh9zaWmYXug4KC/5g+XDIJ1JwJm02JIK0VVCUoQH4v2YJM/brTSQI/axJiB1ZWg497HKPvCG
	Dvf2v8KzmlCQtcnJ5RpijWDM1yT63cTM9dB2iJbtlbnvqOkO4ApwmJWYBi6oa5ZG6+kD1sByWsN
	vEatF9s+Urg1SxQYvD3wMAR55BWRUJt/b93u6jEilZrhMkY91BnqY7RmVXDgUli0IkxiI34r+X6
	Xi5tDtLK6UMlSZT3cUCfPR0PdoJl6RaJ06baCjWEYljnW5CLb0H0KzZbX+zkCETaiFnj/ASLaHz
	4hvFStjv89nFxspqvJAzvsq5bq5aTtH/kCV8TlKgtwwfZTn4lXBJYAhjxmmybRiPIRagzDyn1NU
	HBg5xxaMlZ3BbDm1DTEUb/1VTmKeciU25mKXyJpMuLE9thd9wdOAIyRHLzSTXRM7xuxoVQ5y3bU
	LTC8wyZaAM
X-Received: by 2002:a05:7301:9c87:b0:38a:c7c7:8f5b with SMTP id 5a478bee46e88-38b27880cfbmr3410139eec.12.1797963574427;
        Tue, 22 Dec 2026 10:19:34 -0800 (PST)
Received: from [10.61.97.38] ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm3059975eec.0.2026.12.22.10.19.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 10:19:33 -0800 (PST)
Message-ID: <492f29db-aded-49be-9133-c07daee38cf2@kernel.dk>
Date: Tue, 22 Dec 2026 11:19:32 -0700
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
Subject: Re: [PATCH v3 0/2] io_uring: prevent mmap offset collisions for large
 zcrx and pbuf ids
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
 Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261222181655.5280-1-ndokutovich@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261222181655.5280-1-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 11:16 AM, Nikolai Dokutovich wrote:
> The two patches fix mmap offset collisions for large zcrx ifq IDs and
> provided-buffer bgids.  Both ID fields start at bit 16 and overlap the
> region-type bits in IORING_OFF_MMAP_MASK: mmap() of the zcrx offset
> returned by the kernel fails with -EINVAL (and some larger IDs decode as
> another region type), while for pbuf some bgids fail mmap() and others
> alias a lower ring.
> 
> Both fixes keep the existing offset format and cap the IDs instead of
> widening the encoding around IORING_OFF_MMAP_MASK:
> 
> - zcrx: every zcrx id is capped at IORING_ZCRX_MMAP_MAX_ID (2047), the
>   largest id in the contiguous range whose offset fits the 11 bits below
>   IORING_OFF_MMAP_MASK.
> - pbuf: IOU_PBUF_RING_MMAP registrations are rejected when bgid exceeds
>   IORING_OFF_PBUF_MAX_BGID (2047).  User-backed pbuf rings do not use the
>   kernel mmap offset and keep the 16-bit bgid range.

Looks good to me, it's what I had in mind when I suggested
simplifying this.

-- 
Jens Axboe

