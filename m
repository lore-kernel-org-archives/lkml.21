Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034545;
	b=42h+HgKWGhCeu2dtcB2EV3OMVqpFGPiEVqM82o9fl7EXorJMEJCV3UumKBn5l8gMKa+Z
	 0qCkYG7zvZQp/D+489ILgPqO1rziB10toQwJWTIubOegAaiUWGN0GCtg+Rj7Rl/uYrRkN
	 VfU8G+FzyBvtKsRu2R1Rr+4r370RD9bZRdHVkFyNtU68Qkgp5VG2H/tnDmTDlumw0Rj/K
	 QM30crI1vy6HHPBedz13VhOC32ixdhnQGC80slBXI9kLi1lyhhMY2Ft3JZWYqK5EPeSt6
	 xzxGFSwVg/zGEgbHzcWmCNvT2N5xyPw3E4GcG6e+X+2gHCfQ3VMzTCqwNVEhcwlHaQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=smMbT6f/ztCjIbICs30D/Ixw+iFiYeyoMGvFsKGlD4A=;
	b=2VHKPJ/3B+S7fo8zSqKinB9jLuVAq7NTm8UP3K5NWKJb9WT9mfAqQleKCf8xxzCQ2FC2
	 EyqUAD7EmWAjfzB/10DXb6ssvXakAz3JrCIQATZ3wp4MEH0o/fSmWpBXP8ECDXY4zxZ0x
	 eOgBRdyC1tZFHOqUPMgPmzL8tpna39V/HIMeoRiL0A8d7CSMNIOScqlHyhPXlCpN/Fyzt
	 TF5ArjV5Geoz4SJmWru+t4U7fkO4VA+HBJ5AW62PgEHNvik5LySCgQqSxMU2NLoQle8Kh
	 mu8PH4/U/n9Y5x4ntRlT7FG6vD/hkfvVqPQNR/s7jDjF5RgOHVEhKeXMLwyZDe1+Meg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1O2sEdI;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F5A606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F5A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1O2sEdI
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdeaf4ea5e0so2393439a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796034545; x=1796639345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=smMbT6f/ztCjIbICs30D/Ixw+iFiYeyoMGvFsKGlD4A=;
        b=J1O2sEdIrb95X2s8VX8kGA7fUvWcqU+qG4FOWoPdJwCt4ah6DsBjmzEBmKanwWIZBr
         P6VWot8baScZvCp7PmjrwTJl3BF9U8MrdzRBXtd1t+otZ4GudL2MmDBciGOWqyXs+Ntl
         BqiLLXg06x4SVrLVyh2fI/D5wNMNylkBDih9packmj4/Y8Wucj0caPIH2h96Gp417SHE
         175JFdWArFvXcIjq6UpismfouYJsWDn/pKmHIA0urWfb+ikw/IAhNuLUF0JvtkuLsDPD
         cYIQRdaHC+Zsn49eDLSOXY8b7IBHmGxc81r0z9iH2vtDgAxx21RnJ50dtJnVPL0iDQV4
         fnFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796034545; x=1796639345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=smMbT6f/ztCjIbICs30D/Ixw+iFiYeyoMGvFsKGlD4A=;
        b=JOGdx0OMNVHK0rYjWSPAmZw1Ol3P+0Ye6nU9hz/qk5CA/NJTPuwYhWK1ClA+mkI2n8
         C1yE/Or5ZUkS3PHVgxJcU063LUbR4BQh5+LQjvh9+CpsTKhJRIjiGwndpR65ospcuKmV
         17qvFLSzXMLSNpiCddKOOdTqB0VgSsEtneC43CeQTM11juTqRCEFC6PO1ukxjMVsqfpv
         lbpe5PvKoPcRCh4Xy669+qdB0R8bviU6+Gq5ER99eBjlwgzzA0td47sNjy/S0Of7w4EO
         xoCubsaO40Eh0cu/SKHD+9vZiZLUTQV3ibCh48Mb8fDpVJqAJsXk5Dgfl+joW5uEMZQY
         vkwQ==
X-Forwarded-Encrypted: i=1; AL+hErHermpRbowLQjEVe5O6XqodKbWyrdlnQr7wIhl9kRN9sRUVSI0b4iHI2LMdLSfVaUJWeU0i4dnqlJ6noxI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xY12hna4Q5riP1vHMxp8zorfHqOGxUi8iIHDLKcX8rdTHe5tl
	AjkuHQPhPpYf3TxHN8w6FtC425B4UhEQ/enCBbpffhrnIunoioIJOFWX
