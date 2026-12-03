Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796307663;
	b=ry9W+J1DEmQJfQx8zIJQMWQeQJCP69GOhDGOECtDHu6Sm+mmrFg5C6g5wRm8I/mFRzKj
	 HY9LwQGH+se6GvaeskTLcUUk791Kh3e8GQqtLzceGMqkUEJzq+Aq/BX8D3EmANFNL/aG7
	 fkQlcs/arZl0Smz7PFnZeGcZM44uVrdUziFHoKKoDr175w/Yehvbwb581YKo3NWzjEiBh
	 rBZlxqAlu6Uiq8WqAq49USX1o9/JDL3WFw3I+Ox2F5M0yNsLasL2RgHC35ilc84VT8gUG
	 H4+zdAg9BpUo9YwoHSpBG0aohcS05g2SKc+U3GFTnhX2HPpJ+NT9UzFZO+Z2zmeE6EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PhJeY7SmWPiWhAgVF9S3sYNvV3yjcot1y+3kBpQ/9c8=;
	b=oLAxJGFSIZdQ+9IjKZn4TnQyYppdFskNDlWBl5RBxBcRXUXLFbyOOhfgVEMG0OULNf+p
	 tAzuz3o0Trg4W1uwIBxHKG6TCuyEkefZcGKTNi+JjoHYhQrh5ASndio3QKbg/iA/SZZsm
	 XbzxvOx7mv5EnxxyuevUf2C3ZKtjOifXEbAb3n6+S+1cBXMtmW0JL7ZhvmHnHEeIKLulp
	 6EIKp6IO0qfMPOxLsodoIcjgTlbO0VCFsZBZAa2HNXOJcBclFZTtqBF1u/r/lGbQMzh4X
	 wg1tC3rWtkyjW5Uniov0TBTy6VjTDTsUu/zHKCHUNsNqkyDHJRM+oWp28o8W9XqJ2sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6zL0Vr5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF28C606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF28C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6zL0Vr5
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5b910c838so5016847c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:21:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796307662; cv=none;
        d=google.com; s=arc-20260327;
        b=V0+PsL+AHNx+OsDC8gMKhlGZjZQe6BHiQEH4eig+/R5Xw4VDU3SaXDv63la5yJ8QTe
         v0/0dRxNthCVPfx3oXpmw+OAUzl/ZrUQTFk6BmvR31cmDzUE5fNC0J+R6nyF7/QyGtR0
         RrMeb3zp6UoTkcW21BpW1I3FAHyAQIFIwa4XuVqtoSdnJrDmJTnqcU4zoT3uobOeHods
         fF/AGJEsJfnmW1KogcQYn2goVYcMEcq9Fgoa8S0UDurCvuQal5nrMOvfcIIB2G+oxzKu
         pNEoO3pMEe+CuLMHqocj/OOrumoYhw06SCGV0zJ1B2ZNjgBVJCXZoLMRYwHnZkzIjLZ/
         TzpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PhJeY7SmWPiWhAgVF9S3sYNvV3yjcot1y+3kBpQ/9c8=;
        fh=dTrPPgHTXrMy1sEwkZQwyKBp29KmgVw1Imoe7dSpK38=;
        b=Ui+Ez/BkOJZNdi62XQBYg40pN2BeQaZwNciEkrzF+RzhxQqsozEGJ2LZcLAbpiRRj5
         RYIQ/Dgn9doRyg3BwdIZxlnBRY77x4TypzigROKgVcYjMT8Pt0XwiP2XJe0KKnu3o8gt
         uYtBsE43PvpJvlEJ48ac5Clx27TGolIwFOdFdfSOVTqmmifYylsoUTYpgVyyqyFoDs5R
         lD8ncDL/w+0F8uvkXncIjGX58t7k7ULexh7dILJEAdASA6GX2BMJNUGNMNmIiVdUHVLu
         vJ/0qAfNHB7i4MXdqpPG5y7iPHyd4QvLYgY5CbYKQJJ/vfNiKVJKGL6JtgFbDdSmmDxS
         Nw1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307662; x=1796912462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PhJeY7SmWPiWhAgVF9S3sYNvV3yjcot1y+3kBpQ/9c8=;
        b=i6zL0Vr5Ocwg/lWFcYtsAzNtIZwHDW6It1ZpxaMnIDIn+5NvkzO6fwf/tMxxvK5K0m
         TBA4DPnzYjVb5y6j4vYkYiz5ok7Utk4r59SiL0OJTpWJGlbs7lXTgTY8IAWvSa+uZUNS
         QXWwh/v0MRJqYEpF+auATukhmM6E9h/KNM91jyPW7nHxFmQOEn8ghcScneZy9ErIQ4v6
         F66q8dBw8gOlqIUB0s2MD2V2reqBTCOjdR7vW4dGMw6mBS0gAMbrhubfnDIfX+d5btg2
         cay4d5oMw5rsJHI9KZBumahJ0ew7QAznwzxqP0aUX+rR1phc/g3f/6U2WBo3ePKOT1Q7
         laWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307662; x=1796912462;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PhJeY7SmWPiWhAgVF9S3sYNvV3yjcot1y+3kBpQ/9c8=;
        b=gDv5zMuWZlt4mcAPJw0FiMcx+6sLt3ghXvQKKW5zTFiVcvPp8EHsU6RUEop3SBpNCN
         fJn0ZvbaYSvawsblsMf8emNQ2aII1OziTHCFP5yHB3kGd+9tW/iGsxlOm2ooHoB4fQ60
         zdBxebs/OO9qmBuupGzSttgD9AglTgWOKTvQtaXpEzx0GkTp4oUMSfQGZRjWkWaXqUN9
         3kltwhYyKYZ6RvnYUKC9lzgAOWLPS6HBEwc61ZIJgvOcLPVKEc9fA3z/2mKAXWsv2Mcw
         4orw2ARQf1959DBvpmVZ00j33vUDWyxJ3f5MvpoZAshREO1j6EcCBA3+H33rDJizhpgA
         Q+0w==
