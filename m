Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171015;
	b=P/6WOAQldQMdfcsCanrbogxug9f77Sxf/06DZcenGo/S1pcmxFa8xziFBvjgI7kfxzer
	 kpt47W6fqkayl/Md2gH3z/B58xaY6UPxhKkCo7vJMste952EVxq0M3bgUCFA7OXUEqPPB
	 YNeRrqIYe3VvH0R69rn6gWYvXiAEYYcVZNvXx7IvSIR2IGEoRELv4yTfYUfLvlVd0AW2y
	 MyGZ6c6J1Y9xgo/Yj7y16njV7gdY4EIFgAMIcYTa5G2sxVBagCU6LgOmeDIpf2TI/jeQ5
	 K2yCi1cZ/Ks9oRaRxLygMeGBl089TAoAXCGqcPWRmwfq22Gji/i5Im76hgjUoE/QuPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171015;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=t83541zzjl7/O17u/knvJJkFPla63LdGTfaIhnkD3sc=;
	b=NfsLukVQ6KhmSQdUFmXsqIL5/UMQlguHxembOE29tspWrKOHCK1XtP9Bu5CA9KxryA0q
	 BBspi53E/hETZswyVzc9R3JRc+zKzyesrA3NlmP3YfzRfhdCHeaowC5tYg35H6dif6QEn
	 omsgALyHoWliilQRUppR+iWUsCT/i23TPWp/vLzRzUvy/eKPtzHFA0+y2lYpgwxdBdmh3
	 hIiAwCx9JdmpkZqWanRUQGpgttje6VYpDRjE/A7qMRyii8w5qmD3pxmV2KEmZ0CKqmkKm
	 JgU7j/XTb8FAHb0IhWZxmGCKoC1QLUfFDe/HMUbvruI74sltlqiIVdUfp9OW9UwJQaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJcJcaJ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D2E606A31D;
	Sun, 13 Dec 2026 14:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJcJcaJ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B05C1F01565;
	Sun, 13 Dec 2026 14:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171014;
	bh=t83541zzjl7/O17u/knvJJkFPla63LdGTfaIhnkD3sc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=kJcJcaJ3GWGTnZDWDZUz7g5H41S+lGP3Wnpya2//a592m4Ggc4CS4dgOQLNUwiBVj
	 wa/e01MqARjVf60RinQx9lpubrDIBuCWGfyZZzo1G2XdHhleTMtAnSU62ZoD3dTYQu
	 ruFyVvs+3uIz5n7ur593CekP4GKjq4qswDO9NtmloAUpTk+45PbmH4xj2nLa1/l803
	 zPOt0AJRSGwSgzeRr+lErciLCl7qfQLtVh1Ey7mEanWo3hO++eZcomBjinK/8qifnD
	 GBnd/hLgEV9lgMKphs8dhWZNnapSUMg05t/bbwtbJQNyZzaUxWy9ZGBT3Bur7OBrKF
	 2OyvZzGI48JyQ==
Message-ID: <0098502f-8598-4d8e-a6bc-35441362c87e@kernel.org>
Date: Sun, 13 Dec 2026 15:10:09 +0100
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
Subject: Re: [PATCH 4/5] ARM: apple: Add S5L8940X (A5) SoC and driver support
To: shashwath.manjunath@gmail.com, krzk+dt@kernel.org, conor+dt@kernel.org,
 robh@kernel.org
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
References: <20261211-b4-n94ap-dts-v1-0-01c7eb3459b1@gmail.com>
 <20261211-b4-n94ap-dts-v1-4-01c7eb3459b1@gmail.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <20261211-b4-n94ap-dts-v1-4-01c7eb3459b1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/2026 07:53, Shashwath via B4 Relay wrote:
> From: Shashwath <shashwath.manjunath@gmail.com>
> 
> Signed-off-by: Shashwath <shashwath.manjunath@gmail.com>


...

>  init/main.c                                        |   93 +-
>  kernel/fork.c                                      |   24 +
>  net/bluetooth/hci_event.c                          |   10 +-
>  sound/soc/apple/Kconfig                            |   14 +
>  sound/soc/apple/Makefile                           |    3 +
>  sound/soc/apple/s5l-audio.c                        | 1046 ++++++++
>  sound/soc/codecs/Kconfig                           |   17 +
>  sound/soc/codecs/Makefile                          |    4 +
>  sound/soc/codecs/cs35l19.c                         |  408 ++++
>  sound/soc/codecs/cs42l63-seq.h                     |  394 +++
>  sound/soc/codecs/cs42l63.c                         | 1220 ++++++++++

Sorry, what?

Best regards,
Krzysztof
