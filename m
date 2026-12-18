Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589383;
	b=oPNouWE5oHdAd5CfUDEpzKxgdn9kY5Karb7GhpZlzeTbWZ9Xody2I6+vdIDTlhMvzlMl
	 Ed45nrjCzD44Ro/yRAgyI15tbJe5Jby3F+jctqVlO/XztLW6I8KvcpiEknOv2TuMMZ8ZO
	 Hs5y9bHbJ9Dnj1TTDgKloor+DJ0P96NXQcQyHzgOrV/bAMsJ4vJek+JQRoVLyF1+nFzBz
	 ZqkpiVH5E5H82pSUPT8GtVwf0LmAc1wp4nfBeZWVEmpdWpxCqDBazg51gw4PbpMFmcaAp
	 aHab1JQ41aLCx1wwS8qGQkf/VZCh2uYVHEzgoxYEJSKut3GLQ5tb7yJnaFueJQOtwIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eTfn+wPsgJmUb0XbnwLbshtSFWTE0bzB2H71Qjd+eLA=;
	b=F4ErI7xNLfV0Wbp7Y8+jtOdD9623N9+WcQtoRCdR9hd6pQDng1ikgEx3Rp3syylE1TZa
	 p1d8LKOHquqEhuIDt1gz7kbAMTtkhvn6yOVt7rEllEyUGEPjb++cXFGqQGE4NAGMaA0uV
	 RYCQ7UyGWoONZMbS7BDqlXlBXYnUPqiOPj4sTSaAQ6H8lwkPbId+ktH82sa72x4gsjGyU
	 vAu8Q74bflZUZUn1LrUUhbiyJ7yGag3rgeUff9LawW+lE1i1xLmbx9MIbdDPTUo2O5CTM
	 C6BCrILelg9xJy5Z9acwm2nGuXVfDV27BkJopETUfxZIUBRqpJFTZCNKo6V0gvT5rFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Nk53RD4A;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1172B60A382D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1172B60A382D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Nk53RD4A
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so2287629a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589381; x=1798194181; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eTfn+wPsgJmUb0XbnwLbshtSFWTE0bzB2H71Qjd+eLA=;
        b=Nk53RD4AllFpE+fTZwSEaNZv+HePqdCYTBNQDDvCXIi1IpTc5CqXvO1AYvNpRldHM7
         A+u+nS1BAcQ3SSj5vXnB/ECMLaZExGUDeQvBuqxZP4jsyLbarBspGgL3JQ0mbLiaG/EZ
         e1VpnXFLasg48/klJ5T1DvWD+yuJQlflrrdGBOLQAtTAU0wICGGuGfZiKQoRJ/jC9QE2
         PDha2hU70zix8L0TdKCi38w2Gejdbk4Q4mI8QFZn5T1xzpevnQ9w3ZDtfFwfDOoBWku9
         ATEa8dAjb6ZMT94KLpNElccNvU4QSOzQ79pyTHM9ruTsIrZf9MIazozAmf5rCFCzDDBM
         wQMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589381; x=1798194181;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eTfn+wPsgJmUb0XbnwLbshtSFWTE0bzB2H71Qjd+eLA=;
        b=ifq7fZ163uHpnCqWQdG2+Jd03V95hx+MeqJDXCa+AyrBy6nO+thPH2XgDqtv7ZfFr3
         MqZdCkXAJstdEXOoNNwCcpTV9b2GMsWaas5JhoTYwOM2pEJl/kqjfzjFvVXP4MctHk6y
         8nYqO/dO1vYFhXfjvZxo0Knm5b4bxNXzGTBWv90waRiJp147JKREqehvUVPitXTv178y
         WMZ8/kCfwOUBgkQvvKg/ZcqEZfKsOtHYGCB6a/X6sbm6WLGrvIlKUmB0/7VIkl5WaQqc
         hXF9754x1TahfY3Bq/fBtQUgRX6Wjhl3zKikSmg83vTRBcJZtrXzCogzIQqXD34o5jxY
         TvXw==
X-Forwarded-Encrypted: i=1; AL+hErFMaEEdZZ6N9vvT4lz0ljMOQw2YPkCJD6wiBVBx8waWYI5uSqG4MS4k2NOKDuLoqJjJe8JLD9DMhmjh7f4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNbyBdtGbbLeY5Rw7EhJ/cRagX7yOwnX8DFomWmfa5C2hVUjya
	52e+hbFgnXrOVw68cOBKSkgRfaJ5XznxxwNtgJTT5eV8b+LuLiEsRgngy3OaBoF2Kw==
