Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796974024;
	b=Rbh46N4O60Ne0JXR5NJU/AdoHet0WmT+BXZFmVGL1Q6ESABxHnPj+JUhp+/y4T3bP40N
	 PwytQcYZJ45OzhpM/HpGSbn5Afzp9TZQyCqU3SLWZ3OMcwj/X5prRwwRfR9E9O5oG+96g
	 6Nv7nxPo2ehEUlB1NGLSWSlrcGpLC0Q2+jzRONGhalXB5wrwoInTBblsrgVRbSWdtz0hF
	 xeXbnD5+LrZuDXEBY1eWjtnI1VmRqpwNEmpL6bPPG9luPKW5X20v+QurxjFEsugriyg3C
	 79dveajum6B0Wky9Xp8iQ1AoR79niDy8AlF/M14h3PQ0JwrCJHPvaOim8UqVSDoL5/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=w7OsDY9W6d/PP9Qk4JdMb/gnTB1E22VaRyyb2rdmaSE=;
	b=nSFfjLc/2sINenMUCdqGFtSm1APcAC9lK3HEsfnUlrGbDnePsaiP89t/nxond2cS/NF5
	 aqtIHtOdchqR+s1xURZGO0cCBgBgmCRKU94UDV8/9HEahcUjVuhpIlLSNysQMZwzJrK+U
	 P9TcSKFxTxJZyTWR9+IQnPQr9lmBvZl6FKKcbVyjiU/+mrmtJBa+32XFJ6OSSxgFJBF+c
	 nxAs28S9PwsDE0rA8QTCgKsotYeMFk58Jpvw9NeGIl8VlOdmBms+ITFPcpZBbdbdNOQEl
	 ZvHkkc5YYmGjaC8umag8jkOz9FG0YiTaG1vuCwnn8GOaPDDZ3/FBExos0/B7Cvo/yEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9BKQqbJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBD5606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BBD5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9BKQqbJ
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-4d198f1a591so586283b6e.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:27:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796974022; cv=none;
        d=google.com; s=arc-20260327;
        b=DZC0gSnQooBsydG9DPlcfwxOE8KdQT9S+B6T0mXL5VA1ls2gnIg0XjDHQo3/TGr1Ks
         BH0Un67ctZfeYC1yslq+iKwvi/w9sKD8b8uN6OelMcSd4kDZleFsLvYRRyf9vMGP4AlY
         xnyxzKYgp3mUS0Z4v+cwnjYVVEw3hXs5Xt2oVlkoe2UnaARof842zjPaEDShBDeC0m9A
         eZAsbJCzeqbdPc7mXnfw81EGE7gL243haDjHT5EldF8wdcMGmxpDF57N6kHVv54BjY9n
         6CbJW+K7EsHyTwHnyA9xWdGwbyugvTA4vfrXGw9Zd6PpDgAuTkwyr5hx3k9ubUj/nyfN
         oYPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=w7OsDY9W6d/PP9Qk4JdMb/gnTB1E22VaRyyb2rdmaSE=;
        fh=z5H0usRhsuvh2ghCe1sdAYPlEauUlZhxZy64wL+128Y=;
        b=I9dx1ITthug9Rf0x+YEso4gGrN9a8oCr2vhEbxLxPdwCcqEIBdYMUVWLasZTrnH+e+
         2sduITaFgJAZhDMGKbsRtm5bVU4vfys2dTsI4rxSVfzUHdGxSPEggCEaUfWsZupBFesO
         5gRGB7E7rLnfgOEwcibvj5hkftcgDBbYUUHYah4zKMSuaGY0/7wvJ47m0GDVy69n7Se4
         i9GRVtI1YxY3pQRxrcG5EXIILCWLn/osOV3rlAQlIZvP8E6ore5JyXN+lL+3ln4H9orh
         NxK3Rs/4dxvP4n21KX2jiAgo/zJTKAKY9hnxiFzpE1/8e44dRnQP/h1rK0Nn1iLvtAT0
         kebQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974022; x=1797578822; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w7OsDY9W6d/PP9Qk4JdMb/gnTB1E22VaRyyb2rdmaSE=;
        b=M9BKQqbJ2D++jpTgfYlo6O6hNcREKSM80EyUc9p6saSWe7c1LWBP5SlorV/xmFUOcq
         rt7VurgAOX8fzt0VZSUiyBFtHb2Vsp5pyTiuz5SuP0Nv/gaUg6ZlS84uejoWuX6KVd59
         VIfsOBJ3tlM2JD/CEw+M81kUJz++PfbMJbfIO3Cz7j9Sg/8+etHRK9ikb0AskwOWXfKG
         FmeLwsYGOAU/KkOh3knBc2HxLLSGWgaPOsbPx/Nz2eXsNS1Qv/50mDeqBDUWgkvSQVMv
         /pKaPQGP2alx2gWr1ACSa9mxq3IysPmqtjZesWfDG/92yjeou5jZJ+xTkBcr4gtEGjL4
         l4EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974022; x=1797578822;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=w7OsDY9W6d/PP9Qk4JdMb/gnTB1E22VaRyyb2rdmaSE=;
        b=Bqf18Pm1N2fbnULIaeeLBfHGk8Fo6dp05FHceivwZVZneyOX24LpdA6E9+2kUG5PG6
         +U5aNaKsB5o4HeEP5QlNL6LZ5bVUV/wKwDG7JBMTy3QYA1uwOssoSF8MLVFMe+ZU10ha
         FJzX2ETvSM74TM7lfp9eOiTdA3WL0dpaTBe2+LOjAZ4eiSAAZRB7iA/NzbSDm+saF94M
         l7g1XHVtow5qDyvj2k6MumCCggfNg7/3t25ACM4TO6SPD0sMgCWP515abEhW0CVvLJFO
         UJxqVLfcUP8CHgz5jBc1WUJvNscEXxa8803qiMQV+qCPBL8sQrZCIIwmUyzBtr7qPjX+
         v2Mg==
