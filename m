Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551516;
	b=B0fUvniQiXB0vQa+mRunUX6XUJbghk4T4c8IivW/A2q7/Y4aQToPUQXPuWdJNDUbggmU
	 HmGUhDr2V+lredp0UT2lP9AeNycFRiDXdiQL3V70nlDBOk4+zlxbcsGc+4T+2WJvZ5XFJ
	 k8Vd4NthVpk4nrMUyZbJiduagaxCQ0EIMisy1XVyvzqBcMV8o+DYvYHQgm/Tc5t6W8A2G
	 +AzJ+LDd+5qiB0xP8LqCOTSdqKY5SoBPjQLeb3TxIKxdenoPJEatsUFP5K+RC/jc1x/ks
	 XfH7wpfHsQRHL5mClhJWh9Xpu970qdp6i7xHu0Ytyt/dSUIwt0X+W/FCwnwUvOrCvpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=inEaElOtlxbDQw/+aq92J9mqR6TJOL09+qrBV1Pw5wo=;
	b=VfO8LpBC32GcuZkHHfllKV/RMDFGUKdCK3EiRcQ0Go9Y7LMrd9N2ugYk91RF3i9Q0Bq8
	 7g+1WM6Gf53NkEjTwrrEKtvWq4uUJUto78nSyZZSsRLBxJbEm/e6VFwxwJsfQp/m3JqbA
	 jAsOR1PWL2UUNOZu0PteCNPuu3R/higgtgn3HN3xsNS4K67Ee+QxyGbIkOH9ivXYdBj/T
	 aRek03wWH4cCgYz8MAnoQjvm3qor9RONuMujenbBgu4sbDfz5pbY/5CdY2ukWJZ4DHuG2
	 1PrQTgxn+uyZ8u8y9aBSVyKzMc11IvmUx+6Kyyd6h6gfO6jbUQD6gwcNdej+5ZkneuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XlqxNSHz;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B3D7606A684
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B3D7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XlqxNSHz
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5551b16381so23715766b.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796551514; x=1797156314; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=inEaElOtlxbDQw/+aq92J9mqR6TJOL09+qrBV1Pw5wo=;
        b=XlqxNSHzDIz22jeKhYhyj+s99oPQ0mHipV1y5AIDolFFu1qpHHnUuwzVfGD48xP5+E
         qLa9jwACfzOcN+nok7sux9EXoemMGN0k3JURcDpMZb3AkW14o9oNmF0etl6g1Jl+KR45
         b3+DnRPNPVFsa/N3AGgyisa4tMlqDK5B8QLtHsg23UJtxaovhmVkWJe4zW088uOzLvSE
         XGLYGxiPnMXPXfSA2JeAqBWNtsMFCq0BxqfGd3isNy6aiP+JfuNEiDVL5RjaDnRpbM+Z
         ATObcEZAfV120gg4LkFe4wNMrgkc/pwwa7/lLJNfic3fGM5bkMBJFfhWgORZJhTV3xqY
         /aFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551514; x=1797156314;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=inEaElOtlxbDQw/+aq92J9mqR6TJOL09+qrBV1Pw5wo=;
        b=LU8yePubXL6xBv/N2uCUHY3njiKIAGXIUmCqa0GmK5X6so5LOKWbWw0A9ge5DijkrK
         mXnDLdpv2AD76JoQRIlcS21AJb1Ds5WxPTl3fRXQx8d3MZYoB9Hfm541A6KftiyiRh/j
         NvCM93gyyLOEDmVz8vy3Tg51iZbaQSYRNg4xI+nRx3ksNXGZH8XCHCq+Jx9r0iV0AQ2S
         fBxajk62U+DpBYnfbi6QXmZTWhgtO2nzIJar3W/cPmYyjw/k1WKPrhm7D02eDf4kOyxx
         4md+mX1jgRz66HmyyhfqJK78iSpaDMhSW+9mOn/2fwtlLteZ3KHBXyAD5YqZ2EVora8P
         2+1A==
