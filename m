Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797820549;
	b=lj8YAoxRIMQzp4GbMZrLlHBlmIrO7lEPmys6t0OEaMepNwT7wftcaCGv2WF2dUQ5oV4C
	 fLj4LnJmPuoXYQBrL9FibaeNL/eI94zZZfGrLMYKsTAjJaDf/5TshuaRkYV3migE1ECWA
	 woX8kx/CbjBKavJQQlIfe4RIItHm+3WWliREA86POYN33q+nx4dJN1Cd7JPJ9fGt2CJP2
	 8VmQG7T5dA/TgQazKajg/Smcz7sBhsjr7yBih8QWaiDVdZ0v6ebHj/qgdLbbzaST3BRKk
	 F0wi9nU20fFSeq0Ux9ExZXEnK8HCTPFZfMOg1dGssWxKqx9rqoBsdn8HWmpumIMs+7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rc1JbGkHotFo1QYLVmTvf/6B9qJBCsQ0eQfuccjkfpk=;
	b=TeA5q263i1EFwCo0A+za+GTg/5Cb14reIzF7EeANQiHzf0FVNrz+Wsu39KkOtwXlHIV2
	 uGZtAgb1AJQ1ZYlHAbVa6DtS/EdDw9ejDZ9EfZz1MlkNyHm7lhjkP3TCKzMB9akfVV1W9
	 V55t3MDKWkoohLN8ykxNnojh4Nf0eXVjq9oNg4Zt2ae7CDZbTWDgfM+Fb128E9YMYKZlA
	 bWJx6LnX50HEgESFoRmle4DVl5pvukYHvd7r5NBmjD3NvWVnRbSgkJGvXMeaho33tognP
	 vYjFSN9QnufZ/Z2zIOAbD5mYCb/t9F2sWGYQNacT9F2I0V2typ/7J/BK30I6iJBQqAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="e/N1EJUH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E75606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E75606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=e/N1EJUH
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-866154e7ca4so1652052a34.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:35:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797820547; cv=none;
        d=google.com; s=arc-20260327;
        b=pV1WdNRbQjHBv07qugGe5DEAS5BxK6GIRo+2gRdUcTcNnFTF00cGbQoBm3vsdbf9Jf
         ymrESeHuIHNMtSs0ZzSn8a8wcDb7JgONEzHJTFWvaLjI6DG3BE3TTvLX5TEcCma2vcox
         SV6YDhvqdoLHQDl2PP4iqvT+MvckSEN5cfBpdH9tjKmwFHgo0wPJ+770MNc/4McgNzdw
         kbXO1ibpbjpiKkGUSDlcyGGl9AHm8sMyjD4/WmTrruO+LRbelUObaDHkG5wjIWsPKFC3
         lR+GQ50z0+7DNHeuSULwIH4ooawEfOfEtgAfYA+QGr6//j/6RW1fDJpo0tdfA9dqd/He
         8ceg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rc1JbGkHotFo1QYLVmTvf/6B9qJBCsQ0eQfuccjkfpk=;
        fh=IBcAJeJKRrUuJHrpLKLKv6JTomZunFWn3fLaOog1ol4=;
        b=SSSgNkGMaYy+9Xu4oTfDYy0YQdpXLCoCl+KU3VByKqfCWJ1RW9uKTmqpD7+oZ+9HyA
         hx7zZskVhDBLSiWQHCT9KbsIEOxtgbF8rozg9b2VkZOn0gD3nK8ds5o6N/bZt5OX7CS8
         ttzAPLBZbxHTWJtC+LnqwwX7uYdj+HqdEa2+Ol40IXLoB2HHi2HaE0dZlA0TpqDAxJ+r
         3UuVyDoJhq2Iyw9+gFoFHxyn3sRZ0CVgoQF2rORKS6s+5Rm1IM3nlstzyK8cPILQ63ik
         j4rLLJj1VDguSFiTvHsCxbi1dbP1WY5Tm1qW/ALzyJ2alUJKII2sYp/QAOjcPgYGmu+n
         Fvvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797820547; x=1798425347; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rc1JbGkHotFo1QYLVmTvf/6B9qJBCsQ0eQfuccjkfpk=;
        b=e/N1EJUHUl3I6glHgAqMVotY2q1SADYgp+Lq6S07XH72k3rPAJPqEpCsyqf7+HytwM
         7HSRfqCAA3B7WDy9KBBjpBoB9IfdWb/zPgDz7IsjbV0HC7O4LvSnkXoeS5picD8qfeuf
         2rtblhe+BexTyRD9Cb53MDNh8wC+xUeDklrUAzhsoPJ32ixBqOHq32h0Cy02i2fADTxE
         v7fYtt9gE9gzu1MJdF/s9WpcVCBmeRxUwgFPnjNi0DOwlGPs+LwmUcHr5F4CKWMBvf5n
         9uI87Sx5Bd1igs7DP6uQHSNJqi+sJ1lvFoNch16Pmn1jmwKNGZG4BlefnKga1KsxNViG
         /nMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797820547; x=1798425347;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rc1JbGkHotFo1QYLVmTvf/6B9qJBCsQ0eQfuccjkfpk=;
        b=MoQdWmi/Sn+dh0ChnoNpH1qgt7BIlNzw5YIOg5A7QCfAJgeVi7BvHQOxsoWyUAGQq3
         LUVB2UdhwVrJ+tMgDsFg9rwZ2cY/4gi7Z6xoUg004Jjns4ZE3z3EBdSHev/oqeY8REpa
         b4XWspm8RnfFqxXF5xWKgLHuLcAmj4rJQm5nu+OFIxOB2oGgsTi08yEaaeUOK09HHxCf
         /U+OrNYoPVn8434JuHPIyxsohwACBq+S0g7tAi9u1jkvxrrOzkXiYPAj4vX8rbcApEJy
         SGeU8Wz12NgvNe5hDjXvcRmAMjZqBgqpYpAG3Y/GNNwb2I8WpLCxopPybTzb2u2xg3tG
         8qgg==
