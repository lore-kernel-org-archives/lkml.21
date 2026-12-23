Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035319;
	b=MO2Xh0PI1fPCxx5W4nzvcJjS8Tx0XUqSPVR97UidLjUAW+M4I6TdZ9usvI+fGSJD4rKH
	 NZAHQSjrTk2ewU60/w2Bt56k/rbklAKot8PZO19Li7XuEjocD/vG4IX1l+Q107QDxcETC
	 +Y5VC1V8KP1jE4fs8c8GNKkJIQFtRBmHvGul2Y6AxjNHfU+4zeixNg6ueeCyNtt1mb15K
	 nssMnyzM3Ykz0S4h6h1+zrCoP4wG6hU8pRBELyDbJK6XNQvUXfCf+75t/HCcjmkQcCARt
	 fM3uB+zOkgXF1gLMCwPJnVsfNkaHLZyq5zbM0Txh5rD4PDCpgIxpVMgLAjcZj+/NgKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035319;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=sJ014y4hrzmd1e22EhOe+BxP1/EkGt6G1cKRdhuEvLc=;
	b=wH+8D1vQljdM0fEKzjO2ll3h1gXwloT6Tamhlanf/7Drs+CTqXsbjW1UomaFRzip3RRu
	 jMsVDlpaAesD7rk1s7/I9Gf/uCLLaQ4gB/LM/m5kZjgs/gfp90AJDnutUXmJrofos8nuZ
	 69xqNJLKc2mexWZSsxzUqQ4EdLoJO4WXiz7LDnK5dGod91LFPhlp0vhfVa6Upt1D8NdAV
	 tWOQLlG9l+js4dLDP3VzNbLR/j/zQzmUEpjsBlisVVGXYpOljQov+HTS5Tu4zQDswxlPH
	 Pfq+SfCRrXEv94wr5laCKLU95Oth8f+dLshf1VVXgKmmubqNkL5yfq9hRstlr9BiCpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9BABFBc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C6A606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9BABFBc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88C261F000D9;
	Wed, 23 Dec 2026 14:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035318;
	bh=sJ014y4hrzmd1e22EhOe+BxP1/EkGt6G1cKRdhuEvLc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W9BABFBcncuIA2XEdohEnc+p/Twky13WhA+FInHPdhINeXkm8L9tOrFk3GHrP8uVA
	 S9Avf4rOioF1kHS7xYUDqs+BulQ1dvcvuN/W7KXxcC28oHnRzQeoljQlRjtU4iTo2S
	 2wwHsR1MtV4BOxuG4MMzNdBXsMpTzpcFt3O7k+je3w7sYhBZG0GGtRWQ4sfmSwhDvl
	 cjUjpyK+zxOTjZ7J9icEHUsGZZxQUvwxwMc/zTuXRIs6a+ay92+p8Uy3XgmF3P2n2e
	 Jmg7VFQW8PyrQUsdgIFkh9JLo+ywyYgmhsgve0BVCwOGmqACJyk/+h8uMvz4UfLKab
	 MhMP1wyy/4k6A==
Date: Wed, 23 Dec 2026 19:45:11 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, heiko@sntech.de, 
	linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: rockchip: inno-hdmi: select REGMAP_MMIO
Message-ID: <ayvXX4UYhk4kosx3@debian>
References: <20261130131307.80770-1-hppiscas@163.com>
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
In-Reply-To: <20261130131307.80770-1-hppiscas@163.com>

On Mon, Nov 30, 2026 at 09:13:07PM +0800, Pengpeng Hou wrote:
> phy-rockchip-inno-hdmi.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but PHY_ROCKCHIP_INNO_HDMI does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 53706a116863 ("phy: add Rockchip Innosilicon hdmi phy")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
