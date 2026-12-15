Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310223;
	b=FS8D1rtUyQr29W9SKoqZOl5+XVNagWlgiiDTcfKMnJpgbpgA2sUvV1laqgmRoruN0oqJ
	 eUfq/Lq91J5GD8fRCp9AAp2Cy1ftIXwNwav91gFFWhtYL7Na6umHTgxg/gk1iohwzgX3T
	 R23Md/atfNku7NblK2+BJGJ3tGBhjFXVFxV97PKbsiJWJE73tCGDrsUiT+vfSUqxzSdIS
	 i6IWtg8ChY1GBgJ7QixJoRNl6QGvZpRPmH0ZQOcdK9hw2SDCp1uzXSKSahHqOSheDsjtZ
	 E+TPzPsSxKw3rNXU+Suyd5Ms3fQRBORCpITur1hHMGGwGWy9HMDq5Oqz4e7S6FuKUDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310223;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YgTlR0/OIj79PhyicBZ0HX6XyOBdy1TFOhujsk/Myfo=;
	b=pJux4SbzHhV3y2hPEooc/dVokCsZg+wHpoxx/9xKcrLaKxU6xRNcmfGNH4qjlkBiAE8s
	 s85d++McGLmnMEfKhK9kXKF5uT3ID6r16aF9JrOnpXS3uKs+3rnh+bRJoNdF1xj5D4kke
	 Vxmk7r7k9BgxGPI5kFJ3niflOVVd7cB9v855LrO7GdutXQtTFkvCXkVLCpr9eoPwCyYks
	 XvX46xMmgoGwQhunWQRFiW1Ye2x9qKiZ4JPE9hq3w+4xpKCqHSa2f+Dz8dbeZhgV8t+lw
	 5eOPIUxmhZcY4IxJO3RpQPi0n4IdpMet7zTf+TEelPk0qDsktEa0DRLSs9LxsJudLdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhfzPKDr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A36D8606A33B;
	Tue, 15 Dec 2026 04:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhfzPKDr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5418A1F00936;
	Tue, 15 Dec 2026 04:50:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310223;
	bh=YgTlR0/OIj79PhyicBZ0HX6XyOBdy1TFOhujsk/Myfo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XhfzPKDrIPwc7+Hqa/QjAh9oS04mAS6PrLep7lDAh9NuOeCtqcd+MNr91Fad3xAHy
	 oxGtXECvlMUb29ka9Nm0f4IdMRfU+PlQtrdlfhqWyyrOT8nMO2V1KJZ1vlyzdC5Rxk
	 SGwRAVA2WKFLGVN8HsPAMqI+7K02s6F8r2x0iLTveJh++LfU01uBUphB0Rzj4MODw7
	 bCjKoFTfcaDT88IHZFtN8G7BjqWGUrMfG+k/YD/WbGdafvwFtV+4gfOtWYjPUPnv02
	 pazKPndOkZvMth+XhnBccLuLAxQHYiMsy1NsVXEr64fzj7QWSiiZlG5u0EXg4nlRpT
	 Xo1eEvBy6NFSA==
Date: Tue, 15 Dec 2026 05:50:14 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	konradybcio@kernel.org, lumag@kernel.org, abelvesa@kernel.org, 
	Bjorn Andersson <andersson@kernel.org>, Rob Clark <robin.clark@oss.qualcomm.com>
Subject: Re: [PATCH v7 1/3] dt-bindings: display: msm: mdss-common: describe
 additional block resets
Message-ID: <20261215-married-asp-of-artistry-bc5aed@quoll>
References: <20261212045832.2974122-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261212045832.2974122-2-xiaqinghuan@mail.ustc.edu.cn>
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
In-Reply-To: <20261212045832.2974122-2-xiaqinghuan@mail.ustc.edu.cn>

On Sat, Dec 12, 2026 at 12:58:30PM +0800, Qianhui Xu wrote:
> Some platforms provide more than one reset for the MDSS hardware block.

Only some? But you change it for everyone. You need to restrict such
properties per each variants.

Best regards,
Krzysztof

