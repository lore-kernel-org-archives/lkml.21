Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868473;
	b=E2TLa+dyo4K0kLsBnfpZTmpUuq9AGjXsM80qM8mKtfr4RX1tccFId6grle+bhcllbh2M
	 hSagCKx143hLsRL1uN/ck+l+s610Z9lDKZf0EYllxwDKB6h5/ayjh7jPYYcOwoeLvMV4F
	 bTh+t6AKA1aXAN4xYpcMKrPbyOZhvHVpZtjypNV15CEn5yg3Qojw9XCmKJeXso+bxIPt9
	 CSZBbdxJg2TWBscWJHfOaZxfJtsNagoKDVdqIvj0IGTCkH8VfT7DO+xNFBAV5Z5LbID3G
	 d4/3IoVZXjKnXANhF6gHo8phRIB7Z4kHgiUAwMKT57jf0U0kCtPwTEewUeMLVL/feHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868473;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=/4E97cImVDu3YFisarNOwBPIIBSOjAoSqQs3n+JXtew=;
	b=AMJiMC8Uwlx29D7dL6SFEEoahmKJSDSkSlnEVffjt/czJwOputo/WfCa71zs8LLWxc4l
	 jNBLNQiwZUVD9BRnUqjgQghD2hcMN0f8S57A1me5vmMZX9fpaOQ5rriCMpxJPC86e1wf+
	 LYFrI2eSHvMx1jnSRBoop/UwrkU19Q5mWwXgdR+8yrTIWLHW/5IeX7Pb6uXou7Sb5WHym
	 eBtxwuLAXXtJYohTq5ZrBbJ/ZUvF2MVCkFzOAJXZf4mK7+HkchK+POEu/5q9Dqw1Ux362
	 sq7/X0svlt/8KDt2v8j2KHJ5Z3dfg6IZoApAl88L+6gtbDfv8bISu5s3XeugRAtenrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=VUTLjJVg;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A53606A31D;
	Thu, 10 Dec 2026 02:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79A53606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=VUTLjJVg
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BA27H0503233847, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1796868438;
	bh=/4E97cImVDu3YFisarNOwBPIIBSOjAoSqQs3n+JXtew=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=VUTLjJVgkB/C+e3smMjzafZIXBQOl0WlTS++ywbqTMx1McfZ3e0owRgA/gzjlrxnj
	 s2uwoPaj8DZIT/lVOlZo6Gi6z+VAJDdtD95An0q0RXjOakpLi7euxXRCRZbs30GkVO
	 4kV0HbhdzWwuZlrcYK74QR4jyfwG6+zD690RUG/a93hm20CgvntK0tjUponzEikTGk
	 KGEcS9rnw/zOXj8VqJw3X0JHeNAc//mTr84Bmqn7dJA5slfCcEap2MRn0bJ5mTa5cU
	 cMIZF4nCE8FgDNXtGjqO1AxBEvmAuN3YwBnJtgEoXyyhKlQbeiVbCWPDc8+QQ/Xj1p
	 ru8+cFvFBaUmQ==
Received: from RS-EX-MBS1.realsil.com.cn ([172.29.17.101])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BA27H0503233847
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 10:07:17 +0800
Received: from RS-EX-MBS2.realsil.com.cn (172.29.17.102) by
 RS-EX-MBS1.realsil.com.cn (172.29.17.101) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 10:07:16 +0800
Received: from 172.29.37.154 (172.29.37.152) by RS-EX-MBS2.realsil.com.cn
 (172.29.17.102) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 10:07:16 +0800
From: javen <javen_xu@realsil.com.cn>
To: <hkallweit1@gmail.com>, <nic_swsd@realtek.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@google.com>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <horms@kernel.org>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Javen Xu
	<javen_xu@realsil.com.cn>
Subject: [PATCH net v1] r8169: fix LTR latency values for RTL8127A
Date: Thu, 10 Dec 2026 10:07:15 +0800
Message-ID: <20261210020715.590-1-javen_xu@realsil.com.cn>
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

With ASPM enabled, RTL8127A may hang the system under iperf3 load.

Fixes: 9ab94a32af70 ("r8169: enable LTR support")
Signed-off-by: Javen Xu <javen_xu@realsil.com.cn>
---
 drivers/net/ethernet/realtek/r8169_main.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
index b9068957ffa4..df531d1848ff 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -3343,19 +3343,19 @@ static void rtl_enable_ltr(struct rtl8169_private *tp)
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

