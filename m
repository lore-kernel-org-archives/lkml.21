Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078936;
	b=D967k6QEGb2kUDEq8zSIM3TpZyDw3dr+hh7ok1A5rIn2VCRSSgo3YDNGIwtLyvG76KIC
	 zdfql8iXh7GZ4QZdi6BJO69G5tReoQ9GVUegjamDQxNsVrLhcgh+ZhkUm74IP7/7Tuf/E
	 hYSku26kBC/notK4yPL0NYJH5evSZTyIN6/TYbLuZhvjfZ3SMBc6slvB3VUxHzGHyBeeB
	 qy0vHDUvRwD3InFElWt/UnjkLr6rS3IjkdKr3iS4+0mn5rdIb6QcS38cO8sc5ULGJ7aq1
	 JHwgCGLYHe4jik98gFjGoLCS3Q9L0PXBfCTUt+lxup7sXz/S+Fvraiow8WG8kAFKH1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=j1HWdfFXDKcrXmCXveMOvO1TBiWBmYU90+Ij7QueLWg=;
	b=3+3i3mmuO6BFdKRbIAGeK61BzJpVG2F92JjSXT9CCxiKUh3RS8M9CgTiTCjJPNdNDWbN
	 oPtj4AeURHiwfeOdgtPN7KrGqT+f7k5kEw7rHc/Kvl4ZU7DTlaRdg1wy3A7XDVwijDber
	 GAPLkZQT+QNfb4GsvCPR36n4nB4vkH8Q8arix/E6ggUd/eLdN1v63stiudxV7D0h8avPn
	 8QSLeoEw5CPDP9b4sUtu+Ob2FsoWUn4bjV+qLjpgHKsfU4hXoLtVLBNVhCbE93M+3kW4B
	 cf9EM152O+hdIyB2vdRGdIO3t2zRl9zK4ugE1XaesPbSfQCzjSNa1Y2oNTBA3oUp/5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iyaLigCz;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15417606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15417606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iyaLigCz
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso889037a91.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797078934; x=1797683734; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j1HWdfFXDKcrXmCXveMOvO1TBiWBmYU90+Ij7QueLWg=;
        b=iyaLigCzaO1yWcMRkVUfHwgSnOaGr3PiQGS9Pj/5R4ifl3bAZIKyEr/aEALd+GH1wV
         p+uR7ika7Zii9PC7i69Xbw61V7eaMNO/VSQQrYD2FOhLA8eWpT+/mNCCU+pvanAuRUXw
         rA+VASHDVDJBYFkP/jWvhGZi4EYtggAIfJnb5Cz7m5lplFW4JNvyOYOA5zY/tusl5BJs
         yjxv+nnllLhDjX9KurJ8sQGZ2BIT3uZYVK6Q87LadlpLej4yUVIwekuu+JXXzKVv9rjK
         LiVsQAQ3X1uuwG3f3twI5jMlok3k+lcvi+7gnR6QDh5GPvAiM+95gA4eMUbz/4Qrs2Pz
         6vMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797078934; x=1797683734;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j1HWdfFXDKcrXmCXveMOvO1TBiWBmYU90+Ij7QueLWg=;
        b=0JZuhL+CK5Tj40aWu8Pi+hrux7jRksEvlfZMLsZLQ4I3vNtQ0aRNBd5+xeBBOtlgn5
         eYgmj7CbQuBICz5J0DyvoiMe/L1tI7W6VATh9UMbTn5gw/pdjyY0A7berbdrsrXhXsE2
         CjnmZ9pEKBt+DyDjvjJ5EdDLLErBy5BiNseC5W8nhnqLWqmVtOgdbJ6o6zSugtApw9wF
         8tqZs8aVQGdi8WxV1bDXcvQjKUZPU1F94x83sFNuE1R6Bu1ozP+iUHpWDeA73SMIHMP1
         BRhCNEWrxt0Ek+vY003LOrTcjbAsDgiGiC1OwTdaKsHXyYAd1kdwp8btJF4FU7CHUbCH
         ePwA==
X-Forwarded-Encrypted: i=1; AL+hErHeXe3ovMlEfldBVm/SF85rZI5iXETV4lEvNwePOC0m95oKf3g8ntWNZX1+cqBDsPTTPbI8Afo/rClaibM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHECWfAO0kivzO6NMgTVnXPggsIw//SAa4C9JKxjjgv9+PAozXq
	V8jSh11IgjiqfbORICQBRH/ZtXLEWISnGOu/pHKvKnNYUWHfL4ff0dbW
