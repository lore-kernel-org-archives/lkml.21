Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880982;
	b=N1V8QB4JrEEXmFolvrmMWEBTSqX7zTmVZL+v8fqb+9mAtF3hE8Ebscmb4z0Dhqfz4aC3
	 rmaROaMx8z/2/E8A9GssiE5AaT/STW+9hettXVkf8VBJ9+W+QIfq4jdsE9FspKr3zS3Z3
	 kN/ctTvyK4Ubd6Ost+gz6Ru5Voa280ritfBQLrwLejpt899apN/qNABihZLK4o3rNuUNa
	 jEPxfG1JuUWifE7i96KnJw2DIXCehYZruRL0RvuEfXPs+4rW3yz4rWxPyB7aeoJTqKTqO
	 CNrZg00YVZcFLUzDtRNEezGEVIe/gX+jWPeYmZDbszj57szXv+QMAD1JbgWyxWAAVYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880982;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=1OnPGetp5Ibd/EXwdWNVQQ6OcwUueF4LqxQFT/DYY1w=;
	b=a1gFauIe29goG3VRtVCzf52uWZw+/28TV9m0tdhWy6aW3V2qtXJhmTEOoZkATSmd0Qze
	 4iwnlD82jEiMvTOG+DGyg+I6XufCJU/yuWZtZr5tZNDODuSgZdKghVL1TXsDF6MT58NFt
	 FQkRRWWkvAEMy4Xk6I0Wa1pg06DxElEUMhcLnCts04VPqDy1/fubcLKOuJHYiR6B3LhVP
	 GfZd0GkNC+Fg5iu0Zh3Nnu8w4odA0m8V70N/sc9QYeFjxiPpZAyXE/1Dlc9N4P0ZcuhK7
	 vTQJTFtn3w48o4Z4NsmPwJtLuLSNaOxtGFoFKUaZkNZg4GEUdLHbMypOVNbIR+4jbVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ni0ng65p;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F525606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F525606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ni0ng65p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=1OnPGetp5Ibd/EXwdWNVQQ6OcwUueF4LqxQFT/DYY1w=;
	b=ni0ng65p1gquuJzOi8GhpkO9HXtaTykZnSHLwKANWpZD6a6hBZNlqGW5GeZzv5
	kmXcqph2u78PPhx06YLFQgiQgndaqQcMkkJbcXDz9oG2OvmDwKaXs1/bKT0TCUUr
	DGrG0b1IchMk2mV0kSRQSNWZN0aQGXSNVepGd6u4Oc06o=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgBH9x6PfClrFy2_AA--.45777S2;
	Tue, 22 Dec 2026 03:22:55 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wD3_1uMfClr+rsyAQ--.47693S2;
	Tue, 22 Dec 2026 03:22:53 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Rodolfo Giometti <giometti@enneenne.com>
Cc: linux-kernel@vger.kernel.org
Subject:
 [PATCH] pps: generators: tio: release tio->lock before hrtimer_cancel()
Date: Tue, 22 Dec 2026 03:22:52 +0800
Message-ID: <179788097201.243262.6654558425509082176@whu.edu.cn>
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
X-CM-TRANSID:Bg4BCgBH9x6PfClrFy2_AA--.45777S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxAF4kAry5uw48KrWrJr1fWFg_yoWrXrWDpa
	n2kFyftrZ8XrWvgF17JF4vqF13Cws3Wa47Cr4kG3y8ur13AFn3ta95uF1SvF4jqrWDuFsF
	qFn7trn5Cr4rZrUanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkIb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r1j6r4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62
	xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCF
	FI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF4lOx8S6xCaFVCjc4
	AY6r1j6r4UM4x0Y48IcVAKI48JMxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE
	74AGY7Cv6cx26r4xMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr
	4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXVWUAwCIc40Y0x0EwIxG
	rwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8Jw
	CI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2
	z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IUnXeOtUUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUICGspRmUE-AAAsd

