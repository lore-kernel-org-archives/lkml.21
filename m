Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309579;
	b=pB4g09Xp7BJRNsr+OKT7nAZPebIPxKLAZNwq3GzA5JWZjr6Vdia7DnGvAdBSjrS4NQhj
	 MU1G8gR7hIT7PoPnBgodrkZdcaLtHlXA1fpPXGImpV0pjeAnnHmiYP574za/UEFuA1Ba4
	 UTcWYeGNdxHIbWr75oCsacwSut1BR8wwG0JZHFfytQXm0DMiJtF1bZd5FXOWqlykhuHZe
	 bzQxyY4o8Px7UDE08gn5U3qOdIhc+JPJ6gfNPDANQ4WoFbrgKickBhsgvbp3+hAmnHG3s
	 Q8Iw2vaB3APTccY94YU0NVOu9f7vkkY4u5yEjWKEUH0f5NgZKRz/KkTHv24RHY4NZRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=37L16kTNskixuVmKv9R4wjjzerSn24cmIG6Owcpsc8E=;
	b=F0G4y6MmQ9hYuwzyC2mzNBHKve6D2o0WDVmXJjAiSrZ66a0nkZPnkGTdqBirsxp8h+M8
	 JIqtdfXzwAclUyWfXirmfdnO/uWy2npls5Suxr+LyzHKOyZdh+s1LVqbK+Cw8w2iET8Po
	 VWqW40X/6sQpCiL7F9UMTvH1ouCUayp0L+0OlL3eEA4YPm9GFWTRGbz1AAPT+6zd3vmI+
	 ehJC0Yef5AsBKmgZpR4MZlnOFesPOMEOImiHu/l810aTuPBxuUgkhnZORg65O6nHnR8Ie
	 3uClX2B74BRBrZVYpNm7L0WC5oym+aTPHs/7caHbld0EgGONXWYewOMoxUd1FE1m4eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ol8oNS5r;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64191606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64191606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ol8oNS5r
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8a070781f63so6925486b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309579; x=1796914379; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=37L16kTNskixuVmKv9R4wjjzerSn24cmIG6Owcpsc8E=;
        b=Ol8oNS5rFpOKJJnfj7MVgfeDlqpARw3UN1peObXrmgkhU4S+53R7q53i7DvnlXueYh
         mWm1PZ+Rh0ziBpJcigwlSbB/sbHYVSJeqHuUZcTrKDSqXJsbJGTdo/IC59zRPPbgX9yF
         uvvhYA2lwASambf7RSZFpZVZBi6gd1quam3AeAiyLAOrQLtnMJD6uz7WZ9UGhDVigLoB
         GPsc+vGk0oRxXSDqoXhQSigbsMjyzFNMpyO81Vz0Vgiygha7Q1A7POeGD1WKhcZEFvfF
         yaQCcDeoiumS9DceoKSSm9a6i6rZu/uxmNaTePlX/DDIFn3cKTCj0+Usb3vsaWLAu+1z
         esJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309579; x=1796914379;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=37L16kTNskixuVmKv9R4wjjzerSn24cmIG6Owcpsc8E=;
        b=iA9Gd/7Pf8eT17AbKcatrM3j6yudGlzf3dLzbF1QFNZfwl11bY/SxsTm53oGQ0t/0U
         sfIOovEC7uY6Hik3DfzmbmC7rqN7VulyaSWCyinBummNhDKqZWGXdJxzc7d4/ndTAFot
         R9RVi3J5pW5Lo3TsESDsS8x9E1gohpxSWFJkA186AtyL+MgHFacrIaDkLNRVkCHF8o4X
         kT6NJRYDNEHHMbIps+8SoW4QJrxg5iuOq9KaATGy0KwTruVt0dNgnIEFNyy1Chb6Ox7b
         4W5TtBSlchZm9PP1Ozdx30ahDqqsMRG7kY+WtsU6yRkRo0fk/T3XdXZqgQqk4N2AXeUR
         R/xg==
X-Forwarded-Encrypted: i=1; AL+hErExUwUXEoNDIkk0CSDokXk4r+iYsH9/RhUxTAw0Qr1oADcSGLq9+lCW4cze1U7kftacor+tAexxJdD7TAc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+V0n7b5cTJKUoodyHEUzi6mi504g1M4T2QwtPASEJ3Ef92x5RS
	X4mrtgmXwLrTrUs9ZMr8CjyynLXWMy5vsMexAP6PmIFasgjANPqjSaU=
X-Gm-Gg: AZFdTZd8B0O0grMQ3tZE5ZLd2q8HkMOwXYz+N0hztZA2LbkhOG4I5c/7rQ58QwWcJnh
	7BTBEncsaHK75J7cUCRTlCe3nfgUrRizlwW+RtYIaQ0itxajNp513wFuq2wwbHtCHZot9I4W+cc
	9vd7Xkn/oJjWA3d4/wVgJxwz+m+P+AX5oQD8J9Wpcj8NDZX9i6b2xQFcDpgLSKY0vsQ1dxs/eYf
	9BTiJ8NPWj0pvXJ4wy6aAgQgvrdem5J9jKU2GYz924urK58pcNn9t5DHYy17ZineWvHqQd3d568
	GxAdHxWvSCZRLzwukX2RaxZS2xC6/gdkaqYM6l5Vcfl+GkW6gF+xRkIX6gAvdgpb/7K+QOqlecJ
	xycY/qrVZe8kW3h/L2d/2eZFmBsdFCiHZ+Olh2Srh6Yafmh1R6eAQxz+0zakmgnjQEvWb1EPZfl
	NaFkw2ku730AES2rB2LGYQehHgi5Cw+mtcd+Wab4tsfgFVzzamAdBRrjXISJjAkkdo4fCjLeBWx
	6XKakaUwiRkZchXn/7BIr4fEtqeutmMIXC/lllNEZnF0gKiV9690eiOJqoYOJOe2VWXxLWw7fL5
	Obii/f0doBweW4GLgMamNoeibqNijc8I7ZzOxJCqP49k4MGlSeOyx82lpqHp
