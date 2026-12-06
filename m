Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525300;
	b=OWMmxIZRUS9rmqNnSGpwXPyHZYtq7qzKs6qj72/49UDAogyj/pZXls1se/eP9s8pg5de
	 YXa96hm0W5eigTbMnTtTVvVakb530GRvZ145iAoZvToyNcSJWb6oOodcWqo53LBPb28oH
	 5owf2NjFcakxqVP51G53FL5zi0IejBzHpTsf4AtxVKuyFKc4CDpkiKuZxeDE3lEUlG/TB
	 O6H18tH6L7PLpDdrjQC9g0yayaqPO40H2XlY2qgICNFcqsg28OJat0nPAaixjn0lpiRYv
	 WQ5yJV0mhltyFq1LtVzNWcchwMO/iMzaH5uvHDlHdigMxSREz7h0W7UMPzkOfoGHLIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525300;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Vww/jrMWn39jL9A428Rz5gMDRZQy5P2qfRBx8BMtHVQ=;
	b=sp8HqwOgy8bj1M0HUKRalACp6FneFTiYXBlyRVX5Lst/0FA8eSeI2mnvYX7YXI0rDsyi
	 BSP2lOoPQd9DGm3wHUQdG/gROuzps3WRHtBEhw3HYuVyEE0z2bf9BcMuvZqbLmb8pZfTs
	 0z0aSSzaHno+t+7t3hgCmxDDyJx7PKRLRdm9M2GIvXadJrmO9Z9c3KKMwjEZM7der8pE5
	 cvzphX3MiS/lGgvACYLJgCmwFOS/0Cs8Dk5Yc5sUoyTwc+zr6fQEkUE4eBIpwUFiUeg3i
	 3bXhjtZ/EbBH1CoHh+qHNOOwqk+RdFejj6A1d/+WaYEf+TCTRJ5HN3Ch0siR8iPqgUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Bbu9+m48;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C367D606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C367D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Bbu9+m48
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Vw
	w/jrMWn39jL9A428Rz5gMDRZQy5P2qfRBx8BMtHVQ=; b=Bbu9+m48LkAi5njhBH
	GkEykn732hR5DZtWMCwKzkFbPOhBrBlJllzxQgZV9wdyaT6OaxXkIpTT1j2AGb6B
	2laTlMzWfJNq18GUViygBASvGKdUc6sV5vLa3NP51UK2Thq2kXS647BzzWMNOPxr
	5PMADntzJmWH5TWLZU4Kdasxw=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3n9XfzBRrwhy7MQ--.33725S2;
	Sun, 06 Dec 2026 10:47:59 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] lib/test_hmm: hold devmem_lock in dmirror_fops_release()
Date: Sun,  6 Dec 2026 10:47:57 +0800
Message-ID: <20261206024757.25256-1-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205155023.075eafd003c2d06fee0d88c3@linux-foundation.org>
References: <20261205155023.075eafd003c2d06fee0d88c3@linux-foundation.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3n9XfzBRrwhy7MQ--.33725S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU4YhFUUUUU
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7R9KmmsUzN-jVwAA36

On Sat, 5 Dec 2026 14:34:01 -0800, Andrew Morton wrote:
> > Compile-tested on x86_64.
>
> That's a bit concerning.  Please find a way to runtime test things.
> Your LLM might already be able to do this in its own sandbox.

Fair point, thanks for taking the time to A/B test it and for the
follow-up fix.  I will make sure to run runtime tests in QEMU for
self-contained modules like test_hmm going forward.

Best regards,
Ziheng

