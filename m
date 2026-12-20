Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784601;
	b=Bhyj0U0gnzsGC4Rl+wRDQAAzQs4dCq0KlOcYGGp/ZlWtbTU76F+JXrT9N3oKf+ER892r
	 /LE7HTlclds5LZP6XKvmzcGZvW4VI4ufnuxOpibQjvxMeTuXxK1Znlp94tyRcnS0q0uU6
	 y7TZvOss66ElH9rOY+sX76A653HG+V8dFMietZDbWTltnUBThhtE2/BJjEEmzrBLwQ7jC
	 PNFEufFXn1mS4I9o8UzkMdaklsKqDw3Gostrr6yrgRYHjzAMEuqxOxwROKUe48D2qoMSB
	 3ceT9LKLYBusA+90ASCd4dGfkJ3AI/Dg8PcYTtqCaUK/Fm+CsuF9tqCIuUVY+a1HylQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784601;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=msnoFpPTJumbLz3DYs93fN5eF1HIQvL+nEcJ7Rev28U=;
	b=nTWBVXWIWhVipDVnpxPjYxRK6wfjoKinOmNmjzoSXVDC0yO8XimoMEvjzXINwPntOVOF
	 bFeD2iUVUpRQUCa/2/DB5f5a/KbyLTgdH6dDDuZk45fk+RULlmvhRSmsMxswT1fMIPFTu
	 EbL5ljjbKIUN0GJhQmFTiXf+beDwtFxi93u3F8E8Bqn6LMQdlWaZfp7fmHJn+ZPNxhikx
	 WY9+xR3EqYVG+LldVCjXPY0rbxq6iQWgtBpAvd8c4wwi2pPU23es3VQTIcavRsJsw3vHA
	 7CPwsJMw6toUGCYqEzFDPo7/IQGUFZOXE1Hef6e5i1u/MOVjyTtsNEn9Fc6aqxsBEIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IW0c6BAM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44ACD606A31A;
	Sun, 20 Dec 2026 16:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IW0c6BAM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 995851F000D9;
	Sun, 20 Dec 2026 16:36:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797784601;
	bh=msnoFpPTJumbLz3DYs93fN5eF1HIQvL+nEcJ7Rev28U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=IW0c6BAMm9Z/QZIOxmbSHuoYt0tFoyY78hg06G0hQr/+YEQASH6o7ciD2a9AFYq02
	 MRLyGslTEQwXrhukTe6Bql4dTTye7jOYVkHKt9PHYDtIQEk/P3wVLv9OcIu8jfsC0P
	 ZVC9rSllp7AYil0XM0gFc6cryOz/Ayt9qjF8N1CXk7NnjV4Y6ekNDEXsVIl+cbs4D3
	 0jey3A8egUGrLC2s74FO4S4tqKAAkR6FqS9M6HTiyRG++kE5KK+ZlUZD2ma2ejq9PM
	 1Lpe+aw5iS19uDmqNYtArPniVsTszvcVRLs/mCoMczFrfgyPS8kb+VGXHIYh0jGRdU
	 Rv781MDcDTj1w==
Date: Sun, 20 Dec 2026 08:36:40 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Kyle Switch <kyle.switch@motor-comm.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, Frank.Sae@motor-comm.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 ming.xu@motor-comm.com, xiaolin.xu@motor-comm.com,
 jianmin.wang@motor-comm.com
Subject: Re: [PATCH net-next v31 0/4] net: phy: Add driver for Motorcomm
 Quad 2.5GbE phy
Message-ID: <20261220083640.0b9f4616@kernel.org>
In-Reply-To: <20261217084954.2475807-1-kyle.switch@motor-comm.com>
References: <20261217084954.2475807-1-kyle.switch@motor-comm.com>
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

On Thu, 17 Dec 2026 16:49:50 +0800 Kyle Switch wrote:
> This patchset mainly implements the phy8824 driver. The phy8824 is
> an Ethernet PHY that provides one 10G SerDes output to four 2.5G ports.

Sashiko findings seem to relate to v31 changes? I could be wrong but not
enough time before 7.5 merge window to investigate. Please try again
after net-next is reopened
-- 
pw-bot: cr
