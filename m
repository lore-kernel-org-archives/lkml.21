Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663711;
	b=5g0bHJ+rKjq11LbK/3Lpw/8vbHXW3oL9QvYzCySAMkw8zO+osv5KscUY9w3ZL3FN2wDO
	 us2OA8T8WdG4NmL5wRDjBkTnaMudccDjEixjEJuaIjXv57YGPxC6Kf9/CrP2qhIK73Vyy
	 NdgpGp4JvjCpUTcdHLedtOFM5R1AaoYMu2I9jXVbAcgBSUPnlxHihvR4b+L/bCbLWOeql
	 /x2m8BavQIJT/4L5OnYSVb4qvxhK3Xin+vROJbhMa/uxIGrApLtOc42hzsA3P811cjj5Q
	 XF5wMa95mh5dHjeicZmLBx0GbLRvylTQKGP2qcb36++3RlT2c0EBcQ6WE9cPPMY1tCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QLO0pAlgtKhwlyPNQlfl7Ouz/a0fUIpQ00IZVTFpQjg=;
	b=UIXlFC9nXuDmQpnAJ9ySfw1Ml6nbck6VM4zwfGSmQmKo+EL73NRuFbLncI8mT5P+/zu5
	 E9ICD7JB8MlDFX9Fnc1zv8bojqzBcZQpWSghKSlIW9x4v/FJepC9VWx0UJXehMl56/cZ7
	 b/nHfOf8M5/QdssbjNEGbGX2pT0K0K0fm8reNIWj1JSZzqsjOwwnf+eaBC0KgPtDoNLWB
	 WFSRNq63mNDKGDnDeXOouyXl/mK8lXMD5/1mfzhJbFbNvYFA4+eMGMDE0U3grU2/qyF8p
	 4dZl/oa0sDspQ49C/Y3MJqf2hAlp26CVTqdi68sisIHk104SL05pL67dL1Xhcq6NI0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=eFM8nYmW;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34AF0606A33E
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34AF0606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=eFM8nYmW
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f020d0169eso15016685ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663711; x=1798268511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLO0pAlgtKhwlyPNQlfl7Ouz/a0fUIpQ00IZVTFpQjg=;
        b=eFM8nYmWMys7vgXNTLvFJOPkV0GC9qDY1UzbWDGeZKRupJMgxoPUGrP2GvmnKZdx+2
         3ERjXXrlK3t6q1Niyf3zHRGPI0WnUVvR5ui782O2VX1eKH9PR231Aa+4WCfysvpIXaDK
         cxXwZJASr43fp46KcYNbu+PFSY20M2AQBHPFWCvwF/iQvzv91hjrPhhxMZwUXIPQC6VM
         d2gpgPjwzi+7P+lVZcSzXp5VrdctGFUweILFA8A9VF6kPWYnHqB0FPB2DLWGiu8MUaDq
         98x+rqdY9tcjVmMrOEAESl9Gg1dYo/ZRSQjXED7aiVUAPD1iL073vVWXaMY79pGRiFV/
         VIlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663711; x=1798268511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QLO0pAlgtKhwlyPNQlfl7Ouz/a0fUIpQ00IZVTFpQjg=;
        b=Pbmx12jx31pKKk14/Yp2G87Qm6PiYFh6duV6n+pA0WKWO5Crn93bIHvk0mbR80eBH8
         kcZzz0XiWsByPqDIITxJlR1TJVBSUXFpX0TClFtfB8AdNyTiiVnww9puFeeFGz8TZAZB
         bF2ta+Qmzrx+KcVNbzLUK7oHD0e7eKoai8l0J9Z20z5aso60WCnDdpNiXOJibp+nK+MA
         Luhf8DGFEHkC2Kog3jdMkWD8OxBSojsZok7MzwGAa/0EDWWNRE1tSofmOCK2pmZ6xTta
         SJbtQBnFISPBKMtM3RjjDoG+G0yQC9NodqvyD2aQT/EAkZv3bATjv0Wte0djhtvfJUaK
         //0w==
