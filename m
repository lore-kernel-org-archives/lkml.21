Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043772;
	b=m1RNOO8fI6sbqk55vvKAJqGS4aap0gpcv8mMuK8d19VtF1f/64TY/E3ZxX8Pv0LC/EIl
	 XlaWgFM4nVPMQY9lsnxEJWPfQV8vq1A4XoXY3Tnb1m8RVKo0lpn25KthAOkES45FSpfhm
	 5RrEvfbl56C71zZthBfOaAXKq1gsHvUgMGYXnpm/7ONIfNOOuq7WajOMc2+MWo2BJwh4X
	 rMAcMXJAKmFJ3wI82SIl631MQJJzAaZTfi25S+2WbcbNDwlZivc1rVvmWevd+2saGK0UW
	 AxSsF26On399PNhmLJqUx0OC6gJe8m/IrbiVg0tm4MvbOiqUMBdlky/qo54FX7aX01g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043772;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=qzF7Ok9go71s8uOkh0Oyk/6ZmGjqv0nWrofZbiMFLhE=;
	b=mzA5G8rs8O970f8swSyN79f20ragsNXBkGTZ7t1p95MmKQ656/DL/VnHbW+J3+OpFI+h
	 drpCb2Beivagcn9B7JZBpUlRDEmRmJTULx+phm7dOzaUMhx+CfoguSdTH/zskMQ/Ktl0c
	 l7VHUkQgGOd2VnwyqgcTs3IF5kXG3txJSJwvJJVUszgTtHTWlboI4gaoxuwoUCFrR3RjC
	 d2VEsvbnJeJ4bXwMVJQAH3X+l7nx/e5Jyl/Mz7eDqs9Z7zQ23HX0Bv/VErT5xtkOD3AUx
	 IK40EfU67I2qhvYZs5yqhHAFuGIMZWbmbuBmkR5cSEM2fY/F6mSLGBMNRzWyzQYbxbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMIUoqYS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 249E2606A31F;
	Wed, 23 Dec 2026 16:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMIUoqYS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D5691F000D9;
	Wed, 23 Dec 2026 16:36:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043771;
	bh=qzF7Ok9go71s8uOkh0Oyk/6ZmGjqv0nWrofZbiMFLhE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lMIUoqYSQREXNJjFAUSz2koMh3ylEIGs+Jk0vBV3pn1wgK6MMElYnlQk+MPCBe/qZ
	 UznFPxFh/uF3e2iVXKNQmRt4pycxFE0to58fqp8krFwY7XkSkG2fEcQed9sHnt8V0A
	 TdGPqHwjJ5GtvODTpni9pujWgHbnOzClKGW9wnTWYH8mOGQgf0iSBwnTxKHHTxRiqG
	 EorKk/K8nAl0jIP2GitMUHh+vZYqJFIqKNmSd1f5iOZyhX7FpAE+f6bk/HrMcpcZVo
	 EnX2qUvOV09uhY5hUk2xcnTpklS1spNSpqpB5zmfVzKzoL2oHaLWqfwK2XVV9x9Ukz
	 qJ2eEfTjynP3Q==
Date: Wed, 23 Dec 2026 22:06:01 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jason Yang <jason98166@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 04/10] phy: rockchip-samsung-dcphy: Always write the
 rate-dependent registers
Message-ID: <ayv4JCcGhThoD6Zk@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-4-fad1cfe7f536@gmail.com>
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
In-Reply-To: <20261204-dcphy-rx-v1-v9-4-fad1cfe7f536@gmail.com>

On Fri, Dec 04, 2026 at 11:18:54AM +0800, Jason Yang wrote:
> The lane timing init functions write DPHY_MC_ANA_CON1, the four data
> lane ANA_CON1 registers and DPHY_MC_DESKEW_CON0 only above a data
> rate threshold, and the registers have to be zero below it [1].
> 
> Today the APB reset at the start of every power_on provides the zero.
> 
> A later change moves that reset to runtime resume, so a power_on at a
> lower rate after a higher one would keep the old values.
> 
> Write the registers on every power_on, with zero below the threshold.
> 
> [1] RK3588 TRM: sections 22.4.2 (reset values) and 22.4.3
>     (DPHY_MC_ANA_CON1, DPHY_MC_DESKEW_CON0)
> 
> Signed-off-by: Jason Yang <jason98166@gmail.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