X-Forwarded-Encrypted: i=1; AL+hErF5tyTSNNzlPlY06WEMomNOZg4PcXiNBbwxlNx2IvyAOGQKiiDSAze5mT7mK0UCVi6D4bc817VIuQx3SrE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cXfZO/T0WkuR/Un5KcXeK5DGW6rv/uXKhQVrHKJmW7fSzSM5i
	NW3phahP65Mxlxpd2d2Jf+9ZxJV1UVUmd9UXT6m2LDDgMGf8LBlzsM5SN4bOi5R2h2rn4Upe5Ry
	KL3RkAjaLRUXTn55HQB++FpemeQLkBMk=
X-Gm-Gg: AZFdTZdMXFGY8NDq23rJHh6W2i+y4fQg+q9Fw1fo8yGTsWoxrBB4t2pTisbaOUtI9kt
	dag98dn7iSz647Txt19nYJBKhed7dit/38H2T8qH8aJheqBFjX5zeJ1EBUBBxw/TGbi4wsTHNOZ
	pD4Gx9CUHPNLpTzPl/GjICDAuou0aMnWSVAeFXhxd8WBSS3K0bVoacldA7Sdcc7dd+txac1i4Fv
	/UPmBEydQ+ZuCKfjR8ZTEpsWRgGYKbnJOAqOR2FdW6KGZNIpsJKByscNFDrFZstNiKVyKlHTUPy
	UIyJBVHXdk4RFVcVoDuqwQoEV//nOfAj8+lOgvxeRwxxIGHAhMUqGelr2HClXQ5yPy52CgR3ywr
	30z1yOIAxbkwzlDD3hBKyAhv7yJ9I47eLcGQ=
X-Received: by 2002:a05:7022:1583:b0:1b4:fa58:9d3 with SMTP id
 a92af1059eb24-1b5568ac1e3mr44251585c88.24.1796307661494; Thu, 03 Dec 2026
 06:21:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <rc-b1-20261110-vc-184-61b6257957f3@gmail.com>
