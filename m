Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796059616;
	b=Y/oPGXf2+euIT88b6hHa2Pzd+lkDExg/4XlBcjFJeOJ5LOyRj5EMAi0Srgz7PWcszeHy
	 viv4kXIiAusM7ATLA/9ErPj9IHWamkCYt0wyqS2J/xrj5tjtXTkMHQj+0kENS3PHjMQHG
	 uIj5Le59tKqFLFYvuLegNGsI7JsJaOx+0D7ET2OOFdSIMJKQnKCcxYXvDbKboF21tY+2Y
	 b3TKVBnNJ0QQulI4LcERQ60kaBGyPqpvMgoz091AMxSAdMCKpYsy/VZzXWVaGci1iI16T
	 yRnLX2lIstTefQ3evd6v7e0R3LDulxBRvlw58j+clg8S79Om83P/DPOLCFDg/m75jrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KILH40ghbnR+kRPTccbRjTJ1Td6FdmL8oPqO0TDcE+k=;
	b=k13xNJEkDohEhR739m3zc25fr5nUdjOy0nnyYYG8d8auJTYaVxnqv3sUGNhCekvpLlZk
	 AIw1PXlTZMW3TV/f9ySQG8R/8VKwSPubstl+PbQn3FmBzhXFIkBL1eKwuNicaG+xzGL/R
	 wLW/xIQIkG50r6wg2IHzoms2rTfIMKqvbHRm7DF1T9csN/+RxcRF0ItkxtNaeUWmStXEw
	 bIBMLwRjtvccTP9Nzk5eMN92s/hD2fytYWO/AlGgou6ngDoPdmfDIm08tL7oPfoJdLA3v
	 uosmOM6y66ZoRsKbcSA0xI7AtF0tyGItzkytBEbSChA9kC9jn8yL5boQyQv3bkdczww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyWlZ9hk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF88606A334
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEF88606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyWlZ9hk
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4f4095a7aso94653537b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:26:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796059615; cv=none;
        d=google.com; s=arc-20260327;
        b=qlx5w7HfS/4QK2kbBbKKNJKZCZejGOWUgAZSGVDyKFlzFSNon+I8qqTyDDgiHnoY59
         iwyxTbslVrW8FTtUJw4/s6qg4BUV5+hsyVei4c5aPEMRjMb2JajmK6fvucuV6w6zUoMR
         LSMtyhqFSIsBkMLdPnYViYTR/Fw6z4DsrgIExp4LEhO5wOcMcgrmtbU7lrp9xLPO5XId
         e+kS3pvLzr2mLFrnE/qYVyIByegTzHRPfLoCzh1hchVMuKd5ojrO7/Ynda9vzE76Ch0x
         MmZKA453l+taa9srG3OkTvhz4Pdg7oMTN95OeLXPj+dUHk28NMyCuBjP4+lmfKKQnvHG
         /U1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KILH40ghbnR+kRPTccbRjTJ1Td6FdmL8oPqO0TDcE+k=;
        fh=PhuVIETzjj1hohFxVqEGMcI+o+1xwkPrRwY+bL43bls=;
        b=ThPYoWCug28jJqndTh6L+GlEk7qq2UHdlDLHdjNozEUpYUG1In+dLZmxlRULW4GCVT
         yAkXZQQE3zFvPyPoJZEN9dYb18jkE5t4MCuRKcF5HlIK2AZGMVJmGUKfIl0/6f4PYCGY
         bJRkEts6Q1cNetTplFQeww4QsZN1+Qe9akW81DWXhdZ4deDjYJ8ztLZnkIhHPw9S6rjY
         H+azwPH/xyOM7NyLvui8Wh5jaBE6cmbc+BkiwX7kRVgHUbCSHhD/gle+lux6h0e8zajg
         y7DwbL9ayXv1C9wS1m38X8vemh116MDyhQ6wj2IZ8iHa9ZPco7DyZXrQcjooqkGp5pdQ
         0KdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796059615; x=1796664415; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KILH40ghbnR+kRPTccbRjTJ1Td6FdmL8oPqO0TDcE+k=;
        b=lyWlZ9hkTj6hOmCBuDHwxTmrS25skUWujrxra64ILXKiu4D8LjIXISfXKUu7z3egky
         0SsqVYve1d9o0VVMPccORU6y/H5vjULUbBWcn1qO3aZhc1JNQg5ijrRcsiiSIE7oEpnt
         jnym2q+vYzn5o6Kw/VM4ldyaSVlDUoZO1YCKdAmoxAwcutRJy6ytU+sM2hAEJgOoG/35
         mMyl5/4PHXo0Qxj+tR1r2odC1GDbamBMl5Pn3jFf6UiiFAx+HsKzkNKUJ0vVMKwjTocw
         BuHAkgXSu8BuBpas0hgV7uFPSBVyAcPqu9gFkBPkCXN8e4rIZEZG0zEhRRD1XmPcYPSP
         k06Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059615; x=1796664415;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KILH40ghbnR+kRPTccbRjTJ1Td6FdmL8oPqO0TDcE+k=;
        b=J1g/unaPA0bSpyhXuS9Z8MMlKLBwMjvStKgSUu8eTVM7sq3/rlkhho29jdHkG7e+YX
         skrzz7Z6HNQlWsPIVKu6xHMOiPTQPxEh0ZPq58MSzunuT/2PgBAHVAZJ0z6a2oBcM6ud
         21nzsbb4UprvAKHVWp/uqWbpnJ1D6HNnR8RhCDkrqm7Xd1U8tmAmdiTeD6gL1Pnuk8R4
         Wcek6Ei3EHHLK6Tk9CFMhAD8dYO8y9LmTBElQ2zzxR5iWepB/SpOLwe7oClCi9qaHU4k
         74NKOnyKvdK4Zg13wpzmSHIbF/srki02S+CwMxyIZ3x18csn9DOR8QzBL/hDvqaC0Pi/
         ZPhA==
