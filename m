Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900901;
	b=bvg2ZHZbBc5BOH+4Mcd91O3Yv9+CdNUcZQU28G5u1K29AHALE/VOm3WcPgXrm63fpxAH
	 AgZGnM5sbuE2wQz3BilgOpKZzEWEpO/YCV1hzBAc/eHm8h4k5btc4F3ZSekay3TxSiSUQ
	 H3GtMHtCXDdK5tY8PVITpv7QHfGGa4NSzyM/HVMhCuO5JyZnX9kaGY0kbTNEZgzWXV+xR
	 yx/MVr37Wzq69E+OfwYs23IglYgkGapQ+RKdvC27VImpIjJI+EdO7/gcXOAWz6yRZgDi0
	 ncAwDhTY8DrLeQa2QbO+YHaKKLktapA0WMbZOfAa5k9/TZrYZzJD/Axs85eqyUwZNNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7wJrCK2jE+IahX8tdshkQFrQwZAKWvFzxEt/RVxyA1o=;
	b=5L7lr9jTpFcQJo9nVmYAy2FcsnTR+zBqrLKxAkh7V8lQkISLjlHgmGTERFurcEUYR7Sk
	 cXqTA0LXryqO0umNAEQpgg47rW28F086ot5iPKNXcICUUvCZmmX8eivEJ5aNJllIrSit3
	 E/F2ucIdQIgCzhLgk88S3Hy6Dn9w329r3OahwvYA1XQP/f1P5bruqAPpqwHTAJgFBwGyE
	 6zAiXWEGrsuTrdbTA5C17wQWtAdZqDhRqxzmQj4d3LcE4AJikdAQFmoTpp4o8mYY4DWB9
	 19p+ss8Qc6t9o1vRAySgjq+WxNbC7JIEaAbCiNmJ1/7pZejZXJ69ELDXQ6sV2mx4Qyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TCZAI5bc;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6089E606A334
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6089E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TCZAI5bc
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso3869614eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796900900; x=1797505700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wJrCK2jE+IahX8tdshkQFrQwZAKWvFzxEt/RVxyA1o=;
        b=TCZAI5bc2wRxnZVmy3yErIrt53et29Ua+DG+/X4n0oDm2Tso88Qv88wi+G+7mdYhRL
         oeooVfbdXYcLcp8HwrGYaMQenZlfTNAlN60GB2kAVY79KuZVbNg6KNa3cUtGX5ZkFg0f
         7uNgPbASaGHNqdbMF61aXrMEgEHfS+90PhJQZXZF2q3qB7XpVsnS/gZ0FxnBpyHHSwBS
         FwKnY4muPBMQA+NtOUjuzbRy9tXb09QZ6EmzIyhBqlwgzL0S6LnKY2zXNXnDsQ3ykAaw
         x7JrZhHX6y+1BxnXsrKOCIGs55WE6DgVwK5YKvCOECip1Es8Y9gpsDvADO12A6c/2TA+
         v6Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900900; x=1797505700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7wJrCK2jE+IahX8tdshkQFrQwZAKWvFzxEt/RVxyA1o=;
        b=ADohm+zFz/ZZ8Vq7g2HA1hSJxWqmkxNiAceq8lcjrISTTumpymVSHX2nyGKUXy3Cdy
         ekuVhfl4skz1VskSvlN7oCCosPEKQBJ+kaiQyw/wi4l9/DWR+xpI8t2gHTfOR8VM6PQj
         1L8RD/yj+6r3JPJNysg5yBKa8U+gL3nMExiJVpwL28pLoc+b/RgUJrRxS4eH9yIKV7c6
         z0+Pg4O5KAyIobeL0Toy7HCXp5GpduxCTF5faCZ4bAeqNm6dCAz2I3hGFNRuZbHU+ol5
         kcrjudUoPEOZ6rm/Bhfv5R8psJDEoUgnm3wahLhcsjap/Xc0UYyQ5vq/NieOXwzfx8BM
         f8og==
X-Forwarded-Encrypted: i=1; AL+hErE1a/q9ySPnV0Tv128g+XZXrnZMI54m2c9i05DphsD+mI+1RXoJdxuXT8yBO3CHyc6kXxXDUhifLW+hzHU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HCjzzOllfEnhI+UIv6CbLT73MfjC4FPZh1L0avlHczQ3HNfAk
	TKxzTly/k7ooqPMZlzHmOT2S6VntmH7NeeTz15D7CdWYr2tIc3WLI4ln
X-Gm-Gg: AZFdTZfwLtIsoi51wFeGTIBzT5QtRptCeafzn7Co5f+QJt/sp49lw+Zv6mbxzpfQB3x
	Xi2zUGuqM+LrOdXTHomtBkom8Nj3x5pU/43yH55Ndm/kAOP4L4HbVPaKaB65NC7dHLFmmMVV7xC
	lo+SvIvM6fTDbD3PU+ugvxe/C2NN+7vW56BBMpLq4PRijq5RI4+ot9AGQum85FS+ttd/KXfEsNy
	mAOWsUvrL8sew11Fc1t+9DcleLZ+fo9uIZWveEgMwuKcn5rrU9oNN2LK7rAGJmIdzam4/25BLt4
	g1FdYPqXjD4ddZ5CLHLJ0a3OdNv8sLZ3sI45sW0Vl+pyGjwm0lcMc8Q4K843oJigR1WsUB02kzY
	VPKDZxdVA1v6c1Wb+BgZpOhcI0VeJiZAoadVictVMVXFUDg2CYTAqA8NTbUmwg5c4pFBCeSEU+g
	7lrnrJVbYSdXLy91Mq6xZqfb+kEZutkZy+c5orkszq+zrpXRQvJXXp0DGbFFLARVQNefNurNvve
	TmAMzEZgg/mz3YD2hRWclWGxllyVuR9HO36GSMCpgXCLQRcikEeVwUrDabF2/I8FqQiiTIw7pQv
	ILfPudkwzuB1gnNGsPHBkRXx9Un92Gq6f/tjnw3dzwZXt4g3YJf0f5+hMZWVUJj/8Vjof8zo1mY
	mWw9pz0kdzG6cb/76FwFtKMGXZgTNohAf0UJbKAz+LmYEAnDh
X-Received: by 2002:a05:7022:ed07:b0:1a9:cad6:5b58 with SMTP id a92af1059eb24-1b5fe88cc4fmr4965925c88.39.1796900900445;
        Thu, 10 Dec 2026 03:08:20 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6a2b5bsm16197035c88.12.2026.12.10.03.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:08:19 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
Date: Thu, 10 Dec 2026 08:07:57 -0300
Message-ID: <20261210110758.24517-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210-gleeful-cockatrice-from-sirius-cc326a@quoll>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com> <20261209104025.84201-2-vinicius.eduardo.pedrosa@gmail.com> <20261210-gleeful-cockatrice-from-sirius-cc326a@quoll>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Krzysztof,

> So are they compatible or not? Does the device work correctly, when
> bound by d1 fallback compatible?

Not reliably. I originally kept the D1 fallback because the A733
shares its register layout and basic PHY configuration.

On closer review, the intermittent USB1 enumeration failures with
the D1 SIDDQ/reset ordering and the need for the OTG bus clock on
PHY0 make the fallback unjustified.

I've prepared v4 without it and will coordinate the DTSI change
with Alastair.

Thanks,
Vinicius