X-Gm-Gg: AZFdTZf12ICjlCJyKI6fQR3zRh9M16wromY1dZp4W1YGHqG4nD5Gm6s8yJKoUcBkoa7
	O5IwMRvPA7+Bq8a1Mtp5PDOwiplR8ty8gCVADeZP2sMZ5JOmrse/5ZodXjwJxTcvd5JJ2Rob1jj
	IYtM+PSZIiLLDDOYj11pCsn9NPHfuYKG8W+MA9garRfhFWVRpwfbAcutfKx9szNNjfHM0ZMuAEo
	qW7RoLhOCJZGncfWkoEQ1pYreItpsjesSUccP+QoHU8eEU5C+P61228JcbzBwTfTn1EJJAi6WVA
	KkDC5ESut+IgEP4J6ErGYTdf36F7sLbBGJ3pnbHH+zTWMbzMUsqtr/LhUQuhjtwhqc97Ae8Ml4M
	fwts+ltBOTBpmnyerpMUnK5JQxeIj3rT/7rSKp7RC/0IPJiz2IyCngr5wlMu2p7BiQO6w5ck2WQ
	zsB0rUdIOdjBDa3cqBRJ84yc1qnnN82n3KPz/0LFQmWHZoNovmnsxxMeoi8sB3pzTGGTKwACvtt
	9/fUAMYk08xvKcjXrRIHs1/wwd1dRGVP32u0WldfNYFvL6jeEVRvwsHfDl/rqZ/v9IxmJVHg5Zx
	VI8vCds1VSDHYWwK5GGFFo9sJySYi67DOgt+01+N8JJzh5Wq8tXc7rskDZoat8lQlbV6KZRPEDI
	DTqshahJiJ/Oo08dx4D6fqb5foI+gkTi31rqW+Opr1k8ioDl7w7vII133Tdz2YyXXiJeAtexvg6
	eXKhJ+7mACo7Yzkt9iyKzvULCDCsuVpLTgDVskjg==
X-Received: by 2002:a17:90b:554e:b0:3ac:860e:1af9 with SMTP id 98e67ed59e1d1-3b41c981a67mr22606256a91.41.1796034544691;
        Mon, 30 Nov 2026 02:29:04 -0800 (PST)
Received: from LAPTOP-3B99V33A (ec2-3-35-77-228.ap-northeast-2.compute.amazonaws.com. [3.35.77.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d135e9sm54614843a91.4.2026.11.30.02.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:29:04 -0800 (PST)
From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
To: marcel@holtmann.org,
	luiz.dentz@gmail.com
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] Bluetooth: 6lowpan: publish netdev after registration in setup_netdev()
Date: Mon, 30 Nov 2026 18:28:53 +0800
Message-ID: <20261130102854.1553-2-luob87709@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <20261130102854.1553-1-luob87709@gmail.com>
References: <20261130102854.1553-1-luob87709@gmail.com>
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

setup_netdev() adds (*dev)->list to bt_6lowpan_devices before calling
lowpan_register_netdev(). If lowpan_register_netdev() fails after
NETDEV_REGISTER notifiers have run (for example, -ENOMEM during
addrconf_notify/snmp6_register_dev), register_netdevice() rolls back
and emits NETDEV_UNREGISTER. device_event() then removes (*dev)->list
via list_del_rcu() (poisoning prev with LIST_POISON2), after which
setup_netdev()'s error path calls list_del_rcu(&(*dev)->list) a second
time, causing a general protection fault on 0xdead000000000122.

Publishing the device before registration also exposes an unregistered
net_device on bt_6lowpan_devices to concurrent readers.

Move list_add_rcu(&(*dev)->list, &bt_6lowpan_devices) after
lowpan_register_netdev() succeeds, and simply call free_netdev(netdev)
on registration failure.

Found by static call-chain audit and reproduced under QEMU/KASAN with
hci_vhci.

Fixes: 18722c247023 ("Bluetooth: Enable 6LoWPAN support for BT LE devices")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>
---
 net/bluetooth/6lowpan.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index 68ca2f4..96cb652 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -701,22 +701,19 @@ static int setup_netdev(struct l2cap_chan *chan, struct lowpan_btle_dev **dev)
 	(*dev)->hdev = chan->conn->hcon->hdev;
 	INIT_LIST_HEAD(&(*dev)->peers);
 
-	spin_lock(&devices_lock);
 	INIT_LIST_HEAD(&(*dev)->list);
-	list_add_rcu(&(*dev)->list, &bt_6lowpan_devices);
-	spin_unlock(&devices_lock);
 
 	err = lowpan_register_netdev(netdev, LOWPAN_LLTYPE_BTLE);
 	if (err < 0) {
 		BT_INFO("register_netdev failed %d", err);
-		spin_lock(&devices_lock);
-		list_del_rcu(&(*dev)->list);
-		spin_unlock(&devices_lock);
-		synchronize_rcu();
 		free_netdev(netdev);
 		goto out;
 	}
 
+	spin_lock(&devices_lock);
+	list_add_rcu(&(*dev)->list, &bt_6lowpan_devices);
+	spin_unlock(&devices_lock);
+
 	BT_DBG("ifindex %d peer bdaddr %pMR type %d my addr %pMR type %d",
 	       netdev->ifindex, &chan->dst, chan->dst_type,
 	       &chan->src, chan->src_type);
-- 
2.51.0.windows.1

