Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916471;
	b=TnkHNuc+3yACj6ZvzlTVpBTvE+Fa+hUS/hZkEEL6eTg+tWfpxTXIugQIPXkIp3c3C68x
	 zvBSsIs9vzs60QdUmPtRH41gEPfkehyhMBG4MlrgJTAPpbpITpryq0BK6OLy3bwmpcqNc
	 e045D+k56R3BW97GngeFCb3R0I3ClF9h0Kzc2LMH6LNuXfQN0TJBO/t6OB3OcZeGByOZg
	 6j99EXWfkbLhDpVpsvuurNNZu4iGTPsfesG62WJhPnk1VcHxTvdvsbdpDNpPx9/QO2NH3
	 kdUHMtSMTCk3bIKnJB9nSqO9g2r9s+M6qjWpKk/ZEEmgEDnK+jv3ctlj1fEe4OfCeFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aToYTOfyZ89ty7oaS9xHHC/iXydcNT7iNghHCfQTYZM=;
	b=i3JW6v6lVePuAs4sf63VyP4CsJ4y+xEsIsnHka52LS6jDyc0tqECf2sl0bxr3+/d2JV6
	 72IFcmuzXJC/3I4Q/Ms7x1q2HBAkKELGcEUM93eK6BF+kh5uw7Rm628TmpmGOs1XluSlG
	 P4B7+yuotfwrHNo5JprJ3PL3+fY6dqEvpQLkZ0IXGzyB9ubIaoy/obf5ar8rf8s4TiXnM
	 6EBPxMt2NldY0DMnFhE5qWiQiYwB+cfYisdtnpWwGZjyfF9Fr1csmrb8wc/PJmcUblqcZ
	 t8uz4dPzf77TFHgjouT1Tdk9Mu2Z3nABZctaT+34J82OfsifnA6AsgIxxTwNVFR2wqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OeS2R2b0;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BB3606A324
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1BB3606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OeS2R2b0
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55b8cd4e2abso95067291cf.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916469; x=1796521269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aToYTOfyZ89ty7oaS9xHHC/iXydcNT7iNghHCfQTYZM=;
        b=OeS2R2b0UpAMWrP84gIvu/ishf6Z18Wbuq6bRQTzjJPai7Ikh6fyz6r68gHC8PPU4X
         H2iBE+0agW6CZ/QOq1u2nYy6DwWalcRKrKeTLCtG+NlVvCRwMPlTwaX7GZW0IprWBaxf
         ifMY+lAAImjx40mA7W4dk/ZxS5aEKrWnuNlxXmNoGVs1cKn8rob8xT9m1ZUAOvipYZLd
         Q8oMB1SAcRrc1uQGHLe+ne/XPkx2Eo6HZGO40+qFPxhOCNjm+Zt4MlNR3wCDJFTnjwtW
         L/PseoZFOpErLmcLzZSDg+81y4un35fCtIF0NRa8EdlFPzxwnnuwwG5DI/B7aAy4Ubnr
         x+/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916469; x=1796521269;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aToYTOfyZ89ty7oaS9xHHC/iXydcNT7iNghHCfQTYZM=;
        b=fyOysusHpsIvaU38S2CPqeMgCeOS4KlidsWF4fv2Lj8rU1lgLVNPWG1XwTIZRigU6I
         TqM298RlmJcA8b3kMVaODjOZTqb6HtmzP/WLReSzM4CgaG5jnqLwswKLeB12pdMTFz2a
         krOf3Wozjbwb7FxjjeCU1Nj5SLWgm0RB921Xl5IediyWr5IDhuHYXjMxR9vBcC/owKpn
         o26V6fxpKmDNiA/73tQwE2Y1x8V/tJXNVUgrmzH/cfrkuzolPmD06V0kD6gM/apvSK+X
         Rg6P8M9UYmYo1jFGYmPLYRIPyqEmtjyLv9C1Cl78X5T/mJOGpBpfXfG2DJ0UivTVcHpA
         5O3w==