X-Forwarded-Encrypted: i=1; AL+hErEoc1cU0ZzE8Tj3XIDR4/pyZVn0ZtQ0eqZxg7NZZZpoHDHpRD17zQz9vIsfapnEA85XiH4/FLgM3VvqTcg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bhyF0JnKjQL/n7zFMdPJtcvebSEBxccFUSbotA4zxsBTlgI91
	xEC0DkL/uOkU4Z6ZR5GsIKGrefbkYiHFjzwi7jdynEy1c70CeDQlrcuDwGDkOMxmLdX7VY0wCwP
	hiVbnagqI/Ky7o1kXlrqVkKRXgI9qUWQ1asufHKwv
X-Gm-Gg: AZFdTZehujlbrTylNDMl0c/kquybvef01UJ1XFQy4FjhkOA/VdFjYhWqFhixYItjBtq
	jFRyzjFI8FCjzgcpCzr+xhLdtCWOQRIjBMFRO5/6gEI6jec0iiFloOYOo1wrDbpsEX1tdY9IndR
	1BjGCcxJCqI8Ghpc2x9OIgMS9BIwrM44+D91RL+bkgUmY7AiZJkZe5fwsB08CYl/vVhX/fCDNUv
	GuyBRgxzRnC3LcXaOyZtGTSKzzEbnsV983jIBO6hQDxScuWykJVdNF9Xg74Kdx5j2BqlrYa9fm9
	BQSE1tECcqYl4nj2rdTvbgtBUeJvX5Pre/gm/1LVPFZ8UXacuBQgzn8lP0CN+5Twv8BYG5ho4np
	jNZn6ycrIRipPhHQ/CIUGiQnW/2w2jOYbGwYsbx8yc+E5Ew1imelKLD4Z
X-Received: by 2002:a05:6808:c2cb:b0:4d6:92b3:c1b7 with SMTP id
 5614622812f47-57fc6305126mr2042647b6e.58.1796974022556; Thu, 10 Dec 2026
 23:27:02 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 10 Dec 2026 23:27:02 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: yy d <dangyuyan0427@gmail.com>
Date: Thu, 10 Dec 2026 23:27:02 -0800
X-Gm-Features: Aa3M54rPRAYsfF2HC52uWyu4L97sg0t0NUUV9O3hb-w_58GyBe2E0zBATl-Y-pE
Message-ID: <CADCevRabdoOGVY+Lrf23_kZf7HjYpLcrunHw7kNnj53emF4WFw@mail.gmail.com>
Subject: [PATCH net] veth: check active features in veth_gro_requested()
To: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, aisec@cuc.edu.cn
Content-Type: text/plain; charset="UTF-8"

veth_gro_requested() currently checks dev->wanted_features & NETIF_F_GRO
instead of dev->features & NETIF_F_GRO.

When userspace attempts to enable NETIF_F_GRO on a running veth device,
__netdev_update_features() updates dev->wanted_features before invoking
veth_set_features(). If veth_napi_enable() fails (e.g. under memory
pressure with -ENOMEM), dev->features does not get NETIF_F_GRO set and
the per-queue NAPI structures remain uninitialized, while
dev->wanted_features still has NETIF_F_GRO set.

Subsequent paths that rely on veth_gro_requested(), such as veth_close(),
veth_enable_xdp(), and veth_disable_range_safe(), then wrongly assume
NAPI is active and call veth_napi_del() -> napi_disable() on
uninitialized NAPI instances, causing a NULL pointer dereference in
netdev_lock() / napi_disable() (or a permanent rtnl_lock deadlock if
napi->dev was already populated).

Since commit d7db7775ea2e ("net: veth: do not manipulate GRO when using
XDP"), XDP no longer modifies NETIF_F_GRO in dev->features. Check
dev->features & NETIF_F_GRO in veth_gro_requested() so that it accurately
reflects whether GRO is actually enabled on the device.

Fixes: d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
Reported-by: syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/netdev/6b19f674.032c4f57.1554a0.0007.GAE@google.com/
Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>
---
 drivers/net/veth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 911da9893..7a158041e 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -1168,7 +1168,7 @@ static void veth_napi_del(struct net_device *dev)

 static bool veth_gro_requested(const struct net_device *dev)
 {
-	return !!(dev->wanted_features & NETIF_F_GRO);
+	return !!(dev->features & NETIF_F_GRO);
 }

 static int veth_enable_xdp_range(struct net_device *dev, int start, int end)
-- 
2.34.1
