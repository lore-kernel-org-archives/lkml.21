Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897375;
	b=2MZdpbz0svIcn8juZKaA1KvwreDtSKlhY3DLAVzf+ZNYnhixCMAMkXTxyHp1MfvsMhCj
	 DWesFz7dEnEd4KjZDj1gNo0rq4TIyTG4Yf9SxPehDnpLcjQQrlc1LYVwqOJPht/KxUVP+
	 g1lTZb0HcNl88F1YwR3CoEADF7Rs8uD8SrQiikraJJzbRBs+3yC4AQ6oem7zGWWCfkre/
	 F84wNu41tF5DGPQtJg6RlXFkbNv7ZtiWm+ALWZUyuyu1Cmvjj/87urNZ350e7mLmTdOZX
	 sKGcdJaaj2FXUGPun1e3Y7BmmVga2mbu4w1moCnyHyG2XDlGqq4t1TR1UiSfEqhSFcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L9FrXWsCW02HA92XoR8FVt4CDoxlKLHKQxRUrrcfdbk=;
	b=fJBgBrn5GaaqPezs5lkMvFnIiuGGAzmdq+jXd+fDH15df88KaO6BJbzgISHCe5A2oR03
	 HdcyV+ZN5x+Hf+LHX5f3wfmk3vZzyPnZ5ciCoXABOvXlAUiIaqabVbl20sF8LkmjhxJBL
	 NGC1hG5jPtK1V9dgfvma6Pml7GGtI4lQ3GTVQiZQN+URzmjag8BKRsmTtm4aOI0lv+OY9
	 XJ0XNkmnHgvl4tlTCp1MXmb9HLTVF/KgPHqWwxL4v4bl3hOkiUFNJ5o6um+T1ixwYDnY3
	 lHFrmA2UE1v4NOapjFWLUA6wDJnUL7AT2a5lJ9/EyEd3LgB5xhfXJdhviDw3c3yqYRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=F+9z9hhQ;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88B4606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A88B4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=F+9z9hhQ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so519840eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:56:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797897373; x=1798502173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L9FrXWsCW02HA92XoR8FVt4CDoxlKLHKQxRUrrcfdbk=;
        b=F+9z9hhQqtj4dEm4qpXiVXYqr8RxBbAcbbYXs66KlUi/9qqWREYnuLzIJy2CtkJ0pP
         naEUGhUBSLCV1eZn8D5PCsgCN9KdScepLbHtHol2kkj7s4cJUfRDjIBecDY2+RBfIDG4
         9pBL/bH2eJwnz7T5mtT2lm8fmLGu07jd8E1XWdhjKkqtQJxjW8GztioRUUKmE8PCHmj1
         NVgDmmqy5yVXs6uHQtkozDXlF+z1hmYNE2Pb3K161mdfZmkTsnkiOEJMTO9917Kv/Nzt
         922eB4U9d8cSLBOCEhg/bdrbcow0Rz6jIzZi0d0wcMfNd6MC0RXnz9Lh+so5lFetx7sz
         dBDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897373; x=1798502173;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L9FrXWsCW02HA92XoR8FVt4CDoxlKLHKQxRUrrcfdbk=;
        b=FsQvQpnJmJzOuDRhai+AnwDD5Bns7RxPfy2CumVpT6fQVALOQIhr4whO3Ul3TdtLiz
         cngzeD/J/Td7n1usYMWP2duUFbiJINC+lSfh+a/NmXttqZx5Uk7f6dj54TD1eIEjG8EI
         dqokJzVeGnrMBbpbCAYaqHeyNHptXcnjdHmuo4L1USV0Se7hRVSkj4Udc0Bl0TmMGtQd
         SD2GEsAli4hzTQndlZDvYRU4/PkEiKEi+UTyhQDqDJ9MHe8SEETvCr5abt8dvA9irjWp
         81zWjaZCcONA4jgpqTl/Mm4TVPETI5QCvm45s0oMsblTNESMhAs/ZEiJbIPVpKF4GMAw
         3uiw==
X-Forwarded-Encrypted: i=1; AL+hErH4BVwEvtudaEgGyPcnpHj8N5aPNkO+9GPFkxr9W30CkZM29vqQ75Tm9I5xlcB56h+USu7zEDmeY5m3+3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaHx9omOfUSGL6X5dL3OB2+LD6QFjSHYjIu4xpmq/P/kvCRJeo
	i538odJDrVmnBl74F5AN1eXL4glRO5nhLd51olGKxgVkAHe4CiCNE+A+SBwiEysFFQ==
