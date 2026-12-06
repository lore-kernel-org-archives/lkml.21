Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796545906;
	b=in2jrvQUufI6QeDuw9q5d+DBtmty5F6L65PFpBpiCYDZHj/zpQ27dwvPXrQHnqJwoken
	 lqGubA9lqjoUDYb1zYJjwBf3c0svKdKF8MiiFT17CGORjM0aipn0eskyC36oS+ni83Qgt
	 4/EhH4G4AZfdK2gSnXCpMJ9OxDILAWy7bWudq/URGU95/nQtO+AJt+Y7W2pCU12Er9Do8
	 usbE4y0AvTw0l/mpQ1NT5+YW1R2B1WjYCDDe4fNDoOL5QwXOz/K9EM4S9EPLTlRFDorIr
	 9gcX73aQztTzqPHJfy33DUEa+bkOKjVW3bQ1VM8+ZTgOGw1Kl83BLo2yVuY1kEAoezg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796545906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pktEJ6Y3BlR61a2adMbLGIMdzBBNiWJ1VrEW6T1hll4=;
	b=PnULGzpYqxIwNwn9gCvHp1CuLQh+ZqqdUUXmmKPWzCxHg+cm0X6t9rQWPplcZgEwlhQ/
	 +H9/TePrkflHHYF4gImCRkJ1TYMAe3LoHmjR165dYmrWQKiK0vRPyLxA4u8kMGSt87xIj
	 q/+2oB1LqbTzUFHEPDDAvG06/vOUZnozECTYimAduLgYKWjlIPloqJlJWuRX1WgqLH4JT
	 GUCzuW7RgHdLcr12Q9o3D26CfbGmsDdjqwbhM54HE/pUKOfEOVn5aC40lceFNKUEAz5K/
	 N23DeIih1GsdH1xUm+NuzsYlhlxvRIzzglYbFv+ER8ttfMWU1PbS0y6uIjg+ZZLYNmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AVYJyhDX;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE27606A336
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FE27606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AVYJyhDX
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso3018124a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:31:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796545905; x=1797150705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pktEJ6Y3BlR61a2adMbLGIMdzBBNiWJ1VrEW6T1hll4=;
        b=AVYJyhDXEaTUu0xuCjLZxigJCaTdtylr+gdYJ9TpEEMRkbqd9Nzi+mP6EaeJJJFgG+
         nHelGPVAocTkM9gRLicOIZNf+B/jyMno3coW0oXBqJrouBGuLaeMWJaHvsuOnP8HZl0w
         e9AVGWQOAZL7MC41XMTvRJ/UGB3oHeR5aFzK4D1a6NRycNzx85759HPYCR+jdQBHpEIN
         Y/QBdAbzX81qIREoPIwBURz/T3PXhc4AJNeSr179E6GR/TiQAfqIF8+5jqwPIFj4yUtQ
         x8nCcAJxMkOhigABOHN2ZXybw8kYU3VnO9kZ89lrj3WxNxIDu6SSg3L4u/UFTbLkOA1w
         KsIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545905; x=1797150705;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pktEJ6Y3BlR61a2adMbLGIMdzBBNiWJ1VrEW6T1hll4=;
        b=JW6ZB8WotqYqcCuWXiekjpUFQVPjI+1GdAZJ9usIK9EONs5hiKJHSZo7PGnHgl64YC
         Js+fosW2num2P0fm3zo6xk8Z8IvMdyeSNFsQipytH421xti5mlsr3UdFKFi3L8DFYges
         fPKViwP13ninPt0kTQZopwLkL37RKx8VNu0dJh5h2+fRnGqksiGGw2JEEQ7L1l+iiaoH
         94LMT2i3ZTQEQSVhn3Fvj7MZ2KOanxkPXWDe37tqL0c5Sro5ezXhExTqJnaofFkt5Sv2
         yZjyr+m7/zOafgtY/kF1Sne90XWjFxy+3b9LLGQQpfYPQaYZzz80r69yKjs/xlfTfQdA
         Pd0g==
X-Forwarded-Encrypted: i=1; AL+hErFGQuk7Pza9qAAYeSeX2izmAtYwrcErq5ctBTB5144Y2Fn5GqkV+SgShcI4ZJtBoQGOuf3vR49/lUBNn58=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvJr5qVGc7PGEfRzkU2ERH8xqn23Uq81Hi/bVKRd9clHXQqpaH
	ZMsnSuJ50x0SdT5GQqdz2M9YIp3Z+1eKdFmToXIMwVWCFYLpRU+lwvmd+Jk1AarS4g==
