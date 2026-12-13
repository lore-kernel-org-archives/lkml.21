Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126566;
	b=dNskbdPAQF9RYc0YZ4CTrlA7uSApDh2wNAN1YxOOXJQyI/ariIVUotCLlhXoAcF2c75R
	 YSXszFYvMKxC5Wgi7hQbefFNHkOGst3Jm62mcfgRXtT6nwRMdFWg2W9RDjDnBSN4jcJHY
	 QjAEp3X7WObD7Ec8OpYfuMPYrJdhAriTUsM0MgXw/DP6kOCMBeheagy9ubHyEfsFV0HeE
	 7w5wi62ia+/mCL+Rf7OePQBdkWziN7WN9KBBHKFSpuqSc3/MyGZM9tgymzKh4m2sT/Oe5
	 GWgi0s88x/Cg/Yon+HY0+RQIKrK4Vao0mic84DfegzZ8kMLjytLlpBHrT1BAiQr1tjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fUSspal1pk2+7C/brMWJQ3JrVdy1EcuSXctqPSejDLk=;
	b=p0FXabHovjxK2Qh2uzJlOKbNzM3uIBNdbltxFnVtjIm8MhLjV3jSahHvSWPVQ1WymHxP
	 ByThfal2aahQU8pnfRf4tgZy28wMQNOLSMY/pjrGwzLWcHVSE+D9dIZibhYRO/zfYWftd
	 swSZhpneiad1vlS0CVlPLqg8XpWc2afr1Iuf8NF7m2mdN7Cn6h4lEx6+oSS9yH777uH3P
	 4z9m5teM9LfXpizZuAeM4YgVo5Q5hQiQetSuUqj60r66+4Qw/lIxKseHztu/3GCcl957Q
	 FPPfthpIqz/FOWMQ93z0qSu8ojoirmKhMzUd6vJop/7/jjM+bzK1GqHV76sib8c7XXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y9vAwKxY;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C038C606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C038C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y9vAwKxY
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385c497bf94so4623199eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:49:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797126565; x=1797731365; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fUSspal1pk2+7C/brMWJQ3JrVdy1EcuSXctqPSejDLk=;
        b=Y9vAwKxYz6zEelyx9MF5MlZWjbmf37mOutSvk3SZVEFdRGmacQcFx9zy8yOS+CxRTd
         N3XYL+Pg7I3yd9uV+mvpwmYakQnz6pJY9pGX0fcJnQcyFBa6KFaqHb6Pxqs5JtrZMa4k
         cMizyJ4IHC5mUWoyHp1GWCwokV23BJ4kU0DfUXxdgVU0RQgXI8Bkh/qx/MWhdd4L0k+D
         /QsxIfrcPRVqHrvA5HHa56N9Go7Otr7LLz9opCOR+klZL21dVaIUc4DGFlpkJPrVhMk2
         ikn36RxufEBKjk4Pf0nZyK8F7aPjsBs7A84cY1Jp/Zy4hT+VPu3uuGxJF3Hz5a7gIMVj
         lQYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126565; x=1797731365;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fUSspal1pk2+7C/brMWJQ3JrVdy1EcuSXctqPSejDLk=;
        b=q+/7JSaM6Q4uPvq14itJyXAUg0k3UONcuouU6RfXKtAU+2XkgDtgiEd8RwdZ0WakU5
         1RAFlULCqIX/zMIS4rkd4XO+qQsqub14CCyQAB4Fq8T32CzR37h51pS93L/akZJoK2+x
         dNASQsrZhWnHtnHF1YBMWRcASyzDj6+wRg48VEFNhonlJOktecw7uuI0Ev5BKuVfFb+j
         qLNdBz0Te8BaZmKfv/UoBtKRePqDCEyWtFzn/NYv+iNacO7fDWS6c2LfA/MST9Bd8Ntn
         ChR5bgVJQnap2MNKwWXjEBEyb0KWVRtPGpuJScDQIucrMVbB+svXnL+Akqb3GiepQYKH
         CnbA==
X-Forwarded-Encrypted: i=1; AL+hErG7aIHIkVxtO2JcM6oWBhSeLagdWwFHnLrFj5c4nBEL2nXiXDGvZ5Fog38fcESfby/yY4XWyyPH5KPJQYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYsbmfUZ7VkRlJaTQq3hNjJHhRyXQbX35SJRSlrasTgdQyVscN
	yySCzjqtmMR7uvhPQytVJDVJSVSDQr6AXMBC0evdFC47jFVjwLR8d3XD
