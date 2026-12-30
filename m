Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657302;
	b=lroabzz5XJTesoQHkBvwkwZzWLs9GpFECwNu9FQhJCSj11DxgiZGAN9MHExI1VrtNUBb
	 I4YEmhUOuT8W34qp0uQaceDYuhRFfIl8xsOxjFHId2q1zhQwcxah6W30HRjDj5m+/HkfN
	 aRFj3QaJyzRTXt6A95Mn9JHfU9SCelZf+ml1X95tlNZj8ZjrkcjuTgIV3uiFdh5d0tgXP
	 riXOZxQ8XEZ+jreRWV5yGlAeUzKU9kjuhAceEk2bVUaG5lNKJQgQheHHC9TSXc8CgxxZy
	 jCiMGp4s5LaV/R6MYjvfr4yHcPOKBTTER0Jt5I32YnHaSE7Zd/3PZ2urEsXpOvWL8kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Gsjwr8H9Kp/xri2IPDWXSa/XCTG9HTTyrIWU0vdyjs=;
	b=Re6nwtAmn97ibIfOVF5wWwiQp1trnJfXmhPFYJiKmKK9AoYnYWzXW3BM2vEdmpYazxYt
	 /IuRRJXKjGMZ/n+Em9GHyEtIzJOW782QAhoalcsDO+wxXDgIv9zX+w7b6ZnPYjA1Xc8nG
	 9zvoiLoQs/U50nUag9yOekxvh7fNh0PV4lshnKAR6LnsVeWkCxHDx16v3NE+a42ko7gwk
	 u6h83itsRPDl7RiZ2aqRTF8iUUeJcKrP6ogf+bgFvWXUeuKWk64zvejeenXLcWU9BDa+9
	 oipMbRfdYM/1qcX0KMnTbl+pig764d3SPsaFCbN1t4tB/RrOBcLT3BY+d/wm7nZm8Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SHcxzriE;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9500A606A687
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9500A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SHcxzriE
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9264d351a2eso75063806d6.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798657300; x=1799262100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Gsjwr8H9Kp/xri2IPDWXSa/XCTG9HTTyrIWU0vdyjs=;
        b=SHcxzriEWhfqOOOAvARzwFx8EOLGwP4hncghU3BcgTHMgcJZejdrf0eBXjsnno6oWQ
         rhL/aUJ4CB1fPVVlPLQFSVW9YsJd7YWKh5ypYm1El8xynxJubjwitjOZSBHIpXAq3gRY
         5CQK48AmbZoEL9X30fzaX5G6NVWWDM27TnwaWLZU5M04x/y9EGvSGPbR0JD6qVRKcygd
         YCdm42Iij8SIAccaRcLfeBq0fHLci6Zf9OlDfFC/wBue2p8gOvqBidHYultb88kkKVa5
         7w1nj6Preg/v7Gk7/1REoCBlJT1GtlHKZVQ9zHbnBv89bG84oDzuu5ZhrZSPJpK9syHb
         nkQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798657300; x=1799262100;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Gsjwr8H9Kp/xri2IPDWXSa/XCTG9HTTyrIWU0vdyjs=;
        b=lu3G39VFVdvC7xr9VJqfKd/aUhHUb5KuGtCoQXJ7jWsZ0kbYSpkFcOUT12MLnCToiO
         VHRKxKnvXglvgkPRvx6zm+naZZ9olShvacAh+rh/fWl6I5fzJLuDuVwfFFxGX1YD6xRO
         5d6gd8tRdoGVci1z1jw4ln4si1ZqgaRQQBw5GkREVjYlEwvOW4k0ew3LQAoxzO7hCIUZ
         3tNdPxQh3amS/8MpMmUp6d0c/sBqr2EvIGXOJ1I6p4h0w2rsQOjlyqAQXYOnVIDUFEJK
         4CSluX0j0if7qfeloO6FzUQP6tQfaDx7mCdAnpYWqh+NV402yztj6UW67AB5MooI26gG
         cNHA==
X-Forwarded-Encrypted: i=1; AL+hErEhT+668TfPTRwcppL1FghQU7W8c1e3kwMH9RpStHy+8+moK2TcFmWaGiJgDMoLS4oXEOZB1y06PyKnX8w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFE7VdVPFIYujKUcfrVlXYxJcGklE0ZHljExFn7Acx/WnMfF3vr
	X+hf9HjkIwcWms4qLmL/5equsnuDL8HLKTT6hvPQrqtiNE9lke9/Grk=
