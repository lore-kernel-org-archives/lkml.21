Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854331;
	b=g4Ai3ruq6mkS0QN4bysJSf4e6rvsLSlBFRe7OeglHFJTV2LlOZBBMP9uPTEuDX0omaXK
	 +r0YdvXGeXZXW/kzJIKFlCnXFjbL5BHHz2+iuWpgfSlMCELvGlwOI5gJmDy9TuQSAFqMu
	 wjmjWt1e7Wbr9fwSjz/ZAodm0/UQtx9lGypVzkFXcMawA/BjSNf+9asGB04Sxe/aREu3j
	 NN5omRKiqstEps+CYg4YL86dpKRtBps3Qm+u+ZCJYjOmS0lvU+Z+GP9/RsLZ5K6d+FdxO
	 Ucg7baEmc6lQrbHwEzH0SL0YXWf5/i/PBGgc9uu7oH37o+Gj+c9WtOsW6Dl11uPSLWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854331;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qJg8cq5BrzOCyvXYOhBLhIFZd0I/648TDsT+9RjXxj0=;
	b=1fqjumpH/AqwgmQ1Fjtp3jevYmRQ7pbkQ1qkpc2PqwSeXeNhTYEDIekVkVYBrpwcOcOX
	 sUOENxUqnkTKX/tCcDCdxL+4mpCMH+QeaI7rBkxnM+aype+Lk++uPRlM08I4xeZWGTpIO
	 MRQvsD6R1w0tvK82TiT1fBpFGPAn65MEa2m3JmLaFk6eaP5Og6oQkMsucinGqwATbPMGL
	 fI6OlTpkJ01plY6wgrzET3QJWMOyhZULPK8uW+XFPfNDNGK811A9OYhLMfOzssiRhykjZ
	 h56APgp6zuBZgNF1+ATiOOkcipXFW9ArqxJzmV/gan7pOCwA4T/QuukvEKi576YcTsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jN31Y3S1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C987606A333;
	Mon, 21 Dec 2026 11:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jN31Y3S1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 783BE1F000DC;
	Mon, 21 Dec 2026 11:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797854331;
	bh=qJg8cq5BrzOCyvXYOhBLhIFZd0I/648TDsT+9RjXxj0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jN31Y3S1pA+JzGWUDXll6RbVUDKJuY++2z2ryDzKquD60/VWAFJ0nKsZwcX/B9lh1
	 G0vnECXEbHnes7sTRGcd3/mqU3EzoapTTkcwWfXsqzA+gGLp6wBOlWEaBXqmd3eicp
	 UpTPsB8EygnRC56GUsILNX6yt1JEY5bg69QC4llqtFM1xuXc4RgE0KYNUdpCJJazj9
	 gE/+nxbbes/3cjWHB9/1R4klZEa1gbpK3h2m/7coGW6V60EChuEngH41v4krvF3tZ1
	 g0gi1QDGH9IwSYg547kpd8A4v6aaTbX/W9CQPPdIaHVrK28vePzPcRglmGZc/+XhBn
	 C62NfGXY0yuGA==
Date: Mon, 21 Dec 2026 12:58:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Cc: lorenzo.bianconi@oss.qualcomm.com, linux-kernel@vger.kernel.org, 
	sagar.cheluvegowda@oss.qualcomm.com, Bartosz Golaszewski <brgl@kernel.org>, 
	hongmei.xu@oss.qualcomm.com, Neil Armstrong <neil.armstrong@linaro.org>, 
	Vinod Koul <vkoul@kernel.org>, bartosz.golaszewski@oss.qualcomm.com, 
	Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: phy: qcom,sa8255p-dwmac-sgmii-phy:
 add SA8797P
Message-ID: <20261221-groovy-pygmy-frog-1c3edf@quoll>
References: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
 <20261221-qcom-sgmii-scmi-sa8797p-v2-1-f018169fd1ae@oss.qualcomm.com>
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
In-Reply-To: <20261221-qcom-sgmii-scmi-sa8797p-v2-1-f018169fd1ae@oss.qualcomm.com>


On Mon, 21 Dec 2026 15:53:14 +0800, Jichao Zhu wrote:
> SA8797P has a firmware-managed SerDes PHY like SA8255P, but it supports
> different interface modes and its firmware exposes two performance
> domains: one used only by 5GBASE-R and one used by the other modes. It
> is not compatible with SA8255P, so add a separate compatible.
> 
> Add the SA8797P compatible to the existing binding. Require both
> domains and their names on SA8797P, and keep a single unnamed domain
> on SA8255P.
> 
> Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
> ---
>  .../bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml | 45 ++++++++++++++++++++--
>  1 file changed, 42 insertions(+), 3 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




