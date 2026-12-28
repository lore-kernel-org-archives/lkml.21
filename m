Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439969;
	b=xSNf+O+9ldtwmC7XL8qIjVgxVl4C0cKt3/WyNIwDeYHyRyc1gkLrGo9k+zCSzlQWi/n5
	 dMAQ3BLLbwSSFxGIxCRj4tvcjSCuQnwNy0BayAObzn6RVWWY0aE8koKJks2FNJ/4L5j+b
	 iZmwh0VCFlVrnbJaY/0IuSMHggd7HKfXkwuTToUALXuWVhhAEpNo/4JS0tWnNR6ZdFRNs
	 yj1hjBdrJIGZ9/9T1dSxnyO9+2Ri47pH0Sju03AVuggwJQZh+gUONDLiurA0psmB/QaXe
	 Yp1pJpqsAcHHRYfTs5tF0Nkbm9gQXUDn5KU7bDLFJ4HrYt7vR0snzXUtuZSGvTqMVvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439969;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-Id:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:Date:X-CM-SenderInfo;
	bh=ieelJQ+oancHbWNuz3KMGSNFpv0AGuWBTIAsnGvNWPc=;
	b=XXW5z1NtxBtZNYRdSOCfMS55rRoeHanI1/JdCX8vDi3NSVWj3HVy2+JDF4Hv7Em0YGmv
	 VYG09k5lx6JgGIv/cSgqksn+Bks5D5SuMGhj2hYeNNlsn7e0bi31W+r8qyMCXZ3njnrct
	 kO35tJQEQuVoUyh5xdMhJ6v/29cCj6ljVZu8HDVoDR9rh1RIEzVO2JwxBuKd7g/QKwIQE
	 YRwOdL7m6eywNjiHuIUJrRLOmemJIIsZudWu8EaZPh/FifbujpiV4FBu6weKDc43ZNb9L
	 WfW8qi1rsZ9omXhLFp3JemOmRmfdXsJsT7WowW0tHtzZ10OKQr6b03V7AcrY206VD6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jfanLE4q;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A977A606A682;
	Mon, 28 Dec 2026 06:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A977A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jfanLE4q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Message-Id:Content-Type:
	MIME-Version:Date; bh=ieelJQ+oancHbWNuz3KMGSNFpv0AGuWBTIAsnGvNWP
	c=; b=jfanLE4q5uuCfGKLcbUlxMsZ0b59wMOgw1Bch0Q2TmT2Yn3I76nJbCWFKX
	eqPqENqeOXtf7lL3bgErKpOys1lYYA3oY7X1zumFL/9uCdO+ivtEtNRHPmaapZI0
	pnC9lJfKrafmRd77/ii1W0bh/HIt/5de2LvUOgJgwURTJHsl0=
Received: from NUCI9.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgAn_z3_AzJrGnNHOg--.5389S2;
	Mon, 28 Dec 2026 14:38:56 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Cc: ShioUmiusi <i@seaslug.moe>, Jiekai He <i@seaslug.moe>,
 Arpit Saini <arpit.saini@oss.qualcomm.com>
Subject: Re: [PATCH 0/13] drm/msm: fixes and C-PHY dual-DSI support for SM8250
In-Reply-To: <01-drm-msm-cover-20261228@163.com>
References: <01-drm-msm-cover-20261228@163.com>
Message-Id: <retract2-01-drm-msm-20261228@163.com>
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
X-CM-TRANSID:PigvCgAn_z3_AzJrGnNHOg--.5389S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUY6wZUUUUU
Date: Mon, 28 Dec 2026 14:38:56 +0800 (CST)
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wBobGsyBABPzQAA3w

Hello,

Please disregard the series that I sent earlier today under this subject.

It included patches authored by other developers which I forwarded without
their explicit consent. This was not appropriate. I withdraw the entire
series and ask that none of its patches be applied.

I will resubmit only my own patches separately.

I apologize for the noise.

River Zhou

