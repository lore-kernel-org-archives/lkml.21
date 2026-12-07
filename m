Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=47.88.81.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636525;
	b=epspzSI/WU45/4mcZV+Zr68aHS4Hkbhlbivxv4q3ieaD2hFE4FFwEhdI41ckCx9igWdF
	 Q/GDMxERfRAT+/6HCRSbGVMkpAf0KcZm55k1IA2B6kNJ57jcdB57wSgVLyAo5u46kmD9S
	 BNu++0c1fUj3/GuVQL59pVkdbv+ZhavMoIwUbHKLZ+TSkxvDdEjx/a+a1G8LJ5QI8OhAM
	 5RQAJPS1W16zSTSS7jaUJ8vq0cz9H4RdndYUs0R9NFIaU8JDySPVExYGosQ69YmxoaqMY
	 EoiQi4oUVWqw9JuuOUCHqfVEE5tVlqMLThyhzqqHMiSxJP8XsVH0kui5p16SEHqBc4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636525;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=zN2oufsgdrjsK5crWuMl6b2cZDb2oarIEBrjcu1kXyU=;
	b=m6usAAMvmEgc+MhgYqPvJvjUkPs5EBAmLUivMuUV8MCFlBcu3TDxlfBQX54baWMgT/Ac
	 rqhDfDpMUOcWNt8v4nwDj+V5Qji5aQOMrrVEO8iIAeIQAJ2lL414X/CquFMEueS3adViF
	 SWxLYFeOLx/fk4eYMY8veP2YNj59NNPRyYWMc0PNjCT/OlCQ7hLMm8Ye6UrA4gVhYNI8i
	 QtfWDHvCCsnDTCpF+DPxbE3z2td0X3YotRgwS3idfWv/q1z72gSYHKinZUshDMl4CqaKR
	 F3e8leAZpFJRrWZrM7TZboa2kL500REJfiOVe2GzO1A8Fh2eYvuWFsV7CigI2tZaH8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=VdX7Bxba;
	arc=none smtp.remote-ip=47.88.81.170
Received: from mail-m81170.netease.com (mail-m81170.netease.com [47.88.81.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A31606A33B;
	Mon,  7 Dec 2026 09:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A31606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=VdX7Bxba
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6ffdbc955;
	Mon, 7 Dec 2026 17:41:52 +0800 (GMT+08:00)
Message-ID: <90471fd0-37eb-4d5f-ae81-297077ef5db5@rock-chips.com>
Date: Mon, 7 Dec 2026 17:41:50 +0800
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
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>
Subject: Re: [PATCH 3/4] arm64: dts: rockchip: Add Mixtile Blade 3
To: ricardo@pardini.net, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
 <20261206-rk3588-mixtile-blade3-v1-3-49e5e73f3968@pardini.net>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261206-rk3588-mixtile-blade3-v1-3-49e5e73f3968@pardini.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa24fe1912c03a4kunm161e01bb356df2
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSR1IVkkfGk8dHR1NQkJNGVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=VdX7Bxbax1Sh1hUC4vbDykHfmgAzOx0SDds6z4G9LTu+x3jstVJTiliZpqzEqsWVwvlD/PPNd/KbIQn8CHHmAVwMOmjRQvb9X8aC9NHLPq9eSSnGR9h7YGcXHjXjTpLcm5LpLm+CZPeXPiSMZ8Shs0XjJrUo/JNtCnUXtV/M8ac=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=zN2oufsgdrjsK5crWuMl6b2cZDb2oarIEBrjcu1kXyU=;
	h=date:mime-version:subject:message-id:from;

在 2026/12/07 星期一 1:38, Ricardo Pardini via B4 Relay 写道:
> From: Ricardo Pardini <ricardo@pardini.net>
> 

...

> +
> +&sdhci {
> +	bus-width = <8>;
> +	no-sd;
> +	no-sdio;
> +	non-removable;
> +	mmc-hs200-1_8v;

This is redundant, as the sdhci driver already reads the supported bus
speeds from the capability register, except for HS400.

> +	status = "okay";
> +};
> +
> +&sdmmc {
> +	broken-cd;

no detect pin?

> +	bus-width = <4>;
> +	cap-sd-highspeed;
> +	disable-wp;
> +	max-frequency = <150000000>;
> +	no-mmc;
> +	no-sdio;
> +	sd-uhs-sdr104;
> +	vmmc-supply = <&vcc_3v3_sd_s0>;
> +	vqmmc-supply = <&vccio_sd_s0>;
> +	status = "okay";
> +};
> +
