Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798267251;
	b=SoY8+JzKv+0s8xBx+m+WEPptvOr7pUQGS5dPjRWVdwuz1Zc0melE3ArQAYTPyfeQiRgu
	 AsKNM8VjpbmOE7HHJbHYqd+KFpsooWKRPMRUBqFlYHaQwWHlL8dH4xhFhaT6vwdX5ypxx
	 22z3bca7pIApx7zW3q7ft7+kP5UdXCNajuerzmLvszEp+iqSS60Z95nEy7OMbMupizcql
	 9P7kUT8gyq0NE0h6Fl8jOM2J7NKXJPwse+PihLFz/GddhvRM/bPmH5KRttdcNzYX5ZUPN
	 /7apOn49cBGw2Cpeb2oRxAJD13mS77TiQ8vWQucwxiGewzae0uQHA1/aMASZc2ysFHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798267251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p0E31kutLzKySKlEYN2DiVD37yYIINMWqBzeKTK3Cjw=;
	b=cn8GYooYnIzVqlZ4zSaApov/pVpBb91cbyVPuQ6sme5xRCxHpOBvaUKVf1+GC/v+glba
	 nIHCVXxe2YogyFUtBHZjh9rtbwIMl4p/ZyOyGSPKCv9pc9wyrUEzgaFlmpRNivJhOzf+l
	 PCaM5N7PyLpI3OSIk3mG7sekDb9EKv07UqD7VX3WL8nrdU2MB0Ac9jGuvCgeZctI64d+T
	 X9dtLVaXigVeJA1NgxW+3OdQuMS2jugV3KEV/KgwqcmXNaBTq6otrLX5v1sTdGJnhMu+q
	 eHY2Ullk4TnQUxh8mqjuS3Y1f5Fjb0FgmI0qzpdsLz/SGsU4lFncyH6b12BINoPXa7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KsiAGa3y;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58FD606A322
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 06:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C58FD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KsiAGa3y
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f715e64388so24327295ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 22:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798267250; x=1798872050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p0E31kutLzKySKlEYN2DiVD37yYIINMWqBzeKTK3Cjw=;
        b=KsiAGa3yF0v8hSVb9mr0PM2yKqZ3Ktoh1AY3nLE9x96pwH9XnEVernhGylzAyOUwjk
         BjxcmQMqbAOOP4PSg5MM2sIq23a2CnAPBLld5nhz7z+U1C10s/GNE32k5+zjgjgyeeCn
         6RIKKnRrASgCphwu6WWUX7Zqzxq/8AwrAe0N5N6tALSprip4/6IlwjarwzVgGYYHS65A
         Hv8CExrxl6ZHw+jVUn6IuAvI1jgvuRIQLft0kESDtiTqRwpYvT9CBzf4ONVIMJv1JP/7
         xbI0ySOnk4CKU08xtAX4gSLKHhIF1pfcZodiwjYP+nVanfU7Lz8UZCZ4aNg8D4Rl4aKD
         xrxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798267250; x=1798872050;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0E31kutLzKySKlEYN2DiVD37yYIINMWqBzeKTK3Cjw=;
        b=zaJs/m9DTapgVHik6XI4MuA74QfX8SgUbPyjajtFL+iFCzx0Ua5p3OosmQOjjn6+Fb
         6dPOD/ZMmT0iSjWA9M5xqINn4XsTsnsDsozBhGW8WXdxUlh7HqOImiiY7TIXHRuDIDkP
         Jp9l/3bRsioMR9XLjYS6C4HLbCwBORsjBXuNonO7R6whDIsMwZrfmIzMc3PPOv7/20op
         fupG6bi28Q8rnUZvXXgLdZzTZc61iEAvQluXBdvRsBjdxXgNDEXmNmFOz1rqeAxGfmRn
         Hp98+b220Q2c5gsRp9Nf+Zs6UwoxVajC9yCoU8x9L82mIFQPHd7BvQafx0kAjZ7qmLy3
         /zAg==
X-Forwarded-Encrypted: i=1; AL+hErFMOZbdCqqKOc0Q2UXL8Fqjbh8WayZZXA8S9ThNNV7TNzQHEdIhdWk4bHN30WL6FG4D4uJJ8zUyaRb1wxE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFP1xRSGWlBK+qed4D+vy0poPh3c8nNA7yB8YbrHSaHfww4ZMlq
	vf2kav9rrE8N0JYkzItTGw6pAdkO36U+vj/9YupFwJ4vwGF1n7hePRtk
