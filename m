Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750567;
	b=gy5U9ZneZUGmGFlYHSVc1Br+GrBd6Me2sMsElYxZFbX4VEadL2rZz06n7QlHaYhBHccg
	 WgPPwQqTIKM0e3+AGrBopdAC/dthvkkhFy1eLNK9y4di4cV4s/lWEJOwo7ChSTDKr9crM
	 RqV82/Vg1kzQS5E/aNZUJFhWbcQujSq6e3iRMQ97dwycMjiyK0Ggx5DNlyq72agYk0QEX
	 mhzzbdtbM9xKO7scWqOm2GUCW3J6MGD1Bveuzh2iIcrsvNgiIcYh4lJzimMM9V3FlwfJ0
	 YMGufm8t/7MbGpWOLShws2CNOrFRrn5gz38DyVElKG3PFV8YX9wsxE8pXRuvu/Bosng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/QCcofKYWur/DR+CCz4poXcGEM2KS7ZTHgHhTGO8W0Q=;
	b=lgmUrrBfFd6yxeEaHRYwG1oQb8FwoBDexAWHFgU8qFWoAeHkFhlfC6Cl3KJi1KFrxzj6
	 fS2yoQZAEqZwwtz1iFrrJEth9YhLlbzAjcfccbrImsfmUHLN8npwmqQLBkFOMl0E6INI2
	 bydwb3XzhWsGIrQ6n3WmH1FdIERpXBjPRiECo2UJuPB0TVqxpuJYkLeKyRC4s9YKNStwM
	 FHtAXieKR0MIEtWD+kmRW8pMisDgd6sIhT/87pacm4o7l0rM8/E5pERdbjmy6UIRDf6zj
	 y2Xu3kMFMd8HYs75iyeRZgR9pJEQImdMGXI19AwqaCdPo7wLu4fDxwXZBhXvFyEVPfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ut383T/c";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBEFD606A6B1
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBEFD606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ut383T/c
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38acbc73b74so8034740eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750566; x=1799355366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/QCcofKYWur/DR+CCz4poXcGEM2KS7ZTHgHhTGO8W0Q=;
        b=ut383T/chPzInNkxwh0RD5IrhoROPkdytQ1XzoeeA7adiZ3Ud7eSABqFSXnG02PWOg
         VZ0VW5NrDe+xN8PRjWgBlYY9FYs7m3eeM5zuZS7XizStty9LmauA1LtaQyXLe8vhBErz
         RAgSHMdQnyAwc1fq5zsRUJybK3xQBQ8hJUOOlKYiqA0tUKrv63IKIfyDyHox04lTY4YK
         cqELRJmo4zMrseNBV1CeA620u78l87S1hmAhoTR/uTpv0CryGe2/8gnvlNI6fKFqrtjR
         5QR8Rq05u1Sz+4UTNau0rdZ19okh7qX56Pq6iJ/vxfO4fvOwrwx0BqMLqomKqPh3F25C
         YO3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750566; x=1799355366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/QCcofKYWur/DR+CCz4poXcGEM2KS7ZTHgHhTGO8W0Q=;
        b=QLRcUyEgutBwjvdv7JyATpQtqS3RuZrau4lSwLSzznG1islNdEvnHe7J58EpJ2RH7T
         Sm9WMn43Ern8UXEti2N/fPdcJWLAUMZfiXb0k/fwXArmMpp3XjNMIgdTIMRQh5g6fxPl
         +eCi9nDzkYcCW2SKz1edmGhUSQ5yyIaGoGoNffZ0zQ4L3dsCxWAEZXxpVFv9JwFYLPDN
         HRx13z5xV2eKMkpLebsbZygjUP1iFsi/nrrcgfMbOxT4/5tBOcbtZz0ZUT1NVokHfm0q
         VPQ8tnSdk6QWF1N5uDDX9REVB5fcJ3PBBM/7qTQZ9lbn7Uw26GjSPi2Q5Z4haaoafVHu
         oLtw==
X-Forwarded-Encrypted: i=1; AL+hErEcTpyh4wiuudPqVOAzgy+ttkZNUZ3udW8mhnbP0beHgSdxsX4Y6x8dYrlQsF+S4xLo4NTE2LtPps6MPf0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF75OyVZvESBO1ZvT6CbDbXrbbkIt584OdBcpbgSuvfOceSVS7S
	EsaB6kmgqGGfMQkU+pkdOBsp+83tIy23CU0K1DbLgNZJaX7NdEWwYhBf
