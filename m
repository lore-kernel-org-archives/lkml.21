Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657652;
	b=I/8x9dEK/KtzBlG5w00AMKCI/yEizDkVVzizZzSF4ep0zdpibI9DZT35p7PY9AwzsZlV
	 +j1AML5ZwoA7/+7I4eio+3NS/hI+RTqwxlIFIs6C0/96KGuw2e0/tRoDp18CY2jPTjn7K
	 VPSm/fAEazG6umYUjF3dh7f4hV4oibQHYFKEb4h7Lp29lNApGsUL8CdWfDsICnhh81WXW
	 hCwZEyQZDnMJ5Up1Cxm+Ik5VOcUtqnUzqd1fUxgfHNXJYxOdQif7eFQvIm3U0SEMRuUlm
	 0riToHV0Ss5Ah5l1cgs3FaUPCeGx0aaXWOJnlf41XEaa8K0w0mlhGjHtS8wO3Svo4Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=DSyeJTdaVBM/Up0plg8IXvIkv1Qyf51EP+4fH1tzf5I=;
	b=TJ+Gu7QtXVNqjq9EcElz4PPy1BaM3jzEalCIEZ7HH9hEOYEdpOQZH5pj/vCkLuM+dvHi
	 zDVQ7EYgrWi3mLbQrsElTIbMpDBJVqAlnHmVpcLjySeHXj/usMG2KmEkQdEdW3NYU0LZD
	 JlJyf/xaIUODHWmxUsOmYf7CkSqGgfMm2kuVfMi1MdjcrTUHEvhmZGKXysltoKZ+czKI1
	 mRVFllFPtJkcnHBbDiPmlc34JnTgWbk/Hx96Ag6J7FKsavZDWuz5LWiA0M5MSleNbzHEU
	 hlHkUSqq6UISGR8diZLGbHqZAe01n1N21yzwTdmqDb2sXUWd83DnC20pnR6gzWtS4LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gSsv060Z;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 982FA606A33F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 982FA606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gSsv060Z
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8dfd7870927so1129319b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:34:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657642; x=1797262442; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DSyeJTdaVBM/Up0plg8IXvIkv1Qyf51EP+4fH1tzf5I=;
        b=gSsv060ZNXTnBS/4lQc9+3/9+pu0OXEGqsdTVHMlAG3gi0/SGrGqcow5VtdhpF+cW9
         B1sFuk/JOdv94kttUTwcMq9RdMCAwDe6GbcYpiLrn1eZbscouv8lHenInL1Trwe5H/ZO
         krJqsRIBzB3HAp6Zka8xJvoUe93GCOzQhUs9w3zIaI5AqJWgFeLgOpAYFs1fQBhc+UTW
         13R6JP8kqo+Cim8qCbeOLZLH5fwYfunj7ueoOS7EYzYVN0aUyE0oa/CqTjjk+D+E227E
         SP0RBUl8WhcnNs36l3/TKRhfEasmkizHFNWIiWAzEFXpf5K+ui7oz3NFs9jJlDRm2a8e
         G8qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657642; x=1797262442;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DSyeJTdaVBM/Up0plg8IXvIkv1Qyf51EP+4fH1tzf5I=;
        b=RaEg99Eyk/GOHfFHcHXNeKqkCtSTB4gmW0qruG8nEL7I/uorn2I3wBUuZnqPlrd4+x
         nB3pX93ju9dg9PTtGAGVZARcMsfQ9RtTBFjV4JaG8tTbgKXDoqr0G72fHmuOslzPSqve
         zcrhqEWxM7dcSZZGGhXXKp2Ue7a8g8/WBZug/jXNJrojkcpPU4L6x5Xt1/TAKZACDTE2
         DOccfnzIQ/6Ryd4zvFJkqYfXHEuqu3fYDMuMr2ft8AKZP6Lpkui9WsL6YPF6oXbffqcJ
         UVnDVNyivO4LDWkWc+SCPIERgCyl8m10PkDRYuX6gYjK24mondCb30mduiRn4DuONRk3
         A9gA==
X-Forwarded-Encrypted: i=1; AL+hErGj2C3YxBkN8IrPIgnFxaidVN64wM93+UdDQ292/GCsslIQoFmiyZX9zfyncIpr7P+d8eDsbDPNaYoLpXw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Reh/fYZ/g29Mv0+KeEffD6NogrUkqyJ6j7fZO1cqsK+XdE6av
	2ZLACgjmrsJZriRG52HG8UoV9M1S6dtJYrKUZ0GCr9nHBoy/Uf08r3LW
