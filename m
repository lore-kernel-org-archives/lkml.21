Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551508;
	b=STGHbfB7vC7Zd19cZOaROq5JfaFsEO+onM5qSZ47Vo/WkmkVQk/l9YJobCXRVNaM20+A
	 KFdq9kBXVUY89kNU29RtYocpKmRwakEqxrZ5zfZjDt6G8hPib4NwfICv8KKwPPsr9YUuE
	 QrnId2TpiOAN5ugI1PY7pThtwWUe/ivd7IC7UqFYbhwNbAsLcxLVlvI0L1mAvwfvFFi8C
	 i4X3CLXz9N3XR0BQLjfHV+uxczChWj7xFf50tQRAtR3OICgxNT6TR7F7O4oxzoq2MBNOy
	 JIGMNeTl3OaC/G3SWMZJXAO/FIQHOjPaJYkV+8QkzsGG0GxeWBBrE5iTl864Li5+CFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FlbDsOC+9JUBhT0SvKjuU/YLDi1oQpttjssrBLEIRNk=;
	b=nGctG36HABbJmMkGVYoHteHBRARcyjLfQTkdeefu6+U57sQA5RPrG0KXexF7RJt9nRPK
	 eqWjNAEWXVUrSrXqA74l8shZwlgos1j3AwtBYCXBGtTAArOCGXXlJTHVwfX55Z+qU22uD
	 TTNkXDv3SqozuHLd0ck9tYIcNZ4Np1F5U4xNn+4DL0Yey0+qNrVtXgw2qPPs+2yFShGer
	 ZkkSlZligYmeDZ6b5lUiAjgB/caYpxmmsZ71fYmWBsEI/Tn6ACaSNaLb7vcyn5igbEMts
	 BC0K6tzF/j317qXmyN7FFjbsY4uK5MzDcTygHWvrq0MNV++bjKUJS1x0T1/JT6v7ARw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EJUR53Yc;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE438606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE438606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EJUR53Yc
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c554de631e7so40911866b.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796551506; x=1797156306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FlbDsOC+9JUBhT0SvKjuU/YLDi1oQpttjssrBLEIRNk=;
        b=EJUR53YcQYN8dppn2fxDqeuFbbrRwC6g3jZA+g40ZRMgeOrWdlLPHPtcpUHQ0pbWB5
         bzOteRxn7OqOP2eMmGVrfv8frML6P2jqaZt3fucGIXRdNrvNWc9ogTfZ71L9Im7ZuUo7
         QhqTXcgnMmRvv+aNJHznKha0hE/88Ta7+9fU/2AlOGCtn+O3MhX5qbMXv28G3fGZjtkG
         nHQfkWGvm11cJE732J6fnkNPVLyNY8kO/kVKll55V+Ga+mRoNB9Z5A/3tMhlnZxXPUOl
         tc5m1XykWYaEeuYqKRLBrAwRPIIDVC7nOhxMY42X1pfNwijNKZluvuiaVvMykNZ5ptFR
         U2Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551506; x=1797156306;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FlbDsOC+9JUBhT0SvKjuU/YLDi1oQpttjssrBLEIRNk=;
        b=ZYEkn/1JwhsbW7FWX8cMY+O2H3Llo+CwlXZ5ttYwA5uva9PNTCCLpwtX1t6rI3tsI6
         uzAw/f5+JPUUEuZGUc/GKpRLvvXjirrsdzKuVeuc+89xp8gsK8xkh+6cf6ApF/Nr8ADX
         8WuVxQwjZzQsaeCmmGVZxu5Wm2nPLsmIG4rj2dbTjwvKMRdypG6Mb1Yooa3eT+seMgty
         C2Ma8ohJQMUuvoVl33uMdcHw5DxIhmKPlz19mqEf49kAw03OAnWNViaSGeSHAbRgyW+o
         pKYAJV/Pv4sM5EFiCfdtb04ZJqqQX4RnmOnZPBrJEEu1vGj+HZfHWtPTDb1MwGPZj8+2
         gJaQ==
