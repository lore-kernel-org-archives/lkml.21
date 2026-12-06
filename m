Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796545907;
	b=4pT3Qtam/iMmJMzwi875qM2x21p2CtQlNTFFAsvPFt7XwpzR96He8moQ0Ghe82UD6XEB
	 m8wA/mpl0U1eq9SxBMNFmf/tEscXFpWEZ1kERks2OumwXJR0j58BDWlWMjHMHgkbwsw1N
	 Hadn3IXBWgMI9hFD90FzlVnFrmkSF6xER5X/SB0zGxrhOZyVUTa9NZ6gqfi5NK1zoklap
	 sedjEhP3N2xbpHXzbFIYGHGm+4OGR5il1uceTkWsifFwgxiyb89cxQ+2nKGUFVfcSJaoF
	 G9NDMnpXh0vc6Kqn2kDU0dHcZktMui0OSase/2rqsM9Js+Y91y+hXCXoP5WF4JJKvpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796545907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I9VSuVJxxXQISLUlPJ9Je5JO5kVHUdoNI00dQxds+js=;
	b=mMhfbbySa7mDqsIejNo5CzNIGr5v2RK8cOM5pvZAi9Ij8tsYXUWpH5gRiPxP1mEbyH3w
	 M91eUj8VupQMmsO184S0juSxeRh+38fIPc0iw4oYc2BLSbljggdDOkVCA5ggMFIrhqP7u
	 +b/2mTvccgcOh8O2kfQ+tkiB6fVavNBO3l6d3xnR+zNrbSB3uKOlXWXA00yzCPesNziFw
	 6U7UPNggGLuxIuVgCbjnWSF/4XsP1jL9U8C355Su4UUWdjAQuPVVmUldK9/kjONBY4Hj4
	 plQ53+91fxUPpr1ewNcVA2AW4iT43v2hHMuZX0gakmP7Swur1Z0Rx9MGadtmbtnynAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aN88UK69;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60ECB606A33B
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60ECB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aN88UK69
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso3018130a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796545906; x=1797150706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I9VSuVJxxXQISLUlPJ9Je5JO5kVHUdoNI00dQxds+js=;
        b=aN88UK69ACezrygtsjbvjROx4q8QkcWpbfop8iK8RtDRr1KFHylUhKqm7chqJ7yaj2
         Rdqa/G0hGToIwGJ4FflpVfs4+uafsMO426fHYutERXGwKbskCYJPYmuUWOVc0IaUduYC
         GP2nFFrdp9j6WetJfP/iXD/RqDsww7wx4MR7rcjQ0u4ic3c2EQeUbFZigcvVUunYRgvn
         22ZuXQMmeQbpn4EhuEqu39f4Q5OW7HfnMj5f7RkM8kuErwfNV/quH7C9XUw4Ci+xuQW6
         eWzC249D5zSHw5EwjuHHOAU7h3S4NeMMgMuxYwZJjpdhjcdM4h+BWsbwKB2X1sVCknVv
         eDnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545906; x=1797150706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I9VSuVJxxXQISLUlPJ9Je5JO5kVHUdoNI00dQxds+js=;
        b=Joj+sfFAti3129ao7pF9k0bTSdjpS6VEJ7mqpZ+JvG7HF/yENUEW0Sv0/flYx9vbqW
         XXBvYl/wthWIuvdp4yvx0F2opwlye/+92vB/VyWRkWn8FiFpZWqJddR3hxO4DRE5NSu9
         ExWkgNuI1h36mInKYX0P8+G9/mGus/0B1P4qeIOQazGX1GmCD592yTjde1G7YtFphZZP
         GqDtwvoPFGgSU7+1+D6fk/mA16BF9T+x9rbJLX8GjHLN7hxQmIDB5UPAAOVwY8gvkTFg
         4jl5u2KX344kLVOzl1xjNUJ1KFOtmp4tLJia0FE2dn+i8fiHL8EnbPLpdpAwzG0sVvto
         +OoQ==
X-Forwarded-Encrypted: i=1; AL+hErEHyxb3fIQJP2ihX4sxa1XYTIR2q+3Ar0CYBCX+CcaHWTc4qwgVRkOgwi3y85YpD8pzWiL3I3rzyYR5ruA=@vger.kernel.org
X-Gm-Message-State: AB4q+uETLZNvOBSHNsi2JaHEtkt/vqsU+3CCCADNr+Tjy/LSqpjYr5Sz
	M4RNzr0RXuGl9qC4o3sAC9MFONhB50QWmi+EYcM/A2uIVRflDWFslobTpAAHycgKaoow6iEIw4y
	4mnp6kXUy
