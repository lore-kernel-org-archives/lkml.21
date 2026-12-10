Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866948;
	b=J6YVYtHqeUCb4u2x+w7mQosceLqbFtMWnr2+SQM2F/qR7Q6qRzgIeP16KbmWV1Q6a7x5
	 XQtPW/w2bxZ09P5F4/66MWGT6fz04DZoHoaksIbQodmIArrr1rwauBD9beV7cgt94oJee
	 4fu6vR1VFN8ZjBjTe5UnnyrHF4Bp1lKeRmZpffbsJNqrWdqX9KwqmNpc9xM+ETsi1K7Fb
	 nseQplxBLzPyKlIg7ZF4ehkS2N5TcWppF/Uh6R5lkwEuKcp9hPoHhRGukgsYz1Kq73WJn
	 4aMsvGwkty42+O+GpUu2LUT/B5Tv3q37ZXZ7paIXsAZHfvdVgYiQKZ+p0NFIl4mN+9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866948;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pJ3owTcRQ50Mtf6/4Mk3qtn8kDfNKU9zFWdpzFL+qGs=;
	b=bdzV4qldSER7RbqQjqGMIdgljwgLJikLmfYUZ8bPe2nnKJSbBqYws4H73Z6SCuo1eMfE
	 V0JKg8l/E6Ul9rAhWXOOxZV/4dc2B0s+Ou3LmSEtEXDaBQC2UrhAacnFIhej/R9uNgPfq
	 yYaxPM0kNS/Dx7sVzZl+3zVWuA/ClVZl+FLXSaBdW8TfD9S+2Hi/ifIKzNNQAdZk/mwd/
	 Sl7G9ig04ZWmX5vMQ4yqMHD0K/lt/gYUhNY4fZw++LOHgCJHnLq1qavX+J2t0U1EBOeLF
	 lUtljzz7XEMurQPHJb5HelLytTHFe3cVN15vuCaCQ/Mbqc3T+FSwg0k26CuS0imTatA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=ErBI37U6;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01E8B606A325;
	Thu, 10 Dec 2026 01:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01E8B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=ErBI37U6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=ErBI37U6u/xCgdfenvbrkxRlu5XeicJBXC5cjYyhScEVDpZ0Lhpy+xlJ8O3rK0lyw/R/U4hER/1kP
	 FjMIW6Q4jr6+oQ314dbY/Oyl9VO1RGKZIGiqsRD39p8O3njiPFIp2zwNhJj9gS41jWe+159BTs9KtO
	 INIL8Gj7dWqT3iKk=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b1a03806a5-75ac4;
	Thu, 10 Dec 2026 09:42:25 +0800 (CST)
X-RM-TRANSID:2ee86b1a03806a5-75ac4
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[10.55.1.70])
	by rmsmtp-syy-appsvr08-12008 (RichMail) with SMTP id 2ee86b1a037d10a-6e5da;
	Thu, 10 Dec 2026 09:42:25 +0800 (CST)
X-RM-TRANSID:2ee86b1a037d10a-6e5da
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 3/4] cxgb4vf: size the MSI-X interrupt name buffer
Date: Thu, 10 Dec 2026 09:42:19 +0800
Message-ID: <20261210014221.546-4-chenaibing@cmss.chinamobile.com>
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

msix_info[].desc is a 22 byte array and name_msix_vecs() passes
sizeof(desc) - 1 to snprintf(), so only 20 characters are available for
the name.  The names are built from the interface name (up to IFNAMSIZ -
1 characters) plus "-" and a queue index that is an int, so up to 27
characters are needed.  gcc reports it in a W=1 build and CONFIG_WERROR
turns it into a build failure:

  cxgb4vf_main.c:371:38: error: '%d' directive output may be truncated
    writing between 1 and 11 bytes into a region of size between 5 and 20
    [-Werror=format-truncation=]

Size desc[] for the worst case, IFNAMSIZ + 13 bytes, so that a port name
of 15 characters plus a two-digit queue index no longer cuts the name
that /proc/interrupts shows.

Reported-by: kernel test robot <lkp@intel.com>
Link: https://lore.kernel.org/oe-kbuild-all/202604141419.a4vuNBN7-lkp@intel.com/
Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
---
 drivers/net/ethernet/chelsio/cxgb4vf/adapter.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/chelsio/cxgb4vf/adapter.h b/drivers/net/ethernet/chelsio/cxgb4vf/adapter.h
index 03cb1410d..1494bec6a 100644
--- a/drivers/net/ethernet/chelsio/cxgb4vf/adapter.h
+++ b/drivers/net/ethernet/chelsio/cxgb4vf/adapter.h
@@ -379,7 +379,7 @@ struct adapter {
 	/* queue and interrupt resources */
 	struct {
 		unsigned short vec;
-		char desc[22];
+		char desc[IFNAMSIZ + 13];
 	} msix_info[MSIX_ENTRIES];
 	struct sge sge;
 


