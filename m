Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294019;
	b=2xcAmV58Yz9bZqXveuuNuydVWIBiRGeKFpgFmefPZZs5t1z8qucJ8F9CAtoBaek9/ImA
	 NPN20zt3rZd1yNkDHv2vr9715lljicvh043g/olm82HFMOp4wDeNHLVJJhwS95pcEnlcF
	 ZL47FrD/ilO2fqSmYfQg0WAl/Z13mMPkRX19Naibs7WY2NbO53wQhnvkhutM9EjIw1FwM
	 m9mU9Dt5qw2VthmPVvU/3Qs2VAf3qHatP7I9tfikQtVIYJ7/eyerpDF3mveJrpiEhi71a
	 m53ClfU17QvxCbw+xWOwyeXGBA6BPMY4QDd1UVmvP3fnbjBmX0FoCGbdWZB9XlAG+Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294019;
	h=DMARC-Filter:X-Envelope-To:X-Envelope-To:Received:X-Mizu-Trace-ID:
	 X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=E7rDHtpeyIW6j+i6mUjooLgy2YS9+83j8+t5oHhOzCE=;
	b=O3HihEToj6HZ5sQnmagD8ik268hcaYYtJLjoHFXjRSwXs9oiaBD1F03DbxRupBf90MnB
	 LsT8CSFo0KyMtBqBdSNBglOopmP5OgmWs1htilavhhMm7zHQKNYLFXpXzcOsehfPayw/6
	 JZF63ZNkjUJsprs3eMN3xwOhZohAAjSXI4obBzoSzwLMhKRLSY6/yhmXEysZbjxVX0thT
	 TYl+ee1njJHjNZCk/Wm1cBUm+qenrnnINCfvcFB/teGtkoUoifljikiuZ4t75XTN2TmXg
	 Y3UQHQMHWA/vPlOj3hvuRZMQK3+e41afVLxPjWiyIrVEWKinbeOuaRJyRWQABtO91Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	arc=none smtp.remote-ip=95.215.58.20
Received: from mta1.migadu.com (out-20.mta1.migadu.com [95.215.58.20])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14419606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14419606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
X-Envelope-To: linux-kernel@vger.kernel.org
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0cf736d24c7afb55;
	Tue, 15 Dec 2026 00:20:09 +0000
X-Mizu-Trace-ID: 0cf736d24c7afb55
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 00:20:07 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: w.pannebakker@gmail.com
CC: kees@kernel.org, linux-kernel@vger.kernel.org, luto@amacapital.net,
 parri.andrea@gmail.com, wad@chromium.org
Subject: =?US-ASCII?Q?Re=3A_seccomp=3A_RECV_-EFAULT_rollback_can_undo_a_con?=
 =?US-ASCII?Q?current_SEND_and_re-deliver_a_replied_notification?=
