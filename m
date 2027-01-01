Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798772500;
	b=T6/grqyr/So66Ntkog2auEXINB/Vcch4Kwp4vuvgPeyW425UHmv+C+EdZOwir0AZb995
	 Kvv7R61W8a4nP2pwI51682rx2GKt53s3+KChr8YNQOT4Dt3ZBA9pGQ00i2BxIuBbCD4Cv
	 /cwLC1zL0/io5BjBWXts4cTnI6DJERoO+kQ71g+1Jj/1zn4tj4jnbETcAQmcD284Xcx/p
	 UVboVVNKfYgcQ82Dbmribya0GvytRKu7kuLUOGVNsq4A+hdH5zPWlJgqCREJAYcN9YMuF
	 +CwUE+povNk4ZOI7wwCwkNfPMnAcvgESoYjm/v8eeo9DWk8OctAGYf1kT9mrw5DkV8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798772500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dgCBADYnD/r9C6cFZt9Nc1NpVBtOj0nZvRkYEKPkodA=;
	b=pXofxmAdOJVJ4NZJrbosKgdVNNYIRc+jLy1wXl1Awv/2vmkMfz8GpMaQcEX5BcjZBcFh
	 x9Z7jcaTTbhfrs0wshrS2NOfX7VBYy/1zYTKapK6hDBvC9zVmM7TS9sXzQ/BhkhfyDpju
	 1vaQUQfzo7L60sK2IxoRS6SWN1SB5OCuNST8wyPqQc3r432wPRk0cwjNtsMe3ByjV9Mb7
	 10LtobT5KUM6WFgvvmghYw+dg2YvHJtaYnXrVo95yaaPJK8ZHVDcATs2ZObDK7HAJHq57
	 lSzqTM4doFJ8j0RUBch9JFscb83NWDlbQip5Lwst+kqHnVRDyMfciHAgLLpOwBmPcug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NP6SINYP;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E571B606A685
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 03:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E571B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NP6SINYP
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f720af013eso55618515ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 19:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798772499; x=1799377299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dgCBADYnD/r9C6cFZt9Nc1NpVBtOj0nZvRkYEKPkodA=;
        b=NP6SINYPT26kj5cKHik0aNWHmWCKO/xTvEqkviF00YmhYTTKPF88kifr2hWcqS2ZRa
         r0Z2/4JdViSdBp1+FKxqBTvRAyPt9DC5pj3bHiisXVJqP86b3D4G8j1I5e2sf1LQr5P/
         M4PL5QWFO6ci0nTh1A8KbOLDyNz1j5ikiKzKyQMFzx2fRCahUjx+7XgG16UCpYQnzN/J
         fblz2evi6flkhkL/dGJHIC7lseoC5CH/c+n0cYeeGEzFlLuzeyBmR16TOfvaKu2ptEif
         bwfTkYxdruc+Xb2CJ9H+qHihjY18bug75XwjwGeysUarS65N9gAOq9A7V2tXSCtXvZ8o
         8KPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798772499; x=1799377299;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dgCBADYnD/r9C6cFZt9Nc1NpVBtOj0nZvRkYEKPkodA=;
        b=dTOKG7tPnN5xsFvNPz6nAAVo8GCxbfsmnW06NwNqIFrZwMuEla3j4SwBF4nXh+kmCF
         MeMKwHfgy1/ufSv/6JZpqOkivGpzeYGMRzGQ/1F8V8VKNLZlVZnR4lKc4zkX4Q3lyNNZ
         unktR1M+DUk2cwem0rcSiBQtKaAPwGEPDXV4edg5aT1xASp0SAZHs2gsSI578PGV/ggR
         kSQAaeuGY+BPd5dDJik92gRzmZkLdcZGzexVi+MvjiuTa/j92gzuldr5unllQzzRGSlz
         ZY5k16BojpWT+GgEn0Ie+K9WbRhpytZkCyIfHYGmhKw8pFDFD5TQlts3VigM4i7bAR1E
         X+XA==
