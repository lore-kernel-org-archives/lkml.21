Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.6.4.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818549;
	b=iMbLz693QE18vsVuIuwXM+oh89D4LGINF/9tARden99PFjqVtajAlA3rBj4jWLteKMo8
	 VzorsbeNYhavxmVWF5W4Y1VD+ELmtrh33pVLHRl1u6XZ9nJuSTPfvA8ktbBGICOa6NXpP
	 A/jnSYvPBFfODklR83a8lWuGk60qtwBFQH+IHQBw41gCu/YuXt5oqzx8iIAJRUePTVLiJ
	 I+D7U9W2kEMnlKUPZNQ5DmTe+pxal32YNJXDTH5x9CVq47p5n/ET0HIrvrBNRuc9p2BsN
	 1evPcDdgOduTvF8i1cn3VWOH71gR9PCBinOt8WGabKDiVo1iLaSkYP1iwL3b1k6CLFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818549;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=l7/Y4DTxV6BllOQWAHNhcqiKoKBJR+IUrnTc04Rnt80=;
	b=pHpaxYB69Oo6PSe8irivxrTs+K5nXNoppw+ACO5opqaio88ThX/7wEvTAoyy9TQiVvRU
	 ijN7UG87BcbT3J3yEQwMTtu4VnJRy2ebzdkhNRq7rpaxVLqVoZ9C15G6902Ek4KJpgVTk
	 0TXNLeBtOUJIYKUHv005EIqH4VKDbPDyOQ6QkbaqV2rueFjm4bFtyhxGy42XV9WOjE/9Q
	 gmoAVhfyS0nyAJMQZTVKeNeVD6VOSqYVdzAecxPxSN4huJJvR/CwQwZqzg5YbAtTb4Xsf
	 Jpw92n5lNi7GB6P7+wLZwOXa5CiLy3P6ju8vYpzPqHIBjJfYa7972jKroDV7F67VLgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=K7C2kNT4;
	arc=none smtp.remote-ip=101.6.4.71
Received: from tsinghua.edu.cn (smtp47.tsinghua.edu.cn [101.6.4.71])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 035B8606A6A0;
	Fri,  1 Jan 2027 15:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 035B8606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=K7C2kNT4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=l7/Y4DTxV6BllOQWAHNhcqiKoKBJR+IUrn
	Tc04Rnt80=; b=K7C2kNT488HzpwwvM9uQ3bLZ/JBYbEoxvwpON19A28WAWNu+bN
	1ySjygWWpbUqePjrOcTmiJ7Ryku8HEXRydstB02ADh1KXchYenpY50rY2EWKlgdx
	8363jnAs6+MGX2XfTJaLWKj9091nXc33Pd0YjZDJLoqJCivKh3vzqt8nU=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQCHWz_nyjdrU6FTAA--.3958S2;
	Fri, 01 Jan 2027 23:48:55 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Jeff Chen <jeff.chen_1@oss.nxp.com>
Cc: Francesco Dolcini <francesco@dolcini.it>,
	Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] wifi: nxpwifi: wiphy_lock deadlock in background scan stop event handling
Date: Fri,  1 Jan 2027 23:48:54 +0800
Message-ID: <20270101154854.6346-1-wang-p23@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:ywQGZQCHWz_nyjdrU6FTAA--.3958S2
X-Coremail-Antispam: 1UD129KBjvJXoWxur1DKFWUKF1rJr17ur4UArb_yoW5GFyfpr
	Waqr1aqa18tw1UWrWrZa18Ja4UWwsayrWIyr1rAryrC3WY9rn7JrsYka4ftrZ5CrZxA347
	Z3yqqa4xAa4qya7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9mb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtVWrXw
	Av7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW5WwCF04k20xvY0x0EwIxGrwCFx2IqxV
	CFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r10
	6r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxV
	W8JVW5JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F4UJwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr
	0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07b4E__UUUUU=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQETCWs204CAZQAEs1

Hi maintainers,

A static concurrency/deadlock analysis tool flagged an AB-BA deadlock in
drivers/net/wireless/nxp/nxpwifi/ (inspected on mainline commit
ec4bfec84a86), which we confirmed by manual inspection and reproduced in
QEMU. Because moving EVENT_BG_SCAN_STOPPED notification to asynchronous
wiphy_work affects failure and scan-restart semantics that depend on
firmware event ordering, we are reporting the issue first for your
guidance.

Root Cause & Locking Cycle
--------------------------
Since commit 73b01e57ed3e ("wifi: nxp: add nxpwifi driver for IW61x"),
nxpwifi_cfg80211_change_virtual_intf() runs under wiphy_lock() and calls
nxpwifi_deinit_priv_params() -> flush_workqueue(adapter->workqueue).

Concurrently, nxpwifi_main_work() executing on adapter->workqueue
handles EVENT_BG_SCAN_STOPPED in nxpwifi_sta_event_bg_scan_stopped(),
which calls cfg80211_sched_scan_stopped() and tries to acquire
wiphy_lock():

  nxpwifi_cfg80211_change_virtual_intf() [holds wiphy->mtx]
    -> nxpwifi_deinit_priv_params()
      -> flush_workqueue(adapter->workqueue) [waits for main_work]

  nxpwifi_main_work() [on adapter->workqueue]
    -> nxpwifi_sta_event_bg_scan_stopped()
      -> cfg80211_sched_scan_stopped()
        -> wiphy_lock(wiphy) [blocks on wiphy->mtx]

Controlled QEMU Observation
---------------------------
In a 5-vCPU x86_64 SMP QEMU VM (CONFIG_PROVE_LOCKING=y) on ec4bfec84a86,
an out-of-tree module (using a kprobe synchronization delay at
nxpwifi_sta_event_bg_scan_stopped()) raced nxpwifi_main_work() against
nxpwifi_deinit_priv_params() under wiphy_lock(). Lockdep reported the
circular locking dependency between wiphy->mtx and adapter->workqueue,
and both tasks blocked across our 4.5s watchdog window. No physical NXP
IW61x hardware or real firmware was tested.

Design Questions
----------------
If EVENT_BG_SCAN_STOPPED notification is deferred to a wiphy_work item
(calling cfg80211_sched_scan_stopped_locked() with wiphy_lock() held):
1. When nxpwifi_cfg80211_sched_scan_stop() fails (so priv->sched_scanning
   and cfg80211's sched_scan_req_list remain active), should any already
   queued stop notification still be delivered rather than cancelled?
2. If user space stops a scheduled scan and immediately starts a new one,
   can IW61x firmware deliver a late EVENT_BG_SCAN_STOPPED for the
   previous scan, and how should stale events be distinguished across
   scan, associate, disconnect, and interface teardown paths?

Best regards,
Pei Wang