X-Forwarded-Encrypted: i=1; AL+hErGHNETTd5CcONWRqDHRXeTzRs9PoMigDdsLPegtlgntAyXnw3eoDx5PMiRue/S99e2aWCdh0i/KCpyPCao=@vger.kernel.org
X-Gm-Message-State: AB4q+uH51BI6+aAEZfjzr+hsnSnD/HLr1RKyUxG2nKcdFO7GrUCoiFKQ
	gnTAOhMjmoPu6ORQwha5HM3fxPwF86gucFW3r0ACxtIakZUK468lYOUJCsP/kjJYnD0=
X-Gm-Gg: AZFdTZf5P1hA4g3VmbBXcLs2jgXAbCrJxNEtrYjt+7oub5k3wjgqhvfUtDtxa5rcR0V
	7pqaoH0MHOJuExIwkkG38IFDVMeOXYzRGjUcCmG1w10HnwKKW9dYGIFNtIw4OeSuGoSlFRjswBV
	XrZkF58AFSeKR+fK3K2Kgm1lr6avsH5Z+7JvETSJb56zTgRFBHQU4D+/L2slc59subtIQMkYVpb
	wD0PQGk51cROh/H0CLmlYdheuxLp1cdSFNO+39SVtKSJ7DvIEq0hiAPus7bsw2eyj98p1NEdmtk
	EhSoOFnDmivf0ytwDkoa5aTrIN/z/Hzq28ICK0lszAGL6OKZthSAbEx/BNf/GR9Ats4g7ARhaCC
	y0QZLioZlWjuhd48qYDjT3uUtSHiFwTxliiqZkkXnW5smQ+4RFGLW1XX51bCYyMWqJ0Mr6Pc7vv
	hEaA10FuiVWbrBaH6xLfxtZVweCltSsSQcRL2s7Vm9RBlKoofa0q2Je0HNYUWVMMvTpfQqVBX7N
	Bh9SlR+ocZ9+GJxIioeZx5T720m15hN/VCqcZhQS4bkm/QpN0VS6itwBZsNxH8E5yq5qyTt2F6k
	IvA3ijSFviEmgHRGZgkssFwvMin1dPEN39nnnSHHaTsON4IaPu2NFM7VHDFIZa5vEAfLFz2R1Dp
	RwDjmRjkf1GPvNICboHqS7vNsyrszBg6oCck=
X-Received: by 2002:a17:902:e544:b0:2f0:2207:f163 with SMTP id d9443c01a7336-2f58cce4407mr7348405ad.59.1797663710570;
        Fri, 18 Dec 2026 23:01:50 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:49 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 02/13] net: ftgmac100: Honor gfp argument in ftgmac100_alloc_rx_buf()
Date: Sat, 19 Dec 2026 07:01:36 +0000
Message-ID: <20261219070147.2228631-3-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261219070147.2228631-1-william@wkennington.com>
References: <20261219070147.2228631-1-william@wkennington.com>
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

ftgmac100_alloc_rx_buf() takes a gfp_t parameter so callers in process
context (ftgmac100_alloc_rx_buffers() during open and reset) can pass
GFP_KERNEL while NAPI RX replenishment passes GFP_ATOMIC. However, it
calls netdev_alloc_skb_ip_align(), which hardcodes GFP_ATOMIC and
ignores gfp.

Use __netdev_alloc_skb_ip_align() so process-context callers can
reclaim memory instead of failing under memory pressure.

Fixes: 7b49cd1c9eca ("ftgmac100: Directly receive into sk_buffs")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 3bda9eac81530..b1e850abab660 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -440,7 +440,7 @@ static int ftgmac100_alloc_rx_buf(struct ftgmac100 *priv, unsigned int entry,
 	dma_addr_t map;
 	int err = 0;
 
-	skb = netdev_alloc_skb_ip_align(netdev, RX_BUF_SIZE);
+	skb = __netdev_alloc_skb_ip_align(netdev, RX_BUF_SIZE, gfp);
 	if (unlikely(!skb)) {
 		if (net_ratelimit())
 			netdev_warn(netdev, "failed to allocate rx skb\n");
-- 
2.98.0.rc2.307.g244b56dba8-goog

