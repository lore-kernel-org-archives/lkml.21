Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974480;
	b=eGUO/tGZEnbCBb35DptwoUpLDGvZWqUHF+H5ghWO94w3rrSR3zWmRJ21E224AprDRCJu
	 8csH7ndqpZM+TfjN72blpUW56H1fWunG8PhHeBq1rTiyJlBfgFSNmqc+ulhDWQs8cvj78
	 suY4VfIXBX5/hMzzLkFvJ7WT/bIXXb/wnYZHbtflYePfl8JPCTOai6DOG6zRJqB0CNwWD
	 0+e9TV96jph6W6ra4qqU78AHTi2r3lP0Aywk9AVJzvlbqcfmetzqluyWuPsENyXdNQKve
	 vCNr44AJfU4Ck23aEM0oxjrErN8hUS7gb/yWNw2bW+H+MboJJSZuLhZ6mSpdhMnENWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc:X-Mailer;
	bh=FhWFPAhlx3PkfOPSMdfzvg8lxyB1LM9Yi9ZslgJUh9M=;
	b=gpkrkggjYYUvCOAv9xWQr3YVotg2n8b+cEGcanImrkPsBBWV6F0qJuj2bXEzsO/mUdmP
	 7XcRLGEfVZOaJ2OStuObWhREo8V8VRuJ3UyZ9WVcsCC6I1aRDsDKyvjPnZlrzFrO1M0jU
	 f1Kexyeb6nZFGKFeDSiJduhI87C4VYZk4AP/Es783rTtQ+utYcIS8NcJOvJHW5Sgjbvhs
	 V5nm1NpkcHLtmiHUkwTpSszJWhNamoMB742k8IQP/ix73asBYSm7nL83FWR6rU25AjioW
	 pYEMbK4zeYIvQwZA6zudNyijincPW9kT6nDpjc7wxjZX5ZMKR8qMzbe3Hz1qdMNVs+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HK/nDupe";
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F1D606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F1D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HK/nDupe
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94b098d8ce5so87635585a.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974479; x=1798579279; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FhWFPAhlx3PkfOPSMdfzvg8lxyB1LM9Yi9ZslgJUh9M=;
        b=HK/nDupeRwdOyhlRZCbZcDXXzqNVi3FnbCV4R7Q+1AFIUn+aT3+YKGUyj52XDdBklT
         AnERu/BECMYLpIziqpv9CatJANsIhaOKWqtQ/sT/xsnM9ZlHoqtANt5zgfgiBv9vA6cL
         VLPoD4Z7GaJ0bTOtKCezHAHA1qh0KoUpLBGyzgHHjelkfEZG5aE016Zomz1Z5j/SKaMf
         VxlcCbWYL1cbSTF6WKPC1QKRkNjRCEmgtvjMVbNYhBhy0pbJhS+cRXzGVZdWJLCYqpvN
         2VuQPU5UWUXX+8L+Qf4uKMvKnvtOBNJzxxTZnFcp4BJvalttvw142qwA9QVW3pt6irek
         ic5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974479; x=1798579279;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FhWFPAhlx3PkfOPSMdfzvg8lxyB1LM9Yi9ZslgJUh9M=;
        b=vqbdA7wzs4u6IyfLb2QE6E/P9g5SUjesWyF2RSaCVih9ySGMfvV5+m2vvqLyAEUfbn
         DfBFopbAoFZ8eBB35dOYk5vqqD+/4tMys7IsFkiCxBWkXcLP/1s6DhD0rv632Oqz4LGY
         b6PEm3YH699sd9mC1RbOp5b0LNw7cf90hgeL9Y3s3pacQdKsAWbmKUesbVHmtznWJKVx
         e0pAL9uFkDeLJto3fy8nAqJIX51S/irCuZwZXBbW133qB6XLhI7r/cCVNz8nh/110iFJ
         PLoUespdUGZvCYMtI0WGok1cll2Jcw9Y4OmjPKdAj/2P8SGLCTVttoub/2fgksSkycPI
         wcEQ==
X-Forwarded-Encrypted: i=1; AL+hErF6/i8vqG5Moz6Fb/bFWUun6Hf08NFKe2gxbYuzGCmDwUYzkWY8P/Lxa2ZuGX4XZ0PrvO87sy04UYx3wO4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWlpi3oMVQYF88uo2m24mG95/Doz4js3A66NfR6OAvHMf4N8j5
	YkEN0Toluh5gl+RfKVR9zYXsMYsSzFH9j7w/aTPvawXWm9ngT50qrKIo
