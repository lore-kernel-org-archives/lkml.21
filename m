Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884081;
	b=PdWTn2fXwpUGQ+dnJu+FXvRjw/tzCjjLUIXXQyvipKggEEQF6eUic6OL6ZWBvW7vwYh6
	 UE8rp3OuHmK1Jj5Fh+VqS06pCO3Sy+wg2LngLjsJ3JNFo2Pv5cb1xCC1LLP9tAKQpIKlA
	 LUEDy23Y+2m6XDYsm5Q+IPZpzNlcSR1ea61Nc3/9ZhD9KW6VDSb5F29r5vzoAuvi3vNmW
	 i/nLAEdXIorWSl0A3E9EBrpLNygydRBRnU3j1DHNywEXTuEaKJe8YvGmrWtFJ+qWDajH7
	 wO3qWn+HFCuYQC/Umn31qbBOVRLyDqYb4sun11BSQwucrrQWXyjQ3ESxHGpM4PJxpKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884081;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kvNZWRGqxlo/UUKDb8vxhA4juFCNhAmuaF7/ENjhVdM=;
	b=1Q2NGawb0gx/nijmkg5AdGzLrbAnRNaph2CkTSuzJAuJz9PIGBr+gM1f9tbojUCd3FQs
	 Qpyo3xkldfO5w65VEs1KkmenkDyP9QFrUhVpjWQvbPjPRJIG5pYN4SrDlAJkVhUtDcDuq
	 JXD8F/TjnQ5Te6ntlp1A72OGaqDPiK0J1Tk+1L+gfubT0l3wzqc+nkTjs164a4c+ntJj+
	 RIIaRELZ9NtZlmglPo9rWkFN+9KR9Sol9ueAjnoJ5RHpT2h3pzdaQuaeRTG921pQXO2IU
	 eQThldCr2FyRrEq5Cy7hCp0oYgCExbPOK56kMt/Mu/AB6Qjts34VrujsiXyTQbfJ/pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQqdZ7D8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2643C606A683;
	Sat,  2 Jan 2027 10:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQqdZ7D8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A88C1F000CA;
	Sat,  2 Jan 2027 10:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884080;
	bh=kvNZWRGqxlo/UUKDb8vxhA4juFCNhAmuaF7/ENjhVdM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oQqdZ7D8vkn5C3HfNieALagYuFs0WBcwWjlSSv30ryGzCFc+S/xfwo7RMJe1W4k0k
	 3Rhduc8OzHITmDgMKY2gw1xmc33yeDnuGHuJT5qlz7xvbxxKeyvS3VL4+hNg5NQnAC
	 W+moTdfn1SLDKCTMzPCrKMKmhEolHdmrh+ZazVjG0rfMUbg+1oSVoeTiGUH+Lm/hQw
	 +n67jEYl8GpKkswIxAGYzABqUvg0rP9Fp+jx4YSzqEYpWPg+VYpnXgmB/P8q2RJnG+
	 VBouXF+itENfcYMHjWJvULM6DXMfzlYd6OB4dSG4/Yy4sGiw2DNPYxUeeOs+4eMoy+
	 LPfBeICI6tiAQ==
Date: Sat, 2 Jan 2027 11:01:17 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: linux-arm-kernel@lists.infradead.org, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	Thomas Gleixner <tglx@kernel.org>, linux-mediatek@lists.infradead.org, 
	Radu Rendec <radu@rendec.net>, devicetree@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>
Subject: Re: [PATCH 04/10] dt-bindings: interrupt-controller: mediatek: Add
 MT6763 SYSIRQ
Message-ID: <20270102-lean-bronze-terrier-bb78ce@quoll>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
 <20261231-mt6763-initial-v1-4-5511d03af302@erikinkinen.fi>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261231-mt6763-initial-v1-4-5511d03af302@erikinkinen.fi>


On Fri, 01 Jan 2027 01:45:56 +0200, Erik Inkinen wrote:
> MT6763 splits its interrupt polarity controls across two register banks.
> Require both ranges, as on MT6797, and use the MT6577 fallback for the
> common SYSIRQ interface.
> 
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
>  .../interrupt-controller/mediatek,mt6577-sysirq.yaml         | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




