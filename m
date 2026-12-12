Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079188;
	b=n6T2nRJZ6rW3FHBBT7pO42t6+Rk0NTcWr8qzRRubkX9rXOETiGE4o8LMQKsgtgKmMu1o
	 uj0gfmThBaEzktgFkFaTwb6QChuDDC/0tQtLCF2MbJ+H9tSxEbdWJunDMXtbp/HES6YyX
	 16n0Tevpe0VOu89v0TZ0Ni/QoFMQY5yWAFZQ6tEYanwSJPr80kNcQLCXXDScLDQ2Bett9
	 9mya2b7Mh5OwJ5p1HuEZaNs2sU5d4AtsvSIa+KlzQ38IlD/A3lA9X6VHRZTo4xJCbqkUt
	 XkTwcCZr6F1H/JAXT/L/cOOg7e6yjVk+2YggsqS82zlY3CmfhFekhUpioJeBLhmYZSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=a6chK31zP6aYqTFufQzMbNxQVtimzAmgKA/DvaAZlKg=;
	b=PddS4x4NXf78m4ombQ4zIRxMmYEJzhPl6OrpdFfXWHKpj2h0cjo3G23PXym9hw0joWd3
	 DjBCSFG8hWNk2FFQr+qZmIvFSK/Y13tUP2YEbPhWiECDLzccVaYZPa0woYA67CN8mtgPm
	 gaa9qRKCyX8xFqx8Tj3hCtCSTIjVEo6+g5JrO9xtO1aP3iXJqVoqrp+zWcxlF22Tos3+h
	 xELc7QurN1ZwTP/blQ6A+KvM5mmFitarXqQU0jn2wHKLq8MJRlFgMx3OSKW+qW83tPzi8
	 zdE70j1T7PZB4hD6ycMG6JQy8SRDTcrmJ4URyN0MmgzCzdKF52PqaYLcM1yi+kZOrpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v/ehJsrp";
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2F7606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v/ehJsrp
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso885441a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079187; x=1797683987; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6chK31zP6aYqTFufQzMbNxQVtimzAmgKA/DvaAZlKg=;
        b=v/ehJsrpExO7jO5nD/UNotqXMI1KHvzq2qOUadE9HGOPTVWeWhZq4g6zD15Yui/LFT
         ZzJrDeHc0xTOH+53+Re/IdIZG9A+E/sgT8CM3kNPuzTAbbOAjF9iH5QtWFCTpgGbUNws
         lhsXo6iXyPBfuxP+L1JvaLeDgxWS3TLM+zAedkZC+U9liZy9FgTWexYFUcbhQoRcEsWR
         LDUKiesNdfXhxjG77Qrn8MbsQIApnIKQnjZGtcjWjYDGvXSLzIlvjepvYzJpDVJK38cp
         aQcpFxMqsfp//1orFR1N7jnqZjlzeH5VPLbGl40TE7FEW2BFimc69/ciiz1gnzQOCpOD
         1T5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079187; x=1797683987;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6chK31zP6aYqTFufQzMbNxQVtimzAmgKA/DvaAZlKg=;
        b=A6dFIU0VijIdx6KR/ehPCpj0waZGnOFFNBzz/DyGoo/iwU8GcDHFZAZxhCRlrhTSYi
         U01B6gVH+iqXsZZd5BZSZuVN/6P9FWcpA0mUikM8LN1qoRHWHia5DUQxc60aUKaoNgKn
         O0YTEsl+K5IaRFKlCg3vAafcUdqoJJGJCuF//+Oa8FC0ExaViS5Z3XEjGYdLzMzlyLOh
         7vfG+aqx29WybnLzAOpMxX1QmHAxydT0bBxYpFq8tLBX13cQDFCChfCRQUilSZ6CHg0T
         r3jAlr7MIFj5AVEsiKYzI8IyKtGbTMhIY6tPDwAPtvVT3mLIG1Hkjif+qRGDIqRDWHPz
         T3uw==
X-Forwarded-Encrypted: i=1; AL+hErF7fM5W99C/hrE7geC9//QkWc6oHZb89LyCW/t3WPLA9CTLV4Ni1o9H2pK/2heWi8ybU9lyOrWTXQWSB4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/0RkMsAB2xQmNOHGkmNZWAA4iXZbAWrj/61gnYbXKQvZ8rbOX
	9IF/d5OOfxTvhKcVwKF0RgdxR8gUG/EZQwu4cFClpF8T2LKUxFmF/QRm
X-Gm-Gg: AZFdTZfl42+Q9wmNwCcDficWwAhGcuPqriLxBb1d13KlABj1TzYnD77hzjM5LcVtiDE
	xP5qMaASSOeMqGU/s7rxArKlKDuLy5ZyE86sv65CdW9WDT2MwqDAj1n80ivkFyfDd8WwiWXBB9A
	2vJUnMDAsV2NnjkwDkT9+4ZnARGUaWMwgTNYz1pqeqW0hLq7jUo/zsIJ6eEzvkjoSEfOnVhD4t+
	8fRs/TmaDy+m81Rx2h9P/eF8+rPIozYVE9hceh4UUHXT8U1yjfH9fPwyQfVumVyESgZ9eGVER47
	6Aj4jjtcfEaNcgPhcJJld7vYDUyJEJm0tbquMNH6LPRnXAzj5b+/YQczWf6+HqmxJhNsFvigiqe
	MXzesJpRkSFMLgiE672vPwyzfbioyNNa+08VlR8lCpUgJHWGbkWjchu5PzetKGE+O19qRHP/jRf
	lqGpCca8aBKF1HQRze9xVhPTjE/APcwz1FQ3xWru7O1o6KKRgwoderp2rldyrVCcvkOlhMiTSGS
	x8VJS1/uVgYXF2YHNaP+O3x35d6zgLJ9vZypEplmqgx7axabj2xBCWIiyrpFEGHO20f2b3NSDZB
	vuldJL9Bh9QE5uIb5iaWfTx5VRvaaZui1wtTKVNXMPuBF+NgNz7MWg2jNt9x3A==
X-Received: by 2002:a17:90b:5487:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3b8dd5e5045mr1065438a91.6.1797079187051;
        Sat, 12 Dec 2026 04:39:47 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf507f8esm8266746a91.14.2026.12.12.04.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:39:46 -0800 (PST)
Subject: [PATCH net] net: dsa: lan9303: do not dump multicast ALR entries as
 FDB entries
From: Alex Guo <alexguo1023@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Egil Hjelmeland <privat@egil-hjelmeland.no>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:39:42 +0000
Message-ID: <179707918233.2593909.11728866358269906155@gmail.com>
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

