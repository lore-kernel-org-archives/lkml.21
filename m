Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410149;
	b=NquG8A0EqnnCsDOG1a/WZd8q85bucqcbLD1goMgWsP5XbhQOTkke8mcMWLbNjxI901L4
	 5afGUJDxAJDDZkhStSpbIioIY6TEBCWtces8xM4VbmyJUTjKH8lrOrdKjsSAnmnt3+a+7
	 1rYbpCRxigIUEDNPRNHQY5lD78oDHVvrXEyCGf69Oq8MHMtZbyBWSE3BkoCi7Yqn7wBSX
	 SNgjtrtRqoD08nb7th0CH0f4cEcbbmEgJ9CfLroZwyRi0xFR4FpGKACDyeA10RT2zyOgo
	 e52jW5p3xjlmDr//G/XFcHRbWHix2VdsKRfHmzAX/jyoWxIxyCw5Y/mu2+e9vssj9Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WYl/10tPdOJgxIo17Nul636eMu1KlM7XtH405i6h1+Q=;
	b=3TwwAYLr79APrMN4EQslsPfFaWG1YYMf20CeGjlGEf/0u3dyGxfY13IodIK0IrlPvSLP
	 ydii4YxWHnZYup36/Q+lktY0Et6GIGdHabp+mlTbnHmOufsYyNR41hv0YsWzM9ZOfNzFd
	 09BA2vJNuZDsYHeqSTbvnDRi5GWLL4v3HmUcyRdofXgEAYXSlCL5Qfr5WA1XXb4HK6beV
	 ccn+bd47OxNVHkgEANUnVpTC41LIUoLXejVddXpV1wv0tb844KxHnjsmfy4gxF3qdkaCh
	 /Z35EKFlMFrrL22bfo6+m/juXR/8hauri7e/dfwVvV69rNe4sZibH/TddHvrW0wofRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sa6tffx0;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 345F4606A333
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:49:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 345F4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sa6tffx0
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-170135e43c7so2605295c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:49:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410148; x=1797014948; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WYl/10tPdOJgxIo17Nul636eMu1KlM7XtH405i6h1+Q=;
        b=Sa6tffx0b8jbKonIjO+gQVFdHMxq9yECRkipd1L/4+edMVe41KyZ63rEdAogybEvas
         31CwA6eTN7oEJTgtq0sZg5tPmKagD/9oVIeuw4yzE8xxlkMLsQSxswAION+/lQMu47a/
         SJdkYzXiU9wHAQtrR6cdK56bjMZL2lmWxu30Pw4qmDaqKpCJZdWthuiGqWTYDcCtaUPU
         mUFrKHmjiKdJZ3MXfe8PpupilumFEq0BqcietjCW9UJsazd/5V2PKNvPUB5rR7wmkDLG
         fvy6q1WxKIiStZ35nF7EsD3v/ftX+B5MeEsIu1nJ6ikuC9MKVKIh6qDwBYxnrYCsTLW5
         XInw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410148; x=1797014948;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WYl/10tPdOJgxIo17Nul636eMu1KlM7XtH405i6h1+Q=;
        b=IGkiN576WXYp+9kxkmJa/x4kXsjNQ8SXQnAIM9vFzGBio4ulBwBeKwfbnD8wuUxufy
         7FSLd4UEwVte/0RaZln/peGwsGxgKxo5ff+MCrccAfkeIYVQIoFBgQvjEBFqGzFriIOo
         7UgFqTWIJhlspmMm3P5BsV9lcfO40Fg/MO3JkLdRZAA+3/y4EGbV8wgFlu+fJCMJ6t74
         e08i2X0yKWFGHf/3A5t2Q4ky+990MmfLST/r2677OvEljJ7TYmp+HlBWP6iMJb4Imnpp
         lB3qW06TJd2XDrVnXyI3pTuiOYqdpD36fylbJB1+9f39HgWJ2kK5okXmwLeN6D1UJCIn
         38cQ==
X-Forwarded-Encrypted: i=1; AL+hErG79/frWZ4N0JgKAujD6Cjr2n7y/ngpQ6Kco+RjFEFtiaZKeIapBxxWy/4+coQPo7T3vAkAIPRuukELtqo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+q7aiU3Wv8snFzd6JahuI7COkQ/lXL6B+HAFHs9voZWhziH/s4
	FtnSdZc6yCTvAizlm1FcofjB07olUWphglg5kppzQDIyN2Kwo9RbiS5md9D+rePi
