Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411328;
	b=mDh+D45kZdnOl9QlgUzpiA1A9qIHqhDCh2hVTQ4CcV46sPbXxpzBBbHVvmiUhm58gdNu
	 0L7vWHhwUQqT4lLfc0vliK0P6HVlY7QH/u5qmUZFzNTWTrQ5ut1gDGkpqx2DMouGCv4so
	 bNiVb9cOtTYFmZj/R5A96qoqqQA0+RkLFDyv4XxSmPutz9/z8l7U8s6dHebNm9QkqArhL
	 HWr1H3F7wuyZLIJR5CnIb03KpI17mC3+iuxR3ny/PkGOg+lff3VqnclGjPNCrjly6H+ie
	 Q200vhcgVnI/SsnhHNwUCacNTGzv7WF850Tt8VE5pCzV8ygZ0XTYYgfwUDd/kpHPRSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411328;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=x5vcKfSyU8S2Iufe7EXRMRD6paRMpMyxQ9nLr4m67e4=;
	b=kwxlf0z9tWQuLfjUdcG7YaxqOsJwaCEoqyM0+j528Fz9asQKWv53cP6y/AAzz/a0txzA
	 zUIzUrBlm7IcGQLuiDLw1apUqLCOKPhrWZNtbMXtGvdZ3y6hXBSQF6snZYxMtBorzhuSM
	 74J4kx60rp8se8QZkpW+HPd4ebVBSSgGLE3z0nnAxtMcrnqqxy8TFg4K2EjcNRAc4QCvp
	 E/dbBy+4VHgq6j3g109KXXkUsEyDEqPiz0OicgBsRosgW4R8G18OpEw6DnowC+o4xGNCD
	 VNjspDAdayq2SxVGybrw8+4cDpNrRGi8YXzHWA2qqovsN+rgYQOgcuH2F1GGdx1IfrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOHsBXqk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576E9606A31F;
	Wed, 16 Dec 2026 08:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOHsBXqk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13C1B1F00936;
	Wed, 16 Dec 2026 08:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411328;
	bh=x5vcKfSyU8S2Iufe7EXRMRD6paRMpMyxQ9nLr4m67e4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZOHsBXqkiEkfE/msj/0VY1GKRlT/wzVxy6nPo9d/T1tZ+rymq16cURFsrSbJf038r
	 1y07WhwPR3cEgMx+TQSqWVcjUumhZZ7cVbY+Bu+INEYS0e+RJmd7aN5USi2LPh8K/r
	 te1yg6bZ9O10TAiZxexzh2LK2t3hbnCOtc+UMo/uTDNTvrvovilzNSEyza6dj4DF95
	 Hyqv03pipxFy+qMTxAkb233fv+WL4WCuMAiK/QTsIrYIZB0/3SdkKd+hZufW9lCdC4
	 wWSv61Q+SWDeiTnsixQs0brQ94y6dE5vvokOgRcTokgghri7If8AKyfIg6pzin3zok
	 81Acb8OMqXheQ==
Date: Wed, 16 Dec 2026 09:55:24 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Roman Linev <admin@mswin.me>
Cc: andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	lumag@kernel.org, jonathan@marek.ca, freedreno@lists.freedesktop.org, 
	robin.clark@oss.qualcomm.com, dri-devel@lists.freedesktop.org, abhinav.kumar@linux.dev, 
	jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, 
	simona@ffwll.ch
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: Select the v4.0 DSI
 PHYs
Message-ID: <20261216-sassy-delectable-griffin-f9c09a@quoll>
References: <20261213102549.870390-1-admin@mswin.me>
 <20261215115827.1302369-1-admin@mswin.me>
 <20261215115827.1302369-3-admin@mswin.me>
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
In-Reply-To: <20261215115827.1302369-3-admin@mswin.me>

On Tue, Dec 15, 2026 at 02:58:27PM +0300, Roman Linev wrote:
> Describe both SC8180X DSI PHYs as v4.0, as identified by the
> downstream SDMshrike device tree.
> 
> The generic qcom,dsi-phy-7nm compatible selects the v4.1
> configuration in the MSM DSI PHY driver. On the Huawei MateBook E
> Go LTE (gaokun2), this results in a noisy image despite both DSI
> hosts binding and the CRTC being active.
> 
> Use qcom,dsi-phy-7nm-8150 for both PHYs to select the existing
> v4.0 configuration. This restores readable display output at
> 1600x2560 at 60 Hz.
> 
> Fixes: 494dec9b6f54 ("arm64: dts: qcom: sc8180x: Add display and gpu nodes")
> Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
> Signed-off-by: Roman Linev <admin@mswin.me>
> ---
> An OpenAI coding assistant compared the sources, prepared this patch
> and message, and ran the automated follow-up test.
> 
> The visual comparison used an out-of-tree board DT on v7.4-rc3.
> A follow-up RAM boot used this patch unchanged on linux-qclaptops
> b46f2b89ca3d with both board PHY overrides removed. Both PHY nodes
> matched the patched Qualcomm tree byte for byte. The live DT showed
> qcom,dsi-phy-7nm-8150 on both PHYs and DRM reported DSI-1 connected
> and enabled at 1600x2560, 60 Hz. The second run did not independently
> verify the image on the panel.
> 
> A probe-time PLL lock warning remained during the visual comparison.
> 
>  arch/arm64/boot/dts/qcom/sc8180x.dtsi | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -3183,7 +3183,7 @@
>  			};
>  
>  			mdss_dsi0_phy: phy@ae94400 {
> -				compatible = "qcom,dsi-phy-7nm";
> +				compatible = "qcom,dsi-phy-7nm-8150";

So this should rather be qcom,sc8180x-dsi-phy-7nm + qcom,dsi-phy-7nm-8150


Best regards,
Krzysztof

