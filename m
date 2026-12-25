Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798220338;
	b=X+q6tRR72MLiNdVJBh44BI2qzfrlo3+u1mlGNdikL/MZ8m0U+4Fgtuv9elRXkiwZPO/6
	 ZUZ0Gxes4twJlVhr+MVHnV05E3vwOWusJ1w35zJXQbLU5nsCiZUVixXMWH55dcKN1dkc7
	 CtE+dnJqrDDPoJdf+ahbv5hYUUU1YSiryyKhZpkeVSm+fyv/5hxk1UasreVbVid82bZkY
	 NgrNRdOJwfg6b39rtfk+5YWXb7YiZZDrM1gEZHphYfrUvU6ywxM5Ehb3DIqS5G5PLnOFY
	 Y0Q7eJ0wCu/cNdWEhOjUj78iWTBKU3iI8CQNa5m9aXlMoUR2TYSCIuLifnnw8XoCpkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220338;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zNc5XmDpC/KZSVM7vVy5q9FCzE/w/UQGxEc/BHAozmg=;
	b=mfvu+YX5EZ+zHYNbOHtOgr8bP3GDl4mELtXYPssN9G+N3coyUAdx6HcGSt/t4435myME
	 TN4jIaGkvxtk5lP0KQcTFdQHxwgaE8vkVRExIF43RN+Ayrq5x6X3UumRNuK4DatzqbLdi
	 Li8F3z3E4FDcw+kNk1DMqgGNSeCyvXPo0TiyoI2bhmaNK/flnIufDKqsNsiwC1BxyoIZA
	 A0ati7CtJzwBCT6SOUR1N+bRxCEsSCKw5GWNysRBQjmvvmJ0njCqBVGqG+FJNv6Lpeq1C
	 KYjbqmh5WNFvCfWsrdrXhrmnu6VK6VXlH34tufD3i1bAgP0lSI61pejCws21K62VjOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGSGl842;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E3B606A31A;
	Fri, 25 Dec 2026 17:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGSGl842
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798220338;
	b=KWZ10DNgyCY7kzUkfWBrhmaocBKReLRxbg6U0yuWFznbiHQ65gIQ7AwMVXjH7IeWFtlc
	 e3UAXE/nfQBtREbdw/mgPB34x4x2t7dAifxwpBeGli+KAbcHxxhQFmXGe1GGlAjR4gBV+
	 TOuXFF5scc764UwvZfradsBC5dZvmS9o67dDlH/HcZjagLrUa2en/Isd2Ir8zTiQMllVz
	 C/zD1kLZJTr3zcu3TpI1HzBu/Uf/ykYBLYjIimA3aSltwQ3Q/hDjnEH6G04qyeHVjC1tT
	 7+5AT7FSLj4eHCvcxpPUxIkdvBPP3jFifZWnm7xkgyzWwPuwV0bPV1KsAUdF9jYVS1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220338;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zNc5XmDpC/KZSVM7vVy5q9FCzE/w/UQGxEc/BHAozmg=;
	b=FJS/8Npwjxw5VnJ3Fmi2TgmEaU9AuJRoQyQu8ovFh/JOK1RzxQVEQpXKZvRem4t/e55G
	 m/C9ytjACsOQfDPhyd7oEUPiA8v1DdDfetFDH9XfMYVXFxKmF3s6wqvB3ue1zWm1Pyl8e
	 LxvJRXCbq2t20NnbTxil1wBn2Io0B65dzzBS2535oiatFOPdCEOeSoYdp302EO+b/S5ji
	 PohchS8sNN2oaloISq2XRSdNWrfN24hvAZBt3+MeqgRqyn5D53JDhh/D4mkGwjHbjZbZY
	 U83W0Cg+KD284cXzOzsNggv61I5sXXcEuEoGhKmFwKoOJpsFqGbCmyVaPtL+F7PMT2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC5DE1F000D9;
	Fri, 25 Dec 2026 17:38:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798220338;
	bh=zNc5XmDpC/KZSVM7vVy5q9FCzE/w/UQGxEc/BHAozmg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=IGSGl842GaVITsyXjSIQAN6EB1pBwjCLQ5P+CoUzX9zCpq6aH5rvV9Jd/Ud7sv3gz
	 0nmFFEkctBJjjEuY7TcIMQzjPZnXLzclwNvt52MoAasvVag6NukppdUeR5b0b9WM9b
	 k2axp5we3EVuXLG902EvnqKQw/DULsG4swzlf2Vx+hqjwdqkG3KEpl+t6QeNzoFuiG
	 zruibG+J6zgM1tlGhfM1mvCBucLH8eeF664f+AAlOso703o44dEGXUSeqBdDn2byiG
	 QME0QGDLRnGDvJakUNgQMuiZMo2jaMZimWeNmvoySrlUJvhLnMcR0Phb2V7GdXEY6P
	 LojczVTL2Qm9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 37130579D8;
	Fri, 25 Dec 2026 17:38:57 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Fri, 25 Dec 2026 17:38:55 +0000
