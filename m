Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251809;
	b=ZsDYZ9rupL8tZfnSMSbvbrzWBjyDD70hsGzCem2oeaxUM/pMd9f4gQ0xd+PM8uIRwRMm
	 G3Sl/v3idjC+mOn177yiKSEIVuxrn3kIbQrejK1erP89dh9XOk6s9fa2w8Xri/Cf3omb5
	 YjQ3mFRqIDI320pRVkGvoBI/mOS/babAFbtBIly2oiYOejNTylGObW1R3PV4HQ6Qt/qEN
	 uaCyeB8lNKpBDlgxE++s+6lbTc48HCujDChDpiN7QEuUuOQ9IlhfN5/1kBZBbZPuuwCoT
	 GHTCv74IDyQZG1taLOSJeywZ540BIiSxbzXuA85SXbMjBFhY7xYUAxo9RoR74S7Rp8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
	b=PUmL6nZLKuuSirEJ6EDMefisTg6OMwoTywOi2POIcDwj1BleOBuZMN/5ewTMofrlv4aZ
	 oVe7wroCSGY7MUnclb2pwD8nW/jBDiqIrgWR8/7UVNlni7Yz+qxCx00qPgM9M35gkFZNg
	 vwn4wGvA20x5y2LZo6omPsweYCjJjB8l4d2qWLDQE6bz2jK6J1AnrPM4emKlimVuHqXxB
	 GjPMm4pjvwq2Baf2kV5ga+gX5xju1+TWFrQttAAyrXc1zda6gY8+bPwlg4wvDByRgkjeG
	 ai98QT2PbzEkf5HWXEGEHSLFx2AJ4U89i/ThYm0b6AbU/8cA1R+zCwkQrnF4AOQouaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t76hpPXo;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BA0606A69D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64BA0606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t76hpPXo
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b563e32936so9308347c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796251808; x=1796856608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=t76hpPXoT/xSHngcYD7PZEtBbm/7FHyccgsoKjv8Lm5j6AuiDXJCRSdF78/JdVuMQx
         T6Xk7EkSO7MYLIHEb5Y6PtRHOz7HflwVuAP9sJKt97XtV2yEAnMK4hYmeJBvdmw/dbwH
         8dx/ti1yuveBwNimriYJaKSMwdZ35Ya3uuGiYteUZGnhLczKzVEUDLDRGpS49mkW8Km6
         Y23YqhTqxjn+89Q49VBjV/Jm/4UgFD+tSRB7PpCE6y5sJ4e1I0wkM8MFkVKo2RieU/HO
         4s2TloQXR9v9y4oV5RVa4YjFZQAyBnxUVHz+xoeHX1PoW3axUPH+5w4kLcGRlo8XXCth
         FeqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251808; x=1796856608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=poPfVtOZM65WhTx3oZ82KzT9IBcY5brNma/ur6H54rv/q6ygnObNUqqlfNHqkguXwQ
         ElIVHP3pQmuiAxZYu++I3bjmm5dqwieCfzUaJLlzQiNC+nHavyKF2pOGuI8Xq1uFpEXO
         UbBuDLKmb2mZ3ge2C6I6bUhQRdvF2rNePkcyd56J5sGJOnY0paLDt55PyZJ4oXJdOndY
         9gzEM7Tq3rM3V2ZNQkCxmUXUD3tTEB1/Ox8J1u+lsIr37lTQ4wsPXpQC1ENlNV1TFdMk
         BGRyVowXVbEqxz/yFEp0sHLKvjJk2+LABV3UlSF2ds83W8RG/pN9oZnI7WIcAcfOLIQn
         UV5g==
X-Forwarded-Encrypted: i=1; AL+hErHlDSq3Vr0+MOZMSOGlrvUSRuFGecCPLK90V9Sm3ChoRJ5UZgO3y3sVUmHYhNSAtMYdbc/ho8pviKgDBDc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9TZZrinMRfyv6LuYgF1POBtb8yE+XrUAhXtlFbz2UGR8CSHwkt
	dm9VDLtHVlt4MVJ+PhSQG0NBQJ5cHmK8XHr1Nb7HbqJ4bFOMzdQLlHjl
X-Gm-Gg: AZFdTZf2ejdI0s6IanKRMCryrWdYee8QyX5XCwugNRAiWM6q2SGtcmyqOwk1opeja8e
	Dp2Q6k3zFk1yqTPXnup4xNtURsj6pIBCPoLr3MtKFLdiqwD7ePbojVjpwfxOuVKVGG59lAVHUjK
	K/vtM7mzRfSmcu1rW4PpQChkYF2GsdGTWY4x3Usv8VLRCiPJLoFexWYvpUuDVudKrxGIVFoB+h0
	HKipvWryTAyF3oB7i8GFpFuI/U9lpjZX1QQ7P269ZyJzbxQa6vNoPIs0Q2feOA+BvdvikEDhuKx
	0Koe03v4ADgJggs/m8n0ZM1E04YUq7q3I7hrCTUGw38yRBhs1EFDCH2wlzNA4Uafv+o0/KGFcvD
	CtOCInWmk0kuyefa3BPh6ywwSDFUkBFYyzZYGJEcJUnLl7c5rZFDk2W1ecbKzvohTE9eelEoeMG
	45bBBakXcRLGxF7g44pq8/kft/s5OJRlRaNJEwzPZE4H7VWC/1aiX/RswFupndJ8kOuJHGOBOqh
	C/vPnfqfKTq5B9Ym0b3LsPlB3ndS+nBdrcgq4V7NbcQzRC3DhZHQR7Orl9iL2TfCemQt1UJ4m2O
	Njw4Bu3kFLQNZ3ODAGRwdjwfNL8iEB257omdWG98Cw5r2NRypw==
X-Received: by 2002:a05:7022:3c0d:b0:1b5:39fb:c684 with SMTP id a92af1059eb24-1b556936838mr33575061c88.37.1796251808360;
        Wed, 02 Dec 2026 14:50:08 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88:d294:66ff:fe95:a98e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm151770048c88.14.2026.12.02.14.50.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:50:07 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v5 02/10] net: au1000: clear all-multicast mode when restoring hash filtering
Date: Wed,  2 Dec 2026 14:49:49 -0800
Message-ID: <20261202224957.3043478-3-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202224957.3043478-1-f.fainelli@gmail.com>
References: <20261202224957.3043478-1-f.fainelli@gmail.com>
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

MAC_PASS_ALL_MULTI remains set after IFF_ALLMULTI is cleared or the
multicast list shrinks below the filter limit. Clear it when programming
the selective multicast hash so unwanted multicast traffic is filtered
again.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index cd25248f4e3a..58bc8e1b539d 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -1042,7 +1042,7 @@ static void au1000_multicast_list(struct net_device *dev)
 					(long *)mc_filter);
 		writel(mc_filter[1], &aup->mac->multi_hash_high);
 		writel(mc_filter[0], &aup->mac->multi_hash_low);
-		reg &= ~MAC_PROMISCUOUS;
+		reg &= ~(MAC_PROMISCUOUS | MAC_PASS_ALL_MULTI);
 		reg |= MAC_HASH_MODE;
 	}
 	writel(reg, &aup->mac->control);
-- 
2.53.0

