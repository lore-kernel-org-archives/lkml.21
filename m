Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295069;
	b=T73NN7POVURN6DMBbXRilYmM9R/xJ669hCtFcBHCJBwSNP+ZDEMOAPiK9PUZTWWyFWP5
	 mIxvbomiIfddRToKxocMNzDWQ/B+NeoJh53C4olX9nxBsqeFm5a/+kD2pcpIOtxcv0dxa
	 8O6YrgE/UAP7AWAmw2r961JJu7Kq4LFanM8vhN1q3OipMhjvZ7SjCFFeko0seRW7+UHfz
	 zkniw7EzDRZX9PYHc7e+aUUJAghF0heIZXC9PLftTAkUIabZcNZ2RUIXZmldruHXucWw7
	 hUsBk5aYLii6e9AQwFdcECSVWvv/0wpsRjK26A5l6h9zdNhHA2DsmCamqcSU/okenXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295069;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RXF1rr+HNRLWsmaQT5X+baFs4T2T8P5Ego6cX8VVuHc=;
	b=4WpADmRr1cu4SGSPLOwZznrxit901I3gN53JJTZFXTZdBd32pkGghi3Ssu1266cUk4Cj
	 k1th2sGrlACz6yUNLSH6Fof0L+Ce/fphde0FLP4urd2UOi/IkYd1m4YDoA1GU4IXVjx2K
	 CgwDc7Cs9EtNukf4tc80rRfMaWPMqU1uZnOlgrSwO1sC8IL1p+io52s5Humpbi6fMP+d4
	 Qkt9VAlmHb827yPw6wSjKzu7r4P/XWD64ysJPB+DKlKokmcPXixqOip3bPK9k7CzIRjF7
	 LVMeCC0PStxA872G1xD4ePUoaYpGIuc4DYP/l3vuSQh5+a8UAhoKCc/JTqSDd9p9Tlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQULsPKo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12E1606A31D;
	Tue, 15 Dec 2026 00:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQULsPKo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07EEE1F00936;
	Tue, 15 Dec 2026 00:37:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295069;
	bh=RXF1rr+HNRLWsmaQT5X+baFs4T2T8P5Ego6cX8VVuHc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WQULsPKoPTlrbhZVtyIo4qenDPbMOuirMjf1a3Mh5zkx6pen+l52aqzx+2cJyjEv/
	 xO2qsaN85rQUhRvs+J+spHgqco7ruRiOdSlGxo7TZHmk21l+R5yUhAluNjajYi+Z6H
	 lpfYH03EJoNRMZrZFHCGey5MUgCM4GMfmtEtChseXv0xKphTcVLEcL/IVfG+6+vcHr
	 YmsfBl23LCU7CMnHkt4cFegWvSgTKVG0XzUqQ7W+nik8ZScSToGSKoHhLAAHHUjtpK
	 jb3tC6gOksRGhkdEmfVtUENL8QR/eSUpHrFmJnhJKZC80O6FueFnYW4ROlQ/qfHmHy
	 0GsLg+HlvlFFA==
Date: Mon, 14 Dec 2026 18:37:46 -0600
From: Rob Herring <robh@kernel.org>
To: Patrice CHOTARD <patrice.chotard@foss.st.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Christophe Roullier <christophe.roullier@foss.st.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Simeon Marijon <simeon.marijon@foss.st.com>,
	linux-stm32@st-md-mailman.stormreply.com,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 02/10] dt-bindings: arm: stm32: allow TAMP nvram child
 node for syscon
Message-ID: <20261215003746.GA3351235-robh@kernel.org>
References: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
 <20261208-upstream_nvram_reworked-v7-2-d525bdd0b66b@foss.st.com>
 <20261210204919.GA1880963-robh@kernel.org>
 <4d12b26a-1f5c-42e8-888f-4506c7b17e8f@foss.st.com>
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
In-Reply-To: <4d12b26a-1f5c-42e8-888f-4506c7b17e8f@foss.st.com>