Subject: [PATCH net] net: dsa: mt7530: keep the filter ID when removing a
 VLAN member
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-mt7620-fid-net-1225-v1-1-47799c0c0c3f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM2wrCQAxEf6Xk2WB3oS36K+LDXlIbwVU2qwil/
 25S32YOM2cFocokcO5WqPRh4WfR4g4dpCWUGyFn7eB7PzrvB3y0afQ9zpyxUMOdTS4PFiicEuj
 zVWnm7269gK7g+ofyjndKzXw2i0EIYw0lLYYiaThKC7WZHrbtB+XMELeeAAAA
X-Change-ID: 20261225-mt7620-fid-net-1225-71d51225ea9c
To: "Chester A. Unal" <chester.a.unal@arinc9.com>, 
 Daniel Golle <daniel@makrotopia.org>, Andrew Lunn <andrew@lunn.ch>, 
 Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 DENG Qingfang <dqfext@gmail.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798220336; l=3249;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=SGZI7wrTLdzME45oxGuukYpOoYFxPW63C6ptxGl5NDw=;
 b=WVlkLjwJYcRWUW38AbiWY8bLcW/tOsAADRVBrwMOfdpbdKwxnDYlXyjwuuaUKP4gYZjuVr1CN
 bevmktlmk4jBu63a5fgGXnIj1JC2ARI21U0V7yUIOEJFISHKHdBSD2F
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

All VLAN table entries use FID_BRIDGED, the filter ID for which
mt7530_stp_state_set() programs the port state. When a port is removed
from a VLAN that still has other members, mt7530_hw_vlan_del() rebuilds
the entry without the filter ID, so it falls back to FID_STANDALONE.
The STP state of the remaining ports no longer applies to that VLAN,
and a blocking port starts to forward its traffic.

Write FID_BRIDGED when updating the member list, as is done when adding
a port. mt7530_hw_vlan_del() is common to all switches supported by the
driver.

The issue was discovered by an AI coding assistant, Claude,
while reviewing a series that adds MT7620 support to this driver. It
also wrote the fix and drafted this changelog.

The issue was then reproduced on a ZBT WE826-T2 (MT7620A), with
userspace STP (a stub /sbin/bridge-stp) so that port states can be set
by hand:

  ip link add br0 type bridge vlan_filtering 1 vlan_default_pvid 0
  ip link set br0 type bridge stp_state 1
  ip link set br0 up
  for p in lan1 wan lan2; do
          ip link set $p master br0
          bridge vlan add dev $p vid 100
          bridge link set dev $p state 3
  done
  bridge link set dev lan1 state 4
  bridge vlan del dev lan2 vid 100

lan2 had no link, so its state change was rejected. Two hosts behind
lan1 and wan ping each other in VLAN 100. Before the last command none
of 4 pings passed. After it all 4 passed, and the filter ID of the VLAN
table entry had changed from 1 to 0. With the fix the filter ID stays 1
and none of 4 pings pass. All 4 pass once lan1 is set to forwarding
again.

MT7620 is not supported in mainline, so the test kernel carried the
out-of-tree switch, Ethernet and board support. That support does not
change the logic fixed here. No error injection was used. The fix was
not tested on the switches supported in mainline, and kernel selftests
were not run.

Fixes: 6087175b7991 ("net: dsa: mt7530: use independent VLAN learning on VLAN-unaware bridges")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
The library conversion in Christian Marangi's v25 [1] would keep the
filter ID as a side effect of using regmap fields. It has not been
merged, and this fix is suitable for stable.

The MT7620 series is posted as an RFC [2].

[1] https://lore.kernel.org/netdev/20261009161102.38961-1-ansuelsmth@gmail.com/
[2] https://lore.kernel.org/r/20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com
---
 drivers/net/dsa/mt7530.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
index f07b93afbde1..75a5fbfe2ca2 100644
--- a/drivers/net/dsa/mt7530.c
+++ b/drivers/net/dsa/mt7530.c
@@ -1933,7 +1933,7 @@ mt7530_hw_vlan_del(struct mt7530_priv *priv,
 
 	if (new_members) {
 		val = IVL_MAC | VTAG_EN | PORT_MEM(new_members) |
-		      VLAN_VALID;
+		      FID(FID_BRIDGED) | VLAN_VALID;
 		regmap_write(priv->regmap, MT7530_VAWD1, val);
 	} else {
 		regmap_write(priv->regmap, MT7530_VAWD1, 0);

---
base-commit: 1652daa01848c9abdb134ff73fcaa2b8dff9e647
change-id: 20261225-mt7620-fid-net-1225-71d51225ea9c

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


