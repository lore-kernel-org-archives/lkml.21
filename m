Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342282;
	b=RnZtIH2BPrfv6ckqn3IHcrmYeeaUbvW0tdoim11WKcwgCA2MLDBpxhVq6hSLe/mITnoz
	 27O1vNKu7v7grxiX8vhLaEtJ5zVKCIUDrO7koszd2ppUwGQ42KN0wZOAt1MSL5fQEq8xV
	 Cqi1Ic92sBKwEUVKSD3DwV8QuIm9lvEulB3iiIFPN3DyOa1wRkmSWdRT4zngPM2jedlan
	 Q++NG6U0zxxPpRFtclUERnXn5i2/7Bs1ZbDqDgG5k3VquWGhcWbKBz1qCCjLNHv9JBGhT
	 bYodNwTsN+ksdGaMMC/MLoyu245qEtT5x4ksoWoE1mNVMQoolhl1fj5F/q2QBHnQEOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342282;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0KiZdk2Yg3/ZpqPHxlWhtOXIoSLHfKYmddphEC6TA4k=;
	b=1oFV+Gpxg8ao03byOv/dOP3doStKyA4hneeZh2fwP92IGsCur40ApWu/xUpnigo4LtIr
	 UXY2xSmue9zDnaczgmVFp8kDi0/z08QqLQudhr4oZSrVOW6XNhPRZ/7oovFKi6bum4NgO
	 D5Zk1QWSORqeTOw/QdBfwURQhUeI7M85LUkg6ixO39V85g4U07aA0B5nE4QXxIRpzFjGI
	 wT9uva62g7ikQu5vuGjYJ+Mjq37qqFLKhN2d3uv6gbXz/wYnXWVQInyu01rFdjOP52CN9
	 t21DB9QXD5VyNbbR2k7P0bzTND2RRp3av326N5p79Vogn6neJn3hhfj/V3GzmXYRhww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXymhzx+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A3E17606A31D;
	Tue, 15 Dec 2026 13:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXymhzx+
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3CCD01F00936;
	Tue, 15 Dec 2026 13:44:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342282;
	bh=0KiZdk2Yg3/ZpqPHxlWhtOXIoSLHfKYmddphEC6TA4k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gXymhzx+65qp9zCbbxE2lQ6Wwx/aa/h2OmYRvM139o6EDu9Jj2Gf5bRY0ckOg7rhj
	 xn89tjHrquPGo/FFC2pXnolP32Nvyr5YJljvtaHVWXQQWb1HCRDKV40h8a23Od/Od/
	 Vavt6OOgMqZOgclt8xm44RUaiN/duc2KX65PyuixH3pl9uSR9l4p8fsS5HgoPefMpk
	 vUtl0kmG3K8hRg7VoYFqhJ983NLioownuNggpAYqqeMDNOUE7m7TTCpZ7ZbugKMKdz
	 IImqQfZH3zvC48yNkQoLz4eQbgCTyEKgpxmEJoW3BjyEEJ/nR0LYuiRWoGhlMx5rvk
	 uN6pl2itGhO0g==
Date: Tue, 15 Dec 2026 14:44:39 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Shawn Guo <shengchao.guo@oss.qualcomm.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Sridhar Kovuri <skovuri@qti.qualcomm.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Abel Vesa <abel.vesa@oss.qualcomm.com>, Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: Re: [PATCH v3 3/4] arm64: dts: qcom: nord-rrd: Enable USB ports
Message-ID: <dso5t4ul52hxlnjry24udntxdsfvjxtndhghm4deezleblfklj@sgvhcnqjeg2e>
References: <20261013-nord-usb-dwc-dts-v3-0-bcaaf3faae24@oss.qualcomm.com>
 <20261013-nord-usb-dwc-dts-v3-3-bcaaf3faae24@oss.qualcomm.com>
 <ayEwQDyMEHBOSlkZ@QCOM-aGQu4IUr3Y>
 <4aa62555-cc45-4d64-a494-f8dd8053fc2f@oss.qualcomm.com>
 <ayEzBAA7oAjBbyXG@QCOM-aGQu4IUr3Y>
 <nlmvpgdzup4tny6c4rjyrewpp4kxt2fpqww4mnq7v3t4fqaw5o@4viomfzrlol7>
 <0c59dbf7-7762-4557-9c95-77be6c909b92@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0c59dbf7-7762-4557-9c95-77be6c909b92@oss.qualcomm.com>

On Tue, Dec 15, 2026 at 02:26:22PM +0100, Konrad Dybcio wrote:
> On 12/15/26 2:22 PM, Bartosz Golaszewski wrote:
> > On Tue, Dec 15, 2026 at 08:31:00PM +0800, Shawn Guo wrote:
> >>
> >> The level never changes. usb_1 is dr_mode = "host" and the hub is
> >> soldered to the board, so the line only stands in for a host that
> >> is always connected. No driver has a reason to toggle it. So hog should
> >> be a good fit?
> >>
> > 
> > Yes, I think a hog should be enough here unless there are objections.
> > Thanks for the report.
> 
> Guess we can go that way
>

v4 will have to wait on the USB PHY series[1] anyway, Vinod still hasn't
picked it up. :(

Bart

[1] https://lore.kernel.org/all/20261117-qcom-nord-ahb2phy-clk-v3-0-ce5ee1073208@oss.qualcomm.com/
