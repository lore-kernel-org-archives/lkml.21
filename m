Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904303;
	b=PzMV83c7WFy0O+wEq8FO6HVUqNfS9NVcyVMuwkDAOzPjeQv5wsGjcIMWSbEDIAsVPdwi
	 vkgZeSV6mI4wvEq1x0ZPphNQ0MI2iCbhkgCOClRepFXV0CrA9U8zv2Our6TGofhsLspL6
	 8fYf32Eje8HI9OViXUAK36Lsm1CTrmS4E8IdwUW1UmRyH7JDnOBNPpEV/3KyDjnq0LPGp
	 K7M6qf2EwXm0C0H/qLTKEGw3ZE7TiNFYUZzDruuB0os+cKDO200EGRqZiAbmFZFZu/BnB
	 YoOXn3apvDphHRDS4MSCquF5b6yJkjVUztAqqkcoTp1LCecGRR2BwW44GdT8NByK/lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904303;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=uDFg/JDDAAXISRMrU5J7E8aa1iMbKDUBajnFSh/3Qms=;
	b=KCKU87Z8g27NE/TzXTsXSQQb9GunyVqKNDHZUT3Re7tPbGCVYdHwCB5fdsNeqn2d3xk7
	 68JGlaSePGeT3qRVjLU7xFOWLMMgC2d29tauiHoygiLblfw6qFkmxyvlAN9G3oXFg+Gpo
	 9wUe5uUBgdmBsDZqVBE7hWL2yLY0chbpQwG2HU5E81SE15sHGKbz807EeCDrBq5DsoEmF
	 4tYxp2yt3igE18nSG/7dzfGKyx/tuA+gXo8z3duTfRAsgysQNNcvYYLwafsDRJhxu5BhB
	 h00LklDUc8ubP3kn427yyQ+EiB+t385hYYgBxwzAEJt5nPIqcWwlPCgfJ5UIC11srxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=gHLClGlq;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDC3606A680
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FDC3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=gHLClGlq
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jlWbq56XMz8Xrrc;
	Thu, 10 Dec 2026 20:04:55 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796904295;
	bh=4nuUhqDXVUp83Gw2PMWUyPKIldxk/wGIuvjn/hKIvX4=;
	h=Date:From:To:Cc:Subject;
	b=gHLClGlq0rh1OSJRoqpSQKKawxY9SrxNTZY/XYdAcUqN8dxgvqeKYJQ5uDEj0own0
	 H2XZNax6tj905FL2XCGp3J1IpyR2UDaG3QzRADcgl0qnrEtXw9esGbUL3goPctzb7s
	 +NoT2RyB9CZ7+NQjjYeHW+eV6Uc3kDW9V2B+yH4mvMOZKxYOJqiKqcjmRpd1MfewAz
	 6YMeEqJEZfqJjnf2mPWtdc4wovUR+jYdQgt9TKE6bKQsK8jS6AIjIwqApSYx6WOlzI
	 YPjZd/3jAqJ0wseMvDg6wEgdGLr7U+sW3ZuNuunH9uNlJDNt2OK+nmGF8ww1UzQhQ6
	 F35fEdqG0g/tQ==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl1.zte.com.cn with SMTP id 6BAC4kKU069261;
	Thu, 10 Dec 2026 20:04:47 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 10 Dec 2026 20:04:50 +0800 (CST)
X-Zmail-TransId: 2af96b1a95626cf-3e4b1
X-Mailer: Zmail v1.0
Message-ID: <2026121020045001645aP2E9TMDXIRBK7EzwvE@zte.com.cn>
Date: Thu, 10 Dec 2026 20:04:50 +0800 (CST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIHYyIDAvMl0gbnZtZXQ6IGhhcmRlbiBwZXJzaXN0ZW50IHJlc2VydmF0aW9uIGNvbW1hbmQgaGFuZGxpbmc=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BAC4kKU069261
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Thu, 10 Dec 2026 20:04:55 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1A9567.000/4jlWbq56XMz8Xrrc

This is v2 of the series.  Patch 1 uses nvmet_check_data_len_lte()
before nvmet_zero_sgl(), so the status is selected by the helper for SGL
and PRP commands and a rejected short read does not touch the host
buffer.  Patch 2 also uses nvmet_check_data_len_lte(), so a report
larger than the host buffer is rejected while a host buffer larger than
the report remains valid: 781066 ("nvmet: zero the reservation report
tail beyond NUMD") zeroes the tail, and v2 keeps that behavior.

Patch 1 carries Fixes: and Cc: stable (the defect exists since v6.13).
Patch 2 is malformed-input hardening and does not carry Cc: stable.

The series applies to next-20261204 and passes checkpatch --strict.  The
nvme-loop A/B was run on ubuntu01 (10.57.165.8, QEMU 4.2.1 TCG, gcc
10.5.0): patch 1 keeps the full read count=2 after a short read; patch 2
rejects a 4 GiB NUMD with status 0x600f and preserves the larger-buffer
tail zeroing (4096-byte buffer: status 0x0, tail zero).

Shao Mingyin (2):
  nvmet: reject a short PR log page read without consuming the entry
  nvmet: bound the reservation report to the host transfer length

 drivers/nvme/target/pr.c | 6 ++++++
 1 file changed, 6 insertions(+)

v1: https://lore.kernel.org/all/20261209182622332_Wn2AQ2xdI76otVWY4ieY@zte.com.cn/

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
