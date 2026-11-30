Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033305;
	b=tAoNL0F6quy+Zdz2cQzydhoBTEvgiJRy6iVYOYh6kDvQzGJNT0hj7TQhB6nh1D2EAhnO
	 o3nY1+cCnVCEMnmSUCfi/KH1sqTPWjXXSxlClJ++LFPyxzSbMdylh3onmH4RRo27jLSXY
	 BPE0pozI5Ojw5+hXXgJjVfHF/5bQzl84FOBE1SeNE5x1q9gzwgBBQoWVJNZkC1mB2DCt+
	 tdzJD3RkovVHnAKXp2b6faQu+wg3w3WxveUqNkB0rLmKNKND4mp9X4YS1xa9GU6ACQXn1
	 9Mlu2BiJ75J50va+UMj5NdESt+PWK5uuX/QYCA+rELRw+l+1wHasEbq8/OAKs8xTpKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=NcdEKVKDPgxxVVqbw65DamAEw5HVFR1VKpERYWSv1yQ=;
	b=AAZVMhqdOia7u+GVBuzpuFYA02P+xsY9HFX2FyO2APKYI+MHfnap/FCV+Y25GozVYsXZ
	 fjFW/91eyCkSc9RwPfI/N/fSphoOpXZAYqGLcrwzRnhflvGKAJ8W3HVxt3L1k+lERg7Fs
	 PWI2HfYQX64L2Bku5KUFK5qPlcA2T50F3t/st/4VkOp7T+eW44+l9nb8hDD+e1RfE/1JA
	 zunuJOJjj0Ta6bLZmm6fkfnWuFVDYCu5CP6wGxujfFcZhoh+/nrqvUbf7AIe2Lo2tOkcU
	 6WhGmWalWXKFKaAQDXpiTVngBqYdJOh/+TLQeF+eLg9us/esYhNVrDzpOQG7ZPxdP9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=Za7rr+aO;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9014606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9014606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=Za7rr+aO
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48ff6bd58b8so1078863f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796033303; x=1796638103; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NcdEKVKDPgxxVVqbw65DamAEw5HVFR1VKpERYWSv1yQ=;
        b=Za7rr+aOL+NKklQbDmM63GKWEwCkzmzKtRhw8vEKid/DRr+iQSIyb6I9w0oVtkZu62
         tzJNcmxUoQCToAjB5Lv5LeeKwxH3x7HKbaNQTXz57ze06F4yQpsml1Knzbr1p9JOI/xL
         /eBUYcftvaTAzZXRg48Y1MpDctUZRb7SMPnMzUm+opg2pX2jI/1yJmt99inSjLR7ZkWn
         YPWV2iYLVDKykvH6tKmpqaVUnAqaPpa+b4jFuDY2H1mEt39PPk39UsSRlj/8l4ANp49q
         UA9gtjHWaYbHMQ8MvCOC+RPZ71d/mKQiwEcGU3ROznMfboMWErIVqc+rJxtb0c6UKi4P
         +orw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033303; x=1796638103;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NcdEKVKDPgxxVVqbw65DamAEw5HVFR1VKpERYWSv1yQ=;
        b=q1K5hMdOQai5CuQimSxk3PQza1CyHxawI1CsJySkaGw5r56HmDtC8+gvZJLYXfUyVO
         VT/sMLe7n1f7d8u9RSPFDssm2kHPhkI3G05r+zIjqk/HX0v7LYdNgSxwvp/eqLMUEmKn
         ++7Jw7f6e3XxoIR3ChR6DXbjMvrh2pfxBsGFKEsGEypUSRK5lIaFYNO830wi4tkw9T9y
         b8WPnLlFwgMv9QL6mZbM66CusK+KG5+AKWuYUbmypbe+MMkMA5lKu0wZU/zAOo90D5/X
         yMk8zvAh+rFu+A7MUebLTW0d/JAztrzKEOEe4o8eUETUDgdoLMOFLGhZcR7iUS6R55Hu
         1oCg==