X-Forwarded-Encrypted: i=1; AL+hErEH0JaI0ArBvLInbxLkFbs5dsUGYt2fJnwGVtPZYLLtFaVbhwgqKPu9ShsRlq/KoNbdTilfYbmM6xSHTQk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP2vBr//H93TZZjp/reWAcllCY8mD3guSRMjcdlsNg3PAbEzo4
	K6jXkdtaJF3NM/xcV5dFrdRpc02RKop8y817FMm17ufxiPooihaNyx7CZl8Fw3ig9YU49t13bGT
	NhAF/aJKMIzT9R8OuyBefaEeh9j+NC4lyqtAZZAPFJw==
X-Gm-Gg: AZFdTZcybAFCwE7M6WuIztCzVwpG/QgkxEQXsP2DAlKDxzz1Yqb6zALjuaZr40JdvMh
	JGZB1aBp8P32YenMJx0O+4rgRbXTTTJpkggaXvtkdttHAB7d1wtyGQZJa/KWSOU1F8Jz2tr9Etk
	m2j0NEc0IQSG2kCCiSmkJJ/R+dyMSAbIvMb5KSw7w5WV0H5LNix+wCiMkBAaaiIxNpvi8WXtOdT
	qtW21PqqgT8Vz4hXyQa/xk6uVjMP1VBOOY1KMzlczGl863XjgTQl6KI1qquMDYXbnn05TXmv0hl
	n0jKSp/oXHT3kOrANi6EqL6npWRj3ex2+r+FT3OfTyQxqMFJCzrUt+/9RD1HTKuqK9cmWqzp2Od
	bM4US1uH5xzqye2zdZ93P2oWMPkemLBWpEJ4jrYlPqN/GCDj8luxQW3gfino67iyX
X-Received: by 2002:a05:6830:310a:b0:866:723e:356a with SMTP id
 46e09a7af769-866723e408emr15403a34.24.1797820547546; Sun, 20 Dec 2026
 18:35:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117-acpi-rqsc-v1-0-381ce645751e@kernel.org>
 <20261117-acpi-rqsc-v1-2-381ce645751e@kernel.org> <CAEEQ3w=C=kY4k+m5GTGDYFw6u6H5cLM7t_-E4R9aYhbytD2SJg@mail.gmail.com>
 <aybhoC6MfQpqwMP0@x1>
In-Reply-To: <aybhoC6MfQpqwMP0@x1>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 21 Dec 2026 10:35:35 +0800
X-Gm-Features: Aa3M54ogzHENENPbw35k-GWIKymJwDWmLcnAl8tRF7zBsRFSPzGBguFFCyepK1U
Message-ID: <CAEEQ3wnvyObfg6qSOkXAeD5YEz8L31phxngfuKz8Cju175nt3w@mail.gmail.com>
Subject: Re: [External] Re: [PATCH 2/3] ACPI: RISC-V: Enumerate CBQRI
 controllers from the RQSC table
