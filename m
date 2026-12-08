Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700196;
	b=tLlaj4e9DNh0RJs6rVVBTmSp6v/wk9Ks7LmptDoQVb8Rw+w+uv4+xE1jEMiapXwGMndC
	 YG/Acp5K36GUOud+kTd8V6uVS3TPIHKBRnCVA6lAS+gGs5darFMuLmBqKaMIxFDOw6k+Y
	 mtSRva54oQ9zDlwzTzcWmctRCgyS2/8kTdeGFOFOE8MMafKYhmqiixwhdntQI8EXZZ7l8
	 Wauo2jeqTIyXuvwkojiCRkoQnxf7i3y4WO/qheAFp9Im6LNC77eaHFuomY8dWR3wW7Uva
	 mUp5FpXQbIDRF0OHG1XGPMxYh93agl9khC0g/VSfyiIZT2ITNzi0vV0nQnTv4PgyIXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700196;
	h=DMARC-Filter:DKIM-Signature:Mime-Version:Received:Message-Id:
	 Content-Type:From:Date:References:User-Agent:
	 Content-Transfer-Encoding:In-Reply-To:X-Lms-Return-Path:Cc:Subject:
	 X-Original-From:Reply-To:To;
	bh=tQ1FeaT2oKZ3bAI5X+hykqr40yyfs1R8AUBqL2bPa2w=;
	b=OMalGkZBbdGeFciFmMcDsXjbkmoIatMMLY9eSPvL4rWaXpnbn7+1pMxPVXRqCOhzS3s/
	 gsGZnF02hVMh+41mVA5XhGdvopvWuClZ6ZGVcslmmsUDx78eRltxbz8cbLGSeRX/vSgrc
	 ZPD+N8cDv5NJVfgd+FlQL7PSbnsAydlzxLQyb56OEkq7t0i9iXZiYjT8Lf3TFwiD4NdoX
	 Av9PIjkJzyOmQq2PNENTqs/Wy0hBsXzNuCDiGnekZAWaIndFZQ95pTBdgYHkzQ7jB2HLc
	 fgsltkzyPLOu3DOm60PtaGVjiOGKAfSSms0PHevaIzBO4spHuInuYWSZdS2LVs0cn2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=YIlPX+N7;
	arc=none smtp.remote-ip=209.127.231.58
Received: from va-2-58.ptr.blmpb.com (va-2-58.ptr.blmpb.com [209.127.231.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B183606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B183606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=YIlPX+N7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796700184;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=tQ1FeaT2oKZ3bAI5X+hykqr40yyfs1R8AUBqL2bPa2w=;
 b=YIlPX+N7duVCJ0NuH7SMOtxnTk5fNSkEONAZA20F6rLHuh685enMgzthUj+fp8jYqjvIHN
 xWQPUdqW+zGih9NrScBdr1I5q8BmmXFIQEKJiv6CyS3q/kJrabmwNdIhS9Gzlngykm748v
 FfM7ySd/D14Mv7turkFQ0cPPcLm7n2xP6CSARinYm+OlW5UFrms6xkOP8wwktNverd5YyD
 zt0/kjCleBcCIZwZTe9Llb5wwe5lnccxEMh+FZr0pHfA2/O8DW2AW5KjfnCUZ8bjrspvKz
 ztpGVyKZgymD+HKmyp0bRn1WqHhvoJ8bnf8AHLom5yy8NwyaBqkPGvnv4/MrXg==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Received: from [192.168.1.104] ([39.182.0.152]) by smtp.larksuite.com with ESMTPS; Tue, 08 Dec 2026 03:23:03 +0000
Message-Id: <a64b3417-f6dc-4570-973e-329b3ba58224@fygo.io>
Content-Type: text/plain; charset=UTF-8
From: "yu kuai" <yukuai@fygo.io>
Date: Tue, 8 Dec 2026 11:22:59 +0800
References: <20261207073357.3260613-1-x-professor@outlook.com>
User-Agent: Mozilla Thunderbird
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261207073357.3260613-1-x-professor@outlook.com>
X-Lms-Return-Path: <lba+26b177818+e38730+vger.kernel.org+yukuai@fygo.io>
Cc: "Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	"Mikulas Patocka" <mpatocka@redhat.com>, 
	"linux-raid@vger.kernel.org" <linux-raid@vger.kernel.org>, 
	"dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] md: check major_version before indexing super_types[] in analyze_sbs()
X-Original-From: yu kuai <yukuai@fygo.io>
Reply-To: yukuai@fygo.io
To: "Yingjie Wang" <x-professor@outlook.com>, "Song Liu" <song@kernel.org>, 
	"yu kuai" <yukuai@fygo.io>

=E5=9C=A8 2026/12/7 15:33, Yingjie Wang =E5=86=99=E9=81=93:

> analyze_sbs() indexes super_types[] with mddev->major_version without
> checking it.  The metadata_version sysfs attribute and SET_ARRAY_INFO
> only accept versions that have an entry, but dm-raid sets major_version
> to 2 for its own metadata.  dm-raid normally never gets here, because
> md_run() only calls analyze_sbs() when mddev->raid_disks is 0.
>
> A crafted dm-raid superblock with num_devices =3D=3D 0 does get here.
> analyze_sbs() then reads past the end of the two entries of
> super_types[] and calls through whatever follows them.  With KASAN and
> UBSAN, this shows up as an out-of-bounds read of super_types[2],
> followed by a call to address 0.
>
> dm-raid is fixed separately to reject such superblocks ("dm raid:
> validate superblock num_devices and raid10 group size").  Also make
> analyze_sbs() fail for a major_version it does not know, as
> sync_super() already does with a BUG_ON().
>
> Signed-off-by: Yingjie Wang<x-professor@outlook.com>
> ---
>   drivers/md/md.c | 7 +++++++
>   1 file changed, 7 insertions(+)
Applied

--=20
Thanks,
Kuai
