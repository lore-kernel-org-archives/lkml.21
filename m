Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797290580;
	b=JMPeOMum/PenerAmUem+nFE80EfijSDehGTT+Z03NhpEB/nIjgyCImDeUEgRVjgIwH+D
	 rjyqh+a1We15IkDFTYI1pMcAbU7GOlZIhfMgulCAkiBZpEGGi7q5haR5eBg5uk0tihVyD
	 lrnNFe+saZ+FTVjN1HSd3Dof5tBCqLSU/xJDG2AUY4uJ+/UrDJl1QdoTAk76E5V9ttJ9k
	 R3KO/G9fqaMOM49KadOjI70ejAkFUTUgNfq5bnWaRLKLF+9NQiljCIiqx2Ic98g9DiZ4g
	 yDqK9Z9BhsLNf/YyU8ULbu3GoF6SetcTq8KNuyGtgePsl78LK6Sij8qUGTf2yu2J6iQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=ldYcd1Hgh8r8BjzQad6FD3nZFld9RHVbug0Xv7oSyCY=;
	b=OPEoxlveYscempfoosId7uSoqJe8rqYmo3JArC8CFXRFqp3/dNK+ROescrW7Mix09YlQ
	 qM9FMYwqogBBB5GnERhKmPMsFRcaWmLUV9Fb7bKfJXeJlx0f32467Lj/w45eD9jfqyzNo
	 pZTE0MSSt12w7QrQueTZmQreASeZpQctUQo2nd57YZTZPvd6kTrx0z+OBeKEalA87F/dr
	 9o72fmcmwXJFrm6b8hkz6lfFf8X9l7tgvpfx1wb5PHFjhVVp1HB/hzo3ZFwNrsPM5baAD
	 ncEVwbEWjcQip/hG2Sk4tuBzO4hJzSNOiybYzu15dCKMeOCfc5D4B4UFZMhK+sMIrEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9caNLoB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1CD606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E1CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9caNLoB
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so48877a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:23:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797290579; cv=none;
        d=google.com; s=arc-20260327;
        b=PUw3mPRily0KCZ6eiwN6gKcYGYz1lG2LuL3Wj6xR51GFD8tyQOqf4L3kzu4QbzHi7i
         Ct0YSLT5QZ1p1pDZ4p3HSb57FCEnxWhXDuJYIVmrNiY2iN9oDnz4BCTHebXxeaabW5VW
         oNIdLW5S7lR+c9lN2Nf2sJX97xyqAltqd21H9AdMk0ntUY5OP69tmly5bmqPOrK5aGoV
         51O+EUAHKLCFg2rgEDB+dBRUkJiM9GrK3EVMlvwyPTqWYSGJNuTXwsVC9sNUzt0PHcvC
         +ze8u7ret0T1nnMMilhhtzXlJFqiXqIsmQKLTyV719gL+U8YRYrbMy1xG1Q75HQIDnTq
         vDQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=ldYcd1Hgh8r8BjzQad6FD3nZFld9RHVbug0Xv7oSyCY=;
        fh=DEGiA1N2qwGn+mHkKglq0fYHfDeAMXf15VLxNNp5Bow=;
        b=cWBEzg9dFpE18AG+abCo1+7/2gM+C+7UX8aIgWpO9tRO7aQijugtf4Td+4Pwoj3ng3
         J1faWC4NGpTUcmoTvi0ptTD4kMWjPLP4tXwpiCCnojCzEQpRU4GYgebag6wlxA4mzHhq
         thi3IavwLj0+pFSUN2vFGXiTFDpKIgJ7HC2+gpiFYG78J3Zk5y4lb8oFGsE2Ea0kAPoc
         gI/YCGFTX8jQgOH4cm37zvJmRgZzjo7CGVAV/uFc+D+uIKQj+baRx4+S+SIv0e4bsP0p
         8Y74Rl8D9aa2iTdQU2kB/Bh/n3DOgMzWCyEe1PIu8v2PeemW1wuUA7LgNh0h9cUuSn3E
         b9+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797290579; x=1797895379; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ldYcd1Hgh8r8BjzQad6FD3nZFld9RHVbug0Xv7oSyCY=;
        b=I9caNLoBClxR1V9pt/IGXEhgeyu2kJAaHHIelLWeFR19TFRm6ausLQ1BMvFtXzdyu/
         gjsgy4BphSmY+eT3ADHOklFTy/xAIfYg0cYpOeQzgNp1BCvrkwENac4hFJpn9fE2ra71
         RVgXhvDQHrukcYounQ1sSjsqhSFuO+Oh7QNEKyF+vfvrN2+FCWXsFO4miPu+uIgbJMWJ
         oXqMLIISM97pA4UbBGwLtuC55o83B02JqIV1hFwNm5YB/6vdkwJirNu1KlFpzRKZCK59
         EVBVzc5EgnHhnbo69BLF8/j0cRHC/1JlDMFGRnJp35JUNhjdr+FXZRb31BLekBvQJGnW
         SM2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797290579; x=1797895379;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ldYcd1Hgh8r8BjzQad6FD3nZFld9RHVbug0Xv7oSyCY=;
        b=25Ajf8waNzJ8jTx48LSxNf4MdgKBVxmFW7jixdhRHQU7gn/N/tWdFosIipRJyQOq1W
         23imFkLasanPRms3XLb3FaNnu1IssXfqKGxNyz/DXunRiHYs0zxUxkNIVr6/mxoCu2uG
         sHBOAPusVZ/M2bcWKrGar0TP3vqUJQciz2BLsh/IsM4OJMlP6U6I2ZILjD6nY6y+oq0g
         c/1fPN9t8HoxaIYrP+U6FKsQryQd+09SJqb0KNl5I3sHXnsx4S7DFsZy7LaZ2oXlqZmA
         8d3EdCOZK3e/BXHXiaiWT4RGmwUz7F+Q/ad76IqgZHutZoLWn/NbBLCi+CJnjS+YHCXV
         nOhw==