In-Reply-To: <rc-b1-20261110-vc-184-61b6257957f3@gmail.com>
From: Sergio Paracuellos <sergio.paracuellos@gmail.com>
Date: Thu, 3 Dec 2026 15:20:46 +0100
X-Gm-Features: Aa3M54oXn9uJ6kXFjuqw_5dvLn5wvoF_k-j1qOg3FxYRd7TctB7Jm7FJ-wSKZyo
Message-ID: <CAMhs-H_Yd4L9jyYvH+BJy5BDSPO8AQy6X5vFFaR50eqS_UxAkw@mail.gmail.com>
Subject: Re: [PATCH] PCI: mt7621: Release port reset controls on probe failure
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Rob Herring <robh@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Thanks for your patch.

On Thu, Dec 3, 2026 at 11:42=E2=80=AFAM Yige Jiang <yigejiang86@gmail.com> =
wrote:
>
> mt7621_pcie_parse_port() takes an exclusive reset control for each
> root port and adds the port to pcie->ports. If a later port then fails
> to parse, for instance because its PHY or reset GPIO returns
> -EPROBE_DEFER, mt7621_pcie_probe() returns without putting the reset
> controls of the ports already on the list. A failure of
> mt7621_pcie_register_host() returns without putting them as well.
>
> On the next probe attempt, of_reset_control_get_exclusive() for an
> earlier port finds its reset control still acquired, warns and returns
> -EBUSY. mt7621_pcie_parse_port() only treats -EPROBE_DEFER as fatal, so
> probe continues with an error pointer as that port's reset control, and
> the later assert and deassert calls warn and fail.
>
> Jump to remove_resets in both cases, as the mt7621_pcie_enable_ports()
> failure path already does.
>
> Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host controll=
er driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---
> Based on linux-next next-20261109 (630059a5a632).
> Compile-tested: arm64, GCC 14.2.0, W=3D1, CONFIG_PCIE_MT7621=3Dy, COMPILE=
_TEST=3Dy; baseline and patched pcie-mt7621.o, no new warnings.
> No hardware or runtime test was performed.
> Hit when a later root port's PHY or reset GPIO defers (or its DT node is =
malformed) after an earlier port took its reset, or when pci_host_probe() f=
ails.
>
> Independent of Sreeraj S Kurup's "PCI: mt7621: Fix reset control leak on =
PHY initialization failure" (now in linux-next as db7c929526a3), which cove=
rs the mt7621_pcie_init_ports() path; this patch applies on top of it (chec=
ked against next-20261111).
>
>  drivers/pci/controller/pcie-mt7621.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pci/controller/pcie-mt7621.c b/drivers/pci/controlle=
r/pcie-mt7621.c
> index 79f973f8a605..2e5f42cbefb0 100644
> --- a/drivers/pci/controller/pcie-mt7621.c
> +++ b/drivers/pci/controller/pcie-mt7621.c
> @@ -495,7 +495,7 @@ static int mt7621_pcie_probe(struct platform_device *=
pdev)
>         err =3D mt7621_pcie_parse_dt(pcie);
>         if (err) {
>                 dev_err(dev, "parsing DT failed\n");
> -               return err;
> +               goto remove_resets;
>         }

This is unlikely to happen. However even that, reset resources are
handled and removed internally on mt7621_pcie_parse_port() on this
path when reset is already got. Thus, this is not needed at all.

>
>         err =3D mt7621_pcie_init_ports(pcie);
> @@ -510,7 +510,11 @@ static int mt7621_pcie_probe(struct platform_device =
*pdev)
>                 goto remove_resets;
>         }
>
> -       return mt7621_pcie_register_host(bridge);
> +       err =3D mt7621_pcie_register_host(bridge);
> +       if (err)
> +               goto remove_resets;
> +
> +       return 0;

This is correct, though. This calls internally to pci_host_probe() and
if it fails we should properly remove resets.

Can you send v2 with only this change?

>
>  remove_resets:
>         list_for_each_entry(port, &pcie->ports, list)
>
> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47

Thanks,
   Sergio Paracuellos
