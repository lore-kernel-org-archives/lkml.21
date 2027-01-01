Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810263;
	b=IAn1z2G25pffty9C6gNkYIlvLM3EdCS/caBEueJk2X5+ZABBC+0/JFLU2CocpflLMa2L
	 2UsN5lG1dS5mSbHboz6HFZzNOiEvcBUo+NH27ubJeR5QiIDu4T7OVWQ0nnl7P5QMI6zln
	 iTxQsOlkVWut0/asftnjh689Mvly8ekSrgbpKBYyevNN9oMQpZzUkieX++vFwTJo8RWax
	 k4ZPCq3In3rrovdp6t86xHyPhr06ey47W6nWwdGHdHsDel9dvAD+lb4HdBcZUDAVDC30Q
	 ND9KbPQXRUww0FAe/gXaQuYlCYY1+/xh5ItRJ9RbNDk9Y25iiFp5SrNpMR7vvlyny8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7mVSvMsArvifgQQYM65OT6gqqb8J6D1E6DtUa842PWo=;
	b=yCHZKt2bD2Fvbbyjp/JOWYUpWbRZZf3yGKAqnW2fXQb1CTkV02r3uvnH5Ng1hgmprPoU
	 82oMlCoW3AK/gorXH5rE7cI3KIIG4NNgOptfXTj+jKkefZ9jawdRy5MuNvs6No9YIX7tB
	 1TQJNlrL24Z+4yXref1QUW9TtR89dI7B5SeXHSO7hSmJtHJFi0hdNxQ2V4WZtmh/ZM9x9
	 HhfTlqfzbDIylN/5Qb/x2dKGYX9PbO9l2rFyhJi7eyCCkBXwG72dkGPPAJqnEC0LMRMCP
	 k2ER/gSTeDtOtrasLxX1YAM3rHZDwlLRgSTpLWLMFnHxFCW8BebXLmrldxpSj6WnKZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ralgUFJ8;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 848CA606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 13:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 848CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ralgUFJ8
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso3863673a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 05:31:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810263; x=1799415063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7mVSvMsArvifgQQYM65OT6gqqb8J6D1E6DtUa842PWo=;
        b=ralgUFJ8Dn0VRDUyXkhjW6HMoCug4HrgmjcWF4GNqmwes/V/PhDnR28HmRzBYVSQf/
         rYSNKBhm9imX0IJ++bkZjw+0tFDtvZ4VDEOLioEIHxnalZ3JTrs2yknxnKPcBdBtoPje
         Wx+q5+IOwFpmR8S80lLyFaBl7Jkeehlorlkcq+jwqXA3wOZrRgPCA7NtWPufjT7h6WRZ
         GQsXL1p4kffynKKfOEeJYTSKD9uQQhrFDdIDarE5iW8IW4Bbb8SeBIUlN1hJrSYul70u
         AYWflTEYZ3fRRaBzeWr6aL2XzWx6UwpcOsjBgY3XRkQHaAAwwJrfJFuy11Q7Ho4f4Vyf
         bVKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810263; x=1799415063;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7mVSvMsArvifgQQYM65OT6gqqb8J6D1E6DtUa842PWo=;
        b=Zy7LSbvA7jh/q0cS8T3tQHYGw9PyUkt4qaXKtdn5dVYbv0WCuh/8IXn3T+fcjCuUqD
         oMKWsQdeAdrPTLjxdy6xvX9KUqvZ2AYUmJeW5Pd3wRrFI5UcX4ldgyuRmu3sadoKuGt7
         NtSuUYJaaZJr0S0krxeSRaLl+V4Q5k8/tr+a3Q9eY1vZe3fkHi9GfcLxdc7pQWKRmQu7
         +JzyfSymLli2SeVdZPTZdtpINJ+432wAiQFNWd6KItDKc/rDCMmoHnDDYAh2NH5YVP+w
         7EtDTTwz0AGhh3WFU4X7NTGNXuZUah9k0axxu+HuzrjkAbLoMyUzLoDVPX+sIvczsMjJ
         OlEA==
