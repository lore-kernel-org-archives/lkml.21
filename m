Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919972;
	b=YtLT/i8EqOEaYph6q2dkp56uAb9rbp54wKHA6yzCx3YaNzYaUpTyydcn8UV5CURRPeRH
	 zA/orwifnTXZFOKFDD1+DDtFVsSKPQwEoKyO/c77+usLGHmWeSPEwGwqV6dK4eAX0uV6N
	 +u04lB6KB0//91YGdcMYSovcEVxgU18r8cMrv82eHjE4AUXNxKLqVddLZIrNY2TQUQ+aT
	 U7pdh/KAulTWrgRzysdjhGEWqEl9BFmxyEvrK3chtHbU0eUHIyyjySf0gB6uix/aWIEeg
	 Jnno8KXBTw6XD2NLfuJkek4Q/ZWHH/43byRNqPqHuKYtakd26ksqd6QQPSdbOcEsukQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qNiZMgHAjp4FycTeiQLNeIVcrZf5c369rurA70XO4a0=;
	b=5NoBxzbhEHSTw6NgeRMQGiNchBoa7diM0oR+Yab/gPMVsc9Cn3kSG2epD5NbwI9jlNqw
	 hTxOE9I2UhYkWsq6+0p8X+5QqIRsE0PIi0UvwuMG4n2Y+Bw/cpU0MEugjv4wCLZ7sYait
	 XgZoTTnmyN4xjwJs1UeYHD36n6efJYgwVbcuiYdYFMNImJ6hcXUbR1oEClWrSIIrXgddk
	 7hr1DCaAn80ENwVG/OzaoUukewxnuvEz+w/P8BtvFc8Z+kTcw1l38VSI+a1QrhqaGJgdS
	 FoIJa8/pg0IYgF7g9xdjPoljhofALPtG+1lz9wCJLHbQDJVvMACAzcuYYbJQwimPZXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9PUMeoC;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8654D606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8654D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9PUMeoC
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso719573a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919971; x=1797524771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qNiZMgHAjp4FycTeiQLNeIVcrZf5c369rurA70XO4a0=;
        b=j9PUMeoCCGFb5Intx0kkryofKsxtiqgoy5QdGWr1qwCd2R8lEfN41ZeVS102BOAFSY
         89Jc8pjTWIHE4/LKxfLadoJxXFHSdvrrC3ZJvYuxXEY4lOY8eh4rMFGfswlze1QeYYJj
         oU20F2pni3Q77GoG7DdarHrwL95qQ7eIh8fc6BDdo+nQ7C/5iTfc+lnikDJoc01SM1fj
         mEOrhc3J0RUePZJv7rfFWh6co6sh1622THrHUEwp6UzruxZhq/R8zrCIHDUXMzsYTvy1
         p6TOivXIQC+85T8fztGHB9SLppQHe6gufpCydeZrA+LffKrB+VKSqiArxnmqr40hOhsb
         DhCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919971; x=1797524771;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qNiZMgHAjp4FycTeiQLNeIVcrZf5c369rurA70XO4a0=;
        b=kL78/lSe8lgtDqnCiE77aB+9SZ1OsIdU1a+KbuEYkoKjQQhxz9zLu8q4LW89hWTb1c
         iEcJUJ9JlXZtl9ozvq/p1lhJ0MiBSdCzyo/B7WKneB7Cma+ZQfPJtZqAizxRaHP0dqdf
         SJRyu32jnIz9XrPRS4iYNrWviAvS5wQ+w34KAqC2ifVjApg8ZAbXBnRP+n3yIb6w9+ne
         ff0ElawF6xRSYYNyPEobvOwxFVUClwLHqiV2JYW3RT3XXEEH1MNVIIHAn8z+WpyGANjO
         I2/5hrjZxxNRVlTLB+0BEx2b9I+Fh97TQFNpGFJQVmlvXpe5iVjXKwSuyKNdpqh8tVKg
         tYEg==
X-Gm-Message-State: AB4q+uEX6iBzqQOpcEVKpzJROHTZ8SAVeAjRY9OnBho5eBRQxQn3Y5Ah
	cDiLdJbaiXx0QNTXl7k7yiAJ4H32hBZzN6k9snvmeTE+bNhhxrcJiKlg