X-Forwarded-Encrypted: i=1; AL+hErFL+l/g+YYoXCbQ1kFlE5ISOBCk1BHlFcXDweIUl5XDzRTkCND8PE8ZqsZaCv5v11woQI4RSSbYfjIUjDQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+q3UaEFxtyXdV1kmN7m4gVc+Dt8E5EpkdBgBCcAPbq4jOWb21y
	apFZ8wk2AkFj5560UoVLuSmBu+tcfn2xgCB0+m9C3man2cDBm66LOQrt2uR0K8tstW7vh2Uz5EA
	TtwbbOJcHRQQ2z2CLAbGXtDp7dQN4TE0=
X-Gm-Gg: AZFdTZcjibjF2dJfrxcj6sWq82LNRNjYIcWEuVM2Y6PmiW4v2IXbJjzzSJhXQcLWTUS
	dyGyib42yRtsJNOrWgKGqs0dIV4R4bBOFN0BTIJAcV6SVd6mFOH/d88MkXUTAVRp46sMy7eFf5y
	Qv+GucVpUTsLrmUzG0CCn5AmXtJv0X/l5RZl87LR+yR0Iv4Vk8HYwNFo9QK+jPirCsY4mtvGCXY
	Af4JO4AjYzdRKIlhRkgBi+YwPgpv6vIVvupf3OBQAwCYwLmO1GdJZQgZobSHNx2QTKvYlhpet3q
	MQkScCNDW5RWbrBEknEB2GJMAW4sJllTLxtxy+uuYRtJ3Zw8U/tVoybbbJ7SxaAVUs2LbFhHBFB
	XibHi5YsVAqKVTIt8wVVU3dDDGbWebBrDa01pR8A704oJBNmOKHM2h+pIvcJhZESb2Fdj9/HU8t
	wnrOMuyRKJT5i4OqtQ4mx8GKdGRbmCCULpFMDm3WAqUG7xNqyKogLq5HGe
