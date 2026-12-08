Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730363;
	b=eeCYnfo1vMOWffBwBK8vwcUh3+NW8YQ9T4Kglh4F2/Jvns687ZZ6yhv7vi7UFpg33AOm
	 27d8ZE0kRTAkD8I2o0za2CeqwtFb1BpIKnqYfwvFome47n3iPL/q5xzAYPt2OxwTg65Ms
	 HepGK+ACNJo15AvZ/bHEBwU9flF+MbqI1D4IbM+1YUXTZfpmnSOXHyo+DwSZVSxNhACro
	 MEy7fTKj1la6p/05h6yQ+Qg+XcH6n1vU48FjPACoTn45Me/hKyJz+jSu6GQH2W+rW2z4+
	 0yqex+XY8gb2KYL5VBoSbKwrwkhnzpoI0g5BZb/6wAScF8rPvS5sA/i4LgoWvbAULNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HtVclQXvgrQVmI0tJEenIRV1IBy7vd6i719BL9mp4D0=;
	b=UG5hQ9iDGx3b9etsaC9P1NFkirHdNaZ5KOpJqXnYk/xLaA9cxZqRdVN92pu4gEYy62rh
	 bzKB2HLst/eOWy1hx/mmxBgDsBCCTnmeTFoayIs+glWLSwzC8/h1s/BJik0zwHhS6UuYx
	 a1nr0JE4t/RiEyxRXu8s5X4nQN6ahCmzGygcG2qWiY0JSqVAJq85YiWBhfCF1PzD4OnGP
	 FKTkjcYO1gOFC3O7O9QZfZKbnUogOTnXpC7uhHvRbOcwWXkVSZ10+faxEAaavyisxNCBx
	 B3R+5kW577UK0piz8X3LPcMH+YhXZr4vgImjNY4WV08J1CCOF4O7SBm7euJotOR9jYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woOfHo8W;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A5D606A339
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A5D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woOfHo8W
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so2722024a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730362; x=1797335162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HtVclQXvgrQVmI0tJEenIRV1IBy7vd6i719BL9mp4D0=;
        b=woOfHo8WuG0KWpg6xVJ8088TyPW3xjT3pRWthMtGI64C8/m0IwHECTAn4mSJFIhPSo
         qbCZrBxKN3tQKHLM3k5DSbM+xqjO7H0nPFIiamvTTQQBgIZpud+ngh/AjiLSchfK67Et
         bZ2fCHkLItQzuPrUOv4ZeyeoZSR/VYpwMHtRPQyR/4ZrR1dmkLgVjaad/RUTSwZxu5oy
         jb2qRkjP1+Yr8FTc95dzoHCE1cpLtxaN29Hoi//PkodBORzvP/ydDaqwhb7wsGjz12in
         cOD9I30053pVGnNtNpFeHss7jpU+43Fgsln76ywjV/TIvw17pgiqZY0ECqmw60XThglh
         ZvJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730362; x=1797335162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HtVclQXvgrQVmI0tJEenIRV1IBy7vd6i719BL9mp4D0=;
        b=Y1KZusu2zfJ3cCKIbCq70CZ6Pod2GHdcORXQq7BFwLerITIqi7NHAFxR2Rcp0FggP8
         GoNbC4Lv8iK/M8LzXmgCNht2OKYLgF4Xv2zipGR8ycL4S5X2r6qqd9djzDhjaON5XVC7
         L+phNTdzP9Vw9OVtFahl9Al4wEV3B3SEMTerb09vvZGzj9mRICu5Ae2hVrY0bOAMi7xE
         kjT4h3thGj4IlM+hJksAzXwDQ0P/ORVu0YM2QBCaSO87oynPudULgZec06c6yY47DEGO
         EndxuJ7i2gH8QwHKtyN57BqBPF+S0YSTZAPSOl/5ChU++ZrTI+dDsla5x8suPdC9lfrf
         r2Sw==
