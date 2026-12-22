Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938756;
	b=T6OeXJEXLKFZjE39y9QSyj/ZltJQVotMG63FuSJr4xsCZyNP2M3r0NCVxOcVFOdv7HI8
	 YtqYeuFkMvc5joHnlmxslRq2V/4L5lPrE2nZc8geCDA33n8fbzyd+0ZvukOxPUGILtsRJ
	 A/H01rFv0eBcZlF2Kbt/xxglOKO399/wQ4RFOKEn1gUBeSkprmaxiHtw1GxY+i7E0xRk5
	 qbDhWaYsmpyFTS+ynlHfKGY+aBehNO4lTmtYaFH7guoqlCo0trkqUbL4T4I8BoY24TTjo
	 ZyrDyXvuirGlCnEH9vSQUiis7D4O6DsjQ/heH64Y2JUSOsOSkiEsqVs2ibqLaKxRhFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bce0Qru/Zx+0U/8OF1R+0mMTD4Hu7go9HK+KjHSG5uQ=;
	b=L8wJLsAZEP/vs3iRBDzQhquXMvJ+p+HQLKe7KhtH2HTK5as8oQ9rjtpG65acj/zhBGzt
	 8YSgWyHuSWxg8paiPH/RUlX1TMKC3gDIQo4AGGPBqWnRqDGSGvwkhG4jYK5V65WOw0qyL
	 WaA/uP9MAvdUvGXUdFbk2vHkK5L6+9Hie7iM93Y4NI6sauwNtoYG6MUkRsGZuief7n6oa
	 vNbU1Dngwth4wGejoXP135V7laq3e6Hez+nTddKLV8I4IXmOjdv933iok2Bq6U0eRnmgo
	 4EETFlZhaQ36JFwy2Lv74Y4EjxRQ9LBboRrkHm6LLzWKjr5ZNyAB2kyvBIse6aSAfKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FvSLZdcU;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE570606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE570606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FvSLZdcU
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so440606b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938755; x=1798543555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bce0Qru/Zx+0U/8OF1R+0mMTD4Hu7go9HK+KjHSG5uQ=;
        b=FvSLZdcUV30salyUgDwIwNuuAIdRTYhP2rI5NvHgKJDtOz3AUEor7enOzDTdA/63Ot
         4hlI1QHFkn775d1xZbc+NQIqeLVvJL8gW+qJUQOV6+VV8NrpL4Y90eKASuARTDiZ5Wrm
         QOgbIem9MjVYnsyjHgb0jdUbRcsGBZFVi3b4GwXXMicuM/P96X0+XBF+Y6C0eIPh3D3u
         YDuCxHZjhrlZCNZjjxWvxf8JrQdD2E7vD7coXbvt2RNmUX5NAM7npTJvMcgp4kFDO4MI
         kfTv/UY5TMLIOF7+B6JCJIqjNazvcd4W41eSeuY9p20wDGZYO3xVpVhISDF5loM8blf4
         EPag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938755; x=1798543555;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bce0Qru/Zx+0U/8OF1R+0mMTD4Hu7go9HK+KjHSG5uQ=;
        b=xmfaJw2UHPNls7DDCq1hjKKzdpsOP41oCXdjPL/Z8M/msjgWVBHnHHmTL3Vu6UI7iT
         CrQbj+JJ4dro9PGFlBeOervPhmDojbfiFuLIoOFKVFM7AKIi/gC5/0rOBlDjsR9OVkYv
         42LOt3NFyjkAp4k/SZuRvvfHV3Lg9ML9iSTcAgZQwSJAKNW+mA42xfKKluyaJsBi1KfF
         yKCXewxZqPokNyZFc/RbehqvSckwDHTz4k6fC8njMmFZRiWCsx5co9mtp1cAqz9pfW2z
         ML8VKIkbE+BBMmfhxLSvscuQhEzY5+aU6Nw314bZ83X5PBHLzO6pwlEyQCtwDubiL8P3
         8ljQ==
X-Forwarded-Encrypted: i=1; AL+hErEcBajWfton/N6CQvTsOvwRnhnctHynu0tVmMesHoQtf9YB1U+g6qiMzQdjDulaVH9idNqW2TR156xRUmg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBBSkSuoPYXpHD9thhmxYamq0NNJcyc4Cu2j1TfC6iWYlFI+Dv
	TxIRxNj9yc9i0vs6K5LbsheGNcfq8wpaZ9NuoHT7E6KAx9uwz/BWuZk=
