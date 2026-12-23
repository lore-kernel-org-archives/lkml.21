Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035870;
	b=HaNu5r+IK9xD+T/NoZ6p1jsEp97dEtvEj94hI03eAzZ7zhVYlUcP46qpVxO+CBNCFKO1
	 Go3W+lh/mV4BZpIQJxsr49I3LzpEVlgl/2eOWEL35lUV9mLuix9XPqxmeqSKrBFWVEBSq
	 WyMvv36GghhlKw5lHYrVRQwX94RaUj1osXfLCxJcQBRbv/o1SLAQZC5OMvb6bDmOEkg8J
	 rGGdrDoC1XkYOPIn2npUrlJTT075xG6v4zuKmsW6FSeBw00GA0TDsB4iNZjoKLFsyBcr0
	 aeUWdiwczLYHGyXTkW4rHNb272QRqalDeqZJEUHdWDv05m3eahmhv7kcbVUyuDmQLug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035870;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=fryjRJVYJMPZ56xzMXswzSYcxJQvIR00Iv9kR5yUZ3Q=;
	b=BrzCi+jo8zwkEGXw0jdDY1j0gXggloFIE45aj0TnlO25QEH8uJK1quPpsFBxVuHoM8Ig
	 QTgZoNqH8nZkokTOwgQn5zr70THxKLSGlnu58nj3JdlNTLG893fxDPpDp1T4wV78C0+kv
	 424/9YBJWxeK0p/Yxoaxd/SS2O/rztuyCWxBFzyalmW+0mBFExqW3JQOsuzOdBLz08DIM
	 InEo6oPPh1kb/9ONsRfj2wu2VqV8YA7OuOYi7xf9KQsPsahnR/pY8aGLR/66Dfm/+hvez
	 PxtaVdTB6YnY5DSBAl39XMO1eFtIrOn8qhksf0TavORHdJhOg9obrDROZ3wrXMgIRxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khF3tMLl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB9B5606A31A;
	Wed, 23 Dec 2026 14:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khF3tMLl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C0F41F000DA;
	Wed, 23 Dec 2026 14:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035870;
	bh=fryjRJVYJMPZ56xzMXswzSYcxJQvIR00Iv9kR5yUZ3Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=khF3tMLlg/d+tldnpwZ+iM1BlXQFVz4O2rLo23y5imvKzLjxJXNZnVpBCEgPdbssv
	 Oj9fjHf9FhPr0U2MG7T5SzgVqXmTzrQzTVbFZRV1FZjYKLRwZjxn3ZYLvtzJN2UCPx
	 API3baOIdaJ1gofFvvXI28iLLYML0gcjGMyyBoqUcBLJP5Bld1dNpPNu4GUPLW7RbV
	 5XT7MFDfMYkYqyvy0d8sWswC5RaipX+3xDGre38mzum++nGbj8ACeFjVhrxUc+oQZc
	 B0RqgttxMDH4FKXWcXoQkTtqYyCtdtWHJs4Yi6H0jxMtkD6WWIrN1cCSaU+McGR/xA
	 TeIco4EGxak1A==
Date: Wed, 23 Dec 2026 19:54:03 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: "YCLU4@nuvoton.com" <YCLU4@nuvoton.com>
Cc: Joey Lu <a0987203069@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	"YCHuang3@nuvoton.com" <YCHuang3@nuvoton.com>, "SCHung@nuvoton.com" <SCHung@nuvoton.com>, 
	Hui-Ping Chen <hpchen0nvt@gmail.com>, "linux-phy@lists.infradead.org" <linux-phy@lists.infradead.org>, 
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v9 4/4] phy: nuvoton: phy-ma35d1-usb2: extend to
 dual-port with OTG support
