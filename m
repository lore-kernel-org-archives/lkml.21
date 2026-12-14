Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244038;
	b=WkaEgapIGqIIiFih98Igsf4OOEL6dFwWww1lp04+ThqNLxlmwd8mCqfkG5mYW2xkcGx2
	 Aj71TTnv8QwOdBJPTsyxousrL6dPhnuosmCfCqy34gmAH8hfEScVIXxVW1x69mkwaCdeL
	 FVbOlbCZR6OkGj0q1fFqZTMkm6KyQFBpZb2PoLBfXbwJ2NEUeWVWkOwgQCF2zyGBgraZK
	 U38sU2fTHjniswJ8roohu4ZVeRHvV8/PmHtbPY3H0gVufejcv0HvXmb1zY6+JznAijSep
	 Bo21hrGHCmcFRd2/UnBiZlnp9gQ4D/d55lwSjIQwlq1A5IbiUX8lDkrPPelkmW6DoAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244038;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=neR8R1dQjZdS/mLFIV23vUpMSHwbXKDFnVB5EqTJQLo=;
	b=kfUG5sdEc7bggEXVofopbkfT345Eec/zy3JdhqmfQbqejPIVFveFAMyh5wjQ0sa2k1QH
	 WYfUzstTw8XsBUrkcGBi5k4gA5SN8MzdEJNIN943VY9TUE0HKO4Ibv91FfrHxf2UbqkFC
	 H1w/YefDiePs5Jbc8N0svcmD5o8WdCE6+/8zRxboFhoy7V2TA0V6HkJ1aBvGqj3PNDqKv
	 hVyi3tWYr9x+JFWBHPyZEOPKHB0cCPtMWgsxtmoUtgTPb+1qWq5Ltyh8zgIgpzXODoI3h
	 OZDyom7D8OS3irGzmg7a3rkgOQ3id3/3cM/rS8jH4mRJRsGp6T+872agoKfkLjzqupQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ceW57iPB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97957606A31D;
	Mon, 14 Dec 2026 10:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ceW57iPB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32D9D1F01563;
	Mon, 14 Dec 2026 10:27:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244038;
	bh=neR8R1dQjZdS/mLFIV23vUpMSHwbXKDFnVB5EqTJQLo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ceW57iPBojgxtVa8QA9n+63RCtBFO+ahWEot5f/2d30FJUlQJLyOS8OUuYPOAluLL
	 +lBxP7pCyRfkUV48FN6rPEWjpEj8uCjP/LzNL9IGU2NCPr0tRxyVSqAgFpvimiQPiP
	 NjvCbk5r4U0mE9cITvJ7RH72ZKgUHvzWWNRPcEwIlyApPH1BUpfAolJL81hAQW80cB
	 jS4bd9Z+eDqdLySd956G0AttKcmqyzNU29FgeqLk+GsoJeGgD3ctT+9YmdAFXT0iUK
	 D/bt1/XtJiPgwcewFBiiKF39UMnO2vsBogVZtnLHGOimUW3Ut3pSgI2Bc1H1ltPKr3
	 HVRQoxp51AUaA==
Date: Mon, 14 Dec 2026 11:27:15 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Sean Paul <sean@poorly.run>, Marijn Suijten <marijn.suijten@somainline.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Kuogee Hsieh <quic_khsieh@quicinc.com>, 
	Shawn Guo <shengchao.guo@oss.qualcomm.com>, Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>, 
	Mahadevan P <mahadevan.p@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org
Subject: Re: [PATCH v5 04/10] dt-bindings: display/msm: Document Nord MDSS
Message-ID: <20261214-humorous-hairy-albatross-dfdaa3@quoll>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
 <20261211-nord-drv-dt-v5-4-e33a86730caa@oss.qualcomm.com>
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
In-Reply-To: <20261211-nord-drv-dt-v5-4-e33a86730caa@oss.qualcomm.com>

On Fri, Dec 11, 2026 at 04:23:48PM +0530, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Nord has a new MDSS 12.1 revision with DPU 1499A and two independent,
> DP-only display interface controllers (no DSI), which no existing
> schema describes. Add a dedicated qcom,nord-mdss binding to document.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  .../bindings/display/msm/qcom,nord-mdss.yaml       | 409 +++++++++++++++++++++
>  1 file changed, 409 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

