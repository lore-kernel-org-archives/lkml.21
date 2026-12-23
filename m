Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008857;
	b=UPxFpF1Wt76HD2e72rn0rXbHjUL/rPfIqlC85m/CF/ZYeDO3ai8s8H3gEpgl7o/VEDhO
	 B9hb8iJKFKDzTdckcgrFV/Azm+ygh8FNMbULcZ4TpTxFgCQ44cHDMx4g8pURBcbDRZyvN
	 yZ7bpzok80YtBC6Bf26CsRH2Zrtjwc4DPxx2qxYKyAJawuaqnC6F7jyYVadPh/8yNPEtL
	 2JicEeg425D4wJ1E+uQItQ4Tap6Kf61MbgFR8bWiCEI4eOgKq5frVw3ZeQny3kJerGzUk
	 AOUbF9cV2Yz9COifl3AC+f5JG7jlitAEwgdIgkcXaBybamDnlU1ohgRKe1lPPwxjVlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID:In-Reply-To:References;
	bh=FqCkEw6b1yoWhc9/j80jzcSwW4oGSlzMgmDLW000rkk=;
	b=Mzpeuaqo4Nn7b1Ydm9LQaRm1FgJDvWKzlbz6MsXw/LtQEjLndBvuRKEPDR/dHGZ8xHWc
	 ZpOMIE1LY2HfEGYxBagOMG4QS+mBV1i8KW1DbJdIh85Q748QLQERRcktD9fBe2O39l+LO
	 vvGts8U5992fLEdEg9t0wmikCDjJmQXMUWfauTD7Nu5QLP1Wa2G+avMfv3j30SFnDJ3c7
	 9EuUAmWjU/0URrGfgaciPXG/smcd8eqPFdVsAru3y8Hq0g4xW4NC5mkgNuvv8C/28sqDT
	 DA1Nf/wzNbTbPHIJ3+UNqjdrv9b2NvKuRihuvpnxwKJxOHvlfw7CfiBTzF54Bo8rRUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaTCSYUW;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91AA6606A68C
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91AA6606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaTCSYUW
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38d0f7f4e85so223406eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798008857; x=1798613657; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:date:cc:to:from:subject:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FqCkEw6b1yoWhc9/j80jzcSwW4oGSlzMgmDLW000rkk=;
        b=XaTCSYUWBXqMdacri1UUpWgkZjmrX/VgkGAwtZyG4rynkhzG9V7Yb55qAIx8wcbMLx
         IV+Xu7LQq+o85+5FQ/PoQ5NqdlfIQnXk+gXGL0uEKThSBdhrwWl//HlBVsaK9pWz9Mbp
         w0pnW8zxxxV/KwCdwBYkqn1x6YyGfqj3wMrgnXxO1sPn9ZEe6ISSxDvCtTmkjrL8e8GA
         hcCmzE48VsmG3ihNIhPBRX+ESYhsBugMjypqmwJ4TjLZCIM5oZUnR8+LseVu1EuepwJQ
         dCPae0cJillMS81zSu5QM1sTOuh1PAqe3FmHPEY7lbzp4tfDwf9ZwRyWnGhSc0VtAKsv
         jbTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008857; x=1798613657;
        h=references:in-reply-to:message-id:date:cc:to:from:subject:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FqCkEw6b1yoWhc9/j80jzcSwW4oGSlzMgmDLW000rkk=;
        b=VvjFuCLj0e1/NFz/PlQESQ84QR/ZByyz8d1170aDsimbTF8iwNY4ylQ5HagvTOtXRo
         3ZX4/Ta7oJwvWsPZHmEcGGIjWfD+8N49eJQ8EfzfCeh4yCfQOZSwa92ZKRzJrMLYUk2e
         ghLyNWjINfZ0veB/jOiXFWEEQ8crTpP0TpzQMZUuAy8WkLpcHAvTcwhj6IfeAt68gbie
         GyDpSsDslaoj1pmWUatx5M+IrRgb7l0KNqNlyUhqaewFexgWgONTM0tmqenqvdVZFyNQ
         DdY+vWtF83nlKTh7zWgeP39iA5yagS3BNFsjQKPpzhTXQdOfTMppySRvtsRNdF3EDD/U
         s3og==
X-Forwarded-Encrypted: i=1; AL+hErEgmeSplHkjzK9awSdiSapYApm7crD4NfcK1DT7OtpLcACjY5WpvT9odR4F4H55Ri0OpkSXKspQ1vTazjo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHdE/1tjHxzqzF00Zpi45zGbTQ2srhkXev4S5UA52vn3N7owAZ
	8bXnYKoyMKbtmkbOvrlYMZHIhv+n/96TEOQXrVSiSHfHpNPo8RmUUkwm
