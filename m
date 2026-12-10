Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931412;
	b=SgmLHaQw4qjLl7X+uJ5Kud8OFGjgmaL/JjGK77K21auWD7NjX3QP0je8E0AerLMdT+na
	 92TshHdRrW5Otbm84tdFC07EVreOM6QUfcsHfceTWAEaDoN+SVQRee/+UddpzyUAgn2R2
	 2VbDyv0aRy/W0ujtCTkhfPQD2ssVIfDatIL3GjDGpBlCIwaUYznUw+MPLHVjqY37QcYTi
	 rvVM/1lqAkWjbixLIAgNa9ZSYBAcngd9QKkvJHDbg1HngULh5edgeDuedO62SbA7/XIbC
	 xq/IBYR8BaIzHdpTAylcikGdyz8RMgDeFoSHjV3MnB14T0R+x0xlTOD24g3bIZYlgBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=2st7xJvgiGLxP8lao1E6WqNmp47hc+AgOA+eeR6YKK0=;
	b=rGxfSaquxXdDTvbtZrgR0NWViGa7Ak4tw4QuCfxRCn7E/FpaE4DvsJyiyE3ZN5jqhnSz
	 BeZtfqLgNJm//pXMRlgzu6IUZ2uBGczJ4X1HqQI6WK/TaDXD+eW98WswA/QwM0rKuXMUB
	 GrPyVYe/Uyi3Jthy/uW/MZAqn3+H53k+0d77ksfp6jJV3I+GRqyEo/Tcx6UGiMUeWJkfw
	 Vu3BZcJbEOKNZHv6KqAHUjzc48kGAmsD39ndcVNVpw4LD0SfHk6GyLWPkmkLXamAgocLp
	 lZFFX9SsEmAiSQ7w6aWglkyCB9x39IOhg0MDbbJcLrADerjs0RbpH7HDHHGb7aNfJQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ArCt4VRX;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31A8606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C31A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ArCt4VRX
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1082so1297475e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931410; x=1797536210; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2st7xJvgiGLxP8lao1E6WqNmp47hc+AgOA+eeR6YKK0=;
        b=ArCt4VRXIKAgP6XlZLCpxjbunhb/dWXSwvD/YbQW1kocU70UEEJtRpdB74XQQRmVdj
         3cJu+paT3Lz3gtD89dqsCoXjzQ6H5htN6A9fQwrzc17WAn0/L1EZBkgtHwe4LnAx4cf6
         nQn4luwsqzEIr8PY33r7GsvdezLtvmW6XukQJDBoJF4Mf1DWLhn9x4lVnBviV3pWB/pz
         sJqo96t6K1ul4uURZI85TRW5ydMO0g28Rr9bCkMDEsJqBEFbI5Fh3w/EVi0HG6hebEVf
         dQ42al+rLhkD6GIGLAHmkyRDcBp7Mn9aOEyF5n35gTN0XLEhzaCPvuLkAgJeny6Gzuf4
         EAeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931410; x=1797536210;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2st7xJvgiGLxP8lao1E6WqNmp47hc+AgOA+eeR6YKK0=;
        b=u2IbQMvPdEgw+F+wwFVeprv3yTNfBVD43vd4zewI/nPQqdiOYZKQ0OzPk4fSDeR33N
         3u8YvUDZRwQbLivlbA36Ya0p6Jq/65cmD8JRF5Wzt66WwenRGrM5qpqEUD1wkBq4ZQRD
         GLdR7oe7TZsl3K8CU18QFlm36ZOuFXOEIS9Zr5SQpRTOhrj5I/gLUSsq5UZfXOzKFuA5
         5i3PdsKrCD6YcqJOwwPOo2bADr9yoi+PgWaj4gced5UbMRdoJ/+eidXMHo5RBg8JzfvO
         L8Xl/BWwUYop9Dgoxqihv3jCin+AxDr62vhbYs24ys1Cv8iSpuA8eUMUgMLLAi6hPEcX
         CLNA==
