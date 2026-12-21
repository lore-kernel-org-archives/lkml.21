Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873347;
	b=3Y36clOVx22AFjlLOEYx5nbegyLMolK6bRJm2Mg3lA/MXhIzGYPb7gH/Q5sNyTZzbOBi
	 U77t3At7NCFoxVypHgb/bBBPE9GRhNZra6oG05zMqm1FZxIlpxLrc/i0onkhcOxJ+xxm8
	 as+qpugyXOscg7lTpSkHBooFdt/NjROnW03ZGRKc18aWlesitVMsn6NW7nENjutDx8JwN
	 7fr1d/JbbIEd6MlCQUR/KMSyBF0ZXAn8K4lAYtKzSYLxqeLT8672cFoL+X8LvhkwYw0xX
	 2DQPRs1aHpNeWj+JDg7VNK+8KbLoLZ+lbkxJ5MoZpaodviBUFMNscrs8/Iz0DTE8AcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873347;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=RuAzIGCCx5XWBhzO8JXqacsBI53NOg2CP2Evzro4WGs=;
	b=avaWay6soO1smxsqJsMfJlwQsUJobRwF+gANJywFbZ+A4vYUlwuLr2CaTK2o8YNRVcGU
	 ny4jC9cStBp/2LemdNqDXSWrT4tOEHnd9Pnj5S+ggX8dh3N9S19/e+O/7Z/+R1nVJLYLg
	 cB4xfkq06h9+xRULj/EmG9vJfB8R8t3zngxlhbFCdLC3ICWh+TPfOi/kwAn0Rlue+v7Uk
	 Hkrbg9dGNQwcwu5+aNEHaSuGvZTlVOGYRWJgZLjzsKRTXXFklpDJ6LX1fAnj3E/hWMamo
	 xk6v6OWsw+h9gWVyHhuvJxmWsQAXgujtmbR/i5Tdcmgul/rtvY7r+OyXySYU4/rUmxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=OoUyrFB9;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11C5A607351A;
	Mon, 21 Dec 2026 17:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11C5A607351A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=OoUyrFB9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=RuAzIGCCx5XWBhzO8JXqa
	csBI53NOg2CP2Evzro4WGs=; b=OoUyrFB9wocFnBHTJ4dAsPrPZUJwKBW/1HXfz
	Xlz2QZT/HQW/+pM5hD7eMS7AnaPpOAleaGmIKoOyaDGOkDEz7+Atr4WzzHZEHXOU
	CgOafsxHI5a7tiyNPevjc1xaMPaTieyHuMWV8pBUR4cy31JCAju3DWXIO+SYnywk
	Z/lQpk=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgAXDRjBXilraI6LAA--.36867S2;
	Tue, 22 Dec 2026 01:15:45 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.96.153])
	by mtasvr (Coremail) with SMTP id _____wAXxFm0XilrSFcyAQ--.47500S4;
	Tue, 22 Dec 2026 01:15:45 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [BUG 2/2] wifi: wil6210: report wil->mutex/rtnl_mutex ABBA in wmi_wq
Date: Tue, 22 Dec 2026 01:15:32 +0800
Message-ID: <179787333287.243262.15601049392193710170@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgAXDRjBXilraI6LAA--.36867S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxJw4UKFWrGrWxXrWrXr4DCFg_yoW5ury3pa
	yftrs7tw48JryUZw4UXF17Zry0v348KFZxJr1kGF4xWFs8AFyay3WUtFyF9rWfKFyUZ3yY
	va1xWr43ZayDtFUanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvlb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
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
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQYICGspRmUDAQABsl

While auditing wil->wmi_wq synchronization in
drivers/net/wireless/ath/wil6210/, we found a lock-order / TOCTOU
deadlock between wil_reset() and wmi_event_worker() running on
wil->wmi_wq (verified on v7.4-rc4, commit 7cd8495c0f16).

Summary
-------
wil_reset() flushes wil->wmi_wq while callers hold wil->mutex (and in
wil_fw_error_worker(), rtnl_lock() -> wil->mutex).  Meanwhile, WMI
event handlers executed by wmi_event_worker() on wil->wmi_wq perform a
lockless check on wil_status_resetting / wil_status_fwready and then
acquire wil->mutex.  If a WMI event handler passes the status check
before wil_reset() sets wil_status_resetting (or clears fwready), it
blocks on wil->mutex while wil_reset() waits indefinitely in
flush_workqueue(wil->wmi_wq).

Locking / Call Paths
--------------------
Path A (reset / error recovery / down holding wil->mutex):
  wil_fw_error_worker()               [main.c:564-565]
    -> rtnl_lock()
    -> mutex_lock(&wil->mutex)
    -> __wil_down() / __wil_up()      [main.c:575-576, 583-584]
      -> wil_reset()                  [main.c:1672]
        -> flush_workqueue(wil->wmi_wq)

  wil_down() / wil_up()               [main.c:1923, 1882]
    -> mutex_lock(&wil->mutex)
    -> __wil_down() / __wil_up()
      -> wil_reset()                  [main.c:1672]
        -> flush_workqueue(wil->wmi_wq)

Path B (wmi_event_worker on wil->wmi_wq acquiring wil->mutex):
  wmi_event_worker()
    -> wmi_event_handle() -> wmi_evt_call_handler()
      -> wmi_evt_connect()            [wmi.c:1009-1017]
      -> wmi_evt_disconnect()         [wmi.c:1133-1140]
      -> wmi_evt_reassoc_ft()         [wmi.c:1791-1798]
         if (test_bit(wil_status_resetting, wil->status) ||
             !test_bit(wil_status_fwready, wil->status))
                 return;
         mutex_lock(&wil->mutex);     <-- deadlocks against Path A

Why This Is Non-Trivial
-----------------------
1. wil_reset() sets wil_status_resetting at main.c:1637, which runs after
   wil->mutex has already been acquired by __wil_down(), __wil_up(), or
   wil_fw_error_worker() (or wil_down() at main.c:1923), and clears
   wil_status_fwready via bitmap_and() at main.c:1662.  If
   wmi_event_worker() observes the old bits just before they are
   updated, it proceeds to mutex_lock(&wil->mutex) and stalls the
   single-threaded wil->wmi_wq.
2. In addition, wil_fw_error_worker() holds rtnl_lock() -> wil->mutex
   across wil_reset() -> flush_workqueue(wil->wmi_wq), while other
   callers (e.g. wil_down() from PM resume or wil_if_pcie_enable())
   acquire wil->mutex without rtnl_lock(), and wil_disconnect_worker()
   on the same wmi_wq invokes cfg80211/netdev teardown paths.

Possible Fix Directions
-----------------------
1. Have WMI event handlers (or wmi_event_worker()) re-check
   wil_status_resetting / wil_status_fwready using mutex_trylock() or a
   dedicated state lock, or abort/drop pending events once resetting is
   entered before flushing wil->wmi_wq (confirming no state-machine
   invariants require in-flight connect/disconnect events to complete
   against the resetting interface).
2. Alternatively, split WMI event locking from wil->mutex so that
   flush_workqueue(wil->wmi_wq) in wil_reset() never waits on a lock
   held across the flush.

Could the maintainers advise on which state-machine and locking boundary
is preferred here?

