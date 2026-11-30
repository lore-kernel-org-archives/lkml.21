Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796070857;
	b=FxFE6VIDOG3nzaj9zosveFIljQc4zhsyWSsWE8XGSpGlTFLq3qnL2DoAa/Plipd9yJ7n
	 +PJNbrExmR/XXMlpb45FmVeuM21Ht8SCylD37kiq2ujMsmv7JN/0kkctzF//yJCs9/wfU
	 FnvIBS58G8Yo80FAqUWcGLEDQJCjzGPeGIcoCdRyr5P9/AZNtsr369P9yC0syl1oCtPl+
	 Hxs7zmbacTU6ZxO4dfc6JNjM0dAVaH9oDWsLfBSTWv3744m2mC82NwJovdGjGRoNhpmeo
	 yDl6h+XEVXgRy8IHlR5FTxukAW4aIBengRMISLXg3marQR4ErggEgpJY4dAFMoiq7lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Npdb+awPj/E7wopvo/A2y7wvWzGDpA479SeOyg+yUeU=;
	b=dg5BKt30glwaFtUEv0wluabXfLVXFQnCAKZwjgA1rDc1ndON6nSPfmBpoaTxznrVp/rt
	 1l0V5vyqizrsnssTrjWAZDXMHC6bOhWUj07keO0oiEdSbIM3d0sCr+35cnTLnsLSOeEPF
	 hdgNQFpkgkeu+jifmR4Ha7U/N9PCmZ3FClA55RUtlWwirrxKdPF8fYn3sGPrpYT6/WlAa
	 ogX4Lz/kdfv5vXAXBK23e0rS6YvpV4/vHLVUgbJPTGVatkjQCDxOLj4vojOyak3RtFCNk
	 d5Sy+7O95c538UPFXHK0pJnc49qN8EJd17g78cP+nTW3j3aHyNjL759Ega0t2XW50OQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VHqx4m9+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD3B606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBD3B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VHqx4m9+
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67da564d9f2so14150645d50.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:34:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796070856; cv=none;
        d=google.com; s=arc-20260327;
        b=rL+D4nkLLW3s4t9pqsXlvkqZpmuzAUk31A73eszXvkQC219NyL7grTw+advUSpDims
         XLTDOU+wctvNTAaSGlGFR98FHc0XbH/XGkE4021T6p9sx8OtiNqDguFqOjoJe/U72NpU
         uatNcpgsVMD73YU43BlsM5Ir2mqJkmyliMuLxTIV2KjKrYLgwCWf3ZRr0ckei0TUypAI
         y/lPJIIynP4fObWGjLy1rPMCpLFrHbZcaHdyKsyeKQcYlWqvvBH36C9vRlhqG/ivClpN
         WX/0FfKLseGJqrxXJtQ87hnqCTKZtwK5H1I7q8UtRHtfuFH4PaX82lCqo0D1zDzr6bXk
         e+5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Npdb+awPj/E7wopvo/A2y7wvWzGDpA479SeOyg+yUeU=;
        fh=ktHTXr9DVnmbCmP5UoGfCropt48h8N1MEUsXyqxuGRs=;
        b=qJwxh6adbzYcAbV0DuNHuq1QOvjNDpnXeUA8lOvuQlbQ+xuEpSxLIFRr5O5eYtJqtF
         szzKD5sQ2YgoVqCBtvenxnHdMEp27IZcAEoVRZPOVYNInNpbfxCdYDNE8eFjjdHVcKoB
         ntuQLVd0Y//cPXWgSMZSrqzKpAQFLQhIqLwdXqdKKitEB6YxDCbkLyTy+S7oBfFw122B
         OhXXZBc1Gu33LHUSlS4nXt8SCQvayntM7yFuAXSKf4lrHxPAAtyUmHC5Nd+GdrL8Qy96
         47aqTAQxxSDvIEHguHiRUgHP1KkNto5QQjoKGnPcEt2bfvpaz3JjYNqannVKz9ygR99h
         hU1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796070856; x=1796675656; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Npdb+awPj/E7wopvo/A2y7wvWzGDpA479SeOyg+yUeU=;
        b=VHqx4m9+mu63L/gNFhJ3XqykZ84rdjH9nJR8npwSz7MbnanxU553mtZYQl/xkXYFld
         kF5h/z3YAUtjQP9Q/H2vRU6c/Gb62vaXEzAv6F0U6GY8qxffYDxRY3py1Z2xhUYCAYsC
         eEwd7cTJkT7iYQUjX8SNSg5PjuvCwRtYxQNMp/NthqqpRcuPbaozr7vxYHWD7DbWqSis
         rigieELGRruzviJMuumPDkPcmMO7jqNUuqLFV74u9W/i73IBSQFKNZk3o6gvK38oje9/
         i0gHg8SFQMDZl6ri0yXPa5y+31TKzNir9IsaKppM2Ysky+ADuoWUAj9oFVgHpu2pgixx
         AZXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796070856; x=1796675656;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Npdb+awPj/E7wopvo/A2y7wvWzGDpA479SeOyg+yUeU=;
        b=Amsx62r4dnYfARTCepGtzHbg7OeiihqI1WoLTOJjNdbH4ekSdPlZ2W1S85AHt+BaEk
         z5q0OWgC1nBdnEM9KtbbABxQYa26Qhu57tZY2QZ22vsk7zkCJEXfx1s2bq+WVKX6W4uC
         TbDgbS+JRGamUfRyCQvhMtTBnwI7vDtwkmugM6feIrOBRHSWDny/w6N3nEqPSxzH1K4Z
         OCOqWbf5gO8npBea9Mkwd4twxB/rhOpxVGxExFgWCMHMfdvCOFkRUKOD/ALa2txa7O4r
         VjUySbFeux/t4O9MAtMWkSZCYfEXtcrkJpGJBkyw7HZjZ+cbTaxp7p7NxcS7QIoTSBTC
         d1OQ==
