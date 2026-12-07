Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679059;
	b=SBs6Q6ws18+7y6wfmBGSZLKxdfxF0n/nNkZPItCAs5K5PCj/x4oT2WT1PoGcs+75x1eM
	 D6qrIaCIw1wWMljAuXBcPohA7KCwIvUAlYXX06j6chPVTuOdSUx31E9UTnhVY3OMROZI7
	 oAw9xOjGvT+ftna0T3vNbZ4OSkvs47zx8CW2Bog9xCV+se7bk7Z2/pqtvV8CoZQy/wBaX
	 uJ5IGrL9DQ0FSyBSCTgWkMtSQ8tU1+jvuzT17E2DNjWognB1PULwPTu5oz143DvAsVHP0
	 AYr+ANgm9Ww/caEbY/xGqPpLzkcf0Ed3XVEIYgOKR1OaUMViplIo5SQ/yh5Z3d6Qqjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679059;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rG9aHiVa/0YZnKARndnwBl9mLckPjRe3Y0IUh7CgphI=;
	b=yJoZUe6BL2ipfQmW+KI3dragUUligEAXOpa8mkK42G+5aVLsCYMlf4/NcnZOmtyCRbaw
	 wiQigwDKpyilG4PGd8Mr9lJBT0btdMTwcuT3qTG1eDtNVt4ZUAt/LhGSCYVj9dk7HDQJS
	 SYVpjiGY1LcmzMfvdJtDPKot5aEOC5knQ4Sl3nVWHTnPGcvVnu1QXx4/aTF7IcwFvl2xe
	 q2T17pjJHlW2Dw97dsr+ByhfTJ2g9IwMtYPYNfgg7bSbJh2XdUlOhLsedXA0Sp5+UdkHQ
	 54MY/G1k/kEs2tK9epcN+9uqE32uJYJFqu0Hx0+jkLOtzD5CE298F0Jd8MQdY4IF7jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxnIcYLU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4058C606A31C;
	Mon,  7 Dec 2026 21:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxnIcYLU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA4DA1F00936;
	Mon,  7 Dec 2026 21:30:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679059;
	bh=rG9aHiVa/0YZnKARndnwBl9mLckPjRe3Y0IUh7CgphI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bxnIcYLUphQJwP/GIIkVc5mxCvDr1eC4DyHcKlrA2dj4Z5QEe+ZkCtMEkFEfDeAnx
	 gD4fTD0vE1ziHYWSyNYpbXJu8ex6ZuoBcrgewKOpnthXXOkp4PyfMAAqMnVYIP+vEM
	 Z/anqSgakoMgK01p80zyYWu+9hGU2T9DvAphz3r/RKOhOfY5jPjJZ6ArcQ2bf9A8Pi
	 yktBmlVFA5BIOdAHT6iFKYymRWnxfoq8a8WgDJaliM70xAqlrLsE394IHSWpjweQ4B
	 uvGOzj4Kutr30+hj7iAlYQPVlz4Mm3NAjtmlrQEhbtDpAVhjh4KZM2AweAMP7NFELx
	 Uekx/BA9hevmA==
Date: Mon, 7 Dec 2026 15:30:56 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Demeter Barna <me@fromdisposition.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH 2/4] dt-bindings: arm: qcom: Document Razer Edge
Message-ID: <179667905645.3387098.4875823832294884964.robh@kernel.org>
References: <20261130-razer-edge-v1-0-7cc9274057ab@fromdisposition.org>
 <20261130-razer-edge-v1-2-7cc9274057ab@fromdisposition.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-razer-edge-v1-2-7cc9274057ab@fromdisposition.org>


On Mon, 30 Nov 2026 05:59:43 +0000, Demeter Barna wrote:
> The Razer Edge (codename nicole) is a gaming handheld based on the
> Snapdragon G3x Gen 1, an SM8350 derivative. It is sold as a 5G and a
> Wi-Fi model.
> 
> Signed-off-by: Demeter Barna <me@fromdisposition.org>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

