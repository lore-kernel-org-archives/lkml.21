Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798180893;
	b=1eKtX3HnnbFTR0oOGzIQYbmrVPRgzmWD5AJuECdDwRVN7yDBlxRL8MgAFXVaK0wf5zbA
	 aTHZwKZ6TAu7/dr89qzlTTDDFoRrjvPWkvAHHicehH8CTCTumG38uH5f7XRjfll2mIACj
	 Gcv8BXHmIPDRA2Fonv2qVYPg1hWF7JNVjFPstsdg+9iHtDsK9N8Mcsu5KCsj4KD1BsBL8
	 FT48edJZeLd3jlP8CQk6604PvezMK+V6QVzMWjmQSzZyAtm3hnx5CbesDL4OHpzAilZtM
	 /ahvFadfeDHJTovaBfzEaYdsOSs/RjJvHYIfS7Ca2ABSxGjmyv4YoM9cXAwWnyyWZIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798180893;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O8oOq9lsNaIvRBRls0HSArAzdYlL/qTeaZEM37R2hug=;
	b=X+kRShm3CY6ITiDExjOrzHpVpUlO+tN4pPMPO20y6/BASmjw8cXXpa62pNgegjBbMfB0
	 ga5Mmtm5inA8t1eSECFTXPKGQSIj7Ypl4QRAOPv9rqLPh1lXdSkv6XRT8Bg1u3G3pa6i7
	 4yMyTfouUodVFwVfDl0NbbaaGOL0ShyqJu38y4lGJcBvKjDSj1e9VUsITa+sX6RzDViE7
	 JXqLbfbdo4Tzsb/dFgds/9m8hN8VX8ZA5PsxO42EqD+p/7SRNjZkEOn4euC70NTCMRKMG
	 /Yfn1ZQhGjGebqYTtrJPOXadC9e7kNmWiCH7lMZNJYF2ndV1meL9nTvYCK+t19P8GfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7FTN0jZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8442606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 06:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7FTN0jZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798180893;
	b=ta/ybB4hzso3pdyXHMnd2ENvAG4AWZwrq3+BSwesnuPUh1zYYcAlijo86fcvLNy/zIFx
	 qtFXmjT6CuImC11O8rZWzR4fymJlBwnpm5CU4UOqF70lMho4pCyZnTOj7ghaOFW/Gl/4G
	 IjpmK67BXNnoPm8dqtAh1qSr9Cfss2jGpp6hvlo6bfH1POG2dfeJCl+OVoq9AQkZdmb0A
	 MZqJm7rnC5QzNPEfjCZvfs8h6UZLFQEboOZjTqsTIjBotyaCNL1sU/1xxNorM/94l9jbG
	 RBccuB5qO/RI4cDLdS5fPJGU9XXzdNAaX/cg2un00fYPoS6z3ldlJP2wqPMF9FTDHNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798180893;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O8oOq9lsNaIvRBRls0HSArAzdYlL/qTeaZEM37R2hug=;
	b=ndM2ZNH+PzL0hj2El09vD3kyZKXlU8komk6H/ozbtDxSUfdPtU/1raOHTS7DIAPI0e9B
	 u+QPRnY91nHsJsXwEKsI5tBjSnWKRUKEYv+AclSGNws/gwC6TU7uK3Uks8QbjqZsZFGR1
	 eBEbosrkjdbLgrPxmmoOwCF/bf6Qs4t2RyNeCJW1vNYw3NB/uhbzP012S1J53ny0t2zhS
	 fjCcxbTJKKWup4ZAV4Zxi7Hl/HKu4ni6npYT7mXtUTnr1PBpTYMsghkObjvBndYTD5F2j
	 By75VWc2rOKs6iwpEz+R76hjzQTdWtWug2o4fZwby/Tc2cZ4SxcbGGmLZi4g7wPR/Rw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AEF2E1F000D9;
	Fri, 25 Dec 2026 06:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798180893;
	bh=O8oOq9lsNaIvRBRls0HSArAzdYlL/qTeaZEM37R2hug=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E7FTN0jZJf0jYZfKms55pxVKG0izfDx+dfSRU0hh8IOzTz3V9bOckMq95zbTQP1rD
	 9TSTtnHaglE+CYiNkD7J1HvIhKigiZu7nDUbp+huNcbBn5n/oEKopbhtEgtwit3xPG
	 XxYWIOjt4DA4avt9lRbVdJaKNcXBdldMgyD9CD78oPvLHWYmPtNBxAF+N5b8g2LV8j
	 l0obuPjV48d1lVinqnKQdRPhMGWDlvL4M4jxU+xZoymRwtrcm7lRPxZ+toAFgfvNqR
	 BTojEZnByMxwxTbGYtkTAHPdjszYwOASLh72FS4cUdE6OJXPeht3krK06N7O3QDIQN
	 o+FzIhQGQIk6g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 397B45787D;
	Fri, 25 Dec 2026 06:41:32 +0000 (UTC)
