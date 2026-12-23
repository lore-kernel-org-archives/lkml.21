Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033040;
	b=fJNJ7XC8LHJT1eA5o00q0zBWd9RUABH1M9cC4KcGtiC2zzDw1VBbJHxz3ndU8FOxHEHs
	 z/biKHSDZoT7vLHffXc0Ciu9Qe7rMiGmcgrk92mrGtavj1zP63eg477fjQ9RCLl74SMS2
	 ps3sa3ngzbVjusbMty0xi6kCX0BciC9Gv17dhnWDfL4M0eFQy5iESMN/IFUyBnyCam46N
	 DkeLJZNgh8HRf2YxDwH5Wz1uvZx4drmsRiIe7GsUXuEDlRRxj3sJVURCAEITg2WC1mmSg
	 TVm3+2Kk7uItdCt+ITuqcfT0Dddacn7UqaoBaomy3OTz3auzuIloXFFO1VLzSqSvuAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SD51VfQA7tE+QqloGlTEVOweqCXrZKIFQdNL0vY7rUw=;
	b=Zf3wcZd01pQxRiTFVc+sSMHSjRgNUXCKp4mewUqwaAlRHz2bgsLZlb7MOuS2wvhAo6NL
	 QksJcwDkxbn813tRUqMjMlKV2vDL3E6MevmvohLaHyLcXoh503Ai4Cp4NeFR6SNhSO9cC
	 xhL47W8Vq5jJVCZG/TyCdyW8yvDEiy2nhFfecfhF8+JBDZ01/wi3VRtbkNVRICmeSapaT
	 ddnTQleIp5wXd8QrW/3S1zJKjTp4AmLJGhF8E/7z9/W2u3jSFsyuV6vl9J1+OBeMBjPhI
	 ntYmvVGRnJFotarMMWcttzkoOzyLyHyZrmNQo+Rq3dWO+2rCn7LXCLZyw0Cl9v9PmlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=cSzNTp6d;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BEF606A684
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06BEF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=cSzNTp6d
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso1003749a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1798033039; x=1798637839; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SD51VfQA7tE+QqloGlTEVOweqCXrZKIFQdNL0vY7rUw=;
        b=cSzNTp6d2erDx0s2bftvPc09J+F386QWrJyhoC9i7RL6bRy8huWUu6rWSRiwUyI+ah
         f0YCUbVEAJXyVuvFc70R849+MGXYKUfHM3C5v1IPMbAtTgEzd3jK4C01M5GP29k/U6yU
         SBYp0oH7ub8rF8HYBys0Z+5YovIUxvXX4rQVbdcrO7NKDWEflUQAf8C52LYgtBGzePGC
         Nrs5fKnjfUykSTJKMsee/sqVcTHH+P/LoNZopm/u1/BouaVrXAVnnDp56HRQ66vKf8DQ
         aEj/blIXdr40w0aDlgSMjTgJ/RID7ms4OXEXuVil/OeHYxzm4web8eIv9DP+4d9yXcA8
         /6BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033039; x=1798637839;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SD51VfQA7tE+QqloGlTEVOweqCXrZKIFQdNL0vY7rUw=;
        b=oPNpbyWubI7/jW9K4nkYKFhrDu+w9aD5ExqfsZ9npiTxaHN09B0siWZVol3MnkIGCb
         diKD2E+CLRVj5Y09dyCQu4FETfcnkd9xqUTDI9aNqNrWoAB2VI3zx+2KzLdDBcHBVpc2
         l12wVJRCPSpH+u3Avdx0rz9Y3NB8N95C96PbAPxQnWAQOE75idLoLDecslDz9OM/uiYU
         9eU2jHNL6K6FBV/s70hc7ehQqQ1WC30tbOm7VXKsCncRa13b6psPaATBssib7pcD0Opv
         fzi3xSkGAH1Cncl7qCW5b8RPwWVo2nAdqX6v/FtyYWpO18atEqcwbebWyJavCvFaeaGH
         CbSQ==
X-Forwarded-Encrypted: i=1; AL+hErHw6AkAR8tNkSleaMRSoKq3WOZOrpciIdNEkuFh/Kf9MjdOB8yrJTmZ6HNlKjK7gKpV56KVW/tSBGxJhhA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkqa2fYnPZR26HzXEPMTvwANi6oBOU15BuvbJnTEyMxklZX/fF
	MSDKIWlV5LtbbQoqXjEf8+U4VdFfdOiouTBBneVequqJ9Nnix9+59xX+oQigbaYJTIyF