X-Gm-Gg: AZFdTZeP9fxckK0cRdlVTpt7i2MajWQT+iDV+H+uI3uVR+f9zkv7olykBxF0g9ZJ7LN
	hR46wrj81UCucg26aK6G9DzvV0GmhGqzoqZSzCqNwtx04u7Q5dGV4sB5J3GFjNiE/nYeFmlLL1A
	LWnFBWKFzFn0wYYHPhTWCov86f+FRGW4EfotiWsTjCRlLKD6YyfGzyzyHpWIwdkKhh9i4+uYVr5
	3FWvV3gzWe32hT2jmNvQRZ9vb7Ek37CbOQJsG8Ov6pQ4aE1W/ayhKiaMepaxk4N4Pf3/l/PHf44
	RHUEAaen7FopFVoYA10hCjrkMeLdFjQ/RldTIJmiloLjW7gn1PNP/yKSE1IaIQuoWA4amqQ9sod
	681bVpTynjQrktmQYM/MaKMaYZ9hIJCKcxvfrPDDKNUFfYBHatdc4Nz+JYELeu4TTZFvFMiqE0e
	yZgH4P1tjdEh3rqndsdxle3/1M1TMFbnq6FzurgCKr8N3gLpUdBExRHVwuvq46yPw1fYhhUEECz
	R3v/McdHNSA6VTeH0ZXpEr0fDj9yYQOb+11ZWVyCyWuQe5XCwsn5muyjr5bc2VeuzTWew7/uj8j
	sGjgEXA8ZjEVShLZPLP+pHzIj+35pbHtmUHE9HOukv+3ZDaJG2JjNsmt1cMbqIevax0FdizWJvm
	kNvJY5gFiZvI=
X-Received: by 2002:a05:7300:2302:b0:38a:c804:4572 with SMTP id 5a478bee46e88-38b278d06ddmr204875eec.10.1797897372439;
        Mon, 21 Dec 2026 15:56:12 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm27757927eec.16.2026.12.21.15.56.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:56:12 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
	Christian Gromm <christian.gromm@microchip.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	co+d22c55f897d9ba35@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH] staging: most: net: drop MEP frames shorter than an Ethernet header
Date: Mon, 21 Dec 2026 16:56:07 -0700
Message-ID: <20261221235607.2065251-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

The MEP arm of comp_rx_data() (aim_rx_data() when the driver was added)
assumes the received frame already carries an Ethernet header, but its only
guard, PMS_IS_MEP(), merely requires len > MEP_HDR_LEN. A peripheral
delivering a 9..21 byte frame makes the driver put 1..13 bytes into the skb
and then call eth_type_trans(), which reads a whole struct ethhdr
regardless of skb->len.

The reads stay inside the skbuff_small_head allocation, so KASAN does not
flag them, but they reach userspace: eth_header_parse() copies
eth->h_source into sockaddr_ll.sll_addr. Observed with an AF_PACKET
SOCK_DGRAM reader on an emulated MOST USB bridge - with a spray of fdtable
struct file * arrays, those bytes are a live kernel pointer in 232 of 640
triggers, against 1 of 240 with no spray:

  [poc] *** KERNEL POINTER BYTES  ff ff cc 31 f1 8b   sll_protocol=0xffff
  [poc]     obj+72..75  : low 32 bits of the kernel VA = 0x8bf131cc
  [poc]     =>  0xffffffff8bf131cc  [kernel image (.text/.data)]

With the check in place the same reproducer observes none, in all 940
triggers of a boot.

Require ETH_HLEN of payload, the minimum the MAMAC arm already guarantees
by construction and the transmit side enforces in skb_to_mamac().

Cc: stable@vger.kernel.org
Fixes: d4a8ce7f57fc ("Staging: most: add MOST driver's aim-network module")
Reported-by: co+d22c55f897d9ba35@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 drivers/staging/most/net/net.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/staging/most/net/net.c b/drivers/staging/most/net/net.c
index e6e4498d33ab..057eac97bde0 100644
--- a/drivers/staging/most/net/net.c
+++ b/drivers/staging/most/net/net.c
@@ -449,6 +449,12 @@ static int comp_rx_data(struct mbo *mbo)
 			goto put_nd;
 		}
 
+		if (len - MEP_HDR_LEN < ETH_HLEN) {
+			dev->stats.rx_length_errors++;
+			ret = -EIO;
+			goto put_nd;
+		}
+
 		skb = dev_alloc_skb(len - MEP_HDR_LEN);
 	}
 
-- 
2.43.0

