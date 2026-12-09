Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844485;
	b=PuG12qpzYgJdXjGYQHUDW2ra+DBSrkDE3epx3AMbP2dKzzyZIjbSqWwwUTZh262GP6Vb
	 rqcU9x1O0HmVtArgc3a1PrlVxshOTcAR3sg65yxeZ2nszKtBkLeS4KwvznAXOjVNzES2p
	 m1PhEdWS3sc1r8tkT590D6fwnVPBEqxNuoz6rookxKINUe0wHEfmkADDR09EVzXFL4lNC
	 Wu3Z83A+A9/cA4oI8LFSUxB/A70x/PQyWCjWM8ASdY9PJbLl3PF+js18T1yMJLHSti1e/
	 GRZGWbk0Qad+Cl8A7dlG0yY9hBLXGj3uUFol9QanSMD9s3VzmX4RbH9QejaT4Tu88+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844485;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=+qUuFKiIeTZTJ+ivd7NviHWoTRfTgkaFG/UqfK+Ccqc=;
	b=jj3IBgXDJ5A1en9+ykUNdb+BdAR7YbyMAmMrEXdCqpcN/ecIWqVp8092V7jBs8KqCyS/
	 iaae9KPREosmiU/bru+drsbjtCSxDESgf3YHf8w8NcfMJC6dx7EGsz6tNFQ6GjXzg0m8h
	 6idQokK3SohYKzIui3quZuFC3I+7a/xhy+3nl791i9fneZFUOcrhiUwuaATmhFBtQ1vDq
	 6QF/U/adeY4UjjFpfcK+YfRyINhlefZzN1w7v+ymbd664wKUDamFVkw/MEjotGOK3zvxO
	 2KGLI111a7vUpVzymN7KbYttDAoevmvgRzrW7pImRWMVUVHIMules2OxDRZs/NCiauA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=cKZ7LWmn;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D071606A327;
	Wed,  9 Dec 2026 19:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D071606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=cKZ7LWmn
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7057b6413;
	Thu, 10 Dec 2026 03:27:59 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 0/2] wifi: ath11k: validate firmware-supplied counts in WMI reg and QMI mem paths
Date: Thu, 10 Dec 2026 03:27:56 +0800
Message-ID: <20261209192758.65749-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-HM-Tid: 0aa25c46e45003a1kunmcdcb032a5aa4a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSEpNVh9PGU9DSU9MShgfHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=cKZ7LWmn/LJCOANQ1T0zKgTm0j5VnztuCzuOOBR5SdHEn9qa+S3eNPmJda9nD1gGcZIVUzhjbR70M0DKeWbAS0b8UsqQnRLJ4DV19zcW1x5THpODDASF9oTTYDVGfjVS35JckupdR/ui5BOx0zXIONKYZa8kHqiqTesaVMPJ3RA=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=+qUuFKiIeTZTJ+ivd7NviHWoTRfTgkaFG/UqfK+Ccqc=;
	h=date:mime-version:subject:message-id:from;

This two-patch series fixes two out-of-bounds firmware input validation
bugs in ath11k observed under KASAN:

1. ath11k_pull_reg_chan_list_update_ev() trusts num_2ghz_reg_rules and
   num_5ghz_reg_rules from WMI_REG_CHAN_LIST_CC_EVENTID without checking
   MAX_REG_RULES or verifying that the rule array fits within the skb.
2. ath11k_qmi_msg_mem_request_cb() logs a warning on out-of-range
   msg->mem_seg_len (> 52 or 0) but fails to return, causing out-of-bounds
   reads of msg->mem_seg[] and out-of-bounds writes to ab->qmi.target_mem[].

Both patches are compile-tested with ARCH=arm64 W=1 and verified cleanly
with checkpatch.pl --strict.

Juntao Hu (2):
  wifi: ath11k: validate regulatory rule counts and buffer length in v1
    event
  wifi: ath11k: return on invalid mem_seg_len in
    ath11k_qmi_msg_mem_request_cb()

 drivers/net/wireless/ath/ath11k/qmi.c |  4 +++-
 drivers/net/wireless/ath/ath11k/wmi.c | 27 ++++++++++++++++++++++++---
 2 files changed, 27 insertions(+), 4 deletions(-)

-- 
2.34.1

