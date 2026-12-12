Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078995;
	b=f/ZP1YnkelA01JrMriMDzi/ujIVWxtYfGeE5cWTGSEH2j/RMq7rTkd5kZ190W11n8GIh
	 EGdCA6i34tOB2oO/hhPGRbKzHAHiJcrDgqH1/kqh8P5ZFKHVxRxprYqu1S+MyX9a6pv5x
	 Q86xxYGpi++XjUOQy99I98Sh/sPNuD135DBUiBk8SeT3PBhJzmfO/PY2XTs5/GYKSwHfJ
	 /uQYqy0C0AExFWA0BSLQq5+K85ks7rcDya55MgFqOus5+uDfGP0MJt54zZzIz0AALAl+p
	 gTuST21Qxl2I0kQk8OWHqHJw0awcerTebp4Vt+GANuxBATdupPuH3KrpWVn7CKJu82A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=ecqy7fKguHd/xck9dGyo4w7TY2Ah2DoY1/nU8+hL42w=;
	b=rduYhMjbSuCbV8kUdRxw3RIERB0jvDpaAXgJGucVZ7PdL0dFR7Y0qv8Ux8LFCLkw9X+U
	 2C1sJjw1bPtLQPCaTgBrdD+X8RGwKGdxdYQt4Dh+otppY49C1zjJZr7Co/1glMqJEZcqP
	 sQwIABGP/KuXI1bKc9aFTT6kMgQaoCeZUmNvG+60OwVQlkH/abxJoAymVfRegAD+/qPzz
	 suuIfXr7L86wyJw+cqCM3XO/QL3CBQfr+b98OAeVNVOXuHX6JZwvC8cC4ENhpsatcJQwf
	 qbdKwvgYdyEkWviSoXg5VIqUzRD6hdYD5uMLz2TU3AgHF5TgBsBgA2MRay/IU85nhww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ai9ljB/d";
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E8B606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4E8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ai9ljB/d
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so784542b3a.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797078994; x=1797683794; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ecqy7fKguHd/xck9dGyo4w7TY2Ah2DoY1/nU8+hL42w=;
        b=ai9ljB/d6KchK2aKcXanftwM4D7roNvqKSExiKdiJRw4xBEtqagp2xyLWgg+6Zf2Pa
         uqmjoyyARwaox0MUg1GwMvQMGyyMI6S3Zsxx/S0pi7lwsVMHwu/ZjFseYgKNFZ5KFZ8r
         pLMXs8eBEGobdcKws6Go7bIADvXixXqNO8HBrXCmNvQVW2/+9bfZf+glUWsLw2AWVxpC
         fZ2a90YgILfVbtCv/PAYZdQee+BTjU/RUDtKtKodLa9hmYdAtzIuIJTt0xjKd321Jcoi
         qweBkslZrs12Qpw2OJ+aS265TCm4XmHl7JPshixBzVJAOuolmVX89ZGNHYD+mrebER9W
         +7dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797078994; x=1797683794;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ecqy7fKguHd/xck9dGyo4w7TY2Ah2DoY1/nU8+hL42w=;
        b=TQA0D1vNeXddDpQPOeOeeWubiGOC1HHEDo+dn2GCAtbmdhhtrv+ET985cgX5S/s3nC
         n5MwKen72PYasgF6acY6CkN0wNawVqoW+qAVsFVJmdvxzxe3faernw9pKSr+/irzzQFn
         /44bOp7cVbTW/8PPYB08J09+FXY60J8SBHGwAgt1Y8+cFjKDfEYRhMAT3ieA7KyCv6fc
         pcJktgR1aUBtmMLFvjDKaJgGETkeSeXu/rFNpvU9kSur0ttyd1AvcVX3hSrypRYHX5zp
         6H3e+DvKUmM2+YtYeqm44IcIYAvIKKGNMka7YFz6ZkjzNZ1sKfbp+KIr50Aj5kET0n8V
         /aHQ==
X-Forwarded-Encrypted: i=1; AL+hErHtBysO3busqz6jonsCx3i6HEZS+qRuqOnvG+LbVKdbcUYGmO2zr4weCEuRnOIcoHPYvCDmeKh/rIMPh8w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLbQY5ZjG3wJR2Tt5AOxHljtqU0JUGee3I9y/b3pHLQ0L43UiV
	wPQlc2pmZggswi2Y5rwIatjDyFkqFCAXZrVuIChNmiJVijQe00sdowEy