X-Forwarded-Encrypted: i=1; AL+hErFrY6CaN/WOl+2ljtJLtoHJq3iKsj1g/bqjjC/bia14hTL6QFgC4QaN5vT6pGjIc+LRQDhAPfEO1tQIAGo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/08rve07i/K9z/wCT3Ao2lTeTbrhaaG/JgF7b3AL/68oUPJB5a
	t79pdH+xJSS3CqKDuaIlApOZxXdGEfKSBRHFNLoiMFxMBr8IFIxoOpfH
X-Gm-Gg: AZFdTZcpVFY/lzLFTCIZKQuwDmP3P0fK5rd12/5C0R1uuaxb2s2uqK1SihAW7BFmd26
	Z/DZHjxC80+GI78z9YTVFl1co1qapdpFc0aTOqge6pi4SLgh53R5uTNeRXn5Yu7BSwkCWFbHp6j
	TmA76Gj5YzRKE1WYU4r2SqN5zgCyUlK11m0556ht0vSjmnyIcbCXR4dz5ixDupctKtCix0kcplv
	phouXSwXjH/IeR+G+u8JHIK/QeouEenhKXJ6VAMBGIz9sVV2Ga2sdSi3PZ7U6CpDnNyhCZAg71n
	vEsIYJeHKwA+JyocBV6HQo2ViZaH0e3SJBpCPsmA+THVQjTjabAFZ2Oh5bMugbkwOYIdcferYVK
	W4JdujEDMJav8WULr7ykTOvcObXkfNMtM6cw7UDRtvuo1dOignfZQAjMvMiFZa0aTErFmg7cz7i
	cUA5WChwawK0/BcjqCGkKZdu6sYG6e/x5O6vycHxsY8JbbmLSiTHboGwrZahGTZvQwr0p6AYW+4
	brV/VprPlKItTY6AsHL8zzoyYrWPZD2HzUpuG0yrgXuK3cHEh1wEq8roogaXcdVzn++IZB5ngp7
	CrepU/Vck0JHYg8qwEUCWrwo+3l4ByvvSoXtRbO8m32rkt8YXJPCdyzchUK1KdXBoQUepPIQ4Dj
	lGvDkgsczkqLUk/29/ZSFFNdIbzA79VL8afjcWqCriHXZk6aTPE6Gt2BBNjgo/f/eMbY39dbPu4
	WR05NP2thwkoJkzd1Whn75Gyph5Pkyzd3+uL24OMXfE7xnisSiR9QfAbd9YAaNNFhfyrJ5e5THI
	2lNx8wS+Gb5Yg47baecsYUXsNcRU87yCSzZsOBl/wU5GPRCuSksQTs2AZGSzSzkVg==
X-Received: by 2002:a05:600c:8715:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bc27a152f5mr7136875e9.16.1796931409916;
        Thu, 10 Dec 2026 11:36:49 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27f2b355sm5177855e9.9.2026.12.10.11.36.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:36:49 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Krzysztof =?UTF-8?B?V2lsY3p5xYRza2k=?= <kwilczynski@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Vinod Koul <vkoul@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Lee Jones <lee@kernel.org>,
 Alastair D'Silva <alastair@d-silva.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Enzo Adriano <enzo.adriano.code@gmail.com>, devicetree@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org,
 Alastair D'Silva <alastair@d-silva.org>
Subject:
 Re: [PATCH v2 4/9] PCI: sunxi: Add Allwinner A733 DesignWare PCIe host
 controller driver
Date: Thu, 10 Dec 2026 20:36:48 +0100
Message-ID: <nXbeYcJ3QgSiJr27JuaJKg@gmail.com>
In-Reply-To: <20261130052450.177136-5-alastair@d-silva.org>
References:
 <20261130052450.177136-1-alastair@d-silva.org>
 <20261130052450.177136-5-alastair@d-silva.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

Hi Alastair,

On Mon, Nov 30, 2026 at 04:24:45PM +1100, Alastair D'Silva wrote:
> Add a DesignWare PCIe Root Complex glue driver for Allwinner A733
> (sun60i) SoCs using dw_pcie_host_init().

