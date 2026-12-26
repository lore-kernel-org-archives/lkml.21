Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798280227;
	b=Dd6G9yXvjXAYA01cqvq51+nie0mSr7K2oC7eGIu6A892HJ5fGn3Xy2KtS2HGXwBSso5D
	 TmAd0SLdVg1Xy5MULeezeW4FxO9UhYuqdCQo6Z62QPEn0Toh9h40aQ34ZIQBSJMISPgAl
	 Nv0FQbF8as10BQH368TOQV892xZY5uqHUU7Uh4eLbEMx5+4fZlpLpwivUh2fhB+KTIz23
	 RQXKlXlaVNA4Uhjaiuca3HylJrFr0Y/yyQ5VET5qjnVtAh4gWs3O82UwrzP7LX55uP1ge
	 69Covv8w9lyknAnsBaAdtZl6ynEijxetTvAiIFRz5EIkGJK5KOLgXQEe7O2zR7ip/7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798280227;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=TPgiw0fgH4C/vIdS4dnSUg+r4fdCg/adiTS2o6MrRcI=;
	b=lmCSmqNn9itC0cFlrO21VrU9c5oZEGlFcDtxC3p85Ol0OIf+A2g32LO/dgx1QhZjhPQp
	 GmrjJYSiJIh81FdRAcD3Sbj7Hd5VSWdZovPOuvfxeoyNiCKTAJKjIuCKY3q23inePwRmb
	 UOMuOrn4k0EtrAgy4cMGcdAxmOzTc4HzOMhiOeZKnYTMvNelniPiOCF7f5fw/YYXZ93cd
	 knSKTI4KVcoCawHZjvJvWv2n5OW4AKz4964YVVrel0iyP5rSPPkIK0x73SBkB8Ixu298T
	 k4UtEbCllo1RkkOKBsFUCFIlS5AKzm6unEHagZSXXfUvs3mNX22R7e/0Usp9UIqU+dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=SLoJZkrL;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8D7606A31A;
	Sat, 26 Dec 2026 10:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC8D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=SLoJZkrL
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=TPgiw0fgH4C/vIdS4dnSUg+r4fdCg/adiTS2o6MrRcI=;
	b=SLoJZkrL/ZtyR5iR7rrX4jnnTrhLWrwbMUvrKaADoROMtLPypXw4I4FzHifdz7D1gxzBibIX3
	in9cEF8iMIhS+BC57OGuZ8GDY5y4EinOQ/RhGtQENl0v+zKJW3Z+PdADfpnsfGp7BCg2KFNGepK
	2/jquYbH8WwA572dgKO9rWc=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jxJQ35kZXz1T4J9;
	Sat, 26 Dec 2026 18:15:23 +0800 (CST)
Received: from dggpemr100016.china.huawei.com (unknown [7.185.36.40])
	by mail.maildlp.com (Postfix) with ESMTPS id 0D15740537;
	Sat, 26 Dec 2026 18:16:58 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr100016.china.huawei.com (7.185.36.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 26 Dec 2026 18:16:57 +0800
Received: from DESKTOP-62GVMTR.china.huawei.com (10.174.174.76) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 26 Dec 2026 18:16:55 +0800
From: Fan Gong <gongfan1@huawei.com>
To: Fan Gong <gongfan1@huawei.com>, Wu Di <wudi234@huawei.com>, Teng Peisen
	<tengpeisen@huawei.com>, Mingfa Kang <kangmingfa1@huawei.com>,
	<netdev@vger.kernel.org>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Andrew Lunn
	<andrew+netdev@lunn.ch>, Ioana Ciornei <ioana.ciornei@nxp.com>, "Maxime
 Chevallier" <maxime.chevallier@bootlin.com>, Mohsin Bashir
	<mohsin.bashr@gmail.com>, Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>, Larysa Zaremba
	<larysa.zaremba@intel.com>, Vadim Fedorenko <vadim.fedorenko@linux.dev>
CC: <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>, Zhou Shuai
	<zhoushuai28@huawei.com>, Wu Like <wulike1@huawei.com>
Subject: [PATCH net-next v02 3/3] hinic3: Fix txrxqs allocation failure message
Date: Sat, 26 Dec 2026 18:15:20 +0800
Message-ID: <4b45adb342bf8a4a06c25e8f39bca5dfb44d296b.1798280541.git.gongfan1@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <cover.1798280541.git.gongfan1@huawei.com>
References: <cover.1798280541.git.gongfan1@huawei.com>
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
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemq100015.china.huawei.com (7.152.185.230)

hinic3_alloc_txrxqs() allocates the Tx/Rx queue structures, not the
queue pair contexts.  The error message was copied from
hinic3_alloc_qps() and reports the wrong resource when the allocation
fails, so correct it to mention txrxqs.

Co-developed-by: Wu Di <wudi234@huawei.com>
Signed-off-by: Wu Di <wudi234@huawei.com>
Co-developed-by: Teng Peisen <tengpeisen@huawei.com>
Signed-off-by: Teng Peisen <tengpeisen@huawei.com>
Co-developed-by: Mingfa Kang <kangmingfa1@huawei.com>
Signed-off-by: Mingfa Kang <kangmingfa1@huawei.com>
Signed-off-by: Fan Gong <gongfan1@huawei.com>
---
 drivers/net/ethernet/huawei/hinic3/hinic3_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_main.c b/drivers/net/ethernet/huawei/hinic3/hinic3_main.c
index a288957a9412..74de62d78e86 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_main.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_main.c
@@ -275,7 +275,7 @@ static int hinic3_sw_init(struct net_device *netdev)
 
 	err = hinic3_alloc_txrxqs(netdev);
 	if (err) {
-		dev_err(hwdev->dev, "Failed to alloc qps\n");
+		dev_err(hwdev->dev, "Failed to alloc txrxqs\n");
 		goto err_del_mac;
 	}
 
-- 
2.43.0

