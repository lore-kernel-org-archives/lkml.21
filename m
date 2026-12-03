Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305955;
	b=CvL9rk+s3cachKvcrUsv597PREqQ7fQnTwZq77pFS/hVCrUkptFhVOH55K2Dxxflm/AE
	 EuznlrVtyTDiJ1tbRRNH5zrdBYrYppnFWLzVGqmugxUX3kha46NSpOudEnjg5TFMxHrIM
	 /5CWGWoAqLgCcF/Zz5YfTrQL6/94G0jvp3SjejNIL2EBUIeXJMWrK4DrRah0AequgnTpm
	 lAtxGsk7f9qS8Dw/RCSbmMU5go5BqXmxFwh8uMBbZ9dQMzPiIjls4ToWR/m6ufSwnge6F
	 /h0OPi3V5Vtvi5NkEPa8w9OV37eLEMNwpbLaXtUoWy0fDpEJoLkMinVdlSkGubARldg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=bu+vyEvz+dFGawI2S2A1RsOgUhEf5zYtgg8TIphuW3I=;
	b=gh9CE0HZUmwGHcy3/zI6X4CI7ZjFvWQwN+Q0cCN/IARFpwqEC2t2cMbiygMPlslQ8LMw
	 5hdEL8Voz6JRK83kF32/kbfjCOog9IDnINRj7XCYKJs9rTaQRKIhxTcRbF/QFeoCv3G+i
	 ZwUo8LJLDvd36vHFJ5Gs6CIpgFd7y14ZjRRTD9W4eLcf6BtF5ZSeFUbIxgLq0Yvx6DX8l
	 D7xgjAlu8P445nW9hO64sdpv0lBydOvIHoMH65LXWGIm9RPM79aX18oQ2pMz3wVElogOi
	 Bsdh+xmzsL9FBRLAP/YENTuHWGicKB7/pHOJ87DHxy59aNsEiD54IKhHJK1GpcCLspA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fUj3KQzI;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A52606A33C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97A52606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fUj3KQzI
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so2434071f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796305953; x=1796910753; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bu+vyEvz+dFGawI2S2A1RsOgUhEf5zYtgg8TIphuW3I=;
        b=fUj3KQzIEXitaIGTIpwJiFw4/C/hywD5BwiMOniwXlCA3fscgSeiTvjAezFSi3YdYr
         l5gTJ6WMw+SZsebcAkAce60f57AhubViOpHl5wLeptSDKXIiVEVAXddwLlIoXzrYH7WY
         A4uiYWyYEoeSjGrQdcn26vuavT2EPkK+Yk8+qBpmMLeYqfXL+5eR247LDftKjJJvNKeA
         wQvtfub7/DzWsm4xWvsTIwGBXAnuMGuggIU+98UCsRLr4k4clbthcemvAFACi7DYAXeE
         yYGosU8LiL7ZfaX1MO1328J8XU5xtw03+rgrhqXsFjVbPWRBtXXdtiqKP0LMlK2x7b/b
         Waiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305953; x=1796910753;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bu+vyEvz+dFGawI2S2A1RsOgUhEf5zYtgg8TIphuW3I=;
        b=O4HMmkRoTM3eQ7Yvum/H5syrw4+9DPiW5ebhtJUCbe0ytBTEV+mV8bPGI4VMIr7Qlk
         lSWkSGxAWSBFHso4pVBsPVXImKKSqp+iSdz+lccA9iHeU0lSGBGdNVO8VcmFkcToSP3K
         OGC82jyRdCNo+/6hfdywdZGVWDIqt2PzUKD4D+dT2Rp+BNn58UgoiBQcZuvDdPbYP7q7
         5KQfI/QfnZ/hdN/DhFZr6399pL6vCLwHfwBxkJQFUnxr4RYj5Nuhcc53Teerfo0r5JPZ
         2bl3L3Z1YkeXIyzEAvded13zx8L4Ch/X8w5/xVHs9iQo7zbP5lrgPYssFpnm5aLfcMWP
         X9BQ==
X-Forwarded-Encrypted: i=1; AL+hErGPG17AHfNTwGQklpqGsHUPPDjrd6LuRAj0zBLNhFwmRpQRkrxEid6VR+pC45jcWQPoDqS4eev+ASDvz1M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cl0yPiZtTFTxwVIrlDWbxjI5ROgnKOD4E4d/94E68yT2fSNNX
	LxWFwBttdBpELpnNiQIlOPbYd2mzQVUQPM+eB+dQZ8qsskwG1g2B+Pbobyv9uS+HWec=
