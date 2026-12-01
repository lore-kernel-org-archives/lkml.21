Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796120533;
	b=zv2XTSbFb3+dyjUQcMjKkgd7bZZUQLpegRe6QVrMpStYAvXYDoTWn7b7ND5IH5Z+jxV0
	 8C8DmnCTPBDUhWX8tFUDsAWNvjKLSfPg0kSE/jsFljIcXtzT/wpHGjfaOr07KbqgLdm1N
	 hjVqst992t3o1SfG7HSCkwUwAolZcSVG3t5tBlNAbfwNpI+4d3dGYmMfTRVXAZsRoOJjZ
	 8BVC7F/BhwmVpjcy3xpMpqeD3ljjhsTDY1jzDFoDNPm6LCy+iYHvo2mSaoFzN8AQGr+CD
	 KP58ZawG97/RIpg/J9nHvnWXM+pWaBFQjhhI0rNI1/2q61tQWxlpl7KfkERQ7YwovAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120533;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=BimeyDv1DArUPWsgBsf+TIhnvCWcWzjUyG5SDzoK91A=;
	b=iDMFmOjg3yxH/JVu5oNhDqftsvMbCCp1hhDFjqkCryVv7rmP1ueV+NNX9AkFFa3R4lds
	 DROnBZd65pBCBwhtEvdC2clwZ3BZHiDykkGxH+hOJCUM2lFHKH0Fw4saTBBO/ICsSUrp3
	 f83SZzPfijicKswIGpSsZCU7Vy1u/1kyp6VC83s5zcilVsvpbv5a9Mt/JDucF7SzG0Rhw
	 ldfoC545+7AK4IQQYANTUJnpa0boAWbhBvs+o4g0JYMVELefBvgILYzb0oH6fhDIUZHbi
	 0vFhTqYYd4Xkg2f4Y0VzT3QXE+qCN1iUM9+J5r6ogwqz1+0HjgLuYi0tq3HvCFl8MGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZDlJIpFd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA9D9606A325;
	Tue,  1 Dec 2026 10:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA9D9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZDlJIpFd
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BCBBC20200B;
	Tue, 01 Dec 2026 11:22:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796120530;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BimeyDv1DArUPWsgBsf+TIhnvCWcWzjUyG5SDzoK91A=;
	b=ZDlJIpFdImLsMiXtaIZq3BSzfzKnT/td8shy/aHQY7QwfgoPT+Jmn5lhnSVg/6gqjj4agJ
	4BY3nVXtlw97/LB3hWQVgbo8A2HiySCS7IjdksDYsSGhs/3lMJjnDKTAnbWEtr9PqBKsyA
	70mHw7WvKLq+cdX1SEBdJLxlyVBN4cv4J9ORKwOp7E+423Toag6bFUVxKQZJf2XIx5fr+E
	XN4c+SZX8EOubQVUDItA0lZcHywVAfURp1SyPuEMagJGD7GHyHtvKW6WhytHz8qZXExdmB
	OeR+LjlIyuo6Bt2GBdSoLA+3a67g3RBM8UQOxTqCwL9RfIkJR3oEeFa6e8tb7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796120530;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BimeyDv1DArUPWsgBsf+TIhnvCWcWzjUyG5SDzoK91A=;
	b=cupblwxoSdKUDoLDWd8S55QK271ZQ81QLZ9QvSP9zqJZkQFSz7lXMycwqHQUmVCQr61pmA
	86/O9Ei5Xy9MsTrZLftZLD1ZxkWUa0moE8M+5J4rht86VcBymihJbryw4cXKPQsaf0lTHc
	UC73VPvaEmJLAk8T9c5H9vJ/qT1sjloygl6ldoZ59GF40tTGsJJW+Fooeoxy/mU4/Vd+rt
	KdiMGpX3cE8YnmdT2KNBAqVnyPbv5b0us61348ONvxAJL/PBxGlz9JIo1nl1izUuB0erXj
	XyicXCSr3ZSD7udWulJ3Dm87I1RsMJ8a3gNpYv840aFWy5TjhkDoRoeN8p1/7g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796120530; a=rsa-sha256;
	cv=none;
	b=T+/cMRc2lgqnz+Zj2sfCBU1JKJD424ZTTDjfkDseIID0+ksU0IfEwe08OGiCDG7hiu9T64
	CjtxWg/3XXwLplsO1m4GL1F6C/FXuVeKdZApWj3GGqBZpEe0pP0+ezMumkIIxP3lydVUYs
	vNteYiiok/fcC+mnhmKW/JX324AbDS1LME8jwFgEgqDdZInYxBzqkvTIQ5YQxtr/msuHDo
	YXIDcsNECQ50bawvG8y5ERu3bIlGcJu6z6+Sl+ZmVp5/WVGAYY79rCbQPgDjYIgipKssQw
	MkJbdEjtezKUnO6jAu+LnXJCVj9qWvgSQTBygRxJqURmEz72OHWaEcL2UxtggA==
Message-ID: <9ced310aaca0a27c526fe010a66a3e7e7ed87ab3.camel@pengutronix.de>
Subject: Re: [PATCH v5 2/2] phy: add a driver for T-Head TH1520 USB PHY
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam
 <mani@kernel.org>, Rob Herring <robh@kernel.org>,  Krzysztof Kozlowski	
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Wei Fu
 <wefu@redhat.com>,  Drew Fustini <dfustini@tenstorrent.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Han Gao <rabenda.cn@gmail.com>, Drew Fustini
	 <fustini@kernel.org>, Manivannan Sadhasivam
	 <manivannan.sadhasivam@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 11:22:10 +0100
In-Reply-To: <20261130-b4-th1520-usb-phy-v5-2-230a05b7e5bf@iscas.ac.cn>
References: <20261130-b4-th1520-usb-phy-v5-0-230a05b7e5bf@iscas.ac.cn>
	 <20261130-b4-th1520-usb-phy-v5-2-230a05b7e5bf@iscas.ac.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mo, 2026-11-30 at 17:07 +0800, Icenowy Zheng wrote:
> The USB PHY on T-Head TH1520 SoC is a Synopsys USB 3.0 FemtoPHY, with
> some PHY parameters exported as another system controller along with it.
>=20
> A few PHY parameters have unusable defaults. Add a driver that programs
> them before releasing the PHY from reset in addition to
> clock/reset/regulator management.
>=20
> Reviewed-by: Drew Fustini <fustini@kernel.org>
> Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.co=
m>
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---
>  drivers/phy/Kconfig                |   1 +
>  drivers/phy/Makefile               |   1 +
>  drivers/phy/thead/Kconfig          |  12 +++
>  drivers/phy/thead/Makefile         |   2 +
>  drivers/phy/thead/phy-th1520-usb.c | 176 +++++++++++++++++++++++++++++++=
++++++
>  5 files changed, 192 insertions(+)
>=20
[...]
> diff --git a/drivers/phy/thead/Kconfig b/drivers/phy/thead/Kconfig
> new file mode 100644
> index 0000000000000..ba0ceac54c1b0
> --- /dev/null
> +++ b/drivers/phy/thead/Kconfig
> @@ -0,0 +1,12 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +config PHY_TH1520_USB
> +	tristate "USB PHY driver for T-Head TH1520 SoC"
> +	depends on ARCH_THEAD || COMPILE_TEST
> +	depends on COMMON_CLK
> +	depends on HAS_IOMEM
> +	depends on OF
> +	depends on RESET_CONTROLLER

Drop this, only reset controller drivers need to depend on
RESET_CONTROLLER.

regards
Philipp
