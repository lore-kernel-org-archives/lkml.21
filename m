Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079295;
	b=Oz/I/U2nmiAysisV5ttih+zNOJu/zMEPgo5W6hKjc5/gIPDn58kmOj7B05f/DdQCaOzK
	 kpBkwQbr/grZI2JgOaNXUXYUHzRTpMvHOhuSeDXrIhRlFTFcZoJby43iQhl71kmscaYED
	 RHPd6iukHBpU29UIrkuwVqUhXz1JCbTsqChmYKecDk3/24vdko7uT7klZQDdBkHTQGS0u
	 V8NznI6usvw200Dhyq7551gC5hp0vdCWjRuM7zOn59n653L40gS6Wt/sn2R2AqdJIjSYW
	 b9AGmiBT7djyZP0l/B0saaoeNV7sfSaIjd0NnQ2CugGtcRi5qkWKEuEx2wUwy9gPcyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=gOgz9KN+eAYgfyaKbBcg2aQFnTKAlHslXk0qMS/HOzI=;
	b=jQPYEbzMoIUtbGKhaTziJlVbmu+tntG0YXMiHQoUB0svRtMQc7BZXPVlmFrUaUtsQlu7
	 s1i7fuCv803z/ZJFYfYC13twOHT6rnFtSaEolSBaVNzfZp2Ch/zbkcJALD0K4E7Qclrx1
	 ZQTyCJd0x3Spr0RyaRiPJ8i6ewvkWbyMA6rs3F6+QnFse7O/KSwPaUdwgXWOOOCykBUVm
	 mci8ru6UI+LRYT8YIhyOz1toFtVX2MMOgKtrIZA5EoMmke9dLI9c/mjqo5HyHN295mnHY
	 418zEH01hVjVO+1XNrZr1YWuy/62gnMMfp9Y0oGfNdkqeHjy/RWjM44E8Qqt1Vv/44A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TwIDLXYQ;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F033D606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F033D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TwIDLXYQ
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1161369a91.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079294; x=1797684094; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gOgz9KN+eAYgfyaKbBcg2aQFnTKAlHslXk0qMS/HOzI=;
        b=TwIDLXYQg7Ijxb/eRFLzzLh+wbqmbi9HaaWJHhVmpevPyecr7esy0/ieavH+7bQCgl
         YQ6plBPjaysevTmjTf3qBT+v5JpeL8lmnGY3JH6RRaQHYFk7te3upDawWd/x19EKCzo9
         goWmGz3JB0WRwXjKOf4Z43+rfkRN9P00rsaOpvTWwuEL1JXyuOCy0kQ+leRAuYWuPPbj
         2gNpHUnVL1cPAeUy+Ab+hMF+S0yrS+7P3/gNMHDc0/6jThYavc0Ud+xt9FlBx6JxNm+B
         QQyM4x4shqCuRy0/SdZB1E4V6KuBarJt2Ft1svkQOwdXVv+NDipr26rlfBgaipH4wFgf
         7wSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079294; x=1797684094;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gOgz9KN+eAYgfyaKbBcg2aQFnTKAlHslXk0qMS/HOzI=;
        b=levUPF2vcO7bcQfNKdPQUpcLcnwG3PD0yLv7uzQ5WLoic2SnTTxxZ7oYpCpH7oglDe
         t/nr8wrttcjM1Lfwk3YDcKIhKI3lAm2SO5lQnKHJtQaqnF/a3Gdk8zcXGeCkvtjOzKCi
         +3f9eeLUaGPFe5ZZP+Negp4FtCGUFsl9k2n/Vss2RjYHUMA+N4HrRCsOjPd8aZHmrYuK
         1nxeCz9nD3F+BNLIrKuPmm56YvJbviOgtiemzzrKQYqaNt9duipIOGbp7XTmDdQFK0Yl
         Gnfgjy5ogU8qLmPa6h8LQEFqk9bJgrm5nhbUaYfL95YoZ7BXpBderZ01WVNyTpvPoK+O
         bbGA==
X-Forwarded-Encrypted: i=1; AL+hErHIqfmPZnPHrReiMOFd2+uCWda38h9H4igjrfMsY9rixsb7UuBQw943LsWp9QCw/7UZWWqfVj+fImIE+WU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJkIaLZp5wo+PiwUdVk67hfims700edBJlqR50JYGJYHH0tVjk
	zNzBxw6D4QbwY68TX+Cj1e3URSvO+UIvK7rSU6daWWh2lFhK38fZLaaV
X-Gm-Gg: AZFdTZfsMVh0Ovk++zy2GtmwpLDmbIiWVwEH/PDR/1ZlkX4JPdeJaKbvzarkdzbUK8T
	RYpUGExSOpwT9EPDVRLsEe5TrjK6v6fPW5IgIxuY9hCFq/0grNdMU0/pp9jbV+Y6SOwbvRGcCrv
	ciLxQcfnPGwUhT4U2XkNRKdSoUEMPRG6yCaI2KVnuUo+bdLK8PKQDQmhuyJ4GlDtbLy6m/GkE28
	oJ6sXVL6FzLXOV6Eb3abyl1+MKIrjBajL/n8T8ua7a4LS/ZDEA+Fkw4/UO8Ilg041Bt8WBmJGNO
	4dWLfj3lDuspzOaYod4dB5KKRZnqBQNsiAHZaPrJXP8rM3R3QZJPJEPLRS7XdJoP18kwxpILW3a
	Wng3pvOYgo08X1Hf1dL+F5+O3Nrva3kz1YFvxywZ2+MV7ekqaUJLjoizEz8nMIBvlYVgvbMumbQ
	RiJskWvVqGtuO1xH+rbttuQd3vQoAhSmYVX9rgphKvKUxUMrgBszkXj+WWdrvWleynEJnzVKo5C
	xoZIMfXJY0dfbeGQdvMz+Hx9otUnYDayXKUT6xXFJJTmlvKRZn00W/i97pFaMiQddeNlBwxOTMW
	zBowp4LbXl2wqOL/JsCdQE1pqMjCdlWKaUoeevU8