X-Forwarded-Encrypted: i=1; AL+hErGpo47D6h6DpFl450WMO1n7naKpRES7ko6s59KvCu1kY33QE6DKnKe++Cu+6fNLsocuNqyUyvp/OG9mI80=@vger.kernel.org
X-Gm-Message-State: AB4q+uGm+Ca683rdveuk2vUN+mJSqTtB8u0BT/hh5OfRRpEC8+BgNDqm
	9rj3oXN6ycoZJL5b5zYvZkP5K5SivNuFRbaWJBAkeu2mP47Fu4dbClH40h4a34LB6lR35wUj+E5
	9vivOxeC8IWkTQCk+XuAriDDnkDeAMeQ=
X-Gm-Gg: AZFdTZe3phQY/Fyl1YidXCjbvAzbInhsXZSkqbY+026YlyjTEHuZie9HqA6di/SoNR3
	AJmeVeDG77/1qhSs15XVtnv3Si5KF7ZSnptXv+GylhmxvhoJrnToSt2MFSdsf0xLrA0EM3DbCar
	7vC74gGYS8askStQMY4Xpk6IOoCntdhzlmJA2MJWjOdkw9C7ioaw/cqahpibVQZBP7LtXS2vQOE
	Hof5QF/7loGmkzMQmsnCqwdfHAUtpxRH4axElH7zhM7G7Pd4z1jt8GAGiZpmgqm9JGEQqJml4L+
	u24+t0e4AcN4FW6ySCpGDqUbB6I0LGv9VRN+4dtrTfelZpxpY23vRPDPKFviDVPcEWaYM30Kcz3
	UDNDnbiYM4c5k7CEk4nWa7B8USlKNrEdcG1ldIfIYQAsY5VdSUas1gBHM8B4PmvoL2D11BgRQzq
	MJhcdBWfWlksaIyGbuF2LxHLGcMzDkXaHONT/UceFJz9IL8Mmfsq55
X-Received: by 2002:a05:6402:42c8:b0:6bc:3179:8ed4 with SMTP id
 4fb4d7f45d1cf-6c7f9ccbf6cmr101933a12.17.1797290578448; Mon, 14 Dec 2026
 15:22:58 -0800 (PST)