X-Gm-Gg: AZFdTZcVr1ithcuRVplwbejndathVqCu5I1v/jiTZ200jRt/4n6P92Uz+hgF4Wow6tj
	TFD2PBqrRAl5Z2JpYw2JOpV/LY3CcfuaVLXgYGLiusXAe6OBbNYYn4a1JEc7a6wJT8M9QXMDplL
	PSgvv3S0CKd3/MCh4tK8dEw9Gk3yKzWjX/e6MPZjBcyX74Wb+ORZDbA2QKQS6bDn5AKzf81J6+W
	lxMyg5U8JEQPBQVr+swt45PqqB8vIBDaSn9hu5chqs1ci+Z8s+cLueKl4EnNOfY2SBtnCrOuTJM
	g047kWZwCfK+ob+jWX/JdGxytmCBJmMZ33Tj0HcXaYLYd2Jk8muHeJD8AnwhY1xvJcC7+EAwb3I
	Y9BjyAkBSXYZQOlE/PDXbyWvSshIC87JK44zwzbpM93phbVMrDzkVCeGkGXwWyYqGIjNE04pUYf
	FRlc84glLzA5FrzDyA+NVdVw3sjRusKKVXS+L5tVitQkmehey7vMxcM7lq/V5qvR4MTZLv8BEnv
	EW2K4AdIfnDHTsC2bOFJC+xl17fQr+GYSqjH3fVW9TMvWSVvdNNRWCgpelNjbGFQ4Aa2w5Y4Jm0
	TKYxw46cYYe7ewxbB7/VOcXcA5C75w==
X-Received: by 2002:a05:7300:f409:b0:38b:7ca7:3a33 with SMTP id 5a478bee46e88-38b7ca7480emr32987529eec.14.1798750565847;
        Thu, 31 Dec 2026 12:56:05 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.56.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:56:01 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Simon Horman <horms@kernel.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 12/15] net: phy: preserve the link state on a failed status read
Date: Thu, 31 Dec 2026 12:55:16 -0800
Message-ID: <20261231205519.1376908-13-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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

A PHY driver can update phydev->link before it has finished reading
the link parameters. For example, genphy_update_link() can clear it
before genphy_read_status_fixed() fails to read BMCR. The state
machine then enters PHY_ERROR without reporting the link change.

Both PHY_ERROR and PHY_HALTED test phydev->link to decide whether
to notify the MAC before suspending the PHY. If a failed read has
already cleared the bit, the carrier stays up and a MAC such as the
Au1000 can lose its MII clocks with RX and TX still enabled.

Save the link bit across phy_read_status() and restore it on error.
This lets the existing error or stop path report the transition
once, even when phy_stop() runs before the error worker. It also
avoids a spurious down event after a failed read on a down link.

Sashiko AI review identified this sequence. A host test with simulated
MDIO timeouts on MII_LPA and MII_BMCR reproduced the missing callback
and verified the fix. OpenAI Codex assisted with the change and test.

Fixes: 74a992b3598a ("net: phy: add phy_check_link_status")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 drivers/net/phy/phy.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
index ae5cb367badd..86e778548b76 100644
--- a/drivers/net/phy/phy.c
+++ b/drivers/net/phy/phy.c
@@ -1005,6 +1005,7 @@ EXPORT_SYMBOL(phy_config_aneg);
  */
 static int phy_check_link_status(struct phy_device *phydev)
 {
+	bool old_link = phydev->link;
 	int err;
 
 	lockdep_assert_held(&phydev->lock);
@@ -1016,8 +1017,13 @@ static int phy_check_link_status(struct phy_device *phydev)
 		return 0;
 
 	err = phy_read_status(phydev);
-	if (err)
+	if (err) {
+		/* A partial read must not hide a pending link-down event
+		 * from PHY_ERROR or PHY_HALTED.
+		 */
+		phydev->link = old_link;
 		return err;
+	}
 
 	if (phydev->link && phydev->state != PHY_RUNNING) {
 		phy_check_downshift(phydev);
-- 
2.53.0