X-Gm-Gg: AZFdTZeZIE39Sy02aBV+bMKAJR9TRe0j2zZPjxhYt23oa+GwdjcDjEQ44budXdeIBYd
	mXtyNwJY9gdtO87WljPmkjYIsmUyrZA/KMyPgI19YKE3RqZGpw2MZBHd4WQRF+3eSnIn+8hcMyH
	fLbzVhxsmNj7uFDZEigU8CHzXi4ri0ZIeIg6QK9zSJE/eqm0lZGLkdSLnBSlb2q6zacYM4y3kST
	r3iUw7E7SYEX4vbvh48N1+4Hh438pYQ6E/dCbk/3LufTFwBSUXbzEvTXYN2XFh2eDHI8u7Mv8Cf
	PHCxP8QC85q0iRVRfm/2rWt0BYswV9EqVXpgv6Kr2Y7tNBW5wfuR91s5NQ9YPFDw4OyRvAFEcTN
	YeVQvFhCol1Bvg6J/eOkzfkbaaJ4q8juK5lMZbeu/BNnQkdfMpdQSq9matGz7qkMr3el4FdOK5e
	PKvaRLRPgI/cdLIOGrlaptRR1Zk+Hz0PiLOfFdb0LDL59JTmJaKRAhLSsuIDY5V01aFEIecixz/
	vpPBKcJ7EDRNxLhcmuGuaCBIGANpM0hKj+fbw9iwOZkke+sdku2ERqdsD1RDWpsl5Fdb63OgRVK
	zhmS6kZVzwzRkzRVTDgTNpFfUXbf4bB1jfan2JGDbS9su3W/cWh3F1RO1pBWx0QjEcBcNmlawDc
	kMaT0o9sIV/IT4AS/zbq7AapWh6PFr00PtAaTf6HZJ5heetv993fclZz2VrwIiT2A7hTmJdSHKX
	u2795c1xOP6Yasuv+mYJRGLq2AmucqWZv2TX1oI44QSpv8xcpKtix8UjDbz8jaNVcaBmyO51ZZ4
	BXDm+oMda+uwqaQvTKpDYtW9Ewe39X5srMtQdTcfEErA32f4eDrwOgQ1nmiO1L/g4KHrq0pJYRB
	5SY/bDnBXIooJWWBxwLBDg7/h5Jq7hvosIHoUQDLgK0=
X-Received: by 2002:a05:6402:1d4d:b0:6bb:7b26:d01a with SMTP id 4fb4d7f45d1cf-6bcc0c58c2emr3852062a12.11.1796545904965;
        Sun, 06 Dec 2026 00:31:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affbb4.dip0.t-ipconnect.de. [84.175.251.180])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00924asm2483793a12.31.2026.12.06.00.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:31:43 -0800 (PST)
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
Subject: [PATCH net v2 1/2] net: dsa: tag_8021q: undo a partial VLAN add on the ports of a switch
Date: Sun,  6 Dec 2026 09:31:38 +0100
Message-ID: <20261206083139.1730290-2-julius@bairaktaris.de>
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

dsa_switch_tag_8021q_vlan_add() walks the ports of a switch, adds the
VLAN to the target user port and to every CPU and DSA port, and returns
on the first error without undoing the ports already done. The caller
treats the notification as failed and does not delete the VLAN, so a
user port can keep a tag_8021q VLAN without its CPU and DSA port
entries, and an earlier CPU or DSA port keeps an entry and a reference
nobody drops.

This happens when the second step fails after the first succeeded: a
user port numbered below the CPU port, or a second CPU or DSA port.
dsa_tag_8021q_register(), dsa_tag_8021q_bridge_join() and
dsa_tag_8021q_bridge_leave() all add VLANs this way. On felix the
standalone VLAN of a user port is a set of VCAP rules, which stay
installed after felix falls back to its NPI tagger.

Walk back over the ports already done and delete the VLAN from them, so
that the notification either adds the VLAN to all matching ports of the
switch or to none.

Fixes: c64b9c05045a ("net: dsa: tag_8021q: add proper cross-chip notifier support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new. Sashiko's review and Willem de Bruijn's review of v1 found
that the partial add of the failing port is not undone.

Reproduced in QEMU (x86_64, KASAN) with dsa_loop given the tag_8021q
ops and a CPU-port tag_8021q_vlan_add() that fails once (test-only):
without this patch, a failed tag_8021q register leaves VLAN 3073 on
user port 1 and a failed bridge join leaves VLAN 3088 on user port 0,
both added and never deleted; with the series every VLAN the driver
added is deleted again (one run each).

 net/dsa/tag_8021q.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/dsa/tag_8021q.c b/net/dsa/tag_8021q.c
index f91646e6024..78c9fe735e8 100644
--- a/net/dsa/tag_8021q.c
+++ b/net/dsa/tag_8021q.c
@@ -239,11 +239,18 @@ int dsa_switch_tag_8021q_vlan_add(struct dsa_switch *ds,
 			err = dsa_port_do_tag_8021q_vlan_add(dp, info->vid,
 							     flags);
 			if (err)
-				return err;
+				goto rollback;
 		}
 	}
 
 	return 0;
+
+rollback:
+	dsa_switch_for_each_port_continue_reverse(dp, ds)
+		if (dsa_port_tag_8021q_vlan_match(dp, info))
+			dsa_port_do_tag_8021q_vlan_del(dp, info->vid);
+
+	return err;
 }
 
 int dsa_switch_tag_8021q_vlan_del(struct dsa_switch *ds,
-- 
2.53.0