X-Gm-Gg: AZFdTZcUo37JzyT8z1qKi3XGNgdjNgF5q+mPOGxhU4ZHJQCp3NAIQ6kPAkgEl+b4Zag
	67178axdfSHMCgeN/RoXZds9Qm/8YjejLSLye7IDo8c1XzGHJ2DNF3xlU3tn8sPgUANiq1y9X+/
	Olx+eLB2OIFl/Xm6lBgy63JvD4/8qRPsiKGIwf2jnNYQk+VWRLw67XUbBvV5C3J56iiW9PgyHIS
	BFbqlaK2fC28o85jqjM6XPok8e9f1a0TiTw/S1qeC2VeBn2BSOFhe2IwDdTm+jvFY1hrWTsczU7
	Taj5CDxnmhZsWE488YeZfWb9hVsHjkXpYxxocneCrvJSNm/GDQTcTvUzSOe1uL7TrHd0vdw/pAT
	3xwoIOPD7nvxMTsRDHG+Z5o6bZgc0kEmJbXviF9EDKpAOOsBrgy/UzMps79VqkCUeHaunrm26HP
	OjWJZ5mg9WQ694MeZTCa9zzAN/zl0i7yIaN+wXy9ZWSh7S5mfk11yT8yCHXvBs2RaAKIdXKl41a
	8OwEIx6KmroJ6DgAAWp9JZXYIvEtyZ/Z4yrDYNGycBA8oBWvZ6F09doYnFtQAPX9jfTdQLd6NiA
	+p0JluPPV+1lmbhL5Fnx2JQ5YhAInb13UqWRfa3oJeE+7VOQ4uJpnBKEy3RR0g==
X-Received: by 2002:a05:7301:d185:b0:38d:e85:e413 with SMTP id 5a478bee46e88-38d0e85e6bamr1118641eec.3.1798008856702;
        Tue, 22 Dec 2026 22:54:16 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm43233436c88.8.2026.12.22.22.54.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:54:16 -0800 (PST)
Subject: [PATCH net v2 2/2] net: mscc: ocelot: hide IP multicast entries from
 "bridge fdb show"
From: Alex Guo <alexguo1023@gmail.com>
To: Vladimir Oltean <vladimir.oltean@nxp.com>, UNGLinuxDriver@microchip.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 06:53:34 +0000
Message-ID: <179800881489.3073250.1422136417813565207@gmail.com>
In-Reply-To: <179800881488.3073250.1300029679272127517@gmail.com>
References: <179800881488.3073250.1300029679272127517@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The MAC table is shared between the FDB and the MDB. For IPv4 and IPv6
multicast groups, ocelot_port_mdb_add() installs ENTRYTYPE_MACv4 and
ENTRYTYPE_MACv6 entries. These hold the destination port mask in the
upper bytes of the MAC address, and their DEST_IDX is always 0.

ocelot_fdb_dump() reports every valid entry whose DEST_IDX matches the
port, so all IP multicast groups show up as FDB entries of port 0,
whichever ports they are really for, and with a mangled address.

Vladimir Oltean reproduced this on an LS1028A-RDB, with swp0 in br0:

  # bridge mdb add dev br0 port swp0 grp 239.1.1.1
  # bridge fdb
  [...]
  00:40:ff:8a:f8:57 dev swp0 self
  00:40:ff:05:f6:28 dev swp0 self
  00:00:40:00:00:01 dev swp0 self
  00:40:00:00:00:6a dev swp0 self
  00:40:00:00:00:01 dev swp0 self
  00:00:01:01:01:01 dev swp0 self

The last entry is 239.1.1.1 (01:00:5e:01:01:01) with a port mask of 0x1.
The others are groups such as ff02::1:ff8a:f857 and ff02::6a with a port
mask of 0x40. None of them are FDB entries.

Skip the IP multicast entries in ocelot_fdb_dump(). This has to look at
the entry type, because the mangled addresses no longer look like
multicast addresses. Other multicast entries use a DEST_IDX above the
port range and are already skipped.

This fixes the dump for both the felix DSA driver and the ocelot
switchdev driver.

Fixes: a556c76adc05 ("net: mscc: Add initial Ocelot switch support")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Skip the entries in ocelot_fdb_dump() instead of returning an error
      from ocelot_mact_read() (Vladimir Oltean).
    - Move setting entry->type to a separate patch (Vladimir Oltean).
    - Rewrite the commit message around the output from a real board
      (Vladimir Oltean).
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code.
    The bug was reproduced by Vladimir on v1, which he also tested. This
    version has only been compile-tested (x86_64 allmodconfig).
    
    Similar fixes:
    - d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()")
    - 02c652f54650 ("net: dsa: sja1105: hide all multicast addresses from "bridge fdb show"")

 drivers/net/ethernet/mscc/ocelot.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/mscc/ocelot.c b/drivers/net/ethernet/mscc/ocelot.c
index c6d5d1883d87..2760e425c3e3 100644
--- a/drivers/net/ethernet/mscc/ocelot.c
+++ b/drivers/net/ethernet/mscc/ocelot.c
@@ -1631,6 +1631,14 @@ int ocelot_fdb_dump(struct ocelot *ocelot, int port,
 			else if (err)
 				break;
 
+			/* IP multicast entries belong to the MDB. They encode
+			 * the destination ports in the MAC address and have a
+			 * DEST_IDX of 0, which is not a reference to port 0.
+			 */
+			if (entry.type == ENTRYTYPE_MACv4 ||
+			    entry.type == ENTRYTYPE_MACv6)
+				continue;
+
 			is_static = (entry.type == ENTRYTYPE_LOCKED);
 
 			/* Hide the reserved VLANs used for
-- 
2.43.0

