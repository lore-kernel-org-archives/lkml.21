Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463991;
	b=B2svtUy38odjlc9QteK212L4DI8anEfKRhu/PnJJsGq3LwfySTnOpCLcCcQ1nomF5NTX
	 gGKwjWwChLZoFbbc1oZ+oj6wy0/a54DNzPzeDmdSqoTcEDNSLflzoMhBkNErLIhYL3F0l
	 YW7qlaH1HwwGMKTU31va+GN1vqY+NKSC6lR0zt6hq4ZIMIeUC4ilLFPvlIzXtAwoz0mwT
	 XmPMk+GBiBk64IBUFvSPa2K2GzdDkavi8dWARjanOeby8hfuhHRz1BxOJV56+DO7gaQkz
	 HcEHTeaYlkdOnLAwNXVJaHEujJMSCrUZAZZ2aD/HlmdwHNotV0L/Y1NddSCfLtitX+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463991;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=mMbUzIHrZnBV1RC1K1pZGPNXyB4UD2oEEiMR50DCUeE=;
	b=JftXKcGZtwnQgJnaJDRr/oLs4gMmeRTlreCYtcL2dnC0VqkS+HooDGVYMMDhcqc1EwEg
	 5I5Tv1L+1RkvdZT1NO385Xw8MnHaiO984zi8HUhpBcrmpiyZFm1EE1AVq+BqR4SgkB09K
	 lq3dZaVPE+eiDa+lDqGB1Mzu4ZwzrOh0pAQkeTH433obVGwkidUzRlwPt7xxWWDzqitaK
	 EnITwIfx9orFtc4JtwdC2IJeDzg6DlL9ZPOsfapDajTyQw0fdDn4bbb5mBEidSk8n0ZQf
	 wnIPYS4/mI6fJb4qbygVtwzHIGJ+oTsrpJ3XDQXl1FklKZZI3ZMW4nSatzIJxtc75rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=eHeXnIv+;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D80606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D80606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=eHeXnIv+
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261228131947euoutp0173db22e30eda998897a32afe8450aaa6~1bXfeccis0868808688euoutp01c
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:19:47 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261228131947euoutp0173db22e30eda998897a32afe8450aaa6~1bXfeccis0868808688euoutp01c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798463987;
	bh=mMbUzIHrZnBV1RC1K1pZGPNXyB4UD2oEEiMR50DCUeE=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=eHeXnIv+/1bWDjWuDePdNEDReTriu23PLi2AzHlU/6PLYKloWyiec73eYySJTvoq9
	 i8Fq7Hsxm5KToOeXuQ21X6shTehQH2ZlY23jUsjqQ9qWW8aDBQI2K8bSbK4C7lpJNT
	 hZDFraA0NSZuOndCdzgOpASBKax1ulUZcY1YyJZM=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261228131947eucas1p2b2b45a070649ebb1d52b2869925ffa7d~1bXe5mnxB0771307713eucas1p2m;
	Mon, 28 Dec 2026 13:19:47 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261228131946eusmtip13d71d92f93247da687d355d20d5d7d83~1bXeY_jIz0933809338eusmtip1C;
	Mon, 28 Dec 2026 13:19:46 +0000 (GMT)
Message-ID: <b6f08304-95ad-4e96-8953-ac280223e812@samsung.com>
Date: Mon, 28 Dec 2026 14:19:46 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] phy: starfive: jh7110-inno-hdmi: Fractional pixel
 clock fixes
To: "Michiel W. Beijen" <mb@x14.nl>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
	<neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, Heiko
	Stuebner <heiko@sntech.de>, Emil Renner Berthing <kernel@esmil.dk>, Hal Feng
	<hal.feng@starfivetech.com>, Owen O'Hehir <oo.hehir@gmail.com>,
	linux-phy@lists.infradead.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Content-Language: en-US
From: Michal Wilczynski <m.wilczynski@samsung.com>
In-Reply-To: <20261228070406.3306097-1-mb@x14.nl>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261228131947eucas1p2b2b45a070649ebb1d52b2869925ffa7d
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261228070420eucas1p28e29007d89e84a820721b486fcea25ac
X-EPHeader: CA
X-CMS-RootMailID: 20261228070420eucas1p28e29007d89e84a820721b486fcea25ac
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
	<CGME20261228070420eucas1p28e29007d89e84a820721b486fcea25ac@eucas1p2.samsung.com>
	<20261228070406.3306097-1-mb@x14.nl>



On 12/28/26 08:04, Michiel W. Beijen wrote:
> Hi Michal,
> 
> I own a VisionFive 2 Lite board, tested your PHY v8 patch set and ran
> into two things, here are patches:
> 
> The first is a bug in the series. A pixel clock that runs the pre-PLL in
> fractional mode makes my monitor drop the link every five seconds or so.
> That includes 1920x1080@59.94 which you included. Integer rates such as
> 148.5 and 241.5 MHz are fine. The StarFive vendor driver always sets bit
> 7 of register 0x1a2, setting this fixes it for me. Unfortunately I don't
> know what that bit really does, since bit 6 already keeps spread
> spectrum disabled. Do you or Hal have documentation for it?

I can confirm v8 leaves bit 7 of 0x1a2 clear: reading the register back
at 1080p59.94 gives 0x40. My capture device doesn't drop the link either
way, which is probably why I never saw it. I'll fold your fix into v9 of
the PHY driver with:

    Co-developed-by: Michiel W. Beijen <mb@x14.nl>
    Signed-off-by: Michiel W. Beijen <mb@x14.nl>

if that's OK with you.



> 
> The second lets the PHY compute the pre-PLL settings for rates that
> aren't in the table, from 87.5 to 297 MHz. That brings back
> 3440x1440@50 at 266.58 MHz, the resolution I need for my display, which
> the monolithic driver could do.

I'd rather not go this way. The table only lists rates that are known to
work, and computing settings for everything in that range would let
through modes that nobody has verified on this PHY. If you need
3440x1440@50, please send a patch that adds a 266.58 MHz entry to the
table, tested on your monitor, once the PHY driver is merged.

I'll send v9 in early January. A Tested-by on your monitor would be very
welcome then.

> 
> Feel free to squash either of them into your next version, whatever is
> easiest for you.
> 
> I wrote these with Claude Code support. It compared your PHY
> code with the vendor driver, proposed both changes and wrote the
> commit messages, and I tested every step on the board: first the
> fallback, which failed to lock with the dividers of the fractional
> table entries (24x VCO), then the 8x/16x dividers, then the flicker
> fix after narrowing it down to fractional mode with the modes above.
> 
> Thanks!
> Michiel
> 
> Michiel W. Beijen (2):
>   phy: starfive: jh7110-inno-hdmi: Fix fractional pixel clocks
>   phy: starfive: jh7110-inno-hdmi: Compute rates missing from the table
> 
>  drivers/phy/starfive/phy-jh7110-inno-hdmi.c | 105 +++++++++++++++++---
>  1 file changed, 91 insertions(+), 14 deletions(-)
> 

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>
