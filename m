Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420421;
	b=su+WF0H4DvZNEAxawNnlj4RNst7eRKPPnUI5HNzkzmpEp4jp1FcZe56if6xtrClr5Pe9
	 T7SC/tXh9gyS5reKfgHEb73aEpWieZkapNEcRHKX3PB2Ie9BvOmyT9Jn66ZKPp5VCaz0y
	 YU6LaUZ5zUHaZ0YkchFWh2GkOblhyOfpHuYgaQq13P3Z4Ka80+G5EE66kpg7pg0Gn6o2q
	 UKK47Ta3NdINldcgQXNjG0d+igm1qY+pPS0LCcscZdlO6b+Z55ehE9y19k8RMopG28Yfs
	 LBup7QByuETIbd0/eV+ryzcu424KZnx+Xw3QNJOUdWMA3GveD0sqmg+ebpEhyZVyrGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420421;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WFjPyMCp2/Kvn3/wvEkvaDrclOoZWdN9rv8UqI1OXgs=;
	b=ztAvH9modkUJWGUHMd7Ju4mkFPn03RP/l8v/3akEsExGKo+46xPfm4NHhIBUDe4fcsiE
	 5/jpdEr306l5ztgAlO35U7CDAO12EE620D8aT+qH0Oaa88+vDbPKx96DhOaBykPMPINBZ
	 TwvKPkNeRWn5nV4ERC3FDWBEdvhhV9UauMVIaaM0saFSZBup3dE/iYdFKEyY4iZSDDuKz
	 m5ckS/mMIOPG8k9iYQTnTav66pmeMniwdiVY943AZmXLCtxo3XGxvQ9J3NHMjcm6H0TgK
	 e2Rt9qxdNBnALqPXmw48Q8SkUBpJqnHm+qN3D9xsxPLPirL9ZGGB7sQAsAkOAgasbcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGGQWyUs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1EB606A68E;
	Fri,  4 Dec 2026 21:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGGQWyUs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEE311F0182E;
	Fri,  4 Dec 2026 21:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420421;
	bh=WFjPyMCp2/Kvn3/wvEkvaDrclOoZWdN9rv8UqI1OXgs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FGGQWyUsGHyz2DojoaRBvbwm0T+oTj/3PgwoCMHTlrltEG2B+aDmuAa9kr3VQ30o+
	 GAPofDHHd3Fbj+Ri4Q6LYKqIJsHfcjzamAxBW7348KHrMzKuOw7VoJtkybsmE7EYrv
	 yH93cSxdCF+iAxl33aD9nLy9zwECWcaIiv/mJTRYMTWUCd2Fkfu1boYxNP5iXlC0QD
	 I9sPxovkW0EYbCxACgDrhKoeaIUbwkBmp3BQTLGPp+YXHxKDzKuutNCtKWc8mXhzEG
	 ZPIiapqakbjVwz+B7oX1aVrhabB/QrnouuV5ElP5R4l4J2L7E/f5eUABHcnEfwFk9t
	 cQzjLXyXov3vA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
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
	Krishna Manikandan <quic_mkrishn@quicinc.com>,
	Luca Weiss <luca.weiss@fairphone.com>,
	Del Regno <angelogioacchino.delregno@somainline.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Mahadevan <quic_mahap@quicinc.com>,
	Richard Acayan <mailingradian@gmail.com>,
	Danila Tikhonov <danila@mainlining.org>,
	Robert Foss <rfoss@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v4 0/4] arm: qcom: display/msm: Require DSI graph endpoint
Date: Fri,  4 Dec 2026 15:39:45 -0600
Message-ID: <179642032060.1328189.11929368975575331367.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261114-display-msm-of-graph-v4-0-b8de044c6c1b@oss.qualcomm.com>
References: <20261114-display-msm-of-graph-v4-0-b8de044c6c1b@oss.qualcomm.com>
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


On Sat, 14 Nov 2026 18:54:35 +0100, Krzysztof Kozlowski wrote:
> The DTS can be applied as is. After that, the bindings can go independently.
> 
> Changes in v4:
> - Add new patch #3 for msm8996pro-scorpio.
> - Link to v3: https://patch.msgid.link/20261112-display-msm-of-graph-v3-0-7fd0c06ec6df@oss.qualcomm.com
> 
> Changes in v3:
> - Add missing mdss_dsi0 to apq8016 (patch #1)
> - Adjust commit msg (no probe failure) of patch #2
> - Link to v2: https://patch.msgid.link/20261111-display-msm-of-graph-v2-0-fdf8fd97f49d@oss.qualcomm.com
> 
> [...]

Applied, thanks!

[1/4] arm64: dts: qcom: msm8916: Disable disconnected DSI
      commit: 05104f99c3ecb41913102933e2a55713584a8d16
[2/4] arm64: dts: qcom: msm8996-oneplus: Disable disconnected DSI
      commit: 9288b06c250d5448e75bedc7f95adba6a4f5a02c
[3/4] arm64: dts: qcom: msm8996pro-scorpio: Disable disconnected DSI
      commit: c4664db4b7129f2652f7ca03e49f42439a6a8dbe

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