Message-ID: <ayvZeBAuP8YbTeUm@debian>
References: <20261111073137.381966-1-a0987203069@gmail.com>
 <20261111073137.381966-5-a0987203069@gmail.com>
 <179578192017.13164.17032072234431650540.b4-reply@b4>
 <fc0f61f4-cad1-464b-9bea-b520e9cf7e2c@gmail.com>
 <SE1PPF99493944556A6A1577A88D5F10FD5F54E2@SE1PPF994939445.apcprd03.prod.outlook.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <SE1PPF99493944556A6A1577A88D5F10FD5F54E2@SE1PPF994939445.apcprd03.prod.outlook.com>

On Mon, Nov 30, 2026 at 07:44:11AM +0000, YCLU4@nuvoton.com wrote:
> 
> -----Original Message-----
> From: Joey Lu <a0987203069@gmail.com>
> Sent: Monday, November 30, 2026 10:02 AM
> To: Manivannan Sadhasivam <mani@kernel.org>
> Cc: Vinod Koul <vkoul@kernel.org>; Neil Armstrong <neil.armstrong@linaro.org>; Rob Herring <robh@kernel.org>; Krzysztof Kozlowski <krzk+dt@kernel.org>; Conor Dooley <conor+dt@kernel.org>; Arnd Bergmann <arnd@arndb.de>; Catalin Marinas <catalin.marinas@arm.com>; MS10 YCHuang3 <YCHuang3@nuvoton.com>; MS10 SCHung <SCHung@nuvoton.com>; Hui-Ping Chen <hpchen0nvt@gmail.com>; MS10 YCLu4 <YCLU4@nuvoton.com>; linux-phy@lists.infradead.org; devicetree@vger.kernel.org; linux-arm-kernel@lists.infradead.org; linux-kernel@vger.kernel.org
> Subject: Re: [PATCH v9 4/4] phy: nuvoton: phy-ma35d1-usb2: extend to dual-port with OTG support
> 
> CAUTION - External Email: Do not click links or open attachments unless you acknowledge the sender and content.
> 
> 
> On 11/27/2026 8:18 PM, Manivannan Sadhasivam wrote:
> > On 2026-11-11 15:31 +0800, Joey Lu wrote:
> >> PHY0 and PHY1 use the same power-on/reset sequence in USBPMISCR, with
> >> PHY1 control bits shifted 16 positions relative to PHY0.  A separate
> >> driver for PHY1 would duplicate this logic, so the existing driver is
> >> extended to manage both ports.
> >>
> 
> --------------8<-----------------
> 
> >> diff --git a/drivers/phy/nuvoton/phy-ma35d1-usb2.c
> >> b/drivers/phy/nuvoton/phy-ma35d1-usb2.c
> >> index 0b9976fb15c1..bc706356c434 100644
> >> --- a/drivers/phy/nuvoton/phy-ma35d1-usb2.c
> >> +++ b/drivers/phy/nuvoton/phy-ma35d1-usb2.c
> >> @@ -1,6 +1,12 @@
> >>   // SPDX-License-Identifier: GPL-2.0
> >>   /*
> >> - * Copyright (C) 2024 Nuvoton Technology Corp.
> >> + * Nuvoton MA35D1 USB 2.0 PHY driver
> >> + *
> >> + * Supports PHY0 (USB0 OTG port, shared between DWC2 gadget and
> >> + EHCI0/OHCI0)
> >> + * and PHY1 (USB1 host-only port, used by EHCI1/OHCI1). The hardware
> >> + mux on
> >> + * PHY0 switches automatically via the USB ID pin.
> >> + *
> >> + * Copyright (C) 2024-2026 Nuvoton Technology Corp.
> > Are you affiliated with Nuvoton? Your email doesn't say so. So you do
> > not have the authority to change the copyright (not even extend it).
> Sorry about that. I'll restore the original line and keep it unchanged.
> 
> Hi Mani,
> Yes, I'm a Nuvoton employee, and this reply is sent from my company address to show that. I submitted the earlier versions from my personal mail only because the company mail setup goes through a proxy, which is unreliable for sending patches.
> I'll restore the original "Copyright (C) 2024 Nuvoton Technology Corp." line in v10 and leave the copyright untouched.

Thanks!

- Mani

-- 
மணிவண்ணன் சதாசிவம்
