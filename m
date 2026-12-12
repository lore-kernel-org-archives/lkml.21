Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090927;
	b=BXF85tJklKN4kFEFkgyeUcchuAsko+4zofS5/WXOoYFYpY7Z2g18m2qNxTxW2yUVqHA5
	 qb3V1rOe7CjlJqZVxq0iQ3yIUmjbj7i3x+5UzDixfgm9jVQOsrmvzjT9mxP7Jub1XkqcK
	 xLUBMav/fwEU5aVc/8x6C1n+SUPEu9+L/Zuq9bjRya2XPKyPykHvlXFu22UadxJdjAS4k
	 YDcGROGY1+rzvEYZds1b6CTY2DulqTi2y6iNhqFZ37GyKNFNOoXcgKU36dEjQcW2AHYE5
	 6ZP0OX06VVKGPdzzjTyJpclpgrzVbD8R6JqJfHg3yAuRP6+jXogJ3QTgFqt9e+t6z9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jq+fTxs6QFQKamLQe52V2C2zuDPdJtAkdWfFm8+WgO8=;
	b=KHTgHsgOkIzZ4VeFjHBw9nFskZdnwEcbl7c5quwM9838lvV2/Wmx6LzRpphB83ylUWbE
	 0OgFXzqXKMv+eciVvgsAIpxVVnOxKvNRnnh8j7N5O6rbjxYlG+re5M8tswu9E4bP4hoQ1
	 DDZQcMkfNO9Kblw5JHVol5lZO7SrbBqtMcU2pYNn3Z3CNszpX4LbCirMGwHV2JImp6rZ/
	 Cp3UOR7cvYOPthpzjHqYLc1ksxkrPJa7RZc0ZIobnSh5B0fo3fd9E5SG/ScsPKb93IZPY
	 1X5W4cFVaMeJ2mjgwagbRv9q3JspM0o0rMA/+VzeUJnsCwVM+Ua6TNOt8SoGVy9F4GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=IoUVWhXp;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6400606A32C
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6400606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=IoUVWhXp
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55ca0025c1so360173366b.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797090925; x=1797695725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jq+fTxs6QFQKamLQe52V2C2zuDPdJtAkdWfFm8+WgO8=;
        b=IoUVWhXpYO+8qJ+hXIsEGhOaPce/h9yCjwTyrEUkStpn0omqcZBi4llXsmoYAo5p4q
         ckdpNaTnO+7XlOV2KBVfFvnFpUr7TganWvsqS+gM95G3seKApH2rhemNxyVNkX7NiEuS
         TqvlIoRllZSejyHgAX7bdQfdd7O5Kv60loN7peAg96XO1k8ft0XOiB2/TU6KXApCM+8g
         ifapoMkjAAFCD4BRIF5JzQCgmNH9Xn0WWKtNrGYe1KN5SejXPsJ9uH5I6LC7ZI6ElFI6
         7+G/JIRWK26H28RB0vw8gc9CTVqdKzuoBas6PEqGdp+9YL2VhWIk/j3EHLUfOsO6w1iO
         l3yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090925; x=1797695725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jq+fTxs6QFQKamLQe52V2C2zuDPdJtAkdWfFm8+WgO8=;
        b=Vf5hzmcQlbTb4g/QcRdejs72F+J5/ZNVcbH52qDzeWXAM+03bdevUxauLzC5kz7Q9Y
         ebAdX5U1o6kGqcsKjz924teC5Dq1a862TXhTKZ+wSE0VQIpPRVz4E0ZylsBs0C7Uojmr
         o/VE4BZoB9iLD9ePU1wNXU8oXvIjSkAFVPIlLxSlyJMPhXBd84pgofTtqOfKkyhe1CCu
         6Kqr7dwMj+3GdCTRPO65OJmyeqd3eGjXEmzfGts4DNnmgXVlkPMzHz2+/QFNW2aBacp+
         jwe2HNs54w/knaQPtTJ8nhLIluv8LR2cj177FMqelYFB8fAUc2OzOwB9TXV4OeHTnOH/
         xb8w==
X-Forwarded-Encrypted: i=1; AL+hErFpy5yU1MemVSlud00rh1CECHpxOtEKb8w2wv+wYPCN8EaRqLhr7YxfQtYQnMjWPhhxbiCe6ONMTP2/gII=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrHXW8elWtTN4WlHPH9SS8Zcg049HiowF7vt7vFckLq3r/o1Xv
	Bu59xKT0OFJuYd8eEmk74EXAXtPK8m5CI+karT+xOwbXTmT/w8baRj6hGs67/Vqhusq1m2fMe/z
	9s2D8Ix3S
