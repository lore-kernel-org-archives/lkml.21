Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797649255;
	b=xUGBYOh1A+S4bsQf6T9D70xFTdbsNIH8Jhl6FcFZM6E4Sm24PxP584jH9A1UAyoN6RkS
	 M3PorJRWpgOZGjC1zK0ORCgZY+m1lOhCURX8DQEknmeTzfVoCBrwMNy0uEMRyowHEOMlK
	 1QL3ImKLmuWvueowVxsv3xVfB7iYWp74y16aeIWksqS0AklzHK6O4aBZREt+BGJZmzsc+
	 tcV0aFNdgp2Z2WuNnNwVXtpFNooQHMkoHp4bWN620sBWRJGxSpBNCzyNkzkLPE2FWMULq
	 DlIczYLnENU4iq9CmRTvhcPXOznX+xHCeXYTNs50E7CbFga6SYXCs3ql+XIyvRbPKhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797649255;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=I/3X7n7y9sJicpcFNf7mvXtTnTOU1X3dM4uNUtTiZKs=;
	b=vXvew2+aMkiLMoW2Ou/kLiI9gO4lnRk7648PI4B3Dy1eTey7HbZhbVayQ+xyo7GARU81
	 t+NQbRlr8C9U34HbqHQQY/WoT5dMxVfS1vst5Qn29aFhva/5TzdxOFs8l7x1ABuA211rc
	 Z7YK6jFFAaVbcN9Ywyj03WwEMO3Mp3z+Xn8KXSZmQV+YudeU+Ko8zt1pSm2H7QK7Fn/A6
	 W1wuRbFI0hk1cl8vWhABcVqDp1pfpVEJaFZlrRUs+M4feTCX1TgBNtB2PF6vG/uP2ax9X
	 3KVp2PLfbV+9GS9No96Y/uVpBXVotgFoBo26J/JNercfCQo8hkoyf3dktmSH1BvFvGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=LSub9N+D;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 177C0606A32D;
	Sat, 19 Dec 2026 03:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 177C0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=LSub9N+D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=I/3X7n7y9sJicpcFNf7mvXtTnTOU1X3dM4
	uNUtTiZKs=; b=LSub9N+DGV2anOSPNdQDg1sio1XrPcTgX2sHHOsufRsVaeVro1
	EwV9n44XtTbOw5fT3tU6lS2gYzklyW0KWwKdT8DQLvErbrAwtwY/z0VCEvfK81uE
	XNwLahkqQ52GUS566RfojD3jqw63Yyki9pVZEU7XxpupZzfWdvyQ8QsiI=
Received: from jbt.. (unknown [124.127.74.153])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQBXKz9G8yVrJdQAAA--.2005S2;
	Sat, 19 Dec 2026 11:00:33 +0800 (CST)
From: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Subject: Re: [PATCH net-next] net/sched: etf: update parent backlog on expired drops
Date: Sat, 19 Dec 2026 11:00:18 +0800
Message-ID: <20261219030018.65618-1-jbt24@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216213921.569679-1-jbt24@mails.tsinghua.edu.cn>
References: <20261216213921.569679-1-jbt24@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:ywQGZQBXKz9G8yVrJdQAAA--.2005S2
X-Coremail-Antispam: 1UD129KBjvdXoWrtw17XFW5KFyUZF1rAFy8Grg_yoWDXrg_W3
	W5JrykKa15Jryqga15J3WfXFZYgFWUtFnaqa10gFWfuFn5WwsxWan8Gr97ZF1fG3yxtrn8
	KF45Xw13GFW3ujkaLaAFLSUrUUUUbb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbDAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k26cxKx2IYs7xG
	6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8w
	A2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_
	Gr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Cr
	1j6rxdM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVAC
	Y4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVWUJV
	W8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI2
	0VAGYxC7M4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxkIecxEwV
	AFwVW8GwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E
	14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIx
	kGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAF
	wI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r
	4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JUg4SrU
	UUUU=
X-CM-SenderInfo: hmewjko6pdxz3vow2x5qjk3toohg3hdfq/1tbiAQMGDGslr-4wmwAAs8

Please drop this patch.

I missed an earlier equivalent submission [1] that was withdrawn after
review. Two main issues were raised against calling
qdisc_tree_reduce_backlog() from timesortedlist_drop() inside ETF's
->dequeue():

1. An infinite loop in htb_dequeue_tree() when htb_qlen_notify()
   deactivates the scan start class while HTB is walking the row.
2. Parent qfq_dequeue() state corruption (qlen / in_serv_agg) when
   re-entered mid-dequeue (e.g., under QFQ -> QFQ -> ETF or
   QFQ -> TBF -> ETF), leading to a NULL dereference in qfq_peek_skb().

Although the first issue has since been fixed in net-next by commit
23f91f156659 ("net/sched: htb: keep dequeue start in the active row"),
the second still remains. Moreover, as concluded in the earlier
discussion, ETF should not notify parent qdiscs from inside its
->dequeue() path in the first place.

Sorry for the noise.

[1] https://lore.kernel.org/r/20261104135707.725-1-me@riley.kitchen

pw-bot: reject

