Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891317;
	b=3JFf9fBOz3TU6tUOFxoP8C2piPbmYqvPqk5l9YnAeana70/lCcxq9IirhEyQaGG+MBWL
	 gRy8RGw7Nwoh6Q4UXabVIBUwHJLLhwgJwcElU0ebE+bXRBH8wHeGD4atW7QAGmS4WAjVY
	 EUz3kSwvD+bmeWhkDPAVd6q0BCp5uGIdN2o3KJeK1PpeiHPTxGfrlYgA8fNlFIoJGsWzP
	 43zxvsDTKsHXeVnFxOShNgAAKgqunjpz3QfHt33MQ85OBlL7Y+gEx7iz1lIpcIcboPl9v
	 5OG8ALE3OL1uAATXlBXqvD6CL9e5MRZYCe7KL6UoDZJV/f6w38+hRu1fDCZGve90Oew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891317;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/qT5LtvwMp2PpGqJXECdQnK6JqeKnr6cxCRN1m+1Rj4=;
	b=I0TF69yKsSmaAF3Uo50bczcnTh/7LSz1O0t2zFz/Lx8cWLD6USAh8uiC4nR5SpXAtDqp
	 oD4YnebTbb0UAg1YrcGGSTA5NlgpzPy+7B1oAVP0oVEOLZXN3zoQCNoQKHoUvZYUw2PeG
	 9yZbVyCMeVjcPVobp8ld4/g3JbPyqfr9DLRPGOKVaJbo+IQmPk9/CzLLhl6e0VxeRtBWv
	 vT79t3g7/9dtvHbIFSLM16YDDBm4jeWnm6szHkMd72xGp3FoLX1vIi9cSncAIMmKybrsi
	 XPK7jaqCWJ519Fk+l5IQWFTW8FigPIo/9TEwly2W8Af3XAOEQetP+hOY41bnsG1ryHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Or3jQGyt;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D887606A337;
	Mon, 21 Dec 2026 22:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D887606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Or3jQGyt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=/qT5LtvwMp2PpGqJXECdQnK6JqeKnr6cxCRN1m+1Rj4=;
	b=Or3jQGytsqb+1yC+Z1jHqiTfTeu8e2loJPUmcA2YBeI0FmpAOWJZmpxLP0Ab+w
	Ro5xyY3k5v8ulEKV1aEaufr4oFTQDX1lCAhA8TpIDUBpOyXvhFO/e4dWjMEyhpub
	YWId+/cdEL9U7EOZjU28e60GR8EbGOBNhCGezL2THcaFo=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgBH9RzwpClr72G_AA--.13061S2;
	Tue, 22 Dec 2026 06:15:12 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wDHyPzupClr6ywzAQ--.20098S2;
	Tue, 22 Dec 2026 06:15:11 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Kees Cook <kees@kernel.org>, Roopni Devanathan <quic_rdevanat@quicinc.com>,
 Ingo Molnar <mingo@kernel.org>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH] wifi: ar5523: avoid cancel_work_sync(&ar->tx_wd_work) under ar->mutex
Date: Tue, 22 Dec 2026 06:15:11 +0800
Message-ID: <179789131110.243262.11810146083055414410@whu.edu.cn>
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
X-CM-TRANSID:Bg4BCgBH9RzwpClr72G_AA--.13061S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxWr1xKFy3tF4fGr4xZr4fXwb_yoW5Cry8pF
	WFqrZFqw48Xry0q398WFs5Za95Gw1qkFyUur4YqayruFs7Jr1YqF10kFWIgF1DJFnrAa1a
	vr4UZrW3Aa1j9rJanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9ab7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAaw2AFwI
	0_Jrv_JF1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCE
	c2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r
	4xMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCY
	02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4
	IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1r
	MI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJV
	WUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j
	6r1xMIIF0xvEx4A2jsIE14v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJr
	UvcSsGvfC2KfnxnUUI43ZEXa7IUjn2-UUUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYICGspRzUG6gAAsY

ar5523_stop() acquires ar->mutex and calls
cancel_work_sync(&ar->tx_wd_work).  Meanwhile, ar5523_tx_wd_work()
unconditionally acquires ar->mutex to reset the target, deadlocking
whenever the TX watchdog work is running or queued while ar5523_stop()
holds ar->mutex.

Clear AR5523_HW_UP and stop tx_wd_timer under ar->mutex as before,
prevent tx_wd_timer re-arming once AR5523_HW_UP is cleared, and move
cancel_work_sync(&ar->tx_wd_work) after mutex_unlock(&ar->mutex) in
ar5523_stop().  Have ar5523_tx_wd_work() bail out if AR5523_HW_UP is
cleared so a racing worker exits without resetting the stopped device.

Fixes: b7d572e1871d ("ar5523: Add new driver")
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

 drivers/net/wireless/ath/ar5523/ar5523.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ar5523/ar5523.c b/drivers/net/wireless/ath/ar5523/ar5523.c
index 66ac396858a5..84fd1e30d5b0 100644
--- a/drivers/net/wireless/ath/ar5523/ar5523.c
+++ b/drivers/net/wireless/ath/ar5523/ar5523.c
@@ -870,7 +870,9 @@ static void ar5523_tx_work_locked(struct ar5523 *ar)
 		spin_lock_irqsave(&ar->tx_data_list_lock, flags);
 		list_add_tail(&data->list, &ar->tx_queue_submitted);
 		spin_unlock_irqrestore(&ar->tx_data_list_lock, flags);
-		mod_timer(&ar->tx_wd_timer, jiffies + AR5523_TX_WD_TIMEOUT);
+		if (test_bit(AR5523_HW_UP, &ar->flags))
+			mod_timer(&ar->tx_wd_timer,
+				  jiffies + AR5523_TX_WD_TIMEOUT);
 		atomic_inc(&ar->tx_nr_pending);
 
 		ar5523_dbg(ar, "TX Frame (%d pending)\n",
@@ -917,12 +919,16 @@ static void ar5523_tx_wd_work(struct work_struct *work)
 	 */
 
 	mutex_lock(&ar->mutex);
+	if (!test_bit(AR5523_HW_UP, &ar->flags))
+		goto out_unlock;
+
 	ar5523_err(ar, "TX queue stuck (tot %d pend %d)\n",
 		   atomic_read(&ar->tx_nr_total),
 		   atomic_read(&ar->tx_nr_pending));
 
 	ar5523_err(ar, "Will restart dongle.\n");
 	ar5523_cmd_write(ar, WDCMSG_TARGET_RESET, NULL, 0, 0);
+out_unlock:
 	mutex_unlock(&ar->mutex);
 }
 
@@ -1077,10 +1083,11 @@ static void ar5523_stop(struct ieee80211_hw *hw, bool suspend)
 	ar5523_cmd_write(ar, WDCMSG_TARGET_STOP, NULL, 0, 0);
 
 	timer_delete_sync(&ar->tx_wd_timer);
-	cancel_work_sync(&ar->tx_wd_work);
 	cancel_work_sync(&ar->rx_refill_work);
 	ar5523_cancel_rx_bufs(ar);
 	mutex_unlock(&ar->mutex);
+
+	cancel_work_sync(&ar->tx_wd_work);
 }
 
 static int ar5523_set_rts_threshold(struct ieee80211_hw *hw, int radio_idx,

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

