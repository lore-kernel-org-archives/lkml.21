Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439979;
	b=hv7EMjDXho6JHbIuFlk5Yoj9JNNa3jGdSSjz8ltuaD2dhpbMEZ0VwMFia2sUvR+3lNi6
	 nYZIT++b30UXsAp68mEE77eyooXG8j3cZ3D9U5jbHjm47dQf0v8p0B1un9PQfW8mVnfSP
	 8+TFTcZ1p3yLJWbOWOPkjewyKTfsR2WxD+Xnf4TYbS2ffTG1cmLfE8rkCxDYmoz9hJTdM
	 lLhLew2R3evhXo8Cm+XtLs1BNri92iVI57gby0+DV0CRcQ6KyO77I/gyVLnIWBwVzsYjQ
	 GbuKRcqYpWP67YV60qT3BrlY3GyRh3/EUDQzk1m8S+pGYF5va6eDGW57u/l8NT1Wg8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439979;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:In-Reply-To:
	 References:Message-Id:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:Date:X-CM-SenderInfo;
	bh=ieelJQ+oancHbWNuz3KMGSNFpv0AGuWBTIAsnGvNWPc=;
	b=s6E8W1NDSBQC3AOg+QTGJ4DcrYrzst2asJvD2URk5qOwzugiJDJpWAc++CVh3cjryWmK
	 BR/kGbn1WPXkEq+VM8/ps6RLTVp/sPvX7zTVf7xP8rKZkJh/0/8cu1KmdbazfFVgls5ul
	 B4xTNP5jGy7DcjWhHpyxoNegPYP0T0x3ysPMDS6QJ9AyGjpym/rY8Nfu4m+DXrn0u9WI4
	 M1g0QM1sQKbia2KkoUhxyqmlAJtW80HsNDECFaS5xmPwwA7QUHqRDiu/KuBmCngYRAE/t
	 D9HzVWrHjhEe/KUem8iU0SBwQ/wQb0l8kjg7zvDB1hrQY5S6nmScodetjQPsTOjHCjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MpJkDHQQ;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C24606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75C24606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MpJkDHQQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Message-Id:Content-Type:
	MIME-Version:Date; bh=ieelJQ+oancHbWNuz3KMGSNFpv0AGuWBTIAsnGvNWP
	c=; b=MpJkDHQQ8u8sU5MEJmVfwren3BvfqdN3ocRl2BC6l6h4speZ4w1J4GIvYH
	MvsyZZ37F0rQ2w9Rbo/o67f8fXyVWvZwW6pcRHYLSuEedWskdW+cGru87KPm4J3z
	duUQ0dKDKu84SiD+KT/ahGuuqOeliXc33gWoB1yCQJ/9wpRyU=
Received: from NUCI9.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDX_7wmBDJrRkwURQ--.6722S2;
	Mon, 28 Dec 2026 14:39:34 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/17] ASoC: qcom and codec fixes for SM8250/Y700
In-Reply-To: <03-audio-cover-20261228@163.com>
References: <03-audio-cover-20261228@163.com>
Message-Id: <retract3-1-1798439971@163.com>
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
X-CM-TRANSID:_____wDX_7wmBDJrRkwURQ--.6722S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvj4R_b1nDUUUU
Date: Mon, 28 Dec 2026 14:39:34 +0800 (CST)
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7AZxdWsyBCaMWAAA3B

Hello,

Please disregard the series that I sent earlier today under this subject.

It included patches authored by other developers which I forwarded without
their explicit consent. This was not appropriate. I withdraw the entire
series and ask that none of its patches be applied.

I will resubmit only my own patches separately.

I apologize for the noise.

River Zhou

