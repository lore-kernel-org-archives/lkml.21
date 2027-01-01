Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790940;
	b=xNIRmavgzKFbuRak4ycFSO/CFoC6n1PcyHC5A0OlAJf+H6RgbQVWvsQ18JP1wgIK2b3U
	 264qVU9CoOYrggXhjb33s8hprNVk7iVgsp1K3YEc5qKQAlPQDyz2BfR+dfgZ460t47lfV
	 dFEfbloV/JnZiJNRvBotVs6OQkmi8iRvjhbDU/P4kfqe6tk5Igc/nLth6snLgqxPyzuoQ
	 80XbBy1MFm29baKJePz3NHkP/L7gn8gQw+yNAzQU3bc/maJnEbOfVEvQQwSPeT2UXVAzE
	 F8PJ/jRmc6cgg/7ZWK9B8uuP/EKFtIO72Qd3UA9rNctzsWH54VtUHs1rnRe75KnZnXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E9Hr/ALPdIX/tzWbp531OUbmoNlYWf3KOZhlLwwF78M=;
	b=dakGozaxmkwKvr0e91Kgd+GXZbb0ALuegake0kqcg90vl83pZjftnKTLrQ4j2Khcujuz
	 Floxl/cXPV+TZHNkA8g1VUxY99lthSEx3g7ORMbMoNQC0y+NwfFT/I7y6DMUkg+KHE9qR
	 tR87OZlXXQFqnlfhCyh5UHQ1rbs1lkE5sHwpKrq42h8VN22rFOz2pMxx9RcT8ipY16rpg
	 /zvNIWuQPuYmvIeVPKutz5zWc1FwQhGndOLzbqvyN3CBiF7pCOWuaSO5Xerb0g+tzyHHp
	 IfNMsOuAh1GyCRUmD5murFAkfpg3bOseZssXDNE1JD7rh0qfvMbZWKVxITwQzpYC7tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x+i3/ZdB";
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18617606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 08:08:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18617606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+i3/ZdB
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so5729713a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 00:08:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790939; x=1799395739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E9Hr/ALPdIX/tzWbp531OUbmoNlYWf3KOZhlLwwF78M=;
        b=x+i3/ZdB5hKD21YupMWEw7XYoPHZFJs1EY+G4avErgz9CWkPKrOtJAwrvHraZeXGD7
         RN0hRyySp6iyNaQR5NBnko8x5PwSI5ACXH+xn83Khj3Bb5Ni9Sa/SoVS5rOF5i0Oa9J/
         f2uXLS9zZPDRHEqGioBzqKMbJBUqHauSNGNtGInqnpxuinFozX41SqdZaKMNivKzdhda
         kp3aN1UTf41gwsq8lUVsHHuOg32L6RsPIA6+1aIEY0UqLPkY6uv/+cNV/8Bi+ZWuosRg
         L4iDReiQEHuy+ZjVKX9ytIojvTVtbinu/GOPRI4t8HmLBh2DZvuZ4fIdIM58MHNHiWmf
         IStQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790939; x=1799395739;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E9Hr/ALPdIX/tzWbp531OUbmoNlYWf3KOZhlLwwF78M=;
        b=uixsl5TWPiCzO2EVcw52rUjQNNI957Nj975IpGB9bPB2w0iRZkkmcZQsw3djOEvYY2
         nD0RayM7WhWuHYMpGpo8n2jB0bIk5t/gKmkghemdj3YMq48ukCkyejopp1Zzl4SCzRCR
         wJv6uiAh15PxEm7w5Gei59oUsGh6oQ+Gtfo/g7k/c9RTn2sqeBMUqA1CQCBJivZ+GYzN
         sTRqMWTISKcPyBZ2q+6w5mkGOPDH/FLm04g4E8SzItN0g3MqsI2YzpSd+DLqlHfZEK9c
         nUrdvQfuG9DQ1pMopx7Vmkgdp3WwEUJlSawV8VUDOnbYPWvaUGexULEYBuZ0olRVIxlh
         b5Tg==
X-Forwarded-Encrypted: i=1; AL+hErF7bZFncdC9HPCt32HHGTiaP4LQi/nj7IFrK1LW6bRj6tHXM3utb+SkUcI+GoxeNGRnfFPu3HNeMueMgSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNEpxXyY1VGXO/mcM8zQE/hxG1McOH8pkLAH6eLQWUNHodQXvL
	KOX+7RrTDrlbOYfUBSuZvYDlgebpX/Ydp1xiQairo1ZZLTPJezD4urxd