Received: from 665971131155 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 15:22:56 -0800
Received: from 665971131155 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 15:22:55 -0800
From: Wessel Pannebakker <w.pannebakker@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 15:22:56 -0800
X-Gm-Features: Aa3M54r1e4QI-KkrgXKIMpvt3ZJrm2KGVSHuosiNWOmuX21OupnBKnGHyIik3UI
Message-ID: <CAMsnJWwwAyF-tprKnnwY8sCVVSBvSQEs=3JKevstZXCWAvRhiA@mail.gmail.com>
Subject: seccomp: RECV -EFAULT rollback can undo a concurrent SEND and
 re-deliver a replied notification
To: Kees Cook <kees@kernel.org>
Cc: Andy Lutomirski <luto@amacapital.net>, Will Drewry <wad@chromium.org>, 
	Andrea Parri <parri.andrea@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Kees,

Summary

When SECCOMP_IOCTL_NOTIF_RECV fails in copy_to_user(), seccomp_notify_recv()
retakes notify_lock and resets the notification to SECCOMP_NOTIFY_INIT
without checking that it is still SECCOMP_NOTIFY_SENT. Between the first
mutex_unlock() and that relock, another supervisor thread can SEND a reply
for the same id (state SENT -> REPLIED, SEND returns 0). The rollback then
moves the REPLIED notification back to INIT, so the reply that SEND accepted
is discarded and the notification is handed out again by the next RECV,
which can reply a second time. That breaks the "Allow exactly one reply"
rule in seccomp_notify_send().

The same applies to SECCOMP_IOCTL_NOTIF_ADDFD with SECCOMP_ADDFD_FLAG_SEND
(SENT -> REPLIED at the same point), where the fd may then be installed in
the target while the syscall is answered again later.

Only the listener holder can trigger this (its own RECV buffer has to
fault), so I do not think it is a security issue; it is a correctness bug
for multi-threaded supervisors, where SEND returning 0 should mean the reply
was delivered.

Affected

kernel/seccomp.c, seccomp_notify_recv(), the "Userspace screwed up" block
(lines 1605-1625 at 741be8d29b7e, v7.4-rc7+). The rollback was added with
the RECV -EFAULT handling and is present in all stable trees I looked at;
seccomp_notify_recv() and seccomp_notify_send() in 6.12.118 are identical
to mainline, and that is the kernel the reproducer ran on.

Sequence:

  thread A (RECV, buf faults)        thread B (SEND id N)
  lock; state = SENT; unlock
                                     lock; state == SENT -> REPLIED;
                                     complete(&ready); unlock; return 0
  copy_to_user() fails
  lock; find_notification(N) != NULL
  state = INIT; requests++; unlock
  return -EFAULT
  (target sees INIT after waking, waits again; next RECV returns id N)

Steps to reproduce

The reproducer below (unprivileged, needs only no_new_privs) runs three
threads in one process: the target issues a getppid() that the filter
sends to the listener; supervisor thread A calls RECV with a zeroed
PROT_READ page as buffer (passes check_zeroed_user(), fails copy_to_user());
supervisor thread B spins on SEND(id, val=1111). The target runs as
SCHED_IDLE next to a busy loop on its CPU so the rollback lands before it
re-checks the state. After A returns -EFAULT and B returned 0, the program
polls the listener; if the same id comes back it replies val=2222 and
prints what the target's getppid() returned.

  gcc -O2 -pthread -o r recv_efault_race.c
  ./r faulting 2000
  ./r control 6        # same, but A gets a writable buffer

Expected vs actual

Expected: once SEND(id N, val=1111) returns 0, the target's syscall returns
1111 and id N is never received again.

Actual (6.12.118, x86_64, 16 CPUs):

  try 0: RECV(A)=Bad address, SEND(B, val=1111)=0 (success),
notification id 15552787242851068017 re-delivered, second
SEND(val=2222) accepted, target getppid() returned 2222
  try 1: RECV(A)=Bad address, SEND(B, val=1111)=0 (success),
notification id 15552787242851068018 re-delivered, second
SEND(val=2222) accepted, target getppid() returned 2222
  try 2: RECV(A)=Bad address, SEND(B, val=1111)=0 (success),
