Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796277855;
	b=fYvfFuYME4xG1+tBkAETeAt0SUEH1XWeI1X0oiIpH1X8UbsCZw0n2ZT3cmBDC7x40sha
	 m7NkFsCFuG+ooikGBCcFSktehnZq41DHzx7gTWT4N9XxjQrlIIKUpI7FNDoYYmoU/2vG+
	 u0ombByc+bqvhVg6qrk7FDOhkjuqBsCB0W8w/4z5dx5s8a9y4otDCMHhBHjRaeJ1wWZgP
	 okVSy0Yi+Ikn403ux6HAo0YdendUyKGEVaYgioKrIcqddPHRqpkL2zsq/lLZs2ATtiJqs
	 010EdpHnOUf8iZCedWsXo/1lHukzGKO1rXcDHDyGV903xVDRxZ/meEgPI3TBe/RUexA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796277855;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=wmqcCvLE0ImozxsR5FibttYYj/J62I/57LJsVq2W1kw=;
	b=LUEFRTY4e7nX4Jy44Hamet+guPXwnAXyrjKkwVGJ7yCLZb8KPPmEfr84DWWaIXXqnbN3
	 MrAqvxH3MV0cdY29gwG+ahXuwHC2thYBfXwSo3r1m/Hp0YURmnrI5BW0Mlyiv23kav4W4
	 pNLIyuOlXkmi8Gfj8tQ87NwC359X3jOfd9zbFGlnS2LJF4FvMtBm2rihlwwmuf4Ld+/ao
	 +26nMwfcgcaIL41w2NuH6lU8bYNerBIvm/zKCW0liC8Z+/q70Dhxl2izbZoT3ieS5cN6g
	 WVEhch+gW2NAQVTRPY3S8vevG+Xmj50LXQISjB4JXibmmZGzK/tPDFhOmQcO5mJmwMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Qi18SQhZ;
	arc=none smtp.remote-ip=95.215.58.117
Received: from mta1.migadu.com (out-117.mta1.migadu.com [95.215.58.117])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B469A606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B469A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Qi18SQhZ
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4yZWwiFx28vCdWLYHyUpbnXNNTFNAaA9uwVbv+Ei4BI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796277852; v=1; x=1796882652;
 b=Qi18SQhZRds46PFug2wLPxr7GUBST+RJSu5m9T9HFRNc1xpxJaDCbsE3ZTI4uQytFYSmQe4K
 vHs/3KVKaH83CNf7uZxhXIRtSIK002LPIMAYhduIBq6EV2McRvYV5tFIxG288avCfY+runZHMfW
 ehfq6coFaxUjSpvHvS5I2OcE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id d3bdb7bbcf5ba506;
	Thu, 03 Dec 2026 06:04:12 +0000
X-Mizu-Trace-ID: d3bdb7bbcf5ba506
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Date: Thu, 03 Dec 2026 14:04:04 +0800
Subject: [PATCH net-next v2] bonding: roll back fail_over_mac if enslave
 fails
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-bond_fail_over_mac-v2-1-6d6c32ca65e6@kylinos.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBREr0L+2hpaVKwr72EIactHvmJr2tpAC
 HcXcO/yZWbeTBDQEwa4ZBN4TBTI2QXELgPTKXtHRs3CIHJx4lwcmHa2qVtFfe0S+vqlDMNSHkU
 pSzznGpbh22NLwya9gcXILA4Rql8SPvqBJq7OtdtRiM6P23/i2+LfVeKMM2kUYsFlUfD2+hx7s
 i7sjYVqnucvUdkqPdEAAAA=
X-Change-ID: 20261124-bond_fail_over_mac-e7952797e80b
To: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Hangbin Liu <hangbin.liu@linux.dev>
X-Mailer: b4 0.16.0

From: Hangbin Liu <liuhangbin@kylinos.cn>

bond_enslave() can change bond->params.fail_over_mac as a side
effect: when the first slave cannot set its own MAC address and the
bond is in active-backup mode, fail_over_mac is forced to "active" so
bonding never writes the slave MAC. If enslave fails later, the
forced value stays behind, silently changing a user-configured
option after a failed operation and affecting subsequent failover
behaviour.

Snapshot fail_over_mac on entry and restore it on the error path.
Annotate the stores with WRITE_ONCE() for lockless readers.
Also add the missing WRITE_ONCE() for the existing fail_over_mac
assignment in bond_enslave.

Fixes: 3915c1e8634a ("bonding: Add "follow" option to fail_over_mac")
Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
The issue is discovered when I tried to restruct bond_enslave().
It could be reproduced via

bash-5.3# ip link add wg0 type wireguard
bash-5.3# ip link add bond0 type bond mode active-backup
bash-5.3# ip link set bond0 xdpdrv obj xdp_dummy.bpf.o sec xdp
bash-5.3# ip -d -j -p link show bond0 | grep fail_over_mac
                "fail_over_mac": "none",
bash-5.3# ip link set wg0 master bond0
Error: Slave does not support XDP.
bash-5.3# ip -d -j -p link show bond0 | grep fail_over_mac
                "fail_over_mac": "active",

After the patch, the fail_over_mac will not be changed by a failed enslave.

bash-5.3# ip -d -j -p link show bond0 | grep fail_over_mac
                "fail_over_mac": "none",
---
Changes in v2:
- Annotate the stores with WRITE_ONCE() for lockless readers. (Willem de Bruijn)
- Link to v1: https://patch.msgid.link/20261124-bond_fail_over_mac-v1-1-9caee319331f@kylinos.cn
---
 drivers/net/bonding/bond_main.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 754048ef4835..a1ee406a7d46 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -1894,6 +1894,7 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 {
 	struct bonding *bond = netdev_priv(bond_dev);
 	const struct net_device_ops *slave_ops = slave_dev->netdev_ops;
+	int orig_fail_over_mac = bond->params.fail_over_mac;
 	struct slave *new_slave = NULL, *prev_slave;
 	struct sockaddr_storage ss;
 	int res = 0, i;
@@ -2014,7 +2015,7 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 		if (BOND_MODE(bond) == BOND_MODE_ACTIVEBACKUP &&
 		    bond->params.fail_over_mac != BOND_FOM_ACTIVE) {
 			if (!bond_has_slaves(bond)) {
-				bond->params.fail_over_mac = BOND_FOM_ACTIVE;
+				WRITE_ONCE(bond->params.fail_over_mac, BOND_FOM_ACTIVE);
 				slave_warn(bond_dev, slave_dev, "Setting fail_over_mac to active for active-backup mode\n");
 			} else {
 				SLAVE_NL_ERR(bond_dev, slave_dev, extack,
@@ -2420,6 +2421,8 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 	kobject_put(&new_slave->kobj);
 
 err_undo_flags:
+	if (bond->params.fail_over_mac != orig_fail_over_mac)
+		WRITE_ONCE(bond->params.fail_over_mac, orig_fail_over_mac);
 	/* Enslave of first slave has failed and we need to fix master's mac */
 	if (!bond_has_slaves(bond)) {
 		if (ether_addr_equal_64bits(bond_dev->dev_addr,

---
base-commit: c63b67b946fcd4efb24439f70ee081dfa485dc40
change-id: 20261124-bond_fail_over_mac-e7952797e80b

Best regards,
--  
Hangbin Liu <liuhangbin@kylinos.cn>

