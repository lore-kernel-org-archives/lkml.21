Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922386;
	b=EgAyqQvTV7vBYeaDBHtsYpWZGsxqK/GRaN1IvILYBVh3eCbe158LR4NDYoYwOhNXGHZm
	 D3/jl9ingKwfStXPzoMlSTeaMiJqWnMoWeGiD9CZ+fs2PxHA4FHVxL9oEsoxIMC73FQqL
	 XUVOUGyXnNrRGM5Bhc0rGFmmK1Yl8Q5bZ1HXE0A3DCB/1pABls2sNyOWJ0t43arWTEahJ
	 nHC8FBN/WR1Kbe5rVHwkl0fI2vbMv1BJGz69Z/kH8PnwWPKlQD6EchvXw6OHq0QQulc1A
	 vXJB4up0DhJpsnvA7FtEtkMEGhPydOVUWWR4IYYCkbyx5+O9UMSfoq8mu5kPpIoINGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922386;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Esmw9ahyTLCmI99u4vSS+RCD7A805aHD4pu3SSiM9ec=;
	b=Zp1QLwbe2DLkGsylNa/84CtxHP06UVy45xrVEubNvHS6GC2SJLNchokpoC1hgeAYQDar
	 hFBAq1o0edCP8vx1rKOIdW+x8+xta01vFeOLP3GBYPtwDpjmKSpmBHm1nqCWrm6oJBGwD
	 OJKl+VW3stvM5cfcNDDNr8uV6XfAHYGw/wc2tiaHol8FUcATRPaJhEOcKssPOrddtXmPs
	 UOcPmb6xIGgvDSaXMHv2fNa9I9/noqvZU8yYM09pZHa2lzoxQnC9hpLkJseK2cNtPAb+h
	 Jq/d6YGPqYNEBJDhAzDLBdUOfubzG+3L49KUG7PskEPMmVHuhSLbBt1+13D8Jg0gnWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=SV0DXHAK;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44DBB606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44DBB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=SV0DXHAK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=Esmw9ahyTLCmI99u4vSS+
	RCD7A805aHD4pu3SSiM9ec=; b=SV0DXHAKDzj7h0VIJ5NaWCX7sRdWBzzj4menb
	uyrLc4wj4B8Xc2ptBRN2ROBruJddTh64wuF6YtTxiDflFj9b2k2S8sIP3mF99j7W
	tiWKXlURumfwRtG/zV5JuegvDaLw2U9KQaW0Qg2/Xoi+aE6Q0IggY86gEExWRXFJ
	wtlS/M=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgBXjxpQHipr9GmMAA--.49960S2;
	Tue, 22 Dec 2026 14:53:04 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wBHTV0PHiprhIwdAQ--.15699S9;
	Tue, 22 Dec 2026 14:53:02 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/kmemleak: serialize scan_thread lifetime without
 holding scan_mutex
Date: Tue, 22 Dec 2026 14:51:56 +0800
Message-ID: <179792231621.288180.2459939319253603120@whu.edu.cn>
In-Reply-To: <aylaOYJgQz74oFxq@arm.com>
References: <179782980660.186134.4965535990944003511@whu.edu.cn>
 <aylaOYJgQz74oFxq@arm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgBXjxpQHipr9GmMAA--.49960S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYd7k0a2IF6F1UM7kC6x804xWl1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxSw2
	x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxVW8
	Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4AK6svPMxAIw28IcxkI7VAK
	I48JMxAIw28IcVCjz48v1sIEY20_GF4l4c8EcI0En4kS14v26r1Y6r17MxC20s026xCaFV
	Cjc4AY6r1j6r4UMxCIbckI1I0E14v26r1Y6r17MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2Iq
	xVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42
	IY6xIIjxv20xvE14v26F1j6w1UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAI
	cVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4UJVWxJr1lIxAIcVC2z2
	80aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x0pRMrW7UUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUJCGspRzUfzgAAsn

Hi Catalin,

Thank you for the explanation! Using mutex_lock_interruptible() in
kmemleak_scan_thread() together with kthread_stop()'s TIF_NOTIFY_SIGNAL
(from a7c01fa93aeb) is much cleaner than introducing a second mutex, and
fits nicely with your cleanup worker fix.

I will drop my patch in favor of your upcoming series.

Best regards,
Keqin Zhang

