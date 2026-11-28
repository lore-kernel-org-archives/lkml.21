Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795892119;
	b=1iPuUCu95hHwKgiev9DdZMO94HIn/kz1Smm8s+cPqgI7Qf/lbayzY0BJrOTHkQI6dtZK
	 TdDqG6zY7GSmBGmtTRu8A4BU+/5e9JtClEjRemogGzF/WRGflH2xKiI+JhksHf55P4m/H
	 hmXKVkcMolYKcB2xO2iXn9N3lmdny4KzTCZjWSwdxjCT5ZeaeR/CWqA5XVEojDKTykFsk
	 GKVAzjkIKLnvr2KIewdlVwfLeyzxJuJ/AaU1jzbzOmSWhzFtmx0DWjPh6poUZlwWHQ9UT
	 x6lVLXroYAHZP628k1bJYqAbYfmcrlwiBb7aFPKvPiUS8Dyf3TyQNu/mi0xknbzNbsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795892119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IxKnP4Qe8OB2oIuJ/DJoCJ60gHBN8LD3dJtqk0Qybac=;
	b=PaN+N1POfNq8GwAApbBxKYLhT+C3Aaz6vGy2gOaQbBDBB/1FqOhqnr/Hk9yRuITRXPwt
	 4qi2kuDspnMOiX7Vi9NMxbzoVO18xTiUAM34DyoFbdcJ3LBnloA/eacIlkWik6SWungel
	 dCiJN9hUc6Jad1GbwQw4pJxETpZhnEG/qjIPPfuEZY1yJ8LG/I0YfnplGrPBSlSNY1cD/
	 RzPK8WDIUZd4wVCe1ve7yfuhCWuhf8S7NfeBWDrncIAhC8eF9+S2DHuSPjHXMMXKkTJQq
	 yYSdjXRMwRQ0VG8OKYLXvHhO7qYNlQ73fC1fl0yX/JGnKQPh2J1JOixXPy6F3OJcSSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="vZ/YK3Hl";
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32148606A31C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32148606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vZ/YK3Hl
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5133831027so1260104366b.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 10:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795892117; x=1796496917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IxKnP4Qe8OB2oIuJ/DJoCJ60gHBN8LD3dJtqk0Qybac=;
        b=vZ/YK3Hlm4zbSByVlzP5NnruTL054h8TpuetWRJUsw7hUU8SEssdE7M4OJfjpgR18b
         j5PgqusHb0a2RFfxvgsTkJj+fHYHockFMm2Qh56nlpbvBxKK98wfkbNEvhZF3VHU6wBE
         4O81wmO7m5O+AY2m5Y4FKAKkR09UevD4K03DMklkLOMo9FzBlbZMk5hEm7MSUNOdeigX
         VjZBdQRdY0H7pOKr6aYZGgsTf3A+JesUuY/qPASWJcShU4Z93U4+P7fj2Fb1M7mYhUMj
         E1pvI+1ASMTt/Vr3wrLsmzY+G4Vh41j8Rd2IpEYRm6xGhbhTnaVv3kXhEQKz5tUYjP/p
         h/TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795892117; x=1796496917;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IxKnP4Qe8OB2oIuJ/DJoCJ60gHBN8LD3dJtqk0Qybac=;
        b=YTvYHE8r6E2u3bVbqJd4M1EC+yGwJnFvjCsKsoBwt1Nkrj10D+HBVgfhG2977Xb7bj
         AvCpjW4+MTZouogy3awj0IH91dgodoiikN0nZM5XRckJLq93p8jqpWCHW/AZQ1JszgKH
         nRBzogUa4tui4aXVeJxSbGxrifyk+AijuAds379fAM9lV6QLP20DwOW0lNqwsHZCbPQG
         Vanmfq9ruJHIESxhCiLwbEcPhX8KUY+u8/a2dejJbPlvAofxl57totYvX4WgCdha2sXL
         Fh3+saCOJCg4yLKmRXJ2DJj3/LTV2jrdt7FtBVeHhFgRUkPf/GIXI6D7IhO74IpsHmTe
         VSkg==
