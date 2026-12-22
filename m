Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933689;
	b=l2xo7Yrxw4ZTbewsyLQgUp3xWvPN/qKlHLA1vRoMTbIwGtJz6U87vfST8UFO/9s4if8l
	 Njw+xPi1D3tqV9uu4e/Cv720X3YQ4LTwnOqIrd4S/kdq3t+e+sQiVVIl/kVhTG0Ddupbp
	 WWJTVjfRk8PGPMFyo4in6EyhJT8pgjTCV/m4TB2y6uRRQ3x/5Q9LW98a5WKZFXW/LR8Tp
	 rSS+lxK35EZFTRXHfz10HGvKtnD0nSdY9ynXPGeQGWtAPubcFlgOn9Fc+rr2fxJ255D0j
	 +owzOr00Bj9TPieNgYsXsnIoeD8WNdYxeiChuox4GCskzEwinMgSJHfrIpemeUwEq3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933689;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9Lqj7ofvcIU1QAkGqrdSKYaMuKEzD5VTEmLxHBXxYW8=;
	b=gKln/vbpcP4NXmurTZH+XGw7Wm3Q1AWHODUu3wtFJnY25B5YafmNtAcL6iEvY4avh2Wb
	 6I/bHEYybwL2Ei8qFhcMAKqj+E3RzUvXSr840J+dY0h9+WWtNjirRr1pLpiOZ1drxVuB5
	 37otRHDaHHIN/nOjejtlMN5QZE2QwP+m7GQ6+AP4BrZadN2rl6DI4wGRpvCwi1iI36DNN
	 nAMCW41tHoB5EnVy5sTKCKZLDWfgqgFtkQQeE1dVWVjfXOtQxaM9rqjzfQbMkJeEIc8A0
	 Jbi9GL6lzrNCngb++LkEbMJ85rERgetDWntDqB5W5aimauBYD8Q2pMK+UKCEYUvGtzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=onrS2RmQ;
	arc=none smtp.remote-ip=115.124.28.122
Received: from out28-122.mail.aliyun.com (out28-122.mail.aliyun.com [115.124.28.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9957E606A33C
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9957E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=onrS2RmQ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797933678; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=9Lqj7ofvcIU1QAkGqrdSKYaMuKEzD5VTEmLxHBXxYW8=;
	b=onrS2RmQhm5hqs8c6F36m9A48cGF8mhIGFvWWepi9iJxDVSpBVeMFnqQJWHN/QpyAXvMgtCJuXL0MQnMuvoKacT3Ar6JzjJ/aaXHcUIquc7KGWMVy4BHpEKPBgsAStWn/vN8hH6QTurcjAnCb/2xUuSvzBOe6AaK/XGDgMCnWVI=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.06284154|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00270153-8.62171e-05-0.997212;FP=13494834481512697035|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037026024;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kTWGPT1_1797933677;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kTWGPT1_1797933677 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 18:01:18 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] mtd: rawnand: nuvoton: validate BCH error counts and addresses
Date: Tue, 22 Dec 2026 18:01:14 +0800
Message-ID: <20261222100116.76262-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

The error count and the error byte addresses reported by the Nuvoton
MA35 NAND controller are passed to ma35_nfi_correct() unchecked.  Both
are only meaningful within the ECC code word the driver has configured:

 - Patch 1 rejects an error count above the configured BCH strength.
   The count is masked out of the status register with ECC_ERR_CNT_MASK
   (up to 31) and then used to walk the 24-entry correction tables, so
   a larger count reads them past the end and records bits as corrected
   that the driver cannot correct.

 - Patch 2 rejects error byte addresses outside the code word and in
   the padding gap before the parity code, where the parity offset
   calculation underflows or overshoots and the correction turns into a
   read-modify-write of an unrelated register or OOB byte.  All
   addresses of the step are checked before any correction is applied.

Both are reported the same way: ma35_nfi_correct() returns -EBADMSG and
ma35_nfi_ecc_check() counts the page as failed and returns -EBADMSG
instead of reporting the page as corrected.

Fang Xieyan (2):
  mtd: rawnand: nuvoton: reject invalid BCH error counts
  mtd: rawnand: nuvoton: reject invalid BCH error addresses

 .../nand/raw/nuvoton-ma35d1-nand-controller.c | 31 ++++++++++++++++---
 1 file changed, 26 insertions(+), 5 deletions(-)

-- 
2.50.1