X-Forwarded-Encrypted: i=1; AL+hErGNaHZIKiQCKprYF53lzpbcVGOQvSla4xWTkOidnnGhylUEtoz55Ovu/C4wu58ZVsGDW5IyzCjjCOVJkhM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gXgWXsIcfRvpR5aMKPKaESgPeng6Y4bQSWowdkXF6kilLZ0BL
	gqXM/ZC/A0gtfm+oKr8PmsdnUCCmF0Nm0q8X7yFUyvjBzg/sao2eDrLOsCRHPC9rgeobx491TgQ
	lPEYrrcuQEkbTBKX3DhGNHAjKO3jxGvY=
X-Gm-Gg: AZFdTZcOU9Dm9qJcbGYrtgBwz1q5W7c9KtE3VatLrxwRoySST/MaoQ1NTMJVjktFZVz
	5qNLzjGQcK2lQGdyZV772UCVLIc9FWVhoAi23Jzje2aPh+bezDtverNmNsTcdriGvWM/GsgPDwI
	npxbcjQFartESoPZzU7zCD8xOUfEM/s/zToIZebkbwHdc5o6fmvPcUIm93G11xn/NGeIAwA2IvL
	t7LYPXTu6u2A6Ew1ZBcR6pjQc6WTCsMHTiN6XKtYNXUuQuewtgW8cKGkRx6QZH7BBCF/VS6CnYD
	u2VH3+oZrEoJ7eA1MUFRJd8xYaBM8THfFdiI2Bu8NqzF5vlq+Afx27asVklubE6O0RPw8hCaKKV
	q+ctCVnAJMtKsE+TOmflzIeyUuFug6fzDPAIKqgCgTZV9EbGr4H19fyGD8qeHMtkBJhU=