X-Gm-Gg: AZFdTZfFpFpTtbgWtAVqQUlV6MrVnWtf1UWzCGxDvmQgc0jEqVTRBoIuZS9Jm1ES8vH
	YQRMQggbGz7Q4bpv/2FJPNOay5PbbE6C8JYZgmcRs0EqqieEwq29mdoG+jAPltdqMRPgj7Bo66v
	aO+KO2eer/2k7t2v9YVHLTDNuy9TykrdH4Yd/RtL5crHqsIDynqwSf7iku+kZpWKZwgBp1up5Qv
	EWesfk51dZ7iIXHsMajmmPGXYGer1ubSAiZQ5ZRlSNRe1c4NndYrCynJ26omt957sDTXwfqbLdg
	8cufCqGmONKGxd475YrNPw0BR7JDYdq2hqDbphX8ygmuI8W/mQt//MydnZoiHCoZr0lARVR8T/j
	3BD6gJcYwi5n3HWNbbyGysTkEZy/Znk3y3l3Ghk/UxCwtGGXRucEoZolvAGtWgzxI0JwmJflTIn
	2r1CpSIkuJQrM8PTnYmpx0qTSD0/7qZF1BGjQMQlWiHI5awITzupq3hRm/U8jhArwMtqrNIDWyI
	J7jxW6rbA9I3RfTlyNa/p1vbh+pZgb76/huCrdQ88nw560DfRjct3y15kYmYOHqG+HlSLmnhuPV
	9YjsFyUM2APDdEOzg44Or+FsJcQBHHYqFju3waQu8mSekJTEo7KN2dpMneH03hq2pARUbTKiySb
	wjO9b7CXizZSTlOMcxgYU
X-Received: by 2002:a17:903:298f:b0:2f7:23a1:d67e with SMTP id d9443c01a7336-2f7722fdd4amr110656335ad.47.1798267249499;
        Fri, 25 Dec 2026 22:40:49 -0800 (PST)
Received: from zhenzhongw-System-Product-Name.tail07b66e.ts.net ([188.253.121.157])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b3cb9493sm40953315ad.27.2026.12.25.22.40.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:40:48 -0800 (PST)
From: Zhenzhong Wu <jt26wzz@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Quentin Monnet <qmo@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-api@vger.kernel.org,
	Alejandro Colomar <alx@kernel.org>,
	linux-man@vger.kernel.org
Subject: [PATCH bpf-next 0/2] Report the expected attach type in BPF program info
Date: Sat, 26 Dec 2026 14:38:45 +0800
Message-ID: <20261226063847.400359-1-jt26wzz@gmail.com>
X-Mailer: git-send-email 2.43.0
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

On older kernels, attaching a multi-kprobe program to a perf event
could succeed. A call to bpf_get_attach_cookie() could then crash the
kernel because the helper expected a different run context. Both the
perf link path [1] and the PERF_EVENT_IOC_SET_BPF ioctl [2] now reject
this combination. Userspace still cannot determine the correct
attachment mode from the program FD alone.

This came up while adding multi-kprobe support to Aya. When Aya
reopens a pinned program, both regular kprobes and multi-kprobes
report BPF_PROG_TYPE_KPROBE. Asking the caller to supply the original
attach mode still leaves room for the same mistake.

The kernel uses expected_attach_type to distinguish programs of the
same type that require different attachment mechanisms. Userspace
needs the same information to decide how to attach a program when
all it has is a program FD.

This series exposes expected_attach_type in bpf_prog_info so libraries
like Aya can choose between a perf event and a multi-kprobe link
without asking the caller or trying an attachment first.

Patch 1 extends bpf_prog_info, updates the padding test and checks
the expected attach type in the existing fentry_to_cgroup_bpf test.
Patch 2 adds plain and JSON output to bpftool.

This focused test run passed under QEMU on x86-64.

  test_progs -t bpf_attr_size,bpf_obj_id,fexit_bpf2bpf/fentry_to_cgroup_bpf

I also checked bpftool output for five pinned programs on the patched
kernel and an older kernel. On the older kernel bpftool omitted the
field in both output formats.

I used Codex to trace how the kernel stores the attach type, draft the
changes and commit messages, and run the builds and QEMU tests.

[1] bpf: Force kprobe multi expected_attach_type for kprobe_multi link
    https://git.kernel.org/linus/db8eae6bc5c702d8e3ab2d0c6bb5976c131576eb
[2] bpf: Reject multi kprobe programs in perf event attach
    https://git.kernel.org/linus/6a6beb501ee74e8cfdd6f620f0a1d1f97cae245e

Zhenzhong Wu (2):
  bpf: Expose expected_attach_type in bpf_prog_info
  bpftool: Show the expected attach type in prog show

 include/uapi/linux/bpf.h                      |  1 +
 kernel/bpf/syscall.c                          |  3 +-
 tools/bpf/bpftool/prog.c                      | 43 +++++++++++++++++--
 tools/include/uapi/linux/bpf.h                |  1 +
 .../selftests/bpf/prog_tests/bpf_attr_size.c  |  2 +-
 .../selftests/bpf/prog_tests/fexit_bpf2bpf.c  |  2 +
 6 files changed, 46 insertions(+), 6 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.0

