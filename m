Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929304;
	b=btJetdMrUzIIjtUabhRnNAG2SwomkFzYKcDa87gRNH/1J9i6tEgY0VEBqEvSW83sgqrC
	 wPHLJk49v/Z9hQemxX9nxPBOaJCQoDRiAHvLpgtr+rdB97EWWLRJWoxktUe6KzR2N5jl9
	 sqRvVOI1Z3lMj5p/0kG/Wik/LhojY7mSaXy3ECuQOH+qtHy7DZUkqiyoLCtHioWxPzW5b
	 kbkaJA55DNGTEZztEi+T0JMtBnQEV4tn5aM5jzpUxd7XF/b8ljXQppD7P043wfIpCm6rh
	 eMHk7kZlSMl3/EsAkeRWLf1uQjM4OFmSM7lpOYpJn+tVX/53+c+VRI477N+ouqUtOKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/Pn6UiaOvJo0hm6KvB8Ym/VXH6yyx5Dfhsx806uLWmk=;
	b=mbY4c6vCDUvyOKoK7daU2GNyizQQ2gQ5m/FZ3tAEHKiwcVfY+dFC/KjZckKueu1G2RAm
	 NyJGwCh/I788AtWdTjPs1E4tW6/GfzCcy9xnIQ0xaBuJRwRMicDzcf+SCfnhAAckTPV6P
	 ffDLPIkzTzqefMFkeXAUwsXJKWmYvMUPRtxwOv77gDnzgGEZh7EU98fmqCN923Jrly4f7
	 C8lfhIV5xu1iLQfX2ddTdK6CPkSMwpNUcCwmHjPUPiaSFvE72FKbyoiyDX49BqoFmtsAo
	 is0xwq46OnlXENewIEcYz/uIqHYXTst82tOK5m4TmumRg8a0aKLrTUGw9ACGZqaeqGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGit6hMo;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26777606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26777606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGit6hMo
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f738ca2c22so3791535ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 00:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929302; x=1798534102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Pn6UiaOvJo0hm6KvB8Ym/VXH6yyx5Dfhsx806uLWmk=;
        b=tGit6hMoxAeEkuS++RUl/TJzVo7wZ3ZQ8aizH7ylK2I2I/ECXJNeQObs9WYn9Ns4Of
         wjA3bAKIEi04C5pRkaNgOW2Hh0dspz4iOo9BAP3yz9KbKZ4liNM+iU+eEcEQLj+n122Z
         TxEaUTUB4U0MDo2cmUTqoPERamj7HnsthVpZYkHQgbtlsNgL4QqbYzRwmdLzCnIM43kY
         1OMeCzAxiKDLTRjR4G5Ip+IjzMFMK+vysJzaCS3At+QltDd0wrerRpkCTDzWwmX2WkUO
         BgG9Xuag7vk1RJPJROWLP18a8hzh5gfyuNfjwCcVIP485MBi8hAArHSWbczn6640LPwZ
         yQFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929302; x=1798534102;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Pn6UiaOvJo0hm6KvB8Ym/VXH6yyx5Dfhsx806uLWmk=;
        b=Ix38gu125USSHANuBIJVfKxLtxPWQugChHeNMdqNcn/uFpaDBdLvVGv4LWnxzQDzFl
         UudJh8VlE5ACoR4c5jhoCUiL++TTXqLeC6TxiGEHR8F3pPOOgo8CXBxiqvYAcqUX2jNh
         PJpaMwzBx/RI7bWfjj0ryPVUeG7O9MvK3HsVHPxXgH2n/VGkMd/vX6RtuGCZX02fvt8L
         WocpoRG5KbvwPAARfssKkemAPkMA5tLSr6HI/n1qU+O6PFwFqZzBkJukZ9YMKvwwF+bf
         bpuIKAyejSAlrtz0/Zm94tAWdS6rTF00MnVkR7Hd0wnP8ysh1NNIp5xi4J9bJUH/a1B2
         iJfA==
