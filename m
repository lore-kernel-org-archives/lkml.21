Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650683;
	b=35KwGOdJ5FqvFq8PTT1YxxkF8rttRj+54w/Tca1aGwsrKllH/iUAUeAOEO1o2Tubj2eA
	 P9NqMurfL9bQ32Ai0He4FEfgewacyVzApadzZnrkoG5WU6tQgRPX6Rb2cTQC6ggxGztN+
	 i6PQteb3zKodGNJcrKHpsRmgFS+xR0HQg98DdffAT9QUGeLbhmAJtfnzuVIMdd54j/MYL
	 dWtEZRof1Sf5uWzYV3eZdGapfYx58P5a7WBSvbF+sjS9m7Zi4ut7MFLhYZ0K6UD+VrJB+
	 3/1mRQcm3vzefcHrT8embdKYBN2UOV3QfvwUQiJvo86eF/Va5EcMuRD7HBFQ3JAqLXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2hM9GF0an73Z/b/R4o+XAjkFDKto4/PnnaHZQxGIp/Y=;
	b=nhXnLgnsAYovTQfZn/HHFMZFB3wsMkoZyItFyYAHknjIvj1rbVpsDZpufWq8bwf+/cUG
	 FpXds4a/UYBzB0IP/hCok1joSF4FtGyRqOe8RKlO3IsL74BZatI3WmSjsMJ3sjor9fCP4
	 4DcG5qJHZg8oIY3sXe1C/x5e7ZcEQVwZ2krAQAyoh6P9fA/TbtULkud75KkKuD2Phf6Lk
	 YIHPESuDVslveWnbK0LyImj4ZOdtfr4iCF6lLu/Azl+LXEG+zvlFx1TBd89GS2MayGxVR
	 neYR5LD+TL/eS+Pq238d9lfCKnrts9CkLIUOV2z1U65Vn7DwvPSnWqh1/5rt87agKBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSaU8J0f;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9471606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9471606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSaU8J0f
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f13c94e364so3360279f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:11:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798650681; x=1799255481; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2hM9GF0an73Z/b/R4o+XAjkFDKto4/PnnaHZQxGIp/Y=;
        b=GSaU8J0fqU9xGDg9LnJFkCOusYRqB1xMw39j9hls6IQDKG4bpMQ+xqJyjCp4yJEkLo
         LusR60nYQBtXJRYWctRIxf7/3FNak89vHh1jUXnvdtVd+wgTQUKijqDMJV1aw/Yd+j6a
         KtTrgUT3s3RylYafgwp4u+fteXRwQBYY0GICHGRzX81lA+VdTbbpJPytx/OUQWRKG1H2
         JB/hLtpT49RpUPNgeXB3QGCYyOa/nyaiSAsDtvNeBWTRooMSCtwHeuUW70BXdX6R8+KR
         x+iN0VkI0vSCFFicLZC+2sfq2LlBqcHsV6ZzKAC9AkXpVl9qjGIuyUsFPLyU8dleYxzk
         t2vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798650681; x=1799255481;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2hM9GF0an73Z/b/R4o+XAjkFDKto4/PnnaHZQxGIp/Y=;
        b=O/EnhL/GSLw16ilQlxBIMSxZxZ/D22ubI+zl3UGOSpMNmuXMquLqc4wuJsRDUFNIfs
         /2vUr3OlZoSN9P/6QT/l3+1vRjr0/vSmaK7MpUizGI1flkhbF+z5qzd4uh/9OjfZV1Fn
         C38Bg9KJtdR2WEq7oYWyVRfM7sKxYxz/wfLxGr6r34XcbKUStucyHRjUFeXiQ7T2uZ/E
         EQDDJJWXYw66BKYQseavtMoj3pmGkzvLH+vZoeypDW2egApL/DxutLZo/XmAZxf77Yqa
         Wj3nudykKu2fNLw8Yc4EIEw/TRYlcy6X8ujDjPUv8OMW81MZ3dXhS+FfUzwDnN5uu85H
         XCQA==
X-Forwarded-Encrypted: i=1; AL+hErHpVtnxUNJutI/KDqS4ChkMQi6+cI5QQLudvi7Y7JC6hOROJFFjUfNavrygoArTMoE8KhoXAzkGZdYM8BA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkoBxLLsxCqQMqioDnOjRC5ZP5SrwJtiquog87Cx5dLuCznais
	HI5M0IGfzjIJT8FPWHrfQ5NvELWALkS7Sr+80mChlRgl70/o1QAfEy4JPc1PMA==
