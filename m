Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818152;
	b=oYVssh447sOcw41bd/3a9W8koqQzPdLsqSBZQKfpTYXN+Aka8+HyYc6O7dz9Vpc51R4D
	 9Yudn0u84KAkOauvgEkEjutm7t9nVkXCdfFSgaLUn2Elql/t6N0jAe5CwJsFvia/wqrEh
	 hhb/QL4XjJhZVWyKzNQpDiwNZ/RwnZUmL3McXbL0Rd9dGaSvsa0GxpbM/n1eFdB2smA4/
	 TnSLc/uOYt2pXoxC5D26cerzfqgS2wdEl48oH/ACnlPsBsW9BAhoGiDK7cv7/CAx4nQf6
	 fhUqXZn1yNcPWsXIBobFD9fTCcGoHvIFh5SqSCy2MfN2SIXs1BDgv1zSCF4pdkjmmBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818152;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=aUaPfGJUvOdzxVT+pHOWllKmDZFSmGBmvtcuz8cV0/M=;
	b=iE0GE+UcAZNPOkWMjM6fPeEW0/o7ZT3fTrA87A27A7Jdtpe1l3kI1/lXqCgxYp+nxhtN
	 mBRZj3fmYlZgJ7CwNhzEXF0z5ae3WNDn9K4nevv+hlcjblw2s+T4oYIAs7HrQ5dql5oGo
	 +sfWibJXqMaMuvjhFxnUtqg/9AbcN3C1IliFA+hnmwAbM/A7a9177pzDUKCOyjogI7cVT
	 dL09MkUL9s1xJeDULjhmiOdiJKEeCNHrKORJdMllmJUEcVadz5YeFzBl/dG584RLdaGdf
	 NWOQjZWFqzEVoM77DyaKlhbdz+93UEvYcF13r1v74vOpbSIx1BGTjHLuD9effcWS5gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE87606A31F;
	Fri,  1 Jan 2027 15:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE87606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAB32EFjyTdrgZOWAQ--.28048S2;
	Fri, 01 Jan 2027 23:42:27 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,linux-kernel@vger.kernel.org
Subject:
 [PATCH] wifi: cfg80211: add smp_mb() before wake_up_var() in wdev_put()
Date: Fri, 01 Jan 2027 23:42:27 +0800
Message-ID: <179881814708.715276.4332065934513149466@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowAB32EFjyTdrgZOWAQ--.28048S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ArW7CrWxKFyfZrWxWFyDKFg_yoW8ZFWkpr
	yruF9Yqr1rGF48Zr4rJ3W7WFyrZF1YyFZ3urW0k3y3Wr98Jw1rtr15KFyjyryrtFZYy398
	Zw4UXrWFkFWq9aDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUv0b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xS
	Y4AK67AK6ryrMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I
	8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXVWU
	AwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x
	0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_
	Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5
	Aku3UUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

wdev_put() calls wake_up_var(&wdev->refcnt) immediately after
refcount_dec_and_test(&wdev->refcnt) returns true. Unlike
atomic_dec_and_test(), refcount_dec_and_test() performs
atomic_fetch_sub_release() followed by smp_acquire__after_ctrl_dep()
(dmb ishld on ARM64, fence r,r on RISC-V), neither of which orders the
store of 0 before waitqueue_active() inside wake_up_var().

When _cfg80211_unregister_wdev() tears down a pure wdev (!wdev->netdev)
while holding RTNL and rdev->wiphy.mtx, it can enqueue in
wait_var_event(&wdev->refcnt, !refcount_read(&wdev->refcnt)) and sleep
in TASK_UNINTERRUPTIBLE after wdev_put()'s waitqueue_active() check
returned false. With refcnt already at 0, no further wdev_put() runs,
hanging unregister indefinitely while holding RTNL and wiphy.mtx.

Add smp_mb() before wake_up_var(&wdev->refcnt) in wdev_put(), as
documented above __wake_up_bit() in kernel/sched/wait_bit.c.

Fixes: 13c20e8be327 ("wifi: nl80211: prepare for unlocked wdev-only ops")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Verified against torvalds/linux 4282ca8931bb and checked under an
AArch64 ordering model (before: missed wakeup reachable; after:
prevented). Not reproduced on ARM64/RISC-V hardware.
diff --git a/net/wireless/core.h b/net/wireless/core.h
index ef1a428..b00af8f 100644
--- a/net/wireless/core.h
+++ b/net/wireless/core.h
@@ -283,8 +283,15 @@ static inline void wdev_put(struct wireless_dev *wdev)
 {
 	if (wdev->netdev)
 		dev_put(wdev->netdev);
-	else if (refcount_dec_and_test(&wdev->refcnt))
+	else if (refcount_dec_and_test(&wdev->refcnt)) {
+		/*
+		 * Order the refcnt drop to zero before waitqueue_active() inside
+		 * wake_up_var(); pairs with prepare_to_wait_event() in
+		 * _cfg80211_unregister_wdev().
+		 */
+		smp_mb();
 		wake_up_var(&wdev->refcnt);
+	}
 }
 
 static inline bool cfg80211_has_monitors_only(struct cfg80211_registered_device *rdev)