X-Received: by 2002:a05:6a00:420b:b0:8dc:d264:1841 with SMTP id d2e1a72fcca58-8dcd2641a31mr2413515b3a.28.1796309578100;
        Thu, 03 Dec 2026 06:52:58 -0800 (PST)
Received: from smtpclient.apple ([2406:3003:2002:639c:98c9:2a07:bd34:e694])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4af1fsm24207908b3a.28.2026.12.03.06.52.54
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:52:57 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH] PCI: mt7621: Release port reset controls on probe failure
From: Yige Jiang <yigejiang86@gmail.com>
In-Reply-To: <CAMhs-H_Yd4L9jyYvH+BJy5BDSPO8AQy6X5vFFaR50eqS_UxAkw@mail.gmail.com>
Date: Thu, 3 Dec 2026 22:52:42 +0800
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
 =?utf-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Rob Herring <robh@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 linux-pci@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <5B25E65D-F789-4ECD-A491-E87E6A2DA2E4@gmail.com>
References: <rc-b1-20261110-vc-184-61b6257957f3@gmail.com>
 <CAMhs-H_Yd4L9jyYvH+BJy5BDSPO8AQy6X5vFFaR50eqS_UxAkw@mail.gmail.com>
To: Sergio Paracuellos <sergio.paracuellos@gmail.com>
X-Mailer: Apple Mail (2.3864.600.51.1.1)

Thank you for pointing this out and V2 has been sent.=20

Best,
Yige

> On Dec 3, 2026, at 10:20=E2=80=AFPM, Sergio Paracuellos =
<sergio.paracuellos@gmail.com> wrote:
>=20
> Hi,
>=20
> Thanks for your patch.
>=20
> On Thu, Dec 3, 2026 at 11:42=E2=80=AFAM Yige Jiang =
<yigejiang86@gmail.com> wrote:
>>=20
>> mt7621_pcie_parse_port() takes an exclusive reset control for each
>> root port and adds the port to pcie->ports. If a later port then =
fails
>> to parse, for instance because its PHY or reset GPIO returns
>> -EPROBE_DEFER, mt7621_pcie_probe() returns without putting the reset
>> controls of the ports already on the list. A failure of
>> mt7621_pcie_register_host() returns without putting them as well.
>>=20
>> On the next probe attempt, of_reset_control_get_exclusive() for an
>> earlier port finds its reset control still acquired, warns and =
returns
>> -EBUSY. mt7621_pcie_parse_port() only treats -EPROBE_DEFER as fatal, =
so
>> probe continues with an error pointer as that port's reset control, =
and
>> the later assert and deassert calls warn and fail.
>>=20
>> Jump to remove_resets in both cases, as the =
mt7621_pcie_enable_ports()
>> failure path already does.
>>=20
>> Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host =
controller driver")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
>> ---
>> Based on linux-next next-20261109 (630059a5a632).
>> Compile-tested: arm64, GCC 14.2.0, W=3D1, CONFIG_PCIE_MT7621=3Dy, =
COMPILE_TEST=3Dy; baseline and patched pcie-mt7621.o, no new warnings.
>> No hardware or runtime test was performed.
>> Hit when a later root port's PHY or reset GPIO defers (or its DT node =
is malformed) after an earlier port took its reset, or when =
pci_host_probe() fails.
>>=20
>> Independent of Sreeraj S Kurup's "PCI: mt7621: Fix reset control leak =
on PHY initialization failure" (now in linux-next as db7c929526a3), =
which covers the mt7621_pcie_init_ports() path; this patch applies on =
top of it (checked against next-20261111).
>>=20
>> drivers/pci/controller/pcie-mt7621.c | 8 ++++++--
>> 1 file changed, 6 insertions(+), 2 deletions(-)
>>=20
>> diff --git a/drivers/pci/controller/pcie-mt7621.c =
b/drivers/pci/controller/pcie-mt7621.c
>> index 79f973f8a605..2e5f42cbefb0 100644
>> --- a/drivers/pci/controller/pcie-mt7621.c
>> +++ b/drivers/pci/controller/pcie-mt7621.c
>> @@ -495,7 +495,7 @@ static int mt7621_pcie_probe(struct =
platform_device *pdev)
>>        err =3D mt7621_pcie_parse_dt(pcie);
>>        if (err) {
>>                dev_err(dev, "parsing DT failed\n");
>> -               return err;
>> +               goto remove_resets;
>>        }
>=20
> This is unlikely to happen. However even that, reset resources are
> handled and removed internally on mt7621_pcie_parse_port() on this
> path when reset is already got. Thus, this is not needed at all.
>=20
>>=20
>>        err =3D mt7621_pcie_init_ports(pcie);
>> @@ -510,7 +510,11 @@ static int mt7621_pcie_probe(struct =
platform_device *pdev)
>>                goto remove_resets;
>>        }
>>=20
>> -       return mt7621_pcie_register_host(bridge);
>> +       err =3D mt7621_pcie_register_host(bridge);
>> +       if (err)
>> +               goto remove_resets;
>> +
>> +       return 0;
>=20
> This is correct, though. This calls internally to pci_host_probe() and
> if it fails we should properly remove resets.
>=20
> Can you send v2 with only this change?
>=20
>>=20
>> remove_resets:
>>        list_for_each_entry(port, &pcie->ports, list)
>>=20
>> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
>=20
> Thanks,
>   Sergio Paracuellos


