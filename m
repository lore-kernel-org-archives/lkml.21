Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064162;
	b=ag+7SkhbFk7N2hgLSkQxv/OdevStWegXUT5X+vqhWQjTAXRtGbEmfMJ+dNX819aE3DOU
	 0H0Z2fHTpd0jTAFcwQ6QTgd+36xxtfkWW4AqBHptyXIG5X9ITJGyyrkywlvcfzgNshvmX
	 r+7h39x9ns0ZGF+RF9zYhDSyMOzuKnhUludCdx8EnEM/7DBwwTkp2Khk+5eNWfapSFati
	 OQGVAEjRCBnbqJtxG1Et9Qod9V5HQ/VVn/NAqQ0qkRkdyo/CUOK4O7cVxg3+SnFLB+fCd
	 x/UlD2a4UgLHSagOgM3ZkVagTG7gvb1RGBSlaVfy0u6qEpRy5DaJCTqLwEeh0CSIE/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064162;
	h=DMARC-Filter:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=9uKb7CgHDzC06Cr3xu78aojfDJs9xbM6W6Ah6WPQVqQ=;
	b=I5PIaacxa422LZ2Olxatq1znu8b9gNZpDaQkKku3ZEU10iWjMGnji7l0eCbIlRkyPLEy
	 rPgbF/qJsSpyTHYv7CC02j3E4lz5rvgpuC4T/UBn6RjDN5ShOlXqdox+C42gzVxhJ/Nrx
	 kWowAPGhx/HdJsm+Qm3PkrTmqjkUNBwcYimLYNbnPSPDZjJEgpyY3hEdT/i4up4OUF5Ea
	 IpQYhEEEWlD/m78kLAioqxMh0gy62kMuTRwrOsdEu9G5ZY/0Kkpx5BAfW+UWeL4JtR/lV
	 /3FRj9B7I/rAUJ7YkamqjkD9lqQT+fAjRkV9/UDlqRndi2o+0LxA5RvaAMQPuCO5pxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDDFB606A31D;
	Sat, 12 Dec 2026 08:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDDFB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
	by APP-05 (Coremail) with SMTP id zQCowABX8rfOBR1rRsgTAw--.5928S2;
	Sat, 12 Dec 2026 16:29:03 +0800 (CST)
Message-ID: <215f370b1d1314f890f89a53407ffec4ce951374.camel@iscas.ac.cn>
Subject: Re: [PATCH v6 0/2] phy: add support for TH1520 USB PHY
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,  Manivannan Sadhasivam	 <mani@kernel.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, Wei Fu <wefu@redhat.com>,  Drew Fustini
 <dfustini@tenstorrent.com>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Han Gao <rabenda.cn@gmail.com>, Conor Dooley	
 <conor.dooley@microchip.com>, Drew Fustini <fustini@kernel.org>, Manivannan
 Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 16:29:02 +0800
In-Reply-To: <20261203-b4-th1520-usb-phy-v6-0-2f78f81d6d78@iscas.ac.cn>
References: <20261203-b4-th1520-usb-phy-v6-0-2f78f81d6d78@iscas.ac.cn>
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
X-CM-TRANSID:zQCowABX8rfOBR1rRsgTAw--.5928S2
X-Coremail-Antispam: 1UD129KBjvJXoWxZF1DCw1fJFW8Jw43WFy3Jwb_yoW5GFWfpa
	98Gr4Fkr4DtFnI9a1fGr18Ca4Fy3Zaqry5GFyfK345Za15uF18X3sxKr98Zr4DWrW8Zay7
	K3W5uF1S9Fn7ArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvGb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVAC
	Y4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJV
	W8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkI
	wI1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr
	0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY
	17CE14v26r4a6rW5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcV
	C0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY
	6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa
	73UjIFyTuYvjxUqiFxDUUUU
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

=E5=9C=A8 2026-12-03=E5=9B=9B=E7=9A=84 00:38 +0800=EF=BC=8CIcenowy Zheng=E5=
=86=99=E9=81=93=EF=BC=9A
> This patchset is split from the "Add TH1520 USB support" patchset,
> with only the PHY binding/driver part.

Gently ping. The binding patch has already received an ACK from a binding
maintainer and the driver patch received a R-b tag from a PHY reviewer.

Thanks,
Icenowy

>=20
> ---
> Changes in v6:
> - Removed `binding for` in the binding commit's subject per Sashiko
>   suggestion.
> - Removed Kconfig dependency on RESET_CONTROLLER as suggested by
>   Philipp.
> - Link to v5: https://patch.msgid.link/20261130-b4-th1520-usb-phy-v5-0-23=
0a05b7e5bf@iscas.ac.cn
>=20
> Changes in v5:
> - Removed the platform device pointer in the PHY data struct as it's
>   never used.
> - Added Drew's and Manivannan's R-b to the driver.
> - Link to v4: https://patch.msgid.link/20261103081444.1983071-1-zhengxing=
da@iscas.ac.cn
>=20
> Changes in v4:
> - Added Conor's R-b to the binding.
> - Make exit callback always success to prevent PHY state machine desync
>   with clk/rst state as suggested by Sashiko.
> - Re-wrap some comments targetting full 80 columns.
> - Use dev_err_probe for PHY creation error handling, to prevent spamming
>   the kernel log with -EPROBE_DEFER.
>=20
> Changes in v3:
> - Re-add avdd33-usb3-supply to the required DT properties list.
> - Add reg to the required DT properties list, as this is a MMIO
>   peripheral.
> - Use fsleep() to replace udelay(), and add proper inclusion of
>   linux/delay.h for this function. (fsleep() suggested by Drew and
>   inclusion suggested by Sashiko)
> - Adapt Drew's suggestion on the wording of the commit message's 2nd
>   paragraph.
>=20
> Changes in v2:
> - Lifted avdd33-usb3-supply from required DT properties list.
> - Removed unreferenced register names.
> - Changed the behavior to leaving bus clock on instead of binding it to
>   the regmap.
> - Removed early return for reset deassert failure in phy exit callback.
> - Tweaked the Kconfig item (removed default value and added "select
>   REGMAP_MMIO).
>=20
> ---
> Icenowy Zheng (2):
>       dt-bindings: phy: add T-Head TH1520 USB PHY
>       phy: add a driver for T-Head TH1520 USB PHY
>=20
>  .../bindings/phy/thead,th1520-usb-phy.yaml         |  75 +++++++++
>  drivers/phy/Kconfig                                |   1 +
>  drivers/phy/Makefile                               |   1 +
>  drivers/phy/thead/Kconfig                          |  11 ++
>  drivers/phy/thead/Makefile                         |   2 +
>  drivers/phy/thead/phy-th1520-usb.c                 | 176 +++++++++++++++=
++++++
>  6 files changed, 266 insertions(+)
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261126-b4-th1520-usb-phy-3ce536951c5a
>=20
> Best regards,
> -- =20
> Icenowy Zheng <zhengxingda@iscas.ac.cn>

