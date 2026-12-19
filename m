Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797662907;
	b=Uc3k5xPfVbAEI39gl9IX/llCjXg6TiSU6xmjFRcZ0vaTqUkht5MnntlsJPudGTVKPZYO
	 6TfC7RqRssI91dhtR3lzt85PeviVtV0OjYfPotnpzt5HvKu6CcV1LV47CP7OplpCBS4CV
	 mVu2XlJEQWetpjDvVTjHYuOzQa6P10wUJ83D+YRsBEecqaInRn6unbmHe7Td5MVRfUxrD
	 QOGpkN8lWGwIMOYGgesmg8KXKEm+6Qb8qgPSLtCmpbo+rie04JTXnZw6g1zjXOiYQ5y5E
	 5tBXKWnm4XYu67E5z+dKxmeIV5osjJLhsZz0VI1gM0zzBUy5f8NyjFkpXfHE+CBPT8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662907;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p3K5Bfs/nipbrssOCTSbCULfzXUAo4nHV53xKpYBbuU=;
	b=f2tf9n+phe8QKXsoBUJuNGlZI8qoPVNjknFUjFXUe6izgo/WpTB16NO8hgjZ+8tfNZka
	 wZPbZ8wLE4/Q1pxTa4gD0wShMnj+QyQ29ZBgMqPdfMHwflddLItSv+2foZsW2FX15i47q
	 v00DEV0Bi+h1FspO8Wn6/mRuUC8BG4C95uDIw4LHxPoUkooCeZkCVvHziH0IUTyXnOspC
	 C+ZKdtIwhfgRJAOk6EBMXHzz2Z2Ei6h+ihznOQuV/SK0BQpm7+tJDX9QTGYONoIJ9694H
	 sybUluQ8Xkj17+nrz8LanaXEgm13mUD9S0aI0rhOELYDyRXC0uf7hkTLO7JtIJlOatg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kIJSN32/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18C6606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIJSN32/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797662907;
	b=RHChf9F/H2/YR2mr4FKUi/VDVybgQ/vw88GRzlL3FrrbGOcR9cPKUvrDSa+7T3/ucbSn
	 bnkKNzAEfEgl2Nyoy7PcKlEO/nkpz4llMkmDswbl33Qwy4KoBt0fBcqm/wWK3DvirygUo
	 LA6yZQUe6PzHB3CZL+cICp/FTOEAHyr52W9Gqy6UkKxE1LKyrarn0ZnOuuwGntmIUwpF7
	 JGUy0vkQsGsvfAF6yxYBBOZ2GOAYAYl7ubU28TWjRRlTXDDR1RCtcXn/gJiHhQCakaqm0
	 SuyhnRzUcB4xVdlArQSNNzVRm4NcjrosgeLx28ScfBvBPrpj58m/Iz7QwKVTG8tlNSQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797662907;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p3K5Bfs/nipbrssOCTSbCULfzXUAo4nHV53xKpYBbuU=;
	b=GS+AfZvOz63Wo+Efqi1JB5VBWrXfzeFG8nVlbn+cma/88vezc6rG2GV0NTSNXP0l5vzz
	 /hS9f6sDLMPGBctHmNxGtFTeIPQ8XeVefdrE8hPbN74BgbQ/VbriYgLmXI/vP4EYdDtph
	 vkmCEdHHmtstnIv22i6OnsrW7aZaVqCFY5sxzUAGo1G31P+nCEjBWf0dgbllbP/QulQ6G
	 qdX1dp//V+3YM89khDPstCdCc12cu2Kl3ZhhfPgCADcsQiq7dgEfO3+J0j76zGY3vxRaC
	 wO7p+2B3IbX1sE6UQeLlMYkKRuDZAGDLCG2tdkQannrYwANWjnPNWGFJZKRB9JJFSiQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 221881F000D9;
	Sat, 19 Dec 2026 06:48:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797662907;
	bh=p3K5Bfs/nipbrssOCTSbCULfzXUAo4nHV53xKpYBbuU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kIJSN32/+HTE5r/2arNziBcHoL7t2ZsBeDkiFSRQLhJFGq4Qnk/XGxqPcuj46X0w+
	 Vy3vGV7TgG3uowQHOqkdwIwh7+HKU0kV20xrv/rLQ13skGtcHn60CHVcFkNUhqe/pP
	 uwfsGiFSSAQGrAd5sSnjdOSkugEi0uOteSKWtJphH+HYYvCincG7ejSDS9qidZKb0t
	 K9rHBsQbg7WucE6jpnplAV3/hXQA7+AM8seFddI9vUCg7MNuZiR5skh4SLffmKeXi0
	 D6gR6vvniq8stgZieEJnqpCGqr7z7AbkFY+k3Qc2J416hRQOAYVvYbviLbtkTrp1Mc
	 2wzE6wpgyQGyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7546D55720;
	Sat, 19 Dec 2026 06:48:26 +0000 (UTC)
From: Charlie Jenkins via B4 Relay <devnull+charjenkins.tesla.com@kernel.org>
Date: Fri, 18 Dec 2026 22:48:14 -0800
Subject: [PATCH v2] pstore: Avoid self-deadlock on nested dump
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
Message-Id: <20261218-pstore_lock-v2-1-608659031835@tesla.com>
X-B4-Tracking: v=1; b=H4sIAK0oJmsC/22NQQ6CMBBFr0JmbU1bsaIr72GIgWGQKlLSwUZDe
 ncpbl2+5P33Z2DylhhO2QyegmXrhgX0JgPsquFGwjYLg5baKK0OYuTJebr2Dh9iRzk2VDS1lAa
 Wxeipte+1dil/zK/6TjilRDI6m+af9S6o5P0vByWUKPYGc2yP2rTqPBH31RbdE8oY4xca4usYu
 AAAAA==