X-Gm-Gg: AZFdTZdagJZr5BY/zXOrcbXnssdPu9qavDYdmLqw7rJk3pvI9WL/Cn0N05HchO312Zx
	MpnK6qIZnHlyWWw7DKAFoxL2rKwUyahwHyljPjCP7DKrX/sqBacobl4rbCoa9VOpUX1bmXlGsP9
	6vFdo5Pv7KCGsYI4pzaVc2+IC5I5eb+PqmyFRrXq33gysBpGzPkTZMVc4V1XlBpjPxirUcP9fGq
	jqWzWWrlm7jhvCv/UaRkfEc/wEj8eCpkflnEGOMgDI7Q+Vs3MnhZP9Zzgt4u65WFXM9neALYe96
	4GqG/PsyuSZxsEI89Ov9iW6YtPOE74pcpc1bQjDjtqlJYkFkw61qTNY926lPs+MQh/Lox5BdGDC
	kPQgaJ5gWZ8Vlwm3z1bKde3xnJO7dnoV95Rh+SnK63vbivvY/1YTBGnXMRX/g8ptihAho9lP0BG
	PA6AMQUoJIAdWlAN3PbBdEaTgPS0XnUT3G6amyH6KKMM2BBvp7aO9cycEdsjr3AKyu958tpU+Lt
	dYy/D9sZDX7RAm35ZFZQ49hbG82SfQjVLFBBlxSavbldSJuo5PiI/cMxOx4x9LTs5lzIDVeLgVk
	7f9SdPBWmkdLOM2hXj+z5s5P5UowcDsbn+GZV9bpzJt5i8FTcn/42U2xHNzEP8HJ057tghqmujZ
	ikA==
X-Received: by 2002:a05:7300:6c9e:b0:387:51d9:4b39 with SMTP id 5a478bee46e88-389f61e2473mr4069109eec.3.1797126564855;
        Sat, 12 Dec 2026 17:49:24 -0800 (PST)
Received: from DELL.taile6251f.ts.net ([61.39.199.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d1csm13270784eec.1.2026.12.12.17.49.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:49:24 -0800 (PST)
From: Beomseok Kim <dilddream31@gmail.com>
To: mic@digikod.net,
	edumazet@kernel.org
Cc: Beomseok Kim <dilddream31@gmail.com>,
	Matthieu Buffet <matthieu@buffet.re>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v1 2/2] selftests/landlock: Add UDP autobind race regression test
Date: Sun, 13 Dec 2026 10:48:10 +0900
Message-ID: <20261213014811.637568-3-dilddream31@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213014811.637568-1-dilddream31@gmail.com>
References: <20261213014811.637568-1-dilddream31@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a regression test for the UDP autobind check/use race: a task denied
LANDLOCK_ACCESS_NET_BIND_UDP on port 0 must not obtain an ephemeral local
port by racing a send against connect(AF_UNSPEC) on a shared socket.

The old autobind check read inet_num in the socket_sendmsg and
socket_connect hooks and skipped the bind(0) check when it was already
set.  A concurrent connect(AF_UNSPEC) clears an unpinned port between
that check and inet_autobind(), so the send then autobinds a fresh port
with no further check.  A local port that is neither 0 nor the initial
one can only come from such an unchecked autobind, which the test flags
as a bypass.

The race is one-shot per socket: once the port is cleared under the
sandbox it cannot be autobound again (autobind is denied and an explicit
bind pins the port).  Each round therefore autobinds a small batch of
sockets before enforcing, then races each one once, pinning the sender
and the disconnector to different CPUs and sweeping a short delay before
the disconnect, across rounds, so it lands in the check/autobind window.
Detection is probabilistic; the test skips when only one CPU is online.

The batch is deliberately small so a round fits a default RLIMIT_NOFILE
and the whole test stays short.  Detection improves with more pre-bound
sockets per round (a larger UDP_AUTOBIND_RACE_SOCKETS, which then needs a
higher RLIMIT_NOFILE) and with more rounds, at the cost of runtime; the
values here favour a portable, time-bounded test over the last few
percent of per-run reliability.

Without the socket_autobind hook the race acquires a forbidden port and
the test fails; with the hook the autobind is always denied and the test
passes.

Signed-off-by: Beomseok Kim <dilddream31@gmail.com>
---
Cc: Matthieu Buffet <matthieu@buffet.re>
Cc: Günther Noack <gnoack@google.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: James Morris <jmorris@namei.org>
Cc: Serge E. Hallyn <serge@hallyn.com>
Cc: David S. Miller <davem@davemloft.net>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org
 tools/testing/selftests/landlock/net_test.c | 195 ++++++++++++++++++++
 1 file changed, 195 insertions(+)

diff --git a/tools/testing/selftests/landlock/net_test.c b/tools/testing/selftests/landlock/net_test.c
index 50b6373..515c150 100644
--- a/tools/testing/selftests/landlock/net_test.c
+++ b/tools/testing/selftests/landlock/net_test.c
@@ -12,6 +12,7 @@
 #include <fcntl.h>
 #include <linux/in.h>
 #include <linux/landlock.h>
+#include <pthread.h>
 #include <sched.h>
 #include <stdint.h>
 #include <string.h>
@@ -3894,4 +3895,198 @@ TEST_F(trace_net_check_rule, check_rule_net_fields)
 	free(buf);
 }
 