X-Gm-Gg: AZFdTZe/jPWRxecMdafLIgVdpWK4eHiaezMRn1TrKWAGkasOuxdL420n6otp1Kuw7+M
	shpyUxuwLgdKOFHcqZ0wOtAIxlMThcVU0pqcUBPnK0Usxt1QemG5RwQ31gFqEvKOTIP9SZTP3v5
	skZNqDYLSaMLzgDyMHUjB3G9gQtAbaveVFfm1T6vMJQKhl6vWrItRUkGONDFyoNpzRdk1RlVZZn
	y96z4knRpoiJljhE+uyccOOJbO1htOgAQHQA5QESDqfcrBkyMqyPt5FbWJPR8MxEDU2D+0en+gA
	xeBkuTiZ0vI76DzKGuGXdGzPdka5kkWOo4hQddEPc8XdhkctrzugIcoBVEi6Cl3VQ1EVv96qLsI
	575IdvCacaOHC2Gx0FhhBKjvzQTiyoV4nbKFrer31SqAfOZdE8uuoaNKKAS5F2SCUO0GEx4PKBX
	K2YeNzyxCMOsKMWnqLv+BeupGcOotgXeBls4dRbthnpDOR5MIflaTKv+D/oj93dIWoAo/6ZUyix
	I4E+SABUeXTqJSOkdT7SdROG1fw07p6OciIRlHV/CTp074/LrOg3cX5i/R4uDgZIFzpQitaFstI
	cSaCz2TeHtL49OK34ze6//FiW6LwO4PL928mpfNFrD9sXnY2OprSb6vH+V9DzmT2k6xYE/pm0N/
	OQ+G9V+C5DFim0r+8dLKGEuamP8jW2nlcU+P5QCuv6RHS8cl4o7imHV8MjfWgTUfYGIHvPG+Rdy
	DdeTO1Zlxd891XtsQ2/A1Rb+x7eZqtrfu5fpvUKTgtpXj6UiDjjbCapsV90V6X7+6FbaxHj0M9y
	HedMlyhkHedy+Jx/upqWIy9O3mZhjkcrSlEBRAc9b4Qx6+exrxOfX5tw4Sv2OPWiRHA/LZgDqQZ
	qK8TRQDj72DXqPETEo666m5ruDeyh3p6MrU=
X-Received: by 2002:a05:6402:a403:b0:6bc:186f:6486 with SMTP id 4fb4d7f45d1cf-6cb35f327a5mr2263742a12.30.1797589381452;
        Fri, 18 Dec 2026 02:23:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb28ec5868sm1587666a12.11.2026.12.18.02.23.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:23:01 -0800 (PST)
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
Subject: [PATCH net-next v4 2/2] net: dsa: tag_8021q: clear the context when dsa_tag_8021q_register() fails
Date: Fri, 18 Dec 2026 11:22:58 +0100
Message-ID: <20261218102258.3270851-3-julius@bairaktaris.de>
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

The failure also leaves the ports set up before the failing one with
their standalone VLAN on the user port, the CPU port and the conduit's
RX filter. This also happens when sja1105, vsc73xx or mt7628 fail to
set up tag_8021q at probe.

Tear down the ports that were set up when one fails, and clear
ds->tag_8021q_ctx before freeing the context. The failing port itself
leaves nothing behind on this switch, since
dsa_switch_tag_8021q_vlan_add() undoes its partial work. Free what is
still in ctx->vlans: entries the rollback could not delete, because a
deletion failed on this switch or the notification stopped at an earlier
one.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4:
- Rebased onto net-next d3b2e59b37b1.
v3:
- Message: the failing port leaves nothing behind on its own switch.
- net-next instead of net, without the Fixes tags.
v2:
- The failing port's own partial add is undone by patch 1. The purge
  in err_free stays for entries the rollback could not delete, and
  its comment says so (Sashiko, Willem de Bruijn).
- Name mt7628 among the drivers that set up tag_8021q at probe
  (Sashiko).
v3: https://lore.kernel.org/netdev/20261212155523.2509590-3-julius@bairaktaris.de/

Reproduced in QEMU (x86_64, KASAN) with dsa_loop given the tag_8021q
ops, a change_tag_protocol that registers tag_8021q, a teardown that
unregisters it while ds->tag_8021q_ctx is set, and a
tag_8021q_vlan_add() that fails for port 2 (test-only): on net
6902a2bb708 without the series, writing vsc73xx-8021q to dsa/tagging
oopses with a KASAN general protection fault in
dsa_switch_tag_8021q_vlan_del() before the write returns; on net-next
82560a7ce5dd with v3, whose code v4 keeps, the write fails with -EIO and
the following rmmod is clean (3 runs).

 net/dsa/tag_8021q.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/net/dsa/tag_8021q.c b/net/dsa/tag_8021q.c
index 239e768c839d..a352ea6385f1 100644
--- a/net/dsa/tag_8021q.c
+++ b/net/dsa/tag_8021q.c
@@ -413,11 +413,17 @@ static int dsa_tag_8021q_setup(struct dsa_switch *ds)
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
@@ -432,6 +438,7 @@ static void dsa_tag_8021q_teardown(struct dsa_switch *ds)
 
 int dsa_tag_8021q_register(struct dsa_switch *ds, __be16 proto)
 {
+	struct dsa_tag_8021q_vlan *v, *n;
 	struct dsa_8021q_context *ctx;
 	int err;
 
@@ -453,6 +460,13 @@ int dsa_tag_8021q_register(struct dsa_switch *ds, __be16 proto)
 	return 0;
 
 err_free:
+	/* Entries the rollback could not delete */
+	list_for_each_entry_safe(v, n, &ctx->vlans, list) {
+		list_del(&v->list);
+		kfree(v);
+	}
+
+	ds->tag_8021q_ctx = NULL;
 	kfree(ctx);
 	return err;
 }
-- 
2.53.0

