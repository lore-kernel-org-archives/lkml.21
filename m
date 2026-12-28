Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497103;
	b=iTkvWuhvc+EzAX9IWG2bSHyun3E48FOjggZLyba34BBffZ8A+lpB6gccGPohy3w0sZCG
	 KClPrXoIdW7ATfyR7rucNWZac4DtlM6nvGX9Btlm68Kez5q2pW0Wopl+zaXo83/2YBGeb
	 xG3pcdNlxYFv67fhrVRnWrUMXSExU+f+D7bz3zUkPl+qOzK8grXAv2Do/hfOiRNHm+hXT
	 E060RR/HP9vaWqfYonMcxGIz0FpTPV5fLVqBjhOeqshfcY/yEMjHVk6ruIg9cyOoB5+yu
	 Zcz/ieMSaIFn6vmzKz2l5cEMDKwGohpg43/aFxPXDBL4XDSgZxAZoPU6BNqygvi1fsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=s/hrn7kfwZS2foG47Tfs9yZT0oE5PLJyhZF6rdsCdv8=;
	b=uTPvmP4m4cu7mhGnwkZFOzKlpUlVm1W8tjcDaurK6gjlTdwRzElj/jkTdLy/WYsyHFDT
	 LwXp//QEI85pO4SZ2Fpnd8IJ1Cdk7OoBGNOwDk0tW8HL9PY+wLfHrSwwBkZMy/jZYZ8KJ
	 OhIWVnomh3JHFhJrwHCQ05fojyPBfY53qOOYT1H0oBa8cmF9INT66WH95Uz+Oir7dkubM
	 UoX6FdLGyY218uXdNLagGXv1YP2TRg42DvnMSdzYmSXO4SfMtWvzkdJQnCLN5B0ZxVO+K
	 6ZQ0N6y7yme7gNx90R8OtadMZLrLpu9ysKKF9pXnETMvk6IpS8/8Bsu/5pJ7uo24bcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8xygbDD;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C7A606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C7A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8xygbDD
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b2382bf051so2858523b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798497103; x=1799101903; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s/hrn7kfwZS2foG47Tfs9yZT0oE5PLJyhZF6rdsCdv8=;
        b=r8xygbDDaveKwHinWh0WqcCdKZVOBARvZCRXshn2gGLQqHkrYxBCO5DSb8t6/e9LqK
         NDfEM5/5VSbcxQQqdcvqFxXjPvAdWfQ1Q3z/xeKT7Y9ojSOaJ/Ci0WD7rHD33WSF3ZYT
         8rTi/Hrbqk69dnTJN1pCeOVucFwWspV/1yifhf7BhoHPbQJleFSrB+I0D//+//vVaPh8
         Nn6drBu3SM2DoYzcEPDCPOviheV6Yi1rA5Mex4ChF4uX1PxVlMsutR5VDU194hApmK5l
         BH08k0hXsmRPkaNhc+ZKBR22EFw6/zlrS66tMtsll1wFqMt5Y0wOg2KV96HXojgLQhcI
         mNjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798497103; x=1799101903;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s/hrn7kfwZS2foG47Tfs9yZT0oE5PLJyhZF6rdsCdv8=;
        b=QxV9CuEem2/Da0SRurKBEPs/VY1JpVByYovXaDGR/tLh6seOTQWBCYh4XiC3yV/90r
         v2PyuzvQ9mf1P5BmmIbvwNE80q64zvTvOpzBZ3IVBB939K2m3p9lq7LABN8gSlcHTzea
         1k/zwk6X2Iqojgu+W6NaHgmcrVMR65K1/YjCTQJwSv4jx2uS6VjFQMJ7TJEhWN+2kg9H
         +rjZAvNrGYgXRl65PgZUrgowc3Mf5iw2exNvHoMfKtPj4hG+mmcRPpvvS+U/YhBUEOOy
         VuPUbThLTZBu9gwGFP8h/SVoc5f9Z9kX27eE9BEWqtGyZASFBQR9d/9fYk/8rJgSdD0A
         CpOw==
X-Forwarded-Encrypted: i=1; AL+hErHS6t3cKk2EUnzij3jR7PF3Sl4IMXMQ6km3Z1zZ00ozcxP+XuCDxrOLUjFbJXSWLPbzJJycKRTn7Y+hsmk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9/T2Fe8/3ZVfdKT1SzKD/HmLCCXPkbzgblieJlKi27gUO7+qb
	L0bElTY4SOt+BLSU7OCWs2PZZBC4YYD7CnIIbH/oTo/qbileGcaKoTIQ
