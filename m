Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090928;
	b=10sRxJLOjx04Idgu5RVVoK1BjUHOUFxWhkK2N0ui0w5BWYcuzfT98blC0WyHaFeLUxq8
	 jaaYwsCQVOaUPCVNWRFrUmSvVA2ybszOFWyD9SRCq2Z4qIZR8hiLB/wTj4jhCk7ESC1Fa
	 3lxUxQ3dCCQExcMPU8+nZUFGs1hgKCJoCGeFOlsLf3hbWW+G4rMnNpbmkmwrL99vqYSzw
	 kLhaDGo3rxQr10GmxBm7ADA3zJFynMqCbwecBjpbh35b/fjOKo/e4/jF+RZHKguDxFzLR
	 j0zIiGF8Moe1Y/BriU5Qs+dPU4kPKHt09U/4T6PZHUOs4H3TQOz+1LtzEF6iFqB73Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aOOtC2kiZNJdRTk34auplKZ/e+Pd4NIWitp59pciRuo=;
	b=XbkYsDjYp8K09ptagGAyvoFTIIq/C81Eryy/3x7mst+8imppkU39NcWFWgr6sllhpFHo
	 /E+Einb/VlvBce01ha97JsQjjzuXEPFkxggN2rQgCjbJc33KrHsRiGE6KXunIJ6xeWbK7
	 oxA0U4RcoDG5uxYnrIAH7BivHouOKWoIODYjr7LPgviFUt3M5+5H3bVV3ILsa78FyH7C5
	 w1eFH+khzMDKSqq0YGeHaZQlrQAb7943JkVjqIBv7mQxMpSo0P9fn0QNdTj3olIVrntX2
	 Dq+CzRqLDB7UZ6Qe0L23G7wX3wVIvEl6+vp6Fpbrq0m5+1Ydgnn3CPx3HHsuHLv/TUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rEtB1j+9;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 781B2606A33C
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 781B2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rEtB1j+9
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so291792666b.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797090926; x=1797695726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aOOtC2kiZNJdRTk34auplKZ/e+Pd4NIWitp59pciRuo=;
        b=rEtB1j+9Ysho9X2sQGYoIkT0MST9qBxcoq7r2HdGa+lt5oAHes4dsGhmKBYjokxsdo
         /awXDKuprfBLNNPaynvr2dYSLmwQ61CZSOJHac96/oItAVSfL7kuorJmjVVdnjl79ItA
         0i7ccuJG6IHapbKiucjmvjmq1tTXdcYnTMF2xtbuO5YOlEOwnkfTYyN0M35MplR6K0vH
         Mz5X7e9kr3TnZ0qC9N9NeUjgXvKf4aiefCkPyiD0e5dKyihDjh6lUQFJcJ6Oyy9SAK5u
         7qnW1D7vAgnHcokJK0dB2ZxoQG47bvfJ/adS3P3/Cfi51l8DWO2h87ziJhpo3x5utB10
         olcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090926; x=1797695726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aOOtC2kiZNJdRTk34auplKZ/e+Pd4NIWitp59pciRuo=;
        b=ykiI+NqcjmuDP47DDlT4iBRVOOss0Rm275F9fIZmrZgnwDkVDefpmHCbyeA0vinVlg
         d5nfIxlbiJ9+eONB4bUsITGRPrs4tJysLIOq2InKIH/PQLUBdg27g9TA88nmlkXgwMDA
         OALDtBKzcBugrjUfFs7aCRCAPmmA/olG0d3Fkr8lWPD58zuUofA0mWle4a1L0BmDj0Vx
         IGiYLdcnEJaIXE/hM3JaJXP0xBLV/SPN/5v4Ez+/uhPN9ft6YEHnIYitUuOrVNu0BH0m
         CIWrU+cRlcqMuiepoALHhXi6hOPhRlcLDMgK1aAqY0oOdkv28JB8aQ3Fowp05FN62Cq6
         NYOA==
X-Forwarded-Encrypted: i=1; AL+hErGyHQnql2YkZFgSplKbHgtyLvkqn5X57oWCtLXO/Iw9/GBud2evmF2KrEbgkyiQkI6Q02XOzYnixqHXsY8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmJDF/nvw4Z08v3+aqUwNbQ5UVhuUS7prwVP1J/VwZQ/0HSE4I
	SwFGYIKnpJThcrB7BhKoWWUMjqUExIzbmwpR4KXLyBAC/UTNdGeiNurZAznmgwb+dQ==
