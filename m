Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796197115;
	b=45SNghsHuVzviQZJMGpD1n+6jx8xsL7PYlXy3pmqpYrmV+JAGgPIqr0S06jHk07DLT50
	 6zU4/gVWJW1mJlPkny79Na/pNTmjktfiUsJA7yij3tL+M+TJPj3HJaIIItwoU5sO9MgCo
	 o9D8VZUksYDh3I5U7qAMttWXZw/1GSbUftpzSwjYd0Phv9Tmt6A+khBkfcft4cjMYC5WR
	 QhQk+Qv9oyoFKU2VcZEhiOg4jvfBfbVJIW8BHT62OQGWrKifF6k/OBU+ZhxVCP64ac7c6
	 9wa9xq4jpsPKX7fw4OLBJUMGV847ug/bwfdkHZ1MUXEX/M01WU1mn3izpvK6gxF8DWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pfuBG6t/fMavWnUztJyM46wEon0ik38DjrJ4IX2gXJE=;
	b=Lg3KJve1+tV4RbkYRce5kluOmDOa+4Pc2/g0m981ASLXA1d8Fq0XxpLiLcHhXVpyJ6mq
	 /MmXftzy3z1rY4hUa55yYnhN720Rhx2LDldKYoCK4dUHTaLuMH1nUubElQgMpa3UIlTPL
	 WyOYYub/UfKXp1h6UsD6ykq2rEpNrzwORzQxT1Nd4QSkLZwv2OOnYspwuQjjYLSFE8FKH
	 ReOR/1RBD08rC3VzCTY1zMYu7OiYJYD/ai+qYgCNge4NwassEjcuqMbpv08z23qsh4SkU
	 gBrSDyCgP1d2OIHRSjWOwR8VRQ+maFCxrdfBcbKlkTPRRfoYFGLY3w83k0wHAM2iRWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gP5p/xwX";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D3C606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D3C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gP5p/xwX
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso7505832a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796197114; x=1796801914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pfuBG6t/fMavWnUztJyM46wEon0ik38DjrJ4IX2gXJE=;
        b=gP5p/xwXAafowaUNu+mn6vmlYnvM2+/tFZOfkd5f8GlL8SWO+aXhIus4ZTH3Erl+pv
         Q73G1XEqKHMKf4/8E+/dq4rRt+tsA/9hdIw6BDmUCe2qFucaK4QTsJOuDNVzzQ8fwlO0
         4PSPJftAbNH1dPeQaajudYUOUscy/jAbTx2ryoN8AplNjRHrpfxRZi+N/w1r7dzKaDBH
         stf+JgO0o6t0jx04EVYhx0DT+w/57mAY80pntOlGIy2AmusyN5+FVhJf5gHY8uCCnrBk
         42s1+H8fVbXpfmmBAYSL/VmRhZxgy8d9NV01yDzq7VLkak2FIl15+UtTniF/3oMnIRIX
         TX7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796197114; x=1796801914;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pfuBG6t/fMavWnUztJyM46wEon0ik38DjrJ4IX2gXJE=;
        b=V/mSAjnaVWY6xYY0aMq6At9cyOZUnGRHczeX7TO5rOeWrX3RTpFq5BCxWaKbamYCri
         VWv7X3Y31H4ynFsm3Y8VvjF4PeBbpA1Yr2G3qIR7sO4LrGIcgZ6dbC9HPwq/wbHnMCKV
         3HYD/1tgjB8jooGNGKt4D28QvP19X9uQ8l2rYQBtGCN4Gb1GHFuS7Pl2qPB3dvPghkye
         s/LmSyMwx7GxyCUqor0Pcsi7vTmfS5ThyOd6GvhUo/l/rPtam0HQdJQBE5lBydBkuqVJ
         dtJARgN/RsXih3JLVl/WXgqhdfjkwT5Pk4KhDHqgmXEGNK2IApKyxUH7mY8C3d0Amv8b
         Uyuw==
X-Forwarded-Encrypted: i=1; AL+hErFQh6jD4rH2qAes8a1R7g3YxYTdNZ+oEgiVjhn3FZHKhyVTtSuDm5Co7/DyyvTAx9Dg9QqjQNF65K6qI+w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IEC28QymGSjbPPYsf/OB2yKPj/MjHdhWwPKYJDlN2niwjhdZU
	tMnXOQMk+T35VXmjfQmuztJ7TAmekyuxxS9MSnQHSGY5VIq9iK1mL9AX7CCCS0oa1yU=