X-Forwarded-Encrypted: i=1; AL+hErEkSBjZvq0pGbXNVc3ciidFc186/jtA1d4eNBhxnVSNJofJGq4EFVEqCP8rCXhh97gGn5InmIjOAyf4AxE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4tXtEvrPuRQUU6c5a/czLKGFZ+eDn8JWMGJG1dnlo6oZ4k1nB
	HbtWdcJcB2ODHU11oQKaEcozddbxaTbDqe9OJUvUMt/KktklIdXNofiSZ475Uqw42Q==
X-Gm-Gg: AZFdTZck9PrzjaVKnTkS9DNhvvSOfIVVZJwNOcpB/Jg4CBq8GzSWsc5eXH2qs1reEaU
	aBs/dQt7VfrG64IXgmK6YeA9vnzz/05Ux9BhjjvGejh5Mhoj3PaXE5XV2gz+ZoVecipLWcpMl3I
	GYVN8jKzZCbd8MNbos9q5cSspNqT1m7Yzu84X+abb2a1fHrPCiNh5pFCIlYwbXEuoNKAA1uc3L4
	N2YKutdixcRNsuwCXhyVe3ngA+f6yurf6jbSGDh4caUxBA/sgnBa2Bb5DU7htJ6HvX5OePmMQdU
	EoQP1O/u9lrthIR2kf4Hg9LD8B+3eQ2w0dytmUlGCn2bjK+G+CVmuSbtk7xR2t+wJ3WTn2MC9hc
	T3PfvecnpGcJ2iWpAP3LYNnMFfROCpZ/tCEYiBTv6pnSavvT9+ruHb5LMXGhhG/wjTLhZ5slywk
	XTslwkxBvcW9sc+Z7v2xq549BQPUuqccM1FVl78j7fGFf8ziZa4PEhVjNERB5NZ6qA9DUi8L15F
	yvd/05fLXyWQmNzaOOKMgAkyrj7rA9VUVODAedBJs9qcGM6VoWLlsX5BQQ6sZk3L5KMGAaMA4cy
	aEBY5cnc4TeT17xUydWNlkUR3hJAQlJLUCnQWelRNC0xvEDciF0PW8Qcl7y55WI38WDDmcgX3JM
	u4rGvnR8TJd7Q20IyBnGo9TdoGqqGRAoFTInxJgObcszvIQG8+KMXPw/Q5o5LQHVgwthSNJmRBL
	D2+GVIi0bmhR4eWslJSlARJ1kNP6g/8X2molIveWhDawVm2f8EMt4gCZ67GBm4DA1ndSut/YEdV
	cyb1/S8tPmETz2G7XsKpsJLYsHNHvpnZCe+8IXXndf4VTRfcKzp2AOEwAKvZZMCpN94r89RLBDJ
	H1WIGWq9611Plg==
X-Received: by 2002:a17:906:1b45:b0:c4c:f85f:aa2b with SMTP id a640c23a62f3a-c513a817fc7mr1691030166b.24.1795892117061;
        Sat, 28 Nov 2026 10:55:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm10555066b.26.2026.11.28.10.55.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:55:16 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: dsa: tag_8021q: clear the context when dsa_tag_8021q_register() fails
Date: Sat, 28 Nov 2026 19:55:20 +0100
Message-ID: <20261128185520.852955-1-julius@bairaktaris.de>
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

dsa_tag_8021q_register() points ds->tag_8021q_ctx at the new context
before it sets the ports up, and on a failure frees the context but
leaves the pointer. dsa_switch_tag_8021q_vlan_add() and
dsa_switch_tag_8021q_vlan_del() read a non-NULL ds->tag_8021q_ctx as
"this switch uses tag_8021q", so a later tag_8021q VLAN notification
walks the freed ctx->vlans and can add an entry to it.

