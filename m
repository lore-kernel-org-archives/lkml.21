Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796859999;
	b=y69Ev2Z1gjfFWWUrWckSUY0F04rnJjJG/apWUAXkUOE9GBzJGAxcZZ00VhyuZOJlKgJV
	 IIt+G38/+qb4T3CCorRVlF2+bEkXqWVV4ZhSFilaW4VbPShXnAa99A5wq8XtdoBZY6s21
	 71qPpvm4npKeU5Nym0NM7Q5/Du8dbtDq1j2dcV0hasEGsl2OLhAqlwcVaPY8EsmCpqk8E
	 1OQOolFpgRuMhN36fbl/em6Q1WrvSGqktvHO0qLbz590QXkGJ2nTI5lJQ+FG+nRDVS5R3
	 92M+k+0QqyHRvw02xaouLQsTeYt6CeEQS+r1FzVzzCJEknr95ntXLcORERKVsqOJcJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=h47qBD5DSKvdwF5QxitK25Pwr0kjDwgdUfGkRBgzSg4=;
	b=VV1MuyyyhsQU9lj2OaVCL4qIW5sapqeiQfWPyjItE0JDJCatIBIi0vkZ6U8UELQp06Df
	 H3LsHYX4JzGAxTiMBPLOfPiEhHboc74zPOVx1HIC2FiDKFdUXuTFOHfICHid7uAqrDKlu
	 XDP3h4/iKKmklQE9RzjgLu9f4vPIaQITLZPgpdb2ZFllLbsdLgGVpaiDK+aQIzbUzze/q
	 E5K4USHpdxtm1qc1T2PKVJXT6qW9m2hRUNAXK+qlC1yAHVFulWD8SIbIGj38TQXi0Fnb/
	 eDHVz0FKR2++KWGZ0Q57XLEp7PeyHsNHGSB//xjw/PpHPYzCPcKlJGX+PUMi6q8h/rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="J/g9pvx2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EEE606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1EEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J/g9pvx2
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so249829466b.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:46:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796859997; cv=none;
        d=google.com; s=arc-20260327;
        b=Ey0UKwIzP4ROd2gP38y+9xU/vMhPfW8t/IiW274Cg0fwreh5t8+0Fe0nnyKMdhzenj
         1PXRbXT/bR4tbkTF7s+UkSuXirdBPp7x0Z8OBw68oOcpHP9cTAu3Am4DHa4M5Qcu2YF7
         pfsFSm0i9PqwUtdrVwamuTNutM6aAFrPZqTSjw0TPKUW8eQKD0QpL065zHLQwoMkcpPZ
         ERai+9aqiTrce6K//inogEgbAnOB4f1xozJPKgBtD5cgIOO5zt2igk/QOTgC510a9n+r
         Pvc2q/MWsEfTEKvjMcdYbgfvk3Ru5JP0ylK54Qz/TlVATUMFst7RCbmuKLTiwpPmg/EX
         i9Mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=h47qBD5DSKvdwF5QxitK25Pwr0kjDwgdUfGkRBgzSg4=;
        fh=BavYZs0cCwlWAO+o+t8htpC4pbJPYyCTAVfbaS0Zwd0=;
        b=MnUstOOyEFr99lZC62mygnl2p2K0/L9WYdumLyt72bYPk95rCT1+j22hSgbf0fuAUh
         h51nOcQaHJ7Xx9X/b5iJW3Gv90Q8Guzgsin/PAtP7Mlk3INPIswOUmuaSTZHpU3BdaqV
         T3OvLbqQ+vfKw2hXJMoUR3Z7Wuv/0tBel/LHHW6E/kF6uFtmE25ldiFMf4PQLNKtj0lE
         qZhow99Tjo4gmDOrTuE1CUC+3aU2kFcUR91Wby4llbQN2q+YTXyuT6aYfyp8KF3nY+xt
         jWOZsYaeW04mLdZX8n5Wx1jKcxhAuoULbhN5NsiQWOauadpmgdaWdtNLmsb0Kv5L0SW3
         6ugw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796859997; x=1797464797; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h47qBD5DSKvdwF5QxitK25Pwr0kjDwgdUfGkRBgzSg4=;
        b=J/g9pvx2ECM8GfDslYodHbcxpgo40C8XRHbnQ1nPyToNwIZ+woP5curlm2DLN3ai4b
         VfljO4BQWlo0XJEX5zBouO+zivPabq7EWMu8JqGLRyaqDqTYn9cXzpKrcwpGnGbG2PwH
         ea+iCrTDF4feSiquqDEZ8nGlDdV3YrZMiKfjWW/zsz9/MuV/SQJC4HOonOas9eJg+WRy
         Jd5LZx/Kq59E9UM0jN31KbnvvJht1158Tb3nsXMxWQ2GEmIdUZxWRrkF3d18Lvv3RWiU
         7gC4bRw1g0vbfid2VnBd9m2pBlYqywa3Kja+jfCufEKGXdSgOY0NEa0HH79jk6EvKw3O
         h+6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796859997; x=1797464797;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h47qBD5DSKvdwF5QxitK25Pwr0kjDwgdUfGkRBgzSg4=;
        b=0NuHK8BYUQEggRqiQjWXbvtKjLT/PPv4svFetZCYVPvC7HLSKeaJhkZ+mw+EBVw+2O
         eoTKbZIcPmBys1wAGzDI6ePnmUjHiRUDKHCs2Y60VRUCGuATbdd6QX4O4ZqU+VrdC8+h
         JVRfXKs6vHvBfxxC+oYL6370dn++DPK9GlApA+jF3g4qj3UtxcT55r/2mMdNKsn1pgmj
         rdEwPSQY3+kJcVBGQfoJXbUGnng1FRT3dtfZHDOcO0OLnE49dFQJ+Qavth/ehHQvucyb
         ZCuMtqOynoV8noUvlgN84dh33xrHvSTCx6wJB8yBMqtUrAO2/6wZj0T+oiOgGcD4YeBf
         uw/Q==
