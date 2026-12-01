Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=47.251.158.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134289;
	b=jF2DJQ+MgOOQVdaG3SheTKszLYkTRdD/ofC0TYf+i3zCYHKudwCPkw0p5c1RT1+Sgoyl
	 tO3KECcnCOHjKoHFNqQiHdolrVTGdSK3zpI8VUzCudKdDSfrKeclV8ZJJsLPFvwsjKSiN
	 mGyaqAC3AHNdSQVyaSHCXKy57uOVUKftTH0JTtgp6T7AxqKLsLIoJLb/OU8F4bguhnkPd
	 j7qQfrRAVw/PiIj8WJliN5Hdjuv1jr5waHM8FcrAVtcIrejwOe4UOxThrH6GA8YvPJtBA
	 gqaGP8dDn76EYj/X8FHxxDXv/rColboJm3lKSvpFfMqlUAWL0kolttbEo7PWnIDCcPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134289;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=GdfjsdYTDv1XSoGNjtKBks02dvKZQcRhJyccKrWwc2E=;
	b=SE+G2VCaRuPhh2W+FzCh2tA5/l/Q9hkkG1QzU2qhiRt+vgyPIX+NtD8QnmVl5xeF5u8E
	 uxiTr4CNGwC0UL4asMjWZaZqWT5b+mdSxEbKwBa903AevzE6JO/2DzPwRkaurUThFR3FQ
	 Uwqdb0UK0fwvKAztsd/SzRkyaeocYKtke8OZ/t7uUswNpA/KGvtspycpXp0AP+fd1FmUL
	 EGgPcR5i0pl2vgRu5a5gd8uFDEavrxfP+i89GWpPDtXE76OpQzM8Z5dZLHF77PpPc7AnB
	 66NYafMbbtxDdd74ZepEo7N6I7C99iukJTbkHKH/DxFgHqHpTZMKsXxA4GoS8MlSLig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=dUHWqOBw;
	arc=none smtp.remote-ip=47.251.158.220
Received: from mail-m158220.netease.com (mail-m158220.netease.com [47.251.158.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2819606A327;
	Tue,  1 Dec 2026 14:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2819606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=dUHWqOBw
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56b10d1bf;
	Tue, 1 Dec 2026 22:11:17 +0800 (GMT+08:00)
Message-ID: <8e4cd322-a3f3-40ac-8c4e-3531f0851251@rock-chips.com>
Date: Tue, 1 Dec 2026 22:11:16 +0800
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
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, Zhangqun Ming <north_sea@qq.com>
Subject: Re: [PATCH 2/2] arm64: dts: rockchip: Add Seeed Studio reComputer
 RK3576 Dev Kit
To: ricardo@pardini.net, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
References: <20261201-rk3576-recomputer-devkit-v1-0-afd8fb9d7d4d@pardini.net>
 <20261201-rk3576-recomputer-devkit-v1-2-afd8fb9d7d4d@pardini.net>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261201-rk3576-recomputer-devkit-v1-2-afd8fb9d7d4d@pardini.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa231f2101d03a4kunmeb71051f26321
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHx4dVh0ZSktOH09IGU5NTFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=dUHWqOBw12EcmLuQMIL7/ACQO/q0Q6eKsxcORRDISS8uDCUPzWkwch32cEDHSLoV+xuDQlwVdKbRkhxcCislQGfc0P1oIottFLvvXa6uhpmjJI+RmxqcP8Eefzr5WBIXPaQ9X05kbEgzqmWP+qX9FK1WQ8iE2vpaFRJwV2X3r1s=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=GdfjsdYTDv1XSoGNjtKBks02dvKZQcRhJyccKrWwc2E=;
	h=date:mime-version:subject:message-id:from;

> +
> +&sdmmc {
> +	bus-width = <4>;
> +	cap-sd-highspeed;
> +	disable-wp;
> +	max-frequency = <200000000>;
> +	no-mmc;
> +	no-sdio;
> +	pinctrl-names = "default";
> +	pinctrl-0 = <&sdmmc0_clk &sdmmc0_cmd &sdmmc0_det &sdmmc0_bus4>;
> +	sd-uhs-sdr104;
> +	vmmc-supply = <&vcc3v3_sd_s0>;
> +	vqmmc-supply = <&vccio_sd_s0>;
> +	status = "okay";
> +};

Please change to use cd-gpios method for hot-plug support.
