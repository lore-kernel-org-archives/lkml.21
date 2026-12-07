Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633392;
	b=ykOIWeoCoG1T607WK/nHfCnOQfWAuZnXHF3vkeW1efztLVzjHT25aSHIgeIxzbIB+b2c
	 mQUAv2D0qjOguKvE+hVHLcKVku0atzx/Td8TwgBU+Bh+13uUpsucanuhtRJ6J8+itJC6y
	 7fJc/AokZOZWlD0Q761S21/kUGUCPnK6MIawtG1dQU5TXi4j5mPXmpm9LRRbVWYkiCETx
	 4YtO5OSj3sv+qxW4K0yOnwwCfqMTpzataUiRGRKFTGkIUjmZyTZ5lwrOsI+9xmJ/QlMu9
	 oer7tXi0nhEgDwFCBIhPXIJN/uuTjbq6mISccz5/jfnDwVVSYimwzS3XK4ZB8EiEiJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633392;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aq6kA8b+5WjmcV9/IVNC0DyimE0m+gkd+TE/XAxPAYY=;
	b=uhNPRbOPWzlcjkxWCu9UrDtaZ4DgWnDq5BrvvNF9NkeX8kvYZVSh0WmVTq6Arh8EOmZu
	 496r5GGiGrUyi5EeJaCptT+H0UvsInE0VsB4eT8s7EsYC0FV6Lu2swlGk0X28tEwiBfuO
	 B0Cl3FtALEmIqFP1Uwd0y0O3EJd0bKi5RWAH13IRZpUPBF7qlG6TwTx1YTNecmYIK2TIm
	 rfrPRjicZzb1TnuR4ivrlmCIV6IULBKaECc9/mmeeNQYt3fL5Fo67ow/OWxHmqVTd7XIK
	 hzC1MOrkWcxsxhz6d7l3j6+oHSAPfhsZ+hYJJ8+X3gnmhMIM9RC5GWYs89QDDz3t8Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HrRG/b0V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 08FE0606A31D;
	Mon,  7 Dec 2026 08:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrRG/b0V
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 728591F00936;
	Mon,  7 Dec 2026 08:49:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633391;
	bh=aq6kA8b+5WjmcV9/IVNC0DyimE0m+gkd+TE/XAxPAYY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HrRG/b0V2k7+49ZwXV6zOmXUnj+XUSbZZQpNOZ1uI9I8AFkDpMRFJwhs/mvvgpkgz
	 CfdMncd89Kjo/gAThKnDVVMYwWw8kNF74EX4yQiFATaeuDAj3YD59aJ/cUp70ZqwPY
	 Ki8Af8RoACPw6sWwdGT1bWiLKbgXqPZQQ8Y55pxLvJ/ptdmvSWD/FJA/kDkhJyI0eX
	 2mDX+M5ASzhMSHKIfVPwhjkhQ5Hk+p8I/dgqUKr3qs46/cEnANoXcKVeRix2oEAF1N
	 0Cdebrxl5EgsrvUxSezk3hfHaQXhwxnMx5N1SqV2Oc/g8yNHLiFkKas54yQw7TurQW
	 VZsoRvV2FAMzg==
Date: Mon, 7 Dec 2026 09:49:43 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Vinod Koul <vkoul@kernel.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Shawn Guo <shengchao.guo@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v3 0/3] phy: qcom: Describe the AHB2PHY bridge clock on
 Nord
Message-ID: <vegaoucx73oxsutlkaczza5fndx7mjqzd76lu5uc3kut6ask6a@oxfhbriflokl>
References: <20261117-qcom-nord-ahb2phy-clk-v3-0-ce5ee1073208@oss.qualcomm.com>
 <3e7tzpibli7hi3rb6fhrcfczndwwpjg7hlto5tajxwneap6bar@pj4dgukcl3gm>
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
In-Reply-To: <3e7tzpibli7hi3rb6fhrcfczndwwpjg7hlto5tajxwneap6bar@pj4dgukcl3gm>

On Wed, Nov 25, 2026 at 09:47:57AM +0100, Bartosz Golaszewski wrote:
> On Tue, Nov 17, 2026 at 10:06:27AM +0100, Bartosz Golaszewski wrote:
> > On Nord, the register space of all the USB PHYs (the two USB3-DP QMP
> > PHYs and the three eUSB2 PHYs) sits behind the AHB2PHY_0 bridge, which
> > is gated by NE_GCC_AHB2PHY_CLK. None of the PHYs currently describe or
> > enable that clock, so clk_disable_unused() gates it before the PHYs are
> > initialized. The PHY init sequences then never reach the hardware and
> > the controllers fail to come up:
> > 
> >   dwc3-qcom a600000.usb: DWC3 controller soft reset failed.
> >   dwc3-qcom a600000.usb: error -ETIMEDOUT: failed to initialize core
> >   xhci-hcd xhci-hcd.2.auto: can't setup: -110
> > 
> > As a result, USB on Nord only works when booting with clk_ignore_unused.
> > 
> > An earlier attempt marked the clock always-on in the NE GCC driver. This
> > series instead makes the PHYs consumers of the bridge clock, so it is
> > only kept enabled while a PHY is in use:
> > 
> >  - Patch 1 adds a fifth "cfg_ahb" clock to the Nord QMP USB3-DP PHY
> >    binding. No driver change is required.
> >  - Patches 2 and 3 add a "bus" clock to the Nord eUSB2 PHY binding, and
> >    Nord-specific match data in the snps-eusb2 driver that enables it
> >    alongside the "ref" clock.
> > 
> > This should go into v7.4.
> > 
> > Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> > ---
> 
> Vinod,
> 
> This series is reviewed and the only sashiko comment is a suggestion.
> This is the final dependency for supporting USB on Qualcomm Nord. Could
> you please consider queueing it?
>

Vinod, another gentle ping. Is there anything I can do to move this
forward?

Thanks,
Bartosz