X-Forwarded-Encrypted: i=1; AL+hErHS5/mvTXVwYPGlHc85AdU+HtsUb9DwvCGDtT40+AGP69IluY9mZBv1TGcF1FmOF4X1MhAN8BXkTcEW/VI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYbuP4RIuFjGApn1jbllb79y8fulUlnndPe28pF3wAOqbZ1Edz
	EuGRtmHACLHAGN+u7Q1DHPD1J2orkRsaFPCZ2tQ1SuAb/UeOPgiPkPM=
X-Gm-Gg: AZFdTZec6xqsC68LT/FLgikUGTwp6Kt+4ydXDwlIkFn+GHP60DaveS5P27Qv4VnO5jr
	D8Icyf0hPb3o6rCCAyq9tBkemo5V/tfxHAN1kfVrS3B2GjGIDddtc1+UQXe9m99MYB786N7zHNo
	6w+ANN72X41D+YARCLuicaKOns1lT2SJQNLTA+BuKfv58CESf9FbTP5RkuTkWCaIb6tlMJz0ZzS
	qWP2KE1g0dcDQPEhbDaKE2dEuJyZh09+47mqGpCI/FHt0eKHl6BvPhxauV5ah6fdXuczpNaQOae
	CwVwJOI4AgT150KIcCuRPuRggHWHmZhjTJP+D3xlFzpmSA9SY8D4nUej0Uf+4kbFHeluPD5MUaU
	TGbHD201odo8abcqOMvs5OJr12iy1SbfqIaRJuHGyy4lwHqQtA5TbweZkYGhNPgBrkF7VGJh6yl
	fyB8AR9ZMbcQMhs6afxqr7p8egt6alFqh1mbN5bycJR4yc2V0+PGdc/yR+e9c/Dud/yBszTod/y
	U7yYxof2kAaV+L5hy7o025KvoJbcnrgYc9kxy/FgOka5TTl5twetUlHDmVvYuiisujJVLBUTeM6
	tMzcvOVjCXthbxMZ5O3fkY+kbOAU0wZRD0xtXLKnQvHwQjaVL7rCDkeqFRSXUazbpt5hlqgTPLz
	uHHYgwBT6/NR2n8V6
X-Received: by 2002:a17:903:1b6d:b0:2ef:d46a:aa2b with SMTP id d9443c01a7336-2f772140fcdmr219855385ad.38.1798772499099;
        Thu, 31 Dec 2026 19:01:39 -0800 (PST)
Received: from localhost.localdomain ([103.175.98.14])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f749003e7fsm229540095ad.64.2026.12.31.19.01.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:01:38 -0800 (PST)
From: dangyuyan <dangyuyan0427@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuyan Dang <dangyuyan0427@gmail.com>
Subject: [BUG] io_uring/mock_file: kernel BUG and hard-IRQ NULL pointer dereference on sync read/write with rw_delay_ns > 0
Date: Fri,  1 Jan 2027 11:01:25 +0800
Message-Id: <20270101030125.77-1-dangyuyan0427@gmail.com>
X-Mailer: git-send-email 2.39.2.windows.1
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

From: Yuyan Dang <dangyuyan0427@gmail.com>

Hi io_uring maintainers,

While fuzzing /dev/io_uring_mock on Linux 7.3.10, I found a deterministic
crash (kernel BUG in new_sync_read()/new_sync_write() followed by a hard-IRQ
NULL function pointer jump / stack UAF in io_mock_rw_timer_expired()) when
performing synchronous read() or write() on a mock file created with
rw_delay_ns > 0.

