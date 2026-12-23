Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798002863;
	b=nXP/tXMVFs+U94xPjtWK/5NYeP/9QwtqMS555wDJrCJcriCSve8NSvdxpMt/y28qBE6k
	 NIatBL1+Tg+UV0jJ79raq78qYqV5aaFh2Io9+a9i3D1uNMDDZr/1RZHG7hPcm9famBPpn
	 ZqPngjlbRqmmV3aCvRb/1ds2dZns1SrH6Gvnj+e0n2l75e1FFwTfSRvUDII3P4QKTks0Q
	 zD15mReGqijPDkljAO0KamdNicy3yju2oWEEdCkfT57xJh0v5Zo+jkiSGn3Muz1u/lBZe
	 b5plELh3AtB9LH+1mMh0THWXPOOlNU+tt3a4l8z2cSOt5ChwXqx5dNhAtWmN96EW9Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798002863;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=1FvwEAoRhvtHMElUHZkckWuq8tWsLwcoHSaZifaRQcc=;
	b=BhN13sPhwxsb/RAg1QR9zHXcEi4w0Z90LVwioWkqdBnshS9r9G73fqZmDW3NNEZquoRL
	 SOd8D+LsC58iBJyLoieE5Olkg+ILuXDI2bCAUWcaNTYsnMgfTnfRlXv1KfHPhuWulpD9T
	 q9svuDbrb/O8oCHxO2pkQ5cK8aR4r6MNOmL0EdbSiJWAYxPCgipeURc3KOWhkqY6DpPyc
	 dm3dpPScUdNllY9yKVY4lHAA2ouShLTfB1eJAkyolDUyJVcgR/4zuFS2mEkskWP6PYN7M
	 gJCieE0XrIdM3E5sTcE4zOW0PI59NvPYzfX4P/+Ur0mdCsmv6PqKSNnkfsHwdpdkd9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="di/RciW2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04680606A333;
	Wed, 23 Dec 2026 05:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=di/RciW2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2A21F000D9;
	Wed, 23 Dec 2026 05:14:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798002862;
	bh=1FvwEAoRhvtHMElUHZkckWuq8tWsLwcoHSaZifaRQcc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=di/RciW2V7fYvNcFweNgp3UA0Rm7Zoj3DSl0CaKbJBdJ6qbNoXjnIZHH+JmUlnWaT
	 GgwqihlI8qCQ3q3+evyQ6wwhsCrXELaauv0TMm91QFCT3HN0Ulg/GmUc8nCUFJLglT
	 vpuNHl1ZhC2LVkGbUvqBWWETPOY3lyHiv5IpGemmT5BA73/EI0ZP8Su9aTJmbDX5Y5
	 CPBPw45f48hgvXvQAwlmGM8dUSFcNo35zueWht/s8eVW53Kbyts/W4CKP7Xexs0HuV
	 OLC5RyLqlVHxH8m/zVJmn7K2wPnOQC//7qaodQMWiRpdKnEjNW5VZJvHOONqdZScYa
	 TXkgTKUn56Ymw==
Date: Wed, 23 Dec 2026 10:44:12 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Manivannan Sadhasivam via B4 Relay <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Jeff Johnson <jjohnson@kernel.org>, Eric Dumazet <edumazet@kernel.org>, 
	linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, 
	Bjorn Andersson <andersson@kernel.org>, Chris Lew <christopher.lew@oss.qualcomm.com>, 
	Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>, Raj Kumar Bhagat <raj.bhagat@oss.qualcomm.com>, 
	Juha-Matti Tilli <juha-matti.tilli@iki.fi>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>, Daizhuang Bai <daizhuang.bai@oss.qualcomm.com>
Subject: Re: [PATCH net-next v7 0/4] net: qrtr: Add support for using
 identical MHI endpoint devices
Message-ID: <aytYjt6_Xne9roLL@debian>
References: <20261216-qrtr-multi-ep-v7-0-b7634376bfe6@oss.qualcomm.com>
 <20261219101652.525a28cc@kernel.org>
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
In-Reply-To: <20261219101652.525a28cc@kernel.org>

On Sat, Dec 19, 2026 at 10:16:52AM -0800, Jakub Kicinski wrote:
> On Wed, 16 Dec 2026 10:03:05 +0100 Manivannan Sadhasivam via B4 Relay
> wrote:
> > Merge Strategy
> > ==============
> > 
> > Since both QRTR and ath drivers are falling under the networking tree, the whole
> > series can be merged through netdev tree.
> 
> 
> Doesn't apply, unfortunately, the ath12k patches need a rebase.

Okay. I'll send the next version once -rc1 is released.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
