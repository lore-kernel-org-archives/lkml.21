Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134007;
	b=HL4UPmhPM4u1Xu51nxVPt2/Om0pSQjli0+EuG4aVPbPWcB600vr0A6arN6Mv5gfC4CmS
	 tqSrKA5oNV7XsxiznS0glntuPLbTWecbwds8w+w4Ysj+oH/iJEXtJZ0HotyH7bSxvzCnt
	 l285/l+gnJXzxiU12vSWgcRTnGn0YfE3xD/qPLBWC4V2sSLLsCs8gRghDEvLiS/ui35ax
	 vRwn+zqzBGkH4w/HXxjMEKtfFqIue3mZw1dw2KR3FXYKIxh00VHl4lIPePBhjsNph+MLg
	 M+Yd+BkKgyHyPCksaLmNRrFlUZ4bJeqDeaBQnx+YpcfzShrcnxQRwU5Iadw/uhf2epg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134007;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jnt0HChhjdQyj+XrMY4tSojWiZC2miDR3xbiL7+5GgE=;
	b=NrkAVLIg23Xw0uWy0Jb5evoDIAH7pbikrSTcfuS3kYmeRXpl2WhS7tZx+PJohVX/HUY8
	 A3j+FCBJu4wS/Gj8NsGg9fLzj2kVYHbLGLxdoQ6cOU3iZI4xGO65ywrwv5tL5GKVTQOsL
	 Kya/6gvdcaYF/tTh6XDUyC/9ku9sJ5te3njP3gOFQEC9G3RP1ivU69mh9sXlOgg+CeRv5
	 meDzj+szhHFKnoJaUBvErV54ulq1R0gCIJfaBUqKtv+nDpwcOw4VgYpzyizrk6ZHgfHjX
	 iSpg9oU5ZB/xEhPoVyE9VOM1Sx+UBmdeJSkQuemmOLocoIi3BY0TYf5ZossUg1ydwlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="bLkXRF/G";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68043606A31A;
	Tue,  1 Dec 2026 14:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68043606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bLkXRF/G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=jn
	t0HChhjdQyj+XrMY4tSojWiZC2miDR3xbiL7+5GgE=; b=bLkXRF/GXxMuu7EvfM
	Np5jH/pxAfuFjEHuux0BvEKAk7AN6LDMDCTU+g9JCeQjINzcTZ6Ki+Vz+j1XgCJe
	UCSb6k/appQAJ5Pz+ORmAlQOv8Vq36GF5a0AmEESO3Nl7xDS5dJyWZeyCxzZjFHw
	27mtXzKSWtmqtHvHXM9SNCxxM=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDXfyg81A5rNJQtLw--.29758S2;
	Tue, 01 Dec 2026 22:05:49 +0800 (CST)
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
Subject: [PATCH net-next v2] mlxsw: spectrum_switchdev: fix wrong list member in flood rollback
Date: Tue,  1 Dec 2026 22:05:45 +0800
Message-ID: <20261201140545.1572541-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wDXfyg81A5rNJQtLw--.29758S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr4UAw1fWFy3uFykKFyDZFb_yoW8AF18pa
	yUu347urZ7tF1fXa1UuFWfurZ8Z34DX3yDuF12yryfu3W0yF429r9IywnFyrWjkF47G3Wr
	tw17ZrykZas5AFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jXHUkUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7h6i8msO1D7RJQAA3b

mlxsw_sp_bridge_vlans_flood_set() inserts and walks entries on
bridge_vlan->port_vlan_list via mlxsw_sp_port_vlan->bridge_vlan_node,
but its err_fid_flood_set rollback path instead uses the list member in
list_for_each_entry_continue_reverse().

Use bridge_vlan_node so rollback computes the proper container address
and walks the same list as the forward loop.

Found by LLM-assisted static analysis. Compile-tested on x86_64 with
CONFIG_MLXSW_SPECTRUM=m; no hardware test.

Signed-off-by: Ziheng Wei <zihengw03@163.com>
Reviewed-by: Petr Machata <petrm@nvidia.com>
---
v1 -> v2:
- Retarget from net to net-next, drop non-regression Fixes tag, and add
  Petr Machata's Reviewed-by.
- v1: https://lore.kernel.org/r/20261130103229.1383713-1-zihengw03@163.com

 drivers/net/ethernet/mellanox/mlxsw/spectrum_switchdev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlxsw/spectrum_switchdev.c b/drivers/net/ethernet/mellanox/mlxsw/spectrum_switchdev.c
index de60b698bea9..e54a4ec75ff1 100644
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

base-commit: 34d30f9e1f2d8cb25c12ae48572143411a6d278b