On Mon, Dec 14, 2026 at 03:43:38PM +0100, Patrice CHOTARD wrote:
> 
> 
> On 12/10/26 21:49, Rob Herring wrote:
> > On Tue, Dec 08, 2026 at 03:13:20PM +0100, Patrice Chotard wrote:
> >> The STM32 TAMP node (compatible "st,stm32-tamp", "syscon", "simple-mfd")
> >> exposes its backup registers through an nvram child node described by
> >> nvmem/st,stm32-tamp-nvram.yaml. That requires the TAMP node to carry
> >> "#address-cells", "#size-cells", "ranges" and an "nvram@..." child.
> >>
> >> st,stm32-syscon.yaml uses "additionalProperties: false" and disallowed
> >> these properties for the TAMP variant, so wiring the nvram provider into
> >> the DTSI made "make dtbs_check" fail on every STM32MP TAMP node:
> >>
> >>   tamp@46010000 (st,stm32-tamp): 'nvram@46010100', 'ranges' do not match
> >>   any of the regexes: '^phy@2[48]00$', '^pinctrl-[0-9]+$'
> >>
> >> Allow "#address-cells", "#size-cells", "ranges" and the nvram child on
> >> the TAMP node, without making them required since the nvram child is
> >> optional. The other syscon variants stay strict: "ranges" and the nvram
> >> child are only allowed on TAMP, and the addressing properties only on
> >> TAMP and on the STM32MP23/25 syscfg, which keep requiring them.
> >> "#size-cells" may be 1 or 2: the STM32MP21 soc bus uses two size cells
> >> while the other STM32MP SoCs use one.
> >>
> >> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> >> ---
> >>  .../bindings/arm/stm32/st,stm32-syscon.yaml        | 37 ++++++++++++++++++++--
> >>  1 file changed, 34 insertions(+), 3 deletions(-)
> >>
> >> diff --git a/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml b/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
> >> index a559f8b03b84..b1fed82540f8 100644
> >> --- a/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
> >> +++ b/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
> >> @@ -43,13 +43,19 @@ properties:
> >>      const: 1
> >>  
> >>    "#size-cells":
> >> -    const: 1
> >> +    enum: [1, 2]
> > 
> > You have more than 2^32 worth of nvram? Use ranges to go from 2 
> > parent cells to 1 cell.
> 
> Hi Rob
> 
> right, i will use ranges.
> 
> > 
> >> +
> >> +  ranges: true
> >>  
> >>  patternProperties:
> >>    "^phy@2[48]00$":
> >>      type: object
> >>      $ref: /schemas/phy/st,stm32-usb2phy.yaml
> >>  
> >> +  "^nvram@[0-9a-f]+$":
> >> +    type: object
> >> +    $ref: /schemas/nvmem/st,stm32-tamp-nvram.yaml
> >> +
> >>  required:
> >>    - compatible
> >>    - reg
> >> @@ -76,6 +82,9 @@ allOf:
> >>                - st,stm32mp23-syscfg
> >>                - st,stm32mp25-syscfg
> >>      then:
> >> +      properties:
> >> +        "#size-cells":
> >> +          const: 1
> >>        required:
> >>          - "#address-cells"
> >>          - "#clock-cells"
> >> @@ -84,11 +93,33 @@ allOf:
> >>          - phy@2800
> >>      else:
> >>        properties:
> >> -        '#address-cells': false
> >>          '#clock-cells': false
> >> -        '#size-cells': false
> >>          phy@2400: false
> >>          phy@2800: false
> >> +  - if:
> >> +      properties:
> >> +        compatible:
> >> +          not:
> >> +            contains:
> >> +              const: st,stm32-tamp
> >> +    then:
> >> +      properties:
> >> +        ranges: false
> > 
> > Are the phy nodes MMIO? If so, then 'ranges' should have been present 
> > there.
> 
> The registers are MMIO, but they belong to SYSCFG and the PHY driver reaches
> them only through the SYSCFG syscon regmap. ranges isn't required for the driver.

What driver? u-boot? bsd? zephyr? What Linux *currently* uses or not 
doesn't matter.

> 
> Nevertheless, adding "ranges = <0x0 0x44230000 0x10000>" in syscfg' snode describes
> the hardware completely. If you prefer, i can add the ranges property ? 

I do, that's why I asked.

Rob
