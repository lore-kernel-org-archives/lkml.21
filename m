Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565185;
	b=1MOW25b8bRmSJRG/N4UlSVhmrzzP4uksr37IE74IHZbERSGss/87Xc0SGIBLz8lAXaBh
	 nEGS+42QFI10igRkhv+StYAiX6/JDGPL1wGM1olUE8h4owHjDp7R5FD/l9gQSu6cTZS1c
	 cLEJ2iML6hFC5VtxT6DvTrdGpIZzo8ULZYBTBAO3+GqQM4nJtRC55u3sCgywDWn/S0ZfG
	 pGUjZH3xiDX7LSTrPCisJN6ZijojPe/iQXtFkUwF+Du8q0STNHmPokQRp/KcPb4NrghNe
	 KDzy39SPu2GrrM2avDVAn+oYSjXCZIMdFU9/HT8iZ2FDr2HrEmAZiItZwYojekHpkvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565185;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=Yd7Hz8hjptzNmOYwzYFH4C66zTr+nQKV+FxiHa/8sDs=;
	b=QPIyMNvsS/yMhpb4QXnJZRprfdoHGMD6odjXw6bR9BlWPQA5+H9hlII9lcgGlc3GW8/5
	 /G1MLb1cgSaRFPLwgkhN6tEdb1/KExT+vtwbZi+Ajitigia/atvra9sd7pw9mfw+Epxm4
	 lgEVx6sY2ztFwmZlWEatJA7uZD3fCfiTAPrLLh7IrWAYOEOR74IH8ZUH0mH/wsLVqBQU8
	 FgSiEtiqyGD84E4+3qXWlsEA1dW+uHBp4ci2gZMgjAciSBBWBgVZOjho551u7DUQAWiBO
	 gqrVP2CCC0f47hGcNSnIDSoBaWNAsPAJgJ/wgTX0j+MqgPgOe8kNU0pZKaGoUx5VqLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=pqU6oHr5;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C927E606A31D;
	Fri, 18 Dec 2026 03:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C927E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=pqU6oHr5
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BI3d9Zh92189733, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1797565150;
	bh=Yd7Hz8hjptzNmOYwzYFH4C66zTr+nQKV+FxiHa/8sDs=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=pqU6oHr5k2xQwqPSXKZPd0ea2PlIl2Q2grV34+HHnZ4G3liI0SM8FbP0C1pj9E4G5
	 lAfB6/8prIgztovVaQoOuyT9i9r5e4ffqAV+zCM+M6JKOiQHTuBd9t+TQkrErlwkvY
	 09oQGHxGL7gfWp4W8heiDwD5vJserpxs+6d5aKiL/ORCgdzTq9tEfY0TAnL4B8gh0C
	 4ABIW06dWFWTdM6u0zqUgp/b9A9TL9YkNPX+RDaEjz0c15jAD+LUjnrG6JT7OYas4U
	 hUS/9x3vaALRKDHvegEBicdFV7dljNJX2piaY9Z32V5+HfEfksEPbNt+MPRoLe7VJ2
	 D/MzH3DeRsvBA==
Received: from RS-EX-MBS2.realsil.com.cn ([172.29.17.102])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BI3d9Zh92189733
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 11:39:10 +0800
Received: from RS-EX-MBS1.realsil.com.cn (172.29.17.101) by
 RS-EX-MBS2.realsil.com.cn (172.29.17.102) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 11:39:09 +0800
Received: from 172.29.37.154 (172.29.37.152) by RS-EX-MBS1.realsil.com.cn
 (172.29.17.101) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Fri, 18 Dec 2026 11:39:09 +0800
From: javen <javen_xu@realsil.com.cn>
To: <hkallweit1@gmail.com>, <nic_swsd@realtek.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@google.com>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <horms@kernel.org>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Javen Xu
	<javen_xu@realsil.com.cn>
Subject: [PATCH net v2] r8169: fix LTR latency values for RTL8127a
Date: Fri, 18 Dec 2026 11:39:08 +0800
Message-ID: <20261218033908.574-1-javen_xu@realsil.com.cn>
X-Mailer: git-send-email 2.50.1.windows.1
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
Content-Type: text/plain

From: Javen Xu <javen_xu@realsil.com.cn>

The RTL8127a LTR latency table was copied from RTL8126a, leaving several
latency tolerances too tight for RTL8127a. With ASPM enabled, this may
hang the system under heavy load such as iperf3.

Update those LTR latency register values in the RTL8127a to relax the
tolerances to match the hardware specification.

Fixes: 9ab94a32af70 ("r8169: enable LTR support")
Signed-off-by: Javen Xu <javen_xu@realsil.com.cn>
---
Changes in v2:
 - Expand commit message to explain the LTR latency register updates
---
 drivers/net/ethernet/realtek/r8169_main.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
index c09876412914..651affd7944f 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -3351,19 +3351,19 @@ static void rtl_enable_ltr(struct rtl8169_private *tp)
 		r8168_mac_ocp_write(tp, 0xcdd0, 0x9003);
 		r8168_mac_ocp_modify(tp, LTR_SNOOP, 0x0000, LTR_SNOOP_EN);
 		r8168_mac_ocp_modify(tp, ALDPS_LTR, 0x0000, ALDPS_LTR_EN);
-		r8168_mac_ocp_write(tp, 0xcdd2, 0x8c09);
+		r8168_mac_ocp_write(tp, 0xcdd2, 0x8c17);
 		r8168_mac_ocp_write(tp, 0xcdd8, 0x9003);
 		r8168_mac_ocp_write(tp, 0xcdd4, 0x9003);
 		r8168_mac_ocp_write(tp, 0xcdda, 0x9003);
 		r8168_mac_ocp_write(tp, 0xcdd6, 0x9003);
 		r8168_mac_ocp_write(tp, 0xcddc, 0x9003);
-		r8168_mac_ocp_write(tp, 0xcde8, 0x887a);
+		r8168_mac_ocp_write(tp, 0xcde8, 0x8c08);
 		r8168_mac_ocp_write(tp, 0xcdea, 0x9003);
-		r8168_mac_ocp_write(tp, 0xcdec, 0x8c09);
+		r8168_mac_ocp_write(tp, 0xcdec, 0x8c12);
 		r8168_mac_ocp_write(tp, 0xcdee, 0x9003);
-		r8168_mac_ocp_write(tp, 0xcdf0, 0x8a62);
+		r8168_mac_ocp_write(tp, 0xcdf0, 0x8c2e);
 		r8168_mac_ocp_write(tp, 0xcdf2, 0x9003);
-		r8168_mac_ocp_write(tp, 0xcdf4, 0x883e);
+		r8168_mac_ocp_write(tp, 0xcdf4, 0x8892);
 		r8168_mac_ocp_write(tp, 0xcdf6, 0x9003);
 		r8168_mac_ocp_write(tp, 0xcdf8, 0x8849);
 		r8168_mac_ocp_write(tp, 0xcdfa, 0x9003);
-- 
2.43.0

