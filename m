Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186699;
	b=Cy/Wb+Z+MCIW7LXJkYV4XOyRRfz19gkhK/Wf3252AHWqG+VY5Hz0Ns5xY6fusiQVLQJk
	 ucVTWk5Ylfq6F8E9H2Kr+zwAKEaX2DcItPgoULinlb58TZ9pbMfDJE2fWFB2RiKkSFA62
	 p7fd7Jo8N/zuiGtE77BVT42njU+xReYx+Kz87Iz1vPu8Nw7sAmndaLWwGXXpPUiywZxAB
	 LD2d4fIrImWst4azNLVtb4JMg6oy4USMXV89dvx92nODfThwjxpI8rEk+TTnvRQRfpIqb
	 8kF2XwipblIu8aSZihzR8cD6jlD8t2kjg+M8sC6e4zQMlhvmIBNl8yxE3a8/1XpSw6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vuohbvpAaX6MwaQUbhOfZlhVfBwO2uMjYfCOzWbxiiw=;
	b=nLR4u+fYRdLToi++22BQS92go0fCt6QGQ8U1xN3stmlSaBEGus+vrVboxOX1l6vTMr2Y
	 szrCWDXCg59WXtu2FbNNNGxnw05Z94B2/i3yuWu6AAD38AhQ4IzVlknL5uKVZj7s25AJf
	 +4ExjSsdizkmam28JixA0j3LNxmIU4EztKhwevTxnVnWkaJwe/qIrTsQqFShk+wPCCE3q
	 JUdwnfX47kZUbqmvXW8pGwI/e7P9QI3VBE0Eu89iSPfSY7kCHwYm74LykfZi8hiTklf0n
	 niDBmTMUBVHBp9CFbUj8Xh9FsbSvKQt9xUbXdbRAEunrrUQ5DEdc0TAnjFaflKzMBfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uf0y7dNX;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7A6606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D7A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uf0y7dNX
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ffcf1681so4435151c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798186698; x=1798791498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vuohbvpAaX6MwaQUbhOfZlhVfBwO2uMjYfCOzWbxiiw=;
        b=Uf0y7dNX/TbHswLFm8bxoa2qMkn/OwcI/04jh7YI/S9MaUTmCkik2aBuKw6nf+jemr
         hr0RoR7p3bBHWftix14uI67Ho2FVqAomIlNnAGBVIUkXVAp/PpCJXlM4WAXIB1ZUn/jO
         HMMGV/U+SA4lBCWBIdZYxWVSMZVhWGGBDKXwydZGJVp7ismA5kml6gQw69QHD+Owl5n/
         xz6OnbeI06yRE17kJ45Y8nZf3tbbJMvndPRglT5mhwzLpfBO6mGoM9+zN3iAFlEfCffs
         sMnMw2+T2bJGOWbHLyu9kTfvNfYGreuo/pUfYG/Tg1NXqs3SBurz+o6pBpf0IUqVLcfx
         NMDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186698; x=1798791498;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vuohbvpAaX6MwaQUbhOfZlhVfBwO2uMjYfCOzWbxiiw=;
        b=TRZHUKXoJhy1vSigz0HRt+YjE4n/kNhvtYYykKTvid9vPhnP9yZrAJmaoK7RHUM7L4
         OervQ6hFCFwJh0U7qVLuDUZP9eTQ87PNaGmck1aaQ9R1cYGo2ojH1gy5CMBws0z35o8b
         bDTftWgz6/CpvKcuIJ+P10BssUTmNTmPJbo4Ct9frVFxcnQXyLVTlRQGuFQ5hl/6BVyt
         j2stLntAOXpxn1SkDOjO6L/m381bGTbO9fNRB4abuXNFdpcoC1M+D7P6xnRCsPj5FpvP
         8WDU++tYVqB57ACi9sZrZVDKL7wT7Hk6oBZ/En4SPdKLUhEN25zPVTetvhQ18V9LM7Is
         mcfw==
