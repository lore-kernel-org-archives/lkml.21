Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255507;
	b=yaFPs8qiG8Dp2Bt1EEvsmYMdDp1fFDFaXoXCnFDDriVQcGGmXirFo0Mx4wFxrt9q1W2s
	 C4D3muHPecYh/iVCE0AOjIR0JVc5bpLO1K68WpPaHWYuF4KrNcIm9SboSk7b4kw72PdVw
	 ZKW+P/wwQP/tjCteV7wKhfvPjkIn1a87bUurgrMGDuqL0ru1JnEgOFOA8ObPkJH3oVmTg
	 018k/YstPNpHAcXYSbxr7XPXea78K09WI6Oo5+YRyJgmJAcww9xQRDfHMf2GQ0aWq/VxI
	 MqZo6DXjPuNoUJPeaqXzmN7aIg9f5idcojknqlrm3gxo8ldOPSP1Zkq6A0ybUT59Lkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255507;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-ID:From:To:
	 Subject:CC:X-Mailer:References:In-Reply-To;
	bh=kkGa6L6vkOSGAvxdxAtCchWet+IdSoAsPNyCmdhd7rE=;
	b=JbxUQrYfRSYbXGX5gI+ck60MoxmUzsOzAr1zveIoJw5hrnM54nt0YIdCcGa6PfNxabaC
	 Vnj3/LBe1h8zE7ZrsMUBSdvbFbj8EuCkiT3QWimVrwTLKD1XC9SQlYuUgXguAJ5zgJ+pe
	 L/7VRaTld2TRSXItI/LIww4FH6SM7g0kLg159TKhdZ+aK61OEsWyQFnlJOHLyJ/GSifJI
	 X0meg+IzTo32fT4nmvaAccUDu2Bu5Gg/oUX3sajqdUwkZrv55DHY37m5q2NaGqkDHIJVH
	 awT9s5eyhWMC8mcUGfeb+MYbjYJhjqjt9w0U/cKDQXo7H3a2nKcBcOypK72IJ3w+QJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=ZR5VMSbE;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A685606A327;
	Mon, 14 Dec 2026 13:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A685606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=ZR5VMSbE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797255507; x=1828791507;
  h=mime-version:content-transfer-encoding:date:message-id:
   from:to:subject:cc:references:in-reply-to;
  bh=kkGa6L6vkOSGAvxdxAtCchWet+IdSoAsPNyCmdhd7rE=;
  b=ZR5VMSbEs6qPI0lJiiTXh95Offme/yeeUM7z//QZMX+zedf6JKILDw5T
   e1hFviBBK+gywpjRcTOZoOYhxmYA4JKHCpRZMHuvnYCU+sV1jxszLhgCw
   VjD4UCtzAIKvZIxjg9VI+gAuyyuQ5engewFX5bSVKVm2oNAxkBsh714Wo
   h/G1byMa9OklljMLTCsaDA8ewQIosxmQ9uMt79e6AmmOiQCKBDjRt+25N
   Cu47MIoTglQHlEjk1AN2TBb9ubXExGmnfIpjPVBN6TChuVK2CvYxx8Am8
   Fk+i3Uy4DrwEUiHGC5khfu/rQeize1CtTP4+IJLxELUbl80c97yE5AaSo
   g==;
X-CSE-ConnectionGUID: UcrfTzXASCOAy8KDyN4+YQ==
X-CSE-MsgGUID: FPtJVfOxRoWWufB2iIggGg==
X-IronPort-AV: E=Sophos;i="6.29,100,1794898800"; 
   d="scan'208";a="234891571"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 14 Dec 2026 06:38:26 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 14 Dec 2026 06:38:25 -0700
Received: from localhost (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Mon, 14 Dec 2026 06:38:25 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="UTF-8"
Date: Mon, 14 Dec 2026 14:38:18 +0100
Message-ID: <DNKHWHZZSMRA.2OW235QQ7QMDU@microchip.com>
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
To: Colin Foster <colin.foster@in-advantage.com>,
	=?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Subject: Re: [PATCH v2 2/5] mfd: ocelot: Select the chip through match data
CC: Lee Jones <lee@kernel.org>, <UNGLinuxDriver@microchip.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Richard Cochran <richardcochran@gmail.com>,
	<mfd@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	<netdev@vger.kernel.org>, <devicetree@vger.kernel.org>
X-Mailer: aerc 0.21.0
References: <20261204-mfd-ocelot-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com> <20261204-mfd-ocelot-add-lan9645x-support-v2-2-d0b811aebfbf@microchip.com> <axxjaB_euYx3rEcq@colin-ia-desktop>
In-Reply-To: <axxjaB_euYx3rEcq@colin-ia-desktop>

On Fri Dec 11, 2026 at 9:56 PM CET, Colin Foster wrote:
> Hi Jens,
>
> On Fri, Dec 04, 2026 at 01:02:37PM +0100, Jens Emil Schulz =C3=98stergaar=
d wrote:
>> The SPI interface bootstrap, the chip reset and the child devices are
>> hardcoded for the VSC7512. Pass the chip through the SPI and OF match
>> data, and select the serial interface configuration target, its
>> registers, the IF_CFGSTAT readback value, the padding byte calculation,
>> the soft reset register and the child devices with a switch on the
>> chip. This prepares for adding the LAN9645x switch family.
>>=20
>> The VSC7512 soft reset defines get a VSC7512 prefix. The reset is
>> polled with regmap_read_poll_timeout(), which returns at the first
>> failed read instead of retrying until the timeout.
>>=20
>> The chip numbers start at 1, so the probe fails for a device bound
>> without match data. Otherwise there is no functional change.
>>=20
>> Signed-off-by: Jens Emil Schulz =C3=98stergaard <jensemil.schulzostergaa=
rd@microchip.com>
>
> For the VSC7512
>
> Tested-by: Colin Foster <colin.foster@in-advantage.com>
>
> Also, FYI: this might be somenthing you'll see.
> https://lore.kernel.org/all/87a599dsy7.fsf@prevas.dk/

Thank you for testing the patches and the heads up. I had not seen that ser=
ies.
We handle the reset problem in patch 4 here. LAN9645x uses 15 padding bytes
out of reset.

Before the reset, we configure padding bytes to 15 in the SI. This way,
whenever the reset hits the configured padding bytes stays the same. The
register reads 0 in either endianess, so that does not need special care.

Unfortunately this trick does not work for VSC7512, if it comes out of rese=
t
configured with 0 padding bytes.

>
> I never got around to updating the patch, and I believe the MDIO work
> was dropped. It doesn't have any real observable effect on the
> functionality, but is probably worth a clean up. If you're performing a
> SPI reset, you might come across it.
>
> Thanks again for the contributions!
>
> Colin Foster

Thanks,
Emil
