Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008852;
	b=hAMaSUN8EEpxRhyeITsNfSESonaz7L0/1dUC/tbjQqXi4RrzVuEu4Be2MHvdXuh1PbHx
	 nx3hDvQu1TWFZmcPShIf+okW4Nvfx9sTPeKzETYSgQNSrMkxdguW5GrWwfAVf1HJ/99zY
	 0oWstDNl39sMdOn5HQHt4WUeYO+7h/7RNla8WINwM73QLzXwby2eChoqfaMYR/JNy+5jb
	 nIt7rtfm4hNq8KZgOpPpgC9RmTzruv+sM+ggk2dZGUIIOh7R0yyjjW+qvnvLdYRkQVe9f
	 gkHG7KFLJmPVqme1KolQaEWFBvJ/faWc1F6IiXUZYH0nHHzhFSvbyX8MRBKBicwbL9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=Y6yBHm3u2pguNELlbqRWwK+DPWJsviFjAZ8x7/5QuhM=;
	b=kkKY0vFhCfW7kc9wqXhRs/3DCSF4Z9VrAdnqwgkNcQt2beKoKT92HVBMBqCYPxSz7eHn
	 7OuuANoN1Tj/Ae4vApGEhkdLqJVV7f7vhFK7E+cyFySw096oF0ginpOVf5Ipjvk8n+CXz
	 yweDI7H98LG2DjlmMG7i/Bl8ySpXfYjYgOYf2/ky0AjLZ6Tv05EIjnSzuOFiuAG2ObNQF
	 3t79pCOi1NSjyqUGlefmWU3ZfchRrezVuqaLSRUHYpy0FaU1PoTwlQC8+dWdujtAAlcOP
	 W0SLQmxabDKthkOe9v3VVzcRGD/uyi0FmLbp5FWAARS5+/D2g+GWEUPjDhK9hGqYxoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aUi/cWkB";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C19606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C19606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUi/cWkB
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab58f2d41so3575869eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798008851; x=1798613651; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6yBHm3u2pguNELlbqRWwK+DPWJsviFjAZ8x7/5QuhM=;
        b=aUi/cWkB/m8OG0qt4iDlXC8SeIaffMHbOY0EL6HdwdhUiHBQlPEtLSpJi2R3HQ9xzr
         8flTIFhXUth/g/bkq4kJEjA3jnlAEJ8K77aBJR20LtyIzLx5efxjz+SZHtJn4un7wxXx
         x9Bdg/HlpR96sAb8g99v9EkV+E7kKg00AzN9FrBNUy9RiJqlQAbd1UaMRbUxerCSKI7Q
         hiQdmGAZFLIgvKvdpAFUgHaq8LWp76CbPeLEFGS2UYxOswGzX9gk087QAlnDzSP06jQ1
         3AEbvd2oPV+15lASAjLgIsc+Wq0b7AWWAtBbe6EdA2aRM+/74ZM0PCknU1k+Go0ofzin
         K29g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008851; x=1798613651;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y6yBHm3u2pguNELlbqRWwK+DPWJsviFjAZ8x7/5QuhM=;
        b=t1RvSLGt+sykfukBDaGTkZmK3md6nfcPj/4aFg5PwrN7THACv9EZ4/Pi2ebj4yoRiu
         vrrblL4HON15NJtdHVOfCxBHDsvlb5quNEd5x9+MoHiOjJGoESi+b0EXvGL7F7qzdHVb
         3t8fRSXp8cgMSeCy8Awv2Fr88vUrT3wX2aT37uzl15AZo+x5ZX+vfvLaao9KTOWJnNWm
         6TxKinafX+ORk3deLfi2IAhpuQXamq64iWk44ezA9kyE7mJLGUHxdLoAx/BPInaRBRDg
         8ADF5f6bvDrS1qdLw+VlW2InHdzJPz4sKGkMBrSg2QSywJiQ6qr9jUYd9uj6xWn6sI+r
         ZCyQ==
