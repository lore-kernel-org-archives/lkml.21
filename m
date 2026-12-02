Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176489;
	b=bnBoTPXrjiJ8n6LXz/FDraBlNloy9+yufk59snNjA59vWmWZ4+U7SnZAtQHYIX5AtvzX
	 ysY69QyDjiOpLdOAdwrTdrLpoPORCAZ3ZfVPCJmQJLyspCNkqeKTWtwl0HQ1eLx/xbHg9
	 jU+xc16puLb0/hVysOqD3TSJvLD/ONC1LS5CoUnRPFjgfZGSsaCnogkWsWLAYaeYodgp7
	 4lyh74HRNsaqPpNKLDz9xJymlAiegKjO3kTZlBZ+8GamCyr7TlJxF3k2kaxZUJ0HLxSh3
	 HlmZ73A3Dd54MOMmDeZfosdIbFCpU/CtiZ6627rbrJU1Iq2lww7uX50qD4rzA2ZdD/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176489;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=XcO60tZVKE3HsbdGMop5haLkiYad1A5Dq3uwB7BrWk4=;
	b=sNrUTtFK34iS2hXyRF3S4woSyfxHnvMGSS/figY472YZbwDR+7KQKIdQNeYdiYckuRCU
	 2zdWrNSMe/1JJDP8HRDAS1V6FXquMIrf8bh76niLWDy5LEKVL225DWsPzlRtKFzcd4/5G
	 g+6j3M5wMBajfhoRr2Mog7VRMIynLaATAVEl+U1LOwpW2+vVN0jMytSTk/FAnR5RZYjYR
	 i5SSokVJgxzDt7xSYYMnvtGNahuZQEAZmYbYurAoLXrXL+KGZRMtJLCzerqClQQ7exA4R
	 oL8DNbjdzn3FwYPPsCNGivJaLU1yvH1i2IABfH2XGaifz6/k6bkePSQ4GcaC7PKVeiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bJJ0s3iG;
	arc=none smtp.remote-ip=91.218.175.166
Received: from mta0.migadu.com (out-166.mta0.migadu.com [91.218.175.166])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51B6606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E51B6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bJJ0s3iG
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=UOI3MEjeAXR/hNsk/gkYrSKj1qJ7lxS8j3OpKItzF+s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796176485; v=1; x=1796781285;
 b=bJJ0s3iGIO3PI9YPLl8MxH10T0eP2cEOM4+GvR0CoRk/UdJ0CMSg9OqYwViS0USe+I59M6ds
 X7/Ac26hFLHBmLWtk+meMldHE3fRW6CGYygNBfkVKZykEz8SNa178UOJYXqUlUqKOQLm+KcPdkx
 2eTGmr3VUHxoEYHhpH3NP/cU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 950c76b4103c5e2a;
	Wed, 02 Dec 2026 01:54:45 +0000
X-Mizu-Trace-ID: 950c76b4103c5e2a
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Date: Wed, 02 Dec 2026 09:54:27 +0800
Subject: [PATCH net-next v2] bonding: restore slave addresses and flags
 when XDP setup fails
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-bond_xdp_rollback-v2-1-affcf42266a1@kylinos.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ6CMBREr0L+2hraihhX3sMQ0vZ/pUJa0lYCI
 dxdQJcuJzNv3gyRgqUI12yGQION1rs1iEMGplHuSczimkHk4sy5ODHtHdYj9nXwXaeVaRm/lCY
 vUXJRIKxcH+hhx/3zDo4SczQmqL5NfOsXmbRdbtvGxuTDtOsHvhM/U/HHNHDGmSwQUSkpS61u7
 dRZ5+PROKiWZfkAhpJji88AAAA=
X-Change-ID: 20261124-bond_xdp_rollback-187c07d3125d
To: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, 
 Hangbin Liu <hangbin.liu@linux.dev>
X-Mailer: b4 0.16.0

From: Hangbin Liu <liuhangbin@kylinos.cn>

If XDP setup fails in bond_enslave() and we jump to err_dec_slave_cnt,
the function has already incremented the slave's promiscuity and allmulti
refcounts, synced bond addresses to the slave, and added the slave’s
ns multicast addresses via bond_slave_ns_maddrs_add(). None of the
existing error paths roll back these operations. As a result, a failed
enslavement leaves the slave with stale promisc/allmulti refcounts,
stale synced addresses and ns multicast addresses.

Add the missing rollback steps at err_dec_slave_cnt.

Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
For Sashiko:

1. Please ignore the potential `ndo_xdp_xmit` NULL pointer issue in
   `bond_xdp_xmit()`. It will be addressed in a separate patch.
2. Please ignore the missing cleanup and 3AD unbind on XDP error in
   `bond_enslave()`. This will also be fixed in another patch.
3. Please ignore this corner case: when a bond slave has a VLAN upper that
   joined a multicast group also carried by the bond, subsequent
   `dev_mc_unsync()` removes the VLAN’s filter from the slave. This is an
   existing issue and should be fixed separately in `dev_addr_lists.c`.

Target this series to net-next, as these issues have existed for a long
time. They are not critical and haven't been reported by anyone before.

The issue is found when sashiko review my other patch. It could be
reproduced with

  ip link add bond0 type bond mode balance-rr
  ip link set bond0 xdpdrv obj xdp_dummy.bpf.o sec xdp
  ip link set bond0 promisc on
  ip link set dummy0 master bond0 # Error: Slave does not support XDP.
  ip -d link show dummy0  # promiscuity 1

  ip link add type veth
  ip link set veth1 up
  ip link add br0 type bridge
  ip link add bond1 type bond mode active-backup arp_interval 100 arp_validate 1 ns_ip6_target 2001::254
  ip link set bond1 xdpdrv obj xdp_dummy.bpf.o sec xdp
  ip link set veth0 master bond1
  ip link set br0 master bond1    # Error: Slave does not support XDP.
  ip maddr show br0       # link  33:33:ff:00:02:54

After the patch, the promiscuity on dummy0 is 0 and there is no extra
maddr on br0.
---
Changes in v2:
- Drop the bond_slave_ns_maddrs_del call in err_close.
- Link to v1: https://patch.msgid.link/20261125-bond_xdp_rollback-v1-1-35dddaa337ba@kylinos.cn
---
 drivers/net/bonding/bond_main.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 754048ef4835..986d314b9573 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -2369,7 +2369,16 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 
 /* Undo stages on error */
 err_dec_slave_cnt:
+	bond_slave_ns_maddrs_del(bond, new_slave);
 	WRITE_ONCE(bond->slave_cnt, bond->slave_cnt - 1);
+	if (!bond_uses_primary(bond)) {
+		if (bond_dev->flags & IFF_PROMISC)
+			dev_set_promiscuity(slave_dev, -1);
+		if (bond_dev->flags & IFF_ALLMULTI)
+			dev_set_allmulti(slave_dev, -1);
+		if (bond_dev->flags & IFF_UP)
+			bond_hw_addr_flush(bond_dev, slave_dev);
+	}
 
 err_sysfs_del:
 	bond_sysfs_slave_del(new_slave);

---
base-commit: 81159a672c331993566a12ad8e07532b38355cba
change-id: 20261124-bond_xdp_rollback-187c07d3125d

Best regards,
--  
Hangbin Liu <liuhangbin@kylinos.cn>

