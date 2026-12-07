Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679071;
	b=VqgG3wyzZB6CJg8zooAwxZYrnaX8vTa71xscIGtNVS4lp2Qo8XnGAKGe3RfBYnLbVYME
	 DnbOXFj9mLweTzavjaBMAG5cbbHOpE8v10L0F8MqXwFFn3PtHpj1sIeOKnC+EqRGkhzvY
	 vLUQE3pO4fi2z076ns9Wd4p6gFa5qe2309iKdnfvC8RJg8/p3jNlhC5FUmSXJtTr8/fiF
	 JnV1tcZrxKQxrjKzB1EGNxUnM4kxGG0C8qe6eR7WZR/pQbwSc/7+B4SM7fuv2K3IhIJ0n
	 bLVexTt+CZzbtjz1IAdyUWqOwP3O7ENF9HvxT0jADCssV3GXIEMafhaxq9nQsI1Mr5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679071;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OB2EOy9EOYbIgCpH9TE0eRVvg/2imXqQZpzOs9udzW0=;
	b=AZbnbhwUX1SxjxEunl2UAGgY/Xm4ugLGZKsOC11Fob0qqydTjpI5jmfMXcFAvCQDHk2z
	 rbPj60aAFrcBwGfvCu+6TnegxnGXhbFfxB2gjY5BjaBBOfBi49fzkKJRzkEJ9LU8H1off
	 Ulbw+iNfx+TSn4DKsrk7LKHGN79ItREk7wlYmQSdgmDNYpr2tUPGNBtDiR5wudHatElbY
	 k5aoadn99OtcmpDlju2J0304rAeECMjq43hSfhKegGZteTCxKKe8tn+/erDiUslKVvwTl
	 b+C0RToa+KVayA6baI26OZawZ2LZbbY+p4uNSAi8rdQ6i3YdlqxCfBQlrwhi/0mYM6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWtFRfGO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C397606A333;
	Mon,  7 Dec 2026 21:31:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWtFRfGO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A55B1F00A04;
	Mon,  7 Dec 2026 21:31:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679071;
	bh=OB2EOy9EOYbIgCpH9TE0eRVvg/2imXqQZpzOs9udzW0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aWtFRfGOr1/q3lE/Jb7QGvBPin7t5e7FQrYOt1D9y8gqllFBc7R5DLTEhaCkVQPzE
	 PlnuXdq3lIubbjyoLDvCh3lM4rcVLxnpfz9xJxA1kJhemZgB4tHw8lNVa1BGqT88gh
	 E+AhLnc7oo4nluUYsLYEn1kTzVQ8Cmt8OPIKarSTbpu+5k+QSpkNeYK/1yTD+vjQwH
	 aMDDvTzNmeY2YMoIklJ/9rOmjokL/qQlSSLDYixYorUCP8kTlU5NNx3PoTEzdlhv9h
	 4wpaQdtSn/VEAjIUXvh70JdCoc+JncvaS8iybN8PcNfjh/+QsjwYh+C9buyw/uEOzm
	 xSPpgusUL1+wQ==
Date: Mon, 7 Dec 2026 15:31:09 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Demeter Barna <me@fromdisposition.org>
Cc: Bjorn Andersson <andersson@kernel.org>, devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: vendor-prefixes: Add Razer
Message-ID: <179667906892.3387588.12972633742391953246.robh@kernel.org>
References: <20261130-razer-edge-v1-0-7cc9274057ab@fromdisposition.org>
 <20261130-razer-edge-v1-1-7cc9274057ab@fromdisposition.org>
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
In-Reply-To: <20261130-razer-edge-v1-1-7cc9274057ab@fromdisposition.org>


On Mon, 30 Nov 2026 05:59:42 +0000, Demeter Barna wrote:
> Razer Inc. makes gaming hardware, including the Razer Edge handheld.
> 
> Signed-off-by: Demeter Barna <me@fromdisposition.org>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

