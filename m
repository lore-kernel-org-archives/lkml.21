Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798180893;
	b=2A95//ftkJiAhT5Qyy8ZyGJQpGhiy067YHpppbJ7+5ulcdQ/1Yh4+0QK/qVXlBbKaZRv
	 7zoyqsuSOF8iQzplAHhQnhsvcCi+hkCsug2Jql7thSY18dkJSvZoH5I1oqLUvPm0dv39B
	 vODdDhsdHB0RdYlmzAgkpibgDRCnetBMsxJbaPKpNtHaLn8boRzdTNm8czRoum+cs3gkG
	 AMnnA8O6tnqwMG2mr1zDQTsOCoWcYu72yKGBs43JZeGVWXN2E4hXqlMot5VZKsoJtVVc5
	 shUJMMnQ9uy9pZ5k5zrCv6G7CL/NiwujsSayI/uSayuMGyyw8FoCik1wEWZzH4Ee/1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798180893;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AfvB1mG3YUMkW7OjLC+9/YboUg7tZbCeZYVYMpdlnVw=;
	b=nWcGtRnxPQla0UiEd3RnrQ97CtIjqMnX1rC/GYtKivBHssxeOxQlomna3Lk8yM0k+yvz
	 OfWOptWoq4ss1js7cCwj317Wq9R88bO4nt/UnY26OeHhRA8WhXTvEUmzE6AYpLB4oQV0A
	 sGDHhRYXwd+1j64VBtqhLiP3oZT+k3yFVpD10jdOXEFuTZBAgEWtbkhKmvrIueTyHdpb8
	 jbA6zigYAw46zweBkWmKAFeMmlyq+sbG6it325fc+ADZ4nOXHektINyuGEMfxy17fMGT+
	 p5a2VSgoDbla+v6TqlVIEizeuWUC6iAouuEBaiROTIFUwkSgiyG9VxE6I2/q9BAnFEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbGLLsXx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B20606A33C
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 06:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbGLLsXx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798180893;
	b=gmWY8MAv/atm5lLKq/xj6V8iaYkatP3YXxsKXSFhS5SvZISssSOQAXcSV0AAQtGppB11
	 8TAxNy8/p3Cmj65mGauoLwAEaNK5Xrw/Q3aedaXML92oWL6wPNWz+Ym5XN/PDByUo68JZ
	 iFbAbI2boa5V5/k95dx6l60l0I0tUy5O5XWClz0cAI7jPVqPzCxsCFKpNUjGHn4I4hvpa
	 UiUdDLduUq1ndxedvwuDQ+ll1+ZRGQqAktou/vk5THNmMv3hWylM8nvxUBF7zQsUJ3Q37
	 3TmMct0ibhFh6S/ZfpZDP2/EQBbklZ8lLLisA8K+awAybCW5NCaWdLODn0l7+x0oqDw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798180893;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AfvB1mG3YUMkW7OjLC+9/YboUg7tZbCeZYVYMpdlnVw=;
	b=GPjbyQzmJD7OXW7go1Nd2ny9SmXumb7fmB+CRk1j3Njd1i6nynRg5RsuDj05AhuKO9qD
	 1Un6zzDF9hNyFT6oagbajfgdff+BuMGUNJt9MxJSPHGuEZFu2CoOwI5oMS/LPUykPSaNp
	 8Yb4UC4V1las3rZFE1llW9nMIjFyG7SXTOgqL9c3wFLiiqkpNzUHw/QqK1Brg+J5dzK9A
	 7wIZiJzoJNLgziunfYjFADIiwNwi1B83JRHeznmPY/jt+9LuFt/YjN27y7RGNtOhZr0EL
	 5cFGBP5vfCg0fAk1cq/Ia41dvjKgr2nTqDBb5WV7ETHqbw70LihNRGO4wC8pds9SXzA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F303D1F000DA;
	Fri, 25 Dec 2026 06:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798180893;
	bh=AfvB1mG3YUMkW7OjLC+9/YboUg7tZbCeZYVYMpdlnVw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NbGLLsXxceYxaAe3ewESP5MxmAXwFzh25Ily/MxtBSym9/zkfEvhOB+YSoRkkpPT1
	 QOAAt27/3jss8sMjaF7J5bGoollOD6ac/9nh1HamkCq+zcB3nygTKno4gRipGOKYU3
	 yg0qKWccGciIKhb8+T+pJZxMfiDAnLvu+/IlQkxD/osDbMf1sZnD4jriejmKZeLC72
	 y3aSbv9raODivu2C+dCcVfx87VzcFu83GyeTOi3Cx+MOK+WvzrIKVr+13Ezledf/J/
	 2YefLgfTuHQaBr5YpLOWcNOT8hNzvQ0onpS3rnw9XUqWtDtJrpzXX/8iIhPF75eBfx
	 2DHoN4XMnVtHA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 828AC57881;
	Fri, 25 Dec 2026 06:41:32 +0000 (UTC)
From: moongomon via B4 Relay <devnull+moongomon.proton.me@kernel.org>
Date: Thu, 24 Dec 2026 22:41:33 -0800
Subject: [PATCH RFC 5/5] tools/accounting/delaytop: reuse the sender PID
 for netlink requests
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-delaytop-full-scan-v1-5-382b64f85d05@proton.me>
References: <20261224-delaytop-full-scan-v1-0-382b64f85d05@proton.me>
In-Reply-To: <20261224-delaytop-full-scan-v1-0-382b64f85d05@proton.me>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Wang Yaxin <wang.yaxin@zte.com.cn>, Fan Yu <fan.yu9@zte.com.cn>
Cc: linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798180889; l=3752;
 i=moongomon@proton.me; s=moongomon; h=from:subject:message-id;
 bh=DFT+1kQSSqD1dlYLKd2NX1K12HtocGAVjP/3tCsCrCo=;
 b=JQDb/FEFIM82oG/dYewk9USKSy2w/f/K+jE9QBSKSpA3XS/qZlGcpR6NmigyLI/6linqSjaNj
 9J7GBvO74t+CuSjN+Ee8/zqIhEno7iXoYrq2532ysK+ZEMpdLXv21Wb
