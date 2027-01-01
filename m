Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818532;
	b=b+NybCUn1Xpx61D7SJAyBR96C82b0VNEtVncqcBKmF5m5zosGu+avOD0KBGRoau45A8f
	 +8XfGWCOLnvMfDmyrRSpASy0e7o1N63Cti696mkrl8EdUgtGyk6pLJXu6W5BecOQvUrDL
	 Hr+NjomjH2MeB3iy93JV6lfA5hB3y1I7UqsKVas1rmWvaYC913xQrxetatvh5zDMscVwa
	 PM9WWpJltuVNHAUTOzNPBbVqZpPS+QWPX7JHmvVUyh3SOqyPe4AcB6bG4IDZkpIdPRmDZ
	 vJJBM+T8aDrdKeczRL5NlEnZkRgN3t9x6tmI3CUkyWLFFV3+q8libP/mJtMbXMYwNEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818532;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=QZVCQleNV8ohMN+oXVuZxLLXqrm74swjXE/NvnE9sdY=;
	b=JNSAZ64L7/KeIf13T7taQjb8wc0ha5nBhcAjkEwsvcODWYTI7jKSTfAkLjIfWROv7eBp
	 QjDTKm6TH5MZYaXn6s7lmD5Wer5VbcE6nJR84zFODvr8DJO1g8sCXRzKsjUaEEj7NoMoG
	 pq6c6gbcwxS5d4EkQrL+xBPTZs6AiZyxsGkSfDOVi0tR68Rm1xoFba9dvxc5GfhbdRIe3
	 jtnl0l4o9+zAWdgRj+p+rMMa8PlEVJzTOYbnLB730A/g65zE21xmt67NW3SzOV4ZWldiB
	 0IVhKtleT+uPRDK4nkC05tcGJagRTy5oYjH9R88OBmb+97orfNHsY/95kcCQdE5yRkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b="R4/m/63X";
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F2FA606A696;
	Fri,  1 Jan 2027 15:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F2FA606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=R4/m/63X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=QZVCQleNV8ohMN+oXVuZxLLXqrm74swjXE
	/NvnE9sdY=; b=R4/m/63XuGaCxDvlrh1tpMp9X17HJ7qtz/m31sPQEHLQ+qchdH
	VL8i3sJN+P0Ba5JwcAoL1NFAcbfuBnuMK4Nox0RGmA3upk63RWP92e9FDalx/fRu
	t5sGB8KlukV78iCcirtRE9oGIIlzANSmdmN9W2/No7erQ2ho+lvSD+VPg=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web2 (Coremail) with UTF8SMTPA id yQQGZQDHIbfbyjdrNj41AA--.14318S2;
	Fri, 01 Jan 2027 23:48:44 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Jacobs Wu <jacobs.wu@mediatek.com>,
	Stella Liu <yu-ching.liu@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] wifi: mt76: mt7925: wiphy_lock deadlock between ieee80211_stop_device() and mt7925_nan_deferred_work()
Date: Fri,  1 Jan 2027 23:48:43 +0800
Message-ID: <20270101154843.6246-1-wang-p23@mails.tsinghua.edu.cn>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:yQQGZQDHIbfbyjdrNj41AA--.14318S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJrW5Cw4rKw4UGrWDtw4xWFg_yoW8Kr13pF
	Waq3y7K3yUGw1UZrWUJr4UXFWUuw4UGF43Ar18Wr1fC3WayF1xXw1jkFyfta45CrZ7A3yx
	uFWkJ3s5ArWj9a7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtVWrXw
	Av7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	M4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwVW5Ww
	CF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j
	6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64
	vIr41lIxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_
	Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42
	IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUk0D7DUUUU
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQETCWs204CAZQABsw

Hi maintainers,

A static concurrency/deadlock analysis tool flagged an AB-BA deadlock in
drivers/net/wireless/mediatek/mt76/mt7925/ (inspected on mainline commit
ec4bfec84a86), which we confirmed by manual inspection and reproduced in
QEMU. Because fixing all cancellation points touches shared mt792x code
as well as both PCI and USB teardown paths that we cannot exercise on
real hardware, we are reporting the issue first for your feedback.

Root Cause & Locking Cycle
--------------------------
Since commit 86bd20cb500a ("wifi: mt76: mt7925: support deferred NAN
schedule update and cluster events"), mt7925 queues
dev->nan_deferred_work onto mac80211's local->workqueue via
ieee80211_queue_work(), and mt7925_nan_deferred_work() acquires
wiphy_lock(dev->mt76.hw->wiphy).

However, mac80211 flushes local->workqueue while already holding
wiphy_lock() in ieee80211_stop_device() and __ieee80211_suspend():

  ieee80211_stop_device() / __ieee80211_suspend() [holds wiphy->mtx]
    -> flush_workqueue(local->workqueue) [waits for nan_deferred_work]

  mt7925_nan_deferred_work() [on local->workqueue]
    -> wiphy_lock(dev->mt76.hw->wiphy) [blocks on wiphy->mtx]

Controlled QEMU Observation
---------------------------
In a 5-vCPU x86_64 SMP QEMU VM (CONFIG_PROVE_LOCKING=y) on ec4bfec84a86,
an out-of-tree module raced ieee80211_stop_device() against
mt7925_nan_deferred_work() queued on local->workqueue. Lockdep reported
the circular locking dependency between wiphy->mtx and local->workqueue,
and both tasks blocked across our 4.5s watchdog window. No physical
MediaTek MT7925 PCI or USB hardware was tested.

Design Question
---------------
Converting dev->nan_deferred_work from struct work_struct to struct
wiphy_work (like dev->reset_vif_work) would keep the NAN work off
local->workqueue. mac80211 would still flush that queue under
wiphy_lock(), but the flush would no longer wait for the NAN work.
Could the maintainers advise which layers should own wiphy_work_cancel()
and pending-flag clearing across mt7925_stop_nan(),
mt7925_remove_interface(), mt7925_stop()/mt7925u_stop(), PCI
unregister, and shared mt792x USB disconnect?

Best regards,
Pei Wang

