Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599567;
	b=VuW9Mc3l8mgUvi57gxtasLQ+b587/XQVjgZBr2hohm31oHZW7GA5cJgwWA2aVbIN/NbB
	 eVgCfdfJ5sJ4egMKcDXPuzaG6mwio1Oe64o1STNooUB8xV+SJjhEubNhSCeS0cUpYFmH+
	 pt5DwuwfHrTn0QcczrdVAFgm8/PRTvpaln1AaWtogVto0Nw9xnnQNRFS2p/1zh7Z8XBhd
	 MBmJwq+SP+N8ww0G2abnako2eTK5w7PaVvRiGeE239tO3aV09sLwyBheQ5GxtrW2zSif/
	 Ooi8oHhx5OeCljIpYid2ixO8chNGx7UmRYbcoxX+JWGBhusKPKaW/t404dK+jQlV+Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nmsUxd4fqvdAj7+lmgAKIP15bBYJkRhne7VupjG+TwI=;
	b=TJrqAQDkjOVDKyxi9ufCjdKdrrNn6qALmnYSWEd3J/lkuvkmtSaTe+4oFpK28QCAyuJ8
	 qU094lQt8W5E+D6GXGlCZVErkPeUv2hx+6WlfpLp5OqFjawhwMs95sV0Gd1mROmUkL0BE
	 6rFd0Qt8WM0qDvK12fqj66A7mrIU2BwttWNci5oTMEuQRe5RthTyE1psE/4Uu2wc/iYrn
	 scHu5wI5rJVrpl59tkC2RFC43Lb6QC+uxhilukDNGvymQgJ5GOZj4Ay708JmvJW7WhmYy
	 WyT6B17LktoNm8NK7jOots82CXYU8+lFBY4kCQGMXd2SBsk3OoI67SdNOUOVq/c3aww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=pfJY5ElZ;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71DB6606A683
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71DB6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=pfJY5ElZ
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b970c6b56eso912917a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797599564; x=1798204364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nmsUxd4fqvdAj7+lmgAKIP15bBYJkRhne7VupjG+TwI=;
        b=pfJY5ElZhnrbWxeFXO0nIay+w4EeIDwS3k5Xdxoxq2RAItQsXJQhZdHJ2at4qA84zj
         q7EiByikiXg306Nzq6lNMp3PYMzby7I7MiUyuRge4DNyvb1qXJQgXx4hEATGD1kK28hD
         mK0/rn7XEIrxbzDG7M1AqnmN7rtUcpGfshcAM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599564; x=1798204364;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nmsUxd4fqvdAj7+lmgAKIP15bBYJkRhne7VupjG+TwI=;
        b=Cl0BzS8eJ7AbEwKWRTyBv5O/3WFTtgt5itfEyNCxTm0CT7jCZ5xBkgDgp2ofxt3yyA
         syfWnlR47Qo9c0CllskFpKZ8N+XKpqxcczxoTxFFxf77p23oRm8D+7XtMyGtDv58yKnG
         BQ1hgkhwHUCQav0z6TLxnIYYhQ/7CCQiCNSnLMrnFCYcjqGSx7Ta+Mgi3pqb1ayZzpAb
         2tBgpzWT4z4lMEO5ZMYojNGGpGVJ8bSOCF09ZalW+bittrIwQ3TuK2mR4Oi/M0SfhWB+
         NP94TqD1WNQEa9OMyXqacxypgamwxajLjtaB1pStQMDygbW7/BUqjiU4UhGZXRkQCpVq
         Re3A==
X-Gm-Message-State: AB4q+uHtTYLzhlIQVW+ASO1lCFtvF5cjCgDOYA9OtXinwDYnughv2qv6
	6+qRo4JWR2kgDjnNOxoygP9UMyb3UUCEg+SKmHJfseIjhGJgnzbHxLtWCHgalnahkC8=
X-Gm-Gg: AZFdTZdeVd6fnAmEmYPB2OFCKKy1DQo4rKWPwJZXORTnhiry0qag0uOpHJQxPmrVh5X
	E2G18g/0/yGE+6+RU70mDm+eR1QRp39ZJjEnLNK22Ix8AGViOyren+wJI+crl0RdbvjwyzeL3N/
	qTeVHLBFsPRriQZqSQgIP6utC522kverqiCHSVAduCc1s1ZfIRHzz3P3Qjkj1XeGSyVdEjnYJap
	0Q25djrebXYy3SM4kozZO1YzNeyJ88+KYvTID/aGF0/xLUIilZ4CJ+jFblXN7bbFnuGaZ2PyfEj
	xLe62cz5hq72I8ugmvQojGu2Hty0jy7zmvX36hWuCmBbV2LVvlilXiGSaayO6cpRC5jCXj3AlN1
	EzOfjopAW3EcuG6yMUPp4Nkjg9+9gmIQP4lXjAfTOUNSx1/XGYAGFbsAmQClb3ypiyXaDslQym0
	SZombti7nmmAeBgU6j13F2UNW2kcjIYVOPx7EFpltQLQ9+cyb8NLh9drOUiMJlE1fmkuCTDECRX
	9OlWyo3cZz8c+8LrfXYFvU0pHBreXooQl1A6MpXUXET/dj7JyJ+GGPgtguKBdxwtj7ISqgRa2uB
	R5GhMacBS2cKe9kFjLoljAcQ6pEa13KrH7oxZ6vuLjlUJ6+AmkmaSILchQK9pi3eOib475HEFNk
	TlYujL7vTxOEp0hA=
X-Received: by 2002:a17:90b:48d0:b0:3b4:393:452a with SMTP id 98e67ed59e1d1-3b9701fbfdamr3618765a91.23.1797599563631;
        Fri, 18 Dec 2026 05:12:43 -0800 (PST)
Received: from shiro (p1780023-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.207.120.23])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm22493324a91.6.2026.12.18.05.12.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:12:43 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: w@1wt.eu,
	linux@weissschuh.net
Cc: linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>
Subject: [PATCH v6 0/2] Add fallocate()
Date: Fri, 18 Dec 2026 22:12:31 +0900
Message-ID: <20261218131233.89595-1-daniel@0x0f.com>
X-Mailer: git-send-email 2.55.0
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

Add fallocate().

Changes since v5:
- No change to the wrapper itself
- Some small tweaks to the test to address the issues that sashiko
  brought up. The complaint sashiko had about musl seems invalid
  as I built the test with musl locally without issue.

Changes since v4:

- Originally I was using statfs() and that is a whole can-o-worms
  on its own so this version doesn't use statfs(). The test should
  be safe even if the filesystem is not tmpfs because we don't attempt
  to allocate when checking the argument passing.

- The syscall wrapper uses __NOLIBC_BITS_PER_SYSCALL_ARG to work
  out if the argument split is needed.

Daniel Palmer (2):
  tools/nolibc: fcntl: Add fallocate()
  selftests/nolibc: Add a basic test for fallocate()

 tools/include/nolibc/fcntl.h                 | 24 +++++++
 tools/testing/selftests/nolibc/nolibc-test.c | 72 ++++++++++++++++++++
 2 files changed, 96 insertions(+)

-- 
2.55.0

