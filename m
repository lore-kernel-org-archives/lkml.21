Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864786;
	b=O9jAAY5u1D/ti/GnPK8NMK0bVcSwEDYENaJufF7rvfV3caexonWCOvK5Csi3dc+3FnKn
	 oiMPLWjeXjtcv2K/tVurX+DTvgKjErmSH8ilDd6EVjV+zCT/2bxuVH4lgW1ST+OsSaToC
	 587RZe6XtO2HuMG6ZMpKVhZOyLALdg6+pj8M5laaypIh4EzM6dCYRm5qjr5VzaIhUQVLl
	 14tAS5829kXCaycA7tYmQXYa3Dtl1I1wt7P3x/L5HiLEKmiMMdoYsEEddT1VlB+9WzqPH
	 1VFI7UZ2kDW+UfZHFNdB5yClotqCDFby7E2TEeS4yHxcQdrMo8xY5k+lgI46vU/vKpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=s1PE3/OqFhPILDgzLZU4WSmsxOcanGTRWQg1XKxWfyQ=;
	b=T3bvx6NnKNxB9YGiapDy6yxAwZdQQNPRSbmPsInghY6ZjJBPb/AZpfZPUNEW09ssM1PF
	 LbBeXK2Ri7fHX52wfYUWugMI0TI2zSEO7eI2f4hgX/cn6k6oS7gqAKDfbaxWC9u4kfKTi
	 47j7anyu8lrV13I0hm8TmSMKMLASHqglVJ4JtKrtWHuJlCYLRrPj2E40FCwuqseAnmCeB
	 qW6a26p0GAJ0sWqjCR6IkUPzxmImRlJN/jlwFSgRIsh7G3yMb+yf9c/5O9cyocgQjBWo0
	 CqVSsDNEtX3Z7SYepVwmiF7leqyLtua6WMxsNjjlWiBnKSlO1F302LoQX1TWbIUBXrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ms2uM/kJ";
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9162606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9162606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--namangulati.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ms2uM/kJ
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a934be4c7so12460985a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 17:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796864785; x=1797469585; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s1PE3/OqFhPILDgzLZU4WSmsxOcanGTRWQg1XKxWfyQ=;
        b=ms2uM/kJa/5gKIQzIwd2akluPyc4xTQif0qXeAewVEt9Vpa8YdolfxdTtxEaWT/K2y
         a9cpr5HJlFt4nJKknFD+26uKNo4TCklsOuQAZdL4nCf1W2duzGQP7e0IE6XK6qeBF+KL
         +O2n+Yxep+Nq3+t3VeVbE/nVoUVNkSQKHwNWvYpupAoXJfCWsA1GW+WDjYPImXJoNSFS
         F5iwaM3YIEzycx0jLyXlk5JPs6SGCzrPZ2kTq+lFuSDgsWNBoSoIAv+zFqGEUrY+9Ghl
         9TOu5cFTD3SyILVYDlrUzyywZBVgxrP7m4zQsHYEN7REI/ySgrsTxl13j7LMz4QpXPX0
         g4Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864785; x=1797469585;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s1PE3/OqFhPILDgzLZU4WSmsxOcanGTRWQg1XKxWfyQ=;
        b=tMDGwWR47ZoQ3SnlPjIDVeQdj/FaFf58j/OIezncqK+Y6HkTT1tRxZvqRhgnGyiq88
         hTW9sJkjFKIElV4EizuD4GaN6ydx/bsiyj/HU0uMC+vbj4Bh/jrzw/VHsoc+/Xe3hK65
         BWx+wwxdopd8AMJGgkpj8tS98nOsgH4+4VCdIbmszl3rVJ5WBjUFDhT+qUALmLlFyjfh
         5m8YpG9ViRfAcZAIpQuCHLkrNgeTZpL2IEU+gkh/nKcToylR7D9W4z6Gyy1nkrTk+6J+
         F9WFHvgIm5GSBTTMKKeEj4i+es/L+2hIKXSmbtEQp8bvyiOBNRweyKQcWRSwP1YUNsl5
         3G/g==
X-Forwarded-Encrypted: i=1; AL+hErHxuOmqcecQ6oiSbvr0Fbs6IiygJp/fL3/VW6Y7aiB7HTIPeIXc7ArnEYiUjoYzHK2mKaL1IGBMtIetUUE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pgPhPGM/pPLs3gmCZYx8Tiep1QOzV9xwxRnFlM6CUe9qC/CSY
	701KxG2omSSSipFd3rMC6xgUPloKuxaNdM6vbutpDTlBRKD+GFWKce6VbLZKuN9t9uVZoq3cqZp
	3q2GoGgtCI0Cd7i7YkbQ095i2qQ==
