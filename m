Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755760;
	b=aeKbfpnqw+6E29jKgTT0o0FQL8SqmBbCsS1i28tpjRefMa1FTIfJSMEJgp5I+8foO0I1
	 W7ZxmToCTbVLxe3ZghdrKpJhJ+drqTvFcCbPrA2K7aZ5LNT8jFUVoDOswOFXkhuEU5/hl
	 oJNFw3Gz7y5VEPbDo8UXAQWi29pM0RuPF5lxFUQ7eeA5NyE5dLS/oKoK67Si7+t1+5xfX
	 DtqzqRcyPMngwHo+s5vnvd/pP42eOWWnLQy7N1tQfeCDP8356AzsrknT3b2/BUj8U4rwD
	 UUQrEXwW77dFwFJBVL6I/v48QJjy9D79l67MXopvXjD30Nd8eG1Rwd+4aQZTve7tAJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yxY706yEwxe/Bz+ooN1yGQ1i/O40waBwAJ+IDYfAwFM=;
	b=wNEg4Xyw4/WFbqg1Dw9k2Qa4d+te2arAy+1Zxjb3WBWmQzpUJJRiRzQ07guONrTUlYgR
	 KftpK09eSSQ5+9H05Bn61kwodd7ovrcnWKWt6pla1QUJOV0UDgojhry13IfSF7DY1GvoS
	 v61UKYCXZF7wldA5c+PO3fikqQv3SmWu89C9J1AqlC1pJRU+Udxp5sMwuu++k86ndB2wB
	 iQ8cUzxvX+P7N/QOjPrv+BwozUWhgM0rpuzMvOpN3p7gg4L67JPrFT8zwAmZMir9/7XeN
	 2CrPoXI4FIsiFuf3w8hdKIU/MCN5D/l3aSA3IFpEDXlEaTXj1lHS+mXaFoHkXG4kgQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dCTydqtD;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04759606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04759606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dCTydqtD
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b439e37813so71590a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755759; x=1797360559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yxY706yEwxe/Bz+ooN1yGQ1i/O40waBwAJ+IDYfAwFM=;
        b=dCTydqtD45fZwhRKw3LPh1ntrZTwDCWa+mOMvarj0oLpZDbi9ybY3w4ZBWvEQUmJId
         rDeNc7NwPazcS+QSBNFViV/dHTS5M7OCCKMZOshHbyrNnOoYLXIOCGxiVJYnJyrfwJA3
         Lcf5XzolzutUwf8S2Eq4GfxVP88usgdc1ROrbxUKmK9rUKlIdA0FTVmLTnR60r+NVgZx
         vQovCBga1gONSzKmIlvh9Jq6etQZqI/epuXl+w5H/iyjkFi2mAszF7GTheKZCZTpAnDp
         ajHzv4NqY9k0YGy/xumMRfZnrYNloEs4oyHMPdsAabwl7K3vMXATqrRnz+9vBU9RRWgB
         5NKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755759; x=1797360559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yxY706yEwxe/Bz+ooN1yGQ1i/O40waBwAJ+IDYfAwFM=;
        b=tntlz4SNXsTX8lAvwF9NG01dzPkYG3yJfq8trJtFaTjGxjpLvsXTB9gfiWvWiOFeIr
         0V+hoDPxK6vv5w/fKEhMIqGQwCOVTOiegaw7Fv0/5xKlRXJY8vd4GIRrMZodJnfuXy+a
         7O0HVEQS4ZeAnnj/8MP+yJWsJ1v+ychJMnqRvLnWgSS6Lekgql8OkqzjGLMkzAIcU9E+
         64jgt0keBiMYhZF4I3qgRBiykJkxpCHEW6VeTLEel+JUYryOqhOvfB1BowjcQqWFUcdk
         h4XGibMha3i+oyabNG47B0Y2XqOmSVo2njA8yPYshi1YtU02c+F5L/2Zwh9q7LVCtaS5
         MkGw==
X-Forwarded-Encrypted: i=1; AL+hErEEKBDuMDRQFaTtcKRW2Q+dEkacUn6BNtKgGROyJgUJEoiSdgcPEsBAwB53eLslYc/pzeDydLUtXXTjPnc=@vger.kernel.org
X-Gm-Message-State: AB4q+uExdsPP0Ahdtad526dni3GusMhZ5AqkYAFLcHLDp976igW0q9oi
	bVytiz6ozq2kBU9tY30lkTBX+5IICVfOBvndFf84r+aRjp7SI4vEctE=