X-Forwarded-Encrypted: i=1; AL+hErF4fn47F/IA8jrZqVdfrDYP06T+89M1H99uPpDEubudomy6e1q4go+IQhjZek4fs+96JpEacvIalfI717Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ec2iFNSwcSydeiB4hNRh+VMeyX/k4fFmcvCWvEBfhuSPKHJzu
	CUA13krs0ppDCA6rnH/cQraQJARGkjqh7MIUDRkJtxyKntix6yELyb2w
X-Gm-Gg: AZFdTZdz/GwVlk+3CFL3b4VyDxpunx471Hbaf4O4zH7MVqi0YU65szuXyRYYgNSX7OS
	UZ613iOnBgFPH+7hKnmNytsHz/XucQs7W7lSSpa62ViNFGTmoIOBh83HRjgrf7umq2CA8yG84QJ
	SHvHwoLbv+jWttROto4rq3GDz/1JJwZRqgrwU81hFqsIRZVSpW7PIsiy2WnL1ApUSvmQvRq/Dxe
	H7yiG7LXay0UOXhlnpjwmqCB3Ial9ZsZyPRs2p8JOi8YIjV3gGR/S2aLsbFSg4p4aRYFLMzNUH5
	9Kei1ZlL/W/+4hYauXSvg9mAbgt8iYK4wxCCW7jUWXcwGSfBT7vXKlNdEtcGItEPfabmMSeUzXT
	zANkx8y+babCesJJTvcd5xsuhOCsI4DttSM/d8vXJGy8nFARRezPMJ9/fVskaNkI2z4y3sAkB7J
	nkCRMl+3p6Gawi/+NDsbrsvNOE3aFCoD1ycXr7fpfRHxCfW63c7IaLFvFT83zCWNfWuK5JfEdId
	92DsYlWv5M1iI7yezkLTWGZ367kXqfRTY4yGiFT2tvB0qGtKE8rkSoa4AVgBQLI/WVZow6t9VAO
	mB+1A8TN+wmDwn7YT8MPOuaYT11W9uCPEGfYm0TD4Bn79QrgwglGkcBmU/RinlTezBnELI5ExyU
	+9oFi
X-Received: by 2002:a05:622a:1f09:b0:54d:812b:ac2 with SMTP id d75a77b69052e-55ddbaf14a6mr72382661cf.28.1795916469519;
        Sat, 28 Nov 2026 17:41:09 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7887bec2sm245599711cf.22.2026.11.28.17.41.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:08 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] f2fs: reference F2FS_IOC_SHUTDOWN in the going-down flags comment
Date: Sun, 29 Nov 2026 04:41:06 +0300
Message-ID: <20261129014106.57296-1-ndokutovich@gmail.com>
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

The comment above the F2FS_GOING_DOWN_* flags claims they are used by
FS_IOC_GOINGDOWN.  There is no such ioctl: the flags are consumed by
F2FS_IOC_SHUTDOWN, which shares the _IOR('X', 125, __u32) encoding with
the generic FS_IOC_SHUTDOWN, while XFS_IOC_GOINGDOWN is the XFS ioctl
the line above refers to.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/uapi/linux/f2fs.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/uapi/linux/f2fs.h b/include/uapi/linux/f2fs.h
index 4409ada2fecb..f0a885ccde1f 100644
--- a/include/uapi/linux/f2fs.h
+++ b/include/uapi/linux/f2fs.h
@@ -51,7 +51,7 @@
 
 /*
  * should be same as XFS_IOC_GOINGDOWN.
- * Flags for going down operation used by FS_IOC_GOINGDOWN
+ * Flags for going down operation used by F2FS_IOC_SHUTDOWN
  */
 #define F2FS_IOC_SHUTDOWN	_IOR('X', 125, __u32)	/* Shutdown */
 #define F2FS_GOING_DOWN_FULLSYNC	0x0	/* going down with full sync */
-- 
2.43.0

