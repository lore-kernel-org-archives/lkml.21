Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222037;
	b=VTOmoGvXjkNWZEDAijDxavRfI12WOKKrdhwRpeDFvIHIRV/vSnF0eqLU+E7No/AXu54L
	 j5gpPY9+1cVsMOQKoSNLK6L4IDGfQL/SgyOL11gbYgZhXCkIKDRgVVP5OT3/u+i1wp9tL
	 Wy1jVXryuvJLiiE3P1H4Wq89aoitzOJPWWwSbQd0EtMcNcY6Oo1MAZrao8q2LP5vo23Ib
	 8CSgI+fPC0LGGEfr+fubRcW+7XIs0RWk9QqbzS3PYw5lq9vfi8hyHQ8IGYifK1CY3Ux4+
	 677EL4JXlgZF7CTkh3UL1iGEh9Row08wmiRnlC2GT5ZIEcd86HNojUa/aubYCf8UNmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222037;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dPrCKeZv+t0Zq8HqS7zUfd5poDAMZW705IssUAe/1Eg=;
	b=T6AtA/3lVzYaxcqupqBKtnMjM8X8KnX/jPa1e7/PtHe3P37Psp68BZzLkYGrjMQqtCMW
	 EsHWkHjmrjclMMb5b4699U63hxwja7awCYy6pqA4BIwLVydzxopgWbr6PmayDq82VbpVC
	 +302K64hhhwkiK8lQff+WXoPd9HYazMwPJ0JK5vdb/02FXgF+SbIZ/GAHetcHj8xs+y99
	 6/yqpbRmr2oo3zWn6bMcJgprD0fCCO4A3RowAKWttyygWBdB3WKt3gzZ9O/7qOoHtkpci
	 HN1TmxdfJNISmEQV7zdnIRBnCS1K4BMGrATgD/jDIh1gYmuiVjPRxPMRh9t2TAuN47w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=V3MnZp54;
	arc=none smtp.remote-ip=91.218.175.14
Received: from mta0.migadu.com (out-14.mta0.migadu.com [91.218.175.14])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A98606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0A98606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=V3MnZp54
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=76NbjOFMsz8IpOZp+w2sJqovv6HbnfZPnQEkJE1sCiA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796222034; v=1; x=1796826834;
 b=V3MnZp54JYPa4zmthrB7H0js72Qm5PhQypyeKOloa5FvLzZ7IYCTGWS7aALdx7Z3G2Ri3qFZ
 uWVzUCqWs1J3lrErGdjH3iivLE+VZiKS/pLf2gUUwOF0qaFvXyEoLieLZ9I1lNJ0KUcxTbekj9L
 SC4UFEuZzYLv8lTvSw/Bw318=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a7aad10249d3c19d;
	Wed, 02 Dec 2026 14:33:54 +0000
X-Mizu-Trace-ID: a7aad10249d3c19d
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: bpf@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Neal Cardwell <ncardwell@google.com>,
	Alexei Starovoitov <ast@kernel.org>,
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
	Shuah Khan <shuah@kernel.org>,
	Sechang Lim <rhkrqnwk98@gmail.com>,
	Mattia Meleleo <mattia.meleleo@coralogix.com>,
	Michal Luczaj <mhal@rbox.co>,
	Zijian Zhang <zijianzhang@bytedance.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf v3 0/9] fix misc sockmap issues
Date: Wed,  2 Dec 2026 22:30:39 +0800
Message-ID: <20261202143337.400831-1-jiayuan.chen@linux.dev>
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

This series fixes misc issues in sockmap. Most of them are old.

Patches 1-2 fix copied_seq when a strparser is attached and SK_PASS data
is left unread, with a selftest. It was reported by Vega and comes from
my earlier fix, commit 36b62df5683c ("bpf: Fix wrong copied_seq
calculation").

Patch 3 is an old issue I ran into while reading the code:

  03  an ingress redirect queues an empty sk_msg

The rest (patches 4-9) are the old issues that came up in the
review of Alexei's sockmap series [1]. They are not from that series, so
they were left for a follow-up.

Patch 04 makes a second concurrent sender wait on a mutex like TLS
does, and patch 05 rejects connect() after a disconnect with
-EOPNOTSUPP. Both change what user space sees, see the commit messages
for why.

[1] https://lore.kernel.org/bpf/20261102072112.4160195-1-alexei.starovoitov@gmail.com/



v2 -> v3: rebase bpf tree

Jiayuan Chen (9):
  bpf, sockmap: Fix copied_seq updates with strparser
  selftests/bpf: Add test for unread SK_PASS data with strparser
  bpf, sockmap: Fix empty sk_msg queued by ingress redirect
  bpf, sockmap: Fix concurrent senders on one psock
  bpf, sockmap: Fix reconnect with a psock by rejecting connect
  bpf, sockmap: Fix socket lock taken on a child before accept()
  bpf, sockmap: Fix apply_bytes when a redirect sends only a part
  selftests/bpf: Fix errno expected by the wait send mem test of
    test_sockmap
  selftests/bpf: Add test for apply_bytes when a redirect sends a part

 include/linux/skmsg.h                         |   1 +
 net/core/skmsg.c                              |  28 +++-
 net/core/sock_map.c                           |  27 +++-
 net/ipv4/tcp_bpf.c                            |  92 ++++++++++---
 .../selftests/bpf/prog_tests/sockmap_basic.c  | 126 ++++++++++++++++++
 .../selftests/bpf/prog_tests/sockmap_strp.c   | 109 +++++++++++++++
 .../bpf/progs/test_sockmap_msg_apply.c        |  46 +++++++
 tools/testing/selftests/bpf/test_sockmap.c    |   3 +-
 8 files changed, 406 insertions(+), 26 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/progs/test_sockmap_msg_apply.c

-- 
2.43.0