felix keeps running after such a failure: when the change to
ocelot-8021q fails, it stays on its NPI tagger. A bridge join or leave
on an sja1105 or vsc73xx port in another tree then broadcasts a
tag_8021q VLAN, which reaches the freed context through felix's CPU
port.

The failure also leaks the CPU and DSA port entries of the context,
and the ports set up before the failing one keep their standalone VLAN
on the user port, the CPU port and the conduit's RX filter. This also
happens when sja1105 or vsc73xx fail to probe on a bus error.

Tear down the ports that were set up when one fails, free the CPU and
DSA port entries the failing port left, and clear ds->tag_8021q_ctx
before freeing the context.

Found by an LLM review (Claude), and reproduced in QEMU with dsa_loop.

Fixes: c64b9c05045a ("net: dsa: tag_8021q: add proper cross-chip notifier support")
Fixes: e095493091e8 ("net: dsa: tag_8021q: avoid leaking ctx on dsa_tag_8021q_register() error path")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
How it is triggered: a local administrator changes a felix switch to
ocelot-8021q through dsa/tagging in sysfs and an allocation fails
during the change; the use-after-free then needs a bridge join or leave
on an sja1105 or vsc73xx switch in another DSA tree of the same system.
The leaks also follow an SPI or MDIO error while sja1105 or vsc73xx
probe. Reachability: felix for the use-after-free, sja1105 and
vsc73xx at probe for the leaks. Impact: use-after-free read and
write of struct dsa_8021q_context; otherwise leaked memory and
conduit VLAN filter entries.
CVSS 3.1: 4.1 AV:L/AC:H/PR:H/UI:N/S:U/C:N/I:N/A:H.
Workaround: none short of the fix.

Reproduced in QEMU (x86_64, KASAN) with dsa_loop given the tag_8021q
ops, a change_tag_protocol that registers tag_8021q, a teardown that
unregisters it while ds->tag_8021q_ctx is set, and a
tag_8021q_vlan_add() that fails for port 2 (a test-only change): on net
28a371228, writing vsc73xx-8021q to dsa/tagging fails with -EIO and the
following rmmod oopses with a KASAN "general protection fault" in
dsa_switch_tag_8021q_vlan_del(); with the fix the write fails the same
way and rmmod is clean (one run).

I used Claude (Anthropic) to help write these patches.
 net/dsa/tag_8021q.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/net/dsa/tag_8021q.c b/net/dsa/tag_8021q.c
index f91646e6024..68a82a545eb 100644
--- a/net/dsa/tag_8021q.c
+++ b/net/dsa/tag_8021q.c
@@ -398,11 +398,17 @@ static int dsa_tag_8021q_setup(struct dsa_switch *ds)
 			dev_err(ds->dev,
 				"Failed to setup VLAN tagging for port %d: %pe\n",
 				port, ERR_PTR(err));
-			return err;
+			goto rollback;
 		}
 	}
 
 	return 0;
+
+rollback:
+	while (port-- > 0)
+		dsa_tag_8021q_port_teardown(ds, port);
+
+	return err;
 }
 
 static void dsa_tag_8021q_teardown(struct dsa_switch *ds)
@@ -417,6 +423,7 @@ static void dsa_tag_8021q_teardown(struct dsa_switch *ds)
 
 int dsa_tag_8021q_register(struct dsa_switch *ds, __be16 proto)
 {
+	struct dsa_tag_8021q_vlan *v, *n;
 	struct dsa_8021q_context *ctx;
 	int err;
 
@@ -438,6 +445,13 @@ int dsa_tag_8021q_register(struct dsa_switch *ds, __be16 proto)
 	return 0;
 
 err_free:
+	/* The CPU and DSA port entries of the port that failed */
+	list_for_each_entry_safe(v, n, &ctx->vlans, list) {
+		list_del(&v->list);
+		kfree(v);
+	}
+
+	ds->tag_8021q_ctx = NULL;
 	kfree(ctx);
 	return err;
 }

base-commit: 28a371228d4eb4857cc31eeb1a0d7d01e9c3ea2f
-- 
2.53.0