notification id 15552787242851068019 re-delivered, second
SEND(val=2222) accepted, target getppid() returned 2222
  faulting buffer: 3 re-deliveries after a successful SEND

Control (writable RECV buffer), 6/6:

  control try 0: RECV(A)=ok, SEND(B, val=1111)=0, re-delivered=0,
target getppid() returned 1111

Suggested fix

Only roll back a notification that is still in the state RECV put it in:

--- a/kernel/seccomp.c
+++ b/kernel/seccomp.c
@@ static long seccomp_notify_recv(struct seccomp_filter *filter,
 		mutex_lock(&filter->notify_lock);
 		knotif = find_notification(filter, unotif.id);
-		if (knotif) {
+		if (knotif && knotif->state == SECCOMP_NOTIFY_SENT) {
 			/* Reset the process to make sure it's not stuck */
 			if (should_sleep_killable(filter, knotif))
 				complete(&knotif->ready);

RECV would still return -EFAULT, and the reply B already made stands. The
broader alternative is what Andrea's dropped patch 4 in "[PATCH 0/4]
seccomp: fix user-notification state transitions"
(20261104103736.71956-1-parri.andrea@gmail.com) did: mark the notification
SENT only after the copy succeeds, so no SEND can race the rollback at all.
I have not tested either change.

Notes

- Andrea, Cc'd since your series touched the same rollback; this is a
  separate consequence from the EINTR one you described.
- The reproducer is racy by design but hit on the first attempt in each run
  here.

Disclosure: found with AI-assisted formal modelling of this code; the
reproduction above was run on 6.12.118, whose seccomp_notify_recv() and
seccomp_notify_send() are identical to mainline at 741be8d29b7e. Happy to
answer questions.

Wessel Pannebakker

---- recv_efault_race.c ----
// recv_efault_race.c: seccomp user-notif RECV -EFAULT rollback undoes a
// concurrent SEND. Build: gcc -O2 -pthread -o r recv_efault_race.c
#define _GNU_SOURCE
#include <errno.h>
#include <linux/filter.h>
#include <linux/seccomp.h>
#include <poll.h>
#include <pthread.h>
#include <sched.h>
#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mman.h>
#include <sys/prctl.h>
#include <sys/syscall.h>
#include <unistd.h>

static volatile int listener = -1;
static volatile int stage, go_b, b_done, b_ret;
static volatile __u64 next_id;
static volatile long target_ret;
static void *ro_page;

static void pin(int cpu) {
	cpu_set_t s; CPU_ZERO(&s); CPU_SET(cpu, &s);
	sched_setaffinity(0, sizeof(s), &s);
}

static void *target(void *a) {
	struct sock_filter f[] = {
		BPF_STMT(BPF_LD | BPF_W | BPF_ABS, offsetof(struct seccomp_data, nr)),
		BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, __NR_getppid, 0, 1),
		BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_USER_NOTIF),
		BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_ALLOW),
	};
	struct sock_fprog p = { .len = 4, .filter = f };
	prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0);
	listener = syscall(__NR_seccomp, SECCOMP_SET_MODE_FILTER,
			   SECCOMP_FILTER_FLAG_NEW_LISTENER, &p);
	if (listener < 0) { perror("seccomp"); exit(1); }
	pin(1);
	for (;;) {
		while (stage != 1) ;
		if (a) { struct sched_param sp = {0}; sched_setscheduler(0,
SCHED_IDLE, &sp); }
		target_ret = syscall(__NR_getppid);
		stage = 2;
	}
	return NULL;
}

static void *hog(void *a) { pin(1); for (;;) ; return NULL; }

static void *sender(void *a) {
	pin(2);
	for (;;) {
		while (!go_b) ;
		struct seccomp_notif_resp r = { .id = next_id, .val = 1111 };
		int ret;
		do ret = ioctl(listener, SECCOMP_IOCTL_NOTIF_SEND, &r);
		while (ret < 0 && (errno == EINPROGRESS || errno == ENOENT) && go_b);
		b_ret = ret < 0 ? -errno : 0;
		go_b = 0; b_done = 1;
	}
	return NULL;
}

