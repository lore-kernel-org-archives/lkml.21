Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289628;
	b=BtCT0uT80Q7QfW+FgNFaZQlzBBC0wO3QcjR9/yEuNOPNUbquQTbgVt37VOwnKmrd/CBk
	 N5eLpcuqciBEkBVDAzS0K6DHmfZtoFvqOqp8hulOZwM268vmKwIzrW3k4NUkXlHqkv2jD
	 S5A+DUKz2ObuFJme54018nroi8/hgKAUtbvNizwZrJPC5HgmjHVQKpXTQIKoTVYWVK5S+
	 Qjmb9dciek/idWWZx14grSvB+oKQW7ocUY6PguD0Os6T3tsgDA75KuUFJaVV7rKSI1XnY
	 ViO6Y9mhJYXnEaScvrXzLGq2BMKyqXjIYXAhGEMZe1A8LdL7qAtNoCB2DXe88eGyJqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=fzkYQX+7S9MnlmvHlXooh1sXXSi23cTGboQ5f+r93pI=;
	b=BDgVY/T46mAxfqJlW2EZE2VTP8pGKO/FaTVqGqcilal1MJtb4kYzLVPh4iK94LRnaipN
	 Q1PVFlMR/uf6Th2sQonOpHWss9k/C/fQiMvCoWB/dZh8LXPzRvsACtyGg9IMBaik6p/Kd
	 2s16rhagGZtZBrlmtJvH90+CPWLyPLfjSNAexgvzcoviOWexlNUlOlPLmIzR+nooKI2r0
	 YITcgfluJpa4OQV6AdnJ/n/ZhyNpmQ845VNio18Tsd727HQo6P3+XPkOGTx2nbvj2pU78
	 u5W4yPgqJkCO2DUYfJAC8TDXFJr/XYXzwO01Kf9uW5ha5DhHoqNNfqvnXjs2y5j3Tog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=EUKIA4b5;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D8E606A690
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7D8E606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=EUKIA4b5
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jg8H65Ky9z4yjjK;
	Thu, 03 Dec 2026 17:20:18 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796289618;
	bh=fwb4YMASGoSuEZdRNPSzwY+CV/FSfcTcx8txF5J+vP4=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=EUKIA4b5x4EJ1OQsMYXoekRJBJi04eZa9I4PuHQTvi6RF3TxmrGwlCv76kTqjc40l
	 BNFebt0rUCO1mO004e+Ejdco+YbBBjZM6ZHU55dpluH1AccWp/8ZnNPKXwPv++pYfs
	 1JmzciZFFpWxyR54HIvtmaCr4YG6YVhS7bLR6E4R1iQX7tdA8j3RTUC3ghu5evZl3C
	 nTvBjQzAQ4RQGXhqTQpLuJQFmqIqB/RGG2JcR4Wu/9kWssiFsOLON9ak73qh82KkdR
	 evAstfL6vY/592KxuNGrRmoN4kRi9xwLzxXAaXnHoXwHwu9UKo7A/D0Y1wTDqyGB01
	 cJwswHqUgyyYQ==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl1.zte.com.cn with SMTP id 6B39K7MS018842;
	Thu, 3 Dec 2026 17:20:07 +0800 (+08)
	(envelope-from hu.shengming@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 3 Dec 2026 17:20:09 +0800 (CST)
X-Zmail-TransId: 2afa6b113449d60-07aa7
X-Mailer: Zmail v1.0
Message-ID: <20261203172009974SZYL_qqDfq0vzeDR-Wz7g@zte.com.cn>
In-Reply-To: <avWqRtXhDwSDqlgs@xhacker>
References: 20261112110525378dgDlKhA-G74_y3b6ZeZkz@zte.com.cn,avWqRtXhDwSDqlgs@xhacker
Date: Thu, 3 Dec 2026 17:20:09 +0800 (CST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <hu.shengming@zte.com.cn>
To: <jszhang@kernel.org>, <yang.yicong@picoheart.com>
Cc: <pjw@kernel.org>, <palmer@dabbelt.com>, <aou@eecs.berkeley.edu>,
        <alex@ghiti.fr>, <akpm@linux-foundation.org>,
        <baolin.wang@linux.alibaba.com>, <wangruikang@iscas.ac.cn>,
        <linux-riscv@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
        <zhang.run@zte.com.cn>, <luo.haiyang@zte.com.cn>
Subject: =?UTF-8?B?UmU6IFtQQVRDSF0gcmlzY3Y6IG1tOiBMaW1pdCBwZXItcGFnZSBUTEIgZmx1c2hlcyBmb3IgbGFyZ2UgUFRFIGJhdGNoZXM=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6B39K7MS018842
X-TLS: YES
X-ENVELOPE-SENDER: hu.shengming@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Thu, 03 Dec 2026 17:20:18 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B113452.000/4jg8H65Ky9z4yjjK

> On Thu, Nov 12, 2026 at 11:05:25AM +0800, hu.shengming@zte.com.cn wrote:
> > From: Shengming Hu <hu.shengming@zte.com.cn>
> > 
> > On systems without Svvptc, update_mmu_cache_range() performs one local
> > TLB invalidation per PTE. With 4 KiB pages, installing a PTE-mapped
> > 1 MiB anonymous folio requires 256 SFENCE.VMA instructions, or 256
> > SINVAL.VMA instructions bracketed by SFENCE.W.INVAL and
> > SFENCE.INVAL.IR.
> > 
> > Apply the existing local TLB range-flush policy to PTE batch updates.
> > When nr exceeds tlb_flush_all_threshold, use local_flush_tlb_all_asid()
> > to replace per-page invalidations with a single ASID-wide SFENCE.VMA.
> > This orders the PTE writes before subsequent implicit page-table
> > accesses and invalidates translations for the entire batch. As with
> > range flushes, this may also evict unrelated translations for the same
> > ASID.
> > 
> > Benchmark results from will-it-scale's page_fault1_processes under
> > QEMU 9.1.93 (qemu-9.2.0-0.3.rc3.fc40), with svvptc=false and
> > CONFIG_TRANSPARENT_HUGEPAGE=y (higher is better):> 

> Can you test on real hw rather than on qemu to get the performance numbers?

> > 
> > Folio size      Before       After     Change
> > =============================================
> > 4 KiB           116537      113503      -2.6%
> > 512 KiB        1431962     1977519     +38.1%
> > 1 MiB          1528457     2208209     +44.5%> 

> Since one page is the most case, if we really regressed about 2.6%, then I
> think we need to evaluate whether the gain deserves the pay.

Thanks both for your feedback, and sorry for the late response.

I tested this patch on an 8-core RISC-V machine.
Unfortunately, the results on real hardware are not as
promising as those on QEMU.   :(

The 4 KiB page case shows only a 0.x% performance
regression, while the improvements for larger folios
(512 KiB and 1 MiB) are also marginal, at only 0.x%.

Given that 4 KiB pages are by far the most common case,
this optimization does not seem to provide significant
benefits on real hardware.

--
With Best Regards,
Shengming