To: Drew Fustini <fustini@kernel.org>
Cc: Sunil V L <sunilvl@oss.qualcomm.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Len Brown <lenb@kernel.org>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Atish Patra <atish.patra@linux.dev>, Anup Patel <anup.patel@oss.qualcomm.com>, 
	Chen Pei <cp0613@linux.alibaba.com>, Reinette Chatre <reinette.chatre@intel.com>, 
	=?UTF-8?B?UmFkaW0gS3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>, 
	Zeng Heng <zengheng@picoheart.com>, Conor Dooley <conor.dooley@microchip.com>, 
	Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>, 
	Tony Luck <tony.luck@intel.com>, Adrien Ricciardi <aricciardi@baylibre.com>, 
	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>, 
	Gong Shuai <gong.shuai@sanechips.com.cn>, Gong Shuai <gsh517@gmail.com>, 
	Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
	=?UTF-8?Q?Kornel_Dul=C4=99ba?= <mindal@semihalf.com>, 
	Samuel Holland <samuel.holland@sifive.com>, guo.wenjia23@zte.com.cn, 
	liu.qingtao2@zte.com.cn, Dave Martin <Dave.Martin@arm.com>, 
	Babu Moger <babu.moger@amd.com>, Fenghua Yu <fenghuay@nvidia.com>, 
	Peter Newman <peternewman@google.com>, Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>, 
	Jonathan Cameron <jic23@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, linux-acpi@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Drew,

On Sun, Dec 20, 2026 at 3:57=E2=80=AFAM Drew Fustini <fustini@kernel.org> w=
rote:
>
> On Thu, Dec 03, 2026 at 11:51:12AM +0800, yunhui cui wrote:
> > Hi Drew,
> >
> > On Wed, Nov 18, 2026 at 6:11=E2=80=AFAM Drew Fustini (Tenstorrent)
> > <fustini@kernel.org> wrote:
> > >
> > > Walk the RQSC table at ACPI init and create a platform device for eac=
h
> > > CBQRI controller, so one platform driver can serve device tree and AC=
PI
> > > systems. Nothing selects ACPI_RQSC until the CBQRI driver can bind to
> > > these devices.
> [..]
> > > +static struct platform_device * __init
> > > +rqsc_add_device(unsigned int idx, const struct acpi_rqsc_controller =
*ctrl,
> > > +               const struct acpi_rqsc_resource *res)
> > > +{
> > > +       bool is_cc =3D ctrl->type =3D=3D ACPI_RQSC_CONTROLLER_TYPE_CA=
PACITY;
> > > +       struct platform_device *pdev __free(platform_device_put) =3D
> > > +               platform_device_alloc(is_cc ? "cbqri-capacity" : "cbq=
ri-bandwidth",
> > > +                                     idx);
> > > +       phys_addr_t addr =3D ctrl->address.address;
> > > +       /* The GAS carries no length, so claim up to the end of the p=
age. */
> > > +       struct resource mem =3D DEFINE_RES_MEM(addr, PAGE_SIZE - offs=
et_in_page(addr));
> >
> > In the QEMU test shown in the cover letter, the controller base
> > addresses are page-aligned and lie in separate pages, so the resources
> > do not overlap. However, if two non-overlapping 48-byte register blocks
> > are located at 0x4820000 and 0x4820040, their resources would both exte=
nd
> > to 0x4820fff, causing one controller's probe to fail with -EBUSY when
> > requesting the MMIO region.
>
> Thanks for reviewing and sorry for the delay in my reply. You make a
> good point that it is wrong to claim the remainder of the page.
>
> > Since RQSC provides the base address but does not define the MMIO size,
> > could we first request and map the fixed 8-byte cc_capabilities registe=
r
> > to read NCBLKS, then release the temporary mapping and reservation,
> > update the platform resource, and request/map the calculated register
> > span?
> >
> > For a capacity controller, cc_block_mask starts at offset 0x20 and its
> > size is roundup(NCBLKS, 64) / 8 bytes. With cc_cunits following it, the
> > span can be calculated as:
> >
> > span =3D 0x20 + roundup(NCBLKS, 64) / 8 + 8;
> >
> > This would make the MMIO resource follow the CBQRI register layout
> > without depending on the kernel page boundary.
>
> Your calculation looks correct but I think a fixed size is enough for
> now.
>
> cbqri_probe_cc() rejects a capacity controller with NCBLKS > 32 because
> resctrl uses a u32 for the cache bitmask. I think changing that would
> need a separate effort and probably real silicon to justify the changes.
>
> With NCBLKS <=3D 32, cc_block_mask is 8 bytes, and your formula gives 48.
> I will change rqsc_add_device() to size the resource to 48 bytes for a
> capacity controller and 40 bytes for a bandwidth controller.

Sounds good. Fixed 48/40 bytes is fine given NCBLKS <=3D 32.

Thanks,
Yunhui

>
> Thanks,
> Drew
>
