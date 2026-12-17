Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527644;
	b=mDLERGnjDZCPoEMxKrln0REMQquKeJMzMGpXa0v22Ocu7IizngT5Yin/V4Vz8j6yAM06
	 KtjdDw2QNeaoSGz+Wyd33XL/WaHA9o+4uSnsZ4pVx68Imfp9WJn7zSHRmvxmg8yKKvwLP
	 XpQKFGDZkBqccWiBSaeVxi8bNugHE6rKL0QzYl2o0V4qOm/2OqIDwnB2zsg9NUlL1kcD7
	 nkXQlU5CxBH+xpKuLWuag8sppsmGC/Sx2gJ2oyiTvyl/YP/XrfnmhSDzoRxOzxcWv1BYu
	 hKRFGRwSYotpVzUxUnkm2dA5E5fpC3ze8ZnLx5j2m9Ic2yiaup3Glcm5saIxpAjZakg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527644;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=9jBVRPXWyCNo5KTa/A/0WErWH/AUYaEqW3UYMvUyALw=;
	b=UuZhE/+cAPPjvAf829UT9BrhLbVWsx6ruBTC5i0oiFGJ/8r/AFADXmF41h4lyTMU4HJu
	 qEy4dDY09hQR89ytUfy9Q2vftFaLgPKYuMA/xhlF8Ri3y2eXePUwluSBkf8tbF3bg61wb
	 NTKnxDbvHovDue6c6NJPwWenYAuXkAeJjAOh9yGku8nnB1RC3jSEfXtz9OmN5/uGb+tJ5
	 7uiQgQnvQo6m3dNsKut9f2JdafZl0UFd5XbAk/fDNBl8czyHcByZzgR9lZziYmaBl3IDO
	 y4nvx2mK1a0hOOiNJeM5YKNBNT9krtP3LoVW8ZaC9RhkzdtsfRcOV1YxOPSnPHvkk+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=hS18V6GA;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A56D606A6BF;
	Thu, 17 Dec 2026 17:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A56D606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=hS18V6GA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=9jBVR
	PXWyCNo5KTa/A/0WErWH/AUYaEqW3UYMvUyALw=; b=hS18V6GAl/VSaXKylm/ZM
	EO3nT9wfXTZuw/XPNr/wEo6kggL1XHoit8az1mIT7LkQk+S7/ZkypTy7s/PJ9pT5
	lxsBjGYCpgFI8oM7WYnVn2+0d8LUtRdnvESBNKWh9mTGc35jTbFN1LEd8XYKekIU
	rKzRNib46UZaBzzeHRZmH4=
Received: from jbt.. (unknown [183.173.30.191])
	by web4 (Coremail) with SMTP id ywQGZQCHQgBDGCRrAyfTAg--.24138S2;
	Fri, 18 Dec 2026 01:13:47 +0800 (CST)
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
Subject: [PATCH net] net/sched: sch_fq: avoid signed overflow in band credit refill
Date: Fri, 18 Dec 2026 01:13:38 +0800
Message-ID: <20261217171338.1107500-1-jbt24@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:ywQGZQCHQgBDGCRrAyfTAg--.24138S2
X-Coremail-Antispam: 1UD129KBjvJXoWxurW5XrWUKFW3WF4rWw1fCrg_yoW5Ww48pF
	Z5Z3WUKa1UGrn7Wa48Cw18ZFWUWws3Ar48Cr10v34v9w4Uu3WYvry09rW5tF9rCan7W3y3
	trWqqwn2vFsxZFJanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUm214x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8v
	x2IErcIFxwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4
	vE14v_GwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwCFI7km07C267AK
	xVWUXVWUAwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67
	AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI
	42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMI
	IF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVF
	xhVjvjDU0xZFpf9x0JU-SdgUUUUU=
X-CM-SenderInfo: hmewjko6pdxz3vow2x5qjk3toohg3hdfq/1tbiAgAEDGsjyMdsJQABsF

Commit 29f834aa326e ("net_sched: sch_fq: add 3 bands and WRR
scheduling") refills int pband->credit in fq_dequeue() with
min(pband->credit + pband->quantum, pband->quantum) using fixed weights,
and commit 49e7265fd098 ("net_sched: sch_fq: add TCA_FQ_WEIGHTS
attribute") exposes signed 32-bit weights in [FQ_MIN_WEIGHT, INT_MAX].
If pband->credit > 0 and the sum exceeds INT_MAX (e.g.
weight >= 0x40000000, or on the next refill after lowering a weight from
INT_MAX via fq_change()), the addition wraps negative and min() selects
that negative debt instead of pband->quantum, starving the band.

Since commit bc21000e99f9 ("net_sched: sch_fq: fix incorrect behavior
for small weights") resets retry = 0 whenever pband->credit <= 0,
setting all three weights to 0x40000000 with a low maxrate lets a
CAP_NET_ADMIN user (including in a user and network namespace) leave
band 0 with slightly less credit than bands 1 and 2 after dequeuing one
packet from band 0; once a second packet on that flow is throttled, at
least one band refills to <= 0 on every pass, so ++retry never exceeds
FQ_BANDS and fq_dequeue() loops forever under qdisc_lock with BH
disabled.

Clamp pband->credit to at most zero before adding pband->quantum:
min(pband->credit, 0) + pband->quantum. On refill, non-negative credit
resets to pband->quantum without overflowing and negative deficit
(<= -1) adds pband->quantum <= INT_MAX without overflowing, preserving
multi-round deficit repayment for small weights without imposing a new
UAPI upper bound on TCA_FQ_WEIGHTS.

Found by a formal verification tool under development, reproduced and
tested with a local in-kernel ARCH=um KUnit + KASAN test against
unmodified net/sched code without error injection (covering band
starvation, dynamic weight reduction, small-weight deficit regression,
and the two-packet throttled loop, which timed out in UML before the
fix); tc-testing selftests were not run.

Fixes: 49e7265fd098 ("net_sched: sch_fq: add TCA_FQ_WEIGHTS attribute")
Cc: stable@vger.kernel.org
Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
---
AI tools assisted with the local KUnit test and polishing the commit
message; I reviewed the scheduler code, the fix, and the test results.
 net/sched/sch_fq.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/net/sched/sch_fq.c b/net/sched/sch_fq.c
index a282812c19..cdddaa7823 100644
--- a/net/sched/sch_fq.c
+++ b/net/sched/sch_fq.c
@@ -767,8 +767,7 @@ static struct sk_buff *fq_dequeue(struct Qdisc *sch)
 			if (++q->band_nr == FQ_BANDS)
 				q->band_nr = 0;
 			pband = &q->band_flows[q->band_nr];
-			pband->credit = min(pband->credit + pband->quantum,
-					    pband->quantum);
+			pband->credit = min(pband->credit, 0) + pband->quantum;
 			if (pband->credit > 0)
 				goto begin;
 			retry = 0;
-- 
2.43.0

