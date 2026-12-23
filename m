Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798025994;
	b=KcjGzDR0AXfgYtUL/hwg3Cy6aJIs1NWfmkDixmjWK1CNX4QOkGZ5QMWicRQlRwYI0PF+
	 hllZv1zuJLvu+OXvexiEzRhgIgpn4CbtQeLl21p/kwLADgh5QVfiOmiIN+F49I0RONiyx
	 ZtGrR4uI2JPegqBX5HnOj+Nx9X9HZ/ROP6H8AMyd51YPeUU+TyUwgPYLeizzme4RxVVSI
	 tjxVMGXgdbE7mCJBjvI9Q8I5HwyiJZc1zzFcubcuHizYpCQj2Yk++2ILToNQe19bfI7Pv
	 eyTgCW1jtNBJRGdjmg7h1wYJg0NIXzo7Dxs7/d4Jg1wBvFHdGazUPplnuDqpBBOqF0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025994;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OBQPdxtlpEH/hi3tHM7J0hJ1Gp1YKucP+1cO9tmwFHk=;
	b=CdZeUkqPPqtwvJ0kt3QLqpNbi+67lL9a0uMnYaIZQJHpLmN4d/1RtJnsDTlKU6zgS+yP
	 ahRJvZ9H81eTise267Gp8Qg12BtcmJN3ye8ijnI25xHyatvkvHbFq3d6m1JMq6AmGFs+J
	 VeqsA5EYHkhgINzlfjgo8XLQTxcvFojAKaAo1k8qOjbMu2i9f+VrTWqDQCgS90X4JnWPd
	 WXIMjNWWZODJLd8gz8skLMwqLrdhF1QqEnT6RzsRLEer9B2CZHIAyWQVNw9RFbin+hlGC
	 xuHBapy6DIiybPZAiIc3DYwA2tGVCyGDn5pUsn2+QqNnAt7i+CQmBExtQqg0Mcul0mQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHiDfnCG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7E6606A33A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHiDfnCG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798025994;
	b=hdE4Arbl752gFRmK74Mlii9lHKiQWlDyI/WWlS/kCG07ppLC29CyXLmV69SqCFtV0IKF
	 DbaDDYOZlbSTbMZI7LFkt46FBw+Bv4V6LFbror1uDjvDVFf5TeZJdeVvFtBxHKf4hhQMR
	 U5s89ZuK81vlqY5lu12Mv3gYY6u0dV8NadxIvLd9hebBfqW4lMhbjzmxwuqwedR28S84C
	 R7vamzwq/nJzA2+0uGJCAJMR5QZAeXhrewj36WfYwWSBkHlmLJlY+fylIXvQamTGA8f2b
	 LJd2hr71Icx5gxCbSRBMJmm+ZCW51qzKpd1FlCjjfx6sKGHa/Ib83LdI3lUPS8pFh2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798025994;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OBQPdxtlpEH/hi3tHM7J0hJ1Gp1YKucP+1cO9tmwFHk=;
	b=uEXtNoKbhrKexkO2MPzI1APLgm1S0PFt+O8m08VKmzNY6kcasxymhkSKfK8DexGXnKDl
	 Kke7xbCy9wZgQtnfVAZSRSk8jZzF/lyAmokZef5JvyFjbLP6U2PnYXUi3fxJ4YLh+Q2zF
	 kOM4sFQ2Fe2Q5DxtpShQYMwfoV+Iyz53O6dlD/0fg00/KOitl4vL+qD4G4MKULjdpwiUr
	 pdySm4LeL52kghSFcrnum7YYkuhq1Ns3XfIKLA/CsCUP16ikpHpDiaan7sb1U+rJSqWsF
	 AkzIrwHgSSdkeTAIhJz7BdzmFnV4jsDOI8crcSNv7isVi8Z9+2kpVLprq7bryk7UKQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 68C6F1F000DA;
	Wed, 23 Dec 2026 11:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025994;
	bh=OBQPdxtlpEH/hi3tHM7J0hJ1Gp1YKucP+1cO9tmwFHk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=UHiDfnCGyL9q9StBi/lzL3kIB2SsRIbJTstpKczwDAps+laGe4FQtPTsc3YtvoXJi
	 s8bGoHtTems1JfEI8JYIHjAV4Vi6+YQP4qbG/92Z8Y15NJtxMlcAtAz+8Eznco+KuZ
	 8qA1DJiUcPzyj4sJMzPj5VNWp5GAKg0Zpk/wJ38rJsVAaH/aAcYVltA3pwuSt67e22
	 FjVoF+VvW/RjUWMOmzPH/pzOyfhRVHMye6Kg1tMA8xKhq3RuNbk503ilrsIREjOlTU
	 yjZ+3REpccaXN5qPOHKQAIvYpIPF7eI2GCUKYAoRn/+knUuhl1yxVH3qNASg3sf69I
	 BBtoYxlbIJMCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BA36A56F67;
	Wed, 23 Dec 2026 11:39:52 +0000 (UTC)