X-Gm-Message-State: AB4q+uHlmDaM8NncAnK/6udWDqd70Z0clXJ39F/pZ5uAGblecx21STA6
	YAXZnh/jRQdWJM/NznKMWglLuJhAZHpPMN+CepHCgV/WWe5dhRjzDEe++P6KAw==
X-Gm-Gg: AZFdTZcTnf1P1OcZoF+AVQynE2WPk0qSxaqrIDr1+pTWnSo9sWjUrxC9eNHKpIM99Cd
	39g2zVMqeaA2WZCsPv1hnadG2SY+MrdBltf/H/3bAMutEz1OZoWuYjg5/v/eTVBEApdF9dbHr4i
	9PMycPAoMw8n40lbWE18PKxcFs8m4n4IcicKylnCKAkF7Yx2VXxjNY8+Ow7zN7CPdGVKFOzSpAp
	t+xuX/L1/o1fc7EhRbWafpZ6LTEo3i62rR3xawOtgdEWI0EBMPotc5oRUGFUPHI/JESyajlfHIe
	R2gSN2VzpRD1JeuC2zM1lq+zqZyJ9pk4USlhlMvbijsJwogpilhdngdyeiHTy02EC6Kticmz3E6
	UQ/a7q5HZ26ThqT6QnrW//uzNUiL5Rod3BXyA1LWjmp4K/gWWptUKErVO6x99xrVjayOEXRA4kA
	uJKGtzHe61m/65uuS0DJl8AiAizj21cguc+TBMdMJe848K5aIsa10dZ8cF4ym774CuPNKAQu04R
	89mJv7cFblI+U/mOYLHOj/dQQu40dymvwmxlFt1uegvSlt9mjKOYtywdIWKBSqQbyTz6iLrVauq
	PK6iISbbagN7xRtk7vmtru1l4L7JWTG5bGwp6Ue3aLKjZz50AwqyDWi/mQWi
X-Received: by 2002:a17:90b:2ccd:b0:3b4:1982:473b with SMTP id 98e67ed59e1d1-3bbbb485b19mr21200829a91.18.1798810262785;
        Fri, 01 Jan 2027 05:31:02 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm62501216a91.15.2027.01.01.05.30.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:31:02 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH v2] ftrace: Fail instance creation if the fgraph ops cannot be allocated
Date: Fri,  1 Jan 2027 13:30:57 +0000
Message-ID: <20270101133057.748545-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222102103.2478717-1-zhenwenliang@google.com>
References: <20261222102103.2478717-1-zhenwenliang@google.com>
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

On Tue, Dec 22, 2026 at 10:21:03AM +0000, Zhenwen Liang wrote:
> Allocate the fgraph ops together with the ftrace ops, so that creating
> the instance fails with -ENOMEM instead.

Reproduced and fixed. Tested on arm64 QEMU with KASAN, lockdep and
kmemleak, on a79543c10b20, using failslab.

                                        before              after
  fail allocate_fgraph_ops(), mkdir     succeeds            fails
    then rmdir                          KASAN UAF           -
    or select function_graph            oops in             -
                                        graph_trace_init()
  fail add_tracer(), kmemleak           fgraph ops leaked   no leaks

The last row is not in the commit message: before the patch, a failure
after the fgraph ops had been allocated went to out_free_tr without
freeing them. The new free_fgraph_ops() call there fixes that too, so it
may be worth a sentence.

With the patch, failures injected into four other allocation points of
instance creation unwound cleanly, 24 instances using function and
function_graph could be created and removed, and the instance and fgraph
ftrace selftests I ran gave 8 passes and 1 unsupported, as without it.
kernel/trace/ also builds with CONFIG_FUNCTION_GRAPH_TRACER off.

The v1 report about tr->gops being NULL is covered, since the instance is
no longer created.

Not covered: boot-time instances under allocation failure, and other
architectures.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
