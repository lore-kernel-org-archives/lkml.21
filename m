Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187917;
	b=Wj0e2VxAQ5bI0uLjM5zN7gnw5f4lDO0TnM04vk5fV4fFM+pK1qiup7n1XX2u5BB0lu2g
	 x7rScmtPYvM1N91ZEct3AQQlpG2BYUrJ4J5zaNIZb3IG0HpyS61QJ4rIyeHmDPSnqIABQ
	 R7eSzxUouJNAVic0NHc1fv/40wpQ5YVAdoD6iTM6iIuCbMMCDGWOtQxTiKGhMixtQjqcE
	 jkWmUwSmFzVmy6IMGryjum2ihk4bFUx6v51zf3kJbkzbqs4DvxUbKWXUSAdV1MfN3ITqe
	 aYYxcYlvPRNWFfVG9jm48eVxcmsVpds34DbAER5NPL6/HMHODzGMZBJpQau0bFqholA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187917;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=Udp5tBUpQ1yiY1vdEqE+ISJ/7YhdvyA6qzQ/+0B9HWY=;
	b=GC0TdkYnVnGBo8yaCQmcWvtCmbO81E5dCcGKE+cBTnextrUTvWQSH0dCQT8H77Tg2GKT
	 vECA67UCUB7jE7PcDiWQykv4uRoMb2M0yq6qykVWbaZA8VPX7L6yLaIcs+M+TTw+nkLLf
	 scx4oIVTSuFsXfNS+s7GWKJYZNVkkCqCgNciavhJ4f1mo9VGErgiIZBp7JLUQBG629Wkp
	 NFA/OxJftUZe+6qJs6dX3TBMJPQaNcq/Jc51tbDgFOlsyLeJAtEC6+IRK1QKDKC2Gyy37
	 6tAbp7PlsCANFwo/F/e/8AN96oEvGlclXLH5HfrR69ASGJkYHYoT2wzXkAFQnbwNhPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwNPUbUA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC35606A31A;
	Fri, 25 Dec 2026 08:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwNPUbUA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E0071F000D9;
	Fri, 25 Dec 2026 08:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798187916;
	bh=Udp5tBUpQ1yiY1vdEqE+ISJ/7YhdvyA6qzQ/+0B9HWY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=gwNPUbUAEOCwDaNKfmp5hMcoslcLkVamXn/wxB6N6sOx803MN0BK0Rqtojr7W7Zsh
	 dXNHNMnsfGP3509L40O6pj1ag490vyAddtXWHJfTDF+BaAhkiOUG8+QZz9S2uBtkrR
	 NOycW1Iv1dkRGMVf/Sxwu7+6D22nOCLAxeHCOmaOiWLuZSa0OdrtncJ46ZiQ8nLvp+
	 gdYEpWIQkAJ+jFVPZ5SXqLgwzkiLfMQYxAHiws+8yszEwJsfATXZXFqweTur4hG34r
	 UoXaUuUxJX6f1IBo6eNiiV28BRAKMdEaWu5pywN6ziwbPWCZEy5V3Iy7tDEVE72oZc
	 lBVC+Jxnzfcdw==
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
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom: Document OnePlus Nord CE
 5G (ebba)
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bhushan B <sinofsovereignty@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261224190336.1439-2-sinofsovereignty@gmail.com>
References: <20261224190336.1439-1-sinofsovereignty@gmail.com>
 <20261224190336.1439-2-sinofsovereignty@gmail.com>
Date: Fri, 25 Dec 2026 09:38:32 +0100
Message-Id: <179818791250.33409.8045880435910108462.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-24 19:03 +0000, Bhushan B wrote:
> Add compatible entry for the OnePlus Nord CE 5G (ebba), based on the
> Qualcomm Snapdragon 750G (SM7225) SoC.
> 
> Tool-assisted-content disclosure (per generated-content.rst):
> - Drafted with assistance from an AI coding assistant during an
>   interactive bring-up session on the device.
> - Validated locally with dt_binding_check and checkpatch.pl --strict.

This is never part of the commit msg. Please read the docs again instead
of relying on LLM telling you that. That is for me clear test that you
just sent what LLM slop tool produced.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
