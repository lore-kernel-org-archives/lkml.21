Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551513;
	b=SAsoA6LDTTUS5I1oOFLNOt5nlIOKr7k93L/0U6ZPx2434Qu9LIPuL/boEwxmWgCC5PLo
	 mrh3uxQEfqsTNSa1TfUbJfQoxzrEcLIzgsJZgagb2YictkJZdFu6RrsMScGIziz8Ay9sk
	 N1cof76Pw+SIUsdvk3HwRpr2tGhxRXqrCWj0O7g0xbzxSuzINx3AC8sl9SJrNR3aFc9/t
	 rjCaK4O24gc4HUbcJNClSBg7+Qox1S2Ql3vrFFIYmmsoAY0rdcgjX3mHj5kkKWLEy7zRr
	 jgV/zTakA4194mlkS4pEU5LK829n1JBzOKd6xmgYmAj4tV+3nwOdWEdngWJhgbqimEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fq67dx2qjR7Yy2OoLKZ9FEV71MSg0sL2PHVyc43f2Dk=;
	b=oBEz7l7MjZiEpsGuq+TmajBYtoD/HCL1JDnndUrphsQLz8TO5PN8yk9UyC3+jaogWYf4
	 sZWmAUtHkYrUB7ZM52C++3LM6oJcUnQdu1IAPQdGRCsMSZzvNwObAcMANdICaqCZVTtGh
	 Gp7VsDcWCR43MKlvuzbU6TKZ0UFMEXxlI9rxDT7yuCR2VhITTiWz4aOWM9cpvsIQys973
	 8DDPjItc+zU24xLxkwPW35RLwqTNDlfZ7SWE1w9KwNX3kxVpQ+ZN55jVhrNrbH6MjNjG/
	 PE76LTPf6JtLvlS6VyUM6zMIQO8O3tBmuvm817ANrgRLPo6Vj5AU7HWr/LllJIsRYiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hkM4Fd6v;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA1C606A693
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FA1C606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hkM4Fd6v
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5336a72359so149019366b.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796551512; x=1797156312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fq67dx2qjR7Yy2OoLKZ9FEV71MSg0sL2PHVyc43f2Dk=;
        b=hkM4Fd6veAKEoVyQirnbzb+vegrWCP/VuBHNoxKH7KIfltTqHZS/PgT6q4wwCCleIz
         S6NqKmtumhLqpyEeMApABr2W/jIdgqDYVa37xKuYD+3z2sQPI9neF0iYvlYz4q8ugXxM
         Bs3Y9yDEYWMsFeQPjdvLbbqsbWinPoKWUlKeHPLFW5E9e5wmENZLEBj5Jl9h2eHhKX81
         8wJFzXm06Rx44CzTUFIyuqso3ng5owgl1jtuebcpE3oLakx1iLmnuku1nJgVqpvQAMqv
         tWBYFVZJLCVFs29cuZqY+HNA+7f9mMNG2Bf7txO3hJDdnjoqTNb6XNgoajR9LVEawbY6
         zpjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551512; x=1797156312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fq67dx2qjR7Yy2OoLKZ9FEV71MSg0sL2PHVyc43f2Dk=;
        b=WIZc3F4KkhzJWUIJYzya8wkOQUwoy7EcxKfOQZBFC9oXRpZQH16X72KU6dB57smT+c
         KfQnqnMaLuLhqor9+x6Hx7w01272ikSKThNvnLS8t7djjvUvjyJRW9XjZGqTBJtEglx/
         +DAugs3/P8/Fucg0Fm4IEVK2zRjuWWEAWzvo06zO+/r2QLD2xVx4XmoEDSkfETHNPKSi
         ixTxsSCdHFEauZlYIFY7TCxQRAADCn8FSmhljA5Z74EmfXcppkIBBagQEvse4d2C7daR
         DW8IN7R4RxLivxYxM1/hHKql1J0Pnwle4CwL9PMDWlafHAjDxiTBFanUDkCuoaFC/v/W
         oQ+g==
X-Forwarded-Encrypted: i=1; AL+hErGiMWjkeCT14xCaE68seh8yrLnrpxboW7TYy0bq86Gqj9yd33f3oYYO5OlxU5M24nLOhDKVTHbxAg/Zf9E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8u/2WEd2IFclEPhMFA9N8e2QxnYosB+i/BLF9NOK01zkjA5hIS
	eTR7bx71/oE5yyTK3VoOOthnoaAF9p65NlIp4j4OyzEE1hJTB7tfsOxxFt5SaD+6Yw==