From: moongomon via B4 Relay <devnull+moongomon.proton.me@kernel.org>
Date: Wed, 23 Dec 2026 03:39:37 -0800
Subject: [PATCH] tools/accounting/delaytop: keep PSI data when IRQ pressure
 is absent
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
Message-Id: <20261223-delaytop-irq-v1-1-a2f19e6adea6@proton.me>
X-B4-Tracking: v=1; b=H4sIAPiyK2sC/yWMSw7CMAwFr1J5TaTG4SO4CmKRpC41grS1AwJVv
 TsJLOfpzSygJEwKp2YBoRcrj6mA3TQQB5+uZLgrDNji3iI609Hdf/I4GZbZ2HbnHB5pe+gdFGU
 S6vn9y50vf9ZnuFHMtVEfwSuZID7FoU4Pr5kE1vULEvx5vIkAAAA=
X-Change-ID: 20261223-delaytop-irq-1053329e47f3
To: Andrew Morton <akpm@linux-foundation.org>, 
 Wang Yaxin <wang.yaxin@zte.com.cn>, Fan Yu <fan.yu9@zte.com.cn>
Cc: Xu Xin <xu.xin@linux.dev>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798025991; l=2760;
 i=moongomon@proton.me; s=moongomon; h=from:subject:message-id;
 bh=5KbpKa72+FmhlbzrojTBYWSGGGmkHsw8mtEQu4FN190=;
 b=Ngw8I3zJiPVkkRcxpu9H274D/a9EnxfK8Y+pqI4NIsfX8IO0ru9+uL3Y3S1rVH9gPKvCxTbUP
 GCvJKHI5DneA5XJu+6bZUk3TCFPnbwiTNQzqJtW/VoPywKXU3YN9cU6
X-Developer-Key: i=moongomon@proton.me; a=ed25519;
 pk=i7+pRzIcoe7nyAa7gS+ISDSXTIMydkvbEziZ7A9ZhlY=
X-Endpoint-Received: by B4 Relay for moongomon@proton.me/moongomon with
 auth_id=1976
X-Original-From: moongomon <moongomon@proton.me>
Reply-To: moongomon@proton.me
Content-Transfer-Encoding: 7bit

From: moongomon <moongomon@proton.me>

The kernel only creates /proc/pressure/irq with IRQ time accounting.
If that file is absent, delaytop counts an error and suggests enabling
PSI even when CPU, memory and I/O pressure are all available.

Treat ENOENT for the optional IRQ file as normal. Show the IRQ row
only after reading a valid full record in the current refresh. Keep
reporting other open and parse failures.

Tested in QEMU on Linux 6.12.117 with psi=1 and no IRQ file, and with
psi=0. Simulated IRQ input also covered valid and malformed records,
access errors and disappearance between refreshes.

OpenAI Codex helped identify and reproduce the issue, implement the
fix, run the tests and draft this description.

Fixes: 0c10f9cd812f ("tools/delaytop: improve error handling for missing PSI support")
Signed-off-by: moongomon <moongomon@proton.me>
---
 tools/accounting/delaytop.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/tools/accounting/delaytop.c b/tools/accounting/delaytop.c
index c3ef1e30..fac5743b 100644
--- a/tools/accounting/delaytop.c
+++ b/tools/accounting/delaytop.c
@@ -109,6 +109,7 @@ struct psi_stats {
 	unsigned long long io_full_total;
 	double irq_full_avg10, irq_full_avg60, irq_full_avg300;
 	unsigned long long irq_full_total;
+	bool have_irq;
 };
 
 /* Task delay information structure */
@@ -654,7 +655,7 @@ static int read_psi_stats(void)
 		error_count++;
 	}
 
-	/* IRQ pressure (only full) */
+	/* The IRQ pressure file requires CONFIG_IRQ_TIME_ACCOUNTING. */
 	fp = fopen(PSI_IRQ_PATH, "r");
 	if (fp) {
 		while (fgets(line, sizeof(line), fp)) {
@@ -665,11 +666,13 @@ static int read_psi_stats(void)
 				if (ret != 4) {
 					fprintf(stderr, "Failed to parse IRQ full PSI data\n");
 					error_count++;
+				} else {
+					psi.have_irq = true;
 				}
 			}
 		}
 		fclose(fp);
-	} else {
+	} else if (errno != ENOENT) {
 		fprintf(stderr, "Warning: Failed to open %s\n", PSI_IRQ_PATH);
 		error_count++;
 	}
@@ -1101,12 +1104,13 @@ static void display_results(int psi_ret)
 			psi.io_some_avg60,
 			psi.io_some_avg300,
 			psi.io_some_total / 1000);
-		suc &= BOOL_FPRINT(out, PSI_LINE_FORMAT,
-			"IRQ full:",
-			psi.irq_full_avg10,
-			psi.irq_full_avg60,
-			psi.irq_full_avg300,
-			psi.irq_full_total / 1000);
+		if (psi.have_irq)
+			suc &= BOOL_FPRINT(out, PSI_LINE_FORMAT,
+					   "IRQ full:",
+					   psi.irq_full_avg10,
+					   psi.irq_full_avg60,
+					   psi.irq_full_avg300,
+					   psi.irq_full_total / 1000);
 	}
 
 	if (cfg.container_path) {

---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
change-id: 20261223-delaytop-irq-1053329e47f3

Best regards,
--  
moongomon <moongomon@proton.me>


