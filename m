Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359135;
	b=hHh1oMw3NRGt8Ueie495MXWp+2872kIWPdJUymoJ2lPCSGO46J9i2WX9aISYCuQrk8y+
	 ZnsqDY+VYEYeFVSX2Ezs6/gBE2d82gxVQVQYi+fjrKhiNkQtkmFDOhteFrAFjnzghRt7v
	 JIE2ls2IvqEYBLLdiXzLG+UjPW1s2PiPewEt1NqAfp4R42J8dS9eTE6p1+JuKG4QtBbn0
	 1UTmWoczgArllB3Ldo6EoxO4OrcpJKHacX/IW0/ob7np6yOlM4v/7DDXvP1foVrgErzBK
	 pAKvyqyGtHFXkNPKqOB7pCB8dBakHcIxRaUy6M1Y3WZlTS8v0KtUKrYfjyWojKHcPRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359135;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ecx9MXq/iX2GXiPpAGzzCaUSZArCMsuW78rfzy7qA5k=;
	b=08KK1n0I2RzAuFk2hNnb8D+ig4+Qhye6BMDzBucPl8DTweD4UFjTrniD6ajIZDnlX5h2
	 MDYRwKjO1j6Aru4Eb6U5LS7bjQ19nUaiIhWiD0kbBuq7X7saBmnzUhrJH+R1dsmfWGA3B
	 mT4EgxH+cUrtcKyOMiXopDNt9XBlqVriXX+aq/JlIG08CR6njjq2D9LQzlDbCvIz6R3yZ
	 nWzmwgXLLKUPNfAC0bROj0KTbvL2tQ4hPE6390bSCg6gqwK1634PnK3/jByMMmXe7iIfc
	 4g3xyXBFRLKKl6xwb3fnVfEvhzWtBr9H9tO2CEA8oWILGA0LCrCh01XqukUzSm60Jxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=nQTBJKSX;
	arc=none smtp.remote-ip=117.135.210.9
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A18606A31D;
	Tue, 15 Dec 2026 18:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31A18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=nQTBJKSX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ec
	x9MXq/iX2GXiPpAGzzCaUSZArCMsuW78rfzy7qA5k=; b=nQTBJKSXJHvSUcEKXR
	f5tTPzpTklm8fQ5eVBJCjrNpDT841RhRyjsmxAz5ui2lMi5SknA4UiUC+ZSHQTWr
	2MGvwKHP52z8yj4lMj08a90MDMBbwVvrlUDI5kRfTo1WnA0cZP7/QaUA2VAPZ1TO
	F6La+Ifv2YpDe1RdqyFE1hkVI=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3F07jhSFrxRojEg--.31608S2;
	Wed, 16 Dec 2026 02:24:37 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Jay Vosburgh <jv@jvosburgh.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Jianbo Liu <jianbol@nvidia.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: Re: [PATCH net] bonding: wait for an RCU grace period before freeing slave SA state
Date: Wed, 16 Dec 2026 02:24:29 +0800
Message-Id: <20261215182429.2291667-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212101552.1371904-1-pointerliu@126.com>
References: <20261212101552.1371904-1-pointerliu@126.com>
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
X-CM-TRANSID:_____wD3F07jhSFrxRojEg--.31608S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTRsYFZUUUUU
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlwW9RWshheVGeAAA3+

On Sat, 12 Dec 2026 18:15:52 +0800, Zizhen Liu wrote:
> Move deleted SAs onto a temporary list in the first pass, call
> synchronize_rcu() once if any deleted SA requires xdo_dev_state_free(), and
> then restore the entries to bond->ipsec_list and free their driver state.

Please drop this patch. It misses the symmetric
XFRM_STATE_DEAD delete path in bond_ipsec_add_sa_all() and calls
synchronize_rcu() under RTNL.

Sorry for the noise,
Zizhen Liu

pw-bot: rejected

