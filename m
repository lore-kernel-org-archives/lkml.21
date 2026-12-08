Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753939;
	b=1eYYVU5nXDyEdlmr/K0/KGeAytBE4l7FHtrjH6CyH/7Wpkyr5spSiM5YIHw6okVCeZoT
	 CNrjhc8PcRp4JQqOyx6GFaTbaMyVEC3NpwEhqv9vQS4v4y8QkJ+lDU/BDxB/g4fUSkc4R
	 NDLLZSx1+Nxp+nZvHzuAxbcrQjoFUbbgloG1Dl/XsOYNqZlw2b4tknrnapCyKSgV8nMen
	 g8gq+TVn9z2dbK7CXiSiTMCeSQkPL7nFNrqMRt6JUELZ34ajpMnOXlx1XRSphkEKcDUlu
	 1u9F/dtM6oq4dXCt8cBe4y/IBiTZ4LtFSr5pIX+hbN0lDbsdCQC5jaqs1MIeYul+Q6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aNfTwZAm/pJYSWr+S7sun52vIifc2bKKzx3tCJXCxxQ=;
	b=JN2wfWz27IoIiq8f3HXIGzqOD7pL4tX2Yj8lX7fny6HnmgQVIVxfY9fOPmzCzK7iroQv
	 SWXSe9IVUWC2aPqyt5B5NZGSODW7tt59ic853CU8snbFZ6FPtUsdYPo5CkywhOH+p0cMq
	 fpRevAf5Q49X6yDngGXzS05CHC8Eb/oqYnnAulJFpXo840jxPXRO7u/GWe/iLuX4BIUbD
	 sIJAuiHaTatOM1wSTGFDarZIDuh6RTkr0XPr1jKrnKwvXpjHNJ5ofnfXjJnQfBQw9v7kS
	 RMsoY91am4nPNrH+8OeGlReFZt/myvuRKZSKBnABEg2qJUm5j83GwAgrf78BvCdjB4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GH9YrE3P;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81278606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81278606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GH9YrE3P
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a2af4c8d00so130859c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753939; x=1797358739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aNfTwZAm/pJYSWr+S7sun52vIifc2bKKzx3tCJXCxxQ=;
        b=GH9YrE3PIwbYeKJ7I8F9k5FyY4c2e3to5rzEe/KFiuwCJMX0jYx2aIpX9DoRjaK9D5
         zVBDM7BCJecDYo4ePurauLyKebwBIwR4GvMNc9orhldbffH6l/z3L+FMoI2+hleaaZVI
         rgP/XzmewL7VqbI5NW3khzTscWomfotr9Lbw4dpishkgcrBOEVPVwl1eLHSb+8PELWHt
         wwntlKx+3ZtNKxmqr28PwLR6Gz+6H9/BODn0eJ94nflEwqNEFRJtXvW9FA/lbGThd1Dx
         KHZJZGo9gq1C7ZTISgYWUFd82vVt3ZSU7ntQBQVLDZHzyTqsp55fyonAhXUow4u76AIY
         ZC9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753939; x=1797358739;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aNfTwZAm/pJYSWr+S7sun52vIifc2bKKzx3tCJXCxxQ=;
        b=BumqtfXQvz8Gsot5KPdGNRaU+QA6yelIHuBCgenhiMgb9EVCj6Pl6wi2gRt6xSd+0H
         wxkzFg6IaIrCXPurwMewC6g4Djf9a3wXgynLqG4sm/vN79vdfefcXsTivjtTLtIm8Gk/
         UddBSgjhl/Ag7JzGqLHbnqqXrV2+LLqSw7Fra3tiRjH1dDZFYVu8LyMUzljAwrc+cNSK
         ZJAoLIrdauQoLxNY12HhNDwi0dAY9CNrKKwV91PejyPpRtHc9ssPK4kkD3SM96UBdhGx
         WYv3iLSMFJFywLqhOxPsBoYG+zGmk1rcrXGg+tpg11HGaShQJXU9ELx9QstIOpJeNWJW
         BI8A==
X-Forwarded-Encrypted: i=1; AL+hErFqSpCmkJKSr6IHgnKdFqDQZzzO1GRh/zuKTNK+ZfmFO9IA8m6Wt+z5c4fFCpY6sP2uN5e34Kk2RAJ645c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jsP4LxZEZDCMCJz8G83/W/57ph1pI3SJLBfHZje1nUIh/W2iP
	BGkkAF0Eg1W9puaf0I/ubT6AyYHompzbzt19srkIVIRhpkRSb9QNuv1m
