Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308864;
	b=2ovr9wnveyDrxWk4o+/3vUI/6R2f3MfUm64O4Zhe97eFa1c5eVC/2aECIu/FlfeDydNN
	 VrboV9GdUfdELGG6dudpWfJ8Dvi/Ay7lMgOcOWINquHQSTno3E6PK6P/cKoEhm5hujDic
	 j4ObnYTfTbcCSl/xnWjaCj7Ua7FRyviX1HIRobIa47Br+gaOLLASMkX04dBeP6K9pn5pd
	 y9mnFSUeLTu/jEAaPar+KT8BOl+f2CXJTNqIJzsM53rABdtFl0LMOZ/g8zHKT4ooUoymc
	 dM+3dn5MZaZt0alYIi9llJhCt87+Ts7zSwfnuB34nDonvAPVibHD3zrtsShW064FLkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308864;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=SBwXiSQ3IrYp0/uBaikmGf5NWy19ZxtrquCGwSDUZKM=;
	b=XqhyJYhP/U2xYIVQmM7XFgHCRyIztyHHLCgcdoQ0SsZ9FSSnGR6Ac8JnTcadnaAreiPI
	 aY0+U7/OiZ+/qpGNcIY2SdzLv9/MisevZB3hCK4crTwp9btR7ZeQmLWT6OHUPeWbDk+51
	 tetqBDactaW0Wyux9nwqq8iDo4Fbi/eGPEktSHmbmJZKoT5UoA2qxTs71xJYgj3mJdSf4
	 /6pecg14x77ryh/YYjMfmzICIfA3rG2fNyjIjMpuSELIPGyrSpT5A/o1gR7muQxNk0r4g
	 kesWT5VBTh38/yPFjlC7Qve5megulTN7sVFLLpvFrwIiY1waHK8iKiNNgHDBxWRyYoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BLYhq+zl;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F125606A32D;
	Thu,  3 Dec 2026 14:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F125606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BLYhq+zl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=SBwXiSQ3IrYp0/uBaikmGf5NWy19ZxtrquCGwSDUZKM=;
	b=BLYhq+zl06OkY7OZukaAcPJIllC/mK7T2oaVm/0n057wUiqfKROqywAd31XCiO
	GKrDp0hBwsVUSK4VAAftfJixCZ2htvwLtb/Jh2Gg2yvYa6uh3oDxQ2yCczflRRRy
	8KDtFL7zJP8I3UwbyFX1kvBjPTRFaaJoKSt8AjbdmMC2Y=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDH8J9EfxFr6XehJg--.28035S2;
	Thu, 03 Dec 2026 22:40:05 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: netdev-bot+sashiko@kernel.org
Cc: Ido Schimmel <idosch@nvidia.com>,
	Petr Machata <petrm@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2] mlxsw: spectrum_switchdev: fix wrong list member in flood rollback
Date: Thu,  3 Dec 2026 22:40:03 +0800
Message-ID: <20261203144003.1711974-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179630676913.3146.11195765689296855371@kernel.org>
References: <20261201140545.1572541-1-zihengw03@163.com> <179630676913.3146.11195765689296855371@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgDH8J9EfxFr6XehJg--.28035S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUaoGQUUUUU
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QYQYGsRf0YbNgAA31

On Thu, Dec 03, 2026 at 02:06:09PM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Should this keep a Fixes: tag?
> ...
> I couldn't see the v1 review discussion. If a maintainer asked for the tag
> to be dropped there, please disregard this.

Good catch — in v1 Petr only requested retargeting from net to net-next
and did not ask to drop the Fixes: tag. I will restore the Fixes: tag
and describe the rollback failure impact in v3.

pw-bot: cr