X-Forwarded-Encrypted: i=1; AL+hErG0sDHukplOLMTMMrud5E3OOQMqVq/P53F/2oEIL6UEEhmV3+3RTbncLNkO1//ZsNrcMBRNmk2z0e4a7BQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcUEdkU9U4MhqS5dFX+YEBkU5lBPRdvsW/jLuZaKSljMG9otBT
	M4RG23jGCerb8eSLJ3l4qKDWxJCFaGY+VYFQzGGvRh+8GdSwehPWFttoZxlpjkOGfY9D2GRPTbh
	COPBMYZHv3hcgjwK+d2GtKZRJuB96s+fxVKndjHNB
X-Gm-Gg: AZFdTZfOMQqbI6ELykRnXUjz3w5gNkiUs9CWs0NYOsHF6OQZ2JvyN2x2Y6z3K8SClNe
	/wr+9B4z/hf82HUJf71KKTr0TKlNwLqx2tmmu0Hy+i8m/mInaN78QPPSMPY42X3bf0ZZB2+U2sl
	KKacTfMwX0Gquuo/1FnvfR2znnd3Qu5xp1rTg4FTl6GY5BzySv1YvRah/1zmJAA7S3wV4dFZLZc
	NIlXvbNOm02r0WdFe6ew2DKuSNPSXj0dp+Lb58U6lJVQPnP86pF4k9Cl1GYYf0lwMKbX1td2QPz
	BrdPPWctcJ6izPLTYJy4Mk/53ALlafHckfnA0FAtxmmmqGyGm2EetjeJUQg//YcTaTe3iZblCsR
	u+vswXQih5o0nh/Hfqgfw49iZz0OsxdCqcrRJZpxQhxzZ+IFE4g0Y5/khB2buvOiiKlwFrwADlK
	5+uz6RD4YLyRIn
X-Received: by 2002:a17:907:9615:b0:c55:88c3:bf86 with SMTP id
 a640c23a62f3a-c5595992b61mr321374666b.5.1796859997088; Wed, 09 Dec 2026
 15:46:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axgglpA1eMFONd3T@sirena.org.uk>
In-Reply-To: <axgglpA1eMFONd3T@sirena.org.uk>
From: David Matlack <dmatlack@google.com>
Date: Wed, 9 Dec 2026 15:46:08 -0800
X-Gm-Features: Aa3M54r9JwyndJFEksGpG2KyAjIk96CL7xprxnaStD3jA2FTtLhouWthXxJVeFo
Message-ID: <CALzav=e=uyZ_2n17VvvnPzKoMA1ShyTDMGX2rOUj0E-+LbAk2A@mail.gmail.com>
Subject: Re: linux-next: manual merge of the liveupdate tree with the pci tree
To: Mark Brown <broonie@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	=?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 7:22=E2=80=AFAM Mark Brown <broonie@kernel.org> wrot=
e:
>
> Hi all,
>
> Today's linux-next merge of the liveupdate tree got a conflict in:
>
>   drivers/pci/probe.c
>
> between commit:
>
>   a9bc2749955f8 ("PCI: Free device name when pci_setup_device() fails")
>
> from the pci tree and commit:
>
>   829409039d8fb ("PCI: liveupdate: Track incoming preserved PCI devices")
>
> from the liveupdate tree.
>
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.
>
> diff --cc drivers/pci/probe.c
> index adf29201acb9e,222ad696a1581..0000000000000
> --- a/drivers/pci/probe.c
> +++ b/drivers/pci/probe.c
> @@@ -2215,11 -2212,6 +2221,12 @@@ int pci_setup_device(struct pci_dev *de
>
>         /* We found a fine healthy device, go go go... */
>         return 0;
>  +
>  +free_name:
>  +      kfree_const(dev->dev.kobj.name);
> ++      pci_liveupdate_cleanup_device(dev);
>  +      pci_release_of_node(dev);
>  +      return err;
>   }
>
>   static void pci_configure_mps(struct pci_dev *dev)

Thanks Mark, this looks right to me.

Bjorn (PCI) and Pasha, Mike, Pratyush (Live Update): How do you want
to handle this for 7.5?
