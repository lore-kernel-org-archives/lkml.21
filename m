Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798180893;
	b=NXGKGaXgQUb00KqHBYpOQHTlItrw2YxHI5um4cRib8SJFbemkz76C/Q3ho2jh4ibuV0X
	 WBquRPiVtLFwknKXvl6KtZSDaK4gNHcTx9ZgKPFBNvE2BWrAzxrWuoLYZjV7DBOdAT7av
	 6qUjhGLrP4yBI4bNQXtnGcz5WpDA7GP0VAoGMnjTGUyArYCa99UPGtr0iOE8sPkovDF8s
	 dPBF7fvlq7coEBVVJ1qqNkxBmAIFqpsY0dIK2TEqgX00v7BhIvzS/jFFs08HDf6aDaBAc
	 LPPjTG+e4qAyCHUhr8YLYb5xBYAxwanWGPkiAh31HX62/gwJ6Qm1Kgm8sHOUm8zL3Hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798180893;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0zFxg2sGkfxnhjF50KwnXU18v3HVV1heSseTuX2cfTE=;
	b=UmMxW+6I6YAfPnVHjUDCX86F3j1VsUcdRiaCmxo27m94L+fX1Z4d0qeYgftjwGEcnn7L
	 ZI1DxmDR17aFKM79vqQ1TRKjbrVAroE1ON6GZyAzZzkRRB0epFdVxx+enimpxRjZRVspO
	 qn/VtrZgiM2EjqlzAH5cYzyUQiN5NY9WEP5BPSZgCFgQ7Qlhe+3EofKtKllKDKVCNtcDV
	 zqxdsnL8HP/fIwQ8BfQ+UmOYgGoBZEgMmcuwYT+TQnwDArD4mg5/cj/uMnUsjgILxDQ//
	 V/jvOk7bwtxna0GcTzbR3+7kfRZQGFhlvBoLaFC7WVU8uzcLkoLlJ9J/tR6BxIx6myg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fy1SFRuP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20831606A324
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 06:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fy1SFRuP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798180892;
	b=ioVqndb0WjqURkwFxkgv2lddNZe8/fmdocCCE88CwHomu/rsCn1FTmcH0hxiBcKcQUPj
	 AFCvYeBzHX5FIKVoBd4O1x3qojODQiVJyg+J5P71VR2tTLO0Yeb0lUBbVIT9TvK3pF2Br
	 7O4zgLQVZEILc9kVtXpsDgrfKTlyfRN06Jh6dlvbqhxApqMzoyegEKjDqUgBJtv5mJs2B
	 t75ba/ZqG0Ig353sL+sG1CXV5e+gdPweZg1gjHafCUZ1VQV/MknAXyFxFEtu4hhqUy4lL
	 f60CnG/5uyrc8CScThP8PgDVfHAcPGh/p7Ct8IgVIuAdei1dCmF0+g4lJFOoXrBgPJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798180892;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0zFxg2sGkfxnhjF50KwnXU18v3HVV1heSseTuX2cfTE=;
	b=rMi6XR0m0DFYsWpTaPliF/R7xKnQshFlKXt3pcstrsTrNNN2NnZLW6oE37FLY9uapiJK
	 Ri7XlsKXHOQdaZG+BruzLTbjGr7QN0ain4OJQxXJtW3ts6rABSFvtydKSNHEwqBBo0X/0
	 Pg7CQm5tjmsNCNB++4MiENZqCQGzooIh5tnoozuQd9l6tQTmtpd4XBMpbmaAWkqjRgVg2
	 74JYJ+dJ+0qxOmEFalBFEzNAsLVvDJS3v7KFkX5X2lZL1mzOvyjUXYPhxQiiLtrKSoQIx
	 sUWsNRXIateNjlBTKNtnb5VYucrR1M3JXUFoOwy7EmFMkmvElqvENoWpjPMF5zGby1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E905B1F000DB;
	Fri, 25 Dec 2026 06:41:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798180892;
	bh=0zFxg2sGkfxnhjF50KwnXU18v3HVV1heSseTuX2cfTE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fy1SFRuPL2/By66m8OxTF1n72pbiGFaNb4FkZdDTfX6WSWx78O29gKP0i0s9Lj9fl
	 C/qRzFU92gEQXScdt5vzzwb2apVM1ZgHkV4PYBPkmwNp4CjdxD2FglOLrE5SLyoTFZ
	 G8zI5l3136/XC57px5kkNB+7IeHTVqDZM2mNFSqmnM/jsZwEoKH6geYpvg24lHN4TN
	 46wdjUsj2tYRAHFHXOATDCSJ4PN4kIBF0leKnd7bIq/sxW/tyLI+UA2s6D/G5HS85G
	 uj62ONu9WdadiFS8uarmxcj+P/9Aq0mlCltbgMyqVuH25zKuCthNQh49fMW9AFcHM5
	 xekRpxlA+3/6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 735D55786E;
	Fri, 25 Dec 2026 06:41:31 +0000 (UTC)
