Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703270;
	b=cdG8Yy5VRx/2vtxKSWH6km1ailptefUcGa1LFLfFHdEPLIA9W3JpRWsEaxcO0c+Q7Urd
	 P0BK0WR6HviYW8L3K1CDkZYNTe/XRCQehWud02PYmP06N2Klwv3BlJB4GiYUs5Wo7KUgn
	 kZ0upE+OptVSJwtD1Mn+jED7OC4AWyO6i5FuxQKT/gGRU8gtCM9na/BHMm1FU72fPBmkk
	 /U6UrjqKKu/UBvs+NlJLSQTmzprN3UNf6+HNJtJ+idHWPYPh2sIk1ym0fd0UMsSn1Wjaz
	 PBb3Q+iRgqECBk1FNPZjyUlbxaWOfsz0YS26Hq1bXZLBHbu+bzRjubd4WzErFomcN9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703270;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kjUGrx3nxWA52vazBH21fjQttFoEdIjRKfzzri65PCE=;
	b=Rw3ZlJ9DqCURnXG5VwenXXd6VfGMcQABVtM95h/FIiUj7HkP6NVlveoY4WdHUG4/8am4
	 MoG6pH5JpV4yvSnCQDk3FeDY9jIg5DNTGbJmN4Arckry9b8Mf1KGOmxX+mjQYBkBFa+Qf
	 gruQux1B1DsI8z28OB2Rmjl/2qL3NTd9Cq+ZCGSADkSTXIKT6xct2iah65ua8HAur29w/
	 0Sy5TueeRL1JomwTq3DX2Xu2qYV2MFYuV0owyhMFlZzdMzOgHuM6HQzvSc21GEHCCHFuh
	 hA1VPYA/sf7Dxt2+CNhlLsILDBEOTc3whb4yK92CZODPL5HQNovG5V/FoBR6Kq3LhJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdvqWxMJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB45C606A31F;
	Thu, 31 Dec 2026 07:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdvqWxMJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 108691F000DA;
	Thu, 31 Dec 2026 07:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798703270;
	bh=kjUGrx3nxWA52vazBH21fjQttFoEdIjRKfzzri65PCE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AdvqWxMJq/E5mawlGWRhNueLXbbsljY5wkKsqM0zEjZPQuyb8e1hKa1T9WxDAD00k
	 HD2Zy7fF/Wc4jyKmSPMsjyeI2EycvJGiztaSb6UfnQ9H9DA4y7ZtXbZn2patOQhEie
	 295S2qJ0UqusMZTUbHGz3ehYH4REF16qT7Jo9iHftHn6jshplgzszoLwflTyjM89z4
	 ajcSYEzLLVtThoim4tE7VVsRfPKH+hvHGI+MggY/eiXyZnWS4JdeJZROiRbefY49c0
	 OJby9zzpgw4in4ADjtfJpSrDRTop88e0uFY9T3FKBEbLXJJCFqPhBwif8V3hksiGCY
	 dzUK39G0r0DJQ==
Date: Thu, 31 Dec 2026 08:47:45 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Josema <jomadeto@gmail.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH v5 1/3] dt-bindings: vendor-prefixes: add Magicsee
Message-ID: <20261231-smiling-happy-dormouse-2ffa9c@quoll>
References: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
 <20261230-magicsee-c400-plus-v5-1-6e6472dd33ee@gmail.com>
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
In-Reply-To: <20261230-magicsee-c400-plus-v5-1-6e6472dd33ee@gmail.com>

On Wed, Dec 30, 2026 at 09:23:28AM +0100, Josema wrote:
> Add vendor prefix for Magicsee Technology Co., Ltd., manufacturer of
> the Magicsee C400 Plus TV box.
> 
> Signed-off-by: Josema <jomadeto@gmail.com>

We do not take anonymous patches. Please sign with full name or get your
identity known.

Also, how did it reach v5? Where is any changelog?

Best regards,
Krzysztof