X-Gm-Gg: AZFdTZfw1FTunMeb/tB5neuiqThHPIZi5jGYfHYbcOfsiDL1Irhla2KD30JpY3m/DUI
	4NomQZnftYN9BnEf4++DhFBxemo2PXTx6hyYAhEhGj1HxzM/noVLwbhRcivZ6fTfEjs+7HNvtHq
	U35RKzmpa9RLbB65SHEXtcLedVUJEInnop60iGw14al8qgWWWecmMVreGnSQrOtMyCTbi3Mh354
	3KIsN3CSrbjEm0QEksEz/UDdC6Pr90C06fuQ8NZJnoY+Sayh+8yZ/ePOWVv+dx/jQe+dI/54Vil
	zrf9yT7IqVJM9lBpwh9NUfeUEo3/yUsLOQ9diOfe4bgvdz9rT0o8OA/1cTPQDGxx1YhLULo63jd
	fwUbJcxMad2yROnHnsSOP555HKLPySdefnMm+GGZWGyUhlhOVFnh3bFsabhR+bFDSYSICzbnL6L
	ymjb/c+LJ2r5J71Z/pysTPQ6SkbIpvA3niAiYvxj88lNOBX18pP3ZGJ8FUjGtq+nfZfI1L6Xsiw
	gt8qomPNqWSmk+dVuoQKZs3Ah6XCI/VOmzIQXUAxVFllE5U2zIaKSBSaCoyQfz3LvPwetPEvrRq
	lu21mLyDcns4ZXny5AClgcSRICJY2AG9KqA1RlIDlEGv8Sr3K1ZZTKM+oPzAq7cFJKH3hQqJ6O5
	WlQ/Jqv1mT8gC
X-Received: by 2002:a05:7022:b0cd:b0:1b4:f5cb:ebe3 with SMTP id a92af1059eb24-1b5d97b9c0dmr1905828c88.16.1796410148399;
        Fri, 04 Dec 2026 10:49:08 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm10166434c88.0.2026.12.04.10.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:49:08 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net 2/2] ip6mr: Take mrt_lock when filling the output list of a new MFC entry
Date: Fri,  4 Dec 2026 10:48:41 -0800
Message-Id: <20261204184841.1686426-3-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204184841.1686426-1-praneethb2002@gmail.com>
References: <20261204184841.1686426-1-praneethb2002@gmail.com>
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

ip6mr_update_thresholds() reads mrt->maxvif and mrt->vif_table[] to
fill the output interface list of an MFC entry. Its comment says that it
is called under mrt_lock, which mif6_add() and mif6_delete() hold while
they change these fields. ip6mr_mfc_add() takes mrt_lock when it updates
an existing entry, but not when it fills a new one.

This was fine while MRT6_ADD_MFC held RTNL, like MRT6_ADD_MIF and
MRT6_DEL_MIF do. Since commit a4c98421720a ("ip6mr: Replace RTNL with a
dedicated mutex for MFC."), MRT6_ADD_MFC holds only
net->ipv6.mfc_mutex, which the MIF updates do not take. A new entry can
then be filled from a MIF table that changes during the scan, and its
output list may match no MIF configuration that ever existed. Traffic
for the group is then dropped, or later forwarded through a MIF index
that was reused.

Take mrt_lock around ip6mr_update_thresholds() for a new entry too.

This was discovered by a static analysis tool: Clang context analysis
checking the locking rule in the comment of the IPv4 twin,
ipmr_update_thresholds() (an LLM was used to turn the comment into a
rule); the IPv6 path was then found by code inspection. The issue was
not triggered, and the fix was only build-tested.

Fixes: a4c98421720a ("ip6mr: Replace RTNL with a dedicated mutex for MFC.")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by a compiler-based check, part of research at UCSB SecLab.
    The locking rule stated in the kernel-doc comment of the called function
    was turned into a Clang context-analysis requirement (__must_hold) on that
    function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
    caller. An LLM was used only to turn the comment into a machine-readable
    rule; the report itself comes from the compiler. The patch and changelog
    were drafted with Claude Opus 5.5. I reviewed the patch and take
    responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64, clang 23,
    allmodconfig). Not runtime-tested, and I have not observed the race
    myself.

 net/ipv6/ip6mr.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/ipv6/ip6mr.c b/net/ipv6/ip6mr.c
index abe2116704c5..cfd864c538a8 100644
--- a/net/ipv6/ip6mr.c
+++ b/net/ipv6/ip6mr.c
@@ -1524,7 +1524,9 @@ static int ip6mr_mfc_add(struct net *net, struct mr_table *mrt,
 	c->mf6c_origin = mfc->mf6cc_origin.sin6_addr;
 	c->mf6c_mcastgrp = mfc->mf6cc_mcastgrp.sin6_addr;
 	c->_c.mfc_parent = mfc->mf6cc_parent;
+	spin_lock(&mrt_lock);
 	ip6mr_update_thresholds(mrt, &c->_c, ttls);
+	spin_unlock(&mrt_lock);
 	if (!mrtsock)
 		c->_c.mfc_flags |= MFC_STATIC;
 
-- 
2.25.1

