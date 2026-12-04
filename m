Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424328;
	b=IZqWId7Day69IbToU5UDrxBt42uFzjAhMka/GWMK1IvZFN0YLJEevgC2cTC8PpVYKbXR
	 W0RtwGS5z76Fcxq6auJ1dIHqBc3Cgzcp4WYaOw8B2n5/CqxFwxjP8mnmwiOwJ/YC0k7xE
	 fuXzQEWYvAwML0K6/WrL6aEVCJVutRiHqq5lb8toJ0GRjPUCsVFu9RSYWqXZkLI9/C8hq
	 YGONIBFYWxmdFsZCXzVszDBqxUN3H500ih8Peq01B03w6UOfmvenQ3whjVqwl1O9s/8Kr
	 Prw/78AXvRchfgABLDGYLG4mPxxO6QFojP5Ukf4i7syCqbWOuFSoG3QEM5qjeTNpvzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424328;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=Oox79nj4n6sB12bjXYqsAdrSIaiKUtOzJMBsSjp/BCk=;
	b=yu2nry8B/TbVVsmSYCr8V04tE+DxabazuclhM2/GRtrjx6VYHdYZaDK8eiDu44tHH6Vq
	 MZT1ajqn0y3vioSttfN1hFrJB3z8Z8OGZdlQpPNHPNGr4E6HF13eouNDSmqzd29fllfy3
	 3jepZ2QI6ny8XFZiatr4XjZV/QeQQ62+stm24CLeWUCchVcvOoFYvhn+6SYZAClHc4FVD
	 Z094bziSmujVlPQTGP1O2hUYd5uRt32niLOcLdNAHIQCHnk/ZxQO+Uy1lZntushRXjGdL
	 CowtRYb4NOiVRjz4HW6VUoV7rF8Lva8arzytj3CJyBKMvuIQv2ERlO0EGSVx34aRRfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Y6sAkMqs;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B46606A6AC
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2B46606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Y6sAkMqs
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261204224526euoutp025da9cb288d709d19934ca98b260da162~uLmglks2v0946209462euoutp02d
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:45:26 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261204224526euoutp025da9cb288d709d19934ca98b260da162~uLmglks2v0946209462euoutp02d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796424326;
	bh=Oox79nj4n6sB12bjXYqsAdrSIaiKUtOzJMBsSjp/BCk=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=Y6sAkMqsksYtCSAjfESKCX8/K97tT2ZxEA0dstTDsrbH5oVt+Pw1CwzYDMgOc5eSC
	 NbHcDqJBUFhsXWwmGJJ76uXXV/lfiDuJaj/XOmKz4u3sDp7yYptnHJo/S7lQtjgRif
	 9h1Th/CtI1b2XdtFKdN9iSbOhodqFJHkh+J+V/Io=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261204224525eucas1p109b904d79e3d77379d581f99b6f28ff9~uLmgB7-Ye1329813298eucas1p1w;
	Fri,  4 Dec 2026 22:45:25 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261204224525eusmtip2302803275868f8886b1a74a0dd5a71ce~uLmfjVkmj1137911379eusmtip2g;
	Fri,  4 Dec 2026 22:45:25 +0000 (GMT)
Message-ID: <2cb9a64c-c066-4dec-b032-0a27e1e7662f@samsung.com>
Date: Fri, 4 Dec 2026 23:45:24 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH] MAINTAINERS: Add Marek Szyprowski as DT reserved-memory
 reviewer
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20261204224311.1662421-1-robh@kernel.org>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261204224525eucas1p109b904d79e3d77379d581f99b6f28ff9
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261204224331eucas1p1d388165c96c36affd15e5bad825abddc
X-EPHeader: CA
X-CMS-RootMailID: 20261204224331eucas1p1d388165c96c36affd15e5bad825abddc
References: <CGME20261204224331eucas1p1d388165c96c36affd15e5bad825abddc@eucas1p1.samsung.com>
	<20261204224311.1662421-1-robh@kernel.org>

On 04.12.2026 23:43, Rob Herring (Arm) wrote:
> Marek Szyprowski wrote and now re-wrote most of the DT reserved-memory
> handling code and agreed to be a reviewer for it.
>
> Cc: Marek Szyprowski <m.szyprowski@samsung.com>
> Signed-off-by: Rob Herring (Arm) <robh@kernel.org>

Acked-by: Marek Szyprowski <m.szyprowski@samsung.com>


> ---
> I meant to add this when applying the series[1] discussing it.
>
> [1] https://lore.kernel.org/all/e42637d0-c800-48fe-b943-4ec6ac540d82@samsung.com/
> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 56844fb31dab..61518183ab35 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -20940,6 +20940,7 @@ F:	include/linux/oa_tc6.h
>  OPEN FIRMWARE AND FLATTENED DEVICE TREE
>  M:	Rob Herring <robh@kernel.org>
>  M:	Saravana Kannan <saravanak@kernel.org>
> +R:	Marek Szyprowski <m.szyprowski@samsung.com>
>  L:	devicetree@vger.kernel.org
>  S:	Maintained
>  Q:	http://patchwork.kernel.org/project/devicetree/list/

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

