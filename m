Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813984;
	b=TIIi1k//HgIePI7eqPsErBfigxhIgn7uyFXk3c6HmSqiuongjc4gCquZPatbPh3dWYIF
	 1Zqzb6JnXOnIojjNgxqP3W2PI8knGGscXcFtKqiqlPKDPjlX2fG9ptfQG4tWcBL4MoRR0
	 1L9pNPbGLVVwObcNyde7YgrfEAZxffRsAL/TIDNZ63d0KT+m68M/Wx0lclYxG66J8xcQN
	 z9eCDNJRWMna/4Q85ezlMQXHiaH8Tsop6TLUN6nbE6RJVktF3fhm1vAA7N3yjpQ8QRVhx
	 4Bu6UFrpOWPncHHUEOIX9kZCAUgQXzm4MVaPXXbSwrM2SWH80/7xDXQB+3Ns4WCxqsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813984;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=BhClU3mre/QbtvNZpcpd+SeTuWnVIRm4vI2UpZmgGNM=;
	b=ynhN12SgRm5R0jmW+xp+yQ2aretT6LuAN7Zs7oD+l4coSHhk/lO4xsyoPIVNMEqnwLYl
	 vL8LMyVCFlYCpo5hFJGYC9/VMAEoVVu9mSNgmwy5Z6DyI4h6l0WdQSrMhz2e8IOpTsbj/
	 tB19u/06GsIc2UEUYLyuzHqt1p9fEW3QN90meXsMXxKj7fWcgjN5c7enyfeZu2Zh8Zo2E
	 ffRssAtrNAhUIshylUL8viI8/gy+4KxqB3n3qIozFakxxyr5vLfiql76lcRfhqCR7PHKx
	 wrx+kL99CXcwodUeSZB7vWYlMJclsySzKtd1RRmF4IMJ7bE8pwUf4DDoKEZ/HqM6+nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=lC9ifUZ+;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67077606A683;
	Fri,  1 Jan 2027 14:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67077606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=lC9ifUZ+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=BhClU3mre/QbtvNZpcpd+
	SeTuWnVIRm4vI2UpZmgGNM=; b=lC9ifUZ+iiuAS3f7SA+cpW6TjM57iKa/AIXYq
	WmMShDhfwRBMvGsX8HZ/ibdW1MLN89LY+6r+EOEjcOi4Z4muaUrn7011zH4EbyUN
	kKN41bh782BdsWtzqNs4HVOTwqnaaDLL9zo57Bb3+S1bO7I4NA7rGebNT1Q0MfL0
	E6NGZs=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgDXhR0UuTdrI8vLAA--.62173S2;
	Fri, 01 Jan 2027 22:32:52 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.181.6.113])
	by mtasvr (Coremail) with SMTP id _____wDHAN0SuTdrZcwuAQ--.48187S2;
	Fri, 01 Jan 2027 22:32:52 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc: Willem de Bruijn <willemb@google.com>,
 MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: ti: icss-iep: avoid deadlock when cancelling
 cap_cmp work
Date: Fri, 01 Jan 2027 22:32:45 +0800
Message-ID: <179881396505.30927.3971597717022347432@whu.edu.cn>
In-Reply-To: <179879478467.8468.10726831305038035773@whu.edu.cn>
References: <179879478467.8468.10726831305038035773@whu.edu.cn>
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
X-CM-TRANSID:Bg4BCgDXhR0UuTdrI8vLAA--.62173S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxJryrWw1rGw4xCryktF1UZFb_yoW8Xr18pF
	WfJ34Yv397trW8KFZIqa18WFyrJrW8tr47GrW8Gw18Wa17CFyjgr4S93Z09Fn0vr1kJF42
	v3Zaq3y5GF18ZF7anT9S1TB71UUUUbUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBFb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAaw2AFwI0_JF
	0_Jw1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF
	0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUtVW8ZwCY02Av
	z4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwCFI7km07C267AKxVWUAVWUtwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7
	CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jlXd8UUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUTCGs2djYYYgAEs-

Hi Willem, Richard,

While double-checking after posting v2, I noticed a gap in my assumption
about ptp->pincfg_mux: unlike drivers/ptp/ptp_chardev.c, the sysfs
handlers in drivers/ptp/ptp_sysfs.c (extts_enable_store(),
period_store(), and pps_enable_store()) invoke ops->enable() without
holding ptp->pincfg_mux.

Because v2 releases iep->ptp_clk_mutex before calling synchronize_irq()
and cancel_work_sync(&iep->work), a concurrent sysfs enable can race with
a disable:

  1. Disable clears iep->pps_enabled (or iep->perout_enabled), drops
     iep->ptp_clk_mutex, and pauses before cancel_work_sync(&iep->work).
  2. A concurrent sysfs pps_enable_store("1") or period_store() re-arms
     CMP1 and sets the flag back to true.
  3. The first thread runs cancel_work_sync(&iep->work), cancelling the
     newly queued work item so icss_iep_cap_cmp_work() never advances
     ICSS_IEP_CMP1_REG0/REG1 and future compare updates stall.

A concurrent sysfs disable can also see the flag already cleared and
return early while &iep->work is still executing. The v2 commit message
therefore overstates ptp->pincfg_mux coverage.

Before I respin v3 (after the 24-hour window), would you prefer:
  1) Restoring iep->enable_lock in icss_iep.c so the fix stays
     self-contained for net/stable, or
  2) Acquiring ptp->pincfg_mux in ptp_sysfs.c (separately or together
     with the driver fix)?

Best regards,
Keqin Zhang