X-Received: by 2002:a17:90b:2f4e:b0:3b8:b73b:7334 with SMTP id 98e67ed59e1d1-3b8ea02f40amr499836a91.62.1797079294255;
        Sat, 12 Dec 2026 04:41:34 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b328fsm2454235ad.32.2026.12.12.04.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:41:33 -0800 (PST)
Subject: [PATCH net] net: mscc: ocelot: hide IP multicast entries from FDB
 dump
From: Alex Guo <alexguo1023@gmail.com>
To: Vladimir Oltean <vladimir.oltean@nxp.com>, UNGLinuxDriver@microchip.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:41:27 +0000
Message-ID: <179707928761.2594662.8419723664523340250@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

ocelot_fdb_dump() walks the whole MAC table and reports every valid
entry whose DEST_IDX matches the port. The MAC table is shared with the
MDB: ocelot_port_mdb_add() installs IPv4 and IPv6 multicast groups as
ENTRYTYPE_MACv4/MACv6 entries with the destination port mask encoded in
the upper bytes of the address and a dummy DEST_IDX of 0.

As a result, "bridge fdb show dev <port 0>" lists every IP multicast
group added with "bridge mdb add" (or by IGMP/MLD snooping) as an FDB
entry, with a mangled address whose first bytes are the port mask. This
affects both felix_fdb_dump() and the ocelot switchdev ndo_fdb_dump.

In addition, ocelot_mact_read() never fills in entry->type, so the
is_static flag computed from it in ocelot_fdb_dump() is based on
uninitialized stack memory.

Read the entry type from ANA_TABLES_MACACCESS and skip IPv4/IPv6
multicast entries, similar to commit d42bce414d1c ("net: dsa: b53: skip
multicast entries for fdb_dump()").

Fixes: a556c76adc05 ("net: mscc: Add initial Ocelot switch support")
Fixes: 531ee1a6a325 ("net: mscc: ocelot: break out fdb operations into abstract implementations")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    - "bridge fdb show" -> dsa_user_fdb_dump() net/dsa/user.c:560
      -> felix_fdb_dump() drivers/net/dsa/ocelot/felix.c:864
      (or ndo_fdb_dump ocelot_port_fdb_dump() drivers/net/ethernet/mscc/ocelot_net.c:854)
      -> ocelot_fdb_dump() drivers/net/ethernet/mscc/ocelot.c:1607
      -> ocelot_mact_read() :1523, only filters VALID and DEST_IDX == port
      -> cb(entry.mac, entry.vid, is_static, data) :1641
    - "bridge mdb add dev swpN port swpN grp 239.1.1.1" (or IGMP/MLD snooping)
      -> ocelot_port_mdb_add() :2130 -> ocelot_classify_mdb() returns
      ENTRYTYPE_MACv4/MACv6 :2035-2041 -> ocelot_mdb_get_pgid() returns the
      dummy PGID index 0 :2081-2083 -> ocelot_encode_ports_to_mdb() puts the
      port mask into addr[0.2]/addr[0.1] :2113-2126 ->
      ocelot_mact_learn(ocelot, 0, .) :2180. So DEST_IDX == 0 and the entry
      passes the dst == port filter when port 0 is dumped.
    - Port 0 is a user port on felix, seville and VSC7514, so a normal MDB
      configuration shows up in the FDB dump; is_static is read from
      entry.type, which ocelot_mact_read() never sets (:1633).
    
    Similar fixes:
    - d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()"):
      same bug, shared ARL table walk reports MDB entries as FDB entries.
    - 02c652f54650 ("net: dsa: sja1105: hide all multicast addresses from "bridge fdb show""):
      same bug in another DSA driver (seed fix).
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/net/ethernet/mscc/ocelot.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/mscc/ocelot.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/ethernet/mscc/ocelot.c b/drivers/net/ethernet/mscc/ocelot.c
index 9dfddad1aaea..90d57eb6e419 100644
--- a/drivers/net/ethernet/mscc/ocelot.c
+++ b/drivers/net/ethernet/mscc/ocelot.c
@@ -1543,6 +1543,15 @@ static int ocelot_mact_read(struct ocelot *ocelot, int port, int row, int col,
 	if (!(val & ANA_TABLES_MACACCESS_VALID))
 		return -EINVAL;
 
+	entry->type = ANA_TABLES_MACACCESS_ENTRYTYPE_X(val);
+
+	/* IPv4 and IPv6 multicast entries encode the destination ports in
+	 * the MAC address and use a dummy DEST_IDX of 0. They belong to the
+	 * MDB, do not report them as FDB entries.
+	 */
+	if (entry->type == ENTRYTYPE_MACv4 || entry->type == ENTRYTYPE_MACv6)
+		return -EINVAL;
+
 	/* If the entry read has another port configured as its destination,
 	 * do not report it.
 	 */
-- 
2.43.0

