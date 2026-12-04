Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422571;
	b=o53EfTnbb5kcsO3xbEsbZIHuM3pUeAvJhjzUIe5gXU6+HdhfZAG4OEdkF0eHkj7u5Q6S
	 XsleiHOE711sqVmsyLiGhV0CKcO7bDE7YrAu8QBHjV90JLulV8LUy5a97RYKwRK+Ub6Zt
	 gGBzj7gn24xXPaFsS4y4xaKuwJcG45RPB25QirJQxzFecAOzOp5S+oniU6/i/SSihs7ln
	 Pcxvw9seG3oey5S9hAUKYAElzfv8iHjI/H43a07Y1BISAX6N1vSxHaB1iBYmoGl18bP6e
	 bu1ZTVevbTjONojf5dTK8PKHcQA04xsPV+hXgwb2eEyc+m9plNvzc2Fz47yTHOND3Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422571;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=MjXI2QbkNCPM0NWI2F8g1vnHd833C8zInF1TfX2Pinw=;
	b=BxvV+m8fSkQ6kygGuGZMKBVzJ/gc4hRpwl4xUlsI6CgXSGTzf7HM1LF5UFn6MZb+4Gm0
	 1Ch/twxptOBe4VzRjbI81583wRkqEMs1WgfZJRXkKle7jSngzA8euS6xvkrDDnmpsjm8w
	 TvjR13Z2tblFVIUS/4hTzdccIJOOhjMyZGwgAP1dE4h+Auh9ASM/oOp/hpWHE6l5hWiwn
	 ge3vPepzq6JfX+tTkSpa4A1tWYa50mJNam0Z4E1AhU/JNc1n2TZ7n1qzIRUMa2JiSYfgj
	 35ybcSavpfVIicxqnMVcSBMd6T0tyacNMqMS8rDz0xQXFxQasdRU3V9yxYYTnT/1hcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GpwnqvL9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA4B606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GpwnqvL9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35B731F00A07;
	Fri,  4 Dec 2026 22:16:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422571;
	bh=MjXI2QbkNCPM0NWI2F8g1vnHd833C8zInF1TfX2Pinw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GpwnqvL94WwCuKeoylkxZ9TzW6+OjjOLfEQj5eCWLAaSl7p9GyewuBcmNfmxW4pCq
	 2yNSgPkTI1DvDHkHYjRhq8DT2PFt7lC0+uvZAFOaiC7/L87pouAIivXFfnEXFWdYQK
	 ZmXWFeXvgcdcAuBsXEPGKVkSVY65yZNgv/qo7vtqo2o9Lq/evhU2vHs2gdcoI8Cv+h
	 FKyWdQhKxhTTdtXbH5blDXNrCkCqWEW5M4qEUY9qYjXELDeovms3BNSoML7XTr44hC
	 giYoc+2UzWGeUfRnVaEZnUgjNZSuDwR0Ant9yxYeGv1sh7q5SG7g6PYAc7zXpsh5PR
	 uyt1LaEo3nzhg==
From: Thorsten Blum <blum@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Thorsten Blum <blum@kernel.org>,
	Breno Leitao <leitao@debian.org>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Wilson Felipe Pereira <wfelipe@google.com>
Cc: Sang-Heon Jeon <ekffu200098@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] init: Use bool for done flag in parse_early_param()
Date: Fri,  4 Dec 2026 23:15:29 +0100
Message-ID: <20261204221529.78883-5-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204221529.78883-4-blum@kernel.org>
References: <20261204221529.78883-4-blum@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1047; i=blum@kernel.org; h=from:subject; bh=Iv5dqNArfmDSEZ0RcPmcqgr5+ytlQqmFzb0ggJTjUUM=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNnC1r0OH/6pvXrwzkU3u1tw4pSC4hkCauVnPXbmr741+ 3xptPT9jlIWBjEuBlkxRZYHs37M8C2tqdxkErETZg4rE8gQBi5OAZhIthUjw6yl2YG835zXsn+5 XP180luxsoDjaek5f1YnsISmO3fVijL8L+W0FIy2rpl9eM2VeCHWWQKsx1L0Od0YGb5rxDEtNPd kAAA=
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

The local variable done only stores a boolean value, so make it bool.

Also omit the explicit size argument to strscpy(), which uses the size
of the destination array.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 init/main.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/init/main.c b/init/main.c
index c1e5daa8b52e..62d37017e455 100644
--- a/init/main.c
+++ b/init/main.c
@@ -827,16 +827,16 @@ void __init parse_early_options(char *cmdline)
 /* Arch code calls this early on, or if not, just before other parsing. */
 void __init parse_early_param(void)
 {
-	static int done __initdata;
+	static bool done __initdata;
 	static char tmp_cmdline[COMMAND_LINE_SIZE] __initdata;
 
 	if (done)
 		return;
 
 	/* All fall through to do_early_param. */
-	strscpy(tmp_cmdline, boot_command_line, COMMAND_LINE_SIZE);
+	strscpy(tmp_cmdline, boot_command_line);
 	parse_early_options(tmp_cmdline);
-	done = 1;
+	done = true;
 }
 
 void __init __weak arch_post_acpi_subsys_init(void) { }
