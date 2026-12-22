Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906812;
	b=TD9STd0yb+hCXhXOLHF87zrK3x3vg780SwDMEIzg2QJdaEbaULYYI+JFmzQJPJJnrmMi
	 6Af/1jwMnondWRsinYKwJ5anAxK5Bk9pLGIpgCoYhR2XLEfSE27HaTg0tNBtU/sQ71IQ9
	 moZUyLd7efgO+lMahURV9g5zM1hf0jo0F37A7Gc+3F601N8GKkH2+a2z2hOFFNACI8ycJ
	 RcDqfXeVC8k7SieXsgwyYoh1cCpUY0Dr9MXtQRbcTVyItXitHVjjEaNRhrZ4eTu3LydLi
	 x1Ss2cugVnvvB+uGPZkTguZGat6vCp2hH0nNspS1yyR0xPJVf0PG24A7lV1Dwqm9vZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906812;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=wROSn5cLqPhxCDkeKAVkKSGFcUS0DwnqTaUha3tfXAk=;
	b=4w5bB9gekeO6mmQutzuJDW4CovAhqlOjcvltwGtwnOlRDCgBNHi19hp1WA+AMHFxnGaH
	 +ISvQRmhQVLps9E+hvDpJ8U9mrag6rXs4+AH9J1/HRmlLxPhPlA0vLzvskzPyIrqxBRiM
	 asHaTezyX9FjPVJZjg7S06lTNV7vKS1PY1CUIGVJjU37mAmMtT6Q8NuaSXpow2j6Uj1qp
	 3z8OhN19hmWNjM2kdXaAHnJ2BRYku74TcxI0Gc1ki9XF7WtfQnbQsT6nbQoxcIS8zPVhO
	 nKuv+Nv8yYaGFjJ8YAvz1WN6ygllz4LymA7ADh4RhNCuz+eEe/2pDRkMwbe20K/XaMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=HzdzYUds;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C80E606A31A;
	Tue, 22 Dec 2026 02:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C80E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=HzdzYUds
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=wROSn5cLqPhxCDkeKAVkKSGFcUS0DwnqTaUha3tfXAk=;
	b=HzdzYUdsrZnZeanSlKeTX9wtIwmhSn3d0fYAp7vyPhGR//m75lwcp3JMoDMFHY
	aSnD38kZE26IdFVOe+FwvugjprXsUpZiWSV62W5jN7OPXJ9cL3dUO/MGFCzRw1c+
	wb0FWXLRm6WH5n6N5z/x/RRUboR6wTXHFquKsdXUJmcjE=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgCHvxp34SlruB6MAA--.49111S2;
	Tue, 22 Dec 2026 10:33:27 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wDXkt104SlrqggdAQ--.53075S2;
	Tue, 22 Dec 2026 10:33:25 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Richard Cochran <richardcochran@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH] ptp: idt82p33: avoid deadlock cancelling extts_work under lock
Date: Tue, 22 Dec 2026 10:33:25 +0800
Message-ID: <179790680528.243262.10256152203091994006@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgCHvxp34SlruB6MAA--.49111S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7Ary7uFyfJrWxKryrJw4xJFb_yoW8urW3pF
	Zxtas0y3yjvFWUuwsrZa15Aa4UGws0qr1UJry8Kw1IvF1rAF1rJw1rKF4rtF1qgw4qyFW2
	qr1rAFyfWw10vaUanT9S1TB71UUUUj7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBSb7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2js
	IEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUbR6wDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQYJCGspRmURfAABsL

idt82p33_gettime(), idt82p33_adjtime(), and idt82p33_adjtime_workaround()
acquire idt82p33->lock and call _idt82p33_gettime() ->
idt82p33_extts_enable_mask(..., false), which calls
cancel_delayed_work_sync(&idt82p33->extts_work). Meanwhile,
idt82p33_extts_check() acquires idt82p33->lock, deadlocking if extts
polling runs while ToD is read or adjusted.

Use asynchronous cancel_delayed_work() in idt82p33_extts_enable_mask(),
matching idt82p33_extts_enable(). idt82p33->lock already serializes
extts_work against _idt82p33_gettime(), and
idt82p33_ptp_clock_unregister_all() performs cancel_delayed_work_sync()
outside idt82p33->lock on teardown.

Fixes: ad3cc7760dc4 ("ptp: idt82p33: Add PTP_CLK_REQ_EXTTS support")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/ptp/ptp_idt82p33.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/ptp/ptp_idt82p33.c b/drivers/ptp/ptp_idt82p33.c
index ef141311b6c3..a61fd4ce175c 100644
--- a/drivers/ptp/ptp_idt82p33.c
+++ b/drivers/ptp/ptp_idt82p33.c
@@ -327,8 +327,12 @@ static u8 idt82p33_extts_enable_mask(struct idt82p33_channel *channel,
 	if (extts_mask == 0)
 		return 0;
 
-	if (enable == false)
-		cancel_delayed_work_sync(&idt82p33->extts_work);
+	/* Callers hold idt82p33->lock, which also serializes extts_check();
+	 * final synchronous cancellation happens in
+	 * idt82p33_ptp_clock_unregister_all() outside the lock.
+	 */
+	if (!enable)
+		cancel_delayed_work(&idt82p33->extts_work);
 
 	for (i = 0; i < MAX_PHC_PLL; i++) {
 		mask = 1 << i;

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