X-Gm-Gg: AZFdTZf2AMVavWAA4VC1ZyV179m0nn10dkFjfLGP5mkRy6KTEv1DRtgVKJKSX36XBl0
	OxhJHmFLPoXKqPum4R0HH4s5SBtvG2Vqt1g2fFyC0L5THzTdwsIOfVXYXBs1+8ilwZE4bwHHORX
	Yb4yfpROr+lQlh+JLuAKZ0tM/yucOa+iZWy/jSx0ILq37A7L0E3vZWsuaFnP8mDHuG+FQ/jSH4a
	zIAH5Uon0NjfbTbI0Jq2lhrnQDHlCqgp8cvzn5M9mw7hHqaVoi+2UYTDznsYc7ir7XIKAeeJays
	JOyMRC+UI3AlDUJ1GWWN/2QScxX4gZt/oxXnxp/11939ZW/M7Ai2DnbY0jH1H5DU4NkX4g+S2o0
	Ju6e/Ea81UtY6bKLIs8ZqhX+EjxTlMpOpZMZH+pQ1lmOfCbeqViIEXPYIzk/avxJmN4dqBxDhjU
	yaeGdgKGg0XOJGl4bJML8FXxBrlkUPNtKuQ63mUOrwxw/tRtJsR2iVGomPD195zg+hnyYtSW6eB
	0k9I2rhi9R7vQiB87DErCUC6zcXMGBKORPmEepOExY3kNB1E00vyHIMGQXXPZKFn8Adhnm+eJgw
	vb+O0Rnhd2Gpg1AmS3o25nDOCARYVyBM15grS+9lvFj0eB7UK4yClNwg0Ddlacg=
X-Received: by 2002:a17:90b:37c3:b0:3ac:b2e6:3181 with SMTP id 98e67ed59e1d1-3b8ea02ca6emr548445a91.37.1797078934397;
        Sat, 12 Dec 2026 04:35:34 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc43a4b3sm4716242a91.4.2026.12.12.04.35.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:35:34 -0800 (PST)
Subject: [PATCH net] net: dsa: netc: Hide multicast entries from FDB dump
From: Alex Guo <alexguo1023@gmail.com>
To: Wei Fang <wei.fang@nxp.com>, Clark Wang <xiaoning.wang@nxp.com>,
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:35:28 +0000
Message-ID: <179707892888.2591688.1855358136182186576@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The NETC switch keeps FDB and MDB entries in the same hardware FDB
table: netc_port_mdb_add() simply calls netc_port_fdb_add().
netc_port_fdb_dump() walks the table for the port and reports every
entry it finds to the DSA dump callback, so groups added with "bridge
mdb add" (or by snooping) show up in "bridge fdb show" as static FDB
entries of the port.

Skip multicast addresses in the dump, as done for sja1105 and in commit
d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()").
The skipped entries still count against the loop limit.

Fixes: 46d6407692c8 ("net: dsa: netc: add FDB, STP, MTU, port setup and host flooding support")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    - "bridge fdb show" -> dsa_user_fdb_dump() net/dsa/user.c:560 ->
      .port_fdb_dump (drivers/net/dsa/netc/netc_main.c:2412) ->
      netc_port_fdb_dump() :1642 -> ntmp_fdbt_search_port_entry() :1665 ->
      cb() :1676 for every hit, with no address class check.
    - "bridge mdb add" -> .port_mdb_add netc_port_mdb_add() :1693-1697 ->
      netc_port_fdb_add() -> netc_port_set_fdb_entry() stores the group in the
      same table with port bitmap BIT(port) (:644, :693-694).
    - The search matches the port bitmap (drivers/net/ethernet/freescale/enetc/
      ntmp.c:790-792), so a group with this port as member is returned and
      reported. Normal user (CAP_NET_ADMIN) action, wrong output.
    - The check is written as "if (!multicast) { cb(); }" instead of
      "continue" so the loop guard counter (++cnt) still runs for every entry.
    
    Similar fixes:
    - 02c652f54650 net: dsa: sja1105: hide all multicast addresses from "bridge
      fdb show" - the seed; same shared FDB/MDB table, same fix.
    - d42bce414d1c net: dsa: b53: skip multicast entries for fdb_dump() - same
      fix with is_multicast_ether_addr() before the callback.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/dsa/netc/netc_main.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index 1225ff8153d4..6097a6ec2193 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -1673,9 +1673,14 @@ static int netc_port_fdb_dump(struct dsa_switch *ds, int port,
 		if (vid >= NETC_VLAN_UNAWARE_PVID(ds->max_num_bridges))
 			vid = 0;
 
-		err = cb(keye->mac_addr, vid, is_static, data);
-		if (err)
-			break;
+		/* The FDB table is shared by FDB and MDB entries, but
+		 * "bridge fdb show" only wants to see unicast addresses.
+		 */
+		if (!is_multicast_ether_addr(keye->mac_addr)) {
+			err = cb(keye->mac_addr, vid, is_static, data);
+			if (err)
+				break;
+		}
 
 		/* To prevent hardware malfunctions from causing an
 		 * infinite loop.
-- 
2.43.0

