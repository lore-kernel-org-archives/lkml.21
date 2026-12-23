Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035401;
	b=B5KSGauig7NXT4p9C3dOzJdBklWnsMU0AZ95eKAgl2yItw54Qh5YL98r/NfJNTao00ox
	 sdS3iTiyNFJsBR9S8GW3f7IN5OKpggheO75OWuq8WTqUvvGe4CnmstWMe9tCRWQo6Pp3D
	 d0RvB1HOwy0iLps+Q9oAnJXudyDjugq/09PtcuR6uJevqa33K3GbzUxVXx1khJ2kZUzMl
	 k5QFqp1p4Vh0CCF5Z8eji513m03x+4fiD5YrQdDCKDIzpUT+99sBXitWblKbgYznZcUhC
	 h5zfumS8Y3o0PcsGZ7+yeyn73AoYlvRrTwZMUlZlHU7Xc8gAbMwIzKMe1tUDJsn2+Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035401;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Mx1L4zuIUOvz4K/CrXWr8Oyp3FviYa4PZAo/+T6kMoE=;
	b=RR2d0DxCoLpj7dRI7Q4MpPAPVO1nh81RCu7DlHOIzw6/bi1I8s11jXUx6KsYD8J0FpFf
	 4SDnF5ZekMSV/t+AVb0JaAsMBbvBiy6E8ZnjSdDct5IQIsE6KjqYEnNe4T/hcmAND/w39
	 dacchMsD1drFay+dz7fI4++A5w4XDdIwuQrzde2f27k0t15frkRHhWas+bFBWLV++i3x7
	 cEoBn2MPNsJSz4GuWoJoqSTQVDnG6nykr+h4IAvVItX1fYl7XWI/g1v7KONKG0FtzkFA+
	 lS3IDYhcEb6mOllf559asAfuifdyq3jNBXKXBAsCFiXtVn3O/N33E0719odZYusK8oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3aqNgKJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FAD606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3aqNgKJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 035CA1F000D9;
	Wed, 23 Dec 2026 14:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035401;
	bh=Mx1L4zuIUOvz4K/CrXWr8Oyp3FviYa4PZAo/+T6kMoE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=o3aqNgKJfFzxbEi3nxDtPr/Q5NsUnTi2zAe1sTUXHNVnCTPwZmuNesDt1ILiVddUq
	 LG7VBFyDz0ed7WEgDdb5r0qckao7sbx9KqtIrrpb/Yefs/mA00ACYCsYSOon3pPMYa
	 ryhFNfqSMJ7M7mgtqfmjVii1HUrRDm8e6fko2/giWIXRP31jTZGrDViQ0DUcmBHMUJ
	 6hP1HRfRabC+OVjH+7PQhjtysRK5lnR0byGhmBy/Hccf7gBCFAF9Lz0GNG2c/k4vsk
	 j25LfT0yyoq8GIvLWUrejPntBXfFEnZSiUSWwns1bNXPvf50EQhdmfXW6su0IJoXs7
	 2b6r7Ih4mohdw==
Date: Wed, 23 Dec 2026 19:46:34 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, 
	linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: eswin: eic7700-sata: select REGMAP_MMIO
Message-ID: <ayvXvFMTiNhmoNxS@debian>
References: <20261130130935.80028-1-hppiscas@163.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261130130935.80028-1-hppiscas@163.com>

On Mon, Nov 30, 2026 at 09:09:35PM +0800, Pengpeng Hou wrote:
> phy-eic7700-sata.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but PHY_EIC7700_SATA does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 67ee9ccaa34a ("phy: eswin: Create eswin directory and add EIC7700 SATA PHY driver")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
