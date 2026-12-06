Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598979;
	b=ri1+GT4cugfP3NtzgFN2SbE60ge5awmD94MQWXPBLQfOlFVn7d/6ylytdKmPhXYdVJxJ
	 G1EuJxNWJ4e3eIE7jlEHl9yoXGs6mmNiO1AywkGFGdgMZSF6arc7QnYB8bkeNkhl/GAYr
	 9AmpY8syR9KeBumJqGhvFpRWKa+EKq0PEQdw2c6er+MLW4Xohg3Fh0egUM4qkE403BPMX
	 RUGKbtUcg+lCfoyHTkVF4plP4+B6Zd1BXP/VgrWi/1B+avuA52FeF3xodC5Az1xjYQGI5
	 t/19Nho+Num407y4XR4oT1TgsLtN9Ye3sC4LIjEaAwAwgahCWra1BaGkNgEIlNL30dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8R/BhcqvbRV/jOY/ccIN9eL0G28QU74+JInswhVHA4Q=;
	b=HvikFqPnovQhTTO1dOeueVfvbgsIzSWnbS3Sl/NgN1BCUn9YfZEDI3v7sY5SM0FxyXH8
	 4386P4rXfQg3a+WiJArFOwZQgeo8lnVAFAI7Mv/Zs8dMWnMB1bIQu5kO590Y8mPTbCUQG
	 aJ1pndtZOBkB53Hmh5h405IsziEHFAbhI07VYWptfNM7AHZqQZjyg9uu5INWQKYZQ+bsx
	 U5G6lfT3iiWmiR0cyERzaW2d1Zp7Ka2Wx98T9wpoHELo47kwwBS5/jem7SAbwUIXCRQiK
	 KFmwoANSOvAHv45O0qSLWVuakY6X5oH8OavFaHzNNGUCgX8GXR1xZKBSlqugS5QUtAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVbn2Qf+;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216FE606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 216FE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVbn2Qf+
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so16466225e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796598977; x=1797203777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8R/BhcqvbRV/jOY/ccIN9eL0G28QU74+JInswhVHA4Q=;
        b=SVbn2Qf+kTBkq67WdaKVZ4k45BO2H7sOfTSfVmiAw4Oyq1Yub+x0sOzbiOJw5CBG70
         vzhxwP/QLycJ1/qO0m6iabkc68gFyROCDzPJjbiJqXIjmbdkmY+gN4f0vIaRlQvM74gL
         Q0DjoTDxOjnt0qeTEpgJhXXdOXNv/m7AbgBYWtyKBxyY+Hm9KlmfupAHc3RSU9bRprf4
         M33NU8G/pt1nnZV+XrFsVbPTwCAWQl3qR32Tp54yWneBRL9mvZDbh2b9jaLpGO/mZ50F
         kHTfE+Thel024ayJ2xVjkuinKReC0Ueqxn5qSsfkhdy1OESlpt4BhTemjRAgG957NyIw
         P0bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598977; x=1797203777;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8R/BhcqvbRV/jOY/ccIN9eL0G28QU74+JInswhVHA4Q=;
        b=YIoAvfAQ5VzWGTqRRHOy+yAk1KuL9BrVSMKqHv9FsVujUShGZ1Fi80isN0SsyiqrAV
         j0sp60EDD9N52cNm7dn4hfvey4XnKufzoy7vd6mvzYzXg5mizxv/29saMaitmjN18zk0
         eOhl0zjMgYAmI3TMhACTtMKzRWdOBG3f9UXw9tlrhPAndy947HOQif4rg4DGSstbbpP8
         lbOauaJPt79gIBgTtnMc/a9RIRgRMqCCEcoNapU5kFjlCaIPW1pqJx0UJrYYDX7a8hEg
         t5T7DEVbDq48JQAUry9tr0gt7AR+0iGyrTb8xVgTNUdR/gaYzsvEQZbUx6I3VCZLyl06
         IsVA==