X-Gm-Gg: AZFdTZfS5DspSKoHAY3Q9gfAgbm8RlTuW1ybtAePPEzfoHJEBjNJEGSqUqqY9zz5mVT
	wp8YWKmx6ffAzJiRH/v35waUqQCAhtYbPUfgT4KoF266oZ2H/1BvLyhjdJMuxwbpdjXWfsOM0gj
	IdQm77ZhIC++jszbDEONnbpsk73sIWMCiO5JwbGBHxUSKn9Hp5EWXAJbWieV+lf63y8/QdTvSSg
	E7iwGeb2NuKP/CX/rX9BYdskv6VZWJHVTG/x9bh4LpPyltAVU/keQRO8d/aD5LWbc7fYgOflXDK
	7Ym4tEpNZgGF+uht2MWCHrqYYT6dKcyxB+DCA2XH7LKxFYMoeM3528ZCzvzuUEYUP3AfEIYfMI9
	69HVmS89XVKTWWGFBMSafXto9ImMH7vitFuRhYd1oVaZBarzy+kV9jifIGbj2VRTA1Ds01ZhK+Z
	7vrjaj6zoxb0hzkEjdyzKAm+C2t2LQzPrKYLbbDQi/X2HSsHVR3gDOmuPoZc8kUUl6aOQV6s4Tc
	wnnHH0BkGBNu0qsXcIzsuKx7YNuIttwqyKBc1lDYPOXU6/XobIynhQ8lDHC7pJ2drvRi0tmiUCC
	8CVOOFI5fXxWUmzNZmcKRO4uG/UYznntT2WMhsragty8go4CUGj1o1i57VKn29MXvsSHWsqF01+
	Wl3MBXkVoPFRLeeZvFRmymSNqcow3Rtzs9G19DdRcmiC5ZsFl+nGA04VNnW7Bvn1OCkwsqofT49
	sS+oL2p7egWA65iVRd0yE5FjiuhfWiG2X5vzTKRyn4YsGbrW+XWuKM0J0SCtJfh/unc96WOTLkr
	+jFVQ/bYpi7OJnV5GBTilX+4mZ82+DF/vOSuvgx82Z7L9q8/+A/eCOYcyYxCZyBvTYqpBFr5umn
	xMakzsnxUmjCklClJD6X2xRPpFi7TPWS0zg5xqD6A4E=
X-Received: by 2002:a05:6402:2744:b0:6bb:a807:c915 with SMTP id 4fb4d7f45d1cf-6bcc0c58943mr4080584a12.9.1796545905714;
        Sun, 06 Dec 2026 00:31:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affbb4.dip0.t-ipconnect.de. [84.175.251.180])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00924asm2483793a12.31.2026.12.06.00.31.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:31:45 -0800 (PST)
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
Subject: [PATCH net v2 2/2] net: dsa: tag_8021q: clear the context when dsa_tag_8021q_register() fails
Date: Sun,  6 Dec 2026 09:31:39 +0100
Message-ID: <20261206083139.1730290-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206083139.1730290-1-julius@bairaktaris.de>
References: <20261206083139.1730290-1-julius@bairaktaris.de>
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
leaves nothing behind, since dsa_switch_tag_8021q_vlan_add() undoes its
partial work. Free what is still in ctx->vlans: entries the rollback
could not delete, because a deletion failed on this switch or the
notification stopped at an earlier one.

Fixes: c64b9c05045a ("net: dsa: tag_8021q: add proper cross-chip notifier support")
Fixes: e095493091e8 ("net: dsa: tag_8021q: avoid leaking ctx on dsa_tag_8021q_register() error path")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2:
- The failing port's own partial add is undone by patch 1. The purge
  in err_free stays for entries the rollback could not delete, and
  its comment says so (Sashiko, Willem de Bruijn).
- Name mt7628 among the drivers that set up tag_8021q at probe
  (Sashiko).
- Shorter notes; rebased on net 6902a2bb708.

Reproduced in QEMU (x86_64, KASAN) with dsa_loop given the tag_8021q
ops, a change_tag_protocol that registers tag_8021q, a teardown that
unregisters it while ds->tag_8021q_ctx is set, and a
tag_8021q_vlan_add() that fails for port 2 (test-only): on net
6902a2bb708, writing vsc73xx-8021q to dsa/tagging oopses with a KASAN
general protection fault in dsa_switch_tag_8021q_vlan_del() before the
write returns; with the series the write fails with -EIO and the
following rmmod is clean (one run each).

 net/dsa/tag_8021q.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/net/dsa/tag_8021q.c b/net/dsa/tag_8021q.c
index 78c9fe735e8..e7a4a637ad5 100644
--- a/net/dsa/tag_8021q.c
+++ b/net/dsa/tag_8021q.c
@@ -405,11 +405,17 @@ static int dsa_tag_8021q_setup(struct dsa_switch *ds)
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
@@ -424,6 +430,7 @@ static void dsa_tag_8021q_teardown(struct dsa_switch *ds)
 
 int dsa_tag_8021q_register(struct dsa_switch *ds, __be16 proto)
 {
+	struct dsa_tag_8021q_vlan *v, *n;
 	struct dsa_8021q_context *ctx;
 	int err;
 
@@ -445,6 +452,13 @@ int dsa_tag_8021q_register(struct dsa_switch *ds, __be16 proto)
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