X-Gm-Gg: AZFdTZfEbXYC5T7GBQdsLyq8tZEgjpCZcpYW6RUQyr7ulfu4Nfr/GFFo7AfCHtznwiB
	sHhPWMNA+b2jQAekmlcbzscKHHKwZ2VFwCq1FKo1PfXpR1qWs7chdK9X0mvAEiWdE80qyuroUuG
	YgJA+qnLvOkW9hvSNduv5qyv91Y4h8iHOMipo1blXUpwII41Tr3l/W0FjP29u8Wfe1szUsipOhn
	REXrgag9IfR7Prs9w0Sj+cyTRd0GK89ii8yiflSiii/Sj8JHshVfM7BTi+lNQjJKRxxlcpUnt7n
	LEl1twUaczB/7A8ILT3oES68+pagyFECOsUQ45ssuDF5QUgts3wAWNivGkeTvENyRpQI2UY6DPL
	z2+6NSiopZLgaekj0LleMh9U+PFxyc7JPoDsYvkaopXKV3JYqnwcKA5a/eyttCNXDUb/c3oTXOE
	Vtb/RR40AYd9M+cU/PLr3bMW+5xdwa/xnSC7pJc2hQpzktcn4eJFdofrFYFSH73y3B2lUH4lAl2
	Aict8PlkaQNJST7yr/yFaVkfUd/UOQ2W6qW8Sal/hj24c09A5m1O9wV2pJWvjAfAcPU8gxcLPhk
	yp5tJWia0d4o1yZhNVXXhFRgwHTgNfsS9n5H6mXmsjfjhmb6iH0ZxftTq7GfvqNjVHBAdg==
X-Received: by 2002:a17:90b:3b91:b0:3bb:f479:e25f with SMTP id 98e67ed59e1d1-3bbf479e3d6mr17919830a91.8.1798497102757;
        Mon, 28 Dec 2026 14:31:42 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm25475073a91.4.2026.12.28.14.31.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:31:41 -0800 (PST)
Date: Tue, 29 Dec 2026 06:31:07 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Inochi Amaoto <inochiama@gmail.com>, 
	Junzhong Pan <junzhong.pan@spacemit.com>, Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/5] riscv: dts: spacemit: k3-pico-itx: enable USB-C
Message-ID: <azLjDS0yWjJaNpmL@inochi.infowork>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-5-afedf9d632da@redhat.com>
 <azLgK88XQBQBtgh1@inochi.infowork>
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
In-Reply-To: <azLgK88XQBQBtgh1@inochi.infowork>

On Tue, Dec 29, 2026 at 06:21:44AM +0800, Inochi Amaoto wrote:
> On Mon, Dec 28, 2026 at 03:23:16PM +0100, Iker Pedrosa wrote:
> > Enable USB Port A, the board's USB-C data connector. The FUSB301 CC
> > controller drives the orientation mux autonomously through its DIR pin
> > on GPIO86, so no orientation graph is needed. Until the CC controller
> > gets a driver the port is limited to peripheral mode at high speed.
> > 
> > Mux GPIO86 to its usb30 drd dir function. The group sets no
> > drive-strength on purpose: the pad is an input, and setting
> > drive-strength makes the pinctrl driver rewrite the bank-wide IO power
> > domain register (pins 76-98), which the pcie0 perst and clkreq pads in
> > the same bank require at 1.8 V.
> > 
> > Tested on the board: the port enumerates on a host PC as a high-speed
> > mass storage gadget (0525:a4a5).
> > 
> > Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
> > ---
> >  arch/riscv/boot/dts/spacemit/k3-pico-itx.dts | 19 +++++++++++++++++++
> >  arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi | 13 +++++++++++++
> >  2 files changed, 32 insertions(+)
> > 
> > diff --git a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> > index 18d299b0f7fb..3a072090ae88 100644
> > --- a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> > +++ b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> > @@ -375,6 +375,25 @@ &usb2_phy {
> >  	status = "okay";
> >  };
> >  
> > +&usb3a {
> > +	phys = <&usb3a_u2phy>, <&usb3a_u3phy>;
> > +	phy-names = "usb2-phy", "usb3-phy";
> > +	maximum-speed = "high-speed";
> > +	dr_mode = "peripheral";
> > +	status = "okay";
> > +};
> > +
> > +&usb3a_u2phy {
> > +	status = "okay";
> > +};
> > +
> > +&usb3a_u3phy {
> > +	/* PHY copy selected by the FUSB301 DIR output on GPIO86 */
> > +	pinctrl-names = "default";
> > +	pinctrl-0 = <&usb30_drd_dir_0_cfg>;
> > +	status = "okay";
> > +};
> > +
> >  &usb3b {
> >  	phys = <&usb3b_u2phy>;
> >  	phy-names = "usb2-phy";
> > diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> > index 94b9d6698265..81dd3702bed1 100644
> > --- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> > +++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> > @@ -821,4 +821,17 @@ mmc1-uhs-clk-pins {
> >  			power-source = <1800>;
> >  		};
> >  	};
> > +
> > +	usb30_drd_dir_0_cfg: usb30-drd-dir-0-cfg {
> > +		usb30-drd-dir-0-pins {
> > +			/*
> > +			 * Input pad: no drive-strength on purpose, setting
> > +			 * it would rewrite the bank-wide IO power domain
> > +			 * (pins 76-98) that pcie0 keeps at 1.8 V.
> > +			 */
> > +			pinmux = <K3_PADCONF(86, 6)>;	/* usb30 drd dir */
> > +
> > +			bias-pull-down;
> > +		};
> > +	};
> >  };
> > 
> > -- 
> > 2.56.1
> > 
> 
> I have a doubt on this DT file. IIRC the PICO-ITX uses the fusb301
> as mux controller, and the type C port will has stay idle if no
> driver for this mux. so I think there is a node missed
> 
> Regards,
> Inochi

Sorry, I forgot you commit message. Please this noise.

Regards,
Inochi