X-Received: from qkbbs7.prod.google.com ([2002:a05:620a:4707:b0:93f:37c1:8e79])
 (user=namangulati job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:294d:b0:94a:a844:53dc with SMTP id af79cd13be357-94ac2ef884cmr859194085a.29.1796864784454;
 Wed, 09 Dec 2026 17:06:24 -0800 (PST)
Date: Thu, 10 Dec 2026 01:06:19 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210010619.2951903-1-namangulati@google.com>
Subject: [PATCH net] veth: check NETIF_F_GRO in dev->features instead of wanted_features
From: Naman Gulati <namangulati@google.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Naman Gulati <namangulati@google.com>, 
	syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

veth_gro_requested() checks dev->wanted_features & NETIF_F_GRO instead
of dev->features & NETIF_F_GRO. It originally inspected wanted_features
in commit d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
because attaching an XDP program used to force NETIF_F_GRO into
dev->features. Commit d7db7775ea2e ("net: veth: do not manipulate GRO
when using XDP") removed that manipulation, and per the documentation
dev->wanted_features should never be referenced in drivers.

When userspace enables NETIF_F_GRO via ethtool on an IFF_UP veth device,
ethtool sets NETIF_F_GRO in dev->wanted_features before calling
__netdev_update_features() and leaves it set even if ndo_set_features
fails and the napi was never enabled, yet still causing
veth_gro_requested() to return true.

Subsequent paths that use veth_gro_requested() to infer whether GRO NAPI
is active then operate on uninitialized or deleted NAPI state:

- veth_close() calls veth_napi_del() -> napi_disable(&rq->xdp_napi) on
  a NAPI instance that was never enabled. On error rollback,
  netif_napi_del() leaves NAPI_STATE_SCHED | NAPI_STATE_NPSVC set, so
  napi_disable_locked() loops forever in usleep_range() while holding
  rtnl_lock() and netdev_lock().

- veth_enable_xdp() sees napi_already_on == true, skips NAPI setup, and
  publishes an uninitialized rq->napi pointer.

- veth_disable_xdp(), veth_enable_range_safe(),
  veth_disable_range_safe(), and veth_set_xdp_features() similarly
  become inconsistent with the active NAPI state.

Check dev->features & NETIF_F_GRO instead and rename
veth_gro_requested() to veth_gro_enabled() for clarity.

To properly guard the code against future bugs, will attempt a broader
follow-up cleanup on net-next in veth to not infer napi registration by
NETIF_F_GRO alone.

Fixes: d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
Reported-by: syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/netdev/6b19f674.032c4f57.1554a0.0007.GAE@google.com/
Signed-off-by: Naman Gulati <namangulati@google.com>
---
 drivers/net/veth.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index faa837acea7b7..5e6260e66fda6 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -1124,9 +1124,9 @@ static void veth_napi_del(struct net_device *dev)
 	veth_napi_del_range(dev, 0, dev->real_num_rx_queues);
 }
 
-static bool veth_gro_requested(const struct net_device *dev)
+static bool veth_gro_enabled(const struct net_device *dev)
 {
-	return !!(dev->wanted_features & NETIF_F_GRO);
+	return !!(dev->features & NETIF_F_GRO);
 }
 
 static int veth_enable_xdp_range(struct net_device *dev, int start, int end,
@@ -1190,7 +1190,7 @@ static void veth_disable_xdp_range(struct net_device *dev, int start, int end,
 
 static int veth_enable_xdp(struct net_device *dev)
 {
-	bool napi_already_on = veth_gro_requested(dev) && (dev->flags & IFF_UP);
+	bool napi_already_on = veth_gro_enabled(dev) && (dev->flags & IFF_UP);
 	struct veth_priv *priv = netdev_priv(dev);
 	int err, i;
 
@@ -1224,7 +1224,7 @@ static void veth_disable_xdp(struct net_device *dev)
 	for (i = 0; i < dev->real_num_rx_queues; i++)
 		rcu_assign_pointer(priv->rq[i].xdp_prog, NULL);
 
-	if (!netif_running(dev) || !veth_gro_requested(dev))
+	if (!netif_running(dev) || !veth_gro_enabled(dev))
 		veth_napi_del(dev);
 
 	veth_disable_xdp_range(dev, 0, dev->real_num_rx_queues, false);
@@ -1268,7 +1268,7 @@ static void veth_disable_range_safe(struct net_device *dev, int start, int end)
 	if (priv->_xdp_prog) {
 		veth_napi_del_range(dev, start, end);
 		veth_disable_xdp_range(dev, start, end, false);
-	} else if (veth_gro_requested(dev)) {
+	} else if (veth_gro_enabled(dev)) {
 		veth_napi_del_range(dev, start, end);
 	}
 }
@@ -1295,7 +1295,7 @@ static int veth_enable_range_safe(struct net_device *dev, int start, int end)
 			veth_disable_xdp_range(dev, start, end, true);
 			return err;
 		}
-	} else if (veth_gro_requested(dev)) {
+	} else if (veth_gro_enabled(dev)) {
 		return veth_napi_enable_range(dev, start, end);
 	}
 	return 0;
@@ -1313,7 +1313,7 @@ static void veth_set_xdp_features(struct net_device *dev)
 				     NETDEV_XDP_ACT_REDIRECT |
 				     NETDEV_XDP_ACT_RX_SG;
 
-		if (priv_peer->_xdp_prog || veth_gro_requested(peer))
+		if (priv_peer->_xdp_prog || veth_gro_enabled(peer))
 			val |= NETDEV_XDP_ACT_NDO_XMIT |
 			       NETDEV_XDP_ACT_NDO_XMIT_SG;
 		xdp_set_features_flag(dev, val);
@@ -1416,7 +1416,7 @@ static int veth_open(struct net_device *dev)
 		err = veth_enable_xdp(dev);
 		if (err)
 			return err;
-	} else if (veth_gro_requested(dev)) {
+	} else if (veth_gro_enabled(dev)) {
 		err = veth_napi_enable(dev);
 		if (err)
 			return err;
@@ -1444,7 +1444,7 @@ static int veth_close(struct net_device *dev)
 
 	if (priv->_xdp_prog)
 		veth_disable_xdp(dev);
-	else if (veth_gro_requested(dev))
+	else if (veth_gro_enabled(dev))
 		veth_napi_del(dev);
 
 	return 0;
@@ -1644,7 +1644,7 @@ static int veth_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 
 	if (old_prog) {
 		if (!prog) {
-			if (peer && !veth_gro_requested(dev))
+			if (peer && !veth_gro_enabled(dev))
 				xdp_features_clear_redirect_target(peer);
 
 			if (dev->flags & IFF_UP)

base-commit: 39938b43216c6b673630304413616042d6cced3f
-- 
2.56.1.987.g2ec0ab4260-goog

