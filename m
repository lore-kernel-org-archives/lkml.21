Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866948;
	b=ZMVtkjf69qGcg9RO2aH2J75/q/9A9c/ixLobahNlaKSpZhEN7Djibh1f9GMEC1qBSJyO
	 WV5Xn/bA2UXlkWp1qeWFQCq74+qOViZ1xHY/7Bft2InLE6bKZpDosfwF5kjuQ4j8XsGv6
	 hkZafErReOrzdctvGwEIoBfiiOKP4jdQLV9uRFj3xapNuuzuD+s8o6Y5FHkX1W7BKF9tD
	 GOD0EArcA3Mhxqx0NK8yvT4Cee/OjLPLt/tvhHxjeptnzHEYkZXpQz90hGzo5rJoKeuz7
	 bMZC3IAXFjVjOOL6++P2y3eVhllGhPV+zpY2AVsnwSRqT8+p1E6fxk3bYzvZ5t7vf8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866948;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TB278NqDbEmuh9xjw821FbZMVRJyHv8tqSfGCmd7vik=;
	b=dcyAIcKQ0D7GcpsjnsTBYz+lld4RnIL8q7Ivg2UV+NH0vUv6bdDpiowDUZB6KbD5/O56
	 9U4EGZBwEtALYsflMj4kM/2yA9lqJrKy8NxMwX6MPUd8bDWu/lPlAPLouDxmvdxLSM/yt
	 27N8YzlIu48HRKWn+KVUnYc4USfhlFq1rI3II7b4CUom4mF/DTtjzZOL+LKDg5fn0i3MT
	 Cy6gLdvMndfh7/leunpJ8B4nLnKfEiGGJpZIKLYo7lP519PdjAyWC//6/9ZDC3MX1y1MD
	 0mfUC3ETKSDb9G2W2dcTy9g0lFjA7xJsERkuIcjoaYUgl4qZDfrtqxBPOX7tdRWpU4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=pehLQ086;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13067606A323;
	Thu, 10 Dec 2026 01:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13067606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=pehLQ086
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=pehLQ086BTKqmxtTrpQOefGSdWoJGXj+uMjpDcoYZH0zX7+xG7zaQ2Jmu0BRwwpv/yjFejb9dV2Ee
	 BwPnkHcvCmxx+dwKOiKA9nVmt+Chx0n3cvZPpnVMOwt2wBlk6uEfsAZRYpMSluGY32PHHVkUrX4Zep
	 sxQkgBY70S9/H958=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b1a037f611-d6313;
	Thu, 10 Dec 2026 09:42:24 +0800 (CST)
X-RM-TRANSID:2ee76b1a037f611-d6313
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[10.55.1.70])
	by rmsmtp-syy-appsvr08-12008 (RichMail) with SMTP id 2ee86b1a037d10a-6e5d6;
	Thu, 10 Dec 2026 09:42:24 +0800 (CST)
X-RM-TRANSID:2ee86b1a037d10a-6e5d6
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 1/4] cxgb4: size the MSI-X interrupt name buffer
Date: Thu, 10 Dec 2026 09:42:17 +0800
Message-ID: <20261210014221.546-2-chenaibing@cmss.chinamobile.com>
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

The MSI-X interrupt names are assembled with snprintf() into
adap->msix_info[].desc[IFNAMSIZ + 10], from adap->port[0]->name (up to
IFNAMSIZ - 1 characters) plus a suffix and a queue index:

  "%s-Rx%d"        needs IFNAMSIZ - 1 + 3 + 11 + 1 = 30 bytes
  "%s-mirrorrxq%d" needs IFNAMSIZ - 1 + 10 + 5 + 1 = 31 bytes
  "%s-%s%d"        needs 2 * (IFNAMSIZ - 1) + 1 + 11 + 1 = 43 bytes

The last one also formats the ULD queue name, which is copied from the
ULD with memcpy(rxq_info->name, uld_info->name, IFNAMSIZ) into a
char[IFNAMSIZ] field, so it can be up to IFNAMSIZ - 1 characters as well.

Because -Wformat-truncation is enabled for W=1 builds and COMPILE_TEST
configurations turn it into an error through CONFIG_WERROR, the driver
does not build today:

  cxgb4_main.c:1074:48: error: '%d' directive output may be truncated
    writing between 1 and 11 bytes into a region of size between 8 and 23
    [-Werror=format-truncation=]
  cxgb4_main.c:1356:47: error: '%d' directive output may be truncated
    writing between 1 and 5 bytes into a region of size between 1 and 16
  cxgb4_uld.c:141:38: error: '%s' directive output may be truncated
    writing up to 15 bytes into a region of size between 10 and 25

This is not only a build problem: with the 26 byte array, a port name of
15 characters plus a multi-digit queue index truncates the name that
/proc/interrupts shows.  Size desc[] for the worst case, 2 * IFNAMSIZ +
11 bytes, so that the size tracks IFNAMSIZ and the names are complete.

Reported-by: kernel test robot <lkp@intel.com>
Link: https://lore.kernel.org/oe-kbuild-all/202604141419.a4vuNBN7-lkp@intel.com/
Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
---
 drivers/net/ethernet/chelsio/cxgb4/cxgb4.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4.h b/drivers/net/ethernet/chelsio/cxgb4/cxgb4.h
index f20f4bc58..fe5f6af9c 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4.h
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4.h
@@ -1049,7 +1049,7 @@ struct msix_bmap {
 
 struct msix_info {
 	unsigned short vec;
-	char desc[IFNAMSIZ + 10];
+	char desc[2 * IFNAMSIZ + 11];
 	unsigned int idx;
 	cpumask_var_t aff_mask;
 };