X-Gm-Gg: AZFdTZcmEMlXCQMWCyC7qvYyZxfOe1UUFBQe0UolChg0jizp/7LEJjAZcH2FzMxyvlU
	QwWPcIiE8dGAvfOzSsfV9wTkxQiRab4TYm+q0KeexSOnZC2zyxIJrNF8iEHFvW/XIOI6Rz00drN
	JeSgaOnAVhpI1SwjmfNsu3YD5vm3F1B7THuMjcAEUVkzdBcqwh17ByqQILgp6jMFKqzYZ598k2w
	w3GZBbGMCr0y/BlGMWM7NHVInCfFH7XirMWDT5z/0cWrDLeojxJs8czl9iK1CIHCvqv3ijDi0pr
	r4Y82DHssRw2uHX9+O6deQU4CU3OpLYDBEjxrFBXbRHrMNRmpSrRaNYKD5pK51QpNwVpQy1aBZP
	hH09Q9Ita6phOkIHkYkvPDs390OkWTUZZQ3JJYebiLM5CEgeeHyJtpBkl8jN5ZGRXk5nPK3qD1+
	q0oFV78CYf8PQs3tCIzvk4BwVTqrgOsiOd1HwJpNlM+vy474HjhB3UhHGoLcmweO9YcZx+Pzeum
	0JYUu94J+xsyrw21eS0OjFERkjR8bgOp5y2RYU92vpSNztqI0d7++nRW9nzmg7CHLhG1R4Dt3Sr
	v4IMS/Lomp8dMcxC/1OQgVIYGVL3gfOuB8LuSciRKtWA/TCiVuFRPw==
X-Received: by 2002:a05:620a:198a:b0:94e:4830:40c1 with SMTP id af79cd13be357-9562e5cf656mr618359085a.68.1797974478477;
        Tue, 22 Dec 2026 13:21:18 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.23])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfa050d1sm919120785a.27.2026.12.22.13.21.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:21:18 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Subject: [PATCH RESEND bpf-next 0/2] bpf, parisc: Add support for BPF_MOVSX
 in the JITs
Date: Tue, 22 Dec 2026 16:21:01 -0500
Message-Id: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Nicholas Dudar <main.kalliope@gmail.com>
X-Mailer: b4 0.16.0

Both PA-RISC JITs compile BPF_MOV | BPF_X without looking at the
offset, so a sign-extending move (offset 8, 16 or 32) is emitted as a
plain move. This series adds the sign extension to the 64-bit and the
32-bit JIT, one patch each. It follows the signed DIV/MOD series [1];
the parisc32 gap was pointed out by Sashiko in review of that series
[2].

Tested under QEMU on a 32-bit and a 64-bit kernel, with test_progs
built as a static 32-bit binary with jit_insns only. jit_insns/movsx
fails without and passes with the patch for the respective JIT, and no
other jit_insns subtest changes. jit_insns/helper_calls is left out on
the 64-bit kernel, where it does not complete with or without the
series. Not tested on physical hardware. The commands and output are in
the patches.

Claude Mythos 5.2 assisted with this patch series.

[1] https://lore.kernel.org/bpf/20260915022905.1535566-1-main.kalliope@gmail.com/
[2] https://lore.kernel.org/r/20260717192714.25C241F000E9@smtp.kernel.org

---
Nicholas Dudar (2):
      bpf, parisc: Add support for BPF_MOVSX in the parisc64 JIT
      bpf, parisc: Add support for BPF_MOVSX in the parisc32 JIT

 arch/parisc/net/bpf_jit_comp32.c | 41 +++++++++++++++++++++++++++++++++++++++-
 arch/parisc/net/bpf_jit_comp64.c | 11 +++++++++++
 2 files changed, 51 insertions(+), 1 deletion(-)
---
base-commit: 0021f17128de5dc0b19f1a523f448df2440d8088
change-id: 20261113-parisc_bpf_jit_movsx_20261112-b9d59d0871d1

Best regards,
-- 
Nicholas Dudar <main.kalliope@gmail.com>

