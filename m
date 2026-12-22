Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797982115;
	b=mY86EKTFostmyYlbm+hU/InjL0d1QerO/7vZWGLAMB+FQ2stuvJCnqR2rLLpovV2nHAZ
	 89BZa+V0L8fnpljRyK9aQq0ShYdSdMC3lozu4hAAbkk2e33GDydbG26wmygeE/rFeMCF4
	 KG7FLB5mHk/sfGfctENqlz631rg3EcDA8w7+JbevxmzHRSYwmIHEu88AYjEbi+KS9vwPf
	 GcoABrB6siQL6wzR2QIOiLzfIBF0eE4LkF6hGLUHhHFaVZ55D6Q3vJ4US3RtS9k72d92Y
	 9aTZ/6P8Kmqq09UfZE9sCnNLAR6oYp/WK0Xz+6JiFwlkkXCCyv9IOcpstxTiHS0Md8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982115;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d7T2Pcid7yp/3DV3CkoxQtO7vw9yu4m7AKJeOQixaOQ=;
	b=D6IvC5b29kxHDOE547vpWNR6urP101xQs1FXTULo9e54+CvstXy6qLJCMd0QEE1szp2r
	 pclgHbw6rnUX7nh555z9+RDFWbj/z3L2HyCmt3pkleLDjBo+gLd0QC0GFaOXxgWXeGVGy
	 l1kireqB6En9E2pGiG4GoRDaKFyqbU/pwdG0Grd5cuyyLYHQDyaBJwsvVxNCOx2NFPYQG
	 J7bmRUQ7czd265NiURmTEWAEZPv6sBqkYHsqkOpFtAEV3zzJ3IoNfYOWgtbXM3aaREkJm
	 CefDExdbTWjqQIW+ZKFvrLs6qC6eJsMP4M+lLvj0sT7/BMe/IkPPoNID0eLwy6BPusw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSpX9+p4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B98E606A31A;
	Tue, 22 Dec 2026 23:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSpX9+p4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797982114;
	b=dxMsAQph5g8FbeN/TvoPXrLJVzofuf1qtt2t7iw0huC4rXncQYYlGd9PBqcmlgOdhMHZ
	 Q8AjsdwzIrjG1USjp7Ta0FEG4AygKa3Qz2G8gHzIk/nOqAtspWsNKsUTgPObXkBxuPC+h
	 4YOX8rHYRjHmr/dlxNBvzwAymoD4FxGCuBoIine9ePViY87u1S3VinUC4p2u9xGxjpfl6
	 7izLioKsRbYkEipD/3EawRCDLFeThJ3dML7FLBYDTTC98JUpuNaead6NXXL0ftExiWPKP
	 52A6zBA1BxJuTz76hJpAPXS82xeiAj1WZuK0i1qFiXsKB3MCC32cpeyLpXD5zrbFx1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797982114;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d7T2Pcid7yp/3DV3CkoxQtO7vw9yu4m7AKJeOQixaOQ=;
	b=oNOw+PPanbSAgHg0Myfg10vl8mmNSu1TVN0Pwa0PaM5x9hwxHe9TqtPN++7Ss3o2i2CT
	 F2vWBCe4TnS6v2StpDBoF+ONADIg/J3Zcm89xhVvYWFA2vjKdQTAid4gaKQPvvl8ZPDMU
	 NVUiww53hHCpwPNK1Y4rZVn6ljq/6VrfSHhY2Epon6JoZsm/jCOjZrw1av+M3298NpA29
	 e5cnfFexz2Gfx6i43lV6H8KKKMMtGSVpYgxb5Hgx6HrslhS6DKDDxLrOMoeGsrSxPBD6G
	 X8tkxxHOiVSuVmU+ER+UOmJk59dHR9/pkF/gi3ia0Uej9w30Q21VHY+oA1C1aKJQuqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC9A31F000D9;
	Tue, 22 Dec 2026 23:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797982114;
	bh=d7T2Pcid7yp/3DV3CkoxQtO7vw9yu4m7AKJeOQixaOQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=hSpX9+p4Tt04XUDHWH1uroLdpTD/G2EwYfoDpkuUbqZlddIxClpgwGjL1udK+F7FM
	 zw1AitMTEYn1DswlxPu2CVmCjGeLdBkRQK5EpQF9mQNSrH/xism+tJlYpxxRAJN9dI
	 tvo0DHefkW0gFMiIv5y/0aOHHqKN1OXl6JhGxrMDzQ7OutcPS8Ky9b4/x2Z/DQBni0
	 eKPWDZuitr0JcgSRcX/XYlY+xcuzirY3qieQkJwp2+A0x0YVYjLK1id7nyMb+9d6Tn
	 vV1nWOf/ossdoviiTQTo3X9/nzilHYnnLoK8//BJ66h8FL7I6NE9Ln6SCrtq1sNzGu
	 hnDWQZB4WT0wQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7942A56BE6;
	Tue, 22 Dec 2026 23:28:33 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Tue, 22 Dec 2026 17:28:34 -0600
