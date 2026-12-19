Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698418;
	b=2o81VGCUPO6j6R7SDAtyQe7e1k8DbkXm3MomKWAYIm2ej98h06E/S5wHNJ52gYHgxkO0
	 +1Z14RtxYdauLtgOHEpQHdyvUfxuiPBqhftMNkEzUVIkxtYVcMq2TkWC9guo0+K83H4y1
	 O2/5AR57FWZyknUj7+M7vdc42aZJLWJElTT+TcBMZ98xvKY164GcKm/K5xppodQ/PnSaI
	 gbtXATLm1ej+VXzEz5iGpXeLzgBECqSONCAwRfqXq4VhFb5AXycFXQ4jswWhlTjm5DhON
	 2nvoQX71HsPExRZbjDp/97mLgfsenGaxuBro9LZm8t2nAMlZqtp+LZRLRduXH0S2dpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yx+bzNqru5FcsjCup60mTT/hIMJ37AJzF9kHDqiqegw=;
	b=d08hmjYcNXgmyPtmJWYlOXt9JbVKG8dmCbAmuVAU39FFT0Ox4Hnn/IwULWWUM5octrSa
	 aWRPS9ueAfUWVVSIfjcaqEDGxeT1Df4IfT35C9Fg9PeTNoQslWHSnVMgmUWHxPYLqZcUy
	 by1mOJ1EOhTs+sq/KIvcH5c7BpSFWrTMdUpwBV0CrzHl4lqXsYDY8d/TqgpOezAnubW4a
	 Azy4fQ7r3G1LbnxLVvyX241sBGrpzpwd4yrV3RPjOLpQ6qQOFu6BXKI4QAE1/ZxyzDzgY
	 pluJwcvFT8S00gEodBveuOt6F39p7ZGZc9StoXUPt6kEk6x89xmAYxi9KaB5VXqCqGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z11yvTdZ;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517F2606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 517F2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z11yvTdZ
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b984e34ebaso1493652a91.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:40:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698418; x=1798303218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yx+bzNqru5FcsjCup60mTT/hIMJ37AJzF9kHDqiqegw=;
        b=Z11yvTdZWSZH7y/ZeW8ZFyXrybSeVwcaYatfJ2WwA2AwKTlnbZaJSBdMRjRK7ZF6Xi
         pPQXLHKNL2owNuE/E7HohsYsLCOfxyFnn2c/dlqq8Ms9ePatK4gjs0dGuaN136u38LQe
         /GVEDHL756QUpEP6qvtdDwOoznS2Hj5wqdut0BfO+8WOVJHT8fvKp/+Rko47yz+XVblz
         el9fQh4NQfk2zwGeQ9IhwlIpX5HU0/j73DEZUifuZP9xRiS7gULvzn9Xqmk2rMIaOeu+
         gs3XX0EHZdFk8RP0HNoPZ8x6/4fPjIMEtCUzCwJswO0NonAFVc6W9wOu7z7kiu44FggY
         qymw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698418; x=1798303218;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yx+bzNqru5FcsjCup60mTT/hIMJ37AJzF9kHDqiqegw=;
        b=hbejsY/qF+aZFLmwxDTnpPTpHmoj5F3bHoyJXkDOsspcypgz5Q/SMPFuYjfsmCAAuA
         RfBTZnID+v4RrT76KTZZ+19veknqVeXOiHMa/WAxYiuAk9l1lcE8nMBbGaWs9yCWe5/c
         Bh9fDmMuAaRjmb/P7yDSZFLdnV1lZiEU6w70X2ezrJtodM3dJtnJZkBxFhPql38haAjq
         lYJFXp1WEjYyDpjDxviVWqLYKMLbSOxHGvnCOP+3FgJQLv15jFKr24ZLAu2LZBO9bnYD
         aMB/SnvLhWWLFCFmqfFn7v2k2pbWy7LOZMtA0y8K88qT3SCTr9q9fVzk4V0iOdHIpLgs
         dl1A==