X-Forwarded-Encrypted: i=1; AL+hErE1fmbD+fHnvaOzbJPfWb06NDZhNWtvl3erhc0LLfv167YSK6BU+91W7ikQsKqGKCFQA/ZLvbT6qOlGjmQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z83VI+e+wlF+31tFcEx44uHwBi2gcoXy8IG+00Qyzygc1Cfe3Lm
	77BHwB8IQZ8PfGxjllj7Xx26N95IinChEFBbssKiha2hbxnzmg9JNClAPLHJDJq9mA==
X-Gm-Gg: AZFdTZfcRhcqIxNSNa+DabXGpVmKeUNTJ1n/jd6sX+9ixUgrN6i28RfS2QLnp6BTBLZ
	LdhCJqvFQ9XLnwDloikmZbG8JQoCWZwmC9BhTl7/U/RnmVEcJaCb0y0EBNII/H45xbRWM7K5mer
	bye8wQjIozhqQXS6hJBTvU4qiUI5RJurWzPwPpERz8JkA58QGOWWu3H3KJ+lD/yxDihQ3wudac9
	u5m+MFRy4mPKWVjfoZly/yp9Ux+WqTHVlBRq5lpkXl2bqy2VYXhpEBVqEp1E0gRc85+r7VIQSUN
	Z6X0i6JjddDZTMGZ8iguRC0X5hvvJWrKkrWub6ekGhkvyXcTD0T7IakkozmUTp1orrPWGjBv+OS
	1P4QViSzSVPaJ5EH+pdHm3poBP04goZbDeqVvl7Pj4lbgx5785rB+26oThoHQvUt37rGn3Yl8B3
	1pgUsQq7UXZQDDRX8trX/MDyA2nE6aX9kCIkXtYWMj2tJdlw4rVjGkLa0XM2VzmivescA6X3YTn
	cG6bPm55dwQmLHIMDvfWy9xpRlhW85E9l8NG5ggbPpDvoxBm0hyp9oOujblsu32pkeRvB+IgkDh
	U2OIZh0KKDEBAcBm+F0uLvfOsenEM+6kVFuRT9kotM4MgRa3p1x/venQpsg3ugKM4roE62fznWN
	+4dzaCuW2PqddtrVS5azTDecwEwpVaJfez7DMtLxdyUtVCrxNbc3fD3jedv2Rm04X1yvnUOyzwy
	OM7jtKsB9ykYxMFbAvOqjQSSQDmvTNiNIiajTxmzA1dkCWZS3lyDg8pUbnfbYGLBjWbFRQPI+5l
	hIzgyXiqWZYSsv/1npf9EDNGJf7mMmq3n4DCSwLa257r6xkJAvyEBJ/QlqR8uhEMm07PSPvcQYW
	WqUy6CX21Xr7rhYqSLG8ma9NaDF8h9Gql8gqHlEkn5o=