+/*
+ * Small batch so the test fits a default RLIMIT_NOFILE; many rounds and a
+ * delay swept across them make up for it.
+ */
+#define UDP_AUTOBIND_RACE_ROUNDS 500
+#define UDP_AUTOBIND_RACE_SOCKETS 400
+#define UDP_AUTOBIND_RACE_DELAY 3000
+
+struct udp_autobind_race_ctx {
+	int *fds;
+	uint16_t *inits;
+	int n;
+	int round;
+	const struct sockaddr *dst;
+	socklen_t dstlen;
+	const struct protocol_variant *prot;
+	pthread_barrier_t go;
+	volatile int idx;
+	/* An autobound port the policy should have forbidden: a bypass. */
+	volatile uint16_t bypass_port;
+};
+
+static void udp_autobind_race_pin(int cpu)
+{
+	cpu_set_t set;
+
+	CPU_ZERO(&set);
+	CPU_SET(cpu, &set);
+	sched_setaffinity(0, sizeof(set), &set);
+}
+
+static void *udp_autobind_race_sender(void *arg)
+{
+	struct udp_autobind_race_ctx *const ctx = arg;
+	const char buf = 'x';
+	int i;
+
+	udp_autobind_race_pin(0);
+	for (i = 0; i < ctx->n; i++) {
+		uint16_t port;
+
+		ctx->idx = i;
+		pthread_barrier_wait(&ctx->go);
+		sendto(ctx->fds[i], &buf, sizeof(buf), MSG_NOSIGNAL, ctx->dst,
+		       ctx->dstlen);
+		/* Read the port before the disconnector can clear it. */
+		port = get_binded_port(ctx->fds[i], ctx->prot);
+		if (port != 0 && port != ctx->inits[i])
+			ctx->bypass_port = port;
+		pthread_barrier_wait(&ctx->go);
+	}
+	return NULL;
+}
+
+/* connect(AF_UNSPEC) is always allowed and clears the unpinned local port. */
+static void *udp_autobind_race_disconnector(void *arg)
+{
+	struct udp_autobind_race_ctx *const ctx = arg;
+	struct sockaddr unspec = {
+		.sa_family = AF_UNSPEC,
+	};
+	int i;
+
+	udp_autobind_race_pin(1);
+	for (i = 0; i < ctx->n; i++) {
+		volatile unsigned long spin;
+		/*
+		 * Sweep the delay across rounds and sockets so the disconnect
+		 * lands at many points inside the sender's syscall; some fall
+		 * in the gap between the autobind check and inet_autobind().
+		 */
+		unsigned long delay =
+			((unsigned long)ctx->round * UDP_AUTOBIND_RACE_SOCKETS +
+			 i) % UDP_AUTOBIND_RACE_DELAY;
+
+		pthread_barrier_wait(&ctx->go);
+		for (spin = 0; spin < delay; spin++)
+			continue;
+		connect(ctx->fds[ctx->idx], &unspec, sizeof(unspec));
+		pthread_barrier_wait(&ctx->go);
+	}
+	return NULL;
+}
+
+/*
+ * A task denied LANDLOCK_ACCESS_NET_BIND_UDP on port 0 must not acquire an
+ * ephemeral port by racing a send against connect(AF_UNSPEC) on a shared
+ * socket.  The race is one-shot per socket, so each round pre-binds a small
+ * batch of sockets before enforcing and races each once, sweeping the
+ * disconnect delay across rounds.  Fails without the socket_autobind hook,
+ * passes with it.
+ */
+TEST_F(protocol, udp_autobind_race)
+{
+	const struct landlock_ruleset_attr ruleset_attr = {
+		.handled_access_net = LANDLOCK_ACCESS_NET_BIND_UDP |
+				      LANDLOCK_ACCESS_NET_CONNECT_SEND_UDP,
+	};
+	const struct landlock_net_port_attr send_p0 = {
+		.allowed_access = LANDLOCK_ACCESS_NET_CONNECT_SEND_UDP,
+		.port = self->srv0.port,
+	};
+	int fds[UDP_AUTOBIND_RACE_SOCKETS];
+	uint16_t inits[UDP_AUTOBIND_RACE_SOCKETS];
+	struct sockaddr_storage dst;
+	int srv0_fd, child, status = 0, round;
+	long ncpu;
+
+	if (variant->sandbox != UDP_SANDBOX)
+		return;
+	if (variant->prot.type != SOCK_DGRAM)
+		return;
+	if (variant->prot.domain != AF_INET && variant->prot.domain != AF_INET6)
+		return;
+
+	/* The race needs the two threads to run on different CPUs. */
+	ncpu = sysconf(_SC_NPROCESSORS_ONLN);
+	if (ncpu < 2)
+		SKIP(return, "the autobind race needs more than one online CPU");
+
+	ASSERT_LE(0, srv0_fd = socket_variant(&self->srv0));
+	ASSERT_EQ(0, bind_variant(srv0_fd, &self->srv0));
+
+	memcpy(&dst, &self->srv0.ipv4_addr, get_addrlen(&self->srv0, false));
+
+	for (round = 0; round < UDP_AUTOBIND_RACE_ROUNDS; round++) {
+		child = fork();
+		ASSERT_LE(0, child);
+		if (child == 0) {
+			struct udp_autobind_race_ctx ctx = {
+				.fds = fds,
+				.inits = inits,
+				.round = round,
+				.dst = (const struct sockaddr *)&dst,
+				.dstlen = get_addrlen(&self->srv0, false),
+				.prot = &variant->prot,
+			};
+			pthread_t sender, disconnector;
+			int ruleset_fd, fd, i;
+
+			/* Reserves the ruleset fd before the socket batch. */
+			ruleset_fd = landlock_create_ruleset(&ruleset_attr,
+							     sizeof(ruleset_attr),
+							     0);
+			ASSERT_LE(0, ruleset_fd);
+			ASSERT_EQ(0, landlock_add_rule(ruleset_fd,
+						       LANDLOCK_RULE_NET_PORT,
+						       &send_p0, 0));
+
+			/* Autobinds a batch of sockets before enforcing. */
+			for (i = 0; i < UDP_AUTOBIND_RACE_SOCKETS; i++) {
+				fd = socket_variant(&self->srv0);
+				if (fd < 0)
+					break;
+				if (connect_variant(fd, &self->srv0)) {
+					close(fd);
+					break;
+				}
+				inits[ctx.n] = get_binded_port(fd,
+							       &variant->prot);
+				if (inits[ctx.n] == 0) {
+					close(fd);
+					break;
+				}
+				fds[ctx.n++] = fd;
+			}
+			ASSERT_LT(0, ctx.n);
+
+			enforce_ruleset(_metadata, ruleset_fd);
+			EXPECT_EQ(0, close(ruleset_fd));
+
+			pthread_barrier_init(&ctx.go, NULL, 2);
+			ASSERT_EQ(0, pthread_create(&sender, NULL,
+						    udp_autobind_race_sender,
+						    &ctx));
+			ASSERT_EQ(0, pthread_create(&disconnector, NULL,
+						    udp_autobind_race_disconnector,
+						    &ctx));
+			EXPECT_EQ(0, pthread_join(sender, NULL));
+			EXPECT_EQ(0, pthread_join(disconnector, NULL));
+
+			EXPECT_EQ(0, ctx.bypass_port);
+			_exit(_metadata->exit_code);
+		}
+		ASSERT_EQ(child, waitpid(child, &status, 0));
+		ASSERT_EQ(1, WIFEXITED(status));
+		if (WEXITSTATUS(status) != EXIT_SUCCESS)
+			break;
+	}
+	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
+
+	EXPECT_EQ(0, close(srv0_fd));
+}
+
 TEST_HARNESS_MAIN
-- 
2.56.1

