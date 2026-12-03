Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280542;
	b=Bmaqh+q6NLBbcFEF33xPbabEibhHwclT/CErS9cfktvmM0c3WNhe3XsDu4xsPh3OfzoP
	 s0OdJhuveCamkT94uJYXpHbErB+o3aLJxUyrYuH1ilZieUbKB69U3+n7nqhWRijRglemr
	 Zi9kiE15bObPytDaRBmF3jz/rgwZ/ZZC0X4VCmUsUUW8tIUms5c6YNrTxJV4CM5c4T/VQ
	 f+S8ZL883SXBcWDxx6Q0Brle/x3Skip31yBNUzthAGaaW8ePwiRCiKvZN+ug0TbzhXpEI
	 hMrcOxRD58EGWpouAOxT1CSaRqq1XVKKhXdpMtWdIG1UZnrr3eWCghHYKXpTWugcM1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280542;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=cKRiTCtYi8kcvX3hfg1ekvTkKA6+08N3VnzuYgN39pA=;
	b=nikGicX1mjuPVxGwj9v9e9fNxtGLwde7BEY3GyquqEKS2O6wlUmYcq1E1t8546EMUQrX
	 dVHcQzrFqiMheq3sd6DvZdzO7Hn5tbrdv0gLfi5UZipzgtHlB3KvECYgH7cSaShamTwlF
	 W+1aTiW9c8+K0bskeMtIt6cut/AMvVLYpnafFPt+aoBjxCXzJEnfNoOCectWfDmedBut8
	 4vqst5fplYTHo4j6UJBaeVRFp0k0NDBqFcPe3AwfCIIsGBmU1Hnna9syujUzy3Mmeqm01
	 T5/tkKXkZcvs3iMNKR39+jLhqzLAzauFtCc8m5U8f3mTOTk7U91fC32EEtZ56C3HdCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.zgclab.edu.cn;
	spf=pass smtp.mailfrom=mail.zgclab.edu.cn;
	dkim=pass header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=HEXtGowp;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF0DD606A322;
	Thu,  3 Dec 2026 06:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF0DD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=HEXtGowp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.zgclab.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cKRiTCtYi8kcvX3hfg1ekvTkKA6+08N3VnzuYgN39pA=; b=HEXtGowpt9Qno
	w05VTbzpfxYBk+Po+mkYdMxjxjI3pFgCUqU00ZGmmL+NKzV/InoeBg4w3uIMMlkI
	KolMOa73BaCMnzIcyFE6e7RENpEdRe6cvloDLQM2YEMm4gb+853xX3j8pGLMtFXV
	R/zjwFxHHmfaDpJBCuOgH5aLu+IEyU=
Received: from mt7530_v2_final_00.eml (unknown [58.206.202.11])
	by web3 (Coremail) with SMTP id ygQGZQC3Wo2_EBFr88PoAA--.45527S2;
	Thu, 03 Dec 2026 14:48:31 +0800 (CST)
From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
To: Chester A. Unal <chester.a.unal@arinc9.com>, Daniel Golle <daniel@makrotopia.org>, Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>
Cc: David S. Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 0/5] net: dsa: mt7530: disable regulators on teardown and setup failure
Date: Thu, 03 Dec 2026 14:48:23 +0800
Message-ID: <179628050300.1224.11499384961750115678@mail.zgclab.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:ygQGZQC3Wo2_EBFr88PoAA--.45527S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Cw47Kr1kKr4xJF17tFW8Zwb_yoW8GFyxpr
	y7ua98ZrWkKa47CayfCF12vay5Xr4fJ3y3Grn7G3yqyw1Yyry8tr4qkFy8uFy5CrWxJw4I
	yFy8Jw1xGrnrZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBmb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr
	4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwAC
	I402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GF1l42
	xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWU
	GwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI4
	8JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4U
	MIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I
	8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUyFoXDUUUU
X-CM-SenderInfo: pzdqwxbusqjlo62juzldeovvfxof0/1tbiAgEKD2sQnNHwhwAAsH

This series fixes MT7530 regulator handling: the core and io regulators
are enabled in mt7530_setup() but were left enabled when the switch is
torn down without the driver being unbound, or when a setup step fails.
It also moves the GPIO controller registration after the FDB flush and
factors out the regulator disable into a helper that is reused on the
error paths.

Changes in v2:
- Target net-next instead of net: the issues are edge cases rather than
  regressions reported in the field.
- Keep the regulator_disable() error reporting in the helper (Andrew).
- Add a sw_teardown() callback symmetric with sw_setup() and use it from
  mt753x_teardown() and the mt753x_setup() error path (Andrew).
- Fix the Fixes tag on the last patch: the mt753x_setup() failure paths
  were added by commit ba751e28d442 ("net: dsa: mt7530: add interrupt
  support").
- Add Andrew's Reviewed-by.

Haoran Wang (5):
  net: dsa: mt7530: disable regulators on switch teardown
  net: dsa: mt7530: factor out mt7530_disable_pwrs()
  net: dsa: mt7530: register the GPIO controller last in setup
  net: dsa: mt7530: disable regulators on setup failure
  net: dsa: mt7530: disable regulators on mt753x_setup() failure

 drivers/net/dsa/mt7530-mdio.c | 14 +-----
 drivers/net/dsa/mt7530.c      | 81 ++++++++++++++++++++++++++++-------
 drivers/net/dsa/mt7530.h      |  2 +
 3 files changed, 68 insertions(+), 29 deletions(-)

