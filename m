Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070607;
	b=sEGUI+f6Ic0ditToIio63ICQxdYmZSYsF26ZtTDNCLQvO9KlaumCz028qtrQDIGhpkMQ
	 wB5XmQUR4cdFSaANp2977dmIc4DarLGvxh1ooeR6rr28DtIhrYG7aQaJeZjjaZ5+SpW5C
	 qpUMDPohj5L5VS+TEgCO7lVDcObVF++yiu/XYc9fpx+0Hxm7PPjCgfxoJDen/gDJO3gyb
	 AE8SSMfYkmPWUiTDFn/lOBTYCoATrKHXo5YHh/BFDT87e8qHU30UwTYC3TCroOp7oXoha
	 fcU179hj4yiwECtxfZ/Yd2HZNXgjG/nq4JftuSD3A6yqK+UjoloN9wmA4F4qQfpZoUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070607;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=vnS2a44s0FohqWAdtenEvKUjhtY2KbRltsxhwRW5I6Y=;
	b=U8PtpMdbKivbipd0OIJq22FaV+arDoAR57Fsf+RVrxzT7gxrrnD0izu5TmC+z/WphL7T
	 wJ/Sdf+u4pm0AAHcAaRB3wFbO1ojF+XZk4GtcPjPOrQEBVe7COmkP/QKXP6iYQ/WS7614
	 C+O8OlDJ+ySCOtjS1kZeHvuio67It3NHlZPn6zvE2Yx0VExUgXXTX70i9/ptVNglL2CfL
	 /07BqlR9ShI+sqHZ0Rv8IMr3jkndgb/tb8QZBiPqg3h5w83hEIBnNzg+WGW50FLbIBWG7
	 sBbta4bQ3BGeg+yvveGxrCGLeW58v6NF4ORYDI6fEWjuadNCYwBYgU3NlA+U7irkQdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=BU0QofIT;
	arc=none smtp.remote-ip=220.197.31.6
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B498606A31D;
	Sat, 12 Dec 2026 10:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B498606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=BU0QofIT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=vn
	S2a44s0FohqWAdtenEvKUjhtY2KbRltsxhwRW5I6Y=; b=BU0QofITCFiPe/S0Hm
	JEL1a5QaQ7F05WzMUyj+rXlh85iL7rVwu7TtT+c3F8yWdieofI7kij8R3cELr7dv
	YUVMfvcnAPiJpLeQxxOKxT62hWY1AhUhEBbNdzsfjF5U+erkMwi78fRuyrtvdGjb
	LPpLRwIMUDAPvnytJ7LNBtw28=
Received: from pbo.. (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PikvCgD33_faHh1rBfwJFQ--.17169S2;
	Sat, 12 Dec 2026 18:15:55 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Jay Vosburgh <jv@jvosburgh.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Jianbo Liu <jianbol@nvidia.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH net] bonding: wait for an RCU grace period before freeing slave SA state
Date: Sat, 12 Dec 2026 18:15:52 +0800
Message-Id: <20261212101552.1371904-1-pointerliu@126.com>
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
X-CM-TRANSID:PikvCgD33_faHh1rBfwJFQ--.17169S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuryUuF1DWrW3Kr1fCw17Jrb_yoW5CFy5pF
	4DCFyrGryDJw1xWw43WF4xuF98uw13Xay7uFZ8Ja4fuws8Zr9YvFnxWFyUZw15AFWUJr1a
	qws8W390k3yDGFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zEAR63UUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlxzgaGsdHtzMDQAA32

When failing over from an active slave, bond_ipsec_del_sa_all() should wait
for an RCU grace period between unlinking offloaded SAs via
xdo_dev_state_delete() and freeing the driver's SA state via
xdo_dev_state_free().

Currently, bond_ipsec_del_sa_all() calls xdo_dev_state_delete() and then
immediately invokes xdo_dev_state_free() for each offloaded SA. Because
xdo_dev_state_delete() only unlinks the driver's SA state from its lookup
table while concurrent RX readers still look it up under rcu_read_lock()
(for example mlx5 in ipsec->sadb), freeing the driver state without an
intervening RCU grace period causes a slab use-after-free. The core xfrm
device flush path fixed the same ordering in commit d4a171f1bcd6 ("xfrm:
Wait for an RCU grace period before freeing device state").

Move deleted SAs onto a temporary list in the first pass, call
synchronize_rcu() once if any deleted SA requires xdo_dev_state_free(), and
then restore the entries to bond->ipsec_list and free their driver state.

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and verified in QEMU on mainline v7.4-rc6.

Fixes: ec13009472f4 ("bonding: implement xdo_dev_state_free and call it after deletion")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
 drivers/net/bonding/bond_main.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 042d7c75548f..9fe8d04d6825 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -598,7 +598,9 @@ static void bond_ipsec_del_sa_all(struct bonding *bond)
 	struct net_device *bond_dev = bond->dev;
 	struct net_device *real_dev;
 	struct bond_ipsec *ipsec;
+	struct bond_ipsec *tmp;
 	struct slave *slave;
+	LIST_HEAD(pending);
 
 	slave = rtnl_dereference(bond->curr_active_slave);
 	real_dev = slave ? slave->dev : NULL;
@@ -606,7 +608,7 @@ static void bond_ipsec_del_sa_all(struct bonding *bond)
 		return;
 
 	mutex_lock(&bond->ipsec_lock);
-	list_for_each_entry(ipsec, &bond->ipsec_list, list) {
+	list_for_each_entry_safe(ipsec, tmp, &bond->ipsec_list, list) {
 		if (!ipsec->xs->xso.real_dev)
 			continue;
 
@@ -627,6 +629,18 @@ static void bond_ipsec_del_sa_all(struct bonding *bond)
 								    ipsec->xs);
 		spin_unlock_bh(&ipsec->xs->lock);
 
+		list_move(&ipsec->list, &pending);
+	}
+
+	/* xdo_dev_state_free() releases the driver's SA state, which is only
+	 * unlinked from the driver's lookup structures above.  Wait for the
+	 * readers that can still hold a pointer to it.
+	 */
+	if (!list_empty(&pending) && real_dev->xfrmdev_ops->xdo_dev_state_free)
+		synchronize_rcu();
+
+	list_for_each_entry_safe(ipsec, tmp, &pending, list) {
+		list_move(&ipsec->list, &bond->ipsec_list);
 		if (real_dev->xfrmdev_ops->xdo_dev_state_free)
 			real_dev->xfrmdev_ops->xdo_dev_state_free(real_dev,
 								  ipsec->xs);
-- 
2.43.0

