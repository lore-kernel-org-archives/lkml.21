Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598324;
	b=tXV9aJogFJTsmkPdxiXrmd1Rm5KS1cbZ8u8guxC57WIxPKgFVjfbK8KRGEfiaFAZbVuw
	 EasJp0CIo9pJkMozO7prz/Au2ryDHU3bWJ22SP3FLiSL+Lq17eeEoNzzMUbRR9vuuNJiZ
	 RZXMpcb3ndHcjVs/MD+EX8C1S/irYWH7ne1+2kchZtyeaKqIR97FR6z2wX6R+Ln2Zx3su
	 b2+jxnPfQDweuRrAh0eK2GEHjOwL8AVawh5lNOjclpsW2aXC7YsFkeGt60O+UHi1+hDQ+
	 AU26742/xlLT+VvlHhfI8u3d+ezSTOrzmE2egBovtr86D+1UCESolXfahpp98TEo07w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yS00NMBAwPUhB5zuHgIYPxUf89r5ntYWiEollWbJRXw=;
	b=ONLgrIC5VE4i4RQOQQWsPpnQsrMRaE/fRxlAaFNJSicY64EhCYCtfwVfoC/pUZIrXwTI
	 5HvFv54xEcwSslkTWe2apjaJjIDiHY6IMHtkDngFBOkpi+f6reOXRi1d0ujcdcaeqXc7j
	 sW7ka5quQEBaJ4RbjNiHoYcsQjH0Bx7+oX3fxXtl7/cOTGrUycqFnD5bYGgptPyK1CpJF
	 vp6N3M755EYInhuN5b/hkLGywR5zWK1iMT6vS6djMBDEH9sm47HbcyPrjKqwLlfRlAgk2
	 rWH3LtbcZNfTUYneZaoDt3Sr7XqL+oaVNQc/5wzfXJ9pWk8OqtyeIca+ospwrkY/kPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EX8f2P+8;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E2DA606A6A8
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E2DA606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EX8f2P+8
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so1687512a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797598323; x=1798203123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yS00NMBAwPUhB5zuHgIYPxUf89r5ntYWiEollWbJRXw=;
        b=EX8f2P+8DoVDO4r8RfrsKNiKBxXef8k68YvKI+B1jOSlzVksIkMdWVPwtWUPKufypR
         GoXjnwTrTmibLzK+bCmmE51DVJPQN32GlmL4kcTG6Zg5lOMdT6U6I/74yzMohhfUgCXR
         0AyqdtjKKArYYQt3Nz71ixkXPP/0QI3iPUe+BxalEud+Ch3ac7QbbsNW8+U3ooN2RhmM
         OdDs0kfi2YOLeTpb4GTokc146DE+5FiE5z0sODqrZcXTfVHK7YMSJ42wZ2WHYSLWv7M9
         faCVDrE9PdjttwE4ZzRwghJqa/DCxz+gX3fK+qd0lndmJHjoKx+5AQG+/K2Hvh47yH+g
         iNtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598323; x=1798203123;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yS00NMBAwPUhB5zuHgIYPxUf89r5ntYWiEollWbJRXw=;
        b=HTXsd1k947gQMjDTeQkXyhwUj2DIsoXAACg1GOl+pTtduRbKNCdi8Ciuv92gHpqiRd
         uJ2k76CC0t7Boyqa5/UkY+8zuBgk4bNyL62wFMnjIoT8tLxeI/3bSHMbcv/x9tY59f5R
         oZyY+0YxL2x/KZgkOn7mVUVvMSjQ7Yd/IvrrTcU24SMomSaZlMIUXLdOh635gAF543Af
         iawdLX6R7vKL1l/MHd9xmA1wJdu4UM/qTmeK/Klaikqg1L8FgWor9gcxbKUTibMh4Qly
         mLUzz43y+AZ6C5P25BceETgDSLL615QDwNy98GWeQRK3rFpYKEBZ9SvRVHSMfcrxr9Ca
         BGcA==
X-Forwarded-Encrypted: i=1; AL+hErHvTUws1xl69O8HBxqGCdy0j+VK5fC7MQuyOO/HYrrsBv3KlIwW48M6vF1808c/43RKB+0scE4vELCMOnE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRATf8xmStE3HdwW65MEPTN5+rcpwn0humqYIYbGyqfsHwYCwX
	+jxQVAhh/9kQqmZH1arfQE23RWGQyeY/LPH1bUJXUY1A8NPZaTaPHKro