X-Forwarded-Encrypted: i=1; AL+hErGTB+Khu44v9zt1MokSwGuupYY5fI3vQQsqeHoqAbaWMeNBOASHizdbYjBDfWGVelF/CJGxR3BVWU6t5jU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHNSRFz6snP5VF4Lh9P4ro3B9dsswK/f82eqCGTqtjYrlf3ici
	dIvQj5BNG+gXO2Z8SVexl81z1PjaYiXcnYQhwrW8ktzvW/5VfAKOLipE
X-Gm-Gg: AZFdTZdF8Yhv0eCG62ZzVvdtek5o84tNXRS5aMr76V5KUn4w346TU09fn3XGzbp/gzJ
	1Ze5h1clzGlGVNAPkW66E5uohSLpxf7/Dx4HFg7gd+PTXt9CRL5IoxRklvUnMBYAzuTg2NeRMK8
	S+LSfgXcvCG5rbf32wziOhvOeJrR0L+b0NnImSMTP4KqpKkZU5NjwMqzqg6Tq3FlXJ83Iy4FPXj
	RlQnl76bbI0shCfhWpVy9D+vZvK6EvQnHhS3adocjd8iwhnRzlhsyfyhEjAZxCRdGbhLIZquJYP
	m4NMGQr9IYNDPO5Ar0NIYbDkV0IKbE3d1h4YfHp0DUi0mCDfQ0z0xKl/99Uda1radIMyut2z8RQ
	wiHThLpV6zJcBkMFMOc4bil4WWF4DT7kocM7MgpLTsuVLxdjCZdXVxceKld2RSpG6ka/H6flCX+
	gaKJVPfEkcRRoKgPMwhQw8BQBYM+BMIWTBJrF1W40rRNV/HVwRQZFoMF0PFEwqtLFKdOLIdPre6
	SXjV44GVnG+Zz06CrJwwCTtl0R//Dx0MTky6C6Ox7Y7c8r5QTAqybytTdKJ0cWwO+pQxPqKIxvx
	VQoN6FayidyGuXTDtx0R0sn5o8hA9/oY+Ruk+YMldHggVOe7HZbBDIZDVWgXgkARbRcci/8=
X-Received: by 2002:a17:90b:2790:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b5e069fbd4mr13249913a91.49.1796730362285;
        Tue, 08 Dec 2026 03:46:02 -0800 (PST)
Received: from lipengfei28-ThinkStation-P368.mioffice.cn ([2408:8607:1b00:8:51f2:324f:1f76:ffb4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b85db073casm2039494a91.15.2026.12.08.03.45.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:46:01 -0800 (PST)
From: Li Pengfei <ljdlns1987@gmail.com>
X-Google-Original-From: Li Pengfei <lipengfei28@xiaomi.com>
To: sashiko-bot@kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mark.rutland@arm.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangbo56@xiaomi.com,
	Pengfei Li <lipengfei28@xiaomi.com>
Subject: Re: [PATCH v9 2/5] tracing: Use the stackmap from the ftrace stack recording path
Date: Tue,  8 Dec 2026 19:45:20 +0800
Message-Id: <20261208114521.1085474-2-lipengfei28@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-255814@kernel.org>
References: <20261208035113.853398-1-lipengfei28@xiaomi.com> <20261208035113.853398-3-lipengfei28@xiaomi.com> <sashiko-outbox-255814@kernel.org>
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

From: Pengfei Li <lipengfei28@xiaomi.com>

On Tue, 08 Dec 2026 05:40:59 +0000, sashiko-bot@kernel.org wrote:
> Does returning false here double-count dropped events in the ring buffer?

Yes. If the small TRACE_STACK_ID event cannot be reserved, the full
stack cannot be either, and the drop is counted twice. I'll return true
there in the next version.

> Can wiring ftrace_stackmap_get_cookie() into __ftrace_trace_stack() cause
> cross-CPU cmpxchg contention and cacheline false sharing on recurring stacks?

Same as the ref_count comment on patch 1.

-- Pengfei