X-Gm-Gg: AZFdTZc4fTiwYE6lxztwwgboRjeLWFTIQqaPPUMj6UlznWHg/qt4I77DPfpIDOAUF/D
	AnbmIuFsPdOUbSPQE87gg+qDJF2J+wRFyOkQX/Stc8RHUi3lcdTplfVCzQd2ImbsbMPnYUS6wUz
	vNTw6mQzUXXooBtEDgJFvZ2vfCHVKa7GzmyGBppEdrYqDctIQhuQ5+rGCUDB404ON5myA410ZOK
	pfcFI/3ELEi25kgPqxnx/FCAhnya/HO1+/DZZWzAGs3DUrA0bWHggUn7vqG3PQqA9Vwa22di7RQ
	iQ1U76HwjYmuShiiN+Zif/lCAcXBV0nTRWc3+BEPO2kaMAP2uLc8mdX0vJSa/Q0V93CS6OnHAoM
	C1lo/9RtocbhXpUcfq5OBqn4z9BvYRtA0IH3LeutgW/kT10ZZdxV8P+RS9H7G7ktAad4PZU3Q2r
	IQbztcXDQsRw7FAC9mwtnUb7TG8N72OZ25VjexRQ39YrQfaR2D0678uw2AN3tBeLLIGXf7/VCKB
	ZpbMGHTZKWQXoekQ6KZ005Le1qV0ITr//h3R8yee/ZeZKNAvERI6ApJ5XmRSOA6I0v/TaYk3JZo
	l6eCF4coGeAxUrAn64XYd2Rlw6LeTX3/yRxe7fq3mRPyUCbOHsrN0me9dzVB0G3fKuXLp/jR9xB
	Rax6fPZGCrncrrInrMvKdG1ppNgZSmlRCLMSpuivYGP4c2SDfRFkPUYGYDY4mNLcgRg+uPxhu8t
	fZl/L/etdLe3VYlrByMZwtBBVC83rmDTvhsgamfcrkF2JqkV6wrnxlA0+/+P6H87sx0pNIktQ56
	iDDP89MtPgGifkxfoPsPfu41Q6JJ/cyahy7P9paLIq+Qd2MqTRmwUUfW9KBzrDAZ85OmOF/KSfy
	PRMciEcwy5onIkJVu+EsOQD6wo7H+GPSlBTLKWtQAwI=
X-Received: by 2002:a17:907:d64a:b0:c50:4b6e:329 with SMTP id a640c23a62f3a-c52624e2cb1mr504380266b.15.1796551511949;
        Sun, 06 Dec 2026 02:05:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affa7c.dip0.t-ipconnect.de. [84.175.250.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2baac1sm329371166b.1.2026.12.06.02.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:05:11 -0800 (PST)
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
Subject: [PATCH net v2 5/7] net: dsa: only set the shared TX forwarding offload flag on bridge join
Date: Sun,  6 Dec 2026 11:05:02 +0100
Message-ID: <20261206100504.1409651-6-julius@bairaktaris.de>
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

struct dsa_bridge is shared by the ports of all switches of a tree that
are in the bridge, and dsa_port_bridge_join() overwrites its
tx_fwd_offload with the answer of the switch whose port joins.
mv88e6xxx offloads TX forwarding only on a chip with a PVT, where it
maps the bridge as a virtual device, and on leave remaps that device
only if bridge.tx_fwd_offload is set. In a tree with one chip that has
a PVT and one that does not, a port of the second joining the bridge
after a port of the first clears the flag; when the port of the first
chip then leaves, mv88e6xxx_port_bridge_leave() skips the remap, and
the PVT row of the bridge's virtual device still lets FORWARD frames
of the bridge out of the port that left.

Only ever set the shared flag on join, and offload TX forwarding to the
bridge port by the port's own answer, as before 857fdd74fb38. On a chip
without a PVT the remap on leave does nothing (mv88e6xxx_pvt_map()
returns early).

Fixes: 857fdd74fb38 ("net: dsa: eliminate dsa_switch_ops :: port_bridge_tx_fwd_{,un}offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new, from the Sashiko review of v1 4/6.
 net/dsa/port.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/net/dsa/port.c b/net/dsa/port.c
index f71dfd78bf7c..7ebdc9ce6b92 100644
--- a/net/dsa/port.c
+++ b/net/dsa/port.c
@@ -521,13 +521,18 @@ int dsa_port_bridge_join(struct dsa_port *dp, struct net_device *br,
 	if (err)
 		goto out_rollback;
 
-	/* Drivers which support bridge TX forwarding should set this */
-	dp->bridge->tx_fwd_offload = info.tx_fwd_offload;
+	/* Drivers which support bridge TX forwarding should set this. The
+	 * bridge is shared by the ports of all switches of the tree: one
+	 * switch whose port cannot offload TX forwarding must not clear what
+	 * another switch's port set up and has to undo when it leaves.
+	 */
+	if (info.tx_fwd_offload)
+		dp->bridge->tx_fwd_offload = true;
 
 	err = switchdev_bridge_port_offload(brport_dev, dev, dp,
 					    &dsa_user_switchdev_notifier,
 					    &dsa_user_switchdev_blocking_notifier,
-					    dp->bridge->tx_fwd_offload, extack);
+					    info.tx_fwd_offload, extack);
 	if (err)
 		goto out_rollback_unbridge;
 
-- 
2.53.0