X-Gm-Gg: AZFdTZfu660TJHYmPmgYEofyh34BxCLtZZ6G54dAAOAzAdwFbnsjxi42kIcEEasE78a
	YZdbpcGoMdkutyNp/fBypAS1qixK8t07JqKu1Sij7DbWV3lG7Y7RJt4V5PKZhuDFCIvvpTAvyBl
	xFcNC6+0dbYPHnsFSsIcfY+G0PLMCTG6UhkMOFVLFl/T27KqQU6M08330VPH/RgIapvte9pux6h
	W96zntrBHCrVEykBqZuJ4fG+qyoW/MpGM8m3CPBMPW45R0dDkBEj9E2q992w/N+XGEq7K1XVUro
	QuXjX0BUZH9NBpo5bBzbzb7V0tG/g6bnqIZSxY7SQ2npQVCchj9qNx0GcZRfJPT2SBmmX5xYyG2
	AwTRp05BSFmXDW2LCgvpifk7JdTXrMNiCU7uy/F2sB28HMNAXhJC9lu0NbGs/jjagiexvaYHvmz
	g2buwgw18sdxn7/MSdOg2j7sS5vLE9khP7vPvujeRJohNA5e5Ha4yI5bMAw2TMeXtpyz/bZrDab
	xvK/I3vL+YVWl2sQhl5OVM1Ev+GywUwErAJhdnWa62W2iZhIhh9BF5JezBMW7VOp58INmnIE9ww
	y/Pusohtu1RspTJWFHYNloRs+q6OTEWIUUcGveMIofFhug==
X-Received: by 2002:a17:90b:4b89:b0:3bb:aac9:f8ad with SMTP id 98e67ed59e1d1-3bbbaf8e6admr4846972a91.7.1798033039214;
        Wed, 23 Dec 2026 05:37:19 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b092c858sm22531035a91.15.2026.12.23.05.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:37:18 -0800 (PST)
From: Piyus Kedia <piyus@presceralabs.ai>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Cc: Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Martin Willi <martin@strongswan.org>
Subject: [PATCH ipsec] esp: fix KMSAN: kernel-infoleak in XFRM_MSG_MAPPING
Date: Wed, 23 Dec 2026 13:37:12 +0000
Message-ID: <20261223133712.1709824-1-piyus@presceralabs.ai>
X-Mailer: git-send-email 2.53.0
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

When the source address or port of a UDP-encapsulated ESP packet
changes, esp_input_done2() reports the new address with
km_new_mapping(). It passes a stack xfrm_address_t with only the
4-byte a4 member set. build_mapping() copies all 16 bytes of it into
the XFRM_MSG_MAPPING message, so 12 bytes of uninitialized stack go to
every XFRMNLGRP_MAPPING listener.

  BUG: KMSAN: kernel-infoleak in _copy_to_iter
   skb_copy_datagram_iter (net/core/datagram.c:535)
   netlink_recvmsg (net/netlink/af_netlink.c:1984)
  Uninit was stored to memory at:
   build_mapping (net/xfrm/xfrm_user.c:4631)
   xfrm_send_mapping (net/xfrm/xfrm_user.c:4658)
   km_new_mapping (net/xfrm/xfrm_state.c:3038)
   esp_input_done2 (net/ipv4/esp4.c:771)
  Local variable ipaddr created at:
   esp_input_done2 (net/ipv4/esp4.c:768)
  Bytes 64-75 of 80 are uninitialized

A user who can create user and network namespaces can set this up and
read the bytes: one ESP-in-UDP SA, a listener, and a packet sent from
another port. In one of our runs 8 of the 12 bytes were a kernel heap
address.

Clear the address before setting a4. esp6_input_done2() copies all 16
bytes and is not affected.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 3a2dfbe8acb1 ("xfrm: Notify changes in UDP encapsulation via netlink")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@presceralabs.ai>
---
Tested with KMSAN on ipsec/master 40f7f1195869, 3 runs per kernel, two
of them as uid 65534 in unshare -Ur -n.  Before the fix each of the 12
mapping messages carried stack bytes and got a report; after it those
bytes were zero and nothing was reported.  Reproducer available on
request.

 net/ipv4/esp4.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/ipv4/esp4.c b/net/ipv4/esp4.c
index 1bb7c4b24cc6..9f7d63b22d19 100644
--- a/net/ipv4/esp4.c
+++ b/net/ipv4/esp4.c
@@ -767,6 +767,7 @@ int esp_input_done2(struct sk_buff *skb, int err)
 		    source != encap->encap_sport) {
 			xfrm_address_t ipaddr;
 
+			memset(&ipaddr, 0, sizeof(ipaddr));
 			ipaddr.a4 = iph->saddr;
 			km_new_mapping(x, &ipaddr, source);
 
-- 
2.53.0

