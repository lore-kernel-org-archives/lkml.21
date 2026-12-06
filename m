Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551515;
	b=g5yZYfln+vA/AFf3GHCYS3JTF78tb8pna1P73NbVCKuBzHb2erA+/+WXjsM7+C/iWjIf
	 4GZmPYaflMwPxEcKWXgkUX/sxq6seoYOvrtQwirU/JEtjS0uFUWsCeap+RTWgJQS4MqWU
	 DxNnZUGgbB4C/l+EPsTsMf1EXUMbH6tujYvcne3FzJ68IO9+0YOJm5mwwHYMZrU/Gn3yk
	 zQP0Eyv1N9HenSNioT2Xgkm5tFZUVLMxzLft3GOx/82we4yYLrq8S24jaHFntPrsyIeNO
	 6CFFPjPakmIO/Rr+5YkMQPQhVfvrulVE/+GUnjdz8MbI0YdiVQym5h+kQsvym1aRRUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a1/FQ6+gh/Lt2cLLG8H7rqZurCAjkBkdyEahpps2jGA=;
	b=HolHMKc6fmS/NKeLUGf8YzOeXsmc9bTl6oZjQ7jZpK5AX77+N5ETz6Z0CgK07F5X3oZS
	 evHDDq9cB2GD26/EmSaluHgcoPr38duDnij2nVFeyqrsk5xOVIF9C7pU6/CtxJv460fel
	 7GYd36EcXp3PNzmkgZ79d/sxuN7rujy85V7QyXy/7nWGU2anDX/lH22lhGQdC7LwBwOYG
	 LYqdTwYly+0gthBfIxl4Loq9pFeysvDnrMIzBqA7+Qb9UJ1nXfRe0wssa+Vh/CgOKInUi
	 dbc4b2T6dciCG7i5uwNyMK1yFLpqEdSe6KFAW/ILOL+7U7jSPuUkpBQuCNblReu4Bpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Hn0t0WdD;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32836606A695
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32836606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Hn0t0WdD
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so2886326a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796551514; x=1797156314; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a1/FQ6+gh/Lt2cLLG8H7rqZurCAjkBkdyEahpps2jGA=;
        b=Hn0t0WdDvssmXTuJPwtqYd7RBKlWF0K35V7Mj8chR3ABx6GzLecXwKxb1W71uDFU/h
         khhergTpPKs+mpOGrNaFFAU7doQ74aR33ElLOcBn55iiapK22LU6dziRoH+3MwmwQCeQ
         HR0OToIYuM5wlROZOcVViSZJol0iF72Nwx5VzurT/lYxfqUPLo/tSffrUl30apEErsV4
         2BxTY27oinIPwmYpYteuctt5YetILJp8r0NBw06DlmliaFx8XHda+QFrwqz2x8M4L6F2
         aD+VACx7m5hs4KkG5GSBTSZOE7tuT87D0ikaD7sncv+sH9ASAZcIn9wrF+3K1r4/pjRG
         z3IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551514; x=1797156314;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a1/FQ6+gh/Lt2cLLG8H7rqZurCAjkBkdyEahpps2jGA=;
        b=IJL0o6kaXWohEHss7x/DJSZjnDNHRdNdNzvnCLGrSO5gX442BFBEjQFVXidkuaVHdz
         /nHJQjJ7FmUQWwl0NJNRvCclTLAT2tsEdW7JvuldpFslEpHKqqTEo5HsT9sfOskaKJ5v
         uVtCe+PTGjgAe5kjVhg7ix61LJKA2P1HjfcHtxxr62h9AMCHvaDsxhAvJyfSwH8cbqmW
         3Ah+YJV6sMFKrb4bm/QWiEJpCfkO+p08flTn2CVjSV8zJwC7OAEHZxoc4eqT16MNkLEd
         NWnuiQ9afoOMwEfq1Ii41WrstirZaq7p+Y00Ort/b8Tf3AMQITQwnwKXkF22T15jlx2S
         Rfvg==
X-Forwarded-Encrypted: i=1; AL+hErEe7OFG4DoN6lUYJpMU/sAcwq+tkEcurP6RbpNbtA2tLdlG9gbO9ElVkIDXhXKoUtHDx8bpEKjQmVTpDGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzb8Kg1DXS/gICMnBoFIPdhjfo93PpUsDnQ0PzidtQLP7q+FkQ
	whriRInHehe+mzbXLtRGreSI7yW7AP8rt7QBXmRj4Yz70nNNGt0EsSUsMU+wfyp9sA==