X-Gm-Gg: AZFdTZd1uqa0NwxywME+mffmRtFqS633J4V+cyZ2wLnOQO3YTUaUghWimoB40JOuf/v
	FsXUYsuguHCrdtxkfK+YbRt+rGPygxYl+riZnFTU3oMub+ehjI1z/sJJYZZROgVViDuy4B+J0SV
	0yESe/Cpmsr3WaTzDkQtM+ZtnkvZh0KBt/7L7MDWi/UN2T3s2AyMZ6p6V5zU3vfP1CI4oZgGWWg
	7V3Lh+NfsSqtQ/swFWSZf6jhPbVUet07b1qLR69+ejLrpStC2AIfekL0rGNl1lz0n74ONfqhTXG
	BrPvkWMWDMy0yeKZngCaPCQggxSuoVZiICWvBSALY13cBCpFNUSgaxlssEcfhZbfUW2U+TmLVWd
	VOvM2IG7Tqwd9WqH13J7jaWglhxtpNsaWvGdlSpZnFElVPJKLwruZtYfzm/3WqQ9clpy+LLWPhY
	oHZvp5pfiQvPhtDXsHHR0jb7OQcNQ8Sk+ERUBgjTz2ZZaKbo7hH1iJ+8byqTAx+D45IeMtskkbi
	2hQx38AW8UAIXZwFbHTtTS//AfMoIlISpCD76q45MBNPLfdGq/E63KsKm+V9ZE822Sjw8OmhgDb
	NspxQvSxQPP9sZTZkmZMOBi6Dxr93RoFH36+vYjUCz/imtivnS/1sty+6FddqlP+4e36UIbk1P0
	sx/9gfEg9tTco6cSdmCFwZVx3DWZRvYR+yK20dDcnDln+slYTzlLzFydLZML2AlCLxNbpewZGSD
	1GhU5hb3sL5phVhV6N5PjivA==
X-Received: by 2002:a05:6300:670e:b0:3e0:f07d:a73 with SMTP id adf61e73a8af0-4014bc5576fmr44363127637.33.1796197113771;
        Tue, 01 Dec 2026 23:38:33 -0800 (PST)
Received: from LAPTOP-3B99V33A ([240c:c983:10:3f3:204f:902a:c2ed:bb15])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c272sm21655566b3a.19.2026.12.01.23.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:38:33 -0800 (PST)
From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
To: antonio@openvpn.net,
	ralf@mandelbit.com,
	sd@queasysnail.net
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] ovpn: fix use-after-free in ovpn_peer_release()
Date: Wed,  2 Dec 2026 15:38:22 +0800
Message-ID: <20261202073822.702-1-luob87709@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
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

ovpn_peer_release() schedules ovpn_peer_release_rcu() via call_rcu() and
then immediately calls netdev_put(peer->ovpn->dev, &peer->dev_tracker).
Because ovpn_peer_release() can run in preemptible process context (for
example from ovpn_nl_peer_del_doit()), the caller can be preempted between
call_rcu() and netdev_put().  If an RCU grace period elapses and
ovpn_peer_release_rcu() frees peer in the meantime, netdev_put() reads
freed peer->ovpn and accesses freed peer->dev_tracker:

  BUG: KASAN: slab-use-after-free in ovpn_peer_release+0xc6/0xe0
  Read of size 8 at addr ffff8881047a5000 by task ovpn_repro/104
  Call Trace:
   ovpn_peer_release+0xc6/0xe0
   ovpn_nl_peer_del_doit+0x299/0x600
  Allocated by task 104:
   ovpn_peer_new+0x52/0x690
   ovpn_nl_peer_new_doit+0x3d6/0xe50
  Freed by task 98:
   kfree+0x2e7/0x510
   rcu_core+0x68c/0x1de0
  Last potentially related work creation:
   __call_rcu_common.constprop.0+0x7b/0x270
   ovpn_peer_release+0x45/0xe0

Move netdev_put(peer->ovpn->dev, &peer->dev_tracker) into
ovpn_peer_release_rcu() before kfree(peer).  This keeps the netdev
reference held until all RCU readers have finished, avoids accessing peer
after call_rcu(), and remains synchronized with ovpn_cleanup()'s
rcu_barrier().

Fixes: 80747caef33d ("ovpn: introduce the ovpn_peer object")
Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>
---
Found by static call-chain audit and reproduced on v7.4-rc4 (same code in
v7.4-rc5 / current master) in QEMU x86_64 with CONFIG_KASAN=y,
CONFIG_NET_DEV_REFCNT_TRACKER=y, and preempt=full using a kretprobe
scheduling-delay helper on call_rcu().

Validation:
- scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks
- W=1 KASAN build of drivers/net/ovpn/peer.o: 0 warnings, 0 errors
- Patched QEMU regression: 100 peer delete iterations (224 call_rcu()
  preemptions), 0 KASAN reports.

 drivers/net/ovpn/peer.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ovpn/peer.c b/drivers/net/ovpn/peer.c
index 2067825..366e618 100644
--- a/drivers/net/ovpn/peer.c
+++ b/drivers/net/ovpn/peer.c
@@ -352,6 +352,7 @@ static void ovpn_peer_release_rcu(struct rcu_head *head)
 	 * perform it in the RCU callback, when all contexts are done
 	 */
 	dst_cache_destroy(&peer->dst_cache);
+	netdev_put(peer->ovpn->dev, &peer->dev_tracker);
 	kfree(peer);
 }
 
@@ -366,7 +367,6 @@ static void ovpn_peer_release(struct ovpn_peer *peer)
 	ovpn_bind_reset(peer, NULL);
 	spin_unlock_bh(&peer->lock);
 	call_rcu(&peer->rcu, ovpn_peer_release_rcu);
-	netdev_put(peer->ovpn->dev, &peer->dev_tracker);
 }
 
 /**
-- 
2.43.0

