Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848852;
	b=h8LVhmURFPsMwOBMZ4joIAm1wJV5DH9+SsVrp6eh3xhBayQ3zNwMera0UyafQuXlh63N
	 fkQjsXzAfrj0FB3BJ+R0u0OIQ92On0SCKnGd1Q5JpjlzKcWM8p8BpP87MV6P9xDIgLSHS
	 DSG4zJuht0tgyYNT6fvi3eCI1tr4s6zc43XIRZYSQMYDXxfKUT3VDMZ+MnIIHYqUgs/7N
	 BOD6aQsDnfCTEhx9IzcFZDpZs4DcwKq9W71++VJYQhhH7455qNCN/Ry0ofmur+Eh4VxJr
	 oWSOHCqxA+QAwT5DXSSqqGLXsLntSXPICN35roUJ4pnrploZl8JN1ku2WJ2vFvI4Kcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848852;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=RIBj99mgrCYIJC6qPn2H47mTI0sJnqiJHSxHHNVfuas=;
	b=nhay+kdvljFQdF8QUIyftOa+NNP+YWOnk4MZqSrdwz6ADsD93JTgtWhTgaXmF/eWu4KN
	 DjidmxC+3nbv33VgkCBcH5ft6L5txXxMGHkZSGLZf8fEjddhPhGY4jaeLVax8xYb1oTyn
	 Domhm7R27o8jpWSUHYA3gsHeQDUWMBZU3iJHRfQWAOy4CGY8aDdDJknEG2NQ+V9v5J/M5
	 ZMn+75oCtHIXOHQKRsbZWNFu/0boKFQppUF/Xk7m19wHevVVKnN70nXAXqZPwuejoDf59
	 thxc+lfM4erdaHVAlVvVArLgGR0PSPSA0k581cLQDz2QjXjmgGAO1WaHHbSywsNRRUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=iHd8k8PJ;
	arc=none smtp.remote-ip=115.124.28.147
Received: from out28-147.mail.aliyun.com (out28-147.mail.aliyun.com [115.124.28.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A41F606A31A;
	Mon, 21 Dec 2026 10:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A41F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=iHd8k8PJ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797848849; h=From:To:Subject:Date:Message-ID:Content-Type:MIME-Version;
	bh=RIBj99mgrCYIJC6qPn2H47mTI0sJnqiJHSxHHNVfuas=;
	b=iHd8k8PJCEMkwMZE5XkgakXYYElMiPDGm2YZQOIl19BWLCZ8xqO7YCABFHjh5xbHlbJDPhrWv1UB5Y1X4aGX+soG9WYxC8yT4rTscrk2gkUac7bp1BA6CJjJQLxykMqWlxUTqOO0q33JvTVMpfnd0BN9DNRm2pYqAkyvYpqOONo=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1390385|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0136011-0.000172668-0.986226;FP=10228462288424207998|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kShcCeb_1797848847;
Received: from 127.0.0.1(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kShcCeb_1797848847 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 18:27:28 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: netdev-bot+sinfo@kernel.org
Cc: Lino Sanfilippo <LinoSanfilippo@gmx.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: slicoss: reject transmit completions that
 name an invalid buffer
Date: Mon, 21 Dec 2026 18:27:27 +0800
Message-ID: <179784884774.826138.7269936311218619308@xiaopeng.com>
In-Reply-To: <179784863898.382735.18049297856046460551@kernel.org>
References: <20261221102054.757760-1-guozh23@xiaopeng.com>
 <179784863898.382735.18049297856046460551@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

Same answers as for v1; v2 only changes how an out of range completion
index is reported back to slic_xmit_complete(), so the discovery and
testing notes are unchanged.

 - How it was discovered: an internal static analysis scan of the kernel
   tree flagged the missing bound on the completion index in
   slic_next_compl_idx(), which was then confirmed by manual review
   against torvalds master (db76e4b3b62c): the index comes straight from
   the status descriptor written by the device and is used to index
   txq->txbuffs[] in slic_xmit_complete().  The v2 issue (the out of
   range index being reported with the same sentinel as an empty status
   ring) came from the netdev AI review of v1.

 - Hardware: the change has not been tested on real hardware; no slicoss
   adapter was available.  The out-of-bounds access was reproduced with
   a userspace copy of slic_xmit_complete() built with AddressSanitizer:
   a status descriptor with hnd = 0x101 makes the driver index
   txbuffs[256], past the 256-entry array (heap-buffer-overflow, READ of
   size 8).  The same copy with the bound check applied is clean.

Thanks,
Guo Zihao