X-Received: by 2002:a05:690e:4806:b0:67c:6cfe:877 with SMTP id
 956f58d0204a3-67df43f35d2mr10115981d50.19.1796059614838; Mon, 30 Nov 2026
 09:26:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125084703.1578601-1-hildawu@realtek.com>
In-Reply-To: <20261125084703.1578601-1-hildawu@realtek.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 30 Nov 2026 12:26:43 -0500
X-Gm-Features: Aa3M54r1ZEP3Vqqj5KRu-19V7IbnGK4vy0JFlZaIBNoV87U0FMS5wnsYarFgYx4
Message-ID: <CABBYNZJ0Y06UrVz2qR9qmHqOvBYX75StdWi-HojM10aOj6=G3A@mail.gmail.com>
Subject: Re: [PATCH v11 0/2] Bluetooth: btrtl: Add firmware format v3 support
 and RTL8922D
To: Hilda Wu <hildawu@realtek.com>
Cc: marcel@holtmann.org, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, alex_lu@realsil.com.cn, 
	jason_mao@realsil.com.cn, zoey_zhou@realsil.com.cn, max.chou@realtek.com, 
	kidman@realtek.com, arunr@valvesoftware.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Hilda,

On Wed, Nov 25, 2026 at 3:47=E2=80=AFAM Hilda Wu <hildawu@realtek.com> wrot=
e:
>
> This series adds support for the new Realtek firmware format v3 and for
> the first controller that uses it, the RTL8922D.
>
> Format v3 replaces the flat epatch container with a section/subsection
> layout that can carry several independently configurable images, selected
> by key id and IC cut, each with its own register fixups and optional
> per-image config file.  Patch 1 adds the parser and the downloader.  The
> new code lives in btrtl_enh.c, which is linked into the same module as
> btrtl_main.c, so the lifetime of the parsed image list follows the existi=
ng
> btrtl_device_info and no extra module or symbol_get() dependency is
> introduced.  Support for the existing v1 and v2 firmware is unchanged.
>
> Patch 2 adds the RTL8922D id table entry, the matching quirks and the
> MODULE_FIRMWARE() entries.  The firmware binary will be submitted to the
> linux-firmware project separately.
>
> Both patches are needed for a working RTL8922D. Patch 2 depends only on
> patch 1 and the series should be applied as a whole.
>
> btrtl.c is renamed to btrtl_main.c so that it and btrtl_enh.c can be
> built as one composite object while keeping the module name btrtl.ko.
> The CONFIG_BT_RTL option and the exported symbols are unchanged.
>
> v11 fixes a link error reported by the kernel test robot and addresses
> the Sashiko review of v10; see the changelog in patch 1.
>
> Testing was done on RTL8922D over USB (0bda:a82d, chip id 55) with
> rtl8922du_fw.bin; the boot log is included in patch 1.
>
> Alex Lu (1):
>   Bluetooth: btrtl: Add firmware format v3 support
>
> Hilda Wu (1):
>   Bluetooth: btrtl: Add the support for RTL8922D
>
>  drivers/bluetooth/Makefile                  |   2 +
>  drivers/bluetooth/btrtl.h                   |  87 ++-
>  drivers/bluetooth/btrtl_enh.c               | 794 ++++++++++++++++++++
>  drivers/bluetooth/{btrtl.c =3D> btrtl_main.c} | 238 ++++--
>  drivers/bluetooth/btusb_main.c              |  26 +-
>  5 files changed, 1066 insertions(+), 81 deletions(-)
>  create mode 100644 drivers/bluetooth/btrtl_enh.c
>  rename drivers/bluetooth/{btrtl.c =3D> btrtl_main.c} (88%)
>
> --
> 2.34.1

netdev sashiko found the following problem:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261125084703.1578601-=
1-hildawu%40realtek.com

--=20
Luiz Augusto von Dentz