pps_tio_gen_enable() acquires tio->lock via guard(spinlock_irqsave) and,
when disabling the generator, calls hrtimer_cancel(&tio->timer) while
holding tio->lock.  Meanwhile, hrtimer_callback() acquires tio->lock via
guard(spinlock).  If the hrtimer callback is executing concurrently when
pps_tio_gen_enable() cancels it, both paths deadlock on tio->lock.

Disable the hardware under tio->lock first, release tio->lock, and then
call hrtimer_cancel(&tio->timer).  Check tio->pps_gen->enabled under
tio->lock at the start of hrtimer_callback() so an already-started
callback returns HRTIMER_NORESTART without re-arming the hardware or
timer.  Serialize pps_tio_gen_enable() with a mutex (enable_mutex) so a
concurrent enable cannot race across the unlocked hrtimer_cancel().

Fixes: c89755d1111f ("pps: generators: Add PPS Generator TIO Driver")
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

 drivers/pps/generators/pps_gen_tio.c | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/drivers/pps/generators/pps_gen_tio.c b/drivers/pps/generators/pps_gen_tio.c
index c6d41fb2105f..d5ca7635dddc 100644
--- a/drivers/pps/generators/pps_gen_tio.c
+++ b/drivers/pps/generators/pps_gen_tio.c
@@ -13,6 +13,7 @@
 #include <linux/hrtimer.h>
 #include <linux/io-64-nonatomic-hi-lo.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/pps_gen_kernel.h>
 #include <linux/timekeeping.h>
@@ -45,6 +46,7 @@ struct pps_tio {
 	void __iomem *base;
 	u32 prev_count;
 	spinlock_t lock;
+	struct mutex enable_mutex;
 	struct device *dev;
 };
 
@@ -135,6 +137,9 @@ static enum hrtimer_restart hrtimer_callback(struct hrtimer *timer)
 
 	guard(spinlock)(&tio->lock);
 
+	if (!tio->pps_gen->enabled)
+		return HRTIMER_NORESTART;
+
 	/*
 	 * Check if any event is missed.
 	 * If an event is missed, TIO will be disabled.
@@ -167,21 +172,28 @@ static enum hrtimer_restart hrtimer_callback(struct hrtimer *timer)
 static int pps_tio_gen_enable(struct pps_gen_device *pps_gen, bool enable)
 {
 	struct pps_tio *tio = container_of(pps_gen->info, struct pps_tio, gen_info);
+	bool disable_timer = false;
 
 	if (!timekeeping_clocksource_has_base(CSID_X86_ART)) {
 		dev_err_once(tio->dev, "PPS cannot be used as clock is not related to ART");
 		return -ENODEV;
 	}
 
-	guard(spinlock_irqsave)(&tio->lock);
-	if (enable && !pps_gen->enabled) {
-		pps_tio_direction_output(tio);
-		hrtimer_start(&tio->timer, first_event(tio), HRTIMER_MODE_ABS);
-	} else if (!enable && pps_gen->enabled) {
-		hrtimer_cancel(&tio->timer);
-		pps_tio_disable(tio);
+	guard(mutex)(&tio->enable_mutex);
+
+	scoped_guard(spinlock_irqsave, &tio->lock) {
+		if (enable && !pps_gen->enabled) {
+			pps_tio_direction_output(tio);
+			hrtimer_start(&tio->timer, first_event(tio), HRTIMER_MODE_ABS);
+		} else if (!enable && pps_gen->enabled) {
+			pps_tio_disable(tio);
+			disable_timer = true;
+		}
 	}
 
+	if (disable_timer)
+		hrtimer_cancel(&tio->timer);
+
 	return 0;
 }
 
@@ -225,6 +237,7 @@ static int pps_gen_tio_probe(struct platform_device *pdev)
 	hrtimer_setup(&tio->timer, hrtimer_callback, CLOCK_REALTIME,
 		      HRTIMER_MODE_ABS);
 	spin_lock_init(&tio->lock);
+	mutex_init(&tio->enable_mutex);
 	platform_set_drvdata(pdev, tio);
 
 	return 0;

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

