Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079041;
	b=Om3C8MVKNBaIViG1r1iDt/iZl+jp+EjoETG7I+dTOR8NwYzK0X5SS78r1XrcmQkrISyt
	 adhsKcVYIqlf3XHRn4Q3ICcxaCJ4cEuhe68sblqBZUV/MREazCYxlSOiGxPx8uG8bqAJR
	 /dCPsoFbKWJvlkPqTIZ2+uv/S/M7W8PRI+o2QaoHEGxLhvH+YuW91AolFBbaBGaOOAqsM
	 NgLYp8VO6k01pr/EUd6ju4/26Xp14myhvhd056Nv3tB/9UY5B4+b1wzVZab25IzIME23d
	 aax4NSwqWRWs+lM1OlqDcIS4NgpJs8i4jE1ZuTD3clZCaWf0gsS8DaPVVuB21RXIPSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=rR45X8jeJnvtpg42Z0SJzkKm+e4YdipTgWPdgrAqhHo=;
	b=bv0sdhLIQHNtw4w+3htlJvQt4VGNO2t/G9EoD+lIoyJGRMnaiWSpdiVR1oCK9YKhcLHU
	 zQc7VoEsQkvLr+YM94RFFv/LK3LuyTOFfMAF2bCyCZpIKtZGMyPxa/pVZcWUqPX64oeaK
	 5/goM+ghdx2AR1oEtjYfxTgicaKwxLHIAMH8fTWghd7AJb3XV+KgqiRZcaCUtD2DoQff7
	 kPicYTKfziFWAwnM+yUSTv2vFuC0PkFuL+e1WLthsgO2JrM4YOEQ9Q0VB3+txwpdFijku
	 ysLkMXa5sUfIKC+XRYq/JW4CxhaFHOR2idiyvXS7x9mvBGMmkXPWHxkZek1dJMrINdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WuNxk2f4;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBA0606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BBA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WuNxk2f4
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f05b465cd1so10994835ad.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079040; x=1797683840; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rR45X8jeJnvtpg42Z0SJzkKm+e4YdipTgWPdgrAqhHo=;
        b=WuNxk2f4vqqC+4g9LygVy5pooINrhCjCxpKGTqlr65Hr+rqVLIkGb0lgKrgB8U7UR9
         AKOy/DUWjvZe1LmEPDFzXOk0Z6LpYcS6vXeDPxHIexXLs1d0VjQ2n2hzgKxJtS8s8z3d
         wfUx17pqHtEL+TK/guzjzuMpqcTftVRThsup2XLqfQE6nbJ/yBiz5LwtmEdEJgAdzLpx
         cI/ZcaBM9ehql2G3bjVOfUIyaRgREPvMprG8zZ8DAIA0sRrfw3hkS4XT7IldATvFpEuJ
         Y0DkTcch4yhMwhKAI7jFt6ZxdnCziVsv0JgqY1AW83l7jmGWzGUrrDwJ+uzhtnBrO6hO
         +BRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079040; x=1797683840;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rR45X8jeJnvtpg42Z0SJzkKm+e4YdipTgWPdgrAqhHo=;
        b=q4qF6zK3kHf0PzcsDH+6c8rIPHGVu5TA5pK5GrJG1X6xIdBs7SExIVz8ZkVTo8p9qi
         NhcjquItfAr8XYHedk+fQDrw232Rhfbzue6MaCB8czScVzWnZ024IU1jUPzNdpw6X+//
         mgq4EQRZX6dRdfxsI0LIUQF9Ks4hz6R64fKO38XC/M4qaLn5RZUlhbrwZbc72Ng0Dft7
         kVemAG9MLuUNoyS38dkxOVUoe5kXgAqM8Y03BMc/N3jSJzBdLgLNtm9IglDEke4r3YFT
         irdYz2wHlDiQ8i9ewblcCZlOZw17l2r2LOYeye2aX8TxlQX4Bqlnlw67TLmK9X8P3oNc
         ZocQ==
X-Forwarded-Encrypted: i=1; AL+hErHwAw0IeVD9j/haam5Dst5Wf02o6CnnyjRF0up44jvyG3bq3Dfhr2mTmfdiPynsJr1HEjMC0BXfs2T963s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGh0/GcVgdFI1Bz2IB4Y4L1qVa6vPKXnW1yk3bIrh9Fq/U68jE
	Xg/Wm/vBQv8Cwb/O6vtq9vc41jisKtRql306k3DMITDzJAtNzweUchaF
