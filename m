Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843617;
	b=koBLexqzXvZqH6TLCDKJUAVbrWHgz3YIZV76Ylyo4iy5XReXI/Tsb7V3tSafMWIMWBnY
	 Pr39Ho953feL/+XZnyBBth28ZMhgWcmmj6iLWvrfdXcS7jOfE8VoEvdYsfIdXWsTiQsr+
	 tAo8gmk1ppwHKtjKv8/T/8WbxODK9Vuw9HuKjBrwVRuWG/t0zJuSmvTOQrIoTYnd0JwWN
	 /JcWjCRn4zaFRl2tcqXOWzrE7culoD8bAHHHyXNCNcKaWmS5yn0bh9gYH1+rfc5mGypt6
	 /HaY0Ha3+ueEx3P8rnT613YC8EJx8pJQDHyafY3/0FbB/4AgOM/zDkxGnuUZe2Abu7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843617;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SUTimaM6JZAkfNNH+dmKp5+NHTFN/NgriS+plzX1CXI=;
	b=RFCk7ckQ+Fkez+B2xcqY2BtPhDA7JEOXbhI7OGYKppluWaSus6TnuhUaJ1KNsuu6pW5h
	 L7YyqGeOvoI4g8LrHnd5yJhrGpcVvh2h5rIbzkTiqbPQ6RD6ACinOR6MkXcSGzIKOWVmQ
	 6QYWbjoyskHezahmx1vUYzOSIi5q51xmfxk8CJ6Vb/34S5edAGkRNpy8ZgNM9IkT+0+Ap
	 K05ucZ7YWtuv7yeFw8hHJZ4JwpRNvEZwqm+C7NzuAskfUd3kgFWmI4Lb1hJ1UOTFWWjlL
	 UpMsUV/j5YQnBJrb1/lPrFMwm+QNVfDXk3VqfE75EAhLVDgw6VF09e5s75/2vJ7GkKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YxVCGhx2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BE1606A31A;
	Wed,  9 Dec 2026 19:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YxVCGhx2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59B9C1F00A06;
	Wed,  9 Dec 2026 19:13:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843617;
	bh=SUTimaM6JZAkfNNH+dmKp5+NHTFN/NgriS+plzX1CXI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YxVCGhx2zGQNEtEml13jRsCpFA/Ko/AKK4H+cwQQzzh0HoH7qwBJ5S1HGB+ajzMs9
	 msHorDZkAuvSoFm0dzEeFSoej7S9lOQp2yFieGj2dYf5NoAHfeIqcuNPla6IAkEABK
	 gwfPoKmi9uDiA49HwKNIWWKxUhIbG6qOMazPPyOnZF68Cl5clHQpdR8ubOPTES/+CI
	 7K1gGf69jIX7kGGI4rttRrjwkI3pkDQx9U2CNwRut/TsOv6Ld1s4Ewem19MA7cHbf2
	 4Q9jVsTU2OUVKOK1xPQn1TWe0MF57lVPp+VAP2P6Kpv/SZJtQNzPeGbue8wxmYdmkx
	 UbZixZbyHwihA==
From: Bjorn Andersson <andersson@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krishna Manikandan <quic_mkrishn@quicinc.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Del Regno <angelogioacchino.delregno@somainline.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Danila Tikhonov <danila@mainlining.org>,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v6 0/3] drm/msm/dpu: Add INT2 GDSC power domain support for Kaanapali
Date: Wed,  9 Dec 2026 13:13:22 -0600
Message-ID: <179684360140.665079.12887816165203332815.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261113-msm_gdsc2-v6-0-17adbce47220@oss.qualcomm.com>
References: <20261113-msm_gdsc2-v6-0-17adbce47220@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit


On Fri, 13 Nov 2026 16:28:50 +0800, Yongxing Mou wrote:
> Kaanapali (SM8850) has an additional INT2 GDSC that powers a
> subset of DPU source pipes (VIG2/VIG3/DMA5). Without enabling
> it, those pipes remain inaccessible.
> 
> This series describes CORE and INT2 as the DPU power domains,
> updates the DT bindings accordingly, and explicitly attaches both
> domains in the DPU driver. DPU performance-state votes on CORE
> are propagated through the genpd hierarchy to MMCX.
> 
> [...]

Applied, thanks!

[3/3] arm64: dts: qcom: Add INT2 GDSC to Kaanapali DPU
      commit: 92581d4fe83a584c0013bee5937cc4d3baf919c9

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