X-Forwarded-Encrypted: i=1; AL+hErEU53PPuSQfhDZxOEq3gaAGOWuIPGr57CTBOJBOEKv38kRS5v5vw+en/aQUGspdvx+VYNXZRywTPpccHtU=@vger.kernel.org
X-Gm-Message-State: AB4q+uELUMQBTGwBZTWlPWSur+0Sbk6vhtqe2I31yJkev13kH7PfvlEn
	M8SRQAZ1UnKDe7ksxPup3+7J+Far1ikFhKkO5aUxRC9r6aDgMviQyDup
X-Gm-Gg: AZFdTZeYLJhhL4jJ9S/ZlwiwF86uY1QryYYadziep3r4FCGABM/HBzAi14Ry0wrpQjD
	GXaucBqH1pMV5K+W4s9833Z3qV8K5ZXrFcDdqP1K4nGIRWdYV+8hMOTtZwXeWZsWa6OAE9P+Vn/
	NNaCErKdvWthAyaiACwGjZRFq+JblSO4UyCmQ37jIeSt9uzgTwBkNe9KX37JpMsKSX1LTCIV2sy
	THGn04VA44rZpnvtCKSGIvgOnG0/GQyXJAiCy9F72wWbP4orF3M4pMAML2zrAfciLxy/nT9zxQa
	HQPnhPAHXZhOD4astO7K0pv5m9L79bimLhzAYFsI/l0Yh+lsTBQr7nn1n+0aH8LV5MdlsZbU5H3
	eEO7Tmsa4/wDYQsv6RAN5/WiRDfBL8KI++/obCxP/JR5eFDv2wRsz4KE0H/qXV/dFrYtf7uVa36
	4spy0ocuDapIx+aUI8kt6exTTSyJ3nAeTnf8TvjxTFT0mmMM5hR6lsw5e211mO1wcwbSliY/9/Z
	gBvKTG5zpH9m9U9V8SYLarcyX1MwwgCRoaMCm2/G29Q75EJN4vW1xYKJzg7b4d+5vhrJXOdMbc7
	5xQw49VCnulBqItcIDg49BtULqyLlhSW+baU/NKlfz403NxWE6UhGwvInw4v/WnBHJpyxux+QQE
	9o9K5bYeloqS2XPhBHxwt/98ytZJpq51Fkld+aq7mXrhBYQpjd70rsAX7PZcf33AiFde6xRznjP
	fn4V/cwVP8TTChkg==
X-Received: by 2002:a17:903:1c3:b0:2f7:31f2:4816 with SMTP id d9443c01a7336-2f772325dd3mr12813245ad.38.1797929302314;
        Tue, 22 Dec 2026 00:48:22 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f715e8eae9sm49963965ad.58.2026.12.22.00.48.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:48:21 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Simon Schippers <simon.schippers@tu-dortmund.de>,
	netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 0/3] net: usb: usbnet: fix BQL reset and disconnect teardown races
Date: Tue, 22 Dec 2026 16:48:13 +0800
Message-Id: <20261222084816.1993819-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This series fixes a Byte Queue Limits (BQL) BUG_ON panic for
FLAG_AVOID_UNLINK_URBS drivers (aqc111) and closes disconnect teardown
races in usbnet:

1. Avoid calling netdev_reset_queue() in usbnet_stop() when
   usbnet_terminate_urbs() did not run and in usbnet_open() for
   FLAG_AVOID_UNLINK_URBS drivers, preventing dql_completed() BUG_ON
   panics when surviving TX URBs complete while down, on reopen, on
   suspend, or on down-state disconnect.
2. Preserve EVENT_UNPLUG atomically across usbnet_stop() via
   set_mask_bits() and gate open, TX, interrupt status/resubmit, and
   error-throttle paths once closing or unplugging.
3. Terminate URBs for FLAG_AVOID_UNLINK_URBS on disconnect (including
   when already down, kicking dev->bh_work if dev->done is non-empty),
   detach under rtnl_lock(), kill dev->interrupt and drain delay/bh_work/
   kevent and dev->rxq_pause before ->unbind(), re-cancel kevent/bh_work
   after ->unbind(), and update the FLAG_AVOID_UNLINK_URBS header comment.