Root Cause
==========
In io_uring/mock_file.c, io_mock_read_iter() and io_mock_write_iter() call
io_mock_delay_rw(iocb, len) whenever mf->rw_delay_ns != 0 without checking
is_sync_kiocb(iocb):

    static ssize_t io_mock_read_iter(struct kiocb *iocb, struct iov_iter *to)
    {
        ...
        nr_zeroed = iov_iter_zero(len, to);
        if (!mf->rw_delay_ns || nr_zeroed != len)
            return nr_zeroed;

        return io_mock_delay_rw(iocb, len);
    }

    static ssize_t io_mock_write_iter(struct kiocb *iocb, struct iov_iter *from)
    {
        ...
        if (!mf->rw_delay_ns) {
            iov_iter_advance(from, len);
            return len;
        }

        return io_mock_delay_rw(iocb, len);
    }

When userspace invokes synchronous read()/write()/pread64()/pwrite64() on
the mock fd:
1. new_sync_read() / new_sync_write() allocates `struct kiocb` on the kernel
   stack with `ki_complete == NULL` (is_sync_kiocb(iocb) == true).
2. io_mock_delay_rw() stores that on-stack `iocb` pointer into `mio->iocb`,
   arms an hrtimer (`io_mock_rw_timer_expired`), and returns `-EIOCBQUEUED`.
3. new_sync_read() / new_sync_write() immediately hits
   `BUG_ON(ret == -EIOCBQUEUED)` at fs/read_write.c:496 (or :598).
4. Once `rw_delay_ns` expires in hard IRQ (`hrtimer_interrupt`),
   io_mock_rw_timer_expired() writes to the on-stack `iocb->private` and
   invokes `iocb->ki_complete(iocb, mio->res)`, jumping to `RIP: 0x0`
   (`Kernel panic - not syncing: Fatal exception in interrupt`).

(As an aside, io_mock_rw_timer_expired() also calls kfree(mio) directly
from hard-IRQ hrtimer context.)

