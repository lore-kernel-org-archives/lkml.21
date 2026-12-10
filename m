Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866949;
	b=Gt0v2DMy/l7UT63we4jWOPnCPRpDyb9hjz6q4G1f+w/nT0rRslwpL+hZnRuxnzE7HCAT
	 BoF+PmUg+mrN8Bb3mSq/Ugc/scdbJeiqIusODSeGdJXZe8zpr1rkjqZ4RPHppaHvFkK9j
	 CjxUz3bbsg+TfXMWZHBbRiUEQCllDxMhCII+gJx60C3QHQMR9KaNuoajZm+5EfA7DQsOP
	 9DzgOOyemZq3J9JuLCIMGXZ0S2JKR1WHD6zUI9LjoX38HXLO8c10wPSGwOis7jcQIRmnf
	 CBXrvzKoR68hdnay2yfkh6LJFkPXAR6huKhWQFvEtCj8Nav3zCtk2nBc2naKki9bYvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866949;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FwnngJlUPMka6cRY+Ao4eFxMK9BJ0RTHGqHaHKg3cp8=;
	b=YmNbUMEyAb3EUHAqqqmaGmxme2ad1Y9sDt56x74jrRB/fIP8cXqZjhhYIdCRi5+e1/uw
	 FWqBz25wzr9MoAfgUgSaVC15t7q/GGR97/fuAy4xA2Jxj+NBUvvW7M1f2nOenvZOjldH+
	 QrBoqjKLxXY8HwngvX0WMP3rW6pJIu3i3/qJhimLgchCmCXosY6bxh6UrsDLzE+QyGkYf
	 tWwfUU/wtuvKsdtqpd9aLLWjN3N6ipUJ2+c03q9QpQ5b3JXeYLzJlF1FUsfsw9+Swkuio
	 xx9dQ3U63QqPgJSwkDw0i2VnFSjO6N+H0rRrYiH2kOEfo2VaiQEOPCQGgWltmPSxI+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=QAVCsri7;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 628E2606A329;
	Thu, 10 Dec 2026 01:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 628E2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=QAVCsri7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=QAVCsri7zMU1P4nSd0h4tzuKJREFCS6uez0kIw/vGzI37kd0ngEc4noe6rW0uU9xMzlfwPglYG3pf
	 pzGd8cYdqeTlzL6fQAWnH7txrrZCLWn4pyhKQWmg6pdjYl/iKQe2MlkaTzGhizrs/7q1yEpHy6w1Ui
	 P7MRko4uvWiqVRE0=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b1a038091c-a194b;
	Thu, 10 Dec 2026 09:42:26 +0800 (CST)
X-RM-TRANSID:2ee66b1a038091c-a194b
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[10.55.1.70])
	by rmsmtp-syy-appsvr08-12008 (RichMail) with SMTP id 2ee86b1a037d10a-6e5dc;
	Thu, 10 Dec 2026 09:42:26 +0800 (CST)
X-RM-TRANSID:2ee86b1a037d10a-6e5dc
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 4/4] cxgb4vf: use scnprintf() for fw_version
Date: Thu, 10 Dec 2026 09:42:20 +0800
Message-ID: <20261210014221.546-5-chenaibing@cmss.chinamobile.com>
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
drvinfo->fw_version, a fixed ETHTOOL_FWVERS_LEN (32) byte field of the
ethtool_drvinfo UAPI structure.  The eight values are u8, so the format
can produce up to 35 bytes.  snprintf() is bounded, but gcc reports it
in a W=1 build and CONFIG_WERROR turns that into a build failure:

  cxgb4vf_main.c:1560:44: error: '%u' directive output may be truncated
    writing between 1 and 3 bytes into a region of size between 0 and 14
    [-Werror=format-truncation=]

Use scnprintf(), which is not a compiler builtin, so the warning goes
away and the call site states that a short string is acceptable.  The
field is part of the UAPI and cannot grow, so a long version string is
still cut, just as it is today.

Reported-by: kernel test robot <lkp@intel.com>
Link: https://lore.kernel.org/oe-kbuild-all/202604141419.a4vuNBN7-lkp@intel.com/
Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
---
 .../ethernet/chelsio/cxgb4vf/cxgb4vf_main.c   | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/chelsio/cxgb4vf/cxgb4vf_main.c b/drivers/net/ethernet/chelsio/cxgb4vf/cxgb4vf_main.c
index 37b53cc64..784d7c0e6 100644
--- a/drivers/net/ethernet/chelsio/cxgb4vf/cxgb4vf_main.c
+++ b/drivers/net/ethernet/chelsio/cxgb4vf/cxgb4vf_main.c
@@ -1556,16 +1556,16 @@ static void cxgb4vf_get_drvinfo(struct net_device *dev,
 	strscpy(drvinfo->driver, KBUILD_MODNAME, sizeof(drvinfo->driver));
 	strscpy(drvinfo->bus_info, pci_name(to_pci_dev(dev->dev.parent)),
 		sizeof(drvinfo->bus_info));
-	snprintf(drvinfo->fw_version, sizeof(drvinfo->fw_version),
-		 "%u.%u.%u.%u, TP %u.%u.%u.%u",
-		 FW_HDR_FW_VER_MAJOR_G(adapter->params.dev.fwrev),
-		 FW_HDR_FW_VER_MINOR_G(adapter->params.dev.fwrev),
-		 FW_HDR_FW_VER_MICRO_G(adapter->params.dev.fwrev),
-		 FW_HDR_FW_VER_BUILD_G(adapter->params.dev.fwrev),
-		 FW_HDR_FW_VER_MAJOR_G(adapter->params.dev.tprev),
-		 FW_HDR_FW_VER_MINOR_G(adapter->params.dev.tprev),
-		 FW_HDR_FW_VER_MICRO_G(adapter->params.dev.tprev),
-		 FW_HDR_FW_VER_BUILD_G(adapter->params.dev.tprev));
+	scnprintf(drvinfo->fw_version, sizeof(drvinfo->fw_version),
+		  "%u.%u.%u.%u, TP %u.%u.%u.%u",
+		  FW_HDR_FW_VER_MAJOR_G(adapter->params.dev.fwrev),
+		  FW_HDR_FW_VER_MINOR_G(adapter->params.dev.fwrev),
+		  FW_HDR_FW_VER_MICRO_G(adapter->params.dev.fwrev),
+		  FW_HDR_FW_VER_BUILD_G(adapter->params.dev.fwrev),
+		  FW_HDR_FW_VER_MAJOR_G(adapter->params.dev.tprev),
+		  FW_HDR_FW_VER_MINOR_G(adapter->params.dev.tprev),
+		  FW_HDR_FW_VER_MICRO_G(adapter->params.dev.tprev),
+		  FW_HDR_FW_VER_BUILD_G(adapter->params.dev.tprev));
 }
 
 /*


