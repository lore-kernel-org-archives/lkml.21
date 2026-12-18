Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589382;
	b=CV/YRnKss7Sx5n6bjFcmRF+rXH8cSsqGV4QAfiRMm1nYO13ga/u7sf6w1W58U0na0xpE
	 9b9/J7biGd21dgNud/G46AJfppZBKQJG6Mh82mzZl0jEOVXdpzpwbiUdJ7AXYj1tafppe
	 V+ybW87cEmwPvhnItqk0uSbcJDC91CfUQiH23OQ5SnsqkDiO4nhRY5lKd1POSxrLOG2ul
	 cEv5Y9JjjaOiMpLkStTjaJAMju/ereAwhRABlkY/FlLqIyFZ8/mg0+xF19RnjiL/k946u
	 63+RR+pE8tLVuEFhH/kRpR6X7Z/gj/o7FY68svwvZLDVOEIaQhI0f7MdnapRfffIC3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ku2cu5k0O2sMvJYuT5nl2FubI3ybu1TCJgCkd/STmVo=;
	b=QHsXxtGZSPZP7VCxu0d1TH6jQL1z0NWaozv07OIuh1ZwrNjEWAEixg12otf+u3kue7Hn
	 LcRuAL7ZLzWk16ooKF0aXo9YFtTrtU6NuTMsN0jMuLe/gseTzIT/PfcsjwugdMMrOqANR
	 FQmJ3vQk2LL2XukYPGctqvM9ibR1n0MAMs2gwTM1DFE5c5RXW95/P9EnQ6LHJNh3+7zMf
	 Kz9rmrWvlDo3guCNt74zJ2U4IeT5GhhG7/t8hsrDHXPNKiMIsUzkMIiiaj+NDd/lMXvDN
	 SVy5z6JQAeMlipaBi3AEtxGjm8SKsNC5cMsFTfJn21mmcJkvAYnA/X2bO8JyU8uF8Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OeXkkfjx;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 773D260A381E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 773D260A381E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OeXkkfjx
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c92a83cbb1so2640548a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589381; x=1798194181; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ku2cu5k0O2sMvJYuT5nl2FubI3ybu1TCJgCkd/STmVo=;
        b=OeXkkfjx7xzwfZqkbPtqFSk4A6zOPo0TsleHkJRuIlctVCFcbMFvsHiy6MLyfP88xp
         9W0lUCnxbmuL39YNObs0PQeJgYkvi9/OM5rgWYIfJD1zd6nPGI+GO2eMEKMVBn8LJZeb
         oKRI1T4B9Dbpn2YdPePPueT3xv1hn2vpoVlR4W9A66aXDf6a120Y6M/4goIcE06Ol5gl
         UusutlMSCCrnxcfNVliMSLc7rQub2HbCLZmxyZg1forHkNiqdj9CJ17gxVgCfX5T0Duy
         FStn4wi2Llo+H4tayi2abXz+0SZlOcrY1csIzB3E4dcl5/lgXP3r5Anfvv1V0BJ7LF8P
         a7hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589381; x=1798194181;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ku2cu5k0O2sMvJYuT5nl2FubI3ybu1TCJgCkd/STmVo=;
        b=HptEsZ8T3n/O9eE6uIK2kd+WXK8zgdEZupu/LGdXEZ2WdLQw4DPWezqzmMxYK6seyf
         1I09GUmUjV+6xJxZkZ1kA2LgyCVxc8vunTHxRFqJzZHJ69IhzQ5jalWPAib9kT4IF2jK
         NVx4j/2UFy0tlV9KeQVTKKl65K1MRAiwdMrXZmS2LGzZQj7oognOhRtPqhNtU9eEVkMX
         N7nWLTU7IIgy3WJr2J2PDI+hFoqHXPElCpRcF3mK0zJhI8pfEVTLAhld1pOXZidaRGau
         09OiCKBjXfPL4L8DyXpecgQ56wIlxMhmfq9XSYry4I3O2hfFwWQYXAhsgNJj25jIieW3
         g+eg==
X-Forwarded-Encrypted: i=1; AL+hErGQZHTuSRsOU1xVqATj2xR30EylRTmUxun8sMsKzs5PxKbvWgEQ25jo4HLIPQqrs7XQ8QFYyT3RJb0GwT0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2Oq5UgPjWeJ6PL8vhxFuLHbanUfVlizpJD93ZIjiloUm9DZbX
	H1mMZhw6tHm0Ci3P5UiDNbpqR7x9vBrlrxBRZxrj4dzTxoxd6//tBY7ZwL4w9N7G1Q==
