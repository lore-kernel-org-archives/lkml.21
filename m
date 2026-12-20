Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769614;
	b=FDb0cywua0Wk4RZpbOL1Q8uut229CqZ73UjJmaTPEGsx+qtnqzH9qcAUgrUL8zkOr8gx
	 2ssDdjb5fl1jwqUnusk1ynFTCDSH10NxJPJmNcpsJlW8LpbrTyySd8WUgYJRfTX9Xan4D
	 E3OF1+FYdcpZcHpODI0uYcuwKzvMRm972SawFCUP39EekTa2q0shg59FGCZCoFxXC+MSV
	 r0Q8ZeD1bbZ45XONCfSsM06a/FE4SR0jH92HXqH65bHkNBGQiSkH317RoLsgcATYsApOd
	 SxGV4EwOeW2NM7nynynpmnBoD3iHXLuZWwsjjZn3yv5w7B8bxlaGthHCU8OHm2u7hzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CjmH27FUwNdy2v19t02RDUquYH9fidT+mNKd7RAO0KQ=;
	b=qFZrlUw4zdzQOwwl4fZrv2bVMXGgxOilPTkX+8xhmnOTGYT8i1s1h3laFrj+VnrIqEZj
	 Gr8gWo/ziLJVmAK2mU7llZ4aNog3Fef8faAuKGBaK5uCL6hUHYdIGPv6Y6OqwMVmu4OvS
	 gIRib0OnO2JLMWVyr8QOlwgfMR0BCw2be/hy5qbUowCg2gJ/dv8yEKynGQNTg65iJCsGP
	 w+FkAGEfCAqfWwau2IqFS5iQIsIzA3tDgd/XBsllyFf5ONLbv0lx/72zXO7jTsXXjMQ6o
	 OMW63SDrt0BS8TM+Vg2j27Ak17O3Ppi5jHVGs6PJlRpDuMU7Emujp/C1zRlNOObGKYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meshstor.io;
	spf=pass smtp.mailfrom=meshstor.io;
	dkim=pass header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=AwZU0cIK;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 065D8606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 065D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meshstor.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meshstor.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=AwZU0cIK
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso72804f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=meshstor.io; s=google; t=1797769612; x=1798374412; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CjmH27FUwNdy2v19t02RDUquYH9fidT+mNKd7RAO0KQ=;
        b=AwZU0cIKgkwgZUv/7kqhXRYQaezIFBlDHVyyrFxFRY+CIeImYVb+IZXZ2hQ+mTf9Mo
         GD2bxaZ65T/9CeskU85BrP8mquPhLDlqn0XlvWRqCh8TAChplIaKFEMhDtFvOhQm9Wks
         AwBS0/CljeeDaJ5CTyHW7vnRgDORnhQk+1qbwo/kVwe4KTDUH9ZJO1Co1M8EMw1P3cAg
         qHlhFgtnI4N8QwYFrXi/wxTos748vrRVWLtfee2aSwYeHVC6aySFjM8Fc2WvnRc6LgUt
         5C7i9pdQ7E+ACNhU7Edp4oT4O4JGijANdaidLF5wtqLeJZlqVs0NKFp87+UK01WCz9Wx
         Z8dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769612; x=1798374412;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CjmH27FUwNdy2v19t02RDUquYH9fidT+mNKd7RAO0KQ=;
        b=XgUSwG+2YoS6kaj5OY9uA0xtXizYLJObvickj1pxRZmByGIQ2kVtmu8iLqeIlQg+cs
         mdFeJguEbbxOmtJxM83CPk/ptCh2i777KLdcZLEKwNxGZsl9eZHrsEdGwYRON6Fritie
         FYvWfL8n7ohOf5cQdn4DOLcwIAdVHWWGGrePUpLpGsplp6kv6w9TUx/izUZgXtJP092e
         EuIu3gXXmoKctRal/CCVD5C9tZBiQ4e6FmsrdLM5E0xlNONNhidqxRgmbbCwP97Bl6OB
         sZgNmPftpvkS4r92nwNki02RLA1bjd+xZuv0mshHXOJrE0FtmGzfRc7sCnvMnCPqPWyT
         Kq4w==
