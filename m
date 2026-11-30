Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034542;
	b=3Yy0pssCvZf9XFDMHHvbazHZMGGSjYGj5V9C/HZx39n83jljJtgvXwPXgfoX7ecs00sG
	 LE4N+uxcKDk2Hvm/S0u3oLdl1NIRRYlTXQf7pmD0szd+US1zA9zmkNt4C9wemJ04zr1oj
	 b+hH/gtVAE9hICXJsXbXZU1hzcBYd/p/CnfDjxWDXZSIGgNDYIv0Bqaex/PZv6/BcoCTQ
	 8gQ6a5vrWESTH5psb/vj14YU9MpWu7fkUtCL/0K4ckTVHyengHIknUvQGO998uNhDOgYt
	 oM9BsxLEpHE63R1552Ow0dezKu8pzfsMKv2+ZnYzcHSX0Tf7/EcW6mwuHS8JHfqHshw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pbWhIqPVSiZcU5Co3JmHlDzubl3N8aBhWO4XmMk6y7o=;
	b=M8IF2Gl/k203cib/uE4RezV3MCPyxfDBLQSkNzNyr49nKzAd4N4Bv3OA+YAbR7C5ftlx
	 0+K2gANmtTgF69kcEyJTT+rrS0o8T8uBk3+BBEcSScdzO0DsV+XEsj48F34psSSUpzQzb
	 cc0qhp3AyyGZw9cGTCV+drajE1xzLq/odHSOX6BVwC7K7go2MKIfIA06Vs5mZwbiTjfMy
	 0BCKC2mdN1NB/m22J7w2smXsOhI/wF9pXXhYIqWf5gHksfSxMhChfFbCd3cpYVAj8J+vS
	 510rQhqEylS5/DxHfZrHS5tOFtQJvzDpaKcCOYE0VdaG7vatjxxMWGYywOeqQjbSfag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jlQ1mUu5;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C3DA606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C3DA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jlQ1mUu5
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f046b0adc0so58303435ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:29:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796034542; x=1796639342; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pbWhIqPVSiZcU5Co3JmHlDzubl3N8aBhWO4XmMk6y7o=;
        b=jlQ1mUu5C7WPjU1KcCIk3J3tbAQ8uWon5lu1dIvf3b814qmFSvVmG+LeSwxY+OuIlJ
         XjPnuwBTuBLKJDO+Ghp7IjFl2EBEy7Tc/cFaoG/XKegak4yCoz9ekcFINEyf3N88nUc7
         7ilFw4+r2M0PAxUaLvbIpv8ekVtIpkvhph0x8SZ5Dz6Vd0OUZ+Ksd3400ngmASGyJxBq
         uZYHiPKcyG42T+8Ak+3S0jU+ecNqVh6lqCmH6Osbr6o1kSvOo5R3fOu56s8rWjjdijWs
         6CTtk9h4Y/VCIRKUokwPSMyDPLhinBx3FE/VJ4s2Z0dsgb/ak8KcQfPQoGduyhpqIY8P
         XXSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796034542; x=1796639342;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pbWhIqPVSiZcU5Co3JmHlDzubl3N8aBhWO4XmMk6y7o=;
        b=ekzNVZANhs0XN4XjeVADDgjDlVxMgNeLeIp8zbpOkfh+Cw8akssDAjIbj2eSb+qm4B
         oZIk4fps2ir25Oi7iebVgrUyxwh5vHgHyXAf0UTJ66cQSGsIz0akrjagt0A+qDGqAADK
         mEz6SFjfKe4TqV6wK0OKdWuJcTYMvEnHhD6iaVefNiPh4ELAwbA5Co4EWgwEkgrO3ejM
         pMNr1ZrRMAOHXiapAfWFxldsOyIVIQL0vCf9LW+hIpR5FTd2ZgSNv+163z7r1CywLbVV
         xSW/AA6bCN2jvgsfpw1jiGte0ajgu4AKaZ51HEveeTsNJdJxebs+jNmKCptTw8Gs+48b
         6lgg==
X-Forwarded-Encrypted: i=1; AL+hErFwHOtCYtSCjlDPZxjREuIERwb7IQZvkLEVK2GigOslwH89vgBp9MNQG5KhBXA3j6Bme4NuKivS+KhaHrs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/K+0UV88sKdn7iBP3d8TQ3ZUfiIwL+nOThXVhrpdO1EBrosmvM
	rvgJbqbj77tifHg/Zolqy/UVi6LcN6GKdvpObrXZ4XbMtbmKJ+8aO1RG