X-Gm-Gg: AZFdTZcjS8uKjw41rTo/XjhC0Ru99i3Bo6Hv421OJtn6yOR/wGtU+GQHJ6v7WW8xI7g
	imo3BI2TqLmGfAXleDNqCysYHq+BtGqVdLZy2iZSveN4yFADnVYiCdWX0Qk+o7v05Ec7c43e2NM
	0lFQYFVCOEYOWH7zqfyiTWRmYMJFG4ZNoO+YUEWvJo+GI6qmPpUO6QubyQP5Xa6+JHXcN3H3KV9
	6o4UgCRrTwX4HXOpzalREXi2E7OdnfxdP1rgOpjTmsmPV4cbjCPTW4IqY5XK+es3N9PNogxQWnW
	C0wUhRSbWfWW7u0znSS+IoduajuSb4uYb2leBaXMyJv8vSizr71Nj+jv0FmBROMAzg6LUbiOKDs
	7Pprc8BeH27YYIBajljBjxbEEG73GS4eKO4F45W8Zg6pDJuiGzejH828E4iH5sBffCZS/lVLfzZ
	vzD/KC6tlrRY7aa7oEW1sScyu7KiHX6ya1TdzZ23u3WWO8HceauoIuy3jYUrjV5dNkJwjI4Rbuz
	4NQku3yihKPG7qtSSQrzVK1f9qwoHPhqEvJOmx0EDCTrCAaD/pSvYZE9v/piqqGDx6uly3NR4Q+
	/PsCY5lVMC83g15vQnpBL8YW6xrGZBapP1+P0cJUFECXgvAuWw==
X-Received: by 2002:a17:90b:3886:b0:3b4:d22:8600 with SMTP id 98e67ed59e1d1-3b9701cc9fdmr4479568a91.18.1797598323287;
        Fri, 18 Dec 2026 04:52:03 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:25af::3c1:10])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9898f1e30sm2473472a91.1.2026.12.18.04.51.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:52:02 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: perf: after a fork, perf_event_open() puts a group member on the wrong task
Date: Fri, 18 Dec 2026 20:51:48 +0800
Message-ID: <20261218125148.45867-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi Peter,

A task opens an event on itself with attr.inherit and forks. If the
parent then sleeps past the child's first turn, a later
perf_event_open() with that event as group_fd takes the child for the
task of the group. On v7.4-rc6 (x86_64, one CPU):

  call                              documented   inherit=1      inherit=0
  member for the parent             fd           EINVAL 42/50   EINVAL 0/20
  member for the child              EINVAL       fd 41/50       fd 0/20
  member for the parent, child
  exited                            fd           ENODEV 35/50   ENODEV 0/50

The leader's own count stays right.

perf_event_context_sched_out() swaps the parent's context with its
child's clone when they switch directly. After the swap, the context
that holds the events with a file descriptor belongs to the child, and
perf_event_open() compares group_leader->ctx with the target task's
context. When the child exits, that context goes with it, hence ENODEV.

The parent-child swap comes from 5a3126d4fe7c ("perf: Fix the perf
context switch optimization"). Before it, only clones of one parent
were swapped, and their events "can't be accessed individually with an
fd", as the old comment above context_equiv() said. In 2014 you kept
the swap against Jiri's revert because without it pipe-test gets very
expensive. Dropping it would fix this, but it would undo that.

A fix that keeps the swap would have perf_event_open() give the
parent's context back to its task when it finds it on another one. I
know of no way to exchange two tasks' contexts outside a context switch,
though, and both tasks may be running. Is there a better way?

Reproducer; on v7.4-rc7 it prints 41/50 and 43/50:

#define _GNU_SOURCE
#include <errno.h>
#include <linux/perf_event.h>
#include <sched.h>
#include <signal.h>
#include <stdio.h>
#include <sys/syscall.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

static long op(int config, pid_t pid, int group)
{
	struct perf_event_attr a = { .size = sizeof(a), .type = PERF_TYPE_SOFTWARE,
				     .config = config, .inherit = 1 };
	return syscall(SYS_perf_event_open, &a, pid, -1, group, 0);
}

static void spin(int ms)
{
	struct timespec t;
	clock_gettime(CLOCK_MONOTONIC, &t);
	long end = t.tv_sec * 1000 + t.tv_nsec / 1000000 + ms;
	do clock_gettime(CLOCK_MONOTONIC, &t);
	while (t.tv_sec * 1000 + t.tv_nsec / 1000000 < end);
}

int main(void)
{
	int own_einval = 0, kid_ok = 0;
	cpu_set_t c;

	CPU_ZERO(&c);
	CPU_SET(0, &c);
	sched_setaffinity(0, sizeof(c), &c);
	for (int i = 0; i < 100; i++) {
		int l = op(PERF_COUNT_SW_TASK_CLOCK, 0, -1);
		pid_t p = fork();
		if (!p) { spin(30); pause(); _exit(0); }
		usleep(80000);
		long r = op(PERF_COUNT_SW_PAGE_FAULTS, i % 2 ? 0 : p, l);
		if (i % 2)
			own_einval += r < 0 && errno == EINVAL;
		else
			kid_ok += r >= 0;
		if (r >= 0)
			close(r);
		close(l);
		kill(p, SIGKILL);
		waitpid(p, NULL, 0);
	}
	printf("member for the parent: EINVAL %d/50 (expected 0)\n", own_einval);
	printf("member for the child: fd %d/50 (expected 0)\n", kid_ok);
	return 0;
}

Thanks,
Ding
