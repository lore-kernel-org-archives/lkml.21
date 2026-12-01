Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090914;
	b=ql73davFyLGdeZ4KIC+zY10sbNfzB+dGioG20fWuFeUhb9KRJOXznzgDmvkVsb5bqwQ1
	 TNvLvrbFJiDT0w7bKngbW9TW6K7uobNUmPyV/1omGivVoE/i0jGO14pHcW806yMxXrTAg
	 Un2Ub1dkN1E/xq7dZM9uiCThEHSmlZA1p48HPLDU+20IjSqBHJQPJ0x8WAD+zpgV9x9D3
	 TNX9+VBFL9FR6KM5Pp4K7ZP+9OfDKu76RGG3RS8w01MjuudL1mwSdXXhP6+DHR2WBUAwZ
	 xN9H6ryj0ItC21+0K2/DiJsTP2DfnE/Ht9dk3aUUnz2cYNStrWsi8CmqBgu7Q2ASonA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090914;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=jsYbQcoW6ijtjpp5rN+L1BvIaRVm/nVmawxEKsONqYg=;
	b=BLYjgbbbR0Ti2Zo/BTBKXsME3gzGlbGUnrD0XljzbPwVQW/ITOFsJUyNeyVgGcvEgDij
	 HqKbZoefvnEpVPWjxy7ucVY3AKy7fKBfuqMBvtw8UhdOH9fj5y9zdxnOk1/4vDNhnbLxp
	 T6bZw8wEXbK4H88Vfg5tZO8rAxTMmsn8lOdq5o02c+/9cjBKSyX8jSxpmRNsi4zFUqdsk
	 bvnW839h0I5er+WcrZdwOcxsx9qA7kNGKRmSU1CyfwesLhOBAC64oxMktlv4N8Jw3rQle
	 x5pydaW3MhbGQMSNLWNffo0Q07VfEOUcg0DcY0fEVW2p7zOTSer0QqGBCa+GZf24tYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIuZbIIM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2371606A31A;
	Tue,  1 Dec 2026 02:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIuZbIIM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 334041F000C1;
	Tue,  1 Dec 2026 02:08:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796090913;
	bh=jsYbQcoW6ijtjpp5rN+L1BvIaRVm/nVmawxEKsONqYg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YIuZbIIMOdAwfA976Ye7+r4PsfJq5yEQQQDDdU7ohYxNRtgq0DXv2sXM53X8AC8om
	 Ackgj/Ot2yc+xPjGNJSV5h+mjGoCt+/UAcHnbKTXNkP3zpfEwDYyH/myaTUCm0ORDr
	 mBWIJndKSAqN6ix5k2R/POPUPSU95sFzYc6gcJwIquAXPbMLG2f+2oNW4jwMQWp4QU
	 CGdsMSNC86DeJeIaIRw8eziWaAM4y3yy0iZyJI64pcnwckxUJQShaAyHW0v3NZs8oO
	 Ms5hnZ9puw9AT715fztd5/VAnp1JIUowg/iI5420kQWKxsXXIwGCa6ZaxWlUMmDY1U
	 KlMpIdWY9mZSg==
Message-ID: <0ccb3aa4-b5d0-4f3e-b661-baa41367ef95@kernel.org>
Date: Mon, 30 Nov 2026 20:08:30 -0600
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
Subject: Re: [PATCH v2 0/3] arm64: dts: socfpga: agilex5: add support for
 Terasic DE25-Nano
Content-Language: en-US
To: alex.cramt@gmail.com, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Mahesh Rao <mahesh.rao@altera.com>,
 Mohamad Asyraaf Azhar <mohamad.asyraaf.azhar@altera.com>,
 James Clark <jjc@jclark.com>, Conor Dooley <conor.dooley@microchip.com>
References: <20261126-de25-nano-v2-0-02e43ba72681@gmail.com>
From: Dinh Nguyen <dinguyen@kernel.org>
In-Reply-To: <20261126-de25-nano-v2-0-02e43ba72681@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 11/26/26 03:47, Alexandra Østermark via B4 Relay wrote:
> The Terasic DE25-Nano is an Agilex 5 SoC FPGA board. This adds its
> binding and device tree, plus the service layer interrupt that the
> Agilex 5 dtsi is missing (Stratix 10 and Agilex 7 already have it).
> 
> Altera's vendor tree (altera-fpga/linux-socfpga) carries a DE25-Nano
> device tree too; this one is written against upstream's dtsi, so it uses
> the SD6HC sdmmc node, and it only enables what has been tested on the
> board.
> 
> Tested on the board on v7.4-rc3 carrying the same device tree (its
> decompiled DTB matches this series' build on next-20261117 apart from
> nodes added to the dtsi since): boot from the microSD slot, gigabit
> Ethernet, USB, the HPS LED, I2C1 with the onboard accelerometer, and FPGA
> configuration through the stratix10-soc FPGA manager. dt_binding_check, dtbs_check and
> dt-check-style --mode=strict are clean.
> 
> ---
> Changes in v2:
> - dts: the HPS LED is active high; v1 copied the vendor trees' active low,
>    which inverted it (James Clark)
> - dts: enable I2C1, which reaches the onboard LIS2DW12 accelerometer on
>    the HPS's own pins (James Clark)
> - Collected Conor's Acked-by on the binding
> - Link to v1: https://patch.msgid.link/20261118-de25-nano-v1-0-473d16131f7a@gmail.com
> 
> ---
> Alexandra Østermark (3):
>        arm64: dts: socfpga: agilex5: add the service layer interrupt
>        dt-bindings: arm: altera: add Terasic DE25-Nano
>        arm64: dts: socfpga: agilex5: add support for Terasic DE25-Nano
> 
>   Documentation/devicetree/bindings/arm/altera.yaml  |  1 +
>   arch/arm64/boot/dts/altera/Makefile                |  1 +
>   arch/arm64/boot/dts/altera/socfpga_agilex5.dtsi    |  2 +
>   .../boot/dts/altera/socfpga_agilex5_de25_nano.dts  | 95 ++++++++++++++++++++++
>   4 files changed, 99 insertions(+)
Applied!

Thanks,
Dinh