Kernel Log (Linux 7.3.10)
=========================
[  156.506787][ T9362] ------------[ cut here ]------------
[  156.506857][ T9362] kernel BUG at fs/read_write.c:496!
[  156.507201][    C1] BUG: kernel NULL pointer dereference, address: 0000000000000000
[  156.510121][    C1] #PF: supervisor instruction fetch in kernel mode
[  156.510121][    C1] #PF: error_code(0x0010) - not-present page
[  156.510121][    C1] Oops: Oops: 0010 [#1] SMP KASAN NOPTI
[  156.510121][    C1] CPU: 1 UID: 0 PID: 9362 Comm: repro Tainted: G                 N  7.3.10 #1 PREEMPT(full)
[  156.510121][    C1] Tainted: [N]=TEST
[  156.510121][    C1] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[  156.510121][    C1] RIP: 0010:0x0
[  156.510121][    C1] Call Trace:
[  156.510121][    C1]  <IRQ>
[  156.510121][    C1]  io_mock_rw_timer_expired+0xa5/0xe0
[  156.510121][    C1]  __hrtimer_run_queues+0x182/0xa20
[  156.510121][    C1]  hrtimer_interrupt+0x43c/0xa40
[  156.510121][    C1]  __sysvec_apic_timer_interrupt+0x10d/0x460
[  156.510121][    C1]  sysvec_apic_timer_interrupt+0xa3/0xc0
[  156.510121][    C1]  </IRQ>
[  156.510121][    C1]  <TASK>
[  156.510121][    C1]  asm_sysvec_apic_timer_interrupt+0x1a/0x20
[  156.510121][    C1] RIP: 0010:do_error_trap+0xe8/0x240
[  156.510121][    C1]  handle_invalid_op+0x34/0x40
[  156.510121][    C1]  exc_invalid_op+0x5d/0x80
[  156.510121][    C1]  asm_exc_invalid_op+0x1a/0x20
[  156.510121][    C1] RIP: 0010:vfs_read+0xa58/0xc70
[  156.510121][    C1]  ksys_read+0x121/0x240
[  156.510121][    C1]  do_syscall_64+0x112/0x740
[  156.510121][    C1]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[  156.510121][    C1]  </TASK>
[  156.510121][    C1] Kernel panic - not syncing: Fatal exception in interrupt

Minimal Reproducer
==================
Compile with `gcc -O2 -o repro repro_mock_sync_rw.c` and run as root (with
CONFIG_IO_URING_MOCK_FILE=y):

```c
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/io_uring.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/syscall.h>
#include <unistd.h>

#ifndef IORING_OP_URING_CMD
#define IORING_OP_URING_CMD 46
#endif
#define IORING_MOCK_MGR_CMD_CREATE 1

struct io_uring_mock_create {
    uint32_t out_fd;
    uint32_t flags;
    uint64_t file_size;
    uint64_t rw_delay_ns;
    uint64_t __resv[13];
};

static int sys_io_uring_setup(unsigned entries, struct io_uring_params *p)
{
    return syscall(__NR_io_uring_setup, entries, p);
}

static int sys_io_uring_enter(int fd, unsigned to_submit, unsigned min_complete, unsigned flags)
{
    return syscall(__NR_io_uring_enter, fd, to_submit, min_complete, flags, NULL, 0);
}

int main(void)
{
    int mgr_fd = open("/dev/io_uring_mock", O_RDWR);
    if (mgr_fd < 0) {
        perror("open(/dev/io_uring_mock)");
        return 1;
    }

    struct io_uring_params p;
    memset(&p, 0, sizeof(p));
    int ring_fd = sys_io_uring_setup(8, &p);
    if (ring_fd < 0) {
        perror("io_uring_setup");
        return 1;
    }

    size_t sq_sz = p.sq_off.array + p.sq_entries * sizeof(uint32_t);
    size_t cq_sz = p.cq_off.cqes + p.cq_entries * sizeof(struct io_uring_cqe);
    if (cq_sz > sq_sz)
        sq_sz = cq_sz;

    void *sq_ptr = mmap(NULL, sq_sz, PROT_READ | PROT_WRITE, MAP_SHARED | MAP_POPULATE,
                        ring_fd, IORING_OFF_SQ_RING);
    struct io_uring_sqe *sqes = mmap(NULL, p.sq_entries * sizeof(struct io_uring_sqe),
                                     PROT_READ | PROT_WRITE, MAP_SHARED | MAP_POPULATE,
                                     ring_fd, IORING_OFF_SQES);
    if (sq_ptr == MAP_FAILED || sqes == MAP_FAILED) {
        perror("mmap");
        return 1;
    }

    struct io_uring_mock_create mc;
    memset(&mc, 0, sizeof(mc));
    mc.file_size = 4096;
    mc.rw_delay_ns = 1000000; /* 1 ms async delay */

    struct io_uring_sqe *sqe = &sqes[0];
    memset(sqe, 0, sizeof(*sqe));
    sqe->opcode = IORING_OP_URING_CMD;
    sqe->fd = mgr_fd;
    sqe->off = IORING_MOCK_MGR_CMD_CREATE; /* cmd_op shares union with off */
    sqe->addr = (uint64_t)(uintptr_t)&mc;
    sqe->len = sizeof(mc);

    uint32_t *sq_array = (uint32_t *)((char *)sq_ptr + p.sq_off.array);
    uint32_t *sq_tail = (uint32_t *)((char *)sq_ptr + p.sq_off.tail);
    sq_array[0] = 0;
    __sync_synchronize();
    *sq_tail = 1;

    int ret = sys_io_uring_enter(ring_fd, 1, 1, IORING_ENTER_GETEVENTS);
    if (ret < 0) {
        perror("io_uring_enter");
        return 1;
    }

    struct io_uring_cqe *cqe = (struct io_uring_cqe *)((char *)sq_ptr + p.cq_off.cqes);
    if (cqe->res < 0)
        return 1;

    char buf[16];
    read(mc.out_fd, buf, sizeof(buf));
    usleep(50000);
    return 0;
}
```

Best regards,
Yuyan Dang