X-Gm-Gg: AZFdTZc629/utjFfnCKBhvYHqSI/36U4tslc0V0NXkXr9tfByCXBBIk8jSEzxaFs96x
	+/Jj0u8KTDRPNBk1hJtHH9ABfuDyFMVXV66B5fAr/IIo4+VoCFFg+9iQhfR4q/hlt5JyY28ZZnc
	Wgfx0PjnyOrFXayoL4QNBtkRiv2ElWQEuHARqobrhFhEDSsPhf3dcytZCdmwcdkak1adK/9kXN9
	XVVBiRKDkZYjTyIbPIMnXyD2d0oyntoYaVtop6PCDtwoduUaQP8J+Se+36JwwAx2wA6DOz2hDow
	rKxKbwX5cCwtpctM+bjeGdiApOZbwCALdl31LsMUZI0xNcTYxREufB9Am2VPwAqkL64QnTZzWEb
	b+UM1THsdIL5YVjtSPqrcAvxhDLLMSSdk5pAse01kCqGLfANcdAvd0A64Pa668ARkXd4mgI0q8P
	AjxNli8Cmc/UbwKTEWaAmwDCw/QcG+Y6vo51n1XntmoWgX2b+PPVfo0QZrzWNyiB4VD958ZRYBI
	XahFK5zclCtgiRZGgHoy4lxCvKtha0V7ZOpKv+ZjPRlKjn6GbuTFhtX6V3AFGGdQ1c7Gd4GlTVw
	DmErbbB5e0HvPt0DWEAigkShPGG/xVNYVQ2K+W9E
X-Received: by 2002:a05:6a00:4fd4:b0:8e2:1e8e:26de with SMTP id d2e1a72fcca58-8e21e8e273dmr2723722b3a.6.1796657641710;
        Mon, 07 Dec 2026 07:34:01 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128bf1f0sm6209542b3a.22.2026.12.07.07.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:34:01 -0800 (PST)
Subject: [PATCH net] net: dsa: mt7530: skip multicast entries in
 mt7530_port_fdb_dump()
From: Alex Guo <alexguo1023@gmail.com>
To: "Chester A. Unal" <chester.a.unal@arinc9.com>,
 Daniel Golle <daniel@makrotopia.org>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Mon, 07 Dec 2026 15:33:55 +0000
Message-ID: <179665763555.1182088.8020433850367911296@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

mt7530_port_fdb_dump() walks the whole ARL table and reports every
entry whose port map contains the port. Since MDB support was added,
mt7530_port_mdb_add() installs multicast groups as static entries in
the same ARL table, so these groups are also reported through the
unicast FDB dump.

This happens whenever a multicast group is offloaded to a port, e.g.
with "bridge mdb add dev br0 port swp0 grp 239.1.1.1" or by IGMP/MLD
snooping: the group address then shows up in "bridge fdb show" as a
static FDB entry of that port.

Skip multicast addresses in the dump, as done for b53 in commit
d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()").

Fixes: 5a30833b9a16 ("net: dsa: mt7530: support MDB and bridge flag operations")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Similar fixes:
- d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()"): same
  subsystem, ARL table shared by FDB and MDB, fixed with
  is_multicast_ether_addr() in the dump.
- 02c652f54650 ("net: dsa: sja1105: hide all multicast addresses from
  "bridge fdb show""): same bug and same fix shape (the seed of this report).

Other DSA drivers have the same pattern (qca8k, ocelot/felix, netc, dpaa2
switch are separate reports); this patch only touches mt7530.

 drivers/net/dsa/mt7530.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
index d5a199293f78..c89c8e7334ba 100644
--- a/drivers/net/dsa/mt7530.c
+++ b/drivers/net/dsa/mt7530.c
@@ -1776,7 +1776,11 @@ mt7530_port_fdb_dump(struct dsa_switch *ds, int port,
 	do {
 		if (rsp & ATC_SRCH_HIT) {
 			mt7530_fdb_read(priv, &_fdb);
-			if (_fdb.port_mask & BIT(port)) {
+			/* The ARL table is shared by fdb and mdb entries,
+			 * only report unicast addresses here.
+			 */
+			if (_fdb.port_mask & BIT(port) &&
+			    !is_multicast_ether_addr(_fdb.mac)) {
 				ret = cb(_fdb.mac, _fdb.vid, _fdb.noarp,
 					 data);
 				if (ret < 0)
-- 
2.43.0