Subject: [PATCH net] net: dsa: sja1105: clear bridge PVID when the VLAN
 loses the PVID flag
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
Message-Id: <20261222-kbug-l1929-v1-1-35621a8c849c@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAKEHK2sC/yWMzQqDMBAGX0W+cwPJ+hPsq5Qeqq66tkRJVATx3
 U31OAMzOwJ74YBnssPzKkFGF8E8EtT9x3WspIkM0lQYIlLfaunUz5RUKm0zXWhrLKc5YjB5bmW
 7Zi84nvG+ZViqgev5v8FxnCWwDCNzAAAA
X-Change-ID: 20261222-kbug-l1929-074060717e35
To: Vladimir Oltean <olteanv@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Florian Fainelli <f.fainelli@gmail.com>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797982113; l=2370;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=ZwpCn8F4/fKRskEkg/HHmeUaUARDJmJyLJ8C/Yoloqc=;
 b=1D4Xjk6DGt/JSZmruZPjyUuREex2cTclOVlg7fJEUVC6pQcBqJ4Y9EyN9NoFyS8qga0hF2md5
 poQ2e0gYFKEC9KaV310MPlR2wycffGKT8GD/+DsLQDAdj469/qnn0Xe
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

sja1105_bridge_vlan_add() only updates bridge_pvid[port] when the VLAN
has BRIDGE_VLAN_INFO_PVID. After "bridge vlan add dev swp0 vid 1" drops
the PVID flag from VLAN 1, or VLAN 1 is deleted and re-added without
it, sja1105_commit_pvid() still programs VID 1 as the port PVID. The
port is a member of VID 1, so untagged frames keep being accepted and
forwarded instead of dropped.

Reset bridge_pvid[port] to 0 when the current PVID is re-added without
the PVID flag, and always drop untagged frames when the bridge PVID is
0, since the 8021q module can make the port a member of VID 0.

Found by a static analysis tool.

Fixes: bef0746cf4cc ("net: dsa: sja1105: make sure untagged packets are dropped on ingress ports with no pvid")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/dsa/sja1105/sja1105_main.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/dsa/sja1105/sja1105_main.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/sja1105/sja1105_main.c b/drivers/net/dsa/sja1105/sja1105_main.c
index 06be555b0835..d6592439580d 100644
--- a/drivers/net/dsa/sja1105/sja1105_main.c
+++ b/drivers/net/dsa/sja1105/sja1105_main.c
@@ -146,7 +146,10 @@ static int sja1105_commit_pvid(struct dsa_switch *ds, int port)
 
 		match = sja1105_is_vlan_configured(priv, pvid);
 
-		if (match < 0 || !(vlan[match].vmemb_port & BIT(port)))
+		/* A bridge pvid of 0 means there is no pvid. VID 0 may still
+		 * be a member VLAN, added by the 8021q module.
+		 */
+		if (!pvid || match < 0 || !(vlan[match].vmemb_port & BIT(port)))
 			drop_untagged = true;
 	}
 
@@ -2522,6 +2525,8 @@ static int sja1105_bridge_vlan_add(struct dsa_switch *ds, int port,
 
 	if (vlan->flags & BRIDGE_VLAN_INFO_PVID)
 		priv->bridge_pvid[port] = vlan->vid;
+	else if (priv->bridge_pvid[port] == vlan->vid)
+		priv->bridge_pvid[port] = 0;
 
 	return sja1105_commit_pvid(ds, port);
 }

---
base-commit: 8092f60a2062c617212ef365fc78259a89286a02
change-id: 20261222-kbug-l1929-074060717e35

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


