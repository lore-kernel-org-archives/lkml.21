Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965358;
	b=Qxa8/lq5v7+R0KkLDr0z9Im9jPdu6wpZEKYWxaaJ8Zo/KYbu17Sh2EXuYVIAyss56eNw
	 Av/ViKGQRiias6NVRu22pjlbX53zoWugWBbGCf0/cLcDy0lU+A0YtKF3uCRE+M1Hx7CnR
	 SqcePn0r/QO9MCTwgcvSLdx+CNqc4MBMaCXlI3hdOWiYeL2L035rud5xH7fL5041HLE4a
	 qA1irWlu3rBrSLKihHkvNGoBcS5H+cWN6dlOOnUYuzPmYVAhlMSCXyBH3QgqP4hGrug0X
	 tNX8XKlFgoeRbc9JQsAfWONhqeplr+JMrHcrHdM5vbn4qOMfbXIzOVUReTpBQddhOOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965358;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XovJvOq9sIL4GU1sRuZaGlBC3bcWT9fIWeb4+agisVA=;
	b=YDX+DOAAG8RRCIgWfisdSk3hw+64T44ZZvJil3NWvEO/aXxdEwVmW3U22MurdENnvLM8
	 +GAmQyujGLVHEynctBVMpSfSqN/UeiP17u2fetPkp0rWCV22zJCoWVIBP4QbwxBvLOzXO
	 mN5PWLq1EeVl+pDF6HhsRHWsnEVdp8reZXDbaVkWYJPtg49BxeeKwbtrXOUjAHOs/KlkU
	 vhhx+zxOfu+w9pwBJkw5LUojS5D6Rw2LhGsCDuM2n7ud4JsrKng+3oklqyGAVMOeYDvo+
	 QgPKjbhBKgef+YmxyW4H8LbFj/9x4VPLdVXE08SsY+ekIpcMWen9CUDkhyxkZfZYr7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6p9dVRT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEB5606A333;
	Tue, 22 Dec 2026 18:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6p9dVRT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E94BA1F000D9;
	Tue, 22 Dec 2026 18:49:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797965358;
	bh=XovJvOq9sIL4GU1sRuZaGlBC3bcWT9fIWeb4+agisVA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=O6p9dVRTuhk8qd4qy8QLaK027POMHEdR6lxXKFF+Ktm/oLh5NnV3KajyfEjuCZCOh
	 G4u5Zt1iPkUgXSxBWJpzj7IBpdMQQzVwe0lnw9TI6H5Xr6DkUG+fFecJgi3Q/7TGLb
	 9MFS/QOaUfwoTlIMYLTIud9yu/Kq+GifDivBY1LnfVMjd2yJeLnlM2XNDiZSdxwwzv
	 0HtZR/m95ZRFFhOdtZkkCcUzGdaqvtwQpjkAelvZZUASSMtCOI0oVLLy2XI40AIbIO
	 rMidGZjgt0kMhQGmzgj+U7QAMjsRV+cnmn6jOc3IqeOrkVrp2hPTJpa/QQv/Ex8GOt
	 /riQss4Qzu/Cw==
Date: Tue, 22 Dec 2026 10:49:17 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lorenzo Bianconi
 <lorenzo@kernel.org>, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next v3 0/2] net: airoha: npu: add OPP table
Message-ID: <20261222104917.0fe02059@kernel.org>
In-Reply-To: <20261222153711.369425-1-ansuelsmth@gmail.com>
References: <20261222153711.369425-1-ansuelsmth@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 22 Dec 2026 16:37:07 +0100 Christian Marangi wrote:
> The NPU can scale to different operating state from idle to normal to
> turbo. Attach a passive devfreq that will scale the NPU frequency with the
> CPU with the use of OPP table and opp-required properties.

net-next is closed
limit of outstanding patches is 15
-- 
pw-bot: defer