X-Forwarded-Encrypted: i=1; AL+hErEQIxQO8RrJsqjj1kGXqQk7Z9PCJqEWYmQgcB6Bul3EZyDWk84hfmbuBqhVqB5dLDR6W+k8BulGBb03Zg8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ugQnZEk7I+Q1+ZzWhOwPhp8n4wgXFXIE1RkShsy+bBuoU++2B
	yomeoY9DYFHr4WZQOwz4YSASr2OcNRcTnDoj9cpqItTgpqiou8zHGfaEZYPIr1TK
X-Gm-Gg: AZFdTZfnyfKHn2XRecd8B4HaX+s5MRk8e17j7XzaYQCjjH6ocs37kuLC9w083eqO15n
	0+3HugUHNXOMNDFoyn4gkof2FCMPcHtNWfGXpMD7wR8ADFxhuMR3JAPJApEsxP9BSFSSTCRt5/x
	H8+bJhl1VgW6NHqN9felbSgXPlSCv/NEfCJ7q/OYZT3L/r/jiTJiZ+24K2mfUHxy6upKLR+ALK2
	qn/X80CJkMV3Np2QJsacRU3upfEzMnS3Qjpk8bJysXkxAqZM8CWu9c120qxs/PpB2rYiD6wo4Ow
	8cUEOxl/yv3fGNcrweMmCd3AXWp3LYt1P3sTsKkyZ7ZUnpet8GOM1HF6FOPvPAcByzs8CxUzkXl
	lk1cOVTKSHbp/Ruzps7wyPGm34yAH1DfhubyeWGIJCZX7Jd3Npph2bxTYRpANrE7pI0YF8QnNdo
	5xUax9SiHjwoJ8sEiNlI31GhJQVzfCRshD9TRpZM7pTXKfBLCX9QbuqZ/0IPWbaONNCqJHeCYdj
	eymnyvVAnFbtmpdk5Sg1HbSPPSywPfvRPuRt1tKbnbrXk0TH2+Ph3AOtSfXDKxnZURmxj9EcOhP
	xz/oMwkllagif1UKa0XBN7+SP+2wFb1zmFDsxgRzzclX8Xu6GGGAEjFSv6YUqwv/oV+DOaDAyxn
	dWRRfRchOhOgzghIOoNqBzVU52UCO+E5t8RXpsRrbdWX1Ek7pv5FpmFgdVqS9a8DTpH4okV97OB
	1CwprI8QO2X79STLIqqtTJj40C0nPJLoY7HYRKr/PkooEy25lFDQMl4kvTtJH0y2HPjMVbWkob8
	NXS+ldCmt4kism+hqY=
X-Received: by 2002:a05:600d:82d1:b0:4a1:c6f5:2450 with SMTP id 5b1f17b1804b1-4bbeb8c45a9mr220723055e9.17.1796598977479;
        Sun, 06 Dec 2026 15:16:17 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-6c6f-935b-8877-4967.rev.sfr.net. [2a02:8434:fda5:4201:6c6f:935b:8877:4967])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm242630585e9.11.2026.12.06.15.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:16:17 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] tools/bootconfig: Fix tracing settings replay
Date: Mon,  7 Dec 2026 00:16:04 +0100
Message-ID: <cover.1796598966.git.edumucelli@gmail.com>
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

Thanks for picking up the export fixes. I found two more issues while
replaying bootconfigs with bconf2ftrace.sh.

The first is in the helper that reads values. When the caller asks for a
single value, xargs can return the whole array and warn about conflicting
options. The second is that replay rejects buffer sizes such as 64K even
though the kernel accepts that spelling.

I reproduced both on real tracefs in a private instance on my Ubuntu
machine (7.0.0-44-generic). With the fixes, replay selected the first
trace clock value and accepted the 64K buffer size. I also ran both
patches on top of bootconfig/core with Dash and Bash in POSIX mode.

Thanks,
Eduardo

Eduardo Mucelli Rezende Oliveira (2):
  tools/bootconfig: Honor the value limit in tracing script lookups
  tools/bootconfig: Accept K and M buffer sizes in replay

 tools/bootconfig/scripts/bconf2ftrace.sh | 14 +++++++-------
 tools/bootconfig/scripts/xbc.sh          | 18 +++++++++++++-----
 2 files changed, 20 insertions(+), 12 deletions(-)


base-commit: 91865e81e5b79643549160e529078aed181b2ddd
-- 
2.53.0

