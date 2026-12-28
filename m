Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491125;
	b=FFepKtvhDd2AAub9XcGWmtmF9AShk2ckJkdCpKxTNUFXRtU4+T2NXnuy4MGLelz+fFuT
	 om/3oxSoRY/UZJAfpDUwsxX/1pu19zw0oazwG2YlZ2DufMYeP1boixu0rJKtINJFjfwXn
	 6GYNsjpHNbUovnNM6ETidusbi92fRmDfTwNvDU37rO1tQxiH7cu6rkVgZXf3CZQNvmVCI
	 b5jNIW17LSWuqUiEBhmQcinCPvHrBCoiDh7rpfJAIugBX601HeAvYy6LwOULE4Ac/IkoC
	 qXh90/5eBeSaxZB8hOZy8yJyTo9+FS8tCXTAIwAyoHoMlKtUHSkZYPTO87KMZ7+uRfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491125;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=cGU16A/U/9HeHYbKSEyXeSgHnM4oPhPiSonVSePqACg=;
	b=BzErUpRI8KPgBY4hhn641v487gUIWu1xU5YWojaoeEuS+s9bfe1B80kolKnL8cQXGQhK
	 qXex+MZJN++Gra6nDHCjx37g/YPtGNLUffYe+zLZJkjiJbp1lh+GU6ZkK/qcexA9pZ2o/
	 3/qRkW94Un5xcnYbxCCWSMa9XyuwvwGJrnQY6qfOoX3Vs2RMLZ0tHD+PPzC0+imFNMiko
	 72DGQGh16CcJ5C4VIhrNXWf6d34ohTjNDk867lYydBmCYEMh0Q3XgKa8ZXFc30eMb4f0B
	 RoeVKGjVxcYVapvdMXzzN33x1BXlGxMK49SSS9Zq92MIgPgC2asdej7DXoAUzpvVztg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b="As/juIVq";
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69B5B606A31F;
	Mon, 28 Dec 2026 20:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B5B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=As/juIVq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=cGU16
	A/U/9HeHYbKSEyXeSgHnM4oPhPiSonVSePqACg=; b=As/juIVqwn86fKfDkc+HV
	qGOBntqoatsqOOmt/mFthLkXnXaWBvKAEgHewD9nv3qXRysUxQQTpIeq5SKB/ZlC
	Hx2k5Xh834O1j4l7L8m4oqu6rkJg6t0vYNOnzE0wI2IovosWMcHBo36goG1NFJya
	ACgdU+CJsP36ZvdkUvh2kw=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQAXnLfxyzJraA9TAA--.37221S2;
	Tue, 29 Dec 2026 04:52:01 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: Felix Fietkau <nbd@nbd.name>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] wifi: ath9k: Avoid waiting for the no-stomp timer under sc_pm_lock
Date: Tue, 29 Dec 2026 04:51:50 +0800
Message-ID: <20261228205150.69552-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:yAQGZQAXnLfxyzJraA9TAA--.37221S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Ww17WFyxAw4kKr4rKw47XFb_yoW8Xr45pr
	Wrua13Kr4UXw48JrWIvrs7CFyrJan3Xry5CF18t3y3urs5WFyFyFWfGFyqgFZFkF4xWF9I
	vw4Utw45JFZY9rJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvab7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1q6r
	W5McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc2xSY4AK67AK6F1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2
	IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v2
	6r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2
	IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv
	67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyT
	uYvjxUVH7KDUUUU
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/

When the last power-save user releases its reference and the device
can enter network sleep with Bluetooth coexistence enabled,
ath9k_ps_restore() stops the no-stomp timer under sc_pm_lock.

The timer callback takes the same lock in ath9k_ps_wakeup() and
ath9k_ps_restore(). Waiting for it under the lock can deadlock
against a callback on another CPU. The callback can also end up
waiting for itself if its own restore enters network sleep.

Use timer_delete() in this path. An in-flight callback balances its
own power reference and does not rearm itself. The pause path still
drains the periodic timer and the no-stomp timer synchronously.

Fixes: 168c6f89a27b ("ath9k_hw: use a software timer for btcoex no_stomp_timer")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
 drivers/net/wireless/ath/ath9k/gpio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath9k/gpio.c b/drivers/net/wireless/ath/ath9k/gpio.c
index d525d8ef9369..949d97b19ce6 100644
--- a/drivers/net/wireless/ath/ath9k/gpio.c
+++ b/drivers/net/wireless/ath/ath9k/gpio.c
@@ -336,7 +336,7 @@ void ath9k_btcoex_stop_gen_timer(struct ath_softc *sc)
 {
 	struct ath_btcoex *btcoex = &sc->btcoex;
 
-	timer_delete_sync(&btcoex->no_stomp_timer);
+	timer_delete(&btcoex->no_stomp_timer);
 }
 
 u16 ath9k_btcoex_aggr_limit(struct ath_softc *sc, u32 max_4ms_framelen)

