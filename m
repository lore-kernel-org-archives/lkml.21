Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756461;
	b=QV8uUeWb4GI59yQKm9cxgHJ680Cf6CA+7noBm033nU809ZKsWIHB56WNpyf4rzYQR/gD
	 f4JozoNMVhw8lsS0D0PbxPCBPzaoVWHraVhTH2/lDxclzGLozCJhD/1w/96AYNpoYPV+S
	 pxntkUCyF/3U5Qcz19nN4wYp8AQyMGGN/96USzhUSzhQDC3pmpbIAObOEmT4YzKuQz2sr
	 FTDOqVZ6wrBzKZiv9GJ5kcwCwIBeDiJn2DCXU/v41OwGAIUz/Wx66IZw8yrIv3AkSqWQr
	 otK+gHUD0C6/oyfgKFYEpOZGrbGBBgrlZ1xZqhIlQoJKtnTZY5yTYIZAdw7KhV24Law==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756461;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=pNJVAharc6c3TLGUrKg83qO6qdmUtLq7l927gbl2s7A=;
	b=jATdhwTuw3Fp9TAT6HUQ9ftbY2H3VPbXMUk0qcwar5vw/TeM4BoSJC4wKo64Jc+HeEjs
	 osBxvzwdzzvNCYLQB0cL5+L4LMR64OlVO3dPLQWs/oqFk9Anaks9FZQbRjavlO3P1UHiR
	 xQqPjrLKr88mJzgjROhLh994RhsjbOMqQD6u0vqUv+EKeRA7AA+OSjGxd98pUl6FgPHg3
	 XoPyFbCJrhpJ1DS7nnXGAR2sYlfEBJgw7Uuu/u1bzz3LX1gLGmiu4GGBVtKCo7EA2kTXg
	 aZIHgf07LmmjJo7V5EEYjmUHpBost3AHdwMRMyE7NCAqN2D9ZD6S8kH5KXgtDv1u4Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="f/lqviUR";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E223606A31A;
	Sun, 20 Dec 2026 08:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E223606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=f/lqviUR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=pN
	JVAharc6c3TLGUrKg83qO6qdmUtLq7l927gbl2s7A=; b=f/lqviURx1L3VqD3Vg
	ltnoVjC7GrrOcFqbuZ31o3dKdDZNuQ6b7Ya+OmopVMKBgdPS4vEgQV1nFGEW0Mmy
	hU2AP4pkx7fnxjzpDsUX6SqZ2o/FI57hmij+mLcwFmyFkrllYydERB2n78qKAt56
	+A4JIvHrYhpUE2pOuYJV7dAE4=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDX_7zklSdriWXePQ--.17160S2;
	Sun, 20 Dec 2026 16:46:29 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: netdev-bot+sashiko@kernel.org
Cc: anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] e1000e: clear buffer_info on ring setup failure and guard ring free
Date: Sun, 20 Dec 2026 16:46:28 +0800
Message-ID: <20261220084628.83160-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179747088502.3147.12514557710100646658@kernel.org>
References: <20261214132621.227871-1-zihengw03@163.com> <179747088502.3147.12514557710100646658@kernel.org>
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
X-CM-TRANSID:_____wDX_7zklSdriWXePQ--.17160S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CF18CrW7JF48trWUuw48Zwb_yoW8Ar48pF
	WYga98trs5J3sFv3Z2ka1xKrZ5CayfCr1UGwsxW34akF1YgF1SqF4S93yYka17ur4fC34v
	9w4vkFyfGrWkAa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UOeOJUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QVDk2snleVcPAAA3k

On Thu, Dec 17, 2026, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Is this description of the crash site accurate?
>
> In e1000_diag_test(), the offline test calls e1000e_close() first and
> e1000e_open() last. So the later close comes from ifdown, unregister or a
> second self-test, not from the self-test itself.
> [...]
> [Severity: High]
> Would it be better to handle the e1000e_open() failure in
> e1000_diag_test() instead? For example, it could use dev_close() or
> otherwise leave the device in a consistent down state, rather than only
> making the free helpers NULL tolerant.

Yes, both findings are legitimate.  I will respin as v2 to handle
e1000e_open() failure in e1000_diag_test() (marking the test failed,
releasing AMT control if needed, calling netif_close() under the held
RTNL lock, and gating e1000e_close() on __E1000_OPEN while keeping the
setup error buffer_info = NULL cleanup), and update the crash-site
description in the commit message.

> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch. Since
> this path is being touched, though: can the e1000e_open() error path free
> the RX buffers and descriptor ring while the receiver is still enabled?

I will leave this pre-existing err_req_irq ordering issue for a
separate patch so v2 stays focused on the offline self-test reopen
failure path.

> [Severity: Low]
> Should the Fixes tag point at d5ea45da1f04 instead? That would let
> stable backports and bisection target the right range.

Agreed, I will update the Fixes tag to d5ea45da1f04 ("e1000e: call
ndo_stop() instead of dev_close() when running offline selftest").

Thanks,
Ziheng Wei

pw-bot: cr

