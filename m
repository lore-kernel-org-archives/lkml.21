Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911230;
	b=m0yQb1siPh8PnUF8CcPr59iYeMOLDJ6zIc3+zshWZUHdhhgLYtw+uMuTyJ39xCQ33A+z
	 lNI4PJVBElLsq49IQckEsxKTe2yH1sY3SqE0QiPFz/sqBUZr292nNivO8Sf4tlb9NaNhB
	 llprZCgTuMrlyR7+zkkVT1ZqXP7ACzOf2CY1x0QyzpLhusHUcJMYLG5vO6dSLFMc2+gco
	 HTQsFZYNjg8pvkaYQyO0aN+4jcu3AdXl9YUOqFYJLTOlSgT1XhibkgDSJwH5bk7mFpCHq
	 47gFjIssSVf80qXhTHOxlPfFDwuIKWu90kw81PenKwgRoyLLabVjnGOYrM5E7JnIUxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911230;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=b/a8mObu1pKSSI4YJ/nW9yoRuPLxgkxG9O6Nacw0j18=;
	b=I1vwvhncfDboF48EfZeClM2J7U+zMl7ynDJ/Y/GKw8MszbwUcBh/W81rzEkR3hUrFbg/
	 yZEty0RG5w4Ycv7PBxCci1bb8nBkk/Yx7Xc4o359yTh6jhWaVQJUQ5xa7NWB9Rh+xQ+Cf
	 C+257Ut/leuXd+0grm6FudPRRL3z66sAQsD9mHO+/Ski5HCdyDuPtkPrFV+ibOHCNn4OU
	 Of6MHPKWw16hahiq8TZYzVHvLWgA+dOsYS2+NzuNskYPOsCBk61FUvf3uKHnUdkXAyHpe
	 V5L11oZV/VH+qnLbBcw110u4qNfG23vxSbDjnxcWNl9cdtW722oDaM1IRur7ov6L4RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=ravtZ88p;
	arc=none smtp.remote-ip=115.124.28.98
Received: from out28-98.mail.aliyun.com (out28-98.mail.aliyun.com [115.124.28.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15314606A31A;
	Tue, 22 Dec 2026 03:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15314606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=ravtZ88p
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797911225; h=From:To:Subject:Date:Message-ID:Content-Type:MIME-Version;
	bh=b/a8mObu1pKSSI4YJ/nW9yoRuPLxgkxG9O6Nacw0j18=;
	b=ravtZ88pNWoFJvQDWL4maaQPUA3+tWnazBmjhBpaAmCOPBRvGtl+bw1+kQDYrNsiSWHkNoIxuggpWzUkp1ZI1PrHCzunZvG+qe87ZkkFRGsP6yuRTsvrVQRwR7HvpuNhqBrhom4L9K5T18TwP/XBjZwNt7tfLs9ZDit7pKVvJgE=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.09451668|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_social|0.130261-0.00287339-0.866866;FP=6909273337074678905|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034254;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kTEHP8A_1797911224;
Received: from 127.0.0.1(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kTEHP8A_1797911224 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 11:47:05 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: netdev-bot+sashiko@kernel.org
Cc: Lino Sanfilippo <LinoSanfilippo@gmx.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: slicoss: make the firmware size checks match
 what the loader reads
Date: Tue, 22 Dec 2026 11:47:04 +0800
Message-ID: <179791122423.2095056.13653392626080287552@xiaopeng.com>
In-Reply-To: <179790870439.3133.14765766115872567484@kernel.org>
References: <20261218022405.136461-1-guozh23@xiaopeng.com>
 <179790870439.3133.14765766115872567484@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

Thanks for the review.  Both issues are real; v2 is posted separately.

On the [High] point: you are right that size_t is 32 bits on 32 bit
kernels as well and the sum can still wrap there.  The section sizes are
now summed in u64, so the same input (numsects = 1, sectsize =
0xFFFFFFF8) gives 0x100000004, which is larger than fw->size and is
rejected, on 32 bit kernels included.

On the [Medium] point: Lino confirmed on real hardware that the added
padding requirement rejects the shipped images (gbdownload.sys is 98324
bytes and oasisdownload.sys is 81940 bytes, both exactly datalen bytes
long).  v2 drops the padding requirement and instead stops the loops
from reading past the end: the low and high instruction words are read
in the inner loops instead of being pre-fetched, and the second pass
advances the read index by the section size when it skips a section
whose start address is below 0x8000.

Thanks,
Guo Zihao

pw-bot: cr