X-Gm-Gg: AZFdTZef7cuhdpOWnwjC9dm2VUc8lpYLItTLchm98KWc4v4t/zWJUMNvHupm02Ov6vZ
	PgNNFURVTe6TwZxX2jihMRj/YTJTrjw6i+7zYBCa75vFHRQ/VxcEQKm3eE4/UNJ2tVeDkgq5uvJ
	YsJB40EApCUEyaiwcrRGsghIutWiNkhqe3srmFEv3qU7ThxGiOrTFKi54JAE+fTpVqHzDj9vzlI
	u2mTw1AvuVE7VfgyQKh/ucRefJZBBcPCDO8HZ2X4myPjwLVm/N/wtHoeP/9jJG9ulpTyR8pkyTB
	PUGrI2T9FqaFNH2xnxMHNbseCu5cMQkQzgKhB3zeWXhCh/y1pdgSUX9A65FjhcqR5FfNG4aeU4B
	hRfXkIkYP8WP29kzVO7OOIXx4Cq3GXdZdvqvwYowOL6GDIG54FVW/l320DserwI/xoZq6jWcdx0
	8qZnGnHRmCfYZ5ROyhEoV5wyc/RPCwPMI1T86wCpYILSEyHoaekR6A6rF1POZyO96Yh1gSzBmQm
	SInr87v0pwBmYQt2Id4lad6MpLVpZJfKWFclDWOJ0OtTK3hNEYvVwqM+148FEGlj/wbmAUPProQ
	LShXGz4a2UgoBJlOFMxrBt0b1CNUszfu9erdx1PMDJb35KZH6gd5H2h8DvV1RDLV/AL0tJu5cpl
	9CJO97of9F23aKjj01JdVBShd+DSnzbc2AkPHeX1kXZW6krJ9v8WEKdrpt8mJnIyi51vMKMkeg1
	dH7zNQoavNGv7Itj36FRtJFxaYwOsv/BSS1Pl18JFrvHlmoyn7F0eQqwH4ZEaDNKgbYjuBV/z34
	RJoZJ0WnyV3EVdwxgw0nZo7JOS3HK7SArMZn39vOFkDjJM+trNwSga9d/arYdIUh0c7Mk50MqW3
	7cxiw4/weAfkK+zxoPPsKVtVIVvgIM4cIeg=
X-Received: by 2002:a05:6402:42d2:b0:6ba:857e:ae8b with SMTP id 4fb4d7f45d1cf-6ccb0fd749emr923130a12.44.1797589380636;
        Fri, 18 Dec 2026 02:23:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb28ec5868sm1587666a12.11.2026.12.18.02.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:59 -0800 (PST)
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
	Pawel Dembicki <paweldembicki@gmail.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v4 1/2] net: dsa: tag_8021q: undo a partial VLAN add on the ports of a switch
Date: Fri, 18 Dec 2026 11:22:57 +0100
Message-ID: <20261218102258.3270851-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218102258.3270851-1-julius@bairaktaris.de>
References: <20261218102258.3270851-1-julius@bairaktaris.de>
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

dsa_switch_tag_8021q_vlan_add() walks the ports of a switch, adds the
VLAN to the target user port and to every CPU and DSA port, and returns
on the first error without undoing the ports already done. The caller
treats the notification as failed and does not delete the VLAN, so a
user port can keep a tag_8021q VLAN as its PVID without its CPU and DSA
port entries, and an earlier CPU or DSA port keeps an entry and a
reference nobody drops.

This happens when the second step fails after the first succeeded: a
user port numbered below the CPU port, or a second CPU or DSA port.
dsa_tag_8021q_register(), dsa_tag_8021q_bridge_join() and
dsa_tag_8021q_bridge_leave() all add VLANs this way. On felix the
standalone VLAN of a user port is a set of VCAP rules, which stay
installed after felix falls back to its NPI tagger.

Add the VLAN to the CPU and DSA ports first and to the user port last,
and on an error delete it from the CPU and DSA ports already done. The
user port then gets the VLAN only after the CPU and DSA ports of its
switch, and a failure on one of those leaves the user port's VLANs and
PVID as they were. Deleting the VLAN from the user port instead would
not bring back its previous PVID on sja1105 and vsc73xx. Deletion now
takes the user port first. Switches notified before the failing one keep
the VLAN: dsa_tree_notify() and dsa_broadcast() do not undo it on them.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4:
- Comments and message: the order covers the ports of one switch;
  switches notified before the failing one keep the VLAN, which
  dsa_tree_notify() and dsa_broadcast() do not undo; deletion takes the
  user port first, the CPU and DSA ports in the same order as the add
  (Sashiko).
- Rebased onto net-next d3b2e59b37b1.
v3:
- Add the VLAN to the CPU and DSA ports first and to the user port
  last, so that a failure no longer deletes it from the user port,
  whose earlier PVID sja1105 and vsc73xx do not restore (Sashiko).