X-Received: by 2002:a17:906:794f:b0:c31:c767:adfb with SMTP id a640c23a62f3a-c526185c34fmr434743666b.0.1796551514413;
        Sun, 06 Dec 2026 02:05:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affa7c.dip0.t-ipconnect.de. [84.175.250.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2baac1sm329371166b.1.2026.12.06.02.05.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:05:14 -0800 (PST)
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
Subject: [PATCH net v2 7/7] net: dsa: change the tree, port and notifier lists under rtnl_lock()
Date: Sun,  6 Dec 2026 11:05:04 +0100
Message-ID: <20261206100504.1409651-8-julius@bairaktaris.de>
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

dsa_broadcast(), dsa_bridge_num_find() and dsa_bridge_mtu_normalization()
walk dsa_tree_list and the port lists of all trees under rtnl_lock()
only, on bridge join and leave and on an MTU change of a bridged port,
and dsa_broadcast() calls into the notifier chain of every tree. Trees,
ports and switch notifiers are added and removed under dsa2_mutex only:
when the switch of one tree is unbound, dsa_switch_teardown() takes its
notifier off the chain, dsa_switch_release_ports() frees its ports and
dsa_tree_free() its tree, while a port of another tree joining or
leaving a bridge walks them. A broadcast that reached the switch's
notifier just before it was taken off can then still run in
dsa_switch_event() when the driver frees the switch.

Add and remove trees, ports and switch notifiers with rtnl_lock() held
as well, inside dsa2_mutex, which dsa_tree_setup_conduit(),
dsa_tree_teardown_conduit() and dsa_switch_shutdown() already take
before rtnl_lock(). No path takes dsa2_mutex with rtnl_lock() held.

Fixes: f66a6a69f97a ("net: dsa: permit cross-chip bridging between all trees in the system")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new. Sashiko and Willem de Bruijn pointed out on v1 6/6 that the
lists are walked under rtnl_lock() and changed under dsa2_mutex only;
the switch notifiers that dsa_broadcast() calls are covered as well.
 net/dsa/dsa.c    | 13 +++++++++++++
 net/dsa/switch.c | 11 ++++++++++-
 2 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/net/dsa/dsa.c b/net/dsa/dsa.c
index c11d983d9721..330799667f15 100644
--- a/net/dsa/dsa.c
+++ b/net/dsa/dsa.c
@@ -33,6 +33,11 @@
 #define DSA_MAX_NUM_OFFLOADING_BRIDGES		BITS_PER_LONG
 
 static DEFINE_MUTEX(dsa2_mutex);
+
+/* Trees are added to and removed from dsa_tree_list, ports to and from
+ * dst->ports and switch notifiers to and from dst->nh, with both dsa2_mutex
+ * and rtnl_lock() held, so either lock is enough to walk them.
+ */
 LIST_HEAD(dsa_tree_list);
 
 static struct workqueue_struct *dsa_owq;
@@ -234,7 +239,9 @@ static struct dsa_switch_tree *dsa_tree_alloc(int index)
 	INIT_LIST_HEAD(&dst->ports);
 
 	INIT_LIST_HEAD(&dst->list);
+	rtnl_lock();
 	list_add_tail(&dst->list, &dsa_tree_list);
+	rtnl_unlock();
 
 	kref_init(&dst->refcount);
 
@@ -245,7 +252,9 @@ static void dsa_tree_free(struct dsa_switch_tree *dst)
 {
 	if (dst->tag_ops)
 		dsa_tag_driver_put(dst->tag_ops);
+	rtnl_lock();
 	list_del(&dst->list);
+	rtnl_unlock();
 	kfree(dst);
 }
 
@@ -1115,7 +1124,9 @@ static struct dsa_port *dsa_port_touch(struct dsa_switch *ds, int index)
 	INIT_LIST_HEAD(&dp->mdbs);
 	INIT_LIST_HEAD(&dp->vlans); /* also initializes &dp->user_vlans */
 	INIT_LIST_HEAD(&dp->list);
+	rtnl_lock();
 	list_add_tail(&dp->list, &dst->ports);
+	rtnl_unlock();
 
 	return dp;
 }
@@ -1535,7 +1546,9 @@ static void dsa_switch_release_ports(struct dsa_switch *ds)
 			kfree(v);
 		}
 
+		rtnl_lock();
 		list_del(&dp->list);
+		rtnl_unlock();
 		kfree(dp);
 	}
 }
diff --git a/net/dsa/switch.c b/net/dsa/switch.c
index a670a04edb72..d1230354dd08 100644
--- a/net/dsa/switch.c
+++ b/net/dsa/switch.c
@@ -1119,16 +1119,25 @@ int dsa_broadcast(unsigned long e, void *v)
 
 int dsa_switch_register_notifier(struct dsa_switch *ds)
 {
+	int err;
+
 	ds->nb.notifier_call = dsa_switch_event;
 
-	return raw_notifier_chain_register(&ds->dst->nh, &ds->nb);
+	/* dsa_broadcast() walks the chains of all trees under rtnl_lock() */
+	rtnl_lock();
+	err = raw_notifier_chain_register(&ds->dst->nh, &ds->nb);
+	rtnl_unlock();
+
+	return err;
 }
 
 void dsa_switch_unregister_notifier(struct dsa_switch *ds)
 {
 	int err;
 
+	rtnl_lock();
 	err = raw_notifier_chain_unregister(&ds->dst->nh, &ds->nb);
+	rtnl_unlock();
 	if (err)
 		dev_err(ds->dev, "failed to unregister notifier (%d)\n", err);
 }
-- 
2.53.0

