Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043912;
	b=pXe3iNDOUmYG+tMcPeZIMHdZsBwP3N763TodeL8rpyKOg8m34dTHC8NaZbKRBsT1DhIm
	 mrY76j+VEzfmoQMgKNX/71cDDBKPQi89DBEZVZDg9xX7N//9Y6M9m6Whlle8KXQCL32l3
	 SkRqW3KSoPwCNMBRRPbrVMEqKXdnJv4kp6o8buKPefTeBvbebAqvB/NzcnlY3cqgQPYZb
	 ZwC2i0qBPm1cPq1PXAO9DTKfI7h9VN35ExCY2I4UOxjbpVtKa/uQ63nnmNy1trdIkWpAt
	 +8KByXdQOMNWh60YW63fVMHxMyuOxl4SmS6QAyDW2ZO7u1nkQ/Uq4GsYEJz37feNkiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043912;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=3e4R8NAnqZP4iQ2Cdns0f48TX1dRV8z4gMjaZuRRHQI=;
	b=2inYcsJgXMyS/Rb84l0lBOc1bNHLYXy+CiFNJfHg5j1tkAYwkhheoK0IwbiVLD93Owtr
	 sCajsDORhDFEiCxoTRYJ5sAfPgKRHDAQyXb5MNForQMyGSGHzYF1Gqs7OeYG6RobgbWeU
	 mKeMQlysDs3VMPP3MgMRwSZYkCxerQaMavlCXTyABHV3o7IN07/UOKtcv4lQ7CR/Qk2vm
	 O72Q4FFSFzic5dJwFH4nsV1f2Zz5Emn17mgwXPbzTkDGY8O7zqNPJbRoq77CpmXBQoIyg
	 HdyePjVpDaRoiRAfTci1VLlj6SInQg2mgn7TskfDys9OpX7nlgeucVml1NFmSONV2MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3P8Aq++;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700C8606A31F;
	Wed, 23 Dec 2026 16:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3P8Aq++
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA4131F000D9;
	Wed, 23 Dec 2026 16:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043911;
	bh=3e4R8NAnqZP4iQ2Cdns0f48TX1dRV8z4gMjaZuRRHQI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=o3P8Aq++rLYQH+p+frzA8l6+4e2wqZX5g0tPfJHJvr+ZPpuULFeuQsA0Ug7F1MWug
	 L3I46zuFBJ/V5NKWBSaTxs4ani6/4YKkAK5zxebGZIgo2mRU7Z9B6z06x24Y5/yVa+
	 lpU6KQ91rGaEMsEx7RnmthMOvDOFf5kfzAWLj1eEPc+Y8uhEO24efuSU/VtKxdUVlJ
	 Jg2LKqh56jlkhGpk7EoOX+ueaPvfmeA5P290jGNrxUrGJFru+lHcBJZy1co+XktsoP
	 B/XtH1SfT9R8ykT0HHuHk1eXRwMuXgJr6Fgnv5LS1pcmFqzOljK2ry5pVw8pyEJrQT
	 4OSNPrSBEk5WA==
Date: Wed, 23 Dec 2026 22:08:21 +0530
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
Subject: Re: [PATCH v9 07/10] phy: rockchip-samsung-dcphy: Name the
 transmitter helpers and ops
Message-ID: <ayv4xSf5o0aATY60@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-7-fad1cfe7f536@gmail.com>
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
In-Reply-To: <20261204-dcphy-rx-v1-v9-7-fad1cfe7f536@gmail.com>

On Fri, Dec 04, 2026 at 11:18:57AM +0800, Jason Yang wrote:
> The block is a combo PHY: it exposes a transmitter and a receiver, and a
> later change registers one struct phy for each. Prepare for that. Give
> every helper that programs the master lanes a tx_ prefix, and move the
> phy pointer, the lane count, the master reset and the PLL state, which
> only the transmitter uses, into a struct samsung_mipi_phy that the
> receiver can have one of too.
> 
> Name the phy_ops and its callbacks after the transmitter as well, so
> that the receiver can bring its own rather than share these.
> 
> No functional change intended.
> 
> Signed-off-by: Jason Yang <jason98166@gmail.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
