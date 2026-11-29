Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916490;
	b=u5MAo6TCJbCmtP4KdPWyugSxMRh7MGiyMkwinTmEYhfYo5wgSeIpGDe8EunYSCwKE4pE
	 cp63TNJpiZTnfSxNFqInQTGXSRrfdxC7DfiwObFphBqtB39H5iQDex1ur30pp20xve1im
	 0VMPhWRTdpsYA3Uybis7H36hOnq6Csr9V2VzCKBPpteZMy6RrAMKyampWMHHhe4vDZD5J
	 FHt3tKns+BVbq56Pxx/aTChBC2RxIGVig5QcuLMHvIS6tWufXwNC2bO3gDvLYP5tzKtA9
	 bu/PW6XnO+cZ9RYgs8+K0GnRl0c+BWV9duLnZzzgRwGUyKDmq/ttngO63vB88NJVjEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DgJKiJ90pgmu/dGPYD5URv0yZ71aPUA5/BOulyoiX8Q=;
	b=wAHlnl8tZEA24+cE/4EX/o7nStnAZSdX8Uc0WJwiru2fDgBiRl244J/hma7kYX+yzbah
	 QNGKv92wNjPQZA8szq7y6LOFgbCo94YKiYaWTO0wE9EIs2dPVyKfP0ZnuO4obqdoiRDqj
	 dmYa/JA4GfhOhaQ0BW2z8q26Iay2gLFMW/7cR6v5A3eKx3gN8cneDKjrh76tTHRuwtoXC
	 D4WYZepXZIWXB0aWL1az3JpNfqupcwoAHFYEh+XX30pZUDXeT008CIZWRxV0AYfXMc9NR
	 yXVvualnA7L8d1eZagLaGNTQgyBh7r1BO57++nF2gye4HdmSXVff+4ilJXtjiLnQBbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJ1xVER2;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 390CD606A33B
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 390CD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJ1xVER2
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-93f22a8515eso793790785a.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:41:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916489; x=1796521289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DgJKiJ90pgmu/dGPYD5URv0yZ71aPUA5/BOulyoiX8Q=;
        b=MJ1xVER29eU+dCxVNTRMoA8ttQY1WSr1lvAMavXs0qLJJLjv+NqAKlLaWYii/xYsEI
         uDYqYBu7LOwc2iI33Z6aD4j4DfKOH7jDyXK643CdLyy9Z15BjaVb20oQHoCRjumGHb2O
         3sb7kOrzBsq4YZ7q1KW/430wFytSuuu1x0fd54ysuXBxxSWzw4/bCDvzc0ZEtGHcC/WA
         Zu8SJF8r84JXWkkFlhRUxOUIES3A1qx3lR5f2fasOf9SxUVOqWCoKrD51ZZWf+wZJ7T1
         LDTB54Vks6u+cSoU1AFVf6KuUHyS9V8E5miyC8oJWyUWW/bbM9991mTKc4oUPxP2D8D+
         2wUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916489; x=1796521289;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DgJKiJ90pgmu/dGPYD5URv0yZ71aPUA5/BOulyoiX8Q=;
        b=YwXklSEwOasTPlJqnXHnPYExB8gdjPeLgwjtwoY1LrjFQd5FuElbhz+AY5T4pWrmEy
         zStsX1g6rpMdaGBnqt/jF5gDDaYtQlCYUPcQbn0KAeipRkrwOrTb92La8oGkWSX4xwWR
         7hK8ofbTKw5IP+eeHmwZ+5LdIK2aE2cKqJxRP9fLlUtTHLHQ7z2Q93QFEoex1i8srg+S
         Vlu390gqr/WfiRuGE54NFIii91Cei4qd/5vGq6YMAqTRDT10I7iZU1XyLQuk6nPeQB4X
         S3ZkVIs4c3vYVavtz372CjqrQD1liGO04HdqEq87RudBbkgyAPqtJLZraprDEdQHc1Im
         Xc2w==
X-Forwarded-Encrypted: i=1; AL+hErFLpR76zEO8Grp614Mz4Ek7/g877HFrR2KJHto3+9aFI1vsrFZnnR6N85cJsptp76JP7GQZmD+bBUEH72c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vD2SgPSwz8+O8d2rejPSJ08+AQKSvy7C+0uhWNW7lai+bCTA8
	3O9J1jAoXKd/dUPXx38Ojpq2RgwPmWpnWTgtymrCs/4hCC5pruvtdJJw
X-Gm-Gg: AZFdTZcg/Rse88ILULIa2caUK4W1iPRbDFcQfQhmeZlli+gZ+10DIrSS/Eh+bmAuhD1
	Rn+6eb+16SEb4ljN/fU6vpDCSL83sauacd43Em/4PnGt83g51ppawfEeBV13sQbWHunKwOs0FFi
	WOFeLHL5XyOaMCCQEolI319qeEHajRD0B45b4GrLZXYVa6o3eexF6iiG++HjJkBR0M/qqex4Ohs
	K9TBI/iagST4qFOkWplfuzvUc1WSzeapP2UOXiWsCxfYNKLTQIIDtB+P5wPfaE432+nzJSc/1/S
	gARww2IzsnEBXPPLdFr+QBBjl3CN7vROGgu+RvL26hHAy3rO5Yv1LOgsWYwNu+sQ72BPfLLS4fN
	aTUih87pgxq5FpJnOEYTMgeddwGrBI12HNSiT4qG6E6dNJmJyChpN5+PFbO6Krf7G4Tp09km5di
	bsm/78Rq4C55Ozmu8VFgEc3ZNk5un4fp3JqBsRR3EgNQKhguekngKFdKolYx+Uc/GyXS0YmJfET
	LL8bOaw7HdbL3THeW6x/gvOi+QaNayKv+TBQ6R6xPeTZx6IBH3LEHFSM8bbhEC3+cbvPEzh3YN+
	VGW9jzyVBnP6EsaZq7EjexvldITXwwWGLwFgeOuqXR1FmcxuMoEvS+Nfpy5DNs7XOiYqs9NDruG
	BwNOH
X-Received: by 2002:a05:620a:2988:b0:93e:c12c:f11f with SMTP id af79cd13be357-949bab3a1edmr5338186585a.75.1795916488983;
        Sat, 28 Nov 2026 17:41:28 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a2806dsm251415066d6.45.2026.11.28.17.41.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:28 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] namei: drop the stale parent parameter from the end_removing kernel-doc
Date: Sun, 29 Nov 2026 04:41:26 +0300
Message-ID: <20261129014126.57380-1-ndokutovich@gmail.com>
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

end_removing() takes only @child; there is no @parent argument.  The
child returned by start_removing() already carries what the function
needs.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/namei.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/include/linux/namei.h b/include/linux/namei.h
index c4436e5c2ba6..09868fda71ab 100644
--- a/include/linux/namei.h
+++ b/include/linux/namei.h
@@ -146,7 +146,6 @@ static inline struct dentry *end_creating_keep(struct dentry *child)
 /**
  * end_removing - finish action started with start_removing
  * @child:  dentry returned by start_removing()
- * @parent: dentry given to start_removing()
  *
  * Unlock and release the child.
  *
-- 
2.43.0

