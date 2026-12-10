Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866948;
	b=Tq+dRC0ziECtOYWaj0vDAd3ePxXv8PfNtRsoGBhG156Bbm1Ps5bPaq6tXDqLKEh1Qjnt
	 hajmb7b22stSFGFS+DKQ5EsJ0MbqbSjyrwH47UNVrmh5AAil51KOWqXC4TVquHrmCRLAN
	 RVOiotrg+hp1XwmkTI0YpHYQ31AnAjudNHzbEXPrWLiCYYbGTp1E5MCCq3jXlcMVLYZsP
	 8/T6sDAa1P8ukYSm3lswKo5yHOn5PBjwb0te1fpnaoRwHgq/e417C4GCucZs2jZ24y1DB
	 aV6Z8o4rPvo/D+nFiPR6ia1e0H2zrg978OInOafxKvXV0U9FPzQvlD/cnZK19FzseOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866948;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=721IjVXdVPKHCezFqOhhLQxulGWJ97eA7p8NxsedLUs=;
	b=3hFJizrLQx8m9jxnBFH4X43c8OJOjvPUfOPqM5DuB+jEpaM4G66CMwYVtzKsSGzMtmCn
	 asK6SZP2spx4Y6y75iut7QnXvVj+zfDKdfr8tIl3K1az8eITwvdS4J596D9Wraujdrrv9
	 iCIGPx91OLVxGd7tpITDdx3cIy6RzlXmi1BUsD32zZn2nfWxz65dgNd9Py69cyu4fovtD
	 v55NPhR7lg1aQ4lo/mXhjH060eJpTV8AJ9KXNatGoz81Hse7qcXFQyj2eJWINlLqak0W2
	 iQzSHeuFRy/qAACZQuWfZVJakLsFle0sQz303uMijivfDmHQRl41iv2LUr+jEWTUvcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=OH3d1sU3;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C580606A327;
	Thu, 10 Dec 2026 01:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C580606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=OH3d1sU3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=OH3d1sU3G4r6Fei4RXwVkVB4NwTgflMMb+CzlRqBiSUZmGdOUiPhfj43Io/aV9UfhFyXjQOjsSUA6
	 kpBaafPizy93EzUJgXixPhK2thv19sR2dNjPyj8VRax+VFwD9BiDpNuGZ1dAohJT5ARUQJF82at0RJ
	 uGKi4a1flmz6Ja8g=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b1a0380872-75ad9;
	Thu, 10 Dec 2026 09:42:26 +0800 (CST)
X-RM-TRANSID:2ee46b1a0380872-75ad9
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[10.55.1.70])
	by rmsmtp-syy-appsvr08-12008 (RichMail) with SMTP id 2ee86b1a037d10a-6e5d7;
	Thu, 10 Dec 2026 09:42:25 +0800 (CST)
X-RM-TRANSID:2ee86b1a037d10a-6e5d7
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 2/4] cxgb4: use scnprintf() for fw_version
Date: Thu, 10 Dec 2026 09:42:18 +0800
Message-ID: <20261210014221.546-3-chenaibing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261210014221.546-1-chenaibing@cmss.chinamobile.com>
References: <20261210014221.546-1-chenaibing@cmss.chinamobile.com>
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

get_drvinfo() formats the firmware and TP revisions into
info->fw_version, a fixed ETHTOOL_FWVERS_LEN (32) byte field of the
ethtool_drvinfo UAPI structure:

  snprintf(info->fw_version, sizeof(info->fw_version),
           "%u.%u.%u.%u, TP %u.%u.%u.%u", ...);

The eight values are u8, so the format can produce up to 35 bytes.  The
snprintf() call is bounded, but gcc reports it in a W=1 build and
CONFIG_WERROR turns that into a build failure:

  cxgb4_ethtool.c:209:52: error: '%u' directive output may be truncated
    writing between 1 and 3 bytes into a region of size between 0 and 14
    [-Werror=format-truncation=]

Use scnprintf(), which is not a compiler builtin, so the warning goes
away and the call site states that a short string is acceptable.  The
field is part of the ethtool_drvinfo UAPI and cannot grow, so a long
version string is still cut, just as it is today.

Reported-by: kernel test robot <lkp@intel.com>
Link: https://lore.kernel.org/oe-kbuild-all/202604141419.a4vuNBN7-lkp@intel.com/
Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
---
 .../ethernet/chelsio/cxgb4/cxgb4_ethtool.c    | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
index 0092bc16f..7b892bf18 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
@@ -205,24 +205,24 @@ static void get_drvinfo(struct net_device *dev, struct ethtool_drvinfo *info)
 	info->regdump_len = get_regs_len(dev);
 
 	if (adapter->params.fw_vers)
-		snprintf(info->fw_version, sizeof(info->fw_version),
-			 "%u.%u.%u.%u, TP %u.%u.%u.%u",
-			 FW_HDR_FW_VER_MAJOR_G(adapter->params.fw_vers),
-			 FW_HDR_FW_VER_MINOR_G(adapter->params.fw_vers),
-			 FW_HDR_FW_VER_MICRO_G(adapter->params.fw_vers),
-			 FW_HDR_FW_VER_BUILD_G(adapter->params.fw_vers),
-			 FW_HDR_FW_VER_MAJOR_G(adapter->params.tp_vers),
-			 FW_HDR_FW_VER_MINOR_G(adapter->params.tp_vers),
-			 FW_HDR_FW_VER_MICRO_G(adapter->params.tp_vers),
-			 FW_HDR_FW_VER_BUILD_G(adapter->params.tp_vers));
+		scnprintf(info->fw_version, sizeof(info->fw_version),
+			  "%u.%u.%u.%u, TP %u.%u.%u.%u",
+			  FW_HDR_FW_VER_MAJOR_G(adapter->params.fw_vers),
+			  FW_HDR_FW_VER_MINOR_G(adapter->params.fw_vers),
+			  FW_HDR_FW_VER_MICRO_G(adapter->params.fw_vers),
+			  FW_HDR_FW_VER_BUILD_G(adapter->params.fw_vers),
+			  FW_HDR_FW_VER_MAJOR_G(adapter->params.tp_vers),
+			  FW_HDR_FW_VER_MINOR_G(adapter->params.tp_vers),
+			  FW_HDR_FW_VER_MICRO_G(adapter->params.tp_vers),
+			  FW_HDR_FW_VER_BUILD_G(adapter->params.tp_vers));
 
 	if (!t4_get_exprom_version(adapter, &exprom_vers))
 		snprintf(info->erom_version, sizeof(info->erom_version),
 			 "%u.%u.%u.%u",
-			 FW_HDR_FW_VER_MAJOR_G(exprom_vers),
-			 FW_HDR_FW_VER_MINOR_G(exprom_vers),
-			 FW_HDR_FW_VER_MICRO_G(exprom_vers),
-			 FW_HDR_FW_VER_BUILD_G(exprom_vers));
+			  FW_HDR_FW_VER_MAJOR_G(exprom_vers),
+			  FW_HDR_FW_VER_MINOR_G(exprom_vers),
+			  FW_HDR_FW_VER_MICRO_G(exprom_vers),
+			  FW_HDR_FW_VER_BUILD_G(exprom_vers));
 	info->n_priv_flags = ARRAY_SIZE(cxgb4_priv_flags_strings);
 }
 