In-Reply-To: <CAMsnJWwwAyF-tprKnnwY8sCVVSBvSQEs=3JKevstZXCWAvRhiA@mail.gmail.com>
Message-ID: <62A62817-85AF-4A7D-ADC2-7908628EF3E6@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 14 December 2026 23:22:56 GMT, Wessel Pannebakker
<w.pannebakker@gmail.com> wrote:
>Hi Kees,
>
>Summary
>
>When SECCOMP_IOCTL_NOTIF_RECV fails in copy_to_user(),
>seccomp_notify_recv()
>retakes notify_lock and resets the notification to SECCOMP_NOTIFY_INIT
>without checking that it is still SECCOMP_NOTIFY_SENT. Between the first
>mutex_unlock() and that relock, another supervisor thread can SEND a reply
>for the same id (state SENT -> REPLIED, SEND returns 0). The rollback then
>moves the REPLIED notification back to INIT, so the reply that SEND
>accepted
>is discarded and the notification is handed out again by the next RECV,
>which can reply a second time. That breaks the "Allow exactly one reply"
>rule in seccomp_notify_send().
>
>The same applies to SECCOMP_IOCTL_NOTIF_ADDFD with SECCOMP_ADDFD_FLAG_SEND
>(SENT -> REPLIED at the same point), where the fd may then be installed in
>the target while the syscall is answered again later.
>
>Only the listener holder can trigger this (its own RECV buffer has to
>fault), so I do not think it is a security issue; it is a correctness bug
>for multi-threaded supervisors, where SEND returning 0 should mean the
>reply
>was delivered.
>
>Affected
>
>kernel/seccomp.c, seccomp_notify_recv(), the "Userspace screwed up" block
>(lines 1605-1625 at 741be8d29b7e, v7.4-rc7+). The rollback was added with
>the RECV -EFAULT handling and is present in all stable trees I looked at;
>seccomp_notify_recv() and seccomp_notify_send() in 6.12.118 are identical
>to mainline, and that is the kernel the reproducer ran on.
>
>Sequence:
>
>  thread A (RECV, buf faults)        thread B (SEND id N)
>  lock; state = SENT; unlock
>                                     lock; state == SENT -> REPLIED;
>                                     complete(&ready); unlock; return 0
>  copy_to_user() fails
>  lock; find_notification(N) != NULL
>  state = INIT; requests++; unlock
>  return -EFAULT
>  (target sees INIT after waking, waits again; next RECV returns id N)
>
>Steps to reproduce
>
>The reproducer below (unprivileged, needs only no_new_privs) runs three
>threads in one process: the target issues a getppid() that the filter
>sends to the listener; supervisor thread A calls RECV with a zeroed
>PROT_READ page as buffer (passes check_zeroed_user(), fails
>copy_to_user());
>supervisor thread B spins on SEND(id, val=1111). The target runs as
>SCHED_IDLE next to a busy loop on its CPU so the rollback lands before it
>re-checks the state. After A returns -EFAULT and B returned 0, the program
>polls the listener; if the same id comes back it replies val=2222 and
>prints what the target's getppid() returned.
>
>  gcc -O2 -pthread -o r recv_efault_race.c
>  ./r faulting 2000
>  ./r control 6        # same, but A gets a writable buffer
>
>Expected vs actual
>
>Expected: once SEND(id N, val=1111) returns 0, the target's syscall returns
>1111 and id N is never received again.
>
>Actual (6.12.118, x86_64, 16 CPUs):
>
>  try 0: RECV(A)=Bad address, SEND(B, val=1111)=0 (success),
>notification id 15552787242851068017 re-delivered, second
>SEND(val=2222) accepted, target getppid() returned 2222
>  try 1: RECV(A)=Bad address, SEND(B, val=1111)=0 (success),
>notification id 15552787242851068018 re-delivered, second
>SEND(val=2222) accepted, target getppid() returned 2222
>  try 2: RECV(A)=Bad address, SEND(B, val=1111)=0 (success),
>notification id 15552787242851068019 re-delivered, second
>SEND(val=2222) accepted, target getppid() returned 2222
>  faulting buffer: 3 re-deliveries after a successful SEND
>
>Control (writable RECV buffer), 6/6:
>
>  control try 0: RECV(A)=ok, SEND(B, val=1111)=0, re-delivered=0,
>target getppid() returned 1111
>
>Suggested fix
>
>Only roll back a notification that is still in the state RECV put it in:
>
>--- a/kernel/seccomp.c
>+++ b/kernel/seccomp.c
>@@ static long seccomp_notify_recv(struct seccomp_filter *filter,
> 		mutex_lock(&filter->notify_lock);
> 		knotif = find_notification(filter, unotif.id);
>-		if (knotif) {
>+		if (knotif && knotif->state == SECCOMP_NOTIFY_SENT) {
> 			/* Reset the process to make sure it's not stuck */
> 			if (should_sleep_killable(filter, knotif))
> 				complete(&knotif->ready);
>
>RECV would still return -EFAULT, and the reply B already made stands. The
>broader alternative is what Andrea's dropped patch 4 in "[PATCH 0/4]
>seccomp: fix user-notification state transitions"
>(20261104103736.71956-1-parri.andrea@gmail.com) did: mark the notification
>SENT only after the copy succeeds, so no SEND can race the rollback at
>all.
>I have not tested either change.
>
>Notes
>
>- Andrea, Cc'd since your series touched the same rollback; this is a
>  separate consequence from the EINTR one you described.
>- The reproducer is racy by design but hit on the first attempt in each run
>  here.
>
>Disclosure: found with AI-assisted formal modelling of this code; the
>reproduction above was run on 6.12.118, whose seccomp_notify_recv() and
>seccomp_notify_send() are identical to mainline at 741be8d29b7e. Happy to
>answer questions.
>
>Wessel Pannebakker
>
>---- recv_efault_race.c ----
>// recv_efault_race.c: seccomp user-notif RECV -EFAULT rollback undoes a
>// concurrent SEND. Build: gcc -O2 -pthread -o r recv_efault_race.c
>#define _GNU_SOURCE
>#include <errno.h>
>#include <linux/filter.h>
>#include <linux/seccomp.h>
>#include <poll.h>
>#include <pthread.h>
>#include <sched.h>
>#include <stddef.h>
>#include <stdio.h>
>#include <stdlib.h>
>#include <string.h>
>#include <sys/ioctl.h>
>#include <sys/mman.h>
>#include <sys/prctl.h>
>#include <sys/syscall.h>
>#include <unistd.h>
>
>static volatile int listener = -1;
>static volatile int stage, go_b, b_done, b_ret;
>static volatile __u64 next_id;
>static volatile long target_ret;
>static void *ro_page;
>
>static void pin(int cpu) {
>	cpu_set_t s; CPU_ZERO(&s); CPU_SET(cpu, &s);
>	sched_setaffinity(0, sizeof(s), &s);
>}
>
>static void *target(void *a) {
>	struct sock_filter f[] = {
>		BPF_STMT(BPF_LD | BPF_W | BPF_ABS, offsetof(struct seccomp_data, nr)),
>		BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, __NR_getppid, 0, 1),
>		BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_USER_NOTIF),
>		BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_ALLOW),
>	};
>	struct sock_fprog p = { .len = 4, .filter = f };
>	prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0);
>	listener = syscall(__NR_seccomp, SECCOMP_SET_MODE_FILTER,
>			   SECCOMP_FILTER_FLAG_NEW_LISTENER, &p);
>	if (listener < 0) { perror("seccomp"); exit(1); }
>	pin(1);
>	for (;;) {
>		while (stage != 1) ;
>		if (a) { struct sched_param sp = {0}; sched_setscheduler(0,
>SCHED_IDLE, &sp); }
>		target_ret = syscall(__NR_getppid);
>		stage = 2;
>	}
>	return NULL;
>}
>
>static void *hog(void *a) { pin(1); for (;;) ; return NULL; }
>
>static void *sender(void *a) {
>	pin(2);
>	for (;;) {
>		while (!go_b) ;
>		struct seccomp_notif_resp r = { .id = next_id, .val = 1111 };
>		int ret;
>		do ret = ioctl(listener, SECCOMP_IOCTL_NOTIF_SEND, &r);
>		while (ret < 0 && (errno == EINPROGRESS || errno == ENOENT) && go_b);
>		b_ret = ret < 0 ? -errno : 0;
>		go_b = 0; b_done = 1;
>	}
>	return NULL;
>}
>
>static int recv_timeout(struct seccomp_notif *n, int ms) {
>	struct pollfd pf = { .fd = listener, .events = POLLIN };
>	if (poll(&pf, 1, ms) <= 0) return -1;
>	memset(n, 0, sizeof(*n));
>	return ioctl(listener, SECCOMP_IOCTL_NOTIF_RECV, n);
>}
>
>int main(int argc, char **argv) {
>	setvbuf(stdout, NULL, _IONBF, 0);
>	int control = argc > 1 && !strcmp(argv[1], "control");
>	int tries = argc > 2 ? atoi(argv[2]) : 20000, hits = 0;
>	pthread_t t, h, s;
>	ro_page = mmap(NULL, 4096, PROT_READ, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
>	pthread_create(&t, NULL, target, (void *)1);
>	while (listener < 0) ;
>	pin(0);
>	/* learn the current id with one normal round trip */
>	struct seccomp_notif n; struct seccomp_notif_resp r = {0};
>	stage = 1;
>	if (recv_timeout(&n, 2000)) { perror("recv0"); return 1; }
>	r.id = n.id; r.val = 7; ioctl(listener, SECCOMP_IOCTL_NOTIF_SEND, &r);
>	while (stage != 2) ;
>	next_id = n.id + 1;
>	if (getenv("DBG")) fprintf(stderr, "learned id %llu\n", (unsigned
>long long)n.id);
>	pthread_create(&h, NULL, hog, NULL);
>	pthread_create(&s, NULL, sender, NULL);
>	for (int i = 0; i < tries; i++) {
>		b_done = 0; b_ret = 1; go_b = 1;
>		stage = 1;
>		usleep(200);
>		void *buf = control ? (void *)&n : ro_page;
>		if (control) memset(&n, 0, sizeof(n));
>		int a = ioctl(listener, SECCOMP_IOCTL_NOTIF_RECV, buf);
>		int aerr = a < 0 ? errno : 0;
>		if (getenv("DBG") && i < 3) fprintf(stderr, "A recv=%d errno=%d\n", a, aerr);
>		while (!b_done) { if (aerr) { /* sender may spin forever if A rolled
>back first */ }
>			struct timespec ts = {0, 100000}; nanosleep(&ts, NULL);
>			if (!b_done && aerr) { go_b = 0; }
>		}
>		if (getenv("DBG") && i < 3) fprintf(stderr, "  b_done ret=%d
>stage=%d\n", b_ret, stage);
>		/* drain: did the notification come back after B's successful SEND? */
>		int redelivered = 0;
>		if (stage != 2) {
>			if (recv_timeout(&n, 50) == 0) {
>				if (n.id == next_id && b_ret == 0) redelivered = 1;
>				struct seccomp_notif_resp r2 = { .id = n.id, .val = 2222 };
>				ioctl(listener, SECCOMP_IOCTL_NOTIF_SEND, &r2);
>			}
>		}
>		while (stage != 2) {
>			/* still waiting: B never replied; reply now */
>			if (recv_timeout(&n, 50) == 0) {
>				struct seccomp_notif_resp r3 = { .id = n.id, .val = 3333 };
>				ioctl(listener, SECCOMP_IOCTL_NOTIF_SEND, &r3);
>			}
>		}
>		if (getenv("DBG") && i < 3) fprintf(stderr, "  drained redeliv=%d
>ret=%ld\n", redelivered, target_ret);
>		if (control) { printf("control try %d: RECV(A)=%s, SEND(B,
>val=1111)=%d, re-delivered=%d, target getppid() returned %ld\n", i,
>aerr ? strerror(aerr) : "ok", b_ret, redelivered, target_ret); }
>		if (redelivered) {
>			hits++;
>			printf("try %d: RECV(A)=%s, SEND(B, val=1111)=%s, notification id
>%llu re-delivered, "
>			       "second SEND(val=2222) accepted, target getppid() returned %ld\n",
>			       i, aerr ? strerror(aerr) : "ok", b_ret == 0 ? "0 (success)" : "fail",
>			       (unsigned long long)next_id, target_ret);
>			if (hits >= 3) break;
>		}
>		next_id++;
>		if (getenv("DBG") && i % 100 == 0) fprintf(stderr, "i=%d aerr=%d
>b_ret=%d\n", i, aerr, b_ret);
>	}
>	printf("%s: %d re-deliveries after a successful SEND\n", control ?
>"control (writable buffer)" : "faulting buffer", hits);
>	return 0;
>}

yeah, cheers, it's a real bug, your patch,

diff --git a/kernel/seccomp.c b/kernel/seccomp.c
index 3eecba5cc..e89796d13 100644
--- a/kernel/seccomp.c
+++ b/kernel/seccomp.c
@@ -1614,7 +1614,7 @@ static long seccomp_notify_recv(struct seccomp_filter *filter,
 		 */
 		mutex_lock(&filter->notify_lock);
 		knotif = find_notification(filter, unotif.id);
-		if (knotif) {
+		if (knotif && knotif->state == SECCOMP_NOTIFY_SENT) {
 			/* Reset the process to make sure it's not stuck */
 			if (should_sleep_killable(filter, knotif))
 				complete(&knotif->ready);

Looks fine to me as a fix too, but let me suggest a commit description 


seccomp: do not roll back a replied notification on RECV fault

If RECV faults copying to userspace it resets the notification to
INIT, even if another thread already replied. SEND returned 0,
then the same id is handed out again and answered twice, which isn't good
because of the fact that SEND already returned 0, so that
userspace already thinks that the reply was delivered, then the same
id came back, then got answered yet again

Only roll back a notification still considered "SENT".

also, this should be CC stabled, so,

CC: All Applicable <stable@vger.kernel.org>




>
>

--- Thanks!
