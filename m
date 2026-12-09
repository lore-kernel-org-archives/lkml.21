Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808998;
	b=rSg3UmukXBgic9XoWB2BsGqCW+GVeTYHVYH2pjmixqcHomhiojGfxsDryD3tK1lQXNW6
	 nxdZeEjCYpRjAXdnjLel252ivSpxv582/prya09ie2kxob7L7S4Lhap3EEDWsIisYl680
	 wTKhlzW6yEfrJZm7Qea7tFRnr+dDSwiGgNltOnxFzCWSg1HAwSFXHKKPGdi66iVGFhl82
	 Jbd0i0G/nMo5ZrNE9QujxMPYqlPZ37ZvGHE5RplnLTRS/b7TmVM4S/QR2QLjEHKVplYn9
	 /l2R8DvgyxZKWddmDbPu1eiOBQFH6KT5zZBstcbwEd93tB8LNiDrk9yQH7fDj9Ia9mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808998;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Beds2/pC3rNSr7evwZHSl6Fhziv/Fd6V0xERRkOYCqI=;
	b=M7yLuIhfACg+JEgdQwoZSJYMlLGNNac8vqVV10NAtXZUNWhd3P1lzfAPR2JezoL35nkk
	 0jkx6UEq2noMeSquSf3cZZ50dGjUWx3rBY/bZAsGE6K9JEB9Ia1/dUeqdAGTPfzZZQQAV
	 3DQwaiaqz5/MPyZRYRTuAj296KTF2pMKnIlBQU3ELCnX8YljrM8qnghgx7xEDVSv11+gK
	 IG1vEaOEqca6Q4cUFtn77LcCWDVqFjxTJErkj9U045AxL1OnlqKOw0H6m5sb9Oo2H9vAn
	 sbrYjgImgxe8IvS9312soRiye6ZofBCQNMEADL6lSG7V0k71y/bgtBDIcuW+mfFzlGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=icJZgCUr;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GRhV7pap;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508ED606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 508ED606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=icJZgCUr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GRhV7pap
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796808997;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Beds2/pC3rNSr7evwZHSl6Fhziv/Fd6V0xERRkOYCqI=;
	b=icJZgCUr9/48wdadT9zNYNPJAcMALUEBwkZrDxFmr+67+SCpYeXJYqChbcqpk942jHoppf
	RVoOwpin+/N5FgNNP8awBeTmS6IROh99JLGPGy4htmtjHY1ijKSQ/zGGPmF7Nh3UWa8KgW
	QH0dWzou/24NxJvIGOXSWtU5g4yE0NU=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-628-68SyzpckOJeEM-5rq6D5mw-1; Wed, 9 Dec 2026 09:36:35 +0000
X-MC-Unique: 68SyzpckOJeEM-5rq6D5mw-1
X-Mimecast-MFC-AGG-ID: 68SyzpckOJeEM-5rq6D5mw_1796808994
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a204ac318aso2724195e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796808994; x=1797413794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Beds2/pC3rNSr7evwZHSl6Fhziv/Fd6V0xERRkOYCqI=;
        b=GRhV7papdbw8aPxIGaZ6zwy3H2YQxMzYHeeKpe8HihTsK/j0fv0cCSE1UUWkkuknj9
         vRSlytgerbhYACHGTiRPwHgBkH2eesK0nAZYWmv6SyvX+hMwkQpAkpmrI0qSFNDTTrB0
         tL4wezS0ZvVBo9tnmmWC6/jkg1TV2oxq3Isy7Qf2vR8fos9xdAZl5uZ4xq1mI0GIyQSm
         qoee6YtUhtBhmlUQoNnpFgxv1Fq3Pgnmdw7uOu/xg1QoQBBhWCxYW8dYegv4pXCJecxb
         IPX18qvmmY031pW9PjT40ACwHtjavW71EDo4L6P0Xtvll+aFkQlsY/Sgs5kJjHXD/fgQ
         dJOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808994; x=1797413794;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Beds2/pC3rNSr7evwZHSl6Fhziv/Fd6V0xERRkOYCqI=;
        b=x4ryLMs8vY9CgmtqVZSxV9uxHmwpgQqEy/5uToEbjgQC5qnSzSnySdykLV4FomVYZc
         ClvEzVtkM1dDzR6fx6sf2WQW1AIXJwP4jZG9bVpV56fG2k/bBk7I8DW88YaeDx6dwZC8
         /fOvy1Wc2xBL88/0TrE6/0bO9A7f28RF5pAYJqQedm9ubcxzcnY6c5KqLUfh8RLSvgkZ
         PeU+o4To5UlTGReXVgoByigvHs3FlRUFXVGageT9Vrg0FnAFbzuV9OlW3bT5M1+8D6Ce
         d6Bifme3NYMlwjdUZ8+vifj/yO9UZC7uI5PxLDk3jw5gYrwsI7YH4MnjcXQx2+p18rPU
         Pfpg==