X-Gm-Gg: AZFdTZef1cWbI2sLgqkk2ltpuy6IebgNJc19An56/poTNbE85YlArS8MynobrFIYXtr
	Mxdc82mk5FnptQ7efCo0FOnyrZ5EdaFTjeog8vJCfNaOW7+x0VWmB1VCbt1FJuHaLo9t3BvQ+k4
	iT96Su1Dxcpj2R8M2hEwQ7Hr+rfkH6cwE2aHZHQR+z8M2Nfs/bIHXXLSUcez8oX72aoUgULRiLS
	NORDahlfx1wWj9Tv/kc2M3gb2ra+A+Gpt+SM5Hl6BYXyzRwh7Iu+K1RxLJqc42pvXcayi7lqfmi
	EdxI34kY42P4n16AilzaIMTFjsw5y1y+qdoDFbo6YWu6h8iG5pEcIPMKOsyqEopGMC7h+3hNCqt
	Hu+c3Ba2DQnuQVx2OULztJZQRp02zvsv8WAuxwCtiZwU6rDM5OhrBkaRiU8OkcGVY4Jp09gCvjp
	C/kWF7uGkXq4VGMGdo++NTreomlVkIi7SP/MP5UnaAna5mygfPRvrxwLue4NioY76nsJp71QY/L
	Ak5TxehVwJEwFEa2VcWldMdaLkHxssB2Koep5j3TGK5vX+Xog56nUp8wHuGOJUiQH6V3dJJFTvS
	vhXciklPY1gWrhE6VGmS3zelTgJBtxL+nINMau+rSzMFQgpoMi7LHJjYKUEClg2ZGLgQRnGJ0Lz
	W046YcPVIZKAUFIc/f7G+NiXM610Tm5JvcPcKO9ERKg43ZE1Ck6P0qNcFkhxOmxHtfVf3yPA+Me
	LTWkh0HB9GFzgKHVhyIj1HnC7/OE/UxWHPIGMoVg==
X-Received: by 2002:a17:90b:1e4f:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b535eb5fadmr10908242a91.27.1796034541709;
        Mon, 30 Nov 2026 02:29:01 -0800 (PST)
Received: from LAPTOP-3B99V33A (ec2-3-35-77-228.ap-northeast-2.compute.amazonaws.com. [3.35.77.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d135e9sm54614843a91.4.2026.11.30.02.28.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:29:01 -0800 (PST)
From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
To: marcel@holtmann.org,
	luiz.dentz@gmail.com
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] Bluetooth: 6lowpan: fix netdev teardown UAF and registration rollback GPF
Date: Mon, 30 Nov 2026 18:28:52 +0800
Message-ID: <20261130102854.1553-1-luob87709@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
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

This 2-patch series fixes two lifetime bugs in Bluetooth 6LoWPAN
(net/bluetooth/6lowpan.c) discovered by static call-chain audit and
reproduced live under QEMU (x86_64, KASAN + LOCKDEP, 4 vCPUs) using only
mainline hci_vhci (/dev/vhci) with zero kernel modifications:

1. Patch 1 fixes a double list_del_rcu() general protection fault in
   setup_netdev(): publishing (*dev)->list on bt_6lowpan_devices before
   lowpan_register_netdev() causes device_event(NETDEV_UNREGISTER) to
   unlink the entry on rollback (for example after an addrconf_notify /
   snmp6_register_dev failure), after which setup_netdev()'s error path
   calls list_del_rcu() a second time and faults on LIST_POISON2
   (0xdead000000000122).

2. Patch 2 fixes a slab-use-after-free write in __run_timer_base() when
   the last L2CAP IPSP peer disconnects concurrently with a new channel
   becoming ready on the same hci_dev, as well as unprotected RCU
   lookups in lookup_dev() callers (chan_ready_cb, chan_recv_cb,
   chan_suspend_cb, chan_resume_cb):

   BUG: KASAN: slab-use-after-free in __run_timer_base.part.0+0x897/0x940
   Write of size 8 at addr ffff8880046ed0e8 by task swapper/0/0
   Allocated by task 92:
    alloc_netdev_mqs+0x78/0x10c0
    chan_ready_cb+0x3cf/0xab0
   Freed by task 9:
    kfree+0x2fd/0x530
    device_release+0xc8/0x240
    kobject_put+0x14d/0x280
    netdev_run_todo+0x7a7/0x10f0
    delete_netdev+0x5b/0x80

Verification:
- scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks on both patches
- W=1 KASAN+LOCKDEP build of net/bluetooth/6lowpan.o: 0 warnings, 0 errors
- QEMU KASAN+LOCKDEP hci_vhci reproducer (12 rapid connect/disconnect cycles):
  - Unpatched v7.4-rc5: KASAN slab-use-after-free write on iteration 0,
    followed by double list_del_rcu() GPF on iteration 4
  - With this series: 12/12 iterations pass with 0 KASAN, 0 GPF, 0 Lockdep,
    and 0 warnings

base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5

Bin Luo (University of Electronic Science and Technology of China) (2):
  Bluetooth: 6lowpan: publish netdev after registration in
    setup_netdev()
  Bluetooth: 6lowpan: unlink closing device and protect RCU lookups

 net/bluetooth/6lowpan.c | 142 +++++++++++++++++++++++++++-------------
 1 file changed, 95 insertions(+), 47 deletions(-)

-- 
2.51.0.windows.1