X-Gm-Gg: AZFdTZcQ3/UO4lqrmcwpXArlafZ1REQqewI+VYPPAU+typ41DBNIBqOzXqXpgZiuUkv
	ITga3E1I4DKNFafQrQBpANYnLWZdQdchxQT/Eo/zU7orCZCGxx+ts4mnOhsyWM1C/5XS2o3TWxr
	sSHu/sWw3ugE+ejr3+TCUdr/ugeIC0ydcKsc3rsxyZApDZtescwVOUPLJZ9a43kpr0MoX4/MThG
	2xMNhZTrFsb4Wqm2Xt9u80oNNdD7sJf0oNmro8l4I6Ju76oZ5jLmInf0SvMNMe+5kakK1EmQiO0
	eWgeXbAq6ckIoql+TSctUe/uloOn4uGB38h9WwhH93IpyeWjHbaNGquW93mTO2SWsXPeT9UHXeZ
	SH7Z2hBfRzY3nkq9JtslQhH8owc7l4wych0ZMoPdML5AWqrR115Q8SQR5sayQp2US1v3J7/L4dw
	AVYjbVdRq8XolIV0Czgxjb2/KqtL7nFsTq0799m6cVuB0vC7s6MuMBZv3Ep3MdsL6DfVKNTNwlg
	Gyfc8KV1h6GZofaCwlIwSlw4VQHOT7IkTdu+yeHex6U6LobzVZdea0evWbz33FK9cI7vtrLRTmq
	goY+yeTbdDuslAqsEgDtcukH9ICEAsVjrEDHvyPSe8g3d6Yg7wD6WtgvKbID0K6Ak9dZoFzRS/R
	iNnlHgGYdWJ8lpRLs2kzjt5zmRucLJNg1JMyc3Z5pTBGmoi0n65dPZzb6gQ9RN8tOTlCjSQ49OH
	qczNZOCGxN3Q5u
X-Received: by 2002:a05:6214:29ce:b0:926:95f6:32c5 with SMTP id 6a1803df08f44-92695f63604mr99875076d6.14.1798657300439;
        Wed, 30 Dec 2026 11:01:40 -0800 (PST)
Received: from localhost.localdomain ([104.39.216.13])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9265ac3a891sm169852066d6.35.2026.12.30.11.01.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 11:01:40 -0800 (PST)
From: Myeonghun Pak <mhun512@gmail.com>
To: netdev@vger.kernel.org
Cc: jv@jvosburgh.net,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] bonding: wait for RCU grace period on registration failure
Date: Wed, 30 Dec 2026 14:01:35 -0500
Message-ID: <20261230190135.11442-1-mhun512@gmail.com>
X-Mailer: git-send-email 2.47.1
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

bond_init() adds the bond to bn->dev_list. If register_netdevice() fails
after that, for example because the requested ifindex is in use,
bond_uninit() unlinks the bond with list_del_rcu() and the caller frees
the net_device at once. bonding_show_bonds() walks the list under
rcu_read_lock() only and can still be using that bond:

  CPU 0                             CPU 1
  -----                             -----
  register_netdevice()
    bond_init()
      list_add_tail_rcu()
                                    bonding_show_bonds()
                                      rcu_read_lock()
                                      // finds the bond
    dev_index_reserve() // -EBUSY
    bond_uninit()
      list_del_rcu()
  free_netdev()
    kvfree()
                                      bond->dev->name // UAF
                                      bond->bond_list.next // UAF

On a normal unregister, unregister_netdevice_many_notify() calls
synchronize_net() after ndo_uninit(). Do the same in bond_uninit() when
the registration fails.

Found by fuzzing and confirmed by code inspection. An unprivileged user
can trigger it in a user namespace. The KASAN report below is from a
separate reproducer, which hits the race four times in 80 seconds
without any added delay. The same run is clean with the patch.

  BUG: KASAN: slab-use-after-free in bonding_show_bonds+0x142/0x170
  Read of size 8 at addr ffff888012438ae8 by task python3/250
  Call Trace:
   bonding_show_bonds+0x142/0x170
   sysfs_kf_seq_show+0x291/0x4a0
   seq_read_iter+0x401/0x1190
   vfs_read+0x6e6/0xa20
   ksys_read+0xfc/0x1d0
  Allocated by task 3167:
   alloc_netdev_mqs+0x83/0x11c0
   rtnl_create_link+0xaa8/0xe30
   rtnl_newlink+0xb4a/0x1fd0
  Freed by task 3167:
   kfree+0x204/0x410
   rtnl_newlink+0x175a/0x1fd0
   rtnetlink_rcv_msg+0x735/0xa40

bond-lladdr-target.sh, bond-arp-interval-causes-panic.sh,
mode-1-recovery-updelay.sh, dev_addr_lists.sh and
bond-eth-type-change.sh give the same results with and without the
patch. The last two report failures on both kernels, because the test
kernel has no macvlan and nlmon.

The analysis, the fix, the reproducer and this changelog were made with
AI assistance.

Fixes: 6c5d17143fa4 ("bonding: no longer use RTNL in bonding_show_bonds()")
Cc: stable@vger.kernel.org
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
---
 drivers/net/bonding/bond_main.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 6692583044c9..bcbd0a29c57b 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -6174,6 +6174,13 @@ static void bond_uninit(struct net_device *bond_dev)
 
 	list_del_rcu(&bond->bond_list);
 
+	/* unregister_netdevice_many_notify() waits for RCU readers after
+	 * ndo_uninit. The error path of register_netdevice() does not, and
+	 * its caller frees the device right away.
+	 */
+	if (bond_dev->reg_state != NETREG_UNREGISTERING)
+		synchronize_net();
+
 	bond_debug_unregister(bond);
 }
 

base-commit: 750d641b34bd02d1cf4d6c57919585f72db142d2
-- 
2.47.1