X-Gm-Message-State: APuU4Z9ph8/k2tapuLPvIpTDTP6eRlBP7HFU8nLDV01pUEw60YghXLsn
	qjyZimbi4pXROSw5FEMJr+rF9Gg+TuhgL5y5Zity+jId8lEY4wmfnbRWrdlfNyxKxoBFYCdbJnJ
	E1wQXqXa+Gc0C6jd/jXCMeZcPlOUbtuqpecGQUa79ffn+lYxfW0+bez4u0V5hPxftNw==
X-Gm-Gg: AZFdTZfScukUgWddJlar4vEoPkwa2Po15irOfFCgz24y1bsMcdsAFHhhX074p/Tb8dC
	ZESOJi7qwy95I1HkBczYwPnGuROfDGMiN2YerIeIyDHmxW6oo6bmGCntEsVI1JGycScyqR+h5RD
	nZgwL5K6R6cx/aa6kbpXOqTGfkHGeW4cZ73Tmo9J0kdKAVcUG9gLOwd6lp21Bw+pRt3aes1nZis
	hQm/VkobkNtDzhf7f7fpiT76vC72YlwlKe4Zirwi7njeLf8+0KLJnsH5TIqiDAp3yZ8Xu/mJamb
	HWAwOmVJ0xpZEgFW4jy1Xm74zJIgu7X1+kfgq1oxIxka9vdfnzRQKzmt5vMxzE7F3ZAOmy5FE8V
	1FjKyPgZxF65RrsXL5dd7iAlX+aO+eZbNdlRnOX/cb0fSK1dvvkUzsskbHxTbLHB8TROeIAUX2L
	H//Ui7CzksZ0aYeWkFJY5dfmLV7tgcextfmMoIrKC+djg=
X-Received: by 2002:a05:600c:8b6b:b0:4bc:aa2:3088 with SMTP id 5b1f17b1804b1-4bc0ecc4d49mr43628845e9.3.1796808994305;
        Wed, 09 Dec 2026 01:36:34 -0800 (PST)
X-Received: by 2002:a05:600c:8b6b:b0:4bc:aa2:3088 with SMTP id 5b1f17b1804b1-4bc0ecc4d49mr43628405e9.3.1796808993808;
        Wed, 09 Dec 2026 01:36:33 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f1e9e8bsm28812815e9.4.2026.12.09.01.36.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:36:33 -0800 (PST)
Message-ID: <65633436-fadc-460b-aaac-eeda7b8e653e@redhat.com>
Date: Wed, 9 Dec 2026 10:36:32 +0100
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
Subject: Re: [PATCH net-next v3 1/5] lisp: add LISP (Locator/ID Separation
 Protocol)
To: Vincent Jardin <vjardin@free.fr>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Donald Hunter <donald.hunter@gmail.com>,
 Nicolas Dichtel <nicolas.dichtel@6wind.com>, Simon Horman
 <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Danielle Ratson <danieller@nvidia.com>, Willem de Bruijn <willemb@google.com>
References: <20261202-for-upstream-lisp-v1-v3-0-5106ead913fd@free.fr>
 <20261202-for-upstream-lisp-v1-v3-1-5106ead913fd@free.fr>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261202-for-upstream-lisp-v1-v3-1-5106ead913fd@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 15:16, Vincent Jardin wrote:
> +struct lisp_dev;
> +
> +/* The UDP sockets of an l3mdev, shared by the devices that use it. */
> +struct lisp_sock {
> +	struct sock		*sk4;
> +	struct sock		*sk6;
> +	struct lisp_dev __rcu	*md_dev;
> +	struct list_head	list;
> +	struct rcu_head		rcu;
> +	int			refcnt;
> +	struct hlist_head	iid_list[LISP_IID_HASH_SIZE];

I forgot to mention: 1024 buckets will yield to a quite significant
default size and could still be quite little for large deployments
Have you considered using rhash tables?

/P