X-Gm-Gg: AZFdTZcT4NLqtUE8A55ilhwxJFrrWu2go+jRR2A5HlvchIvDUVpVuUI67cMVHI4Ltak
	GvM6i33gvX6wWOCOxre38TTEsef8GSFt/4j20mlnyVdXXaep17Fb8KbrYoEt/A2WCLymuTuuQpD
	o+r2dEaIaxXXrPOU5gk41tD7CTVD2L3ZmSd1zwWprPeUCWmPrHffeuTq9rtRaqR+xivebt6UU5s
	TrfeoBSZ3kkpwPgdn32XVZCXtjrNe01tGlzzUiBzmttv+YHH8lQebzKozJgfplk0JmtXmL9MPqX
	s+V4h7cTdaPO4+RvexyCYyKq4R1YUVgeMx8VpazfItI/MmmOtFXQPnSrnJB9Kv/JwyH+KtuaYEB
	uiGcaxaNjoHfDXBS1wVWzw3Hlhgh7mzUoa0i7wtQ4lvq3xz652Ya+XzE0RudnMeJghGpmUw9mxy
	lyh3D3cQ2aSEcxy3nVW0oLmc+9VSmds0RJIScE1TnqmmS2JzdMJt1O6cdNfVsggKdNMSmC2wZB6
	ZOAcjDs8eezXWXWHsM5VyuOg+VNSuB8b6VKcF0PbkkV+I9j/EXDZqurL8jX2FXOuun+LROHjFFl
	+wtc4Fi72zbKf89dfgz6uOGUE2/zYWso2yKOWatxwTT3ON69zf1Dn/kyzJwhDAVKeIiRfweHW5Z
	h8YZyDLw3PdpxjQiVt7MUTVl29XgwZZNPoANlJwb2MhBP/S2hcxtlz+9O28IYYrOsu1OETV6Erc
	DBCplYhUseQtUoKW4LTz6d
X-Received: by 2002:a17:90b:4d0b:b0:3b8:adaf:db13 with SMTP id 98e67ed59e1d1-3bbbb6b5841mr24388093a91.30.1798790939307;
        Fri, 01 Jan 2027 00:08:59 -0800 (PST)
Received: from manbing-B360-AORUS-GAMING-3-WIFI.tail6a36e7.ts.net (180-177-201-98.dynamic.kbronet.com.tw. [180.177.201.98])
        by smtp.googlemail.com with ESMTPSA id 41be03b00d2f7-ce4a091b852sm7303169a12.1.2027.01.01.00.08.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:08:58 -0800 (PST)
From: Eren Chou <manbing3@gmail.com>
To: Josef Bacik <josef@toxicpanda.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	nbd@other.debian.org,
	linux-kernel@vger.kernel.org,
	Yun Zhou <yun.zhou@windriver.com>,
	Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>,
	Eren Chou <manbing3@gmail.com>,
	syzbot+dd764a450d93885d847f@syzkaller.appspotmail.com
Subject: [PATCH] nbd: call sk_set_memalloc() outside of tx_lock on reconnect
Date: Fri,  1 Jan 2027 16:08:41 +0800
Message-ID: <20270101080842.180698-1-manbing3@gmail.com>
X-Mailer: git-send-email 2.43.0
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

lockdep reports a possible circular locking dependency when uhid adds
a HID device after nbd has reconnected:

  kernfs_rwsem --> kernfs_iattr_rwsem --> fs_reclaim
    --> q_usage_counter(io) --> elevator_lock --> set->srcu
    --> cmd->lock --> nsock->tx_lock --> cpu_hotplug_lock
    --> cpuhp_state_mutex --> kernfs_rwsem

The nsock->tx_lock --> cpu_hotplug_lock link comes from
nbd_genl_reconnect_sock_cb(), which calls sk_set_memalloc() on the new
socket with tx_lock held. sk_set_memalloc() does static_branch_inc(),
and static_key_slow_inc() takes cpus_read_lock().

Call sk_set_memalloc() before tx_lock, once a dead connection has been
found. nbd_start_device() already calls it without tx_lock. The caller
holds config_lock, and only this function clears ->dead on an existing
connection, so the socket is always installed and no undo is needed.

Fixes: b7aa3d39385d ("nbd: add a reconfigure netlink command")
Reported-by: syzbot+dd764a450d93885d847f@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=dd764a450d93885d847f
Signed-off-by: Eren Chou <manbing3@gmail.com>
---

Notes:
    Tested in QEMU with CONFIG_PROVE_LOCKING=y using a C reproducer that
    connects nbd, breaks the sockets, reconnects via NBD_CMD_RECONFIGURE
    and creates a uhid device. The lockdep report reproduces without the
    patch; with it, "reconnected socket" is still printed and no report
    appears.
    
    Tested on top of 818bebeb63dd.

 drivers/block/nbd.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index ffce519bf008..15e75bd627f9 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -1369,12 +1369,18 @@ static int nbd_genl_reconnect_sock_cb(struct nbd_device *nbd, unsigned long arg)
 		if (!nsock->dead)
 			continue;
 
+		/*
+		 * This takes cpu_hotplug_lock, so it must not nest inside
+		 * tx_lock.  config_lock keeps nsock->dead set until we
+		 * clear it below, so @sock is always installed.
+		 */
+		sk_set_memalloc(sock->sk);
+
 		mutex_lock(&nsock->tx_lock);
 		if (!nsock->dead) {
 			mutex_unlock(&nsock->tx_lock);
 			continue;
 		}
-		sk_set_memalloc(sock->sk);
 		if (nbd->tag_set.timeout)
 			sock->sk->sk_sndtimeo = nbd->tag_set.timeout;
 		atomic_inc(&config->recv_threads);

base-commit: 818bebeb63dd6bf5f4e07e145f6cdbace520a34c
-- 
2.43.0