- net-next instead of net, without the Fixes tag.
v2: new. Sashiko's review and Willem de Bruijn's review of v1 found
that the partial add of the failing port is not undone.
v3: https://lore.kernel.org/netdev/20261212155523.2509590-2-julius@bairaktaris.de/

Reproduced in QEMU (x86_64, KASAN) with dsa_loop given the tag_8021q
ops and a CPU-port tag_8021q_vlan_add() that fails once (test-only),
on net-next 82560a7ce5dd with v3, whose code v4 keeps, 3 runs each:
a failed tag_8021q register and a failed bridge join leave no VLAN
added without a delete, and the failed join does not touch lan1,
whose PVID stays its standalone VLAN 3072. On net without the series
the join leaves VLAN 3088 as the PVID of lan1.

 net/dsa/tag_8021q.c | 51 +++++++++++++++++++++++++++++----------------
 1 file changed, 33 insertions(+), 18 deletions(-)

diff --git a/net/dsa/tag_8021q.c b/net/dsa/tag_8021q.c
index f91646e60246..239e768c839d 100644
--- a/net/dsa/tag_8021q.c
+++ b/net/dsa/tag_8021q.c
@@ -207,13 +207,6 @@ static int dsa_port_do_tag_8021q_vlan_del(struct dsa_port *dp, u16 vid)
 	return 0;
 }
 
-static bool
-dsa_port_tag_8021q_vlan_match(struct dsa_port *dp,
-			      struct dsa_notifier_tag_8021q_vlan_info *info)
-{
-	return dsa_port_is_dsa(dp) || dsa_port_is_cpu(dp) || dp == info->dp;
-}
-
 int dsa_switch_tag_8021q_vlan_add(struct dsa_switch *ds,
 				  struct dsa_notifier_tag_8021q_vlan_info *info)
 {
@@ -228,22 +221,35 @@ int dsa_switch_tag_8021q_vlan_add(struct dsa_switch *ds,
 	if (!ds->ops->tag_8021q_vlan_add || !ds->tag_8021q_ctx)
 		return 0;
 
+	/* This switch's CPU and DSA ports first and the user port last, so a
+	 * failure on one of them is undone here without touching the user port.
+	 */
 	dsa_switch_for_each_port(dp, ds) {
-		if (dsa_port_tag_8021q_vlan_match(dp, info)) {
-			u16 flags = 0;
-
-			if (dsa_port_is_user(dp))
-				flags |= BRIDGE_VLAN_INFO_UNTAGGED |
-					 BRIDGE_VLAN_INFO_PVID;
-
-			err = dsa_port_do_tag_8021q_vlan_add(dp, info->vid,
-							     flags);
+		if (dsa_port_is_cpu(dp) || dsa_port_is_dsa(dp)) {
+			err = dsa_port_do_tag_8021q_vlan_add(dp, info->vid, 0);
 			if (err)
-				return err;
+				goto rollback;
 		}
 	}
 
+	if (info->dp->ds == ds) {
+		struct dsa_port *user_dp = dsa_to_port(ds, info->dp->index);
+
+		err = dsa_port_do_tag_8021q_vlan_add(user_dp, info->vid,
+						     BRIDGE_VLAN_INFO_UNTAGGED |
+						     BRIDGE_VLAN_INFO_PVID);
+		if (err)
+			goto rollback;
+	}
+
 	return 0;
+
+rollback:
+	dsa_switch_for_each_port_continue_reverse(dp, ds)
+		if (dsa_port_is_cpu(dp) || dsa_port_is_dsa(dp))
+			dsa_port_do_tag_8021q_vlan_del(dp, info->vid);
+
+	return err;
 }
 
 int dsa_switch_tag_8021q_vlan_del(struct dsa_switch *ds,
@@ -255,8 +261,17 @@ int dsa_switch_tag_8021q_vlan_del(struct dsa_switch *ds,
 	if (!ds->ops->tag_8021q_vlan_del || !ds->tag_8021q_ctx)
 		return 0;
 
+	/* The user port first, then this switch's CPU and DSA ports */
+	if (info->dp->ds == ds) {
+		struct dsa_port *user_dp = dsa_to_port(ds, info->dp->index);
+
+		err = dsa_port_do_tag_8021q_vlan_del(user_dp, info->vid);
+		if (err)
+			return err;
+	}
+
 	dsa_switch_for_each_port(dp, ds) {
-		if (dsa_port_tag_8021q_vlan_match(dp, info)) {
+		if (dsa_port_is_cpu(dp) || dsa_port_is_dsa(dp)) {
 			err = dsa_port_do_tag_8021q_vlan_del(dp, info->vid);
 			if (err)
 				return err;
-- 
2.53.0

