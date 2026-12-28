Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436451;
	b=UEVs2hiwlJQR/Na2G1dl7A8Qxou01gIOn+lWa0v51F56foIHJaIjMDYJw8W0arzIZzXc
	 E3vQJI36SC83lKnTUTdaj3IS0uhFKj+rlvabvXbvzNyol1aFTisOIhCAaXxruNITW+BBk
	 NQ0SusLIlWLOxhcFfzTspqIfzd2z1dwpFjWtKuH7jCsqcz1UMy9Wy+AlgaIlAn3aosugr
	 oUiGymhBRzits8OJ33tw6GcZs5IwbXr+xYm2SQOigo1UfoCMTvB4KnkyhZIcbMR+NZWtP
	 +tTcjr8edVsbIh/EwZ+Qs1rctoDNZOkSmt1l/wSSxPiuFp/n+3TR+8x3Tdup4c6kISQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436451;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=3sp0yYPLpOhxFyidliFpn6bYL1gqgvh2xUmLp5M1K/c=;
	b=wzqvhYWBG/p1qYqMTrRhwct330Rbt5iIVGKQ2UX4yCKY//x3Mo+lcMbuM0Bc8Z7EqVup
	 PAQo7ifNESEw0ZG4rOwT16hO87IsaEHfVSAb/lzYrXrV8ysalecQGeSaJeC/UmCBVXmPH
	 UiY0NcFhHWZ2yTgWADzKpRh4lkgN7ZDiy+TbNLOO6RYJEib5Ob+NINos+k7OztWbwALpQ
	 K0EGLLE0E5BlHzHhkKxkPFyFbuvRKO8XyNxhnaAsVMKSEgwwNVv3f1X7wcGkbuVzvRbWM
	 N84CK22tO/j9dc3K7/hjSEibKXiJ5+tasY0FiOuLEW00ieZdt7tAGlFxoDxdhxNmAHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=FgR9IpHK;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E87D606A31F;
	Mon, 28 Dec 2026 05:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E87D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=FgR9IpHK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=3sp0yYPLpOhxFyidliFpn
	6bYL1gqgvh2xUmLp5M1K/c=; b=FgR9IpHKyQcr/CJHKsOdwpQfOjI+CBwvWS9Ek
	z2kb6PlPQSpT91nLvWtj45kSr6Vy/3V46zGkuzoWPbuJ0nkMelxvLuLUC9lutSAr
	q9l5rlRnbT2pWGtn10Sm+Y0XpIDhwtEygve0Slj4romhh8tdsJOp7+QdWQi5JK3l
	EVPGZo=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgAnHhlf9jFrDxWSAA--.61343S2;
	Mon, 28 Dec 2026 13:40:47 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.61.8])
	by mtasvr (Coremail) with SMTP id _____wAXDl1N9jFrGcUnAQ--.44637S4;
	Mon, 28 Dec 2026 13:40:47 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Cc: Richard Cochran <richardcochran@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH] ptp: idt82p33: avoid deadlock cancelling extts_work under lock
Date: Mon, 28 Dec 2026 13:40:24 +0800
Message-ID: <179843642454.7781.4074509481586762979@whu.edu.cn>
In-Reply-To: <11a8b0d9-a93d-4309-8ba1-d15a64cd5a2e@linux.dev>
References: <179790680528.243262.10256152203091994006@whu.edu.cn>
 <11a8b0d9-a93d-4309-8ba1-d15a64cd5a2e@linux.dev>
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
X-CM-TRANSID:Bw4BCgAnHhlf9jFrDxWSAA--.61343S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOU7k0a2IF6F4UM7kC6x804xWl1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxSw2
	x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxVW8
	Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4AK6svPMxAIw28IcxkI7VAK
	I48JMxAIw28IcVCjz48v1sIEY20_GF4l4c8EcI0En4kS14v26r126r1DMxAqzxv26xkF7I
	0En4kS14v26r126r1DMxC20s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r126r1D
	MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67
	AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r4j6ryUMIIF0xvE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z2
	80aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI
	43ZEXa7xRRRwZ3UUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUPCGsxMDUWzwABsH

Hi Vadim,

Thank you very much for reviewing the patch and for the Reviewed-by tag!

Best regards,
Keqin Zhang

