Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798864772;
	b=k0onEB35t3hfT+dCzqcadWimCS/kcyjthCUuggY6f78aUsALcQDLMQylVVR28SDGDC/G
	 UoRaH2ngCP1cRxEC+1RS0ji1xY2rpznzbPfr1FB3Xxk1/67CcpozFiIxWXCCVwShO6dnw
	 zP8XOUi9RkFDDtTAkjswvKuK5Mro0Hhoc0wzpyaee4nYzpIbaT1pkgyPvIR48ZhckG7dw
	 GOZPaYbo00pTyC2Ocwcjq3l8IPWmspofQEu+Cvukw23MEPyHOMmO/l4Pjk7oW/0DvxQkR
	 kDN/9gCw7DWWe6KduGWNpRb+jeQvCgw8zhm/2Op7g7zz40T3UVUwx8I6dyQB93MNXrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LzwWjNGgr3etq85PVh7US7ZBJZKYDlymJcz4KSY2Bho=;
	b=yFLNTAujyu+tzjzHwxv3X4qrSlcmBu/Zku8zpcniifqbZSMzebCR9pfh5cydklZm+883
	 wOf5iPkJvBaniUEuJrjRcuYxmuDerAZKeDBPVunL+t8rWHp0PAwkGm47/JzAKgjO+8uRN
	 kE9d8habIgrcrUyeTOZRh+MDYcZeXBINk0pEy2YtuMh6biCm8Tr2TLS5J7w3WFVyrGXFa
	 Y9QVWdZUBInq5cEVzU0XeRZZZmcOu6DCFSLYm1KwVe0KHD6cLrLKhm+HPJh+nM67EBIZP
	 +Bp1cUGHulIZDgamtCOFrm+rPf4stY6+/CTCMz3g7xcoxkk9jpaQO/38MLqSkFnteRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0UiR+XdQ;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F290D606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 04:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F290D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0UiR+XdQ
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso516544eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 20:39:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798864771; x=1799469571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LzwWjNGgr3etq85PVh7US7ZBJZKYDlymJcz4KSY2Bho=;
        b=0UiR+XdQ1uI9CxUGOLczF+8lU0EwVLa+FhmRxCb6d8LcsCmVFYtBSZdMbl0L6MxZnU
         CyPM3PhHxpZIZHNaVHSCDiKhU4N7C16/FA5XjV+ND+St3g8/Cf0JKb93NXINzk4YnkV5
         EKp6SHOC/oc7ZBEr4qzRC5GykBSclLpe1F91S2yOClAUfK4Tg5C/SI1RdC9hLkEomsx4
         N6ANkxcCyNAswSWcPfck69cOnn6VUyV9LdLiDIOJZjXfJqP0GbcUPymYmICOeVmBzkRo
         lTwICBMcHGp1kbnw1cGdb7iErsT0atJgLjjQpWTsHyVRNjsKeioTfuSSbqTUhDeOVlmc
         2iJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798864771; x=1799469571;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LzwWjNGgr3etq85PVh7US7ZBJZKYDlymJcz4KSY2Bho=;
        b=TVi/7zqvlgYi1FPO+gL60TAkYLC6fpi1epK48OF1k4pJFIZFdesWEvhqHVRszA4NHi
         28zurMrg1HwUAkFguuJKfmmnqiHM2o+uBcOVyH60KHh+RTAaBZCfzwGt9SiPMvxva9aG
         DBAHIjdJlAUwSGgp27H/RdDouI1pMuFFhUf2Ws0la7LQLMkaZ8WuVRbom2z/AkaWpGKj
         l9KfijNaJ5LpSRSQS2tXmWcUhtdUQGgujdSGc5/ZfUv6DmkuU4/VqOpizsgfC8dR0uIw
         cq/tn6EAmBif2ZOXckUVtkNz4zKJ75nK9muu0Ov3CLW53+FUoAHB8cs5d+SppLZ1GlDj
         N9Jw==