X-Forwarded-Encrypted: i=1; AL+hErFurI0T6lzIWGzvUgJB4JJkrL4CwtHowv0GjZD3ih6OKZVnuAq/ZUE5h11vtk4hLCtXmhu4iKNXyuV7XCk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZOeuVmlEBENU3w28uRwk3aoB5Zsfo+Q9k5bcTK+60AMUnIjrl
	1AYO7NI85VMiKMaaetd4LNmZwar/4hBKaODUGTdg2q+Ga+wgczMiUxZknNo8NA3TZBc=
X-Gm-Gg: AZFdTZcsEA8PUSMBNNIp6h6m7KhTAib9nyMOgdFL8fMHHF9vqFmcTHPt91wiFYECv8G
	Dg5gwIWIOQao6OVhdvmoFs0Hpt6ZCU394CqDsuUf5vpNljMpZhazbAY7EMKQJBL2CPVgxe70jxg
	fk1tAKuhNBQ51GhirS890/I846g+4awLVwEFt3opOjsfR2cCEjZdZ2xen62tA4uzkH6HZm7DAYf
	xew828Js7z80UUlf2A1Qz6jfQ86P/M+ouk/SIwx9vxEi7F4K3vb32wgRFxR5URbTRSNjZipEFeu
	TfxFlDH6fsBQOijNlQNbFmL5RzT1vravESfn36gbTp27PmLzJMvysNkRVXA4HTqAW2AE+uicTaQ
	UsQX+c8VxPdieKZtPYf2zDpZSBWpBHLx5hfkjIKR37c4WjPzoA5OLAVp70jxrnjDtSjTNRbWwNP
	v8+wVEYG3oJk386VvfLBTb1vFKk8e161svXrJPvA1V0w45pAJbstnMINtdUbujINuf9ykjWBTMd
	9fzzD5+bHrt0juuYH1/UHkQldzBdRxDi9WJBZQFALozi3e9j7oTe0rJfdSPlJLSBI5nX1lnsAO4
	aVFpgaPKYkjrUFS+2LS2kG2W5t+tpZ6k2pdUgKYfz9S4Wuicq3xbvT45T22sqRWDV6QlKygPqMY
	k1yy0GA==
X-Received: by 2002:a05:600c:1113:b0:4bb:a9f6:8bbe with SMTP id 5b1f17b1804b1-4bba9f68bc2mr201581195e9.0.1796033303189;
        Mon, 30 Nov 2026 02:08:23 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm782108585e9.2.2026.11.30.02.08.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:08:22 -0800 (PST)
Message-ID: <2027ff78-c342-4ab2-a289-c343f0c4a457@6wind.com>
Date: Mon, 30 Nov 2026 11:08:21 +0100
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
Subject: Re: [PATCH ipsec v2 1/2] xfrm: advance the route generation when
 policies are removed
To: Ralf Lici <ralf@mandelbit.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 netdev@vger.kernel.org, ipsec@lists.linux.dev,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1795797791.git.ralf@mandelbit.com>
 <3c91d1fc49e074fea1e87a7fdb8d4157fc42b342.1795797791.git.ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <3c91d1fc49e074fea1e87a7fdb8d4157fc42b342.1795797791.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 27/11/2026 à 17:48, Ralf Lici a écrit :> Only xfrm_policy_insert and
xfrm_set_default advance the IPv4 and IPv6
> route generations. Deleting, flushing or expiring a policy does not, so
> a route that a socket cached while an allow policy without templates
> matched its flow keeps validating after that policy is removed, and the
> socket keeps sending in plaintext although a policy requiring IPsec now
> matches. xfrm_policy_insert also advances the generation before
> unlinking the policy that the new one replaces, which can still be
> matched until then, since the new policy can be linked behind it.
> 
> Advance the generation once a policy is unlinked by a delete or by its
> expiry, once after all policies are unlinked by a flush, and after the
> replaced policy is unlinked by an insert. Socket policies only apply to
> their own socket and are left out.
> 
> Fixes: ee8372dd1989 ("xfrm: invalidate dst on policy insertion/deletion")
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
