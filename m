Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270115;
	b=YL7lRy87Jfg+Fvj/L/Hn6FiLygAQdEUJTDvJ2xs/AvaQwee/rpCFdzbbB8cRHGaAv4+h
	 JR+P7Lp3vyRX4wY698vODi5crwINWdv0P822Q3S7WQvxLBLNJNPPCn3LKnllkZdjcfdhn
	 aUJs35xpvRvrXvZzkAB0BQM1M/XpRgRtpoghC+SEXuMtjmGG7Wc3ZbiS8GSlH+RRSC6rM
	 DTSnzhZYgNFtavvDUxiZSbQIB45dVPHYObY0yjQ3EZshpe/LH96oTHKtC03Sn3/vvR/tU
	 O3OvpSm5H7EmPCGK/ewNOpOI8nPzpFDCk/Xtct3ejzDdDZBwqSJT7E+M3mh8VGTU4ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270115;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=BpB1xo4kdAfq5ezsF+szRYyGPmj24wtHnjSHzJzvLfY=;
	b=2H8j8ZWFA36EoNNb7GmFG+NiEjKIe+muHOaYDRwl8sb2a7yoZG3dvveP8SM5bo0S41A0
	 lVzncRCGt1qeefH7a+nfdoiT0NSBxeo5EY0I6G6CO58RArjBND5ZKd42e+8JRs+npyl7r
	 0HoUean1WpQ4UnUuNgrh78MPfAspm4HFiuuzjUXG//7ye+nv4PYpobr5sxxFgqoYOWFPt
	 FuoxEX+9Z/lRFYmDFUfkMLcKTB/XMZ6AKsRNsdc0UwRSRnpZKPwxU2D0nDIPCdIDVov7d
	 9jjq48JFyyjLE62c2U6l5CYswN3rYaDEy1GByRwKUvqWkfxTMX/Dpwui48XsHA6C3lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=I7pBkWTb;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A0A5606A329;
	Mon, 14 Dec 2026 17:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A0A5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=I7pBkWTb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=BpB1x
	o4kdAfq5ezsF+szRYyGPmj24wtHnjSHzJzvLfY=; b=I7pBkWTbFSzes/pep+H2w
	wYbtl1x16YL/zLrHEqivXdUXGvcuBO8RUJr/0bHSeFBpxnVnRjiSLO5vH7H/y5G+
	DauOYKcXkd/AxCLpptQLsNKngOy37U+r9LDARR1/kdQ/xpMvqbb916OJ13qTLtpa
	seq+n7ok4FLllcx47rHZRE=
Received: from jbt.. (unknown [59.66.223.33])
	by web1 (Coremail) with SMTP id yAQGZQBn3T1EKiBrqZyFAw--.37455S2;
	Tue, 15 Dec 2026 01:41:34 +0800 (CST)
From: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Moritz Fischer <mdf@kernel.org>,
	linux-kernel@vger.kernel.org,
	Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Subject: [PATCH net 0/2] net: nixge: fix ring release UAF and TX buffer leak
Date: Tue, 15 Dec 2026 01:41:21 +0800
Message-ID: <20261214174123.3822696-1-jbt24@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:yAQGZQBn3T1EKiBrqZyFAw--.37455S2
X-Coremail-Antispam: 1UD129KBjvJXoW7AF18Ww43Cry8CF45uw1DAwb_yoW8XF4DpF
	Wakw4akr1UArZ2yrsxZa1rAFyrAa1rWFyUWr48Jw4fZFn8CFy8tr4vyFyjyrykuF4xJa12
	vw47WF1fCF1UZ3JanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9C14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8v
	x2IErcIFxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GwCF04k20xvY0x0EwIxGrw
	CFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE
	14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2
	IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxK
	x2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI
	0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JU4yxiUUUUU=
X-CM-SenderInfo: hmewjko6pdxz3vow2x5qjk3toohg3hdfq/1tbiAgQBDGsfrQiv2QADsv

nixge_hw_dma_bd_release() in drivers/net/ethernet/ni/nixge.c has two
bugs on ring teardown and init-failure rollback: it leaves freed ring
pointers dangling, and it frees priv->tx_skb without unmapping and
freeing in-flight TX buffers. The sibling Xilinx AXI DMA driver fixed
the same class of issue in commit 0c20cb4cfb40 ("net: axienet: free
outstanding TX buffers in axienet_dma_bd_release()").

Patch 1 resets priv->rx_bd_v, priv->tx_skb, and priv->tx_bd_v to NULL
after freeing each buffer so a failed reopen cannot walk or double-free
stale rings. Patch 2 unmaps and frees all TX_BD_NUM slots in cyclic
order from priv->tx_bd_ci before freeing priv->tx_skb.

The TX teardown leak was found by a formal verification tool under
development, and the dangling ring pointers were found by AI-assisted
code inspection. Both fixes were validated against unmodified nixge.c
with an out-of-tree ARCH=um KUnit + KASAN test (available on request)
and compile-tested with W=1 on i386 and sparc64; no physical NI XGE
hardware is available for runtime testing. AI tools also assisted with
the local KUnit test and drafting the commit messages; I reviewed the
driver code, both fixes, and the test results.

Baiting Jiang (2):
  net: nixge: clear ring pointers in nixge_hw_dma_bd_release()
  net: nixge: unmap and free in-flight TX skbs on ring release

 drivers/net/ethernet/ni/nixge.c | 55 ++++++++++++++++++++-------------
 1 file changed, 33 insertions(+), 22 deletions(-)

-- 
2.43.0