static int recv_timeout(struct seccomp_notif *n, int ms) {
	struct pollfd pf = { .fd = listener, .events = POLLIN };
	if (poll(&pf, 1, ms) <= 0) return -1;
	memset(n, 0, sizeof(*n));
	return ioctl(listener, SECCOMP_IOCTL_NOTIF_RECV, n);
}

int main(int argc, char **argv) {
	setvbuf(stdout, NULL, _IONBF, 0);
	int control = argc > 1 && !strcmp(argv[1], "control");
	int tries = argc > 2 ? atoi(argv[2]) : 20000, hits = 0;
	pthread_t t, h, s;
	ro_page = mmap(NULL, 4096, PROT_READ, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
	pthread_create(&t, NULL, target, (void *)1);
	while (listener < 0) ;
	pin(0);
	/* learn the current id with one normal round trip */
	struct seccomp_notif n; struct seccomp_notif_resp r = {0};
	stage = 1;
	if (recv_timeout(&n, 2000)) { perror("recv0"); return 1; }
	r.id = n.id; r.val = 7; ioctl(listener, SECCOMP_IOCTL_NOTIF_SEND, &r);
	while (stage != 2) ;
	next_id = n.id + 1;
	if (getenv("DBG")) fprintf(stderr, "learned id %llu\n", (unsigned
long long)n.id);
	pthread_create(&h, NULL, hog, NULL);
	pthread_create(&s, NULL, sender, NULL);
	for (int i = 0; i < tries; i++) {
		b_done = 0; b_ret = 1; go_b = 1;
		stage = 1;
		usleep(200);
		void *buf = control ? (void *)&n : ro_page;
		if (control) memset(&n, 0, sizeof(n));
		int a = ioctl(listener, SECCOMP_IOCTL_NOTIF_RECV, buf);
		int aerr = a < 0 ? errno : 0;
		if (getenv("DBG") && i < 3) fprintf(stderr, "A recv=%d errno=%d\n", a, aerr);
		while (!b_done) { if (aerr) { /* sender may spin forever if A rolled
back first */ }
			struct timespec ts = {0, 100000}; nanosleep(&ts, NULL);
			if (!b_done && aerr) { go_b = 0; }
		}
		if (getenv("DBG") && i < 3) fprintf(stderr, "  b_done ret=%d
stage=%d\n", b_ret, stage);
		/* drain: did the notification come back after B's successful SEND? */
		int redelivered = 0;
		if (stage != 2) {
			if (recv_timeout(&n, 50) == 0) {
				if (n.id == next_id && b_ret == 0) redelivered = 1;
				struct seccomp_notif_resp r2 = { .id = n.id, .val = 2222 };
				ioctl(listener, SECCOMP_IOCTL_NOTIF_SEND, &r2);
			}
		}
		while (stage != 2) {
			/* still waiting: B never replied; reply now */
			if (recv_timeout(&n, 50) == 0) {
				struct seccomp_notif_resp r3 = { .id = n.id, .val = 3333 };
				ioctl(listener, SECCOMP_IOCTL_NOTIF_SEND, &r3);
			}
		}
		if (getenv("DBG") && i < 3) fprintf(stderr, "  drained redeliv=%d
ret=%ld\n", redelivered, target_ret);
		if (control) { printf("control try %d: RECV(A)=%s, SEND(B,
val=1111)=%d, re-delivered=%d, target getppid() returned %ld\n", i,
aerr ? strerror(aerr) : "ok", b_ret, redelivered, target_ret); }
		if (redelivered) {
			hits++;
			printf("try %d: RECV(A)=%s, SEND(B, val=1111)=%s, notification id
%llu re-delivered, "
			       "second SEND(val=2222) accepted, target getppid() returned %ld\n",
			       i, aerr ? strerror(aerr) : "ok", b_ret == 0 ? "0 (success)" : "fail",
			       (unsigned long long)next_id, target_ret);
			if (hits >= 3) break;
		}
		next_id++;
		if (getenv("DBG") && i % 100 == 0) fprintf(stderr, "i=%d aerr=%d
b_ret=%d\n", i, aerr, b_ret);
	}
	printf("%s: %d re-deliveries after a successful SEND\n", control ?
"control (writable buffer)" : "faulting buffer", hits);
	return 0;
}
