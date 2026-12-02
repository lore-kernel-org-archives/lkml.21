Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186530;
	b=AuvRclK640vqE2z5Ic5OgI9Hy8Lv6s/h9+bUP7BatayY9nyz+L0bXNYg07OYD63Gs7T0
	 jNHi3s44KOCyLIXC6x7IJ/I4sO9ze7C37zq362x1TwjT/KRoOMKeUx5v+79izYcS+mbV7
	 JMwavD30mwwIJkCrMmjYQJaQrerpiloGIrPkPoAsfPChmS/5UIt+7eWyUhbrh0UJtjTPg
	 e5sHwrxUMT3hqevZJgXc8E47IPJezrEB0emyyoTKRqFwSWN3V8xwf7qE/Q4Azt6EGBECj
	 Xtaa/NgAvcU/J2Eie5Lsxnb/ekhXMwFhjhgI4ZoaocVfo0XglCVYR9UmBZFycMiNv5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186530;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JKMTYYq6Ts9mGEUBeI35H/HAI/4rS4M6Y0gwBHrJfg4=;
	b=4P7KjBntWSbtJy7sx5PAbm5vFYC840bPZXyQPPfK/5hg6V20hljtisfi2H8X1bAA2/AC
	 Qslbu1DF5nFGkjb/8OiWXpum/ihbpadQpiIs8ps6Jz1kIa5rokXXBRVT8cyg54elS6Clk
	 YXY2nbSR+jPCv/U0WrzifMjJtUXwstLY3kIRzT3dRGRL2TlR0KYHluCNMjdRjG8iEqHTH
	 AunNcLbFP9j9QRRZE/twbYz8UdsFvqeOvP6KT+rHDWOVM0bVXcFouoF/Gi58VCG9QuxC6
	 gxmMO4XZ+cLc4l7QVoHaB7VUkXdewmXQ12oun4+lsedk/B3kaXcN9ZOTNpIqvUR1E8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=e7fbPvi5;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 357E6606A31A;
	Wed,  2 Dec 2026 04:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 357E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=e7fbPvi5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=e7fbPvi5rAI3UB2PfhabjVAC5sECmq+WcIyEwG7L2Zl7vf/w/yIk08/vP2yLxES3pmj6SVpNLvJMR
	 Rqf4XjR9/WnbTi2f/iCCwLwePuurFl7KKb4SSyB0FCLd0VIYfBkVucLRDwL9Q7T52XPKw0gHFKctj8
	 7c4wtkucsFNEGJg0=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b0fa195d41-91e21;
	Wed, 02 Dec 2026 12:42:05 +0800 (CST)
X-RM-TRANSID:2ee96b0fa195d41-91e21
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from FHD-W7400297 (unknown[10.55.1.70])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b0fa19cef7-37ad3;
	Wed, 02 Dec 2026 12:42:05 +0800 (CST)
X-RM-TRANSID:2ee46b0fa19cef7-37ad3
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
To: Wei Liu <wei.liu@kernel.org>,
	Paul Durrant <paul@xen.org>
Cc: xen-devel@lists.xenproject.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next] xen-netback: size the queue name for multi-digit ids
Date: Wed,  2 Dec 2026 12:42:03 +0800
Message-ID: <20261202044203.292-1-chenaibing@cmss.chinamobile.com>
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

xenvif_connect() names each queue with

	snprintf(queue->name, sizeof(queue->name), "%s-q%u",
		 be->vif->dev->name, queue->id);

QUEUE_NAME_SIZE is IFNAMSIZ + 5, which has room for a three digit queue
id.  The interface name can be 15 characters and %u can print ten
digits, so the format can produce 28 bytes including the terminator into
a 21 byte buffer.  gcc notices this in a W=1 build, and CONFIG_WERROR
turns it into a build failure:

  drivers/net/xen-netback/xenbus.c:783:65: error: '%u' directive output
    may be truncated writing between 1 and 10 bytes into a region of
    size between 4 and 19 [-Werror=format-truncation=]

The id is bounded by the multi-queue-num-queues value that the guest
requests, which xen-netback validates against the max_queues module
parameter, but gcc analyses the full range of %u.

Size the buffer for what the format allows: IFNAMSIZ + 12 covers the 15
character interface name, "-q", ten digits and the terminator, and
IRQ_NAME_SIZE, which derives from it, still fits the "-tx" and "-rx"
suffixes.

No functional change for the default configuration.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/r/202606111107.k8nf2OCl-lkp@intel.com/
Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
---
 drivers/net/xen-netback/common.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/xen-netback/common.h b/drivers/net/xen-netback/common.h
index 17421da13..b12fbb19a 100644
--- a/drivers/net/xen-netback/common.h
+++ b/drivers/net/xen-netback/common.h
@@ -98,7 +98,7 @@ struct xenvif_rx_meta {
 #define XEN_NETBK_LEGACY_SLOTS_MAX XEN_NETIF_NR_SLOTS_MIN
 
 /* Queue name is interface name with "-qNNN" appended */
-#define QUEUE_NAME_SIZE (IFNAMSIZ + 5)
+#define QUEUE_NAME_SIZE (IFNAMSIZ + 12)
 
 /* IRQ name is queue name with "-tx" or "-rx" appended */
 #define IRQ_NAME_SIZE (QUEUE_NAME_SIZE + 3)


