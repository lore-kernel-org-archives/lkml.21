Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467934;
	b=X5LEprU+KThw5nmc+XnL+X9fmewSoRVtmzMPdHGThB5RegGk6YU0G+iQ1fpKAzgDrk1M
	 SBUqwrXSA0Ip9F0l/3JZisUi0e7WsnNOrM4t6B/5bbDEjHc0rxAWbhuL16kBUxnUttjVC
	 p8VQHqs3DEsQTe10jyvUaub7ds8Xn8tM0cjHCHtNYVWDlwbswmyJr4+3fqz/os2nR8BM/
	 UJnr7e2HoN4T1YkQFPgdMO6AQMVTQ36GYJJUk21Hu6Jmfw7+Zs63YQ+JaWDNA70t7nJ4T
	 4ZO5ZOK/qrkyAU2lQkt0hga7HwU0uTTgbp8VHAz1RVhfNZbh6gIfWQypoH90ZTKadSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467934;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:
	 Content-Language:In-Reply-To:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:X-CMS-RootMailID:
	 References;
	bh=Ino8TVhcW//OW+j6U/AlA3His4r3iPF8Dl5jv9tEnqQ=;
	b=znIeDs0Xyybign0TNe6ucUlhTxWAvtq4nc8NHaBMhW+nA1doXPTvXYEtnFA6nkHM/fEH
	 fa0HiUjbXYQCbKNvt25JtxxWY8/PhyVDIbFZAmMwkwuIQA8uiZHIo6i7SIq/tkqlj0Grt
	 QmDyIK2hyjAHci1Zr0GM3PkPSx44xD2VHAFeleRqth/EXWT9zsDUEoAlA1vdXDIII9Cmp
	 umA4G22BHD4/sTHo4WM0CkHs5+3C6NmQ2qBlUl1SVNjkZnzvLNfhNNv4wOAqW4mmuSUxW
	 AEHFgFGfgj+q5egpZIvFJCA8gqe0AdzlHEBMc1VTEERm8vVPbP8gSnyZgo5JivUNHtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=PUGi5jit;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC359606A6AF
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC359606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=PUGi5jit
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261228142527euoutp023ff833187913b43509b4fadc90d6e6af~1cQ0JWn3i0560605606euoutp02a
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:25:27 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261228142527euoutp023ff833187913b43509b4fadc90d6e6af~1cQ0JWn3i0560605606euoutp02a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798467927;
	bh=Ino8TVhcW//OW+j6U/AlA3His4r3iPF8Dl5jv9tEnqQ=;
	h=Date:Subject:From:To:Cc:In-Reply-To:References:From;
	b=PUGi5jitlrTBIoC6ZDxTAwQh7rU9B81EAEFSoFXkE3kwxH8hxk/20VU9KkKV8xMgx
	 U9rN3EF40QYYXJwNINpj5QPNWLI9jQsGbzxN6/kGT3wgpWkK9f3P4FutsRPb5ZrF/U
	 tRXJc+GpYYCftl3RjSK4iaFygv34vBppZGkvJ0fY=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261228142526eucas1p10fb3df376a60e7be393b2f1a92df9d77~1cQzv2Sqn2813128131eucas1p19;
	Mon, 28 Dec 2026 14:25:26 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261228142526eusmtip15090bbbdc75147a96a258b7c035dc69c~1cQzSWQgG1756517565eusmtip1H;
	Mon, 28 Dec 2026 14:25:26 +0000 (GMT)
Message-ID: <b6d0551f-8a85-44d2-b736-c5455ff7003f@samsung.com>
Date: Mon, 28 Dec 2026 15:25:25 +0100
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
From: Michal Wilczynski <m.wilczynski@samsung.com>
To: "Michiel W. Beijen" <mb@x14.nl>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
	<neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, Heiko
	Stuebner <heiko@sntech.de>, Emil Renner Berthing <kernel@esmil.dk>, Hal Feng
	<hal.feng@starfivetech.com>, Owen O'Hehir <oo.hehir@gmail.com>,
	linux-phy@lists.infradead.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Content-Language: en-US
