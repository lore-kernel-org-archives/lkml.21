Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798879897;
	b=bhUZkb0c13st9lfMhjUzZHWW7eu0Ojautq6PR1YzidUa3Adlg8vWCbfYuNH/PjbR/WGW
	 bdHbfGTclv23vc/M1i2ftKO7NcRgMFDbPBl17pwU9APQUjENLnC6x/pp3RRQEfNyNwTe7
	 osWosflMYthc2tbXGDI1V341xKEgLkkrZa0YHY7AmeYAFC5Q5Lds3PewjMwMg+usWSfEG
	 btCXAVl3wwfQhmcL/WfDH9ICvKpGIaIw0CbIC4p6LYgymQsMXPYmerYMmV1/Kkendic8C
	 hGeJHQVGahiP6ps9z25eA4AeTq19ENYOMteUxZ1cPGfHLJV14GAjs8Bm1KOHNc0I46A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879897;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pHj3ni+GwX61Ao+cRWTkB9umaRQzs/Um2/uoAMHNGRY=;
	b=1yZT5niKbX6l36+LU6pWjAEm3pIE3Yq8kkPe4YSG3Rnr7MajSLOHmNTfmV/Q69gFiTrt
	 NaYKPoZzN9MDW+JLag2BlDGc13Vu4UWxQnYOvsIQoz9pwsU+uL7OBXREW124aSJpJfYrB
	 GUNTpCFDzXIAwAP+w5qGVr4cmETWUU6M1uTbBI2Jh5gCve7OEHINHNjpyystPiRDmuUSH
	 6JWZKkAHfyRQ+G4YYEMX0YdCxfYYYnYiyFGc9hG0wbJYO/3YRZ0FnnvBr+ReBc25jgp5D
	 XICUodcHAXDZlSrnytL8UN0fUFVsGdk/Mo/5COxSIxj2SsKAtkZCUtyaiEL2yZqvdGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LAM3Ut6x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B983606A687;
	Sat,  2 Jan 2027 08:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LAM3Ut6x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 720C61F000CA;
	Sat,  2 Jan 2027 08:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798879896;
	bh=pHj3ni+GwX61Ao+cRWTkB9umaRQzs/Um2/uoAMHNGRY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LAM3Ut6x01cebCKRQpbzpXoValSRltr2F2YFJViHiuazN6IM9F7oWZsWP43/j5Llt
	 jcLXdGtKhXe+ppou0H8Hor6cZPGUF3g830eRrXAwE1eaFAFDjVrAohg05NXyNq7E/R
	 Ws14FBw/iLT+u8s0LqEMGd8+Kzy0upLd1/Q7WWXpR/C5mZcY/UtfNTZDJB64O26hFv
	 LktV7P66BogUT7SLBW5vFGsGlEH/c1COXxzbXfzC2CxxfPDckixpcSNzQJG1c7sAxn
	 3hkX5C0bqh12YEQwtOnxlZwX+68XHzP1pBZALmlb24/Qns71I5SbfMVs22dwVxfUbu
	 CEl4rXuxRwGAA==
Date: Sat, 2 Jan 2027 09:51:32 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, lumag@kernel.org, Rob Clark <robin.clark@oss.qualcomm.com>, 
	freedreno@lists.freedesktop.org, konradybcio@kernel.org, linux-arm-msm@vger.kernel.org, 
	Simona Vetter <simona@ffwll.ch>, Bjorn Andersson <andersson@kernel.org>, abelvesa@kernel.org, 
	Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>, 
	dri-devel@lists.freedesktop.org, Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v9 1/3] dt-bindings: display: msm: mdss-common: describe
 additional block resets
Message-ID: <20270102-fanatic-faithful-nuthatch-2f74b1@quoll>
References: <20261226032022.2058653-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261226032022.2058653-2-xiaqinghuan@mail.ustc.edu.cn>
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
In-Reply-To: <20261226032022.2058653-2-xiaqinghuan@mail.ustc.edu.cn>


On Sat, 26 Dec 2026 11:20:20 +0800, Qianhui Xu wrote:
> Some SoCs provide more than one reset for the MDSS hardware block.  On
> SM8750 the display clock controller exposes a second one,
> DISP_CC_MDSS_CORE_INT2_BCR, for a second MDSS core domain that dispcc
> models with its own GDSC (mdss_int2_gdsc) and its own clock family
> (disp_cc_mdss_mdp1_clk, disp_cc_mdss_ahb1_clk, ...).  Other dispcc
> drivers also define a second MDSS core reset, but their device trees do
> not describe it yet and converting them is out of scope for this
> series; only SM8750 needs it here.
> 
> Describe the property as one or two resets in the shared mdss-common
> schema, then state the count in each platform schema: the other 29
> consumers set maxItems: 1 and SM8750 sets minItems: 2.  The shared
> two-entry items list is also the upper bound, so a node listing three
> resets is rejected while each single-reset platform is limited to one.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>  .../devicetree/bindings/display/msm/mdss-common.yaml        | 4 +++-
>  .../devicetree/bindings/display/msm/qcom,eliza-mdss.yaml    | 3 +++
>  .../devicetree/bindings/display/msm/qcom,glymur-mdss.yaml   | 3 +++
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




