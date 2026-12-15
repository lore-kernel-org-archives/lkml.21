Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326179;
	b=vtuhe+nhltAfJ9/8eu0ALzi5f4v7vTWlColgdzIEJt8RV6F55sCaWzD0RzVFTDKCWfO5
	 s+E5u4bCiCnRrLDYsuJSeRbWbHp/3NUldl6mRIMGBMC/NMqnFE9DV83IrRgplUR9EgiA9
	 VgH6JsH7/aE0kYIAd7NM2l5NjVtCaNmXqoG/twL5yNF414sz9wlquhUxx0sAKfpOmhlnN
	 OftKfL9dcZ7s5MJ9+rDOdnGyK8vqvUmx3CuJrHj5QERn2xVAdB3kQjVGDuKd/3ZgDW2BO
	 4QZVWJrvNADazzsYQbvBn+Oe4bMJWAKINlUeTlGHuFDcp9SoLFXwqAr/NDeO+GTGF+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326179;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=lOQrZf6HxJ/sSHkvgupBUtjpsynDozMQSZUoQTcXdi0=;
	b=s7BzTY5tQDjpRRkEELoBwLuhXMjzhaRWaM2b7wjqEQb6CfwlLB1HX2zxoYA6er6BlNh2
	 N0nHlyuxFyl+oJzBp2ja7cte2foxKg9qIeKnlutkuaUtJH5aox5AwQAPVU9t9CIw3QDc/
	 6vxuqcxflV9A57kM1HMPDb6XVv8nHjFNhTUUXYiU6C2LbtDkyycKzo2K9bV3nJnMbb0OY
	 McPClucsoypTUu5yQJ0cZZtpFIuU7v/r+wygD5KGx582Se4eZhZ6qLzyMI/oaViobgxDT
	 BH8b2TknaKgvSbpnC92UPdQa3KSPYNffn8dyO9hYVlYv+5R+PBkTqoXTxXOmj7d9rfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2OgrGLX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D259606A33E;
	Tue, 15 Dec 2026 09:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2OgrGLX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64F081F01564;
	Tue, 15 Dec 2026 09:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326179;
	bh=lOQrZf6HxJ/sSHkvgupBUtjpsynDozMQSZUoQTcXdi0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=S2OgrGLXrnLrSItQBKx3MGoHV4m90OvhVK5NRtFeMR/546ONTos05jOA61O+rmjaR
	 vQSu28covjR/XMxWBVCNn/W0HOMQNpq/eESuh928J7/K9rZjbdyws9XJUiLpnDe7CT
	 9u6lurUiHKRPS18oJBd13W+uwcUVMXQy9+iL2QzqX//W5/gTEEBb/9bJiLJ68oP5+l
	 pLHm0ZsW/eDDZ8BFrBMry9ZuACREKR0j1+DSIS2Yv5owvLi0cVeyQ0294xA0xfGpRX
	 1A46ArGW5Zx12jPqYrn3X/AY4LkpY0mV+rhlIIqRjnDK5Kys9hyhqS/g8IRwdDBdvq
	 jGaee+zY1keAQ==
Message-ID: <042ed13e-195e-4452-87a2-04f93ad5b10b@kernel.org>
Date: Tue, 15 Dec 2026 10:16:16 +0100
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
Subject: Re: Missing signoff in the mediatek tree
To: Mark Brown <broonie@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, linux-kernel@vger.kernel.org,
 linux-next@vger.kernel.org
References: <avw2yoxCfKfHK9Hv@sirena.org.uk>
 <a7337b3d-2621-4c68-b165-904f7b88e4dd@kernel.org>
 <4388067b-a139-4893-b5b6-e4604404d66e@sirena.org.uk>
 <5cb58689-7317-4e8b-8b0f-66f10ef4ce7a@sirena.org.uk>
 <a8c2b438-e07b-43e4-a215-8ba55e887f4f@sirena.org.uk>
 <cf7b3009-34dc-479a-b959-d80488810746@sirena.org.uk>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@kernel.org>
