Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797573992;
	b=NcECTqtUAyurONsSMYY8bgmtbcf/hIfEF8EGEcY0M1bSF+14sTvuv/5dPuma/3j47ch0
	 UxZncShq/sU3y8ffP+kXryFCqdsJGqiJcTrkI3IAKQT6VUiSUGVBNCMBjtMd/FoJ6Eqli
	 X92M584leWBZvMOtqEj4dbSZLbtMI6pSpIe+9CwkuRqBXRUQM4OSP0y1dtiTftwdBG2m8
	 J8L+AMVSuDnXCxYPkyME+1BZZvTAfj30fhd8lxGHUbwuMJflB8tYD8KcA9P6BEA2wlSeR
	 9QD0HE6h85zrrzMSl/J1aYJ0MgGG3wro9m/Un+8/njF5gZFfwkmt8eGhfHGRotE4Sqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573992;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sxqApVhnY5aw2z4MHFgURW5lFf6luT/iOjrURpVjVpE=;
	b=YalhsMYv+6qGtCSXhMu3p6q20xBUG5V4Bx7USyHxd1/xQ9xFnygZBCnbgkAObNmmGGoM
	 Fxgu27Qfr0+uP4OvTvKF0+neNNE8YTW7oe63v1NBLdyA6Ypr2HhcBdPx83wLRiEieBwd6
	 BdORXCIfbuS0OOyZB+MixIZem9xh//TtvOZeiTx44Kczb2BFEkodMR1nchRoOfQ6HtWTB
	 ZHMbkzZ1LJscrLayd0y1d2zX8Nc2HDao/jJoZ99gMko3e5a/0ll0jg/QrPlHYZtXFc9H8
	 iB4vYlLp3S1z7687qz7TfYz16TZAkoHrK1fHM8a+0wtp0fza4ei3al9k4xBhOf/RTpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2OMYULB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6BB8606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2OMYULB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797573992;
	b=F3xXbeoOW3L4V9CsayGy/p6HnSDW/LHgcrO3CyazyT2rvJpr6GVrMHKb8B/wbyplWWAb
	 Y5KdbFv6GxtG/pMnc1M9a/yzNndiK+S5H0XPfCf/IFRiBPXP4/WsF+S6bLNMicPrTr+IK
	 KGPpSFBSCfZwPOQ2h9jUKg5DnfDRGU2GEkrh53HdJwndRlxwZLPflsiNhVBv1N61ab0dt
	 CPHwb6UwthbKTjdtLhcYEIIXFyswJTVIJLbNTMAYl9tbXJrjdVVQhf7pg51Zje5H80rOq
	 2Jez6idTWgsREpsKQYGzEL++VyHLqbreb0viAdQLTKEq6/7iu58OStvq0MiTgW8gX7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797573992;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sxqApVhnY5aw2z4MHFgURW5lFf6luT/iOjrURpVjVpE=;
	b=04mtEteevXvfFSZen7mcwkckNEJipTXJ6FOm0CMVRcYEU9w+x3tZfsXaqSGaHZqymSa2
	 LItJUTi+5DrOajrDki6IHYz6H4lNggRorQA2tgoagJS49LAQorqaEGaEGdDE0OrrR5deh
	 cVCNhIPFdcW4zcrYnPPElneLxXOMOKLJHCZHhbVVye17CfsK9dVwYH6B4L4GFIYrgMKdB
	 Ah28Q7i8E3RbYuJlMsC5VwUIp0l9uLEn6VGQv/cfaWsirF+MsQgSM5ubdERJ3XNX0wAQG
	 uwuU6nttj1ucTeXQgeBZCNvoNELHU4oh01odYlJJQ5mrm6pnznZwRttvEGYUFYaDaQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F09971F000D9;
	Fri, 18 Dec 2026 06:06:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797573992;
	bh=sxqApVhnY5aw2z4MHFgURW5lFf6luT/iOjrURpVjVpE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Y2OMYULBN3Cq4k4We4j1z9Yw0Qg/EjJrldQRmrkxpv1Tz851dNrtyB9ULsLMg/WRF
	 aCghdG8FO0RgUeOJQ8lEzXQwRXGqhQuhQy95bjiRlpNnoCSgF2IknmzV4xTTVif/Pb
	 DawK6wK8XC0CnGH+inDyBTeG0FKfk6uXkYsryP4TeocKGccT8SuPpaFO70+HOT1Trl
	 u2+x0O+/NnjMmjnwYeIr64M9iOvINmrt4csdaJGiIV+wLSpXPDfkJs7Nsjn9vWQ/Fv
	 1GNGo2bYSBtPqAnAx/Ua764cWRM5UY3ac3TSmsTizMPQS8x242Qbz9r0cKlYJxaTvq
	 lXFTzUuAioLFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6E41C49615;
	Fri, 18 Dec 2026 06:06:31 +0000 (UTC)
