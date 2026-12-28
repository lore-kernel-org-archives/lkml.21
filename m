Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468763;
	b=Wty6XRnXMu9CQzRpcHkkdBtNLBaa3KiO8xstf7x0pxR38XHkrbujw8ctU92AT3iET00m
	 NEwmHH/0dw9sRcpaOCPQhJPUV6SILACT/HrPMIkpb4LC7JL91p/l93+2gOAPx4DOegBgG
	 UwwYXZcvko0ub64CM/iraORtDCch4rZQydlO/Y3V4Xr40faO8tntZqRY7e6oeIUdJoRjW
	 k49nGtZAdIIHuRZBv309xgYVYHKZyz5sWsxx1wVUjOvqEkmlhyi10X7kw51zeYK5gVFUW
	 n2gavWRGtYRHoBauXNZ3DgY8d/nBNhu3wb5Ev4x5h0DPnR4sALQbuRtX01+Pn2ETKQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468763;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zS0L/3f0LyTrwP+jiWtgE5p9CJoGbohjsjqwRi/gtCg=;
	b=rKid2+xKaiZrOTpEvnD8xRMOoJmK617DS0+1ALf60YzP2OiGDyHgkkE2paEmvZQeN/8M
	 mPwwuvRPk8iRox9mlalxooLin5UHsPHXYDMfo9aj8y5/ukgXe3Jh3qvQccfKwJ/9ow+8M
	 BdaR4YIHs0KMxUwcQ1YI6oBWq9rO296IhxBK3k7NJdb2KPgVfsOEfgk8iMRoKIy/2YMnq
	 PgrGmelGl9iL8bz3xywugVrmXQza/Tk+99IXlxnF2TMYsXnNLStGUqa8L/BmqNvBjjjVE
	 F9NvYRGe/0e9C6QCCEdPXu17zxQWcmk7fGw++RHlWxEAjqoAmfCNcLBXGfO7GSSKoXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wjo+ZeIh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C28606A31F;
	Mon, 28 Dec 2026 14:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wjo+ZeIh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 430631F000DA;
	Mon, 28 Dec 2026 14:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798468763;
	bh=zS0L/3f0LyTrwP+jiWtgE5p9CJoGbohjsjqwRi/gtCg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Wjo+ZeIh713sEW/7IkHKHz+sgAZZNLxE3Wi2kzmNoanyInO9C6RKiFTYQ38y9tK2H
	 WLo1flQumDHwLWhpwRyakm3BLZVBCm3SdczSSzsXYo3g7oaE9Fc48KzWb2kjpYB71i
	 23EaqdDNQklpD6q+X3u0GkS5OvEcXXONI5MOxoJlSBrFamP6gQqYCPwddOQWKsv2nh
	 cGoF6br24ZMoYPe5Xl2MnyNpQx6udHRkn1vqmYJwnbWkTuIx0tJVtLl7Z3oVOOxGZj
	 qxRatR14l5rHwDhOukS0dkQyNZm7Xq3NDQ4fC08wxBDpG5zhnlaxMdbv0mSBiGDJJE
	 Jjy1u2s4FF5RQ==
Date: Mon, 28 Dec 2026 08:39:22 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	freedreno@lists.freedesktop.org,
	Krzysztof Kozlowski <krzk@kernel.org>, linux-kernel@vger.kernel.org,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>, Simona Vetter <simona@ffwll.ch>,
	Maxime Ripard <mripard@kernel.org>,
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
	Abel Vesa <abelvesa@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-phy@lists.infradead.org, David Airlie <airlied@gmail.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	linux-arm-msm@vger.kernel.org,
	Thomas Zimmermann <tzimmermann@suse.de>
Subject: Re: [PATCH v3 2/9] dt-bindings: phy: qcom,eliza-hdmi-phy: Add Eliza
 HDMI PHY
Message-ID: <179846876162.4147987.5927254450003395437.robh@kernel.org>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
 <20261221-drm-msm-hdmi-eliza-v3-2-cc003c7f5175@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-2-cc003c7f5175@oss.qualcomm.com>


On Mon, 21 Dec 2026 15:03:27 +0100, Krzysztof Kozlowski wrote:
> Qualcomm Eliza SoC comes with an Synopsys HDMI phy, unlike previous
> variants with HDMI support, thus no compatibility is expressed.  There
> is no documentation, except register list and register programming
> sequence, and downstream sources do not point to any supplies.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  .../bindings/phy/qcom,eliza-hdmi-phy.yaml          | 70 ++++++++++++++++++++++
>  1 file changed, 70 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