Changes from v2:
- Split the single v2 patch into three bisectable commits (fixing the BQL
  reset bug first so down-state disconnect URB termination in patch 3/3
  never exposes a dql_completed() BUG_ON window).
- Fix the FLAG_AVOID_UNLINK_URBS BQL BUG_ON panic in dql_completed() in
  both usbnet_stop() and usbnet_open() (down-state disconnect crash
  reported by Sashiko AI review on v2).
- Update the FLAG_AVOID_UNLINK_URBS comment in include/linux/usb/usbnet.h.
- Document netif_device_detach(), usbnet_purge_paused_rxq(), and the
  post-unbind cancel_work_sync() calls (needed for subdriver workers such
  as sierra_net_kevent or asix phylink calling usbnet_link_change() ->
  usbnet_defer_kevent() until ->unbind() stops them).
- Replace the inaccurate soft_unbind mention with the in-tree
  two-interface CDC case where the status endpoint lives on the control
  interface while the data interface is unbound first.
- Clarify that defer_bh() still queues bh_work for completing URBs and
  full teardown synchronization relies on URB termination and work/timer
  cancellation ordering.

v2: https://lore.kernel.org/all/20261221032225.43089-1-shunsheng1218@gmail.com/
v1: https://lore.kernel.org/all/20261218015742.2804569-1-shunsheng1218@gmail.com/
Sashiko v2 review: https://lore.kernel.org/all/sashiko-outbox-283691@kernel.org/
Sashiko v1 review: https://lore.kernel.org/all/179790535758.3133.534762785934964579@kernel.org/

Verification and disclosure:
- Build-tested after each commit on x86_64 and arm64 with W=1 and
  KCFLAGS="-Werror" (both usbnet.o and aqc111.o); checkpatch.pl --strict
  reports 0 errors, 0 warnings, 0 checks on all three patches.
- Verified in QEMU over dummy_hcd with CONFIG_BQL=y, KASAN, lockdep
  (PROVE_LOCKING), DEBUG_OBJECTS, and kprobes on usb_submit_urb(),
  usbnet_bh_work(), and free_netdev():
  - v2 negative controls reproduced kernel BUG at
    lib/dynamic_queue_limits.c:99 in dql_completed() on both down-state
    disconnect and ifdown -> ifup reopen with in-flight bulk-OUT TX URBs;
  - patch 1/3 alone (targeted BQL reopen check only, not full teardown
    regression): passed BQL_REOPEN_TEST with 0 dql_completed() BUG_ON and
    dql_inp=0, while the subsequent rmmod disconnect still triggered the
    pre-existing EVENT_UNPLUG/kevent ODEBUG warning addressed by patches
    2/3 and 3/3;
  - full 3-patch v3 series (all 6 positive suites): passed down-state
    disconnect BQL, reopen BQL, natural down TX completion, concurrent
    ifdown + disconnect TOCTOU stress, orphaned dev->done + pre-unbind
    kevent->bh_work race, multi-threaded TX/status flood + unplug, live
    sysfs unbind/bind, standard non-avoid-unlink drivers, and runtime PM
    autosuspend/resume with 0 KASAN, 0 ODEBUG, 0 lockdep, 0 WARN, and
    0 BUG.
- No physical USB Ethernet or aqc111 hardware was tested.
- AI tools assisted with initial static review, QEMU harness drafting,
  and patch/changelog drafting; all kernel code, analysis, and tests were
  reviewed and verified by the author.

Yaohan Li (3):
  net: usb: usbnet: avoid resetting BQL queue for FLAG_AVOID_UNLINK_URBS
  net: usb: usbnet: preserve EVENT_UNPLUG across usbnet_stop()
  net: usb: usbnet: terminate URBs and drain work before unbind on
    disconnect

 drivers/net/usb/usbnet.c   | 61 ++++++++++++++++++++++++++++++++------
 include/linux/usb/usbnet.h |  3 +-
 2 files changed, 54 insertions(+), 10 deletions(-)


base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.43.0