X-Forwarded-Encrypted: i=1; AL+hErENaOKmgIQ+8ktsPSdsnvZo/izsbAFDPivsGMuPUMyc1/Xzft2i3I0NjMtYxCvdiYvAT6S4u0Aan1oQkJk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/3AapiLh0YXBZK1YL8Gln8riXpc0B22qOAmwMc0Dp4kaEe63/
	yI18aF/a2mtvzSYlA9C3AI1HznMIKaDrP52qMMtGcXJlIcfqZ+WFowGMPQqNUQ==
X-Gm-Gg: AZFdTZdQfSN0m33QcjlS6625yG8wJ4qTpFdVqHGu6uhzhNYdO1zUr7RPAZYrq1vSok0
	7i6Y5/FQ25PWueTUIgZj91bbnqXcY1GscUsu1hoUyV6ecg0VxJ11IPF6egXuqYJZAfnLQbJCNJL
	7QnrE5Q04rWGFiMy3MlEE/+6E2vi1pUFLDIFyE/RCbjMlt/5QS3IzeMRi3qJP7J0qeiKRwMYCo8
	EVk0vMl9T00TjtG1QH/t+SglSW/rqAp/2vtY/lp/BXaIOnB80c3JXmCn6LqC+8zU6xSFVXDzoPM
	zOePygz0cKlTidjN+dWNmbpwHOdDQ0dbgqOni+ZZiOPl92C8rwSoMf5pyBAaXq9raIkbTj6OzCc
	ENsJwUXAunlensSHujoUoOC9vmtcOXn9bQuHhmedit/4AKE0Bx/Qm9ojrBYdnqv4MY2OGJ16sLq
	JiLLTwrQzDRzUSZuqEZblBUryBhtt0b4vQkqOFL6bdlDGadxunXzmX7Qs/2F+4e+fPnSk9K//Ei
	EY9vScC6cOt6wvqH70S1hA+DLJbjP4GsC44vSlc3SoSR02Bi3bnf19yB3KWK8AF1m/zspshHcyq
	R9SwB2c/dLOU+MkyRpMdVxy6h+DBK19IafQmdW4CFGaC6hY2Gaq4K/ZYACCsNg==
X-Received: by 2002:a05:7301:2f85:b0:38a:abc3:9e67 with SMTP id 5a478bee46e88-38b27967bf8mr6435674eec.27.1798008851093;
        Tue, 22 Dec 2026 22:54:11 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm43233436c88.8.2026.12.22.22.54.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:54:10 -0800 (PST)
Subject:
 [PATCH net v2 0/2] net: mscc: ocelot: fix entry types in "bridge fdb show"
From: Alex Guo <alexguo1023@gmail.com>
To: Vladimir Oltean <vladimir.oltean@nxp.com>, UNGLinuxDriver@microchip.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 06:53:34 +0000
Message-ID: <179800881488.3073250.1300029679272127517@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

ocelot_fdb_dump() reads the type of a MAC table entry that is never filled
in, and reports the IP multicast entries of the MDB as FDB entries of
port 0. Patch 1 fills in the entry type, and patch 2 uses it to skip the
IP multicast entries.

Vladimir Oltean reproduced the second bug and tested v1 on an LS1028A-RDB.
This version has only been compile-tested.

Changes in v2:
- Split into two patches (Vladimir Oltean).
- Skip the entries in ocelot_fdb_dump() instead of returning an error
  from ocelot_mact_read() (Vladimir Oltean).
- Use the output from a real board in the commit message (Vladimir
  Oltean).
- v1: https://lore.kernel.org/r/179707928761.2594662.8419723664523340250@gmail.com

Alex Guo (2):
  net: mscc: ocelot: set the entry type in ocelot_mact_read()
  net: mscc: ocelot: hide IP multicast entries from "bridge fdb show"

 drivers/net/ethernet/mscc/ocelot.c | 9 +++++++++
 1 file changed, 9 insertions(+)

-- 
2.43.0