X-Gm-Gg: AZFdTZdqAH1J8E2J/SnXAWjpXfgrgpD4WyLmtIFLYdjIur2YCNJbXi3vpbSyB3I2wiF
	2vXoj+wUjH/2lqH02WTyuIPi/qkB5zKCTb3/ynatdNZhAugAizzY3F6GlfEZPdHm5gvd8s5Rz1F
	cHl5GuObiScoFOszUdSckMwAkc7f2mKsF0KfCiqGTY8BbkQBoDPx7ingmxfAhktKBUFSEuUYzRa
	Hq/Eft/20WdhbSPqh+mnxc7YiU1juyYNfTaUtS21vnmB998vOWow0E08D77uWO0R82ooBwFtL1t
	0B8RK+23FmACdo+VUyVZ0lR1LIXapPfhpBfU32v/51UJKUh4f1vxLfUHcXztom9+jWTBEeRNhyq
	slaccLqCq1ced6zuGGXPhjRHfKCk59Cj2G5jDmsQE+WB2/fMMeUOazvMNt4QrkkNVs/XmPROTAh
	efurwZMZuSsKbUlL4A3hsOgQWbrLjQYd2rzYSEWwggMYOuyhuth78zMjJTT4Y52iCbxTNS2wV3H
	G0Aa0U4t1QC5FH5XSAAqn73dyCioefyNp5UX7UmTX8gACcvQ/LNXJ3L2ts1IcKF5Gk3TN+fT1Rg
	lNBfiGySj2dzT0mO2iCzQUHMGY+yeLIHeF+9TVnvY2I4agtqzgPrYTq0iVQ6Gje+w5hd9aLCuAV
	/iGX3qokUYxv1WL/hteNCH2ZcSavtu7ODLiGTs7YhmdjwWsfwlkjxAQ9zUyQtkIgQn91nAir2dM
	633eUwZBcj0v0SfoVA432gsCthFtQ8qD5D2wp/P2rE/QfkW5tNAvBf8o3t911p/uSXF7Raw4CWU
	muxdQjCQmpCftMFK9zg3fUYxvojrJMV+TSNTQ==
X-Received: by 2002:adf:e312:0:b0:48e:6f76:de9d with SMTP id ffacd0b85a97d-4effe7bde30mr33046563f8f.46.1798650681301;
        Wed, 30 Dec 2026 09:11:21 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-5e05-01f1-fc31-fa3e.rev.sfr.net. [2a02:8434:fda5:4201:5e05:1f1:fc31:fa3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm61230822f8f.54.2026.12.30.09.11.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:11:20 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] tools/bootconfig: Fix tracing settings export and replay
Date: Wed, 30 Dec 2026 18:10:32 +0100
Message-ID: <cover.1798650634.git.edumucelli@gmail.com>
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

Hi Masami,

Thanks for picking up the replay fixes. I found three more issues while
testing the bootconfig tracing export and replay scripts.

1. Parse the config before --init resets tracing so a syntax error
   leaves the trace buffer and event settings intact.
2. Warn and omit the buffer size when per-CPU sizes differ. Bootconfig
   has one buffer size per instance, and the exported XKB value causes
   replay to fail with EINVAL.
3. Identify tracefs and debugfs by filesystem type. A tmpfs mount named
   tracefs-cache can otherwise be picked up before the real tracefs.

I reproduced all three issues against live tracefs in an Ubuntu
7.0.0-48-generic guest and tested each fix there. The combined series
passed 16 focused checks across Dash and Bash in POSIX mode on
bootconfig/core.

Happy New Year!

Thanks,
Eduardo

Eduardo Mucelli Rezende Oliveira (3):
  tools/bootconfig: Parse the config before resetting tracefs
  tools/bootconfig: Skip unequal per-CPU buffer sizes on export
  tools/bootconfig: Find tracefs and debugfs by mount type

 tools/bootconfig/scripts/bconf2ftrace.sh | 17 +++++++++--------
 tools/bootconfig/scripts/ftrace2bconf.sh | 19 ++++++++++++-------
 2 files changed, 21 insertions(+), 15 deletions(-)


base-commit: 0a531c2795b3a8cf6e3c0c59d832409d417445cb
-- 
2.53.0

