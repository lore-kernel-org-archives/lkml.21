Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308861;
	b=BzcXrLzR+2FIGPkaM5Ve2XPhy3APZpQ9nMrkZ+E6f6Iwtxjbtyxt7fRtEiHrkGihYeya
	 bSO2YRV2mC8xSf9VZNNIbAaP9rZDGpE5zORMoXsrWccWzPmVFYnSGxgIeyPESVFVNmw21
	 gD7NzfpdhzrC4uMYa3BMxSPgwx9JsIJwSAOtFFc2bLwGeDBN0sWiMgbDrJ5XdPJVdTc3z
	 QXRsz9fUJ/8O79mfag2ee5GqzO3VpQ+wcfKFEshe35vIzi694zX3OuOFD7954IVTgiUZ0
	 k6jAAk0iSE9fs9BGoF8Hj+HolP359NN6asfZK0xMR7wqBduKxSm6/5//6kbKuzivqdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308861;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=vdTQsW3c6ued5JbXOUqD2OpKcvJSUycNqmVYqKpYZyg=;
	b=b2P7YUABgf5uWv9UimOeYRRjYez/8yYCSIhLqT9mvIXvacCn/sssoQ0K4tdZQx+Yey3/
	 0w7VVvLF4qbkw/djtcDc+MGEdbyco2/PaOcyARCBKCr8WcwbxRe8iCx/Tbwnc6z4eG928
	 xuqWhpx3bhWnHhguXt3oCuAL7JmksLk3aqiRtgMGogKFtnw62YNEwjLxg4LdWLstZWyPU
	 oaRgN1tYRCbJ4qmUL3N2xEoRYqAIYTJkQbaHXp4EMEO7z+S0cvwfr3MVY7ucQsASynIqi
	 6szYHnHo6l5wfNYNP3s1kqLMZYIG26yTObnNZZ0bWUgziTI6EH5KLTWyluI8nU9K3aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=b9hDi6Z3;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49BAD606A332;
	Thu,  3 Dec 2026 14:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49BAD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=b9hDi6Z3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=vd
	TQsW3c6ued5JbXOUqD2OpKcvJSUycNqmVYqKpYZyg=; b=b9hDi6Z3c65OV1MItL
	4X8/LuKjjxx8RIOskh1O8Uz+BfQdmOTk6I5w4hVkW/YcoNTvcpleH03ZTAkjXxgq
	cDEBhOQt51+7r4DuKOttuMt0+fZgLpD3lTFWDckSv3yHabVQuxR3OtsY5PpTIGjw
	2ma3APXvQHmGRApFkQ+NJLSRU=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3PyhLfxFru5ZoLw--.31541S2;
	Thu, 03 Dec 2026 22:40:11 +0800 (CST)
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
Subject: [PATCH net-next v3] mlxsw: spectrum_switchdev: fix wrong list member in flood rollback
Date: Thu,  3 Dec 2026 22:40:11 +0800
Message-ID: <20261203144011.1711984-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3PyhLfxFru5ZoLw--.31541S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF13Kr4rur1kAFWxuF1xXwb_yoW5JrW7pa
	yUu34UurZ7tr1fXw4UWF4xWrZ8Za4qqayUXr1Ik34fA3W0vFsxZr9Iy3sFvr1UKF4xJ348
	tw17ZrykZa95A3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jXnY7UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Q0SYmsRf00cDgAA3K

mlxsw_sp_bridge_vlans_flood_set() walks bridge_vlan->port_vlan_list via
mlxsw_sp_port_vlan->bridge_vlan_node, but its err_fid_flood_set rollback
path instead uses the list member in
list_for_each_entry_continue_reverse().

Because mlxsw_sp_port_vlan->list links the entry onto
mlxsw_sp_port->vlans_list rather than bridge_vlan->port_vlan_list, an
error from mlxsw_sp_fid_flood_set() causes rollback to walk unrelated
VLANs on the failing port, never match &bridge_vlan->port_vlan_list, and
treat &mlxsw_sp_port->vlans_list as a struct mlxsw_sp_port_vlan entry,
leading to an out-of-bounds pointer dereference (kernel oops) or an
infinite loop.

Use bridge_vlan_node so rollback computes the proper container address
and walks the same list as the forward loop.

Found by LLM-assisted static analysis. Compile-tested on x86_64 with
CONFIG_MLXSW_SPECTRUM=m; no hardware test.

Fixes: a6f43b1dad80 ("mlxsw: spectrum_switchdev: Simplify mlxsw_sp_port_mc_disabled_set()")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
Reviewed-by: Petr Machata <petrm@nvidia.com>
---
v2 -> v3:
- Restore Fixes: tag per netdev rules (v1 review only asked to target
  net-next, not to drop Fixes:) and describe the rollback failure impact
  (out-of-bounds dereference / oops or infinite loop).
- v2: https://lore.kernel.org/r/20261201140545.1572541-1-zihengw03@163.com
- v1: https://lore.kernel.org/r/20261130103229.1383713-1-zihengw03@163.com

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

