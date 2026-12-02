Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796184597;
	b=3J5y1GJk+yekVfrORmiEgZHVFTy6RNAP36xhCnmyfaTZPcb2z8Qzr107x30imnFm7Vn/
	 4LF/p5ph6q5ePT8X2woKL3QY0R/PMULDxcwIpHeY3pEV7fopyYNPH/pXLJTXlph0FTNcl
	 vvWKWcAZ5eaawEj8rs3VgIlIUGdArFWKAWUkY04t3t8PC94ppWuwDEuQbpFF5I7AUHGLk
	 /gSHAFBItXwhyvn61uyKjq22VnTyI3W5I15pRmzEjWyePtSQxMMJSNVKxOMMMQKVdsJ3p
	 R5SfdrJNt+XAVhxfRUAfFmYzsAx8IoIXjCkByHAayAhjel5mw+PMDg/gsklvPgcGkyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8ywf6CI7ALoBIes06iVQVLnHmTv0ytjfPqOmPedOv/c=;
	b=oUuIMW7u/gxoXOobzyhymx9rYE0qzcxNjilnd5xIdqiGgdLzmcWjbF9GpwOraLkttZ2l
	 uxko1clwYEDf8SMSAtd74GLP08+EjZinBaMig0YCY5Jq+QkVeQCMzvXvJNdkaxJqwgcfk
	 0eVFN54VkspDSUPq/TrnNmeQP1UHl537dh+dDsP0xo6eVvHNv8+RWlAWrR6QeKBQBwoxJ
	 AvfSTMjaHM0gCZLatIjLPs4maHKubAytf2HIdWBoqkwyVyDmdJefy4nkPiyKPivwmJG9W
	 DdV4LBFleabyZ4EchLlB7e7m+NNXGONKSxF46eJThLXGGL6Poe5qTtcl4kWsLCx6GSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kV4wDwdn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB57606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB57606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kV4wDwdn
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5198302d38so1301623766b.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:09:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796184596; cv=none;
        d=google.com; s=arc-20260327;
        b=mXkR1u/Hv4t7oV79vg1WLay4s/Fc4kQn0zG7rrNdpCFnqbMJURd8uu/AR2/C1fVUTO
         HHWr2GJfbEXtLdO4U0sMaJFEA+NrCXs/ulo2jFV6QXsNwrGmE2owOzLOicMOepIA64ed
         ebh6GpJ+lxqXnR/Zoezbx51LlB37ts89RH7LraLByQqx2xBYQq2AhwZwLu3MQYaFZlnj
         kc07lzwpAv/bQ4njFkUpYlIMPbo9QL1X4H2XgHqQMPs01cqLXMkQ1kjiMCS3fWHgfqVj
         /RnLqD17ScQyt32KAi0EzwTPboqHrp3JEdpASnMGRhzffxYQRcq9XC1Qy7/FVZbT5Rhn
         AQiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8ywf6CI7ALoBIes06iVQVLnHmTv0ytjfPqOmPedOv/c=;
        fh=HRXS2AQB0OGd4utHdqwiUXloxgMptDK4phNPPKZCe3k=;
        b=KWj3h5aBNkI0GZJqUAZyREpjSEbSOQq8WdQYPiev+23FDtKxcofoxVbifsAubEwkcF
         RW7sZQI0TI3Hl3TDLgD24cKNzYiykTSXKCsCawmAK+1Ud+u8ffna8EU79JpDUU1W7Oqg
         31UDe9Grhmez3lPaeI3x6dkrN1ck3CZ6eV+kqFH1WZnafmpsxrD1AN6XkONFXmQUj3f5
         lIOkt9rp/S08gKQNIF9BQRai0ImwphEgQLA/F5ItqvDSdoYtslLUAWef17UnJ9bVekPP
         VZFShqQgM3pksVewHE+DD38OMl9dai65LrNx5XX1JYhiPgKYvrU8/Xn8Va0j6PnkioTL
         GF7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184596; x=1796789396; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8ywf6CI7ALoBIes06iVQVLnHmTv0ytjfPqOmPedOv/c=;
        b=kV4wDwdnz4UizVBSe/vaoMIwFYQNQgcsDNk5qHFcUDuIQonTO7mfdctBlAEvXibk7a
         EBAVH3/NxkM+usYYNToNZuFH/yNtbzkst3EirukOnYz56vGRg+vFrWB6k2Wsmvr1aa/q
         w3NzRvG6cNf90qHQyoK6ET8OKqONN1kzc/fdoNH68/ozUTfaG4kRknGoKq+hGzur0ODF
         b8BCKMm6XJVL+xmK0p8S42Uuiw85INm3WlH/MxstCmaRWtANkBiyO0sRTbprx0p5cFqi
         Jy4ModjnWQo298iCCVFljb0hiv3oSHJy5J1JLHvHxcNZDhua/l2lqEhpkZhpZnlFlrPZ
         EuKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184596; x=1796789396;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ywf6CI7ALoBIes06iVQVLnHmTv0ytjfPqOmPedOv/c=;
        b=PlJ6Kitd6glPU/nyarH8oMHPUzWKgY6Tsg6qebmK5ZKYC2wW6bwEHPyXKNnZnWuOLW
         ebRzsdEWpNPrywSXdl4OPvUCV1/HR4/0d4iI8V1jOLymdE3xUBLEk+Pk83CBFsYrzoGB
         sn0i826HPuubnmbeDJ4BVMTVmy7UJhlLrNSgLoMwX8flK2wfhfwOgj3ZvJTbbqWw7ESa
         bZMIBr+Ei1wL2vQJSUgEaRXewzIZp2DNaSBZ3yQabKclKNpQRIyJw+7PIGPvYn+KJ4b9
         S5qC07dpaLDtydxeXjAJjo8mZbSSC+zHf3hJjlQq+4srYHuEhm6F88pZhS9V+2LGxj3m
         QlzQ==