X-Change-ID: 20261217-pstore_lock-3e4cde8db006
To: Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>, 
 Catalin Marinas <catalin.marinas@arm.com>
Cc: linux-kernel@vger.kernel.org, Charlie Jenkins <charjenkins@tesla.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797662906; l=3604;
 i=charjenkins@tesla.com; s=20261111; h=from:subject:message-id;
 bh=CKMku50W4nXFUQeXPH/fBlDwUDxZHJhm1iH5R7rivQg=;
 b=P8SEsp3XzrOBVSG0BRWG6td6xCsN/svnu8+LMIZqcZzw6rcObgvc2JyjuWCBlhYZRUsJ+SzVB
 H0wOWEg9aEwBNPRW4eYyn+WecCP5RoKn33o+QjE7Jm9aUVa7tdgHYEE
X-Developer-Key: i=charjenkins@tesla.com; a=ed25519;
 pk=UcHY2MxMlGrG4OWEpbHAPZ2iB7xhVAktL8U7+7y1MhU=
X-Endpoint-Received: by B4 Relay for charjenkins@tesla.com/20261111 with
 auth_id=1484
X-Original-From: Charlie Jenkins <charjenkins@tesla.com>
Reply-To: charjenkins@tesla.com
Content-Transfer-Encoding: 7bit

From: Charlie Jenkins <charjenkins@tesla.com>

pstore_dump() serializes access to the shared dump buffer with
psinfo->buf_lock. If the dump itself faults, die() is re-entered on the
same CPU which in turn lands at the pstore_dump() buf_lock with irqs
disabled. Always skip the dump if the lock is already held, instead of only
skipping in NMI, KMSG_DUMP_PANIC, or KMSG_DUMP_EMERG contexts to avoid this
nested dump deadlock.

Suggested-by: Kees Cook <kees@kernel.org>
Signed-off-by: Charlie Jenkins <charjenkins@tesla.com>
---
I had pstore_dump() fail during deflate. To have a rough reproducer, a
patch like the following can be used:

diff --git a/fs/pstore/platform.c b/fs/pstore/platform.c
index 0f832421e0ecc..18416725609d3 100644
--- a/fs/pstore/platform.c
+++ b/fs/pstore/platform.c
@@ -184,6 +184,8 @@ static int pstore_compress(const void *in, void *out,
 	};
 	int ret;
 
+	printk("Failing to compress");
+	*(volatile int *)NULL = 0;
 	if (!IS_ENABLED(CONFIG_PSTORE_COMPRESS))
 		return -EINVAL;

Then trigger an oops:

mount -t debugfs none /sys/kernel/debug
echo EXCEPTION > /sys/kernel/debug/provoke-crash/DIRECT

You should see the lkdtm print followed by the pstore oops followed by
"pstore: dump skipped in Oops path because of concurrent dump". Before this
patch it should deadlock. On an arm64 system requires [1].

[1] https://lore.kernel.org/all/179742541274.3074278.5556568025399535305.b4-ty@kernel.org/
---
Changes in v2:
- Drop raw_spin_lock_irqsave() in favor of always using
  !raw_spin_trylock_irqsave(). This causes concurrent dumps to always be
  skipped, but prevents deadlocks on other CPUs after one CPU oopses in
  pstore_dump() (Suggested by Kees)
- Link to v1: https://patch.msgid.link/20261217-pstore_lock-v1-1-856c4cf926f1@tesla.com
---
 fs/pstore/platform.c | 35 ++++-------------------------------
 1 file changed, 4 insertions(+), 31 deletions(-)

diff --git a/fs/pstore/platform.c b/fs/pstore/platform.c
index 1ad6e40f49529..15a7beab18fcb 100644
--- a/fs/pstore/platform.c
+++ b/fs/pstore/platform.c
@@ -147,29 +147,6 @@ static void pstore_timer_kick(void)
 	mod_timer(&pstore_timer, jiffies + msecs_to_jiffies(pstore_update_ms));
 }
 
-static bool pstore_cannot_block_path(enum kmsg_dump_reason reason)
-{
-	/*
-	 * In case of NMI path, pstore shouldn't be blocked
-	 * regardless of reason.
-	 */
-	if (in_nmi())
-		return true;
-
-	switch (reason) {
-	/* In panic case, other cpus are stopped by smp_send_stop(). */
-	case KMSG_DUMP_PANIC:
-	/*
-	 * Emergency restart shouldn't be blocked by spinning on
-	 * pstore_info::buf_lock.
-	 */
-	case KMSG_DUMP_EMERG:
-		return true;
-	default:
-		return false;
-	}
-}
-
 static int pstore_compress(const void *in, void *out,
 			   unsigned int inlen, unsigned int outlen)
 {
@@ -293,14 +270,10 @@ static void pstore_dump(struct kmsg_dumper *dumper,
 
 	why = kmsg_dump_reason_str(detail->reason);
 
-	if (pstore_cannot_block_path(detail->reason)) {
-		if (!raw_spin_trylock_irqsave(&psinfo->buf_lock, flags)) {
-			pr_err("dump skipped in %s path because of concurrent dump\n",
-					in_nmi() ? "NMI" : why);
-			return;
-		}
-	} else {
-		raw_spin_lock_irqsave(&psinfo->buf_lock, flags);
+	if (!raw_spin_trylock_irqsave(&psinfo->buf_lock, flags)) {
+		pr_err("dump skipped in %s path because of concurrent dump\n",
+				in_nmi() ? "NMI" : why);
+		return;
 	}
 
 	kmsg_dump_rewind(&iter);

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261217-pstore_lock-3e4cde8db006

Best regards,
--  
Charlie Jenkins <charjenkins@tesla.com>