X-Forwarded-Encrypted: i=1; AL+hErEEgLkIYUIddFxA62VO6UGpMZkOjIEtwZ5mD4x1UadwnqKvjsMElpLa+uTcKyhRvU/pjjkTKDnk9QyNVDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmjlYovQQYGxivecit7OLbjWNrjL6w8SDJjARaTGyPayeOy6JV
	rgQ85PtGGaFDy5dOe7fgkDoHIxHE+CT1Ek0analJteT1NbOOmY3SrwLf8aep0yuq3A==
X-Gm-Gg: AZFdTZd33KMJfy2KfC1imc+UcAmv8OSKicDhqhZVYsDV4A/rsiF8yq6d0quEybibfzR
	xbFolJBMRL6wVDyYU3nUNzuFJmt8odGeyKYTemSSd69/Db733NIhHmyku+W+UfIKjpBI/N2s8GX
	fJyVJtmsEaql8RVGJa2eTxaD7+ip+yVW5xqDxsPg8e4MRQV7+OQW+vM+ie4hTzfrNuzUer5vJ+9
	BGpFNxM1muKvi8XTgz1wcpQyYzwRLlols1566HcR6Bv4PAMPRDfD1YdE3tGneUdD5bGPuSVTJQz
	VS7GbSHTKFEgc9sP1wZwPif0aXVf4veEnvLMc9Tert41oQzjo64331JY+vc60n/io/iToM9+pU8
	GIO7AbGXJcalhGMCkm9lCHgCVB8ylFQgQcQ0QKOgctgx8S0N/MTGz8dD2ATnQf3MKa/gyxa8lKj
	ARTdqO7pp0tUjUgUj4YJYuk0eaMkM4IcBtHVqTq+eszKIcxbg85Thwxr0lf+lCax1ooFHr/l2md
	9SMnyTawTU/ibNlI9gnMFT1RqCy+mQAek5g2hTRAKsWeP7VOt2RdBXyf6iBukcaZ+gwN5o/ip00
	54/AJAIAQJdEF2YiViUEZbOrdPt2sZhGdgJNV7o=
X-Received: by 2002:a05:6000:4312:b0:4ee:6f64:b391 with SMTP id ffacd0b85a97d-4eef7b51876mr7231096f8f.53.1797769612206;
        Sun, 20 Dec 2026 04:26:52 -0800 (PST)
Received: from ai-pc ([85.94.190.204])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm10775456f8f.26.2026.12.20.04.26.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:26:51 -0800 (PST)
From: Mykola Marzhan <mykola@meshstor.io>
To: Yu Kuai <yukuai@fygo.io>
Cc: Song Liu <song@kernel.org>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] md/md-bitmap: merge the bitmap copies of all members on load
Date: Sun, 20 Dec 2026 13:26:38 +0100
Message-ID: <20261220122638.238303-1-mykola@meshstor.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <0e34eb48-efb0-46f4-8eb7-337e8ed72e3c@fygo.io>
References: <20261213193139.515148-1-mykola@meshstor.io> <0e34eb48-efb0-46f4-8eb7-337e8ed72e3c@fygo.io>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 2026/12/17 15:27, Yu Kuai wrote:
> There should already be a Blocked state that all writes will be
> blocked, I think it can be set together with faulty, and be cleared
> after sb update.

Blocked is already set together with Faulty, and new writes do wait for
it. The problem is a write that has passed that check before A fails:

  wait_blocked_rdev()               A is not blocked yet
  flush_bio_list()
    raid1_prepare_flush_writes()    bitmap write fails on A:
                                    md_error() sets Blocked and Faulty
    raid1_submit_write()            A: error, B: data is written
  the write completes
  power loss before the sb update

So one write is enough, no new write is needed after the failure.

Your idea works if flush_bio_list() checks Blocked again after the
bitmap flush. I'm sending v2 with that instead of merging the bitmaps.
It also fixes md-llbitmap, which has the same problem.

Thanks,
Mykola