X-Gm-Message-State: APuU4Z9dZq0CRebWpX/zDTT1ROUamo3eQW7c0DD2C8Un8nN2JHQryq/B
	nD3tb0xrukkV9YTmuBXOG8YFHnV0OJzPNIENoUsuYdylBaKBkqStiirxASEjMqjoVrHSqfVu3t7
	2Siec83DI1CfzLkkMvyQoJT50ZC1RFWEHyw==
X-Gm-Gg: AZFdTZfiVgNx4l7iOrZVixMCqrhNShDl2qZ6cmhwVvFhi4eiTsdg8tO3UFfgDFgM6x9
	faTQRk1XwdUv1jOJfrRAyleP4fjGoqyeAFjVY86d6n1jnR7VFO0y7I0G2vD+kjrHrEB+1Rzvcha
	YimQ3CHj8D4XLwtKLUbqZwkIosCSq7JuRxHmxZ4rpSQG7n+vMOMp8yLgtt1bCkfTDcz00QXmvHs
	nw5r5IuZbY54WAAAPQX6IbdgALqFF9emKwe9RfkYjPSyiCWVb0fHWyTI+GUMeWxMskkxMHtYy8A
	B6YqBsdM7XTyjkUfFNvwrL7k8QjjNC/rNhTNbpV+5nhzlpDPdoo+pT0oBaEZ+UyN/glQNGgex1V
	Mo0eR7zIlFL4iwBR4PXDNJW1nz0oCtcgYtRoacQWmUrnRWSzVAoqY/hp7aOT8NeL384iB3Ufkv8
	vbQ+amlRWEXYzp0GJFrxLddnIABRuY26tyT0EiKspBk+1E9dWfmQQ7y/xbMr/gcvn8rpGSmkmlA
	It7GLDSZTRN1AR/OYLgrMejbJ6sHdOQlttzhdmDGJOB/HxRzw==
X-Received: by 2002:a05:6402:370d:b0:6ba:58be:8f09 with SMTP id
 4fb4d7f45d1cf-6ba58be922cmr24609198a12.40.1796184595501; Tue, 01 Dec 2026
 20:09:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129215551.20747-1-rosenp@gmail.com> <b5ecfda4-4cf1-43c0-9e90-81a1fa8c9906@kernel.org>
