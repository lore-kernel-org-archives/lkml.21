Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290817;
	b=eHUcUwq8nwoZIjrgXIIhrFJ0bHfT5OYieSi72wGphicb+n9XboUNf4KNJVGIP9M1P8tZ
	 Pd1pMYUE97CJynNb7cmGFuRR3KP8WbkRYg3Hq9BcuZBaDVBdl0Ph6a8p9BjLuXj96V5Sj
	 1VE37MJRskhJyEzf/GbC4wG30Hvqayyy/yWPnqWFB8oMvxVQus/9Prqzz5MKJNhVzBWI0
	 JgpwBpbXpOVJ+dAezT7P6pCXfqos5JRzJsTyGl4eA6+FxxzMik9w31qbaPI2rm5uEfvlk
	 8BpC8IcrAfYDoDQsMwuXHQybmGM/aEX7FQ4hUbwHhuRnQe2Pq8/KQn1apbG/UYJiFbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+JXbsJz8zutJBBoi6nJj6LXYWdH7Lt10+uEHN7Dr4NA=;
	b=pNygeKD/6x3Yh756idbSw6OrFg4bDeeB1qJ1hd37BtGUVd4Gswespyja1Hq49u1HNlwn
	 cmooJ4P1q7hv/zj13q9Pys5SH75B0Q0Fze+Ay2zVxfMFnty3e9cGFG47iFz4r4AI+6XWJ
	 jKLFhLywzZLgfnHHY27Zw1ZlXOFWC7iDzjGdeBQ7W69NcFxehFNy5skLRS7rCqtqkj/Dt
	 XCUfRar0rAO9EqqabzYDOoOY/VYXDMyb8dBnaTTHXK0S98/DCkYuTVm6nkgJiBaqp9nxv
	 y8JFW7Axhh/inYrqR87bRf3FYt14u9YuT3i7AHvoH2Df2S+nQuaUPjV9pb3LcU9QVJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=hdZt2KFy;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E63606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72E63606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=hdZt2KFy
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb995ade6cso11770605e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796290816; x=1796895616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+JXbsJz8zutJBBoi6nJj6LXYWdH7Lt10+uEHN7Dr4NA=;
        b=hdZt2KFyY13IkVtbOLXkEb7PlODGNL/UiV6lqj+xibC2Flz5E/R6xr2nOyDkktjIEH
         FQkfR+9BIDw3hEwBk7ADVCeDCwLOJ/X9C178n1NAf6BH2fmd27msDWkXLA7kR0aPsk67
         iLODyJX9ChE0EdPxBG2XpiN+Qe1ME2mWGH4/wbBHczOf+7B3G9267vhHG2q/zW/mhUEb
         mc6cQHXh+WARcv1B0fRA4v8wdYfTVX1lcahafgEbGE5UDhRUwRuzF5QthyhslM6sP/+M
         Gkvct9WhHLGtBYSfmJ9rKRzdUWmgGdlVxJz7PNg2lxp2PP8FErf0yKeHk4RjCQLjYRiG
         Co2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796290816; x=1796895616;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+JXbsJz8zutJBBoi6nJj6LXYWdH7Lt10+uEHN7Dr4NA=;
        b=R1q6SW14avujqDqYVi7kG3CIA2REUqVlRUkI01O1ChzQytbWmP7zZ6kD0Xeb/oNiPI
         e1g/KRJEP7V3hISUd0juKWvEAywQL/taD0lnQYEaiU9cxju4MM40/iiwzFQEXnMw8vgF
         /CUM/HTpP2YFNniZB5Thxzb8gzvUKDcveGWIajolAbMUD5F71dEE+zEO+aj5gQ/iMYVg
         YJ/OUaWQ6fsFnVA6QDIHK4UZ8oj5wILj2pIgPLOkLVdRE03dVDsmhGVqP4a2yHeKpMhD
         BRbqwrnaBv0jne4atwsPadhWGCeiAGs18RUWiIsLduOVT/zX2Qyh4brF+xG+hz+gauiN
         ZKag==
X-Forwarded-Encrypted: i=1; AL+hErFaFXlhBJj38Ix7qqO/3C1suasdiwJTQDmxP99HRVjg0dWmK+CMhtFB1f2WT/Js5Hi/AYVCI4nGy7wKhyQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cn5R3mqcfVY8BKqY0WweA7DW1q1vMbOcV+VOboqVSUIySZcn3
	oGaFT1S/FB0g+tMmW5UtsW4Lvx1cHMSzaTYpPJlh+s9G7T1tPr7xYtLbnjnR6FPoZjQ=
X-Gm-Gg: AZFdTZdsRFUAJTxQ10Ue0RoJWEnyH+iEVKtik5G0q9tRKsgrJCY+lvMGft28KuRpAUN
	qF1MgrcpIbgPHg0revINepD7NLtKfkOMIwn0YUvmUcisNC4tvAiyD7t6qYi4TFHjrcSagQnGxkO
	ZxK2ihzv4LkSRb87k8qM/LAgsRykshWF41p5cRrqhilO+IJvGKgEVg5/mDosSUTWNG1DjbMtlDA
	ZjXhjjcZasT6fTnI23lmq1lfd0yYoTqaJ+jETnG9/5blRteGX9jXtII+KXsWbZVJXbehgiRevL4
	lnrWQyDrH7TQuuvfPIx+Vvq3ZIhzKFTIIfrqo72aYzgIJSDoRuSAU9TE9dr0eGsPtFnsEJCZVu0
	iG1c8Lx+3+vUI9T06RQ/RZp5BL3su58nm/N7/ea+3CF4qEhcTKJNYdOG6ij9FTEYYBY4kkjdqt6
	c5aeLGbkxD/AgxxnwmNqcaRKJMS/kO1Oj8QclWDFMuEVcaHpLKv9lUISVPGHOmC3IwhMXJ5zy1K
	C25p8OzYh1kRdai1k35APgZOUbprwYQrX+QX8dJodWwrm37b3+WhVqdn3u6jlYq8fA8PYHSwB8W
	feu3VdnnGmCz6JUESkhzQ4pU0kbwCqTleYBxBdTqEZx0Lmms4/R17LZOaSi3W2zVYuWX4jNjKMW
	q0QUA
X-Received: by 2002:a7b:cb42:0:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bbe2ec4eddmr11993775e9.2.1796290815881;
        Thu, 03 Dec 2026 01:40:15 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005543esm66182145e9.5.2026.12.03.01.40.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:40:15 -0800 (PST)
Message-ID: <46e0e7bc-a521-464c-83ed-5e119696064f@6wind.com>
Date: Thu, 3 Dec 2026 10:40:14 +0100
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
Reply-To: nicolas.dichtel@6wind.com
Subject: Re: [PATCH ipsec v3 2/2] selftests: net: add a test for xfrm policy
 removal
To: Ralf Lici <ralf@mandelbit.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Sabrina Dubroca <sd@queasysnail.net>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <cover.1796200887.git.ralf@mandelbit.com>
 <1894c17e6f839d233000b58186131d442d3e9672.1796200887.git.ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <1894c17e6f839d233000b58186131d442d3e9672.1796200887.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 02/12/2026 à 09:52, Ralf Lici a écrit :> Check that a connected UDP socket
that cached its route through an allow
> policy stops sending in plaintext once that policy is deleted, deleted
> by index, expires or is flushed.
> 
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