In-Reply-To: <b6f08304-95ad-4e96-8953-ac280223e812@samsung.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261228142526eucas1p10fb3df376a60e7be393b2f1a92df9d77
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261228070420eucas1p28e29007d89e84a820721b486fcea25ac
X-EPHeader: CA
X-CMS-RootMailID: 20261228070420eucas1p28e29007d89e84a820721b486fcea25ac
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
	<CGME20261228070420eucas1p28e29007d89e84a820721b486fcea25ac@eucas1p2.samsung.com>
	<20261228070406.3306097-1-mb@x14.nl>
	<b6f08304-95ad-4e96-8953-ac280223e812@samsung.com>



On 12/28/26 14:19, Michal Wilczynski wrote:
> 
> 
> On 12/28/26 08:04, Michiel W. Beijen wrote:
>> Hi Michal,
>>
>> I own a VisionFive 2 Lite board, tested your PHY v8 patch set and ran
>> into two things, here are patches:
>>
>> The first is a bug in the series. A pixel clock that runs the pre-PLL in
>> fractional mode makes my monitor drop the link every five seconds or so.
>> That includes 1920x1080@59.94 which you included. Integer rates such as
>> 148.5 and 241.5 MHz are fine. The StarFive vendor driver always sets bit
>> 7 of register 0x1a2, setting this fixes it for me. Unfortunately I don't
>> know what that bit really does, since bit 6 already keeps spread
>> spectrum disabled. Do you or Hal have documentation for it?
> 
> I can confirm v8 leaves bit 7 of 0x1a2 clear: reading the register back
> at 1080p59.94 gives 0x40. My capture device doesn't drop the link either
> way, which is probably why I never saw it. I'll fold your fix into v9 of
> the PHY driver with:
> 
>     Co-developed-by: Michiel W. Beijen <mb@x14.nl>
>     Signed-off-by: Michiel W. Beijen <mb@x14.nl>
> 
> if that's OK with you.
> 
> 
> 
>>
>> The second lets the PHY compute the pre-PLL settings for rates that
>> aren't in the table, from 87.5 to 297 MHz. That brings back
>> 3440x1440@50 at 266.58 MHz, the resolution I need for my display, which
>> the monolithic driver could do.
> 
> I'd rather not go this way. The table only lists rates that are known to
> work, and computing settings for everything in that range would let
> through modes that nobody has verified on this PHY. If you need
> 3440x1440@50, please send a patch that adds a 266.58 MHz entry to the
> table, tested on your monitor, once the PHY driver is merged.
> 
> I'll send v9 in early January. A Tested-by on your monitor would be very
> welcome then.
> 
>>
>> Feel free to squash either of them into your next version, whatever is
>> easiest for you.
>>
>> I wrote these with Claude Code support. It compared your PHY
>> code with the vendor driver, proposed both changes and wrote the
>> commit messages, and I tested every step on the board: first the
>> fallback, which failed to lock with the dividers of the fractional
>> table entries (24x VCO), then the 8x/16x dividers, then the flicker
>> fix after narrowing it down to fractional mode with the modes above.
>>
>> Thanks!
>> Michiel
>>
>> Michiel W. Beijen (2):
>>   phy: starfive: jh7110-inno-hdmi: Fix fractional pixel clocks
>>   phy: starfive: jh7110-inno-hdmi: Compute rates missing from the table
>>
>>  drivers/phy/starfive/phy-jh7110-inno-hdmi.c | 105 +++++++++++++++++---
>>  1 file changed, 91 insertions(+), 14 deletions(-)
>>
> 
> Best regards,

Hi Michiel,

Following up on your question about bit 7: the RK3228H TRM documents
this PHY (chapter 17, "HDMI PHY"):

https://github.com/DeciHD/rockchip_docs/blob/main/rk3328_rk3228h/RK3228H_TRM.pdf

The TRM says bit 7 only matters with spread spectrum enabled, but your
results show it also matters with the fractional divider in use.



