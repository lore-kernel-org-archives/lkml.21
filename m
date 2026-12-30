Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798667674;
	b=2QIhMCv3x6y0AeM30EZ0Ev42fw4LS4eatZl9LJT9Q8hpYMpFDj3ZQXywcW8pbZPCUUnJ
	 n3FkZNmWMzox/mIjrV7V2mTW8QzmlBoYLFy9QCySNZkhS9K020M2As5+G1Mql8/CCEAyw
	 CJPjxMxdV9Z6jiEpBf1tjlQ3CVINjVyPpnsgnUZPQVg2iDIXa+gSjmXKTv4tezf6iupfh
	 rvIDkeXMK3NKbx8SxkLIKUZf2AQGlvMk79UTNtyO40/hraRt9Fg2fXtrb1NR7ws8Askiv
	 rCYT043vcHxSqAizTrgw5CqPLSYDZTEEYCb1o3xyOtGSssdkeCSJA2CHvD1CLvX1J/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0HSQAWQmg++b6WErT3K6MTg1qWMhrmYTSEw633/uIng=;
	b=l2QhYU7tri0MvVirgxYGu050/kRoao9RtNkRkjUnlEMjY3Wz8gGH5CEd5G7VnmsOwVV/
	 Be1Cl4WgWpVSVixMbwE/w9KpRRd0aUYcoARXBO3mEIMpgKL6sFZ5RNleTXSNLp0Uw+G2c
	 KllJHCkCYGSiODAVzv45780kEl475JZhiaw4G362LaRLvbpNogmyOpUMOOmuiID2UhWNc
	 W52qPZhzQk0tDQ0HOuuICUPJLUax6TGRcjTcCMB6yIC/DuqICSKyCyeiLXt7mZ8FptkbW
	 VVI+4nfsFbyZuaOaFT3T2r8q3W8rcF51YcRKEJdeEvO4VmlmUj8O56gUVzl841niPYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wfelipe.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gK9l+fuO;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2663B606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2663B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wfelipe.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gK9l+fuO
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4b597558c4cso7600509b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798667673; x=1799272473; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0HSQAWQmg++b6WErT3K6MTg1qWMhrmYTSEw633/uIng=;
        b=gK9l+fuO1JfeJK6cbFvSUxyMc89ZWil08XcsCvVKrxDoqXL5oGlvORT6q5vS+osgBF
         8DfTDoRAKhiCxricConAYorunb2pYjC2n866ijQtk/yxG1a1pN4eptwt+kkgigO/W+Xq
         Wub4Ox9JELiz9CTEU5vCwIHs+2XM2J06gEBKyJaQlnhgKjWXAE5OVMOiZxrHJJuKWf0j
         GjES3sGjeLUsF0rC+KOkJZNmpzVp0aP91m+bAuqWMS2wSNMaeBkA9V1BpPyOOyy9iS9Y
         EvNFsj+zkae5WZPwjKUWCiwcwK/nvGiyjY0a/rVPfnKfPaGjwZEFXpCAl81r9ZBfjQzd
         O+Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798667673; x=1799272473;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0HSQAWQmg++b6WErT3K6MTg1qWMhrmYTSEw633/uIng=;
        b=spC0M2S9IHWC0rJu1HIj4lTKWDDSg7BRAqhecec+V1ViuMxZVv6kQvKpofLHnXRDNG
         pqM/YABccstyIrAXmD0xFrTavdURkr+WGuIi/octI7rxGp0WupDCyUBDAjqpDdYrsQcB
         eTsUkdMXZy3Ic6baIU3EVoJFIdNK7q/IDcsC7jpKhchJnPlvsEVSo1AMR8WbRIimZlQ8
         2wadywmgX/XT4vR7Ts2HJP3nTvF2RtOTAKRvZnYXn18d2epv0x7faZVO6C/aw37xyJSd
         gcGOByOEHOtn0bbtxY470f4daHIRRiDCPNPSDGwOwv1EgFfetyg7cAkdKKc8UIi705r2
         ZxjA==
X-Forwarded-Encrypted: i=1; AL+hErFDeKe1zrVG3ZuVj3CjTl0/Dc+d1TVBRQwNSN5405N6I1g/Uta9vnjBhvHojhz2FsklHhCzUEj0EkKa3xQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHI1xQqncvSXvbtBbmdQ+U2wITwDC5sH1aal0rh5m5tdzkcPo1Y
	r/C/EVb0vYlKNhI0/oawNRk//B7/dXPmMynqyMM1VmBTfjGb99OEkDCy4ok20EzqTZeluOE/5lk
	ce6DxMQ7HRg==
