Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129435;
	b=Uie0QNxxT0aSS/4Z6zgamg74Hc+mk006h/eZPgMRnId1ffTv1C6fGd9Be3rGP/Xpgob8
	 2ff9nvXtzCgJTstfuNKWL97INsuVjGi5SJGeqagAyBTF/xOtisarU55+MqihCMOxYI1pF
	 mdL8QzCV6x7tD93kyu+7xE2LZAiYa9Lh5IPF/BSzndDC7ShT0Qj/KGKLoI4dQyzjh5ZHh
	 nTyAmpWC8G1sITJwpVqwzFUQbZK7Obr7DZzzwTMgH+mibUn2B870pDkuYW3/SIVvkG6Bu
	 IwnfiE2tCs7pVp3TGsrH21rvcFFzTaBZM4XZ9kWqkgtc/NUXkiS8IJ6X/T1q27OMsHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129435;
	h=DMARC-Filter:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=Gg9J+vyRgYmPxFqccnwFb5dL0gSauq6Qlx130wnKtz8=;
	b=jVTG3ft+2SCVzcBzcuV8FNdb/55KViNGhueN4fiu5JQOu0AZ2BSjpOX8+LqTR8j/4EbY
	 KkL27wLMfk1ajElWbsbqA5h87JOHbuoR2hw2JcmSJy9fAUuMvQTdfsOQBtbRU1hPAGTLC
	 fgC8uzME9jumnXHDTcxmUIq4NrPute8CjdjGalJqEkMMybMuJhcQadv7+gWadxwwGosep
	 dqu5tLYYz/koekJbVzznI/ZocOM9zjUDXt1XzUPpFSkuihoYJBbF49QUg3E/EbLNE30NK
	 1aqR8lpx8ggXnZ692qTfnbb6lUQ34Y6hCwer09AnE5d2NjvK9VpxQl4Kr7GZPbY0ICw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D82606A320;
	Tue,  1 Dec 2026 12:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98D82606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.102.207])
	by APP-01 (Coremail) with SMTP id qwCowACnzPaBwg5rb7sTAg--.7803S2;
	Tue, 01 Dec 2026 20:50:10 +0800 (CST)
Message-ID: <9f418e1edd7fb5f94d03a94483e6f6f610d47a16.camel@iscas.ac.cn>
Subject: Re: [PATCH v5 2/2] phy: add a driver for T-Head TH1520 USB PHY
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Philipp Zabel <p.zabel@pengutronix.de>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam
 <mani@kernel.org>, Rob Herring <robh@kernel.org>,  Krzysztof Kozlowski	
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Wei Fu
 <wefu@redhat.com>,  Drew Fustini <dfustini@tenstorrent.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Han Gao <rabenda.cn@gmail.com>, Drew Fustini
	 <fustini@kernel.org>, Manivannan Sadhasivam
	 <manivannan.sadhasivam@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 20:50:09 +0800
In-Reply-To: <9ced310aaca0a27c526fe010a66a3e7e7ed87ab3.camel@pengutronix.de>
References: <20261130-b4-th1520-usb-phy-v5-0-230a05b7e5bf@iscas.ac.cn>
		 <20261130-b4-th1520-usb-phy-v5-2-230a05b7e5bf@iscas.ac.cn>
	 <9ced310aaca0a27c526fe010a66a3e7e7ed87ab3.camel@pengutronix.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:qwCowACnzPaBwg5rb7sTAg--.7803S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJrWfuryUKF4rtrWfXF1xAFb_yoW8Zr15pa
	97Ga15CF4kJ3ZxCw4fJr1UuFyrAwsavryUGry3W34FvryavryxGasrtrZ8uFWqyrs8XrWY
	v3ZxWa429F1YyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvqb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY
	1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8Jw
	C20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAF
	wI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjx
	v20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2
	jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0x
	ZFpf9x07betCcUUUUU=
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

=E5=9C=A8 2026-12-01=E4=BA=8C=E7=9A=84 11:22 +0100=EF=BC=8CPhilipp Zabel=E5=
=86=99=E9=81=93=EF=BC=9A
> On Mo, 2026-11-30 at 17:07 +0800, Icenowy Zheng wrote:
> > The USB PHY on T-Head TH1520 SoC is a Synopsys USB 3.0 FemtoPHY, with
> > some PHY parameters exported as another system controller along with it=
.
> >=20
> > A few PHY parameters have unusable defaults. Add a driver that programs
> > them before releasing the PHY from reset in addition to
> > clock/reset/regulator management.
> >=20
> > Reviewed-by: Drew Fustini <fustini@kernel.org>
> > Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>
> > Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> > ---
> >  drivers/phy/Kconfig                |   1 +
> >  drivers/phy/Makefile               |   1 +
> >  drivers/phy/thead/Kconfig          |  12 +++
> >  drivers/phy/thead/Makefile         |   2 +
> >  drivers/phy/thead/phy-th1520-usb.c | 176 +++++++++++++++++++++++++++++=
++++++++
> >  5 files changed, 192 insertions(+)
> >=20
> [...]
> > diff --git a/drivers/phy/thead/Kconfig b/drivers/phy/thead/Kconfig
> > new file mode 100644
> > index 0000000000000..ba0ceac54c1b0
> > --- /dev/null
> > +++ b/drivers/phy/thead/Kconfig
> > @@ -0,0 +1,12 @@
> > +# SPDX-License-Identifier: GPL-2.0-only
> > +config PHY_TH1520_USB
> > +	tristate "USB PHY driver for T-Head TH1520 SoC"
> > +	depends on ARCH_THEAD || COMPILE_TEST
> > +	depends on COMMON_CLK
> > +	depends on HAS_IOMEM
> > +	depends on OF
> > +	depends on RESET_CONTROLLER
>=20
> Drop this, only reset controller drivers need to depend on
> RESET_CONTROLLER.

I think this driver would not make sense if the real reset operations
aren't available (because this driver tunes some MMIO PHY parameters while
putting the PHY into reset).

However it might be valid to compile test it while using the NOP stubs in
<linux/reset.h>.

So is there a Kconfig option for such situation?

Although I am okay with removing this depends on in the next revision.

Thanks,
Icenowy

>=20
> regards
> Philipp

