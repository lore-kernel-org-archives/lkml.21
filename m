Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975225;
	b=hc2uhJ55lPNQ+jyBnzdR8nOUTvYa1HIPITt7cya3/EexBllV2DtkpdRzsoe8co98P37m
	 4xOZvEUsB+/sFzFqekQB3Rn5ABpTlarWmRVFwGqLnbaSPd4y21GF9sSphCCwhyeHEFBf+
	 Z3rWATlHtwCv3aNLn0mb9PY+DWykuB5Ll8pM6lKIHaahrl47awIwwvL74/fh7HaV4WlJm
	 v7ZePIKfdFdi8NDIA/6APRNNfUNBYAH8g0tBH24O8hLK+czSAGlqMvI7/1KKoUyG+qDMV
	 dBTYvbkN/tkqFX1yfGaGRfpxr93kvJMwDPVdN7XYqKVrn7uTlrN6Q4d3ySt+Rw84Dtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975225;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8KHxixDZwj7XFKetOIXE0ssHAFHgLIHkDHmDe1lE6GY=;
	b=QcacsYjUhsS/ZUwk/LL1CrqzUvKXMHjoHS32CbHwtRWcOLhVozueIRa9Eb+D0+PP8vjQ
	 R6b0szZsZsfvE+vM7NWCo3HJcJriwNG/tw77lS+cdlAam0pyjup6lq6J0xPK0S8P1/zH3
	 nFC0QZEZxZz1HapKcCJuTRnWpbxk4RjfWUnEiAE9lGf46xAUrNoCxeDpLH1M3UTOgsKUs
	 nrdwavdAO1xmgn89dTL5IRzlOTmo7u2nbXXkKlLMQr/oHKRx5c2a+B228KwKORSQ7EZW6
	 GVZxpEF6zV0WDohaGsB6BGt9poa7bQhOl/oOoreca6TqSqf++cgfEXtt+2ioLeEbh9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=kvODXAoP;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202F0606A681;
	Sun, 29 Nov 2026 18:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 202F0606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=kvODXAoP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=8KHxixDZwj7XFKetOIXE0ssHAFHgLIHkDHmDe1lE6GY=; b=kvODXAoPHHRIz3fk3T8CtbEcQ4
	f1/2jvQym2MKkofMM3iY8jcCZd9Xe2lZSWIl/AYwdZCpb859l8Q8EgUNLxj+JbiT4tembpTf6ezZ2
	heLtIoFXgLznWHdc0rQaE6FEwIT9fvqvpzROlgeLNfxzDlMrI1tT029Y1qjDB27J3Z7Gkfw+paheq
	GrYmMstX3B43tQk+MrJNKnspzLPK4bagGEZC/zk/oD1cjkkR6zjXs0pozZOE6RyLSMeN4bRMVW237
	Gb7kPcfmR1WEgoOD+9I6+l3hKY4MF1TBb3ZGNeNRZYvEKu3eLlty1Tx+2x3dviNyVcr8dVDkGNaXj
	i+rYKARw==;
From: Heiko Stuebner <heiko@sntech.de>
To: Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Damon Ding <damon.ding@rock-chips.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Dave Jones <s.dave.jones@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH v6 0/4] Add eDP support for RK3568
Date: Sun, 29 Nov 2026 19:00:05 +0100
Message-ID: <179597519571.476244.3892798492051593111.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261114083339.600986-1-damon.ding@rock-chips.com>
References: <20261114083339.600986-1-damon.ding@rock-chips.com>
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


On Sat, 14 Nov 2026 16:33:35 +0800, Damon Ding wrote:
> Picked from:
> https://lore.kernel.org/all/20261030064905.2248999-1-damon.ding@rock-chips.com/
> 
> The 'rockchip,rk3568-edp' display binding, the RK3568 support for the
> Analogix DP bridge driver and the RK3568 support for the Rockchip
> Analogix DP driver have been applied to the drm-misc-next tree.
> 
> [...]

Applied, thanks!

[3/4] arm64: dts: rockchip: rk356x: Add eDP controller and phy nodes
      commit: 3e016cc87fb9ff7b4174f9338cbd31314428c1a7

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