X-Forwarded-Encrypted: i=1; AL+hErFz3iAr+E71dasfcXV4f/aqVmYTYWfqHvvXFrAOXkwl7P/TnkmHvqRXKxPmwcSW8ECtR6fEA0MLzgBIwZM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gNEsAad+zNr8wdmfUeq5Npp09YAaGG530CASoAZI9XYAwPzol
	8IrbhMyxlI1ZBuuDRvas0RreSCn5wR/4ETzHgnuPr1ZPpGtyJWhg4Tx0SqF5pT0cvA==
X-Gm-Gg: AZFdTZdymIaNO6xCFurP3qjhFFEwx2t6tSKLI+ZG2zIbZgbVPlq2SPluFhO7mwhG4WC
	clx+Mega5OuRs5t0kozs82mO8MV5zFnQlLDqlrAQLVQHDaC6Ofvhb4owbC9Frk+gwTi/QH2Azk0
	Dr7qag8eUEQCVjShIgKbFpd9yQ7wEdq+D7AwUVIoF1vnyyB6B9VsEDamqaOGymdENHPJ1ofUW8B
	Iivflz8EDkqh1lSAJ4assqfhm3mtqL2xy3MXyMPN15a8WTPUB3GhG4+ckEr/2vIM1sjXBPXjGlT
	IFthS9ONDbG7W5YaNgo92EGM/fzG6B91INj4Kd7xtZ6I/dTTi00wDfwFySXUXQOADUieGSReIqi
	nYMxWW6d/mu2VMU9Q33SLd63nDhHDCdbW/em5wk0eDqqt4sv4rY9cOv3atYbIWZoSOzxEfEBs5i
	ySr8RLaFajI4x3E0kjw9qgUQWWLfgqldr/WKU9poUv9EjyBE8K5S73s7ylYOFxn42IL2ftxmm/c
	tn4Tq17+bIZ0G+gXXY2i5ClYVqE2WrzSuXs4jQ2DvkBsg5Amg4NRnpwy9yCs+YOfscFXX5rJF3U
	7Gt9a47eU46V9KSxvCiSwKXwxGx7YcTAZY9oHjoYnGe311MqDCWKvCglOE5qqo7NxAMBN5ZWNZ4
	214EUcaIM638p+Z+SJZHwctBEzlskOghFQpUgbjuLxeCLTjN9cppcdef9nQreKzHlc1yFTabton
	UaPWacCb1AoMnqFP5bFRQdv9zw1Kzq5gPzyHupqCt/iU3V55T2ah0ZGWVsT83WRw+QvSwQud0ll
	srb4lIhZ7Tzz7wmw9KFC/zlie6+LNClZhmR0rVuoTb0+xRjA2X0UI+2X56j9ske1pXPrj2Oq/ZZ
	arsI6tKjiqiDzxUgiyjnBMZy+4yoqCZR/uBeqYH+gQ4u
X-Received: by 2002:a17:907:7b89:b0:c52:1f8a:6597 with SMTP id a640c23a62f3a-c52619f69demr486327366b.4.1796551506207;
        Sun, 06 Dec 2026 02:05:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affa7c.dip0.t-ipconnect.de. [84.175.250.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2baac1sm329371166b.1.2026.12.06.02.05.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:05:05 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/7] net: dsa: bridge numbers across switches
Date: Sun,  6 Dec 2026 11:04:57 +0100
Message-ID: <20261206100504.1409651-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

This is the bridge-number half of v1, split off at Willem de Bruijn's
request. Patches 1-3 of v1 (offload_fwd_mark at xmit) are superseded by
"net: dsa: FDB events and tagging after a port left its bridge" v4:
https://lore.kernel.org/all/20261206092438.95580-1-julius@bairaktaris.de/
v1: https://lore.kernel.org/all/20261128165206.3248835-1-julius@bairaktaris.de/

DSA hands out bridge numbers across all trees; a bridge with ports in
several trees has one number, and each switch has a limit
(max_num_bridges).

