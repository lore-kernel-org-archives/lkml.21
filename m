Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307940;
	b=JU9RVFck27F5Sw55SzxK6nwVGpykQz7Hmg9/s+Z9o8g7J2HIMCR/3a+AUwurM+ccnlWO
	 J/6+403wKLNx9DERo3Edlgf2r58byDlhENsIshKkL/ix2xQ7fBs9LAKzBGNPWqGGMkx+B
	 A1dwM+iFczEAHalpCTNG8Fvu3Rq3z1jrAy5x2fO3OZdJpuId/8PX5ay7hdhUAi3AC6oGZ
	 LZW8+BJ7bjYXFSHIbNsS3v/hppLPD1DuqN+8JIjPczamaRGkP31kI5UkJyEaQMK5bK8US
	 JV6Zc1z8tbjVENjNucmQUUNVPO/a5BkTmXld2mkWTsyvu1NnasPo6L+mH5l84q+B1Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307940;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=9W5pR8mGJi2Ewn6APALizDOlR9QxH+MYWnulhnlViuI=;
	b=yOnMgmMlqSOnjR7j901sMKUx0aBidPc6aUfilxqoChsgxf4W175MINhqcReOg2zZMUC6
	 PRJdF+vYARwOpA15zfhhy7Sb1r6vpWhx89HIRM4q4ycwNu7uV3GAkrshgGWvSjmVq3k4m
	 dhGL+JUPlAt1j4HonUyyJC8T+AX+G2dDgAuCqMFOgcDcaXV1YMysKFuT6jtZvPzEsqJqF
	 BAx7bm/a7iIkl0bkbrtX0HfITkg2vKrKWjVg6QcmXWcueNXXS8ICn6BdNLjb2BmIAKlXj
	 K8NrH2o6o9J8ANCQ2//voOOSHdkXZED/4folz+kPuyb2LnmSA+Q0GmAwq8c2OWgZfTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsWddC7w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C0A606A322;
	Thu,  3 Dec 2026 14:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsWddC7w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B4A31F00893;
	Thu,  3 Dec 2026 14:25:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307940;
	bh=9W5pR8mGJi2Ewn6APALizDOlR9QxH+MYWnulhnlViuI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=EsWddC7wQqd0G3qpk3bPV2HpNLgw4wzQieWXfKkvB+09zWPwTHM4JXc8RQFiGHlLj
	 XHa0QkAYmeXHfwxMNAmdYTtupq83+WOP82jQ9X4hd16nC7f5ZsPS01mL1uMm78aLJ3
	 MGl+RckU9OWCVFGXITbXDEj9e0FNQMV/76DQ1ZGMjbH0ohSpX6sgKt4A4Gse0SUYO2
	 uR1YZszID78XNiK6Fe/vm9bY7SLQyRQX0Ru3gMX3NACi/08di2319fu8CVboj5QTxx
	 SlmChmCIAYlNk8HfxJdAclpgPz+xKPDrIdYg0c2bh5dEpGLSqWy3Fv7N3ER1ESxdmA
	 oxHlzGhz63j6A==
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
Subject: Re: [PATCH v4 02/10] dt-bindings: display: msm: dp-controller:
 Document Nord DisplayPort Controller
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kuogee Hsieh <quic_khsieh@quicinc.com>, 
 Shawn Guo <shengchao.guo@oss.qualcomm.com>, 
 Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>, 
 Mahadevan P <mahadevan.p@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261203-nord-drv-dt-v4-2-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-2-a899d23af07a@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:25:36 +0100
Message-Id: <179630793688.127483.1274842352107423627.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-03 16:06 +0530, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Nord's DP controller is compatible with SA8775P in terms of register
> layout and clocks. Add qcom,nord-dp to the sa8775p-dp fallback group.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/display/msm/dp-controller.yaml | 1 +
>  1 file changed, 1 insertion(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