Content-Language: en-US
In-Reply-To: <cf7b3009-34dc-479a-b959-d80488810746@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 20:25, Mark Brown wrote:
> On Mon, Dec 07, 2026 at 07:05:37PM +0000, Mark Brown wrote:
>> On Mon, Dec 07, 2026 at 06:49:42PM +0000, Mark Brown wrote:
>>> On Mon, Nov 23, 2026 at 06:21:18PM +0000, Mark Brown wrote:
>>>> On Tue, Nov 17, 2026 at 12:50:14PM +0100, AngeloGioacchino Del Regno wrote:
>>>>> On 11/17/26 12:13, Mark Brown wrote:
>>>>>> Commits
>>>>>>
>>>>>>     af557feaed1f9 ("clk: mediatek: mt7981: fix "emmc_400m_sel" clock mux sources")
>>>>>>     6fe7aa32b1063 ("clk: mediatek: pllfh: clear state data in mtk_clk_cleanup_pllfhs")
>>>>>>     a3ef44f33667d ("clk: mediatek: Move fhctl_parse_dt call into mtk_clk_register_pllfhs")
>>>>>>     2def5260f4be1 ("clk: mediatek: pllfh: Add ops for PLLs using set/clr regs")
>>>>>>     4587b6170ea5f ("clk: mediatek: pllfh: Add configurable clock ops to mtk_pllfh_data")
>>>>>>     7cbf375f78def ("clk: mediatek: pll: Add ops for PLLs using set/clr regs")
>>>>>>     b7285135ac890 ("clk: mediatek: pll: Add PLL stabilization delay definition")
>>>>>>     efa27fb633420 ("clk: mediatek: pll: Factorise pll power on/off sequences")
>>>>>>     696eb5f8af066 ("clk: mediatek: pll: Add BAR reset register offsets")
>>>>>>     e998b6e82a481 ("clk: mediatek: Harmonize mtk_pll_fenc related symbol names")
>>>>>>     294637d60bc0d ("dt-bindings: clock: mediatek: Add MT8189 system/base clocks and resets")
>>>>>>     dc3a6ae2eeab9 ("dt-bindings: clock: mediatek: regroup MT8195 dt-bindings into MT8186")
>>>>>>     833dc5fe7832f ("dt-bindings: clock: mediatek: regroup MT8192 dt-bindings into MT8186")
>>>>>>     09b156611b0a8 ("dt-bindings: clock: mediatek: regroup MT8188 dt-bindings into MT8186")
>>>>>>     3b372542144aa ("dt-bindings: clock: mediatek: reorder MT8186 compatibles")
>>>>>>     cb47a7976bb5e ("dt-bindings: clock: mediatek: Make '#clock-cells' required for MT8195")
>>>>>>     1a2b86804febe ("dt-bindings: clock: mediatek: Make '#clock-cells' required for MT8192")
>>>>>>     51928be3081a2 ("dt-bindings: clock: mediatek: Make '#clock-cells' required for MT8186")
>>>>>>     24bf5189aadf3 ("clk: mediatek: Reserve missing MT8516 top clock IDs")
>>>>>>     8779893558124 ("clk: mediatek: Reserve missing MT8196 MDP clock IDs")
>>>>>>     afd8231b5a434 ("clk: mediatek: Reserve missing MT8173 topckgen IDs")
>>>>>>     3ccbdb37d10af ("clk: mediatek: Reserve missing MT8167 clock ID")
>>>>>>     dbed26f4c4895 ("clk: mediatek: Fix MT6797 clock onecell IDs")
>>>>>>     8dcfe9e6b3cc7 ("clk: mediatek: Fix MT6779 clock onecell IDs")
>>>>>>     336f7db3af40c ("clk: mediatek: mt6795: fix the FHCTL DDS mask width")
>>>>>>     351444cd006ef ("clk: mediatek: mt8173: fix the FHCTL DDS mask width")
>>>>>>
>>>>>> are missing a Signed-off-by from their committers
>>>>>
>>>>> No idea how this happened, but it's fixed.
>>>>
>>>> Still seeing this today.
>>>
>>> And today.
>>
>> It also looks like there's a whole lot of commits in the mediatek tree
>> that are also in the clock tree with different hashes, eg:
> 
> Still there.

I remember sending a new pull request as soon as I saw your message about this.

https://git.kernel.org/pub/scm/linux/kernel/git/mediatek/linux.git/log/?h=mtk-clk-for-v7.5-v2

...and Brian did pick it up: https://lore.kernel.org/all/axGV3Ed_D_VnzDbs@x1g10/

Not sure what's going on here?

Cheers,
Angelo