From: moongomon via B4 Relay <devnull+moongomon.proton.me@kernel.org>
Date: Thu, 24 Dec 2026 22:41:29 -0800
Subject: [PATCH RFC 1/5] tools/accounting/delaytop: rank tasks beyond the
 first 1000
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
Message-Id: <20261224-delaytop-full-scan-v1-1-382b64f85d05@proton.me>
References: <20261224-delaytop-full-scan-v1-0-382b64f85d05@proton.me>
In-Reply-To: <20261224-delaytop-full-scan-v1-0-382b64f85d05@proton.me>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Wang Yaxin <wang.yaxin@zte.com.cn>, Fan Yu <fan.yu9@zte.com.cn>
Cc: linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798180889; l=4823;
 i=moongomon@proton.me; s=moongomon; h=from:subject:message-id;
 bh=VDgT3sbQ5grZhAAUhofcf5lCCx5+WKr824i6qV+H6+U=;
 b=nEwguDHM/l6rAKQWEIPUYuEN9dHGiiEHIt0k8IHo9OKAR+WtU6Vw5Ox/Jes1mENSWLDGBW/uF
 R0krSKelkq0Ce4b1kf0lFj8VL0qz2xl0XJh8SulciI0RBsir5mJUFE2
X-Developer-Key: i=moongomon@proton.me; a=ed25519;
 pk=i7+pRzIcoe7nyAa7gS+ISDSXTIMydkvbEziZ7A9ZhlY=
X-Endpoint-Received: by B4 Relay for moongomon@proton.me/moongomon with
 auth_id=1976
X-Original-From: moongomon <moongomon@proton.me>
Reply-To: moongomon@proton.me
Content-Transfer-Encoding: 7bit

From: moongomon <moongomon@proton.me>

delaytop stops reading /proc once it collects 1000 tasks. This can
hide the task with the highest delay even when only one row was
requested.

In a single-vCPU Linux 6.17 guest with delay accounting enabled,
a task started after 2600 sleepers was kept runnable but off the
CPU for 350 ms. Querying it with delaytop -t cpu -p PID -o showed
a peak of 355.07 ms. Yet delaytop -t cpu -P 20 -o omitted that PID
and listed a peak of just 3.92 ms in the last row.

Keep the 1000-row display cap and scan /proc to the end. Allocate
space for twice the requested number of rows (N) once at startup.
When the buffer fills and another candidate arrives, sort it and
keep the top N. Each discarded task already has N tasks ranked at
least as high under the same comparator. Reuse the final sort for
the remaining entries. A single-PID query needs just one entry.

With the default N of 20 the array takes 14400 bytes on x86-64.
At N=1000 it takes 720000 bytes. Large systems also incur more
taskstats requests, which can delay refreshes and interactive input.

The missing task ranked first with -P 1, 20 and 1000 on both Linux
6.17 and 7.0 guests. Synthetic tests matched a full sort for every
supported display limit, including ties and failed queries.

OpenAI Codex helped identify and reproduce the issue, compare
algorithms, write and review the fix, run the tests and prepare
this message.