X-Forwarded-Encrypted: i=1; AL+hErElu3tKI0fL0LwiEV3zEAqFOJzjVWAupOk5cWFFS2nxG0zR7Z3EPqDXA0aKSlZ0z3+Hns+SmpN+h3feZDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdJaDjjMafOerwsSDrPusob0UeOTIYTSAhljCQt9Xa6v7lKYYN
	mmamRfSFaGiw3zFOiwf5zO5EPs7n7hcBT4HktsbLeXyVqIvgSyBTJqLo
X-Gm-Gg: AZFdTZeMQCBy9ewGf5HXNfMjbmgmjf8BJIFh2/Iu8GAVfvg/6owIZBgqGf0AmuRxg7T
	qmFr6AKrKlvJ275hYu+CiLM2FhLfwn0Rd0iXamZ17hrTOMOn3Eogu0FfIRd8IT6qOvo7GRPUZpZ
	pmvnOC7C/dq2kKclFwuWRlUjPai+Kr/K05CaiDoaF8mvVwnWQb++GRSCMGKjX3l9YFCPZ3ZjmTw
	lEitR2tqp8e6x674pYslSUKBtar7YdRBj4Bfkt94diBLZnRWqdN1BNX/XVJKaoTyKu6zZ+zfw1A
	1HwhT1yLxoTB6xpadUKB2mBWBL+RKM0F8hbZJsJ86bdb+TMj0A8V1BZhMq9xOsl73cvLlu8FodL
	0SZb+6vzY0ez2yfrWzq0HLCz05fz1Jdtl0aGOEBu8IixQggrrIHYnc1W/Akx1lPMbfhXW1LCDhI
	K6uzlleJVPcpXaNfAeN8hUe6vmpE3/2kLNPjyD8yc4JnTM7neV3QfOAaNuu4L1VtLTeIbOBAIiR
	SPI+3JlIf/qEBhr6DER0tgblnmT9sI/QBw6yhBfud0MV1KBFyTy4Qjg4UHUki8hgmNdXXHZseYF
	ewq+509cYhqi/j/5YyXzxGZ/t4hjWS8MQMbxvsuk5B1XrO3ezWQUjQgoJ+AeNZ9GGfyavQeYGx4
	=
X-Received: by 2002:a17:90b:55cf:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b9b4247180mr1655473a91.40.1797698417642;
        Sat, 19 Dec 2026 08:40:17 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41ce04826sm1918204a12.0.2026.12.19.08.40.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:40:17 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-afs@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 0/2] afs: fix rotation counter wrap and unchecked retry sleep
Date: Sun, 20 Dec 2026 00:40:10 +0800
Message-ID: <cover.1797697006.git.zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

This series fixes two bugs in fs/afs/rotate.c, based on afs-fixes
(d748d741920f):

  1. Avoid a 16-bit wrap of op->nr_iterations back to 0 after 65,536
     retries (which skips restart_from_beginning: and hits BUG() at
     start:) by testing !op->server_list for the initial call and
     widening nr_iterations to unsigned int.
  2. Check the return value of afs_sleep_and_retry() at the two
     remaining call sites in afs_select_fileserver() so an interrupted
     retry sleep exits via failed: instead of starting another
     iteration.

Both issues were reproduced on v7.4-rc5+ (d14d00a5fea1, with
CONFIG_AF_RXRPC_IPV6=y); patch 2 was runtime-tested against the
reproducer and both patches were compile-tested on afs-fixes
(d748d741920f) with KASAN and -Werror.

Zong Cao (2):
  afs: avoid 16-bit wrap of op->nr_iterations in afs_select_fileserver()
  afs: check afs_sleep_and_retry() return value in
    afs_select_fileserver()

 fs/afs/internal.h          | 2 +-
 fs/afs/rotate.c            | 8 +++++---
 include/trace/events/afs.h | 2 +-
 3 files changed, 7 insertions(+), 5 deletions(-)


base-commit: d748d741920fe3c6946aab70277cdab78736cf70
-- 
2.49.0

