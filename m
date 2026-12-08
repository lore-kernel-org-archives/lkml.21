Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.224.83.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691026;
	b=J2ui7fj150aHvuMQ8d5uERFY1IBXbdJMLgZMifcK/lqyXFtLSwWRfY5GZHv86ZGlVk5W
	 vGlvtSF0UfK3lUoePtrUzMshjLW7DZArj6AN9bPQjXtWPKEdog0oNrzg1+xuGofNhSBmk
	 2TPBK0HN4x/uWoYfy9HWm47wpzd1tKC/Pbe6bhe9mPYwJSM23lemKIJSPxJPbnI5zqFol
	 AtTaaJYbkrnDCq72r5of2BI1jdwftUgAayT/p5TG+Mt+I4Y6LxcgO4dxO3why9ncpRd7i
	 tZ7O9q8/MF4zd4BQzgG4bOxiC8vEXto3z413Vq6fD8C7g07oESt1gcF+MgnQhyTMPNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691026;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=vbxoSb2y/VSZEnfKRDJoM5h9pQU43K0x+a/Ebtn/i3A=;
	b=GkM3oQLBaHqE7iRBkJFEmq5P0+nGSHgeb3vunzp/VpUaZdWCodeaLwWb0zykAH3maLQV
	 xIR0On8xdl2SwtFFs0LrPEqdk2rK6tuHsuYdmHGGqDgAnMde7/NjON/pYNAPTiXRZP22Y
	 yf/Ab8J2bw8J5N3NKZDqTArRT1bdHSU5TOCIW5dHt84ox6pkp5sMU5eNKvGEMzNhE2OtF
	 Wii9KfeK9sKadSJhSOE2BifMjrQWQ6bhqWHGWGmjoNMf17pcjTDv1Zh3fJmQrnT6atb4Z
	 6143O4NX3TuBJiEukMEjAptLy/yuqv8wtdoHfb4vyOMrtimtfyrPKVyVlnPzt7mZPmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Cy0LeQgM;
	arc=none smtp.remote-ip=156.224.83.164
Received: from mail-m83164.xmail.ntesmail.com (mail-m83164.xmail.ntesmail.com [156.224.83.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4E2606A31D;
	Tue,  8 Dec 2026 00:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E4E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Cy0LeQgM
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7010d416e;
	Tue, 8 Dec 2026 08:50:13 +0800 (GMT+08:00)
Message-ID: <c94f689d-64ec-4d01-964d-ec30f883d819@rock-chips.com>
Date: Tue, 8 Dec 2026 08:50:10 +0800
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
Cc: shawn.lin@rock-chips.com, devicetree@vger.kernel.org,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 3/4] arm64: dts: rockchip: Add Mixtile Blade 3
To: Ricardo Pardini <ricardo@pardini.net>, Heiko Stuebner <heiko@sntech.de>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
 <20261206-rk3588-mixtile-blade3-v1-3-49e5e73f3968@pardini.net>
 <90471fd0-37eb-4d5f-ae81-297077ef5db5@rock-chips.com>
 <0543a8a1-b303-4268-8545-5fb0494b7f12@pardini.net>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <0543a8a1-b303-4268-8545-5fb0494b7f12@pardini.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25321306b03a4kunm3f983aff5c9dc
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTktDVhgdT0hOS0lOTRhIH1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=Cy0LeQgMraOjn7DtleqiYKMFLD8QcOvO5Zg/0PTo2h8mPTYtv9cv7bHzjrzHHB6EqUhxMQ5TQMudAusutqy7qXjKo7CfmqDypod74TsruYpF4wI988gn2iJghFaP+XqAQAOL44Ig7EycszjHLd7j0f1C/4TWqePQITlDLCuRUHs=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=vbxoSb2y/VSZEnfKRDJoM5h9pQU43K0x+a/Ebtn/i3A=;
	h=date:mime-version:subject:message-id:from;



在 2026/12/07 星期一 23:42, Ricardo Pardini 写道:
> Hi Shawn, thanks for the review.
> 
> On 07/12/2026 10:41, Shawn Lin wrote:
>> 在 2026/12/07 星期一 1:38, Ricardo Pardini via B4 Relay 写道:
>>> From: Ricardo Pardini <ricardo@pardini.net>
>> ...
>>> +
>>> +&sdhci {
>>> +    bus-width = <8>;
>>> +    no-sd;
>>> +    no-sdio;
>>> +    non-removable;
>>> +    mmc-hs200-1_8v;
>>
>> This is redundant, as the sdhci driver already reads the supported bus
>> speeds from the capability register, except for HS400.
> 
> Indeed; this was meant as a "HS400 doesn't work" marker from a while ago.
> I forgot about it until your review.
> The vendor kernel (6.1-rkr7.2) works with HS400.
> 
> So I investigated a bit; in the vendor kernel, Yifeng Zhao (in ed08d01ec6a94)
> changed the RK3588 HS400 TX DLL tap from 0xA to 0x9.
> That was only a few months before the mainline port, which has 0xA to this day.
> 
> I've just tested, and on Blade 3, HS400 works fine with 0x9 in mainline.
> Unfortunately, the driver ignores rockchip,txclk-tapnum DT property for HS400.
> 
> Do you think I should submit a separate mmc series for those (0x9 by default,
> allow for DT override)? I suspect it might help with other boards too, eg,
> Armbian has downgrade-to-HS200 patches for Rock 5B and ITX, and I think
> Sebastian/Collabora has the same (added him to Cc: here).
> 

I think the upstream sdhci-of-dwmshc driver for Rockchip part
is missing quite a lot of SI configuatation which is Soc
related instead of the boards. IMO, no DT for them is needed currently
but it's worth porting struct rk_timing_priv support to upstream[1]
for each pdata of Soc.

[1] 
https://github.com/rockchip-linux/kernel/blob/develop-6.12/drivers/mmc/host/sdhci-of-dwcmshc.c#L223

> Either way, I'll drop the mmc-hs200-1_8v from v2.
> 
>>
>>> +    status = "okay";
>>> +};
>>> +
>>> +&sdmmc {
>>> +    broken-cd;
>>
>> no detect pin?
>>
> Me and Kevin Zhuang spent some time on it, as I knew you'd ask.
> I tried to explain it on the cover page:
> 
>    The microSD slot uses broken-cd (polling) and no cd-gpios. The
>    socket's card detect is a separate mechanical spring contact, and it's
>    unreliable. The SDMMC_DET_L wiring itself is fine (GPIO0_A4, external
>    100K pull-up, [1] page 24).
> 
> Would you rather I added a comment to the DT, or to the DT commit message?
> 

No need for that now, I was just curious about it.

> We've also considered including the cd-gpios + pinctrl _together_ with
> broken-cd, but that seemed strange (and the driver would ignore cd-gpios
> if broken-cd is set).
> 
> Thanks again for the review,
> Ricardo
> 
> 