X-Gm-Gg: AZFdTZdTyj+fDatN77RTkr10vJJsRQ9A2lhs99Pwd2e20YNBHoezb8ynqn7sGd1O/Q/
	AvctdYllpIJd51SA4TXJOD8WkSfNme8cClRftT1+imZCNi8yOCejv+WzEL2nF7W6KF09CW2HqFN
	jSWhdf8U8r0oGJGwo8dLQ7+mq28SGsi8fqzhnZsziOSscIhGv/qsjHpef/orFoT2t/Y9SLJRlqw
	9ZW1QK6ZhcfbzvOrR586wT6fE8wtHfzzAryHFW0rOL3Anubw1sfPV3TlPvBnQ7MwKTagNIKwSWV
	+JGJcsOssGN6NpieQRDc+ohTksz6jZKZ8CIVuX7kyyXWv8wjennhX/0UJRbqwJENP+KbH1P6q5f
	O8+1jf3zBDNTgKbhh+D3UqGAzapS6YdxjetmJq8lK9XC58nOTkOEfgyR32i+khKbOIZAeGKNyZD
	1J20jzB1YI7ly0mDcH0kyhY8y8oF+39G+kzp9fQIOpIYWFi6TxICioHx0oH3RQ1UZhQU4+UWdwX
	b4GBttfsMiRCPlkQ5W88Lyj7gEYYISflEiy2ybMtp7vJ4m7651yKLKs49heH/OTBRY/qaC14UA1
	p1ZTVvnbLRjn4rIHrvnqz7NYoKubnfmqa5L4t8jIVdIxxccewgCnwqpBH6eMYPDVCR+h+Z5pyNe
	KlfH0/7JN+4TOtG6ZOZIkMJRg53AYJrLmJkdrBjD6yWS8JNVqNA6ef2tIHkYIK1lGmHMnM5gY2Y
	pB1GYA2dmy25iUqrluApD4l2fHrbqWDH+ngzJydm5tKdDxswsmBSCVDF1X67jxRG/znlBlRcxRz
	9bh3cdun1s3da3HECyawO9RyCLkLO8jPxIm1wQaLbCJne8yh2LNH8nynVg45lQvh4A8w1vqWK50
	urixF7h3gf0=
X-Received: by 2002:a17:907:2d0d:b0:c55:4ffb:cd9c with SMTP id a640c23a62f3a-c55f39a42ccmr84375866b.29.1797090925012;
        Sat, 12 Dec 2026 07:55:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc93f2sm200308866b.81.2026.12.12.07.55.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:55:24 -0800 (PST)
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
Subject: [PATCH net-next v3 1/2] net: dsa: tag_8021q: undo a partial VLAN add on the ports of a switch
Date: Sat, 12 Dec 2026 16:55:22 +0100
Message-ID: <20261212155523.2509590-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212155523.2509590-1-julius@bairaktaris.de>
References: <20261212155523.2509590-1-julius@bairaktaris.de>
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
user port then gets the VLAN only once its CPU and DSA ports carry it,
and a failure on a CPU or DSA port leaves the user port's VLANs and PVID
as they were. Deleting the VLAN from the user port instead would not
bring back its previous PVID on sja1105 and vsc73xx. Deletion now goes
in the reverse order, user port first.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- Add the VLAN to the CPU and DSA ports first and to the user port
  last, so that a failure no longer deletes it from the user port,
  whose earlier PVID sja1105 and vsc73xx do not restore (Sashiko).
  Deletion in the reverse order.
- net-next instead of net, without the Fixes tag; rebased on
  82560a7ce5dd.
v2: new. Sashiko's review and Willem de Bruijn's review of v1 found
that the partial add of the failing port is not undone.

Reproduced in QEMU (x86_64, KASAN) with dsa_loop given the tag_8021q
ops and a CPU-port tag_8021q_vlan_add() that fails once (test-only),
on net-next 82560a7ce5dd with the series, 3 runs each: a failed
tag_8021q register and a failed bridge join leave no VLAN added
without a delete, and the failed join does not touch lan1, whose PVID
stays its standalone VLAN 3072. On net without the series the join
leaves VLAN 3088 as the PVID of lan1; with v2 that VLAN is deleted
again and lan1 has no PVID left (one run each).

 net/dsa/tag_8021q.c | 52 +++++++++++++++++++++++++++++----------------
 1 file changed, 34 insertions(+), 18 deletions(-)

diff --git a/net/dsa/tag_8021q.c b/net/dsa/tag_8021q.c
index f91646e60246..3db36dd73951 100644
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
@@ -228,22 +221,36 @@ int dsa_switch_tag_8021q_vlan_add(struct dsa_switch *ds,
 	if (!ds->ops->tag_8021q_vlan_add || !ds->tag_8021q_ctx)
 		return 0;
 
+	/* The CPU and DSA ports first and the user port last: the user port
+	 * takes the VLAN as its PVID only once the path to the CPU carries
+	 * it, so a failure never has to take the VLAN away from it again.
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
@@ -255,8 +262,17 @@ int dsa_switch_tag_8021q_vlan_del(struct dsa_switch *ds,
 	if (!ds->ops->tag_8021q_vlan_del || !ds->tag_8021q_ctx)
 		return 0;
 
+	/* The reverse order of dsa_switch_tag_8021q_vlan_add() */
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