In-Reply-To: <b5ecfda4-4cf1-43c0-9e90-81a1fa8c9906@kernel.org>
From: Rosen Penev <rosenp@gmail.com>
Date: Tue, 1 Dec 2026 20:09:43 -0800
X-Gm-Features: Aa3M54pnM47t_iON0LtU_Hjn0Vdyxg9CjulFqI7KBc0JgRdbNKap4BOcxp3jrzg
Message-ID: <CAKxU2N9N7O782LnKFc7qB1XUc0UK96AiwcFVwGm6WMb1r0XF2w@mail.gmail.com>
Subject: Re: [PATCH v2] nvmem: brcm_nvram: don't cut NVRAM data shorter than
 its header length
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-kernel@vger.kernel.org, egc112@msn.com, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 5:55=E2=80=AFAM Srinivas Kandagatla <srini@kernel.or=
g> wrote:
>
>
>
> On 11/29/26 9:55 PM, Rosen Penev wrote:
> > brcm_nvram_copy_data() sizes the data by stripping trailing bytes that
> > equal the last byte of the region. NVRAM content itself ends with NUL
> > bytes, so when the region is padded with 0x00 instead of erased 0xff,
> > the loop also strips the end of the content. Since
> > commit a67e2c323a47 ("nvmem: brcm_nvram: fix out-of-bounds access on ma=
lformed flash data")
> > the header length is checked against that size, and such NVRAM is now
> > rejected. On an ASUS RT-N16, whose CFE pads NVRAM with zeros:
> >
> >   brcm_nvram 1dff8000.nvram: NVRAM length (2600) exceeds data size (259=
6)
> >
> > Extend the data to the length in the header when that fits in the
> > mapped region. The buffer still covers every byte the parser reads,
> > so the out-of-bounds protection is kept.
> >
> > Fixes: a67e2c323a47 ("nvmem: brcm_nvram: fix out-of-bounds access on ma=
lformed flash data")
>
> CC Stable missing.
Is that seriously it? The bots will backport it anyway.
>
>
> > Signed-off-by: Rosen Penev <rosenp@gmail.com>
> > ---
> >  v2: remove Assisted-By tag
> >  drivers/nvmem/brcm_nvram.c | 12 ++++++++++++
> >  1 file changed, 12 insertions(+)
> >
> > diff --git a/drivers/nvmem/brcm_nvram.c b/drivers/nvmem/brcm_nvram.c
> > index 1935fe64e7ae..e0ed18890f83 100644
> > --- a/drivers/nvmem/brcm_nvram.c
> > +++ b/drivers/nvmem/brcm_nvram.c
> > @@ -66,8 +66,10 @@ static int brcm_nvram_read(void *context, unsigned i=
nt offset, void *val,
> >
> >  static int brcm_nvram_copy_data(struct brcm_nvram *priv, struct platfo=
rm_device *pdev)
> >  {
> > +     struct brcm_nvram_header header;
> >       struct resource *res;
> >       void __iomem *base;
> > +     size_t len;
> >
> >       base =3D devm_platform_get_and_ioremap_resource(pdev, 0, &res);
> >       if (IS_ERR(base))
> > @@ -89,6 +91,16 @@ static int brcm_nvram_copy_data(struct brcm_nvram *p=
riv, struct platform_device
> >               return -EINVAL;
> >       }
> >
> > +     /*
> > +      * NVRAM content ends with NUL bytes, so when the padding is 0x00=
 (as
> > +      * written by CFE) the loop above also strips the end of the cont=
ent.
> > +      * Don't cut the data shorter than the length in its header.
> > +      */
> > +     memcpy_fromio(&header, base, sizeof(header));
> > +     len =3D le32_to_cpu(header.len);
> > +     if (len > priv->data_len && len <=3D priv->nvmem_size)
> > +             priv->data_len =3D len;
> > +
> >       priv->data =3D devm_kzalloc(priv->dev, priv->data_len, GFP_KERNEL=
);
> >       if (!priv->data)
> >               return -ENOMEM;
>