X-Gm-Gg: AZFdTZdvgpgy5wCG34fLVpDiEecF/Lyf6PUyUtGd3yxN/KROWQl/ZrdzQSEBmRwNRAB
	TR1BqmYG2yHspUglS0nVt/2BoC3II0jLOhJfCY3FOyRvlkOHiCIIKir6MLqEjrklbJEC4TDqVaY
	Jc27zNUfXIAWCxPdWOMykBFotAkjsIzSmVaEWQb7Pdiv2JGYATh91+L+ADSwbn2kaQLpnq12IG6
	YTSg/8YLwMvVtnIEL8SeG0t0ebj70Fz9k+iNmMBOJqJiDn1GnQkBBQIB30GmdpMVQ6JOnOIBRzA
	HgOsPKC4uxFzPpxbuwCt7u6kvZjpRYE769mCWiRLZjfiUOrvqTcSG1PwMq6HumEHPtigpFc9R74
	sMj5qUxkl2JYP2DrVqkZSUvUyOFbxonyzWE26N942QBmkeVs4uIrx3vnF2KopuGWX2V48FrdULw
	yelS32u+fxsV31FfO7ZJb+SSF3BipMiVxVJhisE2KD6JwzXWCKylprhKmTqM264+DvJ7X8t6GEN
	cdjNl+5BGkicr0Cafeu7Gn5jTmHaKcUxPQQZg24DIeJdww0aEDFqbl/2paiE3PwE+1xaPIRpu0+
	vNzoD31NuM1DXusJfvUiWDl5sNVyZBh8xFm8PZYAIUcQcdE7XajcpMYrnnqyEXsELrY=
X-Received: by 2002:a05:7022:2398:b0:1b4:e533:ff50 with SMTP id a92af1059eb24-1b5d72397afmr21685835c88.40.1796753938468;
        Tue, 08 Dec 2026 10:18:58 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm171853c88.1.2026.12.08.10.18.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:18:58 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 1/2] ipmr: Take mrt_lock when filling the output list of a new MFC entry
Date: Tue,  8 Dec 2026 10:18:48 -0800
Message-Id: <20261208181849.4155628-2-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261208181849.4155628-1-praneethb2002@gmail.com>
References: <20261208181849.4155628-1-praneethb2002@gmail.com>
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

ipmr_update_thresholds() reads mrt->maxvif and mrt->vif_table[] to fill
the output interface list of an MFC entry. Its comment says that it is
called under mrt_lock, which vif_add() and vif_delete() hold while they
change these fields. ipmr_mfc_add() takes mrt_lock when it updates an
existing entry, but not when it fills a new one.

Since commit bddafc06ca5e ("ipmr: Don't hold RTNL for
ipmr_rtm_route()."), RTM_NEWROUTE for RTNL_FAMILY_IPMR holds only
net->ipv4.mfc_mutex, so the VIF table can change while a new entry is
filled. No harm is known to follow: an MFC entry can point to a deleted
or reused VIF index even with the lock held, because vif_delete() does
not update existing entries.

Take mrt_lock for a new entry too, so that both paths follow the
comment and match each other. The existing-entry path already takes it
in the same context.

This was found by a static analysis tool: Clang context analysis
checking the locking rule in the comment of ipmr_update_thresholds()
(an LLM was used to turn the comment into a rule).

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    Changes in v2:
    - Retargeted to net-next, as Ido Schimmel suggested: this is not a fix.
      No Fixes tag or Cc: stable, and the changelog no longer claims a bug.
    - Added Ido's Reviewed-by.
    
    This was found by a compiler-based check, part of research at UCSB SecLab.
    The locking rule stated in the kernel-doc comment of the called function
    was turned into a Clang context-analysis requirement (__must_hold) on that
    function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
    caller. An LLM was used only to turn the comment into a machine-readable
    rule; the report itself comes from the compiler. The patch and changelog
    were drafted with Claude Opus 5.5. I reviewed the patch and take
    responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64, clang 23) on
    next-20261204, and applies to net-next. Not runtime-tested.

 net/ipv4/ipmr.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/ipv4/ipmr.c b/net/ipv4/ipmr.c
index edb6038ce956..969d5fd9f053 100644
--- a/net/ipv4/ipmr.c
+++ b/net/ipv4/ipmr.c
@@ -1305,7 +1305,9 @@ static int ipmr_mfc_add(struct net *net, struct mr_table *mrt,
 	c->mfc_origin = mfc->mfcc_origin.s_addr;
 	c->mfc_mcastgrp = mfc->mfcc_mcastgrp.s_addr;
 	c->_c.mfc_parent = mfc->mfcc_parent;
+	spin_lock(&mrt_lock);
 	ipmr_update_thresholds(mrt, &c->_c, mfc->mfcc_ttls);
+	spin_unlock(&mrt_lock);
 	if (!mrtsock)
 		c->_c.mfc_flags |= MFC_STATIC;
 
-- 
2.25.1