Fixes: 01bda05819b8 ("tools/accounting/delaytop: add delaytop to record top-n task delay")
Signed-off-by: moongomon <moongomon@proton.me>
---
 tools/accounting/delaytop.c | 33 ++++++++++++++++++++++++++-------
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/tools/accounting/delaytop.c b/tools/accounting/delaytop.c
index c3ef1e30..883cf8a9 100644
--- a/tools/accounting/delaytop.c
+++ b/tools/accounting/delaytop.c
@@ -59,7 +59,7 @@
 
 #define TASK_COMM_LEN	16
 #define MAX_MSG_SIZE	1024
-#define MAX_TASKS		1000
+#define MAX_DISPLAY_TASKS	1000
 #define MAX_BUF_LEN		256
 #define SET_TASK_STAT(task_count, field) tasks[task_count].field = stats.field
 #define BOOL_FPRINT(stream, fmt, ...) \
@@ -188,7 +188,8 @@ struct config {
 /* Global variables */
 static struct config cfg;
 static struct psi_stats psi;
-static struct task_info tasks[MAX_TASKS];
+static struct task_info *tasks;
+static int task_capacity;
 static int task_count;
 static int running = 1;
 static struct container_stats container_stats;
@@ -371,10 +372,10 @@ static void parse_args(int argc, char **argv)
 				fprintf(stderr, "Error: processes must be >= 1.\n");
 				exit(1);
 			}
-			if (cfg.max_processes > MAX_TASKS) {
+			if (cfg.max_processes > MAX_DISPLAY_TASKS) {
 				fprintf(stderr, "Warning: processes capped to %d.\n",
-					MAX_TASKS);
-				cfg.max_processes = MAX_TASKS;
+					MAX_DISPLAY_TASKS);
+				cfg.max_processes = MAX_DISPLAY_TASKS;
 			}
 			break;
 		case 'C':
@@ -752,7 +753,7 @@ static void fetch_and_fill_task_info(int pid, const char *comm)
 					if (payload_len > sizeof(stats))
 						payload_len = sizeof(stats);
 					memcpy(&stats, NLA_DATA(nested), payload_len);
-					if (task_count < MAX_TASKS) {
+					if (task_count < task_capacity) {
 						tasks[task_count].pid = pid;
 						tasks[task_count].tgid = pid;
 						strncpy(tasks[task_count].command, comm,
@@ -806,6 +807,8 @@ static void fetch_and_fill_task_info(int pid, const char *comm)
 	return;
 }
 
+static void sort_tasks(void);
+
 static void get_task_delays(void)
 {
 	char comm[TASK_COMM_LEN];
@@ -826,7 +829,7 @@ static void get_task_delays(void)
 		return;
 	}
 
-	while ((entry = readdir(dir)) != NULL && task_count < MAX_TASKS) {
+	while ((entry = readdir(dir)) != NULL) {
 		if (!isdigit(entry->d_name[0]))
 			continue;
 		pid = atoi(entry->d_name);
@@ -834,6 +837,12 @@ static void get_task_delays(void)
 			continue;
 		if (read_comm(pid, comm, sizeof(comm)) != 0)
 			continue;
+
+		/* Keep the best N tasks seen so far and reuse the rest. */
+		if (task_count == task_capacity) {
+			sort_tasks();
+			task_count = cfg.max_processes;
+		}
 		fetch_and_fill_task_info(pid, comm);
 	}
 	closedir(dir);
@@ -1300,6 +1309,15 @@ int main(int argc, char **argv)
 		exit(1);
 	}
 
+	/* Allow another batch of N tasks after keeping the best N. */
+	task_capacity = cfg.monitor_pid ? 1 : 2 * cfg.max_processes;
+	tasks = calloc(task_capacity, sizeof(*tasks));
+	if (!tasks) {
+		perror("Failed to allocate task buffer");
+		close(nl_sd);
+		return 1;
+	}
+
 	/* Set terminal to non-canonical mode for interaction */
 	enable_raw_mode();
 
@@ -1351,6 +1369,7 @@ int main(int argc, char **argv)
 
 	/* Cleanup */
 	close(nl_sd);
+	free(tasks);
 	if (cfg.container_path)
 		free(cfg.container_path);
 

-- 
2.43.0


