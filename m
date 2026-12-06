Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551510;
	b=zMv6UzbZeXbwv+hAbB0iMaWCm3Z6YvBqqEhhe7fnQaMu+ZIqK54DvoxZ8yXE3ILKaROr
	 W0fozwL5ywUKWjeu7qm/5ZG0d34D8DXQv9AkkkR7atzqwvUTYV9Ayf4ORBWlbRxEEjZ2M
	 ZckH4Wic6iNRnHxE7hFfIUJyhvmGYI5v2uYm53P8lm1RbcWlsqwE7a3KDFENcBOwg+5Wp
	 4bjXheTE42DviDOIzanHig3Bi849sUQkBIrztHegL3wEr7Rkm2D/IGhnL4KS+FmhCxmW1
	 /zt5rVc6w57GXZrZKnCAYaCZbrGi0JoEXDNhiTxD8FF1tCoFLsitrF1GzSrcljWs+ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GZXxas7ocw1KWCVQG8HPVT3hHEfoWqhx/nq8UpK7Ug0=;
	b=Jscpm6Ok1X1/9Y/c7+FZuLGOOz+hv9+truuyzzeEaXvPapn2g8QhSGMi/x4CNM0cs0EM
	 2LMqztTZ7yT1dniQUKbytjwgr6pFry+yjItsEZ+aivmMtCmPvNoFgxsDIvlRSmGxtUGlp
	 9ts5PKQgWcRR1EAYCKDSs6CdSabCmEYQpVs5V6LlC0H6PgLF58zISAQEKlLUCZzH9gAHV
	 rghLal4EfAnnqeoMRR58bTQjViNmG6ByPgmz0dNHSjRBStPTJVy1DKT0M7+nOq/YrNxsJ
	 JsGBVmO8TRkjoXGPf7iOqS9r7MVZwJxxkO4u9i0/QwKA5Ye1fgXTIgk1BtF5jp/T+Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hbDSDcih;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58754606A68D
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58754606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hbDSDcih
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5552e47aa3so17366366b.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796551509; x=1797156309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GZXxas7ocw1KWCVQG8HPVT3hHEfoWqhx/nq8UpK7Ug0=;
        b=hbDSDcih4i7SLa2+KgMLk57lEWn6cR4egruamNLBKtSKdfZt8Vcu2VSe1IjmweNWn8
         2gnYWTmWj6NwuhnwL8gad1Ptqr2MFHxoztJHR2+MQ202obCsIjQy6Ktrned4TpTXleXv
         zsMAZUY2z6bXxxrE3j8eBZVBX0r4T6pgkoc9+tZFECT9PCAKgJZ2gFIMJEMv0xyVe6g2
         Xs9tiPN4I106NNV+m4/I0DJW68ru6elFlJeRpDY1DcnJryMhb7QQ/EXM9AuKFhp1N933
         gHYZ4hjm4pc6wuOmI/F81rvigUx2fY6/s8o7vrIecyXJs5d0UlbJ9YlmSjZXopge2wvr
         4NpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551509; x=1797156309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GZXxas7ocw1KWCVQG8HPVT3hHEfoWqhx/nq8UpK7Ug0=;
        b=EjBbFFLI4zyEUClFPdiK8tKbHeqLFScUcMAMNxmaxX7iXesB3naj5rK83DEYBXek/R
         +5etW6TUqiqbMhHxMuUL4urjlz+FRtUFrfR/Hryu4UNHPIFTNH8dub0Eabd7pz0+kS/7
         URyG4oFEkXboaDaWaJQE9o9ZIKlZIZWOOWOKd6DYY9HZy7JIXcwrsScptQC+mIjrR4TN
         gA9MN3Lemfz6S+9eYQuUldq/FqV2zV8DSkm9TtDbm3Z6oRCX7RreOk4lUan3rErIsKQY
         8lzGp7L0iG12BPFgZayRi5cT/z+7T938Dy6myWOuz+757iRf0d7fAANC5OAjIqiqKCSc
         IriA==
X-Forwarded-Encrypted: i=1; AL+hErFADt6ES31TScQjPckz/3ahkdH6jt6MRKUMOruvuuWUivDT7GaMRLJFEW3WSuVpp5lCUWvHQeztIHDlznI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MDt0bNg7dTWUh3Lrjc0EtaDjmEaynzG28+7x9UyXHZv5qEHlT
	n+kJVrRoJTvw506MoGBdD+DFlY6CFJ5sjOcj06z2SAQzsG6qclw4P/NhR8DVe4AUFA==