X-Gm-Gg: AZFdTZeNSTzb3GMhqG3mNwyhhpcT4p9kBn2FOCR0pEzYXqnkY3DOunRzrHkeqFwWGXl
	t7JU4/J/ODMC91qxUIf6vSfXZDOr7WlX8p9OFt3CUUmG2TZhOPtYwC2mRrZJ0/2N+be97wo1W9k
	p88GLhWl6BpER3Ye+1olErvfJgfAaaag3J5/IyJx2W67MfFK37owJsWiVdKB6U4hbm88N2WGs8s
	E/fUenbLW1dvFG2RL00t4XAI1rjFbIZy5boK67sBx+IKPsYUUvkpJu8bUw96/haemAMHG2eBe6k
	uj1hu1RaBOgA+nUSKjwwEtfw3Ky2oTTcDPONmO8xid3C3Uj29IYk7pbMol8a43AxjLn0wH0oYkC
	M0kMs68tDm3czOKt7dthdguOnIn8Xfs2xs1cNYD4Enbbe1TpKp0CqxArLiUp421fJ2PzvyxqIDu
	UtchL2yjm6hFM/6zPd5Xgd9KMB8ZhZW8ZHLUgt4qSzA2s0rFHIO2aMQkZPTrzp8Oi4w7ACrV4BK
	3uSAAUPoPFMVywSt5urI0M9xJiFhHvOl9MQ+rPL9SEbKxg7IR6mnCI4E+CwvMie3YvSYJZ8LR2t
	rSEs8eMnIkiksCPRnHtiq0KPhh1tSb/RLUsU90F6Zp4/zXTJ/7Ki+WdD+/jfT1qVY+Om
X-Received: by 2002:a17:90b:3809:b0:3ac:a11a:7c7f with SMTP id 98e67ed59e1d1-3b86f6b969amr409122a91.23.1796755759241;
        Tue, 08 Dec 2026 10:49:19 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b86fc96b20sm414465a91.0.2026.12.08.10.49.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 10:49:18 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Madalin Bucur <madalin.bucur@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Sean Anderson <sean.anderson@linux.dev>,
	Aleksandr Mishin <amishin@t-argos.ru>,
	Russell King <linux@armlinux.org.uk>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 2/2] fsl/fman: Free the MAC in mac_remove()
Date: Wed,  9 Dec 2026 02:49:09 +0800
Message-ID: <20261208-fman-mac-free-v2-2-a547990b9607@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261208-fman-mac-free-v2-0-a547990b9607@gmail.com>
References: <20261208-fman-mac-free-v2-0-a547990b9607@gmail.com>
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

mac_remove() unregisters the Ethernet platform device and drops the
device references, but it never frees the MAC that init() set up in
mac_probe(). After the MAC device is unbound, for example through
sysfs, devres unmaps the MAC registers and frees mac_dev while the MAC
interrupt handlers stay registered in the FMan interrupt table. As on
the probe error path fixed by the previous patch, a MAC exception after
that makes the stale handler access the unmapped registers and use the
freed mac_dev, which is a use-after-free. The fman_mac, the lynx PCS
instances of an mEMAC and the TBI mdio_device reference of a dTSEC are
leaked as well.

Call the free op after the Ethernet platform device that uses the MAC
has been unregistered, and drop the references to the FMan and FMan
port devices last, so that removal undoes mac_probe() in reverse order.

The MAC has never been freed on removal. The driver had no remove
callback until commit b7cbc6740bd6 ("net: fman: Unregister ethernet
device on removal"), which added one that only unregisters the Ethernet
device.

Fixes: 3933961682a3 ("fsl/fman: Add FMan MAC driver")
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
 drivers/net/ethernet/freescale/fman/mac.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fman/mac.c b/drivers/net/ethernet/freescale/fman/mac.c
index 6421e1bb554f..1d3d30ab2858 100644
--- a/drivers/net/ethernet/freescale/fman/mac.c
+++ b/drivers/net/ethernet/freescale/fman/mac.c
@@ -330,11 +330,12 @@ static void mac_remove(struct platform_device *pdev)
 	struct mac_device *mac_dev = platform_get_drvdata(pdev);
 	int		   i;
 
+	platform_device_unregister(mac_dev->priv->eth_dev);
+	mac_dev->free(mac_dev->fman_mac);
+
 	for (i = 0; i < PORT_NUM; i++)
 		put_device(mac_dev->fman_port_devs[i]);
 	put_device(mac_dev->fman_dev);
-
-	platform_device_unregister(mac_dev->priv->eth_dev);
 }
 
 static struct platform_driver mac_driver = {
-- 
2.50.1 (Apple Git-155)

