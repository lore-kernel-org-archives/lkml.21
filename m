Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488220;
	b=I1nWPYgAnAZbP+H+8pkU3eKjsGcRH6d+ihttdcJiCs2AdlHQDfGJDJEP2PzmQ6qswPGY
	 x5GU7cWs68neiqMmis2XaDan0p1S5byfWGpvaI65laN6QyZJuIDTvFXudpQpqeRvDlvAh
	 i/1EgC3A5OT3PcaTaX0C0RFAh+eF33d+xP/pQXYFq5OdLSYXAbbe/gJ4S7pP2jolUPOwa
	 HQtyezdPEkIz5zxPm5rB18g5KqcAVlN/lKPwU/WhwHndXUZD/O0DdLIN4Wnujb9Z8yhed
	 /pVcGtjhDkysMEvHTELG+Dqon+4yZsHfMWKTLe6Rp1e0OsA/cqBsrLZt6Xs+qWh/SmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488220;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=Ao6+nUL0q85YCwcXD9rvBdwirqWwGpuMn8BMWkeexEQ=;
	b=M4RisVS464QsjFhlqcJV5ZeMvSf83eTre09T7HIoy8QQUXtrYgA53xs+2sVXh87cP9dq
	 xeRRUbOpuktAlvGtvdTUKWcBdcwrPgOMDqxOGitdwr9Jq4eIa7MdRrsBXNjJlY70Fmlh7
	 AraH2TgUY9Jf+N1XkJF2KHGRv11lizqkh/38E1xc6gw+mCZnHh7vHoUSARJARlyCVqXym
	 9/tiFwieeSuMMepf6WF+/rmN2e5Ql0RN56wNYUSMCvryPlPAuIGBbFKEZxKYj5v3fTqDj
	 Rw3ZNNT7yY/0/figstgS5kTa5aGrl1jvc/Yoz13Du+5ArhLvd3vg8GDI4xm+L5FXGcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IxXUCf3I;
	arc=none smtp.remote-ip=91.218.175.171
Received: from mta0.migadu.com (out-171.mta0.migadu.com [91.218.175.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08594606A338
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 16:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08594606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IxXUCf3I
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=i94ItL0/1WGgbgiDFCXc7360V20HjFPOKveidYGfhCE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796488216; v=1; x=1797093016;
 b=IxXUCf3IECzRg78quyBr8NS1vGp+hjjkAZJvtLQRFLAMdmDSdlTNw+XKJVDPRKDKt5xNijzo
 jfo4RSNPmle18ATtr6AiDq03MP1LljU5+qdb7cOQJ/UDM1zkD7M/TpUl0h8D1H5MU72rgIIu1MD
 ktPZ7FHZPZ0gw6XVZH1GH+us=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cc1075869cc26441;
	Sat, 05 Dec 2026 16:30:16 +0000
X-Mizu-Trace-ID: cc1075869cc26441
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 16:30:15 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Luka Gejak" <luka.gejak@linux.dev>
Message-ID: <6f97860c1e1a57321cd647caeb4c08c69b481763@linux.dev>
TLS-Required: No
Subject: Re: [PATCH] wifi: rtw88: pci: add quirk for HP Laptop 17-by4xxx
To: "Augusto Carneiro" <gutoohk@gmail.com>, "Ping-Ke Shih"
 <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, "Augusto
 Carneiro" <gutoohk@gmail.com>
In-Reply-To: <20261204233611.3062683-1-gutoohk@gmail.com>
References: <20261204233611.3062683-1-gutoohk@gmail.com>

Hi Augusto,

Thanks for looking into this. Two comments below.

On December 4, 2026 8:36:11 PM GMT-03:00, Augusto Carneiro
<gutoohk@gmail.com> wrote:

[ ... ]

> diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wir=
eless/realtek/rtw88/pci.c
> index d612a6b3a..5e0ef0edf 100644
> --- a/drivers/net/wireless/realtek/rtw88/pci.c
> +++ b/drivers/net/wireless/realtek/rtw88/pci.c
> @@ -1810,6 +1810,16 @@ static const struct dmi_system_id rtw_pci_quirks=
[] =3D {

[ ... ]

> +	{
> +		.callback =3D rtw_pci_disable_caps,
> +		.ident =3D "HP Laptop 17-by4xxx",
> +		.matches =3D {
> +			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "HP Laptop 17-by4xxx"),
> +		},

As far as I can see, this matches any SKU that uses this DMI product
name. The common PCI probe sets both options for any rtw88 PCI card it
finds on a matching laptop. Could we start with the tested SKU, as the
P3S95EA#ACB entry does, and widen it if other SKUs need it too?

> +		.driver_data =3D (void *)(BIT(QUIRK_DIS_CAP_PCI_ASPM) |
> +					BIT(QUIRK_DIS_CAP_LPS_DEEP)),
> +	},

The warning comes from the ordinary LPS exit check, which can also run
with deep LPS disabled. On the RTL8821CE, disable_aspm skips the
driver's CLKREQ setup and L1 toggles.

Could you compare the default settings with just disable_lps_deep=3Dy on
the same kernel without this quirk? If that alone stops the warnings
and dropouts, I think we can drop the ASPM bit.

Best regards,
Luka Gejak
