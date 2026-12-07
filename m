Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617645;
	b=N2E1KCiTcg24natpv/GlZ9r7MZNWzt6DY3i4mrGc952Zkpuj2FQ5oiGjUBvxrHSmNPuc
	 SQ/vwbfj4781j1IEhZmFbjGu1Vzt0xIBkUzf+t4IehSgGyI4hx2WLETfDCjiT8DAyJQJH
	 j8+o/DMkioeX5ff4li34wws4ep5+y8E0CqgvYNMrx815dJHk285SmW/e3Ys3Fxlz+qTIi
	 rfR0SyXlCIQRaBCi/+IKo9bfSk01/QTqOMc2uCqxbfQEhPPTFiRJ35mCttecu5DzEq0KH
	 +gTtvN7bHr+AQA+iaS21QdiMjWBT8xvQY2WnPtP7uNOwcyeec6lGQo38MBCXiV8X+Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617645;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=pd8gUYRfGuhu7r7u3UlZIVkBQkviwnBjuuxGyna1tOA=;
	b=m/T86MttJY5Cv3RapnM/etTAA+j//79F33wHvrSNjqs14zvpo5A1ATW2Lo+jkW387fSq
	 CByuPCvB7o3H33lFjNadsFfzFxWHScAlVyeopCFCLyZl5Nmrq2oRlEIEtTpyoQevMg2OQ
	 jZiblNB9TzdAnLpiVMeB3JVj1ofR0pyAc7HNynzZyEuea6C5f+Toby5YKeRPuvjwMttsl
	 aH/ZIdstc20LdDmFNjmmRfvV0fSEOUG5XikCv09uZOcW7PZVBtqhUpolKMHsRkMzbL9xF
	 LfNFH+bcrgNYMZVAM8VRuwGL28npIhGYWRl8R/j8RAM4SycFdKW0C0c7Xl9giAbPRzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ey7SPEsn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C811A606A330;
	Mon,  7 Dec 2026 04:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ey7SPEsn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D2441F00A11;
	Mon,  7 Dec 2026 04:27:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617645;
	bh=pd8gUYRfGuhu7r7u3UlZIVkBQkviwnBjuuxGyna1tOA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ey7SPEsnAtyKYnkt/ud8HLnEqrXihtgSwcEQkBUy5rqHAKxKWAADVs81f5WxjwhYk
	 YTWYfllnqyfoP8ddIquOLxLsJaacj3J2Qv+rK0nLpPjxj2DCMry93qEwRAVQqs51y/
	 N5Fs8/C5rnR4SS0NN9MEbA/E5tKD5PtXVPSnOyIS84wTQa/sHr5W1IWu1Q1te9cv6t
	 XYW4FAgIjYRRDaq4mB0eLt3T62+CR8wD1MVa2GVaYNvtT8L2IaFEDNOcYLi4x+JhP/
	 Uqql4cE18eunYYEYGGWrAnz1AaomILN/u54OGwc/14YJEfKBGqI9jeMeR7temw6RgN
	 S9Xks1bpM4Akg==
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
Subject: Re: [PATCH v2 2/3] dt-bindings: arm: rockchip: Add Meibeike
 BeikeYun P1
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261206034545.183825-3-jerrysteve1101@gmail.com>
References: <20261206034545.183825-1-jerrysteve1101@gmail.com>
 <20261206034545.183825-3-jerrysteve1101@gmail.com>
Date: Mon, 07 Dec 2026 05:27:21 +0100
Message-Id: <179661764195.531324.6384482858183497622.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-06 11:45 +0800, Jun Yan wrote:
> Document the BeikeYun P1, an RK3328 based set-top box from Meibeike.
> 
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
>  1 file changed, 5 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