X-Gm-Gg: AZFdTZduo4lGOAdng+yddY8380q0VqK0k86o8bNlOYkZPh/RghcPQf1jUeTUienJnEJ
	+8U4abZ5xJOqRoEYmdSpTSjdgxRnPQdYK5dw4wyeSfddH24xfCtJSODN/jlaVQVKYCg7SejHuHB
	PzMdkfCyvZ0fE/kblJaw+zWEkU0GCxecBbn8FaMCnFSH6stDYpHhQxdgyNVoMyqV9EAnXi3Qi44
	YMaqZP8QGavpceto5vc2goBWHeme/wts1WLKwArHrvA6tdIJVgmY54lhcZYhQCYeUz7gnC+kCpW
	Wxe/jXmhpCdXOCdfQGL4i06xvCVLt45ZeImTYjgeY/SF8muEyHqnNGobA/EZsRbvPpmBkM0LdW3
	Jt+XcGEu+TISCBvszCQMT1QRu5YGgq2uoRGy6mD0CfFQN7l0+yNs4dLfK41FcM2Ktxd1k390k2V
	XG7WXHoqFJAZNpXpRRy1xeeqT8zcc+svioNL3mSLuxsfWsxnPc8TfNAmZoFBOr9/dDXHCez/CGn
	AraqBfD8UF2wSgpntumTGmdtnAftHBeHVFNYvbH9znBWSUQJmqJ9gwc0Z5alH0Gpf9b132GoJg1
	8VcorW5bieBxqANREL5Q9fvZPH9a2KjYU7VqlZ5o9zeDRXCWKn6kL7gLkH5sWys6zMEyARX1UiQ
	FxM76Eb086W9EWLId7PhfncOMhjfDLPHBFEXiAcGjTcq63/puBTqeZMfi7Jglk9u5frt6M5QCIJ
	bAxipgrRJMfCiXhR64GumncOwnRd/nYi1B57R8i2IT4w8AhOeWNjV7pUab4djYsPJSNP8T5fwTc
	Ha6+E/0Nq3PQWh2LUlib9fK9df06L3mgnrWBng5A8aU0KuVNLZzE/s7Ll+ua3WrcQ8c2GeXfrOo
	rJAKyDtB+EIQEW+Xxy2cWoRIl1gOIHBmszFGCLrU8UE=
X-Received: by 2002:a05:6402:84c:b0:6b7:9290:dc59 with SMTP id 4fb4d7f45d1cf-6bcc1f3b4d5mr3629169a12.37.1796551513590;
        Sun, 06 Dec 2026 02:05:13 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affa7c.dip0.t-ipconnect.de. [84.175.250.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2baac1sm329371166b.1.2026.12.06.02.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:05:12 -0800 (PST)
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
Subject: [PATCH net v2 6/7] net: dsa: undo a failed bridge join in the order of a leave
Date: Sun,  6 Dec 2026 11:05:03 +0100
Message-ID: <20261206100504.1409651-7-julius@bairaktaris.de>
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

When switchdev_bridge_port_offload() or dsa_port_switchdev_sync_attrs()
fails after the BRIDGE_JOIN broadcast, dsa_port_bridge_join() sends
BRIDGE_LEAVE while dp->bridge is still set, and clears it afterwards.
dsa_port_bridge_leave() does it the other way round, and drivers that
recompute membership from dp->bridge in their leave callback rely on
that: mv88e6xxx_port_bridge_leave() rebuilds the port VLAN maps through
mv88e6xxx_port_vlan(), which still counts the failed port as a member
of the bridge, so the port and the other members of the bridge keep
forwarding to each other in the switch although the port is now
standalone. The rollback also sends the copy of the bridge taken before
the join, without the tx_fwd_offload the joining switch set, so
mv88e6xxx skips the remap of the bridge's virtual device in the PVT.
And unlike a leave, the rollback does not undo what
dsa_port_switchdev_sync_attrs() set before it failed, so the now
standalone port keeps the bridge port flags (learning), STP state and
VLAN filtering of the bridge.

Undo the join as a leave does: take the bridge as it is now, clear
dp->bridge, send BRIDGE_LEAVE, then reset the port attributes with
dsa_port_switchdev_unsync_attrs(). When switchdev_bridge_port_offload()
failed and nothing was synced, the reset leaves the port as
dsa_port_bridge_leave() leaves any port: standalone flooding without
learning, the forwarding state, and VLAN filtering changed only if the
bridge's setting differs from what the switch needs standalone.

Fixes: 5961d6a12c13 ("net: dsa: inherit the actual bridge port flags at join time")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new, found while reviewing 5/7; also resets the port attributes
that dsa_port_switchdev_sync_attrs() set before it failed.
 net/dsa/port.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/dsa/port.c b/net/dsa/port.c
index 7ebdc9ce6b92..f07064384f34 100644
--- a/net/dsa/port.c
+++ b/net/dsa/port.c
@@ -548,7 +548,14 @@ int dsa_port_bridge_join(struct dsa_port *dp, struct net_device *br,
 					&dsa_user_switchdev_blocking_notifier);
 	dsa_flush_workqueue();
 out_rollback_unbridge:
+	/* Undo the join as dsa_port_bridge_leave() does: drivers see the port
+	 * out of the bridge, and the bridge as it is now
+	 */
+	info.bridge = *dp->bridge;
+	dsa_port_bridge_destroy(dp, br);
 	dsa_broadcast(DSA_NOTIFIER_BRIDGE_LEAVE, &info);
+	dsa_port_switchdev_unsync_attrs(dp, info.bridge);
+	return err;
 out_rollback:
 	dsa_port_bridge_destroy(dp, br);
 	return err;
-- 
2.53.0