X-Gm-Gg: AZFdTZf6dqrnSXQsi4OSsPm5lCG6uQi+7t8RPtj0jMEyJyeQXzd89b5Hmxl8dfAmx6s
	DxGgKQvYtS/nxZ/laxUZaxdWqm5k/tRWsGqu7DuelWOoyXF9Q2Ptn7HirapGkQc5C378zHCeh1h
	fVnEpwdPSCVe2BLp+pfGea7z41R7+2dP0cUbJYnndcyHUJYUr24a/vAJCxEUi4wG+s17F9bBAB/
	lD3fI1MSGX49l2031ZtXJSO2tgtcSc4Iiea8mWURE/ycvyQ+pn9dcQkXZXAhmAxXmUhhKTqKadG
	nVz/ZdWGE1Q6J3dnRRC5lvu2IpQRZRKINaJyDG2oVDoHGk/pAXjI7ub9Bdfn9Ho4EQtf2PFZvhi
	HTyuLwhxT8RiT8pI9FpH45mIySAA8pQtVr9w75jpiyBjcCuP9aE9cgNrmcH+iUOD/qPbON9lbEc
	/UA9g67mstQ5e4ho7G6P23Gyrqp8l8dhx8NdV9o/bhY7shaoawebi0pPWGUyxPLWxJZCxoHcTQV
	xHgpW3gpyqeSca3HPJnD1LqckNz9lApOtPFlZS8vqFd+ICLceiFF4kxabkMrzRDPXfLPKRZZo42
	eThqdCqQcdBQi/2jJh/d8s6XcyF497+rI8oKPb8x3Thz+1kSSbWtvCvJAqlu2OTWRkFVD8D1dfq
	MWvI5i85NEGqqmnUOOd3ElKIcKpKOTczyAq0=
X-Received: by 2002:a17:90b:48c1:b0:3bb:7f37:afe4 with SMTP id 98e67ed59e1d1-3bbbb9d8712mr1449920a91.57.1797938755161;
        Tue, 22 Dec 2026 03:25:55 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:2dc7:b03b:1671:e534])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm770384a91.11.2026.12.22.03.25.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:25:54 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Liu Haijun <haijun.liu@mediatek.com>,
	Ricardo Martinez <ricardo.martinez@linux.intel.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: wwan: t7xx: reject a link id that is already in use
Date: Tue, 22 Dec 2026 19:25:48 +0800
Message-ID: <rc-900-20261212-vc-506-5d9325cacaae@gmail.com>
X-Mailer: git-send-email 2.50.1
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

t7xx_ccmni_wwan_newlink() stores the new link in ctlb->ccmni_inst[if_id]
without checking whether another link already owns that slot, and
neither the WWAN core nor rtnetlink rejects a duplicate
IFLA_WWAN_LINK_ID. After a user with CAP_NET_ADMIN adds a link with the
id of an existing one, t7xx_ccmni_wwan_dellink() for the older link hits
its WARN_ON() and returns without unregister_netdevice(), on "ip link
del" and in wwan_unregister_ops() at removal alike. That netdev is never
unregistered, and after PCI remove or unbind its open, stop and xmit
callbacks dereference ctlb, which devres has freed.

Return -EBUSY when the slot is in use and fill the slot only after
register_netdevice() has succeeded, as iosm does. Today a failed
registration leaves the slot pointing into the netdev that rtnetlink
frees right away, where the RX path (and, for ids 0 and 1, the modem
state callbacks) can still reach it, and the new check would then
report that id as busy for good. t7xx_ccmni_wwan_dellink() already
clears the slot, so a deleted id can be reused.

Fixes: 05d19bf500f8 ("net: wwan: t7xx: Add WWAN network interface")
Cc: stable@vger.kernel.org # needs commit 905fe0845bb2 ("net: wwan: t7xx: Fix napi rx poll issue")
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_WWAN=m, CONFIG_MTK_T7XX=m (object only, no new warnings).
Not runtime-tested.
The path needs CAP_NET_ADMIN to add a wwan link whose id is already in use (e.g. linkid 0 while the default link exists); the use-after-free then needs root PCI remove/unbind, rmmod or physical removal of the modem.
Found by our LLM-integrated static analysis tool under development.

 drivers/net/wwan/t7xx/t7xx_netdev.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wwan/t7xx/t7xx_netdev.c b/drivers/net/wwan/t7xx/t7xx_netdev.c
index ddafc11..3da0171 100644
--- a/drivers/net/wwan/t7xx/t7xx_netdev.c
+++ b/drivers/net/wwan/t7xx/t7xx_netdev.c
@@ -297,17 +297,20 @@ static int t7xx_ccmni_wwan_newlink(void *ctxt, struct net_device *dev, u32 if_id
 	if (if_id >= ARRAY_SIZE(ctlb->ccmni_inst))
 		return -EINVAL;
 
+	if (ctlb->ccmni_inst[if_id])
+		return -EBUSY;
+
 	ccmni = wwan_netdev_drvpriv(dev);
 	ccmni->index = if_id;
 	ccmni->ctlb = ctlb;
 	ccmni->dev = dev;
 	atomic_set(&ccmni->usage, 0);
-	WRITE_ONCE(ctlb->ccmni_inst[if_id], ccmni);
 
 	ret = register_netdevice(dev);
 	if (ret)
 		return ret;
 
+	WRITE_ONCE(ctlb->ccmni_inst[if_id], ccmni);
 	netif_device_attach(dev);
 	return 0;
 }

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
