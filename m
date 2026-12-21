Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873342;
	b=oUvmOBNplxsl8IBmNLGdX/cFIfXvCP1p2PQqmIUb0mKp8GCQ0at7elpme7GCAI+s+hYl
	 rW1yUXsNpw6ve9U137dCJEaOs9k+GGEeoY/UxN2ob20EOdH7sKHycbn3xn3SdZGgr2ben
	 EOZusjj53HdUIzfiZArPnoD1xbFoslxiGMfK9u4bzqqjoD3mbGfCksE1iuAVu3t+Q9EHR
	 hORty7tP3+0XCQrppy/oGEOkQjLtPsIE7xWI7834pOcJZLVkjgnqAY1V5t5+uiNFNi1D4
	 1ObIpf+2pqRd+gHk5PZT03uf0qZ9wEZiD4DfKxznxj0+MAt4YHi55MrqTtKUxKT4TtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873342;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=WtdgntUTSxaWGuNgTkhCO06JIZNQnwW4s17Bv1Ff87Q=;
	b=CfTOtMZn0l8rmpzmeMdGuU90yXDx89jxUdjnZiEgtjlbd8fAmwt+akShdVoCplrBo9cs
	 hrhIc5xIi5rv8YXXOX/7JfficxtfvT0lu2mFUQrOdyl47zyHIgBVeBrG6FkIe6czMd+CJ
	 XlLS9Wb+KXC5dsHTXCldSL4fjAPSb+ZimjRySLFvzH5cjR3niBQ95ehha3O/c4p/UYmLd
	 o8uvVqlOdlmnockr7A5GyaabQ60brION5joiTDPzsVZcq8pO1il4n+sT9JdAQuGPzXWOy
	 Y7XQedU4ziAGiDk5v2XJ0bSznm6hYpE4jNYRslCD5Pl/HsiAoOLZydhssr16NFynwcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=DD7Etimn;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E297160A2612;
	Mon, 21 Dec 2026 17:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E297160A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=DD7Etimn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=WtdgntUTSxaWGuNgTkhCO
	06JIZNQnwW4s17Bv1Ff87Q=; b=DD7EtimneWZXFy6B1FzJScClRlC1LFPNTuXYC
	OXM/myHfKBZHLox+8HLowkn5T/dzgYLURZungvmoJIgU8HSn96AuXLwhcYwl529U
	zHee7kkqb1TIbm7d6H95+/Iddw2SL2i1geDuihyREcidDD+Y15a9rkFBpwiN+yJo
	lWkdRo=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgD36CC8XilrswO_AA--.64717S2;
	Tue, 22 Dec 2026 01:15:40 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.96.153])
	by mtasvr (Coremail) with SMTP id _____wAXxFm0XilrSFcyAQ--.47500S3;
	Tue, 22 Dec 2026 01:15:39 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [BUG 1/2] wifi: wil6210: rtnl_lock deadlock in wil_enable_tx_key_worker()
Date: Tue, 22 Dec 2026 01:15:32 +0800
Message-ID: <179787333287.243262.9806983475023646317@whu.edu.cn>
In-Reply-To: <179787333287.243262.15676401949095745685@whu.edu.cn>
References: <179787333287.243262.15676401949095745685@whu.edu.cn>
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
X-CM-TRANSID:Bg4BCgD36CC8XilrswO_AA--.64717S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxGw1kZrWxuryktFykXr1fJFb_yoW5AF1DpF
	4fGF4Iy3y8Jw1UXrsrWF10y340yw18KF1UJrn7Gay8Wr4DAr1fta4rtFWF9ry3KFy7Aa12
	yr48Ga9rKr4DJFJanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvlb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62
	xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCF
	FI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF4lYx0Ec7CjxVAajc
	xG14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE-syl
	42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4IE7xkEbVWUJV
	W8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF
	1VAFwI0_Jrv_JF1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6x
	IIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvE
	x4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvj
	DU0xZFpf9x07jGCJQUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQYICGspRmUDAQAAsk

Hi,

In Linux v7.4-rc4 (7cd8495c0f16), wil_enable_tx_key_worker() in
drivers/net/wireless/ath/wil6210/txrx.c executes on wil->wmi_wq and
acquires rtnl_lock(), while both wil_fw_error_worker() and
wil_vif_remove() synchronously drain enable_tx_key_worker / wil->wmi_wq
while holding rtnl_lock().

1. Deadlock call paths
----------------------
Path A1 (firmware error recovery holding rtnl_lock):
  wil_fw_error_worker()     (drivers/net/wireless/ath/wil6210/main.c:564)
  -> rtnl_lock()            (main.c:564)
  -> mutex_lock(&wil->mutex) (main.c:565)
  -> __wil_down() / __wil_up() (main.c:575-576, :583-584)
    -> wil_reset()          (main.c:1672)
      -> flush_workqueue(wil->wmi_wq)

Path A2 (VIF removal holding rtnl_lock):
  wil_if_remove()           (drivers/net/wireless/ath/wil6210/netdev.c:548)
  -> rtnl_lock()            (netdev.c:556)
  -> wil_vif_remove()       (netdev.c:494, :558)
    -> cancel_work_sync(&vif->enable_tx_key_worker) (netdev.c:541)

Path B (worker on wil->wmi_wq acquiring rtnl_lock):
  wil_tx_complete_handle_eapol()
    -> queue_work(wil->wmi_wq, &vif->enable_tx_key_worker) (txrx.c:866)
  wil_enable_tx_key_worker() (drivers/net/wireless/ath/wil6210/txrx.c:801)
  -> rtnl_lock()            (txrx.c:808)

If wil_enable_tx_key_worker() is queued or begins executing while
wil_fw_error_worker() or wil_vif_remove() acquires rtnl_lock(),
wil_enable_tx_key_worker() blocks on rtnl_lock() while Path A waits
indefinitely in flush_workqueue(wil->wmi_wq) or
cancel_work_sync(&vif->enable_tx_key_worker).

2. Why a minimal fix is non-trivial
-----------------------------------
Simply replacing rtnl_lock() in wil_enable_tx_key_worker() with
wil->eap_lock is not sufficient on its own:
- wil_enable_tx_key_worker() calls wil_find_cid_by_idx(wil, vif->mid, 0)
  (txrx.c:816) and reads wil->sta[cid].addr (txrx.c:824); wil->sta[cid]
  state is updated by wil6210_disconnect() / wil_disconnect_cid_complete()
  (main.c:272-273) under wil->mutex, not under wil->eap_lock, and
  wil_rx_handle_eapol() (txrx.c:885-886) updates vif->ptk_rekey_state
  without wil->eap_lock.
- In wil_vif_remove() (netdev.c:520-541), wmi_port_delete(wil, vif->mid)
  runs at netdev.c:523 *before*
  cancel_work_sync(&vif->enable_tx_key_worker) at netdev.c:541, so if
  wil_enable_tx_key_worker() drops locks before calling
  wmi_add_cipher_key(), it can issue WMI_ADD_CIPHER_KEY_CMDID after the
  VIF port has been deleted or while wil_reset() is resetting firmware.

Possible fix directions:
- Cancel enable_tx_key_worker (after stopping TX/EAPOL rekey arming)
  before wmi_port_delete(), and protect wil->sta[cid] / rekey teardown
  with a consistent lock or fwready/removing guard that does not invert
  with rtnl_lock() or wil->mutex.

I have not reproduced this on hardware; it was found by code inspection
against v7.4-rc4.

Thanks.