X-Forwarded-Encrypted: i=1; AL+hErG8n35QDj+eEJCQTDUs5q484t2O9nGB7RQsUcpcQZ3G93tN+RNsxKrFf8kYuJbjN1rwAKhWz42gbJCOjcw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpdYGgVfGQTnewN/Fzp2QBeSuoLs5lAKPpo521AYS/mu863QuK
	D3VVnVbjDdB2UpqvPcNSWiR/4GARR078dBDoFknIIxc2jZzkhxUgF7O9
X-Gm-Gg: AZFdTZd4WmgReZiogqiDmjFlBMiLprUGaVcaWnhuPElyj6qGBwcB9EKaGe5WEVirycy
	XrQgIhQyGgJ3GlozL9Ro+FzxM35flz+DZY3WU4m4mbW7I+Nejd0ze2/suaT4J7QDM0Fx6FSvud/
	bpE2k559WM2vS7IcHcg93Q84RT5yzbKZcOeuWZjRgNuhDmoT9l1JHk3HVVj7NggEKCQN6M6ZI+3
	My7+f6ak49Va0CdHraKNkP+Wt3v/ER3R+Ya6rGzDsIw5TEdcW+ZmK9Vc+NDCgesHblF+FBJOv/e
	vOTs/jdWj3TYXlbINdU2ZnlL87yNWnC1jR/V1Z/jfpmfmrkKS0mLVVFakB3VBDOSs6VOhsELozW
	0GQZbIN7qh5I0IkYRaOZqRvYB+m7KZX0YgdxCNHp+c3jzK0mYDCJNm0N4IGejzv0jnYX/LGMF8d
	WfLJfyY5oAWRVVHtvS5Xjy2hyRLavpGOihHEaNRc7dL4hzElkVQcO39e3pW0rBnOsr1pJDiADkZ
	wY2IWqF7Y9l//wR0KeZI00d7/zqWltrrELS9jWpouHv8sr2LjfL+WewabKUmAa1+BRWXCvuT33I
	buzdpmBtQNVScm3PGOlPU/24CkKRzKKfaiM92I9E4GrWtglq/Xqt/uH0dOFb/Z0v/s6zQ2KF/Fi
	dqVmS4fzBj2qpFTtQL+KXc2QuKnI=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-38b27906c26mr51390823eec.26.1798864771039;
        Fri, 01 Jan 2027 20:39:31 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm67648468eec.18.2027.01.01.20.39.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 20:39:30 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: John Fastabend <john.fastabend@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf 0/2] bpf: Restrict buffer types passed to bpf_dynptr_slice(_rdwr)()
Date: Sat,  2 Jan 2027 12:39:16 +0800
Message-Id: <20270102043918.65126-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

This series restricts fallback buffer types accepted by
bpf_dynptr_slice() and bpf_dynptr_slice_rdwr() when the kfunc may
return the caller-supplied R3 buffer, and adds verifier selftests in
dynptr_fail.c.

Patch 1 validates R3 in check_dynptr_slice_buf() and documents the
restriction in the kfunc comments so buffers with independent
lifetimes or incompatible packet-invalidation tracking cannot be
returned through a dynptr slice whose verifier state does not track
them.  Please consider patch 1 for stable kernels.

Patch 2 adds 9 load-time verifier selftests (6 negative, 3 positive)
to tools/testing/selftests/bpf/progs/dynptr_fail.c.

Verified on bpf/bpf (204d9a62039b) with GCC 15.2.0 and Clang 21.1.8
W=1 builds (0 warnings), clang -Wall -Werror
-Wno-compare-distinct-pointer-types compilation of dynptr_fail.bpf.o,
and three before and three after isolated x86_64 QEMU KASAN runs
executing all 126 dynptr_fail subtests via test_loader.c (120/126
before, 126/126 after), plus a separate BPF_PROG_TEST_RUN check for
a paged non-linear skb slice.  Full test_progs and non-x86_64
architectures were not run.

Jingbo Fan (2):
  bpf: Restrict buffer types passed to bpf_dynptr_slice(_rdwr)()
  selftests/bpf: Test buffer types passed to bpf_dynptr_slice(_rdwr)()

 kernel/bpf/helpers.c                          |  10 +
 kernel/bpf/verifier.c                         |  70 +++++-
 .../testing/selftests/bpf/progs/dynptr_fail.c | 205 ++++++++++++++++++
 3 files changed, 274 insertions(+), 11 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.0