X-Gm-Gg: AZFdTZftmcfOcZdmDt5dQAHZTAgV51/t6ZHvhEv6s21xCps1Oalq951WnFLc1yIRn1G
	0Hq16iFCJoJzJAnuj32smDWB1kwO+topbN72+N8W+2r7+ED7gLXZ190qE9mZ183d4swZT1pIZeF
	d1HDSM8Ry9BCUmDmfRVHxK49Xro1jObvPFD46K715CRllHDKd30WE+xDcfXi8p2YxzvpUbBahZN
	7NR37vrH6Cst7FcXWwKYFN3qLI2nXqqXpXE1p5qquFuSxn2vMcb6U/I5jot6/P0eDV+KaO9vylx
	EcBHwI4jkFG73QqypgJy1/7RQOEljc2HVRj7GstHgPwuq9EAdXpA75Scg6PLKdCuGzpPx6uAdFi
	4qXvXu3a1KQmLKI1tcgGu17UlhVSWtC5NSVhNfDhPSUz78z6mzzJoNwyu2lGQpjuYhdlAXIWnXE
	fWHDu36T+L8uOcgQ+xOnvRSBE3LK315brmSlnK5cae2xN4qn0hi7zv4Kff4iP8s94Yw8UXnmZWH
	YJiV0pVfbfV0BHRoJKkjSUfViTNgniMKGPylsYyqPMqK/KfCwj/Hvt5esGughu+LgV6d88uD07y
	mDdnwv+O75qlcPzBST8dxsYDx1KNstrYtAm4mLchYy4L7fUcoY23gucg4Jqfq5VWKLi0sg==
X-Received: by 2002:a5d:4d4a:0:b0:4aa:9a7c:71ea with SMTP id ffacd0b85a97d-4abb5fa133amr61218583f8f.57.1796305952966;
        Thu, 03 Dec 2026 05:52:32 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ca120cbee5sm15750607f8f.32.2026.12.03.05.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:52:32 -0800 (PST)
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 0/4] clk: tc9564: introduce clock and reset drivers
From: Jerome Brunet <jbrunet@baylibre.com>
To: Alex Elder <elder@riscstar.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org, 
 abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org, 
 daniel@riscstar.com, mohd.anwar@oss.qualcomm.com, 
 lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com, 
 alexandre.torgue@foss.st.com, marex@nabladev.com, 
 changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261201160810.2422466-1-elder@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
Date: Thu, 03 Dec 2026 14:52:29 +0100
Message-Id: <179630594987.3767986.1784199712519828196.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2478; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=DtolJeWlk9Lunkw01cH073D+itgJKjkE1SWbh1+6FtY=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCJfJFzqyme0r0Nv2yuX/FjyNgNYvoTlmPwp4ZfqtkO
 j4nGM/rKGVhEONikBVTZKnhrhZ/J6n1ZdZ0ndswc1iZQIYwcHEKwEQW7GVk2J+R+nnLyeh7B9Ic
 +KNeZMaulJ4458Ks2JXpeTZOxZ1unQz/y7mZxDzTbl2c/3PVEdcWH6kdua2zpgombH1/Jmvl/6C
 1bAA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> This series introduces a devicetree binding for a clock and reset
> controller, along with a clock driver and an auxiliary reset driver,
> to support the clock and reset components present within the Toshiba
> TC9564 chip.
> 
> The Toshiba TC9564 is an SoC that attaches to a host system via PCIe.
> It includes a PCIe switch with three downstream ports.  To one of
> these ports an embedded PCIe endpoint is attached, and that implements
> two PCI functions.  BAR 4 for both PCI functions provides access to
> registers controlling blocks within the SoC, including the clock and
> reset controllers supported by this series.
> 
> This version of the series addresses feedback received on version 3.
> It includes adding an "imply" statement in the Kconfig for the PCI
> driver (located under drivers/misc).
> 
> 					-Alex
> 
> Version 3 is available here:
>   https://lore.kernel.org/all/20261125202141.1288493-1-elder@riscstar.com/
> 
> Between version 3 and version 4:
>   - The reset driver functionality has been separated from the clock
>     platform driver source code, into its own auxiliary device driver.
>   - The clock driver now creates an auxiliary device representing the
>     reset controller.
>   - A few definitions are placed in an existing common header file,
>     to define the interface between the clock and reset drivers.
>   - Reset IDs are defined in a header file separate from the clock IDs.
>   - The three clock types implemented by the clock driver (PLL, fixed
>     rate, and gate) now have distinct zero-based identifiers, and are
>     no longer represented within a single clk_hw_onecell_data->clk_hw[]
>     array.
>   - Clock and reset ID symbols now have a "TC9564_" prefix.
>   - The function that formats clock names using kasprintf() now has the
>     suffix "_alloc", to make it more obvious the caller must free the
>     returned pointer.
>   - The clock driver no longer *depends on* the TC9564_PCI config option
>     (for the TC9564 PCI driver).  Instead, the PCI driver *implies* the
>     clock driver config option.
>   - The clock driver no longer specifies that it prefers asynchronous
>     probing.
>   - The reset and clock drivers have separate Kconfig options, and the
>     reset driver config option is *implied* by the clock driver.

It needs to come before the clock patch is the series then, for the Kconfig
symbol to exist before you reference it

-- 
Jerome