X-Gm-Gg: AZFdTZejqQKujMzMilREjqVfEcy3yVhCMeKjhDOGJgSJ0Wn1r+ZCAWbuUg2eJi0gcZQ
	t/TMyLgVC0lK6ugwvl8YpuYh4uEGwMd67H+mrEQaPNDbeyXuHiZq5VbHZnaAp4u2L3RUZwMuEw8
	EZsyhhoRCS0gSALDDSZDyWawaq5Rq+ICSM3Ohc1eNIxaNRf5tYWeCzLb1S7DEHueoYwwTXNex1m
	tyxmjtRdVXBhC23F1TTV0xXDy9XuKRMPU2De1eml6l0P7kV7qN0VwWjVRqbQPh/EVWgrPAT/ZeA
	Csb8TXGh6FR5pNkx/1VhDkNPIfbYgO9hEbrDxfmoxo2okmKO3Kbt4UVyoCk3gzbyo3uwEztAno0
	FnwfJp3W1hMLcQo+zIrnGbFm2LRFjKADtjeULe0IXwc3Y0GOeTT2tDbzQf08MPzzMuizNo8QdMR
	S97KPIOWnTPyVas3AwVpan/ZxGAExJyn7ZhXXnOa1VZBTeGNH+VeebqkEBlz+jURuZYmc2RnMpd
	4Zoet9/Komxvi7SIszN/MUgAYvYTHr5CeUtzck0etxocPWV5Ih26OBCGu7e92hvPgiOhh3/YlT6
	LocXRVLqrAH/QJcMrKak6BbuRW6tbQNWiL/945uw
X-Received: by 2002:a17:903:2c10:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f49f518fe9mr12357665ad.14.1797079039937;
        Sat, 12 Dec 2026 04:37:19 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f6esm2453705ad.24.2026.12.12.04.37.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:37:19 -0800 (PST)
Subject: [PATCH net] net: dsa: lan9303: do not dump multicast ALR entries as
 FDB entries
From: Alex Guo <alexguo1023@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Egil Hjelmeland <privat@egil-hjelmeland.no>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:37:13 +0000
Message-ID: <179707903351.2593024.11443888274533735821@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

alr_loop_cb_fdb_port_dump() backs lan9303_port_fdb_dump() and reports
every ALR entry whose port map contains the port. The ALR table is shared
with static multicast entries written by lan9303_port_mdb_add() and with
the STP address 01:80:c2:00:00:00 added by lan9303_bridge_ports(), so
those are passed to the FDB callback as well.

Users then see multicast group and STP addresses in 'bridge fdb show', and
may try to delete them as FDB entries.

Skip multicast addresses in the dump callback. This is what other DSA
drivers do for the same problem, e.g. commit d42bce414d1c ("net: dsa: b53:
skip multicast entries for fdb_dump()").

Fixes: 0620427ea0d6 ("net: dsa: lan9303: Add fdb/mdb manipulation")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    lan9303_port_fdb_dump() (lan9303-core.c:1247) -> lan9303_alr_loop() -> alr_loop_cb_fdb_port_dump() (line 668), which only checks BIT(port) & portmap. lan9303_port_mdb_add() (line 1280) and lan9303_bridge_ports() (line 835) add multicast static ALR entries to the same table.
    
    Similar fixes:
    - d42bce414d1c net: dsa: b53: skip multicast entries for fdb_dump() (same defect: multicast entries leaking into the FDB dump)
    - The seed commit for this case (sja1105: hide all multicast addresses from 'bridge fdb show') uses the same is_multicast_ether_addr() filter
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/net/dsa/lan9303-core.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/dsa/lan9303-core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/dsa/lan9303-core.c b/drivers/net/dsa/lan9303-core.c
index 8eeb8953ff24..367cc484b0d2 100644
--- a/drivers/net/dsa/lan9303-core.c
+++ b/drivers/net/dsa/lan9303-core.c
@@ -664,6 +664,11 @@ static int alr_loop_cb_fdb_port_dump(struct lan9303 *chip, u32 dat0,
 		return 0;
 
 	alr_reg_to_mac(dat0, dat1, mac);
+
+	/* Multicast entries come from the MDB or the STP address, not the FDB */
+	if (is_multicast_ether_addr(mac))
+		return 0;
+
 	is_static = !!(dat1 & LAN9303_ALR_DAT1_STATIC);
 	return dump_ctx->cb(mac, 0, is_static, dump_ctx->data);
 }
-- 
2.43.0

