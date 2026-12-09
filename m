Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810865;
	b=txLHlWPRVkridSWNrYNQMlrktUy46kxsCwRcJbvMNpIPlzJgvbaxsS7mKGzojA6lCQeX
	 CO3kPpEDW5n06FuA2EkEVSRjsJAEbYB9yn/zfmDKf9kzNMpkC8ZxM6SfTJGj5JfU9c3yG
	 fKX1IppWAbDcRnZn/evPLDmWKk1eDNMqLDzMeuvlOuhoF2KdLuQVlR6XBTrGtMxKeiJL6
	 ktTW8z6rqZqN3aGEaWDXB6IMAa3/Oa3eWTjtwpnFX2yTwMZVm/krelbaXH0Q3YpFxPyPj
	 IfZe9CjJAAtUznydJ5N+5VswlR2bLW59tFjyuWkc9qhXygN0OqMeZ1Zs+KyVENZ8a0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810865;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=VxTBMyEDtIOLUb0xLG80qTXos/YGj14COONMZ5sxbBM=;
	b=zTGEi9q2IB9YEAKwvNzYyB/9daEX2zgHEpSebeGarTVuF+bTm1UEI8hLkrUr4kvLN7Uh
	 NbvHrcH+eHHrtdkCDnaprXPoufy/fnboIoPKIratPAuMGsv5F7ay5v9AFf+PRpa7Hc6oi
	 UGTtFjKxq1f2RcwtgxuIJL+MsJGI9SiVZ+Oyv3sBXsopNihI5Q/ilA+6FW0gG+G+mhUY6
	 Re3eEwP6QR7Zys+3MkEZ7OFKRg+5IhXN/NVJuNeISOjMg5otRT1vOHTEu+zaDxW4kcgFV
	 IwhLC8h1tZ6mnrkX76RBg9IjYxdJbFeEmkB+dg8kXRaG4SGa8zML+5grF/Hsd/WOnnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbWA6EXT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47A6606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbWA6EXT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B48F1F00A07;
	Wed,  9 Dec 2026 10:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810865;
	bh=VxTBMyEDtIOLUb0xLG80qTXos/YGj14COONMZ5sxbBM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=BbWA6EXTTwhGaiQ7GBe10PNq5JglSx80HbOLHYZSjTVMEXeXZuEix7anbc21FRCVs
	 q8zgEjcyh0/n4Bc/3e0rl5oQQPry04WeIiIDTjBa1ZAyHNVijXV+KNfMm5Ik9Xqtf6
	 aqAnFdApsc1kQKdFlKog6g/pqIBfiWCey5ELQ3g1Hm9KVykSxGQw9GiAjdoVasjZrV
	 tcIP2TPw1SuD3Rbr2sW2/NfYYAfPcieJ4XHp8Gyzujf5U5KpkOaehahXrnONYWJeFl
	 +7H105XVUO93FKD58fyG2r3JrYdvQzs+oNman1e/7NvMxBcorIw+R11S1ZLUK0DmmS
	 2Rg+pj0rOetgA==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Patrice Chotard <patrice.chotard@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Jiawen Liu <1298662399@qq.com>
Cc: linux-kernel@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <tencent_531ED5DB1555404EEBA239A1010EFD02560A@qq.com>
References: <tencent_531ED5DB1555404EEBA239A1010EFD02560A@qq.com>
Subject: Re: [PATCH] memory: stm32-omm: fail probe if runtime PM setup
 fails
Message-Id: <179681085961.84286.15821773922863054481.b4-ty@b4>
Date: Wed, 09 Dec 2026 11:07:39 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev


On Sun, 29 Nov 2026 17:44:14 +0400, Jiawen Liu wrote:
> memory: stm32-omm: fail probe if runtime PM setup fails

Applied, thanks!

[1/1] memory: stm32-omm: fail probe if runtime PM setup fails
      https://git.kernel.org/krzk/linux-mem-ctrl/c/5f2414978d28d2bd3d64844eb0bcd1c2e8e7e42d

Best regards,
-- 
Krzysztof Kozlowski <krzk@kernel.org>