1. dsa_bridge_num_find() returns 0 from a tree that offloads the bridge
   without a number, and a later tree then takes a second number for
   the same bridge.
2. A switch that joins a bridge another switch numbered gets the number
   without a check against its own limit.
3. On 32-bit, mxl862xx can take number 32, past the end of the bitmap.
4. A bridge loses its number when its last port in one tree leaves
   while another tree still uses it.
5. Every join overwrites the tx_fwd_offload of the shared struct
   dsa_bridge, and mv88e6xxx then skips the PVT remap on leave.
6. A failed join is undone with dp->bridge still set and the bridge as
   it was before the join, so mv88e6xxx keeps the port in the bridge's
   port VLAN maps, and the port keeps the bridge's learning, STP state
   and VLAN filtering.
7. Trees, ports and switch notifiers are added and removed under
   dsa2_mutex only, while bridge code walks them under rtnl_lock().

2-4 were found by an LLM review (Claude), 1, 5, 6 and 7 by the reviews
of v1 and of this version. Tested in QEMU (x86_64, KASAN, lockdep) with
dsa_loop changed for the test (switches in up to three trees,
per-switch bridge limits and ageing limit, a sleep in its cross-chip
bridge callbacks and teardown; not part of this series), on veth
conduits, one run each:
- three trees, the middle one without numbers, a bridge with a port in
  each, the port of the first tree taken out, a new bridge created
  there: on net the new bridge gets the number the third tree still
  uses; with the series the next free one (1 and 4);
- the bridge numbered by the third tree, then joined by the second and
  the first: on net the first tree gets a second number (2 against 1);
  with the series the third tree's (1);
- two trees with limits 31 and 1: on net the second is handed bridge
  number 2; with the series its port is bridged in software with "Range
  of offloadable bridges exceeded" (2);
- a join to a VLAN-aware bridge that fails in
  dsa_port_switchdev_sync_attrs() (bridge ageing time below the
  switch's minimum): on net the driver's leave callback runs with
  dp->bridge still set, and the port is left learning, in STP state
  disabled and VLAN filtering; with the series the callback runs with
  dp->bridge NULL, as on a normal leave, and the port is back to no
  learning, forwarding and no VLAN filtering (6);
- unbind/bind of one switch against bridge join/leave on the other
  tree, 20 ms sleeps in the cross-chip callbacks and teardown: on net a
  general protection fault in notifier_call_chain() from dsa_broadcast(),
  calling through the freed switch's memory, within the first seconds; with the series 704 unbind/bind and 944 join/leave cycles in
  150 s, no splat (7).
3 and 5 are from reading: dsa_loop has too few ports for 32 bridges and
no PVT.

I used Claude (Anthropic) to help write these patches.

Changes in v2:
- split from v1 (patches 4-6 there) (Willem de Bruijn); 1, 5, 6 and 7
  are new;
- 1: unnumbered trees are skipped by dsa_bridge_num_find() (Sashiko,
  Willem de Bruijn);
- 2: own extack for a bridge offloaded without a number, join order in
  the message (Sashiko);
- 4: Fixes d3eed0e57d5d (Sashiko, Willem de Bruijn), relies on 1;
- 5 and 7: from the Sashiko review of v1; 7 also covers the switch
  notifiers;
- 6: from the review of this version.

Julius Bairaktaris (7):
  net: dsa: look up a bridge number only in trees that numbered it
  net: dsa: do not hand a switch a bridge number above its limit
  net: dsa: do not take a bridge number past the end of the bitmap
  net: dsa: keep a bridge number while another tree uses it
  net: dsa: only set the shared TX forwarding offload flag on bridge
    join
  net: dsa: undo a failed bridge join in the order of a leave
  net: dsa: change the tree, port and notifier lists under rtnl_lock()

 net/dsa/dsa.c    | 32 +++++++++++++++++++++++++++-----
 net/dsa/port.c   | 33 ++++++++++++++++++++++++++++++---
 net/dsa/switch.c | 11 ++++++++++-
 3 files changed, 67 insertions(+), 9 deletions(-)


base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
-- 
2.53.0

