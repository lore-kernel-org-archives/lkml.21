Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302978;
	b=HDjth1rNWTzVQrty0ONGw2+xWnsf43EKYCDcAot4SZ+nbXGUWyzWQgiKOEPksKAmJgwN
	 zUYyWRjIwWG5zhboDprkUn/ceMi2YP9tVajbrgXY7psJ/AqfMYw1LXA/tPkzf0STrxZ+p
	 B74DPWAEmVskuZOWa0/wsU5mD2jijizzR32B7FZw0kwH+QO10sR57U9+C2NxmkOFUTClq
	 KfSBF3X8q0xVr/kTHepfBMEAKi8hGuj6XCHx8CBeTyqdhrxzU6R/zmxDzEEfBE/lmgsnv
	 1oMbPJl8SaUrCizS2MgMNrDiGkjH6t6viYp5/N3WOibNzs4b7laYg/TyJ4QEA3a9tSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302978;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=M1UAII5WP/7BbBMRTn6N/nCd0uBus6iRx2pSHnDgTUE=;
	b=MkXCW/lkK7BWyivyy6yYvUu0BGO9j3MV8TAmWvZc7olnHqjex2Z1AYz0TnTYnqD2U43w
	 UCtj+7YnDZsV28PcxHQ51cj7uZWFLX/HjmHI2L8MszuET3lss90ad4oNloMRJcxXCcgau
	 6yorFCp62linNMmVVy0LDD0nUWB4qcM1Gnhg5tiSjGgj5B3TRxo4MK+JL1kdAvDSj1ml8
	 bhogVzvawRL9YbAFiiErN0dqSqiMUrTlxGcQh/WS2r5pmOMFLVpRvtIC4+iLchJ6o3wKg
	 EN3RC3w6LAEGgblldzCbb00/4ViPsy1fRp2PDVVosEwi6yGT41RIttjl2t26m8i14IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=nTdOAvei;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C27F606A32C;
	Thu,  3 Dec 2026 13:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C27F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=nTdOAvei
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796302975;
	bh=apNEohvhXj8qlyAGwu11RDFO4NzUiT1s8A0OigdCnVk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=nTdOAveij6aYtoED6UKwen9MiSdl/qxUK4SVRYdrSCH2s4xlVuuaEB5LQGKYU3LqQ
	 jPoVVSC1tAiJ/UTPfw4z02qYmToQJ/0wH97PaDALM1W8h/NDPMrr2DuaTSPYS64zfu
	 sFMOD6/jiE562vz/hs1lvVckFx1q28/70XWWbJXVfy3JxrA/mi93q+twsp281qP6iS
	 4KtV/qoYhkZYE8wBhtK2XKbD+wD7SbBVDFyIBUGPq2InuaP9W3YAF59J27HEJSdxtb
	 PDlQg0LM2zqa4OMhSLg3iAIEQpL8fGBSE5P0OhjbMA7fY6Q2XMXwnmvWETMSst4qWi
	 erqVcAuzZfyyQ==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 1155C17E05F2;
	Thu, 03 Dec 2026 14:02:55 +0100 (CET)
Message-ID: <ebcbc945-20f1-4f32-ad33-7a3318187661@collabora.com>
Date: Thu, 3 Dec 2026 14:02:54 +0100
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
Subject: Re: Missing signoff in the clk tree
To: Brian Masney <bmasney@redhat.com>, Mark Brown <broonie@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
References: <axAE9uEUKpfsus8Q@sirena.org.uk>
 <CABx5tqJ=AOigmM1FXW1yn7mQVV0g2QpyQV+4z2EXDrzP4RE6Tw@mail.gmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <CABx5tqJ=AOigmM1FXW1yn7mQVV0g2QpyQV+4z2EXDrzP4RE6Tw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/2/26 13:25, Brian Masney wrote:
> + Angelo
> 
> On Wed, Dec 2, 2026 at 6:46 AM Mark Brown <broonie@kernel.org> wrote:
>>
>> Commits
>>
>>    6fe7aa32b1063 ("clk: mediatek: pllfh: clear state data in mtk_clk_cleanup_pllfhs")
>>    a3ef44f33667d ("clk: mediatek: Move fhctl_parse_dt call into mtk_clk_register_pllfhs")
>>    2def5260f4be1 ("clk: mediatek: pllfh: Add ops for PLLs using set/clr regs")
>>    4587b6170ea5f ("clk: mediatek: pllfh: Add configurable clock ops to mtk_pllfh_data")
>>    7cbf375f78def ("clk: mediatek: pll: Add ops for PLLs using set/clr regs")
>>    b7285135ac890 ("clk: mediatek: pll: Add PLL stabilization delay definition")
>>    efa27fb633420 ("clk: mediatek: pll: Factorise pll power on/off sequences")
>>    696eb5f8af066 ("clk: mediatek: pll: Add BAR reset register offsets")
>>    e998b6e82a481 ("clk: mediatek: Harmonize mtk_pll_fenc related symbol names")
>>    294637d60bc0d ("dt-bindings: clock: mediatek: Add MT8189 system/base clocks and resets")
>>    dc3a6ae2eeab9 ("dt-bindings: clock: mediatek: regroup MT8195 dt-bindings into MT8186")
>>    833dc5fe7832f ("dt-bindings: clock: mediatek: regroup MT8192 dt-bindings into MT8186")
>>    09b156611b0a8 ("dt-bindings: clock: mediatek: regroup MT8188 dt-bindings into MT8186")
>>    3b372542144aa ("dt-bindings: clock: mediatek: reorder MT8186 compatibles")
>>    cb47a7976bb5e ("dt-bindings: clock: mediatek: Make '#clock-cells' required for MT8195")
>>    1a2b86804febe ("dt-bindings: clock: mediatek: Make '#clock-cells' required for MT8192")
>>    51928be3081a2 ("dt-bindings: clock: mediatek: Make '#clock-cells' required for MT8186")
>>    24bf5189aadf3 ("clk: mediatek: Reserve missing MT8516 top clock IDs")
>>    8779893558124 ("clk: mediatek: Reserve missing MT8196 MDP clock IDs")
>>    afd8231b5a434 ("clk: mediatek: Reserve missing MT8173 topckgen IDs")
>>    3ccbdb37d10af ("clk: mediatek: Reserve missing MT8167 clock ID")
>>    dbed26f4c4895 ("clk: mediatek: Fix MT6797 clock onecell IDs")
>>    8dcfe9e6b3cc7 ("clk: mediatek: Fix MT6779 clock onecell IDs")
>>    336f7db3af40c ("clk: mediatek: mt6795: fix the FHCTL DDS mask width")
>>    351444cd006ef ("clk: mediatek: mt8173: fix the FHCTL DDS mask width")
>>
>> are missing a Signed-off-by from their committers
> 
> Hi Angelo,
> 
> Can you take care of fixing these and send an updated pull? I have a
> clk-mediatek topic branch with just that pull from you and I can
> easily rebase it.
> 
> Brian

Let me check what went wrong with those... I have no idea why my tooling didn't
put my SoB tag in there. That's something to definitely fix on my side.

Will update the pull right now.

Cheers,
Angelo