From: Charlie Jenkins via B4 Relay <devnull+charjenkins.tesla.com@kernel.org>
Date: Thu, 17 Dec 2026 22:06:11 -0800
Subject: [PATCH] pstore: Avoid self-deadlock on nested dump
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
Message-Id: <20261217-pstore_lock-v1-1-856c4cf926f1@tesla.com>
X-B4-Tracking: v=1; b=H4sIAFLNJGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3YLikvyi1Pic/ORsXeNUk+SUVIuUJAMDMyWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgA9uqJzbwAAAA==
X-Change-ID: 20261217-pstore_lock-3e4cde8db006
To: Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>, 
 Catalin Marinas <catalin.marinas@arm.com>
Cc: linux-kernel@vger.kernel.org, Charlie Jenkins <charjenkins@tesla.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797573991; l=3035;
 i=charjenkins@tesla.com; s=20261111; h=from:subject:message-id;
 bh=hvRBWo/2aPiA8pNkTcUDbPADJyHGjCc1dIKMQneayNA=;
 b=OffoxfB/QJGVH1VSxFOfOiJte44k74XSdyb8Wf5UQhOHdWQCF7yN8Qf+QlEfTt2BIO73VDGI7
 mGRzWe3r/h8CFZNLiSuCbDZ70vHVHZBPQm8Ac9+9UISRbN3S2/zwGEO
X-Developer-Key: i=charjenkins@tesla.com; a=ed25519;
 pk=UcHY2MxMlGrG4OWEpbHAPZ2iB7xhVAktL8U7+7y1MhU=
X-Endpoint-Received: by B4 Relay for charjenkins@tesla.com/20261111 with
 auth_id=1484
X-Original-From: Charlie Jenkins <charjenkins@tesla.com>
Reply-To: charjenkins@tesla.com
Content-Transfer-Encoding: 7bit

From: Charlie Jenkins <charjenkins@tesla.com>

pstore_dump() serializes access to the shared dump buffer with
psinfo->buf_lock.

If the dump itself faults, die() is re-entered on the same CPU which in
turn lands at the pstore_dump() buf_lock with irqs disabled. Abort the
pstore dump if the same CPU is already holding buf_lock to avoid this
nested psotre_dump() deadlock.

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

echo 1 > /proc/sys/kernel/panic_on_oops
mount -t debugfs none /sys/kernel/debug
echo EXCEPTION > /sys/kernel/debug/provoke-crash/DIRECT

You should see it succesfully dump and then do the reboot after this patch.
Before this patch it should deadlock. On an arm64 system requires [1].

[1] https://lore.kernel.org/all/179742541274.3074278.5556568025399535305.b4-ty@kernel.org/
---
 fs/pstore/platform.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/fs/pstore/platform.c b/fs/pstore/platform.c
index 1ad6e40f49529..0f832421e0ecc 100644
--- a/fs/pstore/platform.c
+++ b/fs/pstore/platform.c
@@ -53,6 +53,8 @@ static const char * const pstore_type_names[] = {
 	"powerpc-opal",
 };
 
+static int pstore_dump_cpu = -1;
+
 static int pstore_new_entry;
 
 static void pstore_timefunc(struct timer_list *);
@@ -290,18 +292,29 @@ static void pstore_dump(struct kmsg_dumper *dumper,
 	unsigned long	flags = 0;
 	int		saved_ret = 0;
 	int		ret;
+	int		cpu;
 
 	why = kmsg_dump_reason_str(detail->reason);
 
+	local_irq_save(flags);
+	cpu = smp_processor_id();
+
+	if (READ_ONCE(pstore_dump_cpu) == cpu) {
+		local_irq_restore(flags);
+		return;
+	}
+
 	if (pstore_cannot_block_path(detail->reason)) {
-		if (!raw_spin_trylock_irqsave(&psinfo->buf_lock, flags)) {
+		if (!raw_spin_trylock(&psinfo->buf_lock)) {
 			pr_err("dump skipped in %s path because of concurrent dump\n",
 					in_nmi() ? "NMI" : why);
+			local_irq_restore(flags);
 			return;
 		}
 	} else {
-		raw_spin_lock_irqsave(&psinfo->buf_lock, flags);
+		raw_spin_lock(&psinfo->buf_lock);
 	}
+	WRITE_ONCE(pstore_dump_cpu, cpu);
 
 	kmsg_dump_rewind(&iter);
 
@@ -371,6 +384,7 @@ static void pstore_dump(struct kmsg_dumper *dumper,
 		total += record.size;
 		part++;
 	}
+	WRITE_ONCE(pstore_dump_cpu, -1);
 	raw_spin_unlock_irqrestore(&psinfo->buf_lock, flags);
 
 	if (saved_ret) {

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261217-pstore_lock-3e4cde8db006

Best regards,
--  
Charlie Jenkins <charjenkins@tesla.com>