X-Gm-Gg: AZFdTZc6951N3gq8w8Kvc/xsL2xyHK2nG2UlZXDz9pBs8u2gop20UfdvcuJ9lUck49P
	p14w2+gveRSO2viD8prDDcO68mz+vVyx/GRC/FyYQ1cpDprZNIo1nHRuSzEIkMqp8YsZfERzonV
	PUPzyo1cqbTYhb828ieX28Rl0UqSFjStLu5O1MRjWI3L60IcXpMH6N9NsKQXQwJxpAP58AhXFiW
	xXLSR3wSvD0ohMY7nkJur+f0F4+LRo6u15D9X67hkx87z/e7U9k6OvIGr7dCTNr6vaUF8D7XzH+
	RxGyuWgJkMoKhSrQOYTHZonRocXutxiAETc2yumudNGCh+jn7LsRiuCqpuuLFRhRLcTswdMi3oS
	j7lw4s+ZfIx3P7AZ4FGlfR2DTUI5KjfOGasFUWOorO7YsWpIrbEu8+ULWKfbBFvZ5xT4+L50yIO
	hvMrQu4auWh7JjRXVwrPlD2w4D3xOcZ/8aLCpjKw9nd5IkHriLVnR6mX31+RSCsVOsm9wL9uwYs
	ZzH660FbNPAIK9IDFz7QfxPZasW+h8qQKcfkLIsaJvWF/8Q+Dqjr95YOJu9h5R+J6xomhHPi+QH
	/n5NWaX2UJTC3PtA9BaM6t0tlQZudFMwG28jtX9Ll/iQijHFrIwxObALvtlSzr9oS2YENeCV8VU
	iAx/TdbZPJiXTanSoxzMvdkPkrV8lY7LD2hPtx9F16Gu6GmbOyiDrAEp4leT8BsUor8oT7Q7R3P
	ZYFOODe4f/V4j6Ubl24C04dUcR/bYffuPvcBxlRlTfbbgt7Sn+IHXREHY9bbB1jt4HJ+E85KVnS
	Lxfi5ayYMULhiEzg1Ql5X4HOPSM9UqjJ9BmAvugevZH3RkEL6AlCm8af/LzSEWUYrdLrW8CTqw6
	T3Nk9113xzG5HkGOAtHsTxP2N9UgKAqgFXLzVt7pMPQ=
X-Received: by 2002:a17:907:1ca3:b0:c55:5775:26fa with SMTP id a640c23a62f3a-c55577528f2mr27494666b.9.1796551508693;
        Sun, 06 Dec 2026 02:05:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affa7c.dip0.t-ipconnect.de. [84.175.250.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2baac1sm329371166b.1.2026.12.06.02.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:05:08 -0800 (PST)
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
Subject: [PATCH net v2 2/7] net: dsa: do not hand a switch a bridge number above its limit
Date: Sun,  6 Dec 2026 11:04:59 +0100
Message-ID: <20261206100504.1409651-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206100504.1409651-1-julius@bairaktaris.de>
References: <20261206100504.1409651-1-julius@bairaktaris.de>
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

Bridge numbers are unique across all DSA trees, and each switch tells
dsa_bridge_num_get() the largest number it can use (max_num_bridges).
The limit is checked only when the bridge gets its number. A switch
that joins a bridge which another switch, with a larger limit, has
numbered already gets that number unchecked. With an mv88e6xxx tree
(limit up to 31) or an mxl862xx tree (48) beside a sja1105 or vsc73xx
tree (DSA_TAG_8021Q_MAX_NUM_BRIDGES, 7) and eight or more offloaded
bridges, the tag_8021q switch encodes number 9 in the three VBID bits of
its bridge VLAN (dsa_tag_8021q_bridge_vid()), so bridge 9 gets the VLAN
of bridge 1 and the two share a broadcast domain in the switch. An
mxl862xx tree beside an mv88e6xxx one with 32 or more bridges overflows
the device field of the DSA header in the same way.

Return 0 for a number beyond the limit in that case too. Refuse the
same in dsa_port_bridge_create() when the bridge is found in the tree,
where another switch of the tree may have numbered it beyond this
switch's limit, or not at all: an mv88e6xxx chip without a PVT has
max_num_bridges 0 and leaves the bridge at number 0, which a chip with
a PVT would take. The port is then bridged in software, with its own
extack message for the unnumbered case. Which ports are offloaded then
depends on the order in which they join. The bridge is not renumbered
for the later port: the ports that joined earlier were set up with
number 0, and a new number would have to reach all of them.

Fixes: f5e165e72b29 ("net: dsa: track unique bridge numbers across all DSA switch trees")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2 (v1 4/6): own extack message for a bridge that another switch of the
tree offloads without a number, and a sentence on join order (Sashiko);
applies to net without v1 1/6.
 net/dsa/dsa.c  |  5 +++++
 net/dsa/port.c | 15 +++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/net/dsa/dsa.c b/net/dsa/dsa.c
index 3c11d22ca776..9c2cb9ed2966 100644
--- a/net/dsa/dsa.c
+++ b/net/dsa/dsa.c
@@ -163,6 +163,11 @@ unsigned int dsa_bridge_num_get(const struct net_device *bridge_dev, int max)
 			return 0;
 
 		set_bit(bridge_num, &dsa_fwd_offloading_bridges);
+	} else if (bridge_num > max) {
+		/* A switch with a larger limit, maybe in another tree, numbered
+		 * this bridge already, beyond what this switch can encode
+		 */
+		return 0;
 	}
 
 	return bridge_num;
diff --git a/net/dsa/port.c b/net/dsa/port.c
index 1f5536c0dffc..f71dfd78bf7c 100644
--- a/net/dsa/port.c
+++ b/net/dsa/port.c
@@ -426,6 +426,21 @@ static int dsa_port_bridge_create(struct dsa_port *dp,
 
 	bridge = dsa_tree_bridge_find(ds->dst, br);
 	if (bridge) {
+		/* Another switch of the tree offloads the bridge without a
+		 * number, or under one beyond this switch's limit
+		 */
+		if (ds->max_num_bridges && !bridge->num) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Bridge offloaded without a number by another switch of the tree");
+			return -EOPNOTSUPP;
+		}
+
+		if (ds->max_num_bridges && bridge->num > ds->max_num_bridges) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Range of offloadable bridges exceeded");
+			return -EOPNOTSUPP;
+		}
+
 		refcount_inc(&bridge->refcount);
 		dp->bridge = bridge;
 		return 0;
-- 
2.53.0

