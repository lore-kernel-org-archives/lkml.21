Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.143.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486282;
	b=iNpfbpXLndfpg0A6D0bLEb+pWLlMaFm/2gu5PchqmowVQ9CNgM/RTknw4t60LQUQ7Zsx
	 zdFAd6mPn5o8qm8j35Vx9OmvWR8QgDnd1k4y7Fp514SoqdS03whpIuIYSdRBHiXRjZNOd
	 OCYhmEkcemWBYXYuCicuuVdMuefgoikUev6gj2k86T406GELedZrh85rss03haQ44JeWS
	 elVGNwUYVhIkZu4ZtUUnthJxrqYS3bfQTQ7JSCCMenXRtEkJjECAQnObLXm2mzq8QoopB
	 QDwrHzzJmLzEhhuQnLqFaQnsDeRZO/33zSrrlY3xOSkWZVJb18Rk5RM9sQOtkq0xFXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486282;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XV0jKwmUTJCQqGFMEAjxt8fwDY0ZB8w+jMZtf/DaqZg=;
	b=io42WMSa4TxzRGPBY4P2CcsakDb6sAq26gVr9pQb+REVEMyhKry8i4S4W6Z2+VY4KAqz
	 vsdsI0Tcch4bdUO4VTBGzPzccpTaV3lIDbycsOBe621YaRcbg46ynTOAniQEl3OudU/1a
	 g9jZitxcNKVvBq7CqaSNWUKO+FPFyEXY/DChlG+4epYc9+zz2gUmtqEco6myuqZn/9wfq
	 wLNPCbVo9giJVwfXRnLBYe5YO3AkADcL0oxu545jBgCNIWBai5V9BcRiHGAuQQeALvaT/
	 Z6ocWynw+SrXijcllhZk9aVA/AM39fLj5tM3MiW4BPdogh6ZxpyenPxEEJE/kg+f3tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=x14.nl;
	spf=pass smtp.mailfrom=x14.nl;
	dkim=pass header.d=x14.nl header.i=@x14.nl header.a=rsa-sha256 header.s=zerosum header.b=GldUsqoY;
	arc=none smtp.remote-ip=5.75.143.220
Received: from zerosum.x14.nl (zerosum.x14.nl [5.75.143.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B650E606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B650E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=x14.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=x14.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=x14.nl header.i=@x14.nl header.a=rsa-sha256 header.s=zerosum header.b=GldUsqoY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=x14.nl; s=zerosum;
	t=1798486278; bh=xVqZe6FqX0zUSZnT9+W1/A2cawGdJfRULRS923FOvPY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GldUsqoYum/Rg+FJKkPsm+hC1+cvTFpa1Cyoq1YK51M4e3Y9e+BGLRpkYcHPv7Oz4
	 QF/JSH+JmckkbGLEgbt4cnEhJorclqMnpku+PZR1PHUbJbgw9yq95PJgvrNM2kdFgw
	 DT7dc9RxURLsBfW1GkxFxtJvhUSOGW5yg1F3Q3OWn35s+oKDLRmtqtxQweNrDCqnhu
	 egAsHR6eyneYCBjfHoU3h39VQr8bPB2Q3FGOwo5o9mTuSmm+58c577LslheAHSogj4
	 QAkFTehwSRr0ybq6w8vaPinBTnXPrA9oD0kIxko3Da/olMyQA6xBbWPZhABcztUAdz
	 dXE+SE1HzLkAQ==
Received: by zerosum.x14.nl (Postfix, from userid 0)
	id 3DFE4DD93B; Mon, 28 Dec 2026 19:31:18 +0000 (UTC)
From: "Michiel W. Beijen" <mb@x14.nl>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: "Michiel W. Beijen" <mb@x14.nl>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Hal Feng <hal.feng@starfivetech.com>,
	Owen O'Hehir <oo.hehir@gmail.com>,
	linux-phy@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] phy: starfive: jh7110-inno-hdmi: Fractional pixel clock fixes
Date: Mon, 28 Dec 2026 20:31:12 +0100
Message-ID: <20261228193112.13258-1-mb@x14.nl>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <b6d0551f-8a85-44d2-b736-c5455ff7003f@samsung.com>
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>  <20261228070406.3306097-1-mb@x14.nl>  <b6f08304-95ad-4e96-8953-ac280223e812@samsung.com>  <b6d0551f-8a85-44d2-b736-c5455ff7003f@samsung.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

On 12/28/26 15:25, Michal Wilczynski wrote:=0D
> On 12/28/26 14:19, Michal Wilczynski wrote:=0D
>> I'll fold your fix into v9 of the PHY driver with:=0D
>>=0D
>>     Co-developed-by: Michiel W. Beijen <mb@x14.nl>=0D
>>     Signed-off-by: Michiel W. Beijen <mb@x14.nl>=0D
>>=0D
>> if that's OK with you.=0D
=0D
Yes, that's fine with me, thanks!=0D
=0D
>> I'd rather not go this way. The table only lists rates that are known to=
=0D
>> work, and computing settings for everything in that range would let=0D
>> through modes that nobody has verified on this PHY. If you need=0D
>> 3440x1440@50, please send a patch that adds a 266.58 MHz entry to the=0D
>> table, tested on your monitor, once the PHY driver is merged.=0D
=0D
Fair enough. Would you take a single 266.58 MHz entry in v9 instead?=0D
3440x1440@50 (CVT reduced blanking) is stable on my monitor with these=0D
values:=0D
=0D
    { 266580000, 266580000, 1, 88, 0, 1, 1, 1, 0, 2, 2, 0, 0xdc28f6 },=0D
=0D
If you'd rather keep v9 as it is, I'll send it as a patch after the=0D
merge.=0D
=0D
>> I'll send v9 in early January. A Tested-by on your monitor would be=0D
>> very welcome then.=0D
=0D
Will do.=0D
=0D
> Following up on your question about bit 7: the RK3228H TRM documents=0D
> this PHY (chapter 17, "HDMI PHY"):=0D
>=0D
> https://github.com/DeciHD/rockchip_docs/blob/main/rk3328_rk3228h/RK3228H_=
TRM.pdf=0D
>=0D
> The TRM says bit 7 only matters with spread spectrum enabled, but your=0D
> results show it also matters with the fractional divider in use.=0D
=0D
Thanks for digging that up! The same register table shows bit 7 resets=0D
to 1, down spread. The common helper writes 0xa2 as a whole and clears=0D
it, so the fix restores the hardware default. =0D
=0D
Maybe that's worth a line in the commit message?=0D
=0D
--=0D
Michiel=0D