a few comments on top of what Bjorn and Rob already said. With the
SerDes node from my reply to 2/9, the syscon goes away from this driver
too.

> +config PCIE_SUNXI
> +	tristate "Allwinner A733 (sun60i) PCIe host controller"

The driver provides an INTx irqchip, which can't be safely removed.
Other DWC drivers with one (pcie-dw-rockchip, pcie-uniphier) are bool
and use builtin_platform_driver() without .remove.

> +#define SERDES_PCIE_ITS_TAGT_DEFAULT	0x00000345

This is the reset value, and MSIs work without writing it, so it can
go.

> +#define PCIE_APP_CLK_CTRL		0x0800

The BSP never writes this register. Where do these bits come from?

> +#define PCIE_DEVICE_TYPE_RC		BIT(6)

I'd write the whole register in the init callback, with the device
type set to Root Port and LTSSM disabled, so the link can't start
training before the host is set up.

> +enum sunxi_pcie_clk_id {
> +	CLK_ID_AUX,
> +	CLK_ID_SLV,
> +	CLK_ID_MSTR,

These are the ITS clock and reset. They are needed: without the clock,
every read an endpoint does times out. The DWC binding doesn't allow
"its" as a name, so I used "pcie_inbound_axi" for the clock (like
i.MX6SX) and "mstr" for the reset.

> +static void sunxi_pcie_app_irq_handler(struct irq_desc *desc)

The INTx bits in SII_INT_STAS0 latch the Assert_INTx and Deassert_INTx
messages, they don't show whether the INTx is still asserted. If it
stays asserted, no new message comes and the interrupt is lost. The
driver has to track the level from both messages and retrigger the
interrupt on unmask while the INTx is still asserted.

The Root Port's own events (AER, PME, link bandwidth) come on the same
interrupt. The Root Port has no MSI capability with the DWC MSI
controller, so the port services use INTA, and these events need to be
handled as INTA too.

> +	irq_set_chained_handler_and_data(irq, sunxi_pcie_app_irq_handler,
> +					 sunxi);

Please install the handler in .init and remove it in .deinit.

The BSP DT also lists the eDMA interrupts (SPI 136-143). Without them
dw_pcie_host_init() prints "Invalid eDMA IRQs found", so please add them
to the binding as "dma0" to "dma7".

> +	/* Enable AXI completion timeout response and clear coherency regs */

The BSP doesn't do this. If it's needed, please explain why in the
commit message.

The Root Port also has a VPD capability with nothing behind it, so
"lspci -vv" makes the kernel print "VPD access failed". Calling
dw_pcie_remove_capability(pci, PCI_CAP_ID_VPD) in .init fixes that.

> +static bool sunxi_pcie_link_up(struct dw_pcie *pci)

The manual marks these bits as write 1 to clear, so they probably stay
set after the link goes down. The default dw_pcie_link_up() is fine,
please drop this.

> +static int sunxi_pcie_start_link(struct dw_pcie *pci)
[...]
> +		gpiod_set_value_cansleep(sunxi->rst_gpio, 0);
> +		msleep(PCIE_RESET_CONFIG_WAIT_MS);

PERST# doesn't belong in .start_link(), and dw_pcie_wait_for_link()
already waits PCIE_RESET_CONFIG_WAIT_MS.

As Rob said, PERST#, the PHY and the slot supply belong in the Root
Port node. I'd move the whole power up sequence (supply, clocks,
resets, PHY, PERST#) into .init and the power down into .deinit. Then
the core handles the error paths, and suspend/resume only needs
dw_pcie_suspend_noirq() and dw_pcie_resume_noirq(). Note that the PHY
needs the power-up reset deasserted and the aux clock on before
phy_power_on().

> +	dma-ranges = <0x03000000 0x0 0x40000000 0x0 0x40000000 0x3 0xc0000000>;

(from 5/9) The BSP has no dma-ranges here. Where does this come from?
My version runs fine without it.

Best regards,
Jernej