X-Gm-Gg: AZFdTZepIrtJk77l6cOD+jPZJM8FGI5gl+VLw8+ogg5ZSezkZ/71DD1rTHB8vyxtqCP
	J1x5OUasDE5qFsqLEq7nNDtoEI1mXyn/uw1G/dko73Wj36snUN40bSWtY53c+q7jHOwUUx0jAkI
	TmfbHU660RUBvYPCXkujv5czEUFEIJ09uAwfu4Js9AUHV1a+VlVvsnjTcDtFzV+zOxiJeat6eIs
	HOIZPtyYwnmbS3UvZcozpn2AHxLFRFCd8K6ARuIKFUhS1r9Fu5aXezHuExBLQhsXePopIo0hcdG
	SHc/qMIGidpnYCD57VzYzH6lfsID30R/y+cbYVsFXy7zs1pvyFUZB9oWtsfwlc07K6yaFOSRtgG
	mHIQ0+Lu0xkSXD8lQGpPYSN2WDl+txrfKcvqJ+52pYB5Wwcgsj5e7utO3KHEDk+AyRGW/R4gH6P
	zvvY2h+wnvsLIjcgcbjWA4jaU6itWMZyCzLJV/YM7zqQB3YvjxlO/rG/cglS0lxjXNnbEgd7i+p
	zGJJkkOTZfxNKlgOh0H0Tr6/ctfrfGonri+7yj7V0iSrtBbZR//TvKX2g2dPdPj4C9wPa/33Glt
	hiu92vimLwjzTNZ709ku6PYOcP59rSu+VAwisodT
X-Received: by 2002:a17:90b:3c0a:b0:3b8:adaf:db02 with SMTP id 98e67ed59e1d1-3b8e04025c0mr1033442a91.6.1797078994032;
        Sat, 12 Dec 2026 04:36:34 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc431b44sm4793484a91.4.2026.12.12.04.36.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:36:33 -0800 (PST)
Subject: [PATCH net] net: dsa: qca8k: hide multicast addresses from "bridge
 fdb show"
From: Alex Guo <alexguo1023@gmail.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:36:28 +0000
Message-ID: <179707898833.2592380.187092426537116975@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

qca8k_port_mdb_add() loads multicast groups into the same ATU table that
holds the unicast FDB entries, with the port set in the entry's port
mask. qca8k_port_fdb_dump() walks the ATU with a NEXT search filtered
only by port and reports every entry it finds through the FDB dump
callback, without looking at the address type.

As a result, every MDB group on a qca8k user port, added with "bridge
mdb add" or by IGMP/MLD snooping, shows up in "bridge fdb show" as a
static FDB entry of that port. Running "bridge fdb del" on such an
address goes to qca8k_port_fdb_del() and can remove the MDB entry from
the hardware.

Skip multicast addresses in the FDB dump, as the b53 and mv88e6xxx
drivers do and as done for sja1105 in
commit 02c652f54650 ("net: dsa: sja1105: hide all multicast addresses from
"bridge fdb show"").

Fixes: ba8f870dfa63 ("net: dsa: qca8k: add support for mdb_add/del")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
      bridge fdb show -> dsa_user_fdb_dump() (net/dsa/user.c:560)
      -> dsa_port_fdb_dump() (:573) -> .port_fdb_dump
      (drivers/net/dsa/qca/qca8k-8xxx.c:2054) -> qca8k_port_fdb_dump()
      (drivers/net/dsa/qca/qca8k-common.c:839) -> cb() for every entry (:853).
      MDB entries come from qca8k_port_mdb_add() (:862-875) ->
      qca8k_fdb_search_and_insert() (:246-277), which ORs BIT(port) into the
      port mask of an ATU entry; qca8k_fdb_next() (:200-211) only filters by
      port, so those entries are returned. The DSA core does not filter
      multicast addresses either.
      Trigger: any MDB entry on a qca8k user port (bridge mdb add, or
      multicast snooping), then "bridge fdb show". Wrong output; "bridge fdb
      del" on the shown address can remove the MDB entry.
    
      The added include of <linux/etherdevice.h> provides
      is_multicast_ether_addr(); the file did not include it directly.
    
    Similar fixes:
      02c652f54650 net: dsa: sja1105: hide all multicast addresses from "bridge fdb show"
        - same bug in another DSA driver with a shared FDB/MDB table; fixed by
          skipping multicast addresses in .port_fdb_dump.
      b53_fdb_copy() (drivers/net/dsa/b53/b53_common.c:2236) and
      mv88e6xxx_port_db_dump_fid() (drivers/net/dsa/mv88e6xxx/chip.c:2939)
      skip non-unicast addresses the same way.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/dsa/qca/qca8k-common.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/dsa/qca/qca8k-common.c b/drivers/net/dsa/qca/qca8k-common.c
index ab978cc8367f..26367699ec42 100644
--- a/drivers/net/dsa/qca/qca8k-common.c
+++ b/drivers/net/dsa/qca/qca8k-common.c
@@ -6,6 +6,7 @@
  * Copyright (c) 2016 John Crispin <john@phrozen.org>
  */
 
+#include <linux/etherdevice.h>
 #include <linux/netdevice.h>
 #include <net/dsa.h>
 #include <linux/if_bridge.h>
@@ -849,6 +850,11 @@ int qca8k_port_fdb_dump(struct dsa_switch *ds, int port,
 	while (cnt-- && !qca8k_fdb_next(priv, &_fdb, port)) {
 		if (!_fdb.aging)
 			break;
+		/* The ATU is shared by FDB and MDB entries, "bridge fdb show"
+		 * only wants to see unicast addresses
+		 */
+		if (is_multicast_ether_addr(_fdb.mac))
+			continue;
 		is_static = (_fdb.aging == QCA8K_ATU_STATUS_STATIC);
 		ret = cb(_fdb.mac, _fdb.vid, is_static, data);
 		if (ret)
-- 
2.43.0

