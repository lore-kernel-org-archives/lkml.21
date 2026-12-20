Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791844;
	b=VR/Ryu543JkrodFDeaxL9kIXsbaBBmperLfse0ECovEcBg403nt+dDtltgc23GCCfnL5
	 4scrCFjiZQLrhsPVxC4CWp7HHLiI4rBS5MQq1ACkYhHv+i6q3I1NBIuQR4p/Z+AVJPXQ0
	 MfYCyvkESidshdhbQ0RB5bdqjkBLso/mIOCB7KE8izCOgOKanJD9PGagIZ3ixi6kl3KtK
	 Y4UTgn6s1uCH+yKoR4prq1MvgdNNx9uKpSR1uWo6hXtuZ3Aa38e7Yv2bJtKnP2Kmp+Jlo
	 uTmzACWh4nY/0xaYl+Koz8J9/O3rhj2tp+kSo3OWnEJk7rv5RhcWRQTiAsPz5dmnaFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791844;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=dwJtO24Aj19FiPDZY8c+F0VXBimRbVFhEHtjQpfJ1ZU=;
	b=1Iy3HPjrAq9OpVIrt0nf71/WhsQ9VpjK7SELQDnDvTj4UlCCM0h1cl4gJqgQNvj7pTpB
	 zTZK52IO0G/k/TfjhflsHc5MUFVPapzZ8A34S5nRJURnzNPaxvL2OUD7iVJu7GWf3/dq0
	 ekvoUdbOiq2GhI9M05KTCH3DsKw+zjzKfZy8s0Y8IMGhWYw4srcCZD1dUm1w69gwFH9Xd
	 q11zvtEjw5KBqxL+duFoMTsXHOHyZebCO7YJ+kVWWlbnkgJDOfZub9n9HF8rmLzdEVZTW
	 GSwSU8JLjFKEEZhLV/5dp4f6Yk2qcAWNLAtWDnZORz40QxaRea7uwMaIgRYPpXb5/wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=CZEdVqMD;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6548F606A32F;
	Sun, 20 Dec 2026 18:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6548F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=CZEdVqMD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=dwJtO
	24Aj19FiPDZY8c+F0VXBimRbVFhEHtjQpfJ1ZU=; b=CZEdVqMD22yL/Fuy2dkuQ
	8xqZBBG3mBUBNc0q5sr1pTlcA4teHHwJS9rmV2uWD++lYyx4p0UVCE/03jGC4glp
	13+syLYRW8HxpkYI/+uDRYFj03nLzUaKuvMvf8LUla43coB4FrLKmqYg2Ugl/ttM
	IhvtNKlrqmeAUsEMVWoXKY=
Received: from jbt.. (unknown [59.66.222.18])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQAH3D9HIChrcsYHAA--.18438S2;
	Mon, 21 Dec 2026 02:37:05 +0800 (CST)
From: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Subject: [PATCH net 0/2] net/sched: sch_htb: fix deficit underflow and negative quantum
Date: Mon, 21 Dec 2026 02:36:52 +0800
Message-ID: <20261220183654.419829-1-jbt24@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:ywQGZQAH3D9HIChrcsYHAA--.18438S2
X-Coremail-Antispam: 1UD129KBjvdXoW7Jw1fKF45XFy7Jry5Jw1fZwb_yoWDurg_Zw
	1kZ34DJr1DAF4UAFW7tF18urySka17Kr17XF4qqr4qq34kKFZYqFs2grn7Xa4xWFW8tryk
	ZF1qy3WxGrsrujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbDxFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k26cxKx2IYs7xG
	6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8w
	A2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_
	Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AKxVWxJr
	0_GcWlnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
	F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r
	4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I
	648v4I1lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67
	AK6ryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AK
	xVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrx
	kI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v2
	6r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8Jw
	CI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfU1eHqUUUU
	U
X-CM-SenderInfo: hmewjko6pdxz3vow2x5qjk3toohg3hdfq/1tbiAQQHDGsnAX-iJAAAs6

In net/sched/sch_htb.c, HTB stores signed int cl->leaf.deficit[level]
and cl->quantum for each leaf class. In htb_dequeue_tree(), there are
two related bugs. First, sustained packets larger than cl->quantum can
drive deficit below INT_MIN and wrap positive, starving sibling classes.
Second, a user-specified quantum above INT_MAX turns cl->quantum
negative, corrupting deficit updates and distorting borrowed-bandwidth
sharing.

Patch 1 updates cl->leaf.deficit[level] in s64 and bounds it from below
at INT_MIN.

Patch 2 rejects hopt->quantum > INT_MAX with -EINVAL in
htb_change_class().

Both issues were found by a formal verification tool under development,
reproduced on unmodified kernels, and verified with local tdc tests and
the existing tdc htb selftests.

Baiting Jiang (2):
  net/sched: sch_htb: avoid signed deficit underflow in htb_dequeue_tree()
  net/sched: sch_htb: reject quantum above INT_MAX

 net/sched/sch_htb.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

-- 
2.43.0

