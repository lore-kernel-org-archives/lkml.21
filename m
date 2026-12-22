Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923472;
	b=qMnqysDg5HO7H1z/InzL5fJWATRLewDWi8TEQREHM5CHxvWhtu0nLRBlBGA5IH080JWy
	 4TW1H3mXanKMkrXZOZibc4bmAWeEY/pPK523z3a+63hqZFcDVIVu14qMZJ/2flJTU2LXq
	 lRusuvaa8aH+d1XqToNiEicX9Qli3R801OSbW03dcFpMAFJJrw8e3UECkxc5GCcOkwbSa
	 ZOZryCSErewIv0UerDz1+pRShj6/8ClzkZrTVPA2BPymulTkpMig5wJAcazC4/QpO61lu
	 ts+BUDQj7zjiuTKKmkB2s3k4q+fqE6gKpWzIOwLcDwLxnJF+vN2/41ThAI3us2ozv+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923472;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/7mv8Fyi3VfECFshoBROYsZAeQ7WfDBwPKKTHXpVNbM=;
	b=GpD9f59vmcqTKZXFZYi74IghKYiyo3iaGFmVK06lAwgjZVv3wwJWpgIwtOm1sKkSjF0D
	 p8T6Z/SBErtuL1FR4tYEuJS4FxTrP+Iyk4xO8Thenfx83Ey7KIedhc4kA0U93rwUNQSFQ
	 yRMegj/jF0AUSPiSnEO5+yvBLkaZ5n7vYusa3hNW72G/YAzQ6o/RKLHCsVjezMJuVa+ba
	 wkKhVWK89N/HfI1bFsRKMqht0a2zquKTmWh9DH1gDhf50MwK1k+J4R3tXs2lDNvRyAvCC
	 eZpnblQmlgBxb/qbrBNFevh4xgvLlBBK2XQE8MFZanPeutCX9i6J42nUj6ZcXD76BXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=l0kmVB43;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8734606A31A;
	Tue, 22 Dec 2026 07:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8734606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=l0kmVB43
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=/7mv8Fyi3VfECFshoBROYsZAeQ7WfDBwPKKTHXpVNbM=;
	b=l0kmVB432XvDAbujJ7Z12SbRwc/HRQSIi7YROlUTr4zZqfvj4+kySYamnv0UQR
	h6YEIk6OV1UcsWlhvqRPg+ikhtRixkQ5hvU2oWVTTYhCpRt/aBK1V02IUi8MX84+
	+3Tt/EqAiemoFt4F4UqslmsRKhLl9Sw02UGcWrmcp8t48=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgCHvxqLIipr12+MAA--.49751S2;
	Tue, 22 Dec 2026 15:11:07 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wAXDl2IIiprz5cdAQ--.39292S2;
	Tue, 22 Dec 2026 15:11:06 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Johannes Berg <johannes.berg@intel.com>, Kees Cook <kees@kernel.org>,
 Pawel Dembicki <paweldembicki@gmail.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [BUG] wifi: mwl8k: fw_mutex deadlock in mwl8k_stop() during firmware restart
Date: Tue, 22 Dec 2026 15:11:04 +0800
Message-ID: <179792346450.243262.2682197654506012207@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgCHvxqLIipr12+MAA--.49751S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxZF47JF15Gw45tFyDur45KFg_yoW5CrW3pa
	13Zw13tw1kAw12qr1UJF1xZFyUK3yUKFs8GrZ7Gr4rCFWrAF1avF4Uta4ru34Syr9xZF42
	qrWjqrWUKFsrA3JanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvFb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4AK6svPMxAIw28IcxkI7VAK
	I48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4
	xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1D
	MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I
	0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8
	Jr0_Cr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvj
	xUfeTYUUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgcJCGspRzUhHAAAsJ

Hi,

In Linux v7.4-rc4 (7cd8495c0f16), mwl8k_hw_restart_work() in
drivers/net/wireless/marvell/mwl8k.c acquires priv->fw_mutex via
mwl8k_fw_lock() and calls mwl8k_reload_firmware() -> mwl8k_stop(),
which calls cancel_work_sync() on finalize_join_worker and
watchdog_ba_handle while both workers acquire priv->fw_mutex.

1. Deadlock call paths
----------------------
Path A (firmware restart holding priv->fw_mutex):
  mwl8k_hw_restart_work()            (drivers/net/wireless/marvell/mwl8k.c:4977)
  -> priv->hw_restart_owner = current (mwl8k.c:4991)
  -> mwl8k_fw_lock(hw)               (mwl8k.c:4993 -> mutex_lock(&priv->fw_mutex) at :2169)
  -> mwl8k_reload_firmware(hw, ...)  (mwl8k.c:4996, :4998)
    -> mwl8k_stop(hw, false)         (mwl8k.c:6096)
      -> cancel_work_sync(&priv->finalize_join_worker) (mwl8k.c:4858)
      -> cancel_work_sync(&priv->watchdog_ba_handle)   (mwl8k.c:4859)

Path B1 (finalize join worker acquiring priv->fw_mutex):
  mwl8k_finalize_join_worker()       (mwl8k.c:5711)
  -> mwl8k_cmd_finalize_join()       (mwl8k.c:5725)
    -> mwl8k_post_cmd()              (mwl8k.c:2213)
      -> mwl8k_fw_lock(hw)           (mwl8k.c:2233)

Path B2 (BA watchdog worker acquiring priv->fw_mutex):
  mwl8k_watchdog_ba_events()         (mwl8k.c:3889)
  -> mwl8k_fw_lock(hw)               (mwl8k.c:3900)

If either worker is pending or running when mwl8k_hw_restart_work()
acquires priv->fw_mutex, the worker blocks in mwl8k_fw_lock() on
priv->fw_mutex while mwl8k_stop() waits indefinitely in
cancel_work_sync().

2. Why a minimal fix is non-trivial
-----------------------------------
- Simply unlocking priv->fw_mutex inside mwl8k_stop() around
  cancel_work_sync() exposes a window mid-reload where concurrent
  mac80211/driver command paths can acquire priv->fw_mutex while IRQs
  have been freed and rings are about to be torn down.
- Furthermore, re-acquiring mwl8k_fw_lock(hw) after
  tasklet_disable(&priv->poll_tx_task) (mwl8k.c:4864) cannot drain
  pending TX frames in mwl8k_tx_wait_empty(hw) (mwl8k.c:2172), causing
  mwl8k_fw_lock(hw) to fail and subsequent mwl8k_fw_unlock(hw)
  (mwl8k.c:5011, :5019) to underflow priv->fw_mutex_depth (also note
  that mwl8k_hw_restart_work() at mwl8k.c:4993 and
  mwl8k_watchdog_ba_events() at mwl8k.c:3900 currently do not check the
  return value of mwl8k_fw_lock(hw)).
- If a racing worker acquires priv->fw_mutex and calls mwl8k_post_cmd()
  after free_irq() (mwl8k.c:4853), it will also block until
  MWL8K_CMD_TIMEOUT_MS (10s) expires.

Possible fix directions:
- Cancel finalize_join_worker and watchdog_ba_handle (and disable
  poll_rx_task / poll_tx_task) in mwl8k_hw_restart_work() *before*
  acquiring mwl8k_fw_lock(hw) (or after setting hw_restart_in_progress
  so workers and mwl8k_post_cmd() exit early without blocking on
  fw_mutex or command completions), and handle mwl8k_fw_lock() errors
  consistently across callers.

I have not reproduced this on hardware; it was found by code inspection
against v7.4-rc4.

Thanks.