X-Received: from jabay1.prod.google.com ([2002:a05:6638:4101:b0:624:d051:f90c])
 (user=wfelipe job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c233:b0:582:4a0d:8cd3
 with SMTP id 5614622812f47-589a4a6914cmr22052505b6e.44.1798667672809; Wed, 30
 Dec 2026 13:54:32 -0800 (PST)
Date: Wed, 30 Dec 2026 21:53:58 +0000
In-Reply-To: <20250610045321.4030262-2-senozhatsky@chromium.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20250610045321.4030262-1-senozhatsky@chromium.org> <20250610045321.4030262-2-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230215400.1072169-1-wfelipe@google.com>
Subject: Re: [PATCHv2 2/2] fuse: use freezable wait in fuse_get_req()
From: Wilson Felipe Pereira <wfelipe@google.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>, Miklos Szeredi <miklos@szeredi.hu>
Cc: Wilson Felipe Pereira <wfelipe@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, fuse-devel@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sergey, Miklos,

While investigating syzbot warnings, I found one linked to this patch.

Commit 14cbb72d7595 ("fuse: use freezable wait in fuse_get_req()")
switched fuse_get_req() to wait with TASK_KILLABLE | TASK_FREEZABLE.
With CONFIG_LOCKDEP=y, freezing a task blocked in fuse_get_req() while
it holds VFS or FUSE locks (such as sb_writers, directory/inode i_rwsem,
fuse_inode->mutex, or folio locks) triggers the locks-held warning in
__set_task_frozen() at kernel/freezer.c:139:

  WARNING: kernel/freezer.c:139 at __set_task_frozen+0x75/0xb0, CPU#1: repro_fuse_free/80
  CPU: 1 UID: 0 PID: 80 Comm: repro_fuse_free Not tainted 7.4.0-22496-gf69035c81d74 #47 PREEMPT(lazy)
  RIP: 0010:__set_task_frozen+0x75/0xb0
  Call Trace:
   <TASK>
   task_call_func+0x7d/0x100
   freeze_task+0x8c/0xf0
   try_to_freeze_tasks+0xe6/0x2c0
   freeze_processes+0x4a/0xc0
   pm_suspend.cold+0x1e1/0x356
   state_store+0x6c/0xd0
   kernfs_fop_write_iter+0x160/0x230
   vfs_write+0x25a/0x590
   ksys_write+0x79/0xf0
   do_syscall_64+0x108/0x600
   </TASK>

This happens both before FUSE_INIT completes and after initialization
when fuse_block_alloc() returns true (for_background && fch->blocked, or
while io_uring queues are not yet ready).

Syzbot has already been hitting this upstream, though the reports were
routed to linux-serial rather than FUSE because on kernels without nbcon
8250 (commit d3539347022a), printing the WARN_ON_ONCE from inside
task_call_func() while holding &p->pi_lock triggers a secondary serial
console lockdep cycle:

- https://syzkaller.appspot.com/bug?extid=622acb507894a48b2ce9
  Syzbot bisected this report directly to commit 14cbb72d7595 and
  generated a moderation-only RFC proposing TASK_FREEZABLE_UNSAFE in
  fuse_get_req() that was never sent to fuse-devel:
  https://lore.kernel.org/r/53fcf56a-db74-43f3-81be-bd5bac1c0d4f@mail.kernel.org
- [syzbot] [serial?] possible deadlock in task_call_func
  https://lore.kernel.org/r/6a77c53d.01d0871a.3a0d52.0079.GAE@google.com
  (Later auto-obsoleted once nbcon 8250 stopped the secondary serial
  lockdep splat.)

I was able to create a small reproducer using AI that works reliably.

Would you prefer reverting 14cbb72d7595 or switching to
TASK_FREEZABLE_UNSAFE? Happy to send a patch.

Thanks,
wfelipe

---
Minimal reproducer (reproduces reliably on mainline with CONFIG_LOCKDEP=y,
CONFIG_FUSE_FS=y, and CONFIG_PM_DEBUG=y for pm_test):

#define _GNU_SOURCE
#include <fcntl.h>
#include <signal.h>
#include <stdio.h>
#include <string.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <sys/wait.h>
#include <unistd.h>

static void write_file(const char *path, const char *val)
{
	int fd = open(path, O_WRONLY);

	if (fd >= 0) {
		if (write(fd, val, strlen(val)) < 0)
			perror(path);
		close(fd);
	}
}

static void wait_for_wchan(pid_t pid, const char *want)
{
	char path[64], buf[128];

	snprintf(path, sizeof(path), "/proc/%d/wchan", pid);
	for (int i = 0; i < 100; i++) {
		int fd = open(path, O_RDONLY);

		if (fd >= 0) {
			ssize_t n = read(fd, buf, sizeof(buf) - 1);

			close(fd);
			if (n > 0) {
				buf[n] = '\0';
				if (strstr(buf, want))
					return;
			}
		}
		usleep(50000);
	}
}

int main(void)
{
	const char *mnt = "/tmp/fuse_mnt";
	char opts[128];
	int fuse_fd;
	pid_t pid;

	mkdir("/tmp", 0755);
	mkdir(mnt, 0755);
	fuse_fd = open("/dev/fuse", O_RDWR);
	if (fuse_fd < 0) {
		perror("open /dev/fuse");
		return 1;
	}

	snprintf(opts, sizeof(opts),
		 "fd=%d,rootmode=040000,user_id=0,group_id=0", fuse_fd);
	if (mount("fuse", mnt, "fuse", 0, opts) < 0) {
		perror("mount fuse");
		close(fuse_fd);
		return 1;
	}

	pid = fork();
	if (pid < 0) {
		perror("fork");
		close(fuse_fd);
		umount2(mnt, MNT_DETACH);
		return 1;
	}
	if (pid == 0) {
		/* Blocks in fuse_get_req() holding sb_writers and i_rwsem */
		int fd = open("/tmp/fuse_mnt/file0", O_RDWR | O_CREAT, 0600);

		if (fd >= 0)
			close(fd);
		_exit(0);
	}

	wait_for_wchan(pid, "fuse_get_req");
	write_file("/sys/power/pm_freeze_timeout", "2000\n");
	write_file("/sys/power/pm_test", "freezer\n");
	write_file("/sys/power/state", "freeze\n");

	kill(pid, SIGKILL);
	waitpid(pid, NULL, 0);
	close(fuse_fd);
	umount2(mnt, MNT_DETACH);
	return 0;
}