X-Developer-Key: i=moongomon@proton.me; a=ed25519;
 pk=i7+pRzIcoe7nyAa7gS+ISDSXTIMydkvbEziZ7A9ZhlY=
X-Endpoint-Received: by B4 Relay for moongomon@proton.me/moongomon with
 auth_id=1976
X-Original-From: moongomon <moongomon@proton.me>
Reply-To: moongomon@proton.me
Content-Transfer-Encoding: 7bit

From: moongomon <moongomon@proton.me>

All three send_cmd() callers pass getpid() as the sender PID.
In a system-wide scan that can add a system call for each task,
including tasks whose names we no longer need.

Save the PID once during socket setup and use it in send_cmd().
The reader does not fork. Keep the existing nlmsg_pid value for
family lookup, task and cgroup requests.

In a glibc 2.39 trace with one cgroup and one PID, the number of
getpid() calls went from three to one. The same reader still sent
three requests. A Linux 7.0 guest test also checked the sender
field on every request during full scans.

OpenAI Codex profiled the request path, wrote and reviewed this
change, ran the tests and drafted this message.

Signed-off-by: moongomon <moongomon@proton.me>
---
 tools/accounting/delaytop.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/tools/accounting/delaytop.c b/tools/accounting/delaytop.c
index 58cc4dc7..9c437975 100644
--- a/tools/accounting/delaytop.c
+++ b/tools/accounting/delaytop.c
@@ -210,6 +210,7 @@ static int sort_selected;
 /* Netlink socket variables */
 static int nl_sd = -1;
 static int family_id;
+static pid_t self_pid;
 
 /* Set terminal to non-canonical mode for q-to-quit */
 static struct termios orig_termios;
@@ -473,9 +474,8 @@ static int create_nl_socket(void)
 }
 
 /* Send a command via netlink */
-static int send_cmd(int sd, __u16 nlmsg_type, __u32 nlmsg_pid,
-			 __u8 genl_cmd, __u16 nla_type,
-			 void *nla_data, int nla_len)
+static int send_cmd(int sd, __u16 nlmsg_type, __u8 genl_cmd,
+		    __u16 nla_type, void *nla_data, int nla_len)
 {
 	struct sockaddr_nl nladdr;
 	struct nlattr *na;
@@ -492,7 +492,7 @@ static int send_cmd(int sd, __u16 nlmsg_type, __u32 nlmsg_pid,
 	msg.n.nlmsg_type = nlmsg_type;
 	msg.n.nlmsg_flags = NLM_F_REQUEST;
 	msg.n.nlmsg_seq = 0;
-	msg.n.nlmsg_pid = nlmsg_pid;
+	msg.n.nlmsg_pid = self_pid;
 	msg.g.cmd = genl_cmd;
 	msg.g.version = 0x1;
 	na = (struct nlattr *) GENLMSG_DATA(&msg);
@@ -532,9 +532,9 @@ static int get_family_id(int sd)
 
 	strncpy(name, TASKSTATS_GENL_NAME, sizeof(name) - 1);
 	name[sizeof(name) - 1] = '\0';
-	rc = send_cmd(sd, GENL_ID_CTRL, getpid(), CTRL_CMD_GETFAMILY,
-			CTRL_ATTR_FAMILY_NAME, (void *)name,
-			strlen(TASKSTATS_GENL_NAME)+1);
+	rc = send_cmd(sd, GENL_ID_CTRL, CTRL_CMD_GETFAMILY,
+		      CTRL_ATTR_FAMILY_NAME, (void *)name,
+		      strlen(TASKSTATS_GENL_NAME) + 1);
 	if (rc < 0) {
 		fprintf(stderr, "Failed to send cmd for family id\n");
 		return 0;
@@ -738,8 +738,8 @@ static bool fetch_and_fill_task_info(int pid)
 	int rc;
 
 	/* Send request for task stats */
-	if (send_cmd(nl_sd, family_id, getpid(), TASKSTATS_CMD_GET,
-				 TASKSTATS_CMD_ATTR_PID, &pid, sizeof(pid)) < 0) {
+	if (send_cmd(nl_sd, family_id, TASKSTATS_CMD_GET,
+		     TASKSTATS_CMD_ATTR_PID, &pid, sizeof(pid)) < 0) {
 		fprintf(stderr, "Failed to send request for task stats\n");
 		return false;
 	}
@@ -1064,8 +1064,8 @@ static void get_container_stats(void)
 	}
 
 	/* Send request for container stats */
-	if (send_cmd(nl_sd, family_id, getpid(), CGROUPSTATS_CMD_GET,
-				CGROUPSTATS_CMD_ATTR_FD, &cfd, sizeof(__u32)) < 0) {
+	if (send_cmd(nl_sd, family_id, CGROUPSTATS_CMD_GET,
+		     CGROUPSTATS_CMD_ATTR_FD, &cfd, sizeof(__u32)) < 0) {
 		fprintf(stderr, "Failed to send request for container stats\n");
 		close(cfd);
 		return;
@@ -1343,6 +1343,7 @@ int main(int argc, char **argv)
 	remaining = cfg.output_one_time ? 1 : cfg.iterations;
 
 	/* Setup netlink socket */
+	self_pid = getpid();
 	nl_sd = create_nl_socket();
 	if (nl_sd < 0) {
 		fprintf(stderr, "Error creating netlink socket\n");

-- 
2.43.0


