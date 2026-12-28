Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439960;
	b=symofsx4zFZgmq+MRQP9Im+j7MLPVI5WW+DjsX+PLz65iZXlJM28g7J9bylg5l/fker9
	 6h+ZFQ+p/rrhBUaQKxu/zlu3oyTYsZkRnBkCk5cniVGnI6z5RQTcLomdG1mBRkd0r5jMr
	 F5IhBJakhyiF+/R5YZHk+YYqcK1Thq69Mbe3miCUt6aO1c7VqbCzHYfEFiMn6fkiB2rg8
	 0k/KFQVlCamUyzTRV84pEVe2XU36z/u+8g8JpZ9Fln9+yjAy0R9WZeNKFp6GYLYI44oMV
	 o/1QdRVODQNC/HKxCHjrCG3A0Wh0Dg3ZOT5qw7e4dfvZNn3gO54hzHvOGJhuPtJgtmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439960;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-Id:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:Date:X-CM-SenderInfo;
	bh=ieelJQ+oancHbWNuz3KMGSNFpv0AGuWBTIAsnGvNWPc=;
	b=tVcVfte4o7QSjYczu/OJouYTSB9/tg9uL4/D7OIGNXbJgeysffVtQ3kcNBiVu3grQmvj
	 pwq9mmVtG4cBr34Zkso+lrJ2HbEUUolWiee0cxYhF2Pz9y8r1vCZjsURSU059aphC3DcG
	 T2uD4595uFupXxocV9H4Sf3ZQEF8jOPFxFXyIDwCjLrpd1hqAfYQbQG3VFhRnKwv1f+xK
	 CFRf8KqXOPm6GhDcjOvwfX6pZlX8NOCSNnPeGlTsocTC9SydKocRIWgiiSmvpVlEMBc78
	 OIQz71MSVLoUDSpBNSYbxU9USH/NMNLycd7GGcbHM0ihwTmNK3pEW6biP1YBoH45v+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=noM7TIcH;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0966606A683;
	Mon, 28 Dec 2026 06:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0966606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=noM7TIcH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Message-Id:Content-Type:
	MIME-Version:Date; bh=ieelJQ+oancHbWNuz3KMGSNFpv0AGuWBTIAsnGvNWP
	c=; b=noM7TIcHlHCCi4Ar8+nNfBise0/ADMbAS6rmsZUr3GkTYb46wkCZD0MSpk
	0u9xSQbLmFemYlP1JlWVT69PJrYaBHcOYyhUoBMhxhfnz5JPhM7bIq44ngjD2ufr
	M6n9V+9qly82IQd0+vNTq/gmSXJU0aQ28Ag9w5XFywThkByYY=
Received: from NUCI9.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnj6AABDJrPi71SA--.59651S2;
	Mon, 28 Dec 2026 14:38:56 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Cc: ShioUmiusi <i@seaslug.moe>, Jiekai He <i@seaslug.moe>
Subject: Re: [PATCH 0/4] drm/panel: Novatek NT36523 support for Lenovo Y700
In-Reply-To: <02-drm-panel-cover-20261228@163.com>
References: <02-drm-panel-cover-20261228@163.com>
Message-Id: <retract2-02-drm-panel-20261228@163.com>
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
X-CM-TRANSID:_____wDnj6AABDJrPi71SA--.59651S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUnCJmUUUUU
Date: Mon, 28 Dec 2026 14:38:57 +0800 (CST)
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7AFobGsyBAGF6QAA3Z

Hello,

Please disregard the series that I sent earlier today under this subject.

It included patches authored by other developers which I forwarded without
their explicit consent. This was not appropriate. I withdraw the entire
series and ask that none of its patches be applied.

I will resubmit only my own patches separately.

I apologize for the noise.

River Zhou