X-Gm-Gg: AZFdTZfrcgQ5P7OiBkpTlH/7jIR33wYDYBEF6uQCsE2wZYGzknzCVr8sBMsMhBUkpdR
	wNgwvtxqaGXz0Ish/Cn4gPt+RZk5CMOblbJQjTh31VsZRYvGEHk9T1DLqFx04h6Wcf4INIYvEBA
	yMVv0yIA6Pxf+Qwt5lbcEx11lTEPGbbckZG+/ewAur1GyD7fM4cN99QpJ7gcTJKG7OM3g/yyFKi
	VCcR6dhV9YCmWMfKuUpfFqF3WjQvy9bZ2psrPq71LRKIm49Z2IJ87eWimufCyo0H92uXdGHLuUI
	yUxOoC5ZSA28udgwcL6Ti5lKzng7xD5MPoFddYBXvcaOlAPEUB5h/FuKpthqO+7DsORnQcH5EzA
	aaZ2YmzmAHY/igX33d0Bm/YbDeDdXD+h9d9XZnNp2K8Igf5w5Rweees4N9F5TcxZHkwYtBngBQv
	zGFSThGvj1bHmnu2Jglas20b0vZHakrNy1SkDlHe1SlI9Lqxc5J1TEVKkqOQS6tP2uH9ZXqZVV/
	8SrvI9TOcVpyAiur6nOJA2rPGoafgtc/9qzQEPZbY3ObPg+0r1IOB4iegbfAE4qFgR/4zdhEUVk
	dy2azP3nA1KW084KSYZXH4yZjXnLliRJdY5NtSTp2gruQrr+/eq15jW/K1ZSl3A9EXV8pfP4LWe
	x2g6nuGTYZ4PQcZhwXRG15+3yYW+Opu+M3pKDafu3WHuUFaU7SkPjgUDGXWmtbdH+i3SdnYHAp9
	gSBXY/F1ZTEzkyhZdT4ch31JklEzVU4bf2jgZYGrqcNWCLumUzU873iMjLR06Fh0GiIUh9qXsbG
	tKGoEAqeD3XXphEBFQt2SD9jb+LXnqyAppWUOdhhLLfufPJN6EDmeKyFWizpRVVOKoVrgmMODHJ
	Su8lBnRtYQs=
X-Received: by 2002:a17:907:1611:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c55f39af0fdmr81010766b.42.1797090925781;
        Sat, 12 Dec 2026 07:55:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc93f2sm200308866b.81.2026.12.12.07.55.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:55:25 -0800 (PST)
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
Subject: [PATCH net-next v3 2/2] net: dsa: tag_8021q: clear the context when dsa_tag_8021q_register() fails
Date: Sat, 12 Dec 2026 16:55:23 +0100
Message-ID: <20261212155523.2509590-3-julius@bairaktaris.de>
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
v3:
- Message: the failing port leaves nothing behind on its own switch.
- net-next instead of net, without the Fixes tags; rebased on
  82560a7ce5dd.
v2:
- The failing port's own partial add is undone by patch 1. The purge
  in err_free stays for entries the rollback could not delete, and
  its comment says so (Sashiko, Willem de Bruijn).
- Name mt7628 among the drivers that set up tag_8021q at probe
  (Sashiko).

Reproduced in QEMU (x86_64, KASAN) with dsa_loop given the tag_8021q
ops, a change_tag_protocol that registers tag_8021q, a teardown that
unregisters it while ds->tag_8021q_ctx is set, and a
tag_8021q_vlan_add() that fails for port 2 (test-only): on net
6902a2bb708 without the series, writing vsc73xx-8021q to dsa/tagging
oopses with a KASAN general protection fault in
dsa_switch_tag_8021q_vlan_del() before the write returns; on net-next
82560a7ce5dd with the series the write fails with -EIO and the
following rmmod is clean (3 runs).

 net/dsa/tag_8021q.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/net/dsa/tag_8021q.c b/net/dsa/tag_8021q.c
index 3db36dd73951..277ac34ba7d9 100644
--- a/net/dsa/tag_8021q.c
+++ b/net/dsa/tag_8021q.c
@@ -414,11 +414,17 @@ static int dsa_tag_8021q_setup(struct dsa_switch *ds)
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
@@ -433,6 +439,7 @@ static void dsa_tag_8021q_teardown(struct dsa_switch *ds)
 
 int dsa_tag_8021q_register(struct dsa_switch *ds, __be16 proto)
 {
+	struct dsa_tag_8021q_vlan *v, *n;
 	struct dsa_8021q_context *ctx;
 	int err;
 
@@ -454,6 +461,13 @@ int dsa_tag_8021q_register(struct dsa_switch *ds, __be16 proto)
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