From: moongomon via B4 Relay <devnull+moongomon.proton.me@kernel.org>
Date: Thu, 24 Dec 2026 22:41:32 -0800
Subject: [PATCH RFC 4/5] tools/accounting/delaytop: read comm without a
 stdio stream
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
Message-Id: <20261224-delaytop-full-scan-v1-4-382b64f85d05@proton.me>
References: <20261224-delaytop-full-scan-v1-0-382b64f85d05@proton.me>
In-Reply-To: <20261224-delaytop-full-scan-v1-0-382b64f85d05@proton.me>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Wang Yaxin <wang.yaxin@zte.com.cn>, Fan Yu <fan.yu9@zte.com.cn>
Cc: linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798180889; l=2261;
 i=moongomon@proton.me; s=moongomon; h=from:subject:message-id;
 bh=WZ2BWP7unzpcghgSXavylBPv7cyF9OVRObwDKGH1XsQ=;
 b=fq2cCaIF1HdpKAZM1IIGHdhAIX/aQbl+8satQ1X4gagXTI4nsh2Vr0jDdcLgvOTYboo9VT4ai
 j4Rd1jxLGJNAuTEuUo7ZX8L7J+Ib8TuC2/s1lJQNh6SpG1o5zdhhpCh
X-Developer-Key: i=moongomon@proton.me; a=ed25519;
 pk=i7+pRzIcoe7nyAa7gS+ISDSXTIMydkvbEziZ7A9ZhlY=
X-Endpoint-Received: by B4 Relay for moongomon@proton.me/moongomon with
 auth_id=1976
X-Original-From: moongomon <moongomon@proton.me>
Reply-To: moongomon@proton.me
Content-Transfer-Encoding: 7bit

From: moongomon <moongomon@proton.me>

When successive tasks keep improving on the cutoff, delaytop
still opens a comm file for each one. On glibc 2.39, reading
one short name with fgets() also cost a file status query for
each stream.

Use open() and read() to get at most TASK_COMM_LEN - 1 bytes.
Stop at the first newline as before, including a newline at the
start of the name. Continue after short reads and close the file
on both success and failure.

On x86-64 with glibc 2.39, 20000 reads of the same process's
comm took 112 ms of CPU time with stdio and 88 ms with read()
(medians of 11 runs per build). This isolates the name lookup
and does not measure a full refresh. Tests covered empty, long
and multiline names.

OpenAI Codex investigated the cost of reading names, drafted and
reviewed this change, tested it and prepared this message.

Signed-off-by: moongomon <moongomon@proton.me>
---
 tools/accounting/delaytop.c | 37 +++++++++++++++++++++++++------------
 1 file changed, 25 insertions(+), 12 deletions(-)

diff --git a/tools/accounting/delaytop.c b/tools/accounting/delaytop.c
index c584e70e..58cc4dc7 100644
--- a/tools/accounting/delaytop.c
+++ b/tools/accounting/delaytop.c
@@ -687,26 +687,39 @@ static int read_psi_stats(void)
 static int read_comm(int pid, char *comm_buf, size_t buf_size)
 {
 	char path[64];
+	size_t used = 0;
 	int ret = -1;
-	size_t len;
-	FILE *fp;
+	int fd;
 
 	snprintf(path, sizeof(path), "/proc/%d/comm", pid);
-	fp = fopen(path, "r");
-	if (!fp) {
+	fd = open(path, O_RDONLY);
+	if (fd < 0) {
 		fprintf(stderr, "Failed to open comm file /proc/%d/comm\n", pid);
-		return ret;
+		return -1;
 	}
 
-	if (fgets(comm_buf, buf_size, fp)) {
-		len = strlen(comm_buf);
-		if (len > 0 && comm_buf[len - 1] == '\n')
-			comm_buf[len - 1] = '\0';
+	while (used < buf_size - 1) {
+		ssize_t n = read(fd, comm_buf + used, buf_size - 1 - used);
+		char *newline;
+
+		if (n < 0)
+			goto out;
+		if (!n)
+			break;
+		newline = memchr(comm_buf + used, '\n', n);
+		if (newline) {
+			*newline = '\0';
+			ret = 0;
+			goto out;
+		}
+		used += n;
+	}
+	if (used) {
+		comm_buf[used] = '\0';
 		ret = 0;
 	}
-
-	fclose(fp);
-
+out:
+	close(fd);
 	return ret;
 }
 

-- 
2.43.0