X-Forwarded-Encrypted: i=1; AL+hErFrMKDcYiyDqft9kebjGD/h+UwFEMfzHyywFFP2cnsDIFhRY48NW1WqBv8OLcjOStF4VNqCg0WXzbr7qLI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqaO3b7J7klFWfSYaEzMlSzmcUX8TPvDPID3x6+q6KYy0hwdrK
	4pbAkE5cDCv0BH5JdIO3PvG8c9aquFlT88stP0AaT3Nizrhid1YyfnP/
X-Gm-Gg: AZFdTZed3kq0Sf5nW1iCeX9lXX55iqpjXUgmNKljBBayuo+53+UeKMhXaW0XcSIjt3F
	FMFerfIyoPf+hzfv3c6kCkB/nkTQGKiKiv3Av8SQMk5+cyzSDqAm69ljUTA/TErplviqIurmS3c
	yFqHcvkLm6hTzGd6p2V/v5P/0//iWLOe/gkH4aN8Lnt0/oiSl4GpHGwX4vOX9yLbsRd2qnJ+z90
	+Qag/8uSJ8VtvdqJGTW5+8AA0MsyUKPR3C8ZfT1W+mRT3uhihY9Zt3gaD3Nsp+g7uLhzpfyCuKN
	ISAleEeTScc8HPqGlSQMulHTTq/6fxre35c92LbDmqVEfRigpe9gsTHp4+8al9Yhg9XLLq+Ah6m
	Fz5ZSRuYps7CX1zIJXDRJTL/tLrY9l3rP91IWUE3LWoBIvZuOvXnWE1O+Q+lZGhAMroiHWRft4N
	s7RD2gYgRfOWBq+6tSbPlNAbM//fb07jNfZH+we8tjwaiWx4+ueiUEZEMmk2EiPGDiZmvbkinsT
	26dYiXhEneKd1prlJxSvox9fcbvYzgNaiRr9pDtlWGx+xH5w79XR06REK+X9Kxsci9WbG3JydNA
	D7qwAMxK8iL8anzDwdXVPa+u2yEwoLQstLUuuDg4UbAIsw==
X-Received: by 2002:a05:701a:6987:10b0:1b5:d515:d2e with SMTP id a92af1059eb24-1c9b8375e0dmr10198320c88.5.1798186698431;
        Fri, 25 Dec 2026 00:18:18 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm55300584c88.13.2026.12.25.00.18.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 00:18:18 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC] tracing/fprobe: syntax for filter, notfilter, and symbol lists in fprobe-events
Date: Fri, 25 Dec 2026 15:18:12 +0700
Message-Id: <20261225081812.364728-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Hi Masami and Steven,

In kernel/trace/trace_fprobe.c, __register_trace_fprobe() currently has:

  /* TODO: handle filter, nofilter or symbol list */
  return register_fprobe(&tf->fp, tf->symbol, NULL);

Both register_fprobe() and fprobe_count_ips_from_filter() already accept
comma-separated filter and notfilter patterns, and single-glob filters
(e.g. "f:ev vfs_rea*") already work in practice, though they are not yet
documented in Documentation/trace/fprobetrace.rst.

I would like to work on adding notfilter and comma-separated symbol list
support for fprobe events (along with fprobetrace.rst documentation and
ftracetest coverage). Before writing the parser, could you confirm the
preferred user-space syntax for dynamic_events?

1. Filter / exclusion syntax:
   Comma-separated patterns in SYM using "!" to mark exclusions, e.g.:
     f:ev vfs_*,!vfs_read,!vfs_write
     f:ev vfs_read,vfs_write
   Positive entries would be joined into filter and "!"-prefixed entries
   (with "!" stripped) into notfilter. Or would you prefer a separate
   token/option?

2. Exit probes (%return):
   Keep %return as a single trailing suffix on the whole SYM spec, e.g.:
     f:ev vfs_*,!vfs_read%return
   (rejected if combined with t: tracepoint events).

3. Auto-generated event names & BTF args:
   Require an explicit event name when SYM contains a comma or "!", and
   continue rejecting BTF argument fetching for glob/multi-symbol probes.

If this direction looks reasonable, I am happy to send a patch series
with the implementation, docs, and ftracetest cases.

Thanks,
Cong