X-Received: by 2002:a05:690e:4511:20b0:671:26c4:3ac6 with SMTP id
 956f58d0204a3-67df43fbb7fmr10043610d50.37.1796070855473; Mon, 30 Nov 2026
 12:34:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127101915.1348807-1-a.s.protopopov@gmail.com> <20261130195911.GA249424@bhelgaas>
In-Reply-To: <20261130195911.GA249424@bhelgaas>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 30 Nov 2026 21:34:00 +0100
X-Gm-Features: Aa3M54oRN6C0kjcWE1hHFLcYho2QDWANRvgyKxHbUdUEY51_KpbVLyyjtURDuAY
Message-ID: <CAGn_itz0tqcGeSwLE_4QnH1WcgPwXACzjucSG774j9p+tpZ0mA@mail.gmail.com>
Subject: Re: [PATCH] PCI: j721e: Properly check the error of a syscon lookup
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Vignesh Raghavendra <vigneshr@ti.com>, Siddharth Vadapalli <s-vadapalli@ti.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Rob Herring <robh@kernel.org>, Aksh Garg <a-garg7@ti.com>, linux-pci@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Simon Glass <sjg@chromium.org>, 
	Ye Zhang <ye.zhang@rock-chips.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 8:59=E2=80=AFPM Bjorn Helgaas <helgaas@kernel.org> =
wrote:
>
> [+cc Simon, Ye for possible similar problems in pinctrl-rockchip.c]
>
> On Fri, Nov 27, 2026 at 10:19:13AM +0000, Anton Protopopov wrote:
> > The syscon_regmap_lookup_by_phandle_optional() function returns NULL
> > only when the property is missing (-ENODEV). On other errors it returns
> > an error pointer. The j721e_pcie_ctrl_init() function checks only for
> > NULL and passes an error pointer to j721e_enable_acspcie_refclk(),
> > which uses it as a regmap. Propagate the error instead.
>
> "Properly" in the subject is a noise word that takes up space without
> adding much value.

Yes, thanks, not needed.

> IIUC this avoids issues like a kernel oops when using an error pointer
> (-EINVAL, etc) as a regmap pointer.

I will add this to the commit description.

> There are only five callers of syscon_regmap_lookup_by_phandle_optional()
> in the tree.  wpcm_fiu_probe() looks right

Actually, I think it also stores an error and later dereferences it in
similar way. Probably should be something like

fiu->shm_regmap =3D
syscon_regmap_lookup_by_phandle_optional(dev->of_node, "nuvoton,shm");
+          if (IS_ERR(fiu->shm_regmap))
+                  return dev_err_probe(dev, PTR_ERR(fiu->shm_regmap),
+                                       "Failed to look up the SHM syscon\n=
");

> and you're fixing this one.
>
> The other three are in drivers/pinctrl/pinctrl-rockchip.c, which looks
> kind of suspicious, or at least too complicated to verify at a glance.

Yes, 2 of 3 look buggy. Should I send fixes for all of them?

> These were added by:
>
>   63113d4fce6c ("pinctrl: rockchip: Add RV1106 pinctrl support")
>   dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
>
> > Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-a=
cspcie-proxy-ctrl" exists")
> > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > ---
> >
> > (Accidentally bumped into this while working on BPF stuff.)
> >
> >  drivers/pci/controller/cadence/pci-j721e.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/c=
ontroller/cadence/pci-j721e.c
> > index 822602836b12..fdae51e368e0 100644
> > --- a/drivers/pci/controller/cadence/pci-j721e.c
> > +++ b/drivers/pci/controller/cadence/pci-j721e.c
> > @@ -334,6 +334,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *=
pcie)
> >                                               "ti,syscon-acspcie-proxy-=
ctrl");
> >       if (!syscon)
> >               return 0;
> > +     if (IS_ERR(syscon))
> > +             return PTR_ERR(syscon);
> >
> >       return j721e_enable_acspcie_refclk(pcie, syscon);
> >  }
