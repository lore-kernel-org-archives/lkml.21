Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308028;
	b=TbxVMnjC3O++vvhCJcC8VIMsBfpsMB3T0wYTa8E34TiLIuyrXwWBZtAm9g3PEO4rhVy/
	 UuGABKrVgaGrfEIYvOl9Amzcalz6/m/7a7AIT8KpbXASxhXFedhSHXNqNyU3i71OrGs0D
	 /NZl4kQCnfoDDlZRcUAysgAaDrdWlfHOS8W0hya+X3ojNubUFEDnN2v0RuSLL50hon+he
	 LfOlabBoqVoMI0zLvEUM2IZHx8mP6cYDBzk+c9Ko2xemlWxwCrU/qsMPNRndTitZLTKI/
	 DKeh1P6y7b2tfZPwq15+ceJrHIvWciw7R4Pc3Pxq8W32CAQNG8R9FzADSrrF/nmpSoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308028;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=RVlQCLe5s2weUJRNv1ykFASjb1Kdixko61bbkbrOv3g=;
	b=TW4EH7k03QgXCI/eiVO7I/iOvntaHHtWQsOgMiTj617fgc9tPIqLA6oU3JwfenffyAZf
	 zE5H+4xZGxM7stNa7qAOmd9GMlqDdDOpXgEm5Z3+eFvYlp1bg9N+Eoks+Q7M4rCSh5/n6
	 UILshPLEX36wVRviKoJEFv6bIPE7yU8zzZ8uQkDu1SM9RZ3GKrNzt7d3XgEfPa5R7FqwN
	 hIFG39cgLhmg6Hhp9jVNnUon2ABpemqwdWJSKV3x21d8eL0cPUzEoT9Kua/NKa+8G/I/2
	 UC9t74Yg0y0WHcsclzOVSH+jAJECylbwUAPUjQTeX05Oc5eo4KRjZWOWMeq0y/mnXTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H/6MmF2A";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D86606A322;
	Thu,  3 Dec 2026 14:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/6MmF2A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08CE81F00896;
	Thu,  3 Dec 2026 14:27:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308028;
	bh=RVlQCLe5s2weUJRNv1ykFASjb1Kdixko61bbkbrOv3g=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=H/6MmF2AapZoDGVRD4rQCWwJViJ3XlqHaOSL+nIrlMMh5jjHAkerbiMqSlUHykgIq
	 JNRfIN35xvOhts1PUhj2WT5Vep4PilJxChFq0K3eJyafv6XIGMOwscPLYWnZkVynij
	 T3v40ZWN5Lf/wMPcnJRF2jvYdtzkt2LYCZTekhnBAAXNprfhaAIreYfGRBx1Bq7bYU
	 LU5RFuUF5L39HfQAJT20ELdsmZVYc7sl1zgzyC5bncKNVNDd2/qej6A3u6ebMn+yrN
	 avbhzdLbug7E3j3mCJAHU6TSozK7NnaaBcNu/z17k1hieB+P6ijKiY4SJgtvQaqDG8
	 1LkkoyrfgTw+Q==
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
Subject: Re: [PATCH v4 03/10] dt-bindings: display/msm: Document Nord MDSS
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
In-Reply-To: <20261203-nord-drv-dt-v4-3-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-3-a899d23af07a@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:27:04 +0100
Message-Id: <179630802453.127483.11485977474220313393.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-03 16:06 +0530, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Nord has a new MDSS 12.1 revision with DPU 1499A and two independent,
> DP-only display interface controllers (no DSI), which no existing
> schema describes. Add a dedicated qcom,nord-mdss binding to document.

Multiple Sashiko comments.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
