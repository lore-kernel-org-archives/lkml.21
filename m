Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034787;
	b=FFMg7Wcgdkc3UKDQe/JqqftWicf+NUPffg40gueWeREupMrW2k2JQnbQF32rVpca8ta8
	 I4UvGakBdJ46dL2r3VH1U7+LcLxnIN2VCINH369/VwKuZySnqc/SWkF2tMoQOqoC+LvDp
	 Uu4ruiauwHRCktE0jHMlKEnpTzfzuAWUo+kcA7A9jYlHS1YuAphJk2RvXX7t0eOVCezLW
	 FiNl5p9VOVXMLqkjMxFTcPmBElkEWL4y01x7O5OUOmj/PkBJxNkEA+dEGvsozor9B8rEh
	 jagVMMC+B2lFmPu7ABrkU3lBVqHj8odH5C8cT8auloRnzrjKGq9YrvrTLtoQ/hH/1Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034787;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=XQ13dsgoay1ZPI837lDdGs1G4DBveb8ti1RxoHrauYo=;
	b=t3If7rgIgndrvXOmL+iyXit+75H53Up3ETTzmLh3nZ3Gw+KDk+Q/RjYiJplirWKG29cC
	 j/gPHayoWRXs8A2uXDoB3tfuZtc04wMUeArIw5d9+GlLZSzk8BowhPz4qLk5VYJ5P6BFN
	 YMKR41VQ38TZFoHbfrTzyfQHmldXIvBjO9LOgjY5A8+LNsoVJ7hRlMKLxb3i8xXu0VOHr
	 H7cLf524Ox/Jnw5nNz2XJGRGodfISSvgEIKe0+yd1RMp9FJ5fOJxyQ0EqxW7P8Ob5Tf7v
	 V3gSpGTj+7At1nC2xKGFTUihVNDF+HJc5w2FwF0TTJMe3RE0nGpJfa2x28pX4Jg0V8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UYtB7miQ;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15A5606A320;
	Mon, 30 Nov 2026 10:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E15A5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UYtB7miQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=XQ
	13dsgoay1ZPI837lDdGs1G4DBveb8ti1RxoHrauYo=; b=UYtB7miQ9YYFPpzYpC
	FxpFGYVqiWW//5yE1r0RbTUkbvNBD0MkESKCJxIj6bc4Bu5oZgHr33e73QYvtMuH
	otCDB5AOWHDdMzGIp29xzfo/c9uCnV2acQDGdXNrdu9iX3ttE6YGdm586pt4fhpP
	jKKeWFUxCpJ3565gtZffokX1Q=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3_3S9UA1rNQX0LQ--.12901S2;
	Mon, 30 Nov 2026 18:32:30 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Ido Schimmel <idosch@nvidia.com>,
	Petr Machata <petrm@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] mlxsw: spectrum_switchdev: fix wrong list member in flood rollback
Date: Mon, 30 Nov 2026 18:32:29 +0800
Message-ID: <20261130103229.1383713-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3_3S9UA1rNQX0LQ--.12901S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr4UAw1fWFy3uFykKFyDZFb_yoW8Wry7pa
	yUury7ur97tF13Xw4UWF4fW398Xa4qqayDXr12ka43C3W0yF4avr9FywnFyryUKF4xJw1r
	tw17Zrykuas5A3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jXjjkUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7h5hsWsNUL6DRAAA3v

mlxsw_sp_bridge_vlans_flood_set() inserts and walks entries on
bridge_vlan->port_vlan_list via mlxsw_sp_port_vlan->bridge_vlan_node,
but its err_fid_flood_set rollback path instead uses the list member in
list_for_each_entry_continue_reverse().

Use bridge_vlan_node so rollback computes the proper container address
and walks the same list as the forward loop.

Found by LLM-assisted static analysis. Compile-tested on x86_64 with
CONFIG_MLXSW_SPECTRUM=m; no hardware test.

Fixes: a6f43b1dad80 ("mlxsw: spectrum_switchdev: Simplify mlxsw_sp_port_mc_disabled_set()")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/net/ethernet/mellanox/mlxsw/spectrum_switchdev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlxsw/spectrum_switchdev.c b/drivers/net/ethernet/mellanox/mlxsw/spectrum_switchdev.c
index de60b698b..e54a4ec75 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/spectrum_switchdev.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/spectrum_switchdev.c
@@ -787,7 +787,7 @@ mlxsw_sp_bridge_vlans_flood_set(struct mlxsw_sp_bridge_vlan *bridge_vlan,
 err_fid_flood_set:
 	list_for_each_entry_continue_reverse(mlxsw_sp_port_vlan,
 					     &bridge_vlan->port_vlan_list,
-					     list) {
+					     bridge_vlan_node) {
 		u16 local_port = mlxsw_sp_port_vlan->mlxsw_sp_port->local_port;
 
 		mlxsw_sp_fid_flood_set(mlxsw_sp_port_vlan->fid, packet_type,

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