X-Gm-Gg: AZFdTZcEji5HBzK9pViKYhnPlL0Pz1yzRbLwdvXcqHKPtqNHAkWKMaeqPuKHtuLmjJk
	m/lt2Yw6HIB+u459QIZdBdUKcM0ZWPo5G0+mCEZ72PWj7HiZuGsxTx2+ITD4CQwXN2sqLK4CEom
	BfCKUD9W98S04M2UPK8cYqQFKYzqSRZNBOcd4E5Kkr6NY3xzPP3t5RB3e+qxrz+CSMOwjC7CSSB
	YUT6FCAgWBhhvRnQYnPZSE9SwuEdvZnZpG5DnTV6/gqbEo5/y0eJlavRb/5MPTj0R61h2FOj1Bd
	WrjgSQ5OeUuiYdGqO4yN7ZCxeS3LQXlcE/fssF1/Yq/rYvIfqlqvI24VP2b4cHr9RrCBW6aAMSC
	cGCUN0rbCAc9PsJImevM7eP2rHfapN/ZT1YmZviaMiOX04EWwXuFmkDwRiR5hEtED1jhBbpSOmi
	lj/lFYb9yPs4gwcxO68EHtQMRebViA58byhemB7Q2mXvtJbJ126YN1Ed9Heu6vLrMkH0Drf+uQq
	bMGox6pt2xLx8ilHhFdgXRar6gsg+Ctay0rIbLgO5fl3tvreuLoq/GuArbGn0Ymlgrf8y57jS4F
	PUPmeXZys3AEkjcEfbkap/+dnRNfbVP880w5AadfyVGcdzdfvqLYrdzdSXkpM0co6UY3nmGtExt
	1NqG2MT8hiIXE0N3uT+Q=
X-Received: by 2002:a17:90b:518f:b0:3b1:bd6d:fcc2 with SMTP id 98e67ed59e1d1-3b89d152f2amr1896382a91.40.1796919970657;
        Thu, 10 Dec 2026 08:26:10 -0800 (PST)
Received: from localhost.localdomain (123-195-37-19.dynamic.kbronet.com.tw. [123.195.37.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f97e252sm2286226a91.3.2026.12.10.08.26.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 08:26:10 -0800 (PST)
From: Jyun-An Chen <jun930436@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org,
	Jyun-An Chen <jun930436@gmail.com>
Subject: [PATCH] lib/rbtree_test: keep the compiler from dropping the first-node loops
Date: Fri, 11 Dec 2026 00:25:48 +0800
Message-ID: <20261210162548.24201-1-jun930436@gmail.com>
X-Mailer: git-send-email 2.50.1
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

Test 4 times perf_loops calls of rb_first() and of rb_first_cached().
Both are inline and have no side effects, and the result is assigned to
node and never used, so the compiler is free to drop the loops.  It
does: GCC removes the rb_first_cached() loop, and clang removes both
loops.  The two get_cycles() calls then end up back to back, and the
test reports the cost of reading the cycle counter instead of the cost
of fetching the first node.

Pass node to barrier_data() in both loops, so that every iteration has
to fetch it again.

Fixes: b10d43f9898e ("lib/rbtree_test.c: support rb_root_cached")
Signed-off-by: Jyun-An Chen <jun930436@gmail.com>
---
I built lib/rbtree_test.o from v7.4-rc1 (defconfig plus
CONFIG_RBTREE_TEST=m) with GCC 14.2 and clang 19.1.7, for x86-64 and
arm64, and read the code generated for test 4.  Without this patch,
GCC (x86-64) leaves nothing between the two get_cycles() calls around
the rb_first_cached() loop:

	call	get_cycles
	movl	perf_loops(%rip), %ebx
	movq	%rax, %rbp
	call	get_cycles

and clang (x86-64) does the same with the rb_first() loop (trimmed):

	rdtsc
	movq	%rdx, %rbx
	shlq	$32, %rbx
	orq	%rax, %rbx
	xorl	%eax, %eax
	rdtsc

GCC keeps the rb_first() loop, but loads root->rb_node only once,
before the loop.  arm64 shows the same pattern with both compilers.

This is not new with recent compilers: a reduced copy of test 4 built
with GCC 7 also drops the rb_first_cached() loop, so the "cached"
number has not measured anything since the test was added.

The patch uses barrier_data() rather than OPTIMIZER_HIDE_VAR() because
its "memory" clobber is what makes the compiler read root->rb_node and
root.rb_leftmost again on every iteration; without it the lookup could
still be hoisted out of the loop.  With the patch, all four builds
contain both loops and do a full lookup per iteration.  The clobber
also makes the loop re-read perf_loops each time, which adds the same
L1 hit to both loops.

I used an AI coding assistant (Claude Code) to help analyze the
generated code.

 lib/rbtree_test.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/lib/rbtree_test.c b/lib/rbtree_test.c
index 00f62e4f9d10..6e715c6c5e25 100644
--- a/lib/rbtree_test.c
+++ b/lib/rbtree_test.c
@@ -259,8 +259,10 @@ static int basic_check(void)
 
 	time1 = get_cycles();
 
-	for (i = 0; i < perf_loops; i++)
+	for (i = 0; i < perf_loops; i++) {
 		node = rb_first(&root.rb_root);
+		barrier_data(node);
+	}
 
 	time2 = get_cycles();
 	time = time2 - time1;
@@ -271,8 +273,10 @@ static int basic_check(void)
 
 	time1 = get_cycles();
 
-	for (i = 0; i < perf_loops; i++)
+	for (i = 0; i < perf_loops; i++) {
 		node = rb_first_cached(&root);
+		barrier_data(node);
+	}
 
 	time2 = get_cycles();
 	time = time2 - time1;

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
