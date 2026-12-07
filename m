Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617530;
	b=5ij+R617eiMngBRxaVJmY2aAzSyy1BZJWNF01+ndhes0NUnhdnVbAXP5bWk0Tf5c6vUU
	 HkjH7yRqQkhiWsN0LPSTK64nlP+E7oKl4YyAF3PZ1A86TyZFSop+4JisWQG7rE4NBdqKn
	 kPA1OwHe1wR0SXUqfj/5UWnkwQFDsCR7f6Bh5PIIJn9SL/JnitmkvtqlMoiZbmn51gx0F
	 Z4msn1Ta7K8iH7Wt1rZ+qMwDKCuLsQPowUSu7OU8FOxNmwynmOqBjy+gUr3Ps62QWdxQS
	 5LYqtEMfVbsyb3LGyOwNz30EPwvsqHV8rkKvG6utQG6z8li408K5HLWOZ1yL5euzLxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:
	 In-Reply-To:References:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=PJgqNTsRO83srO7tewwhiY1dT1FECllkbe9HEQYGapw=;
	b=jlgkc2CKTvV27fOdVV0n7IGug6MEV1b454tHrwHcmA0qYIR3m/XtXrlAPEpJnE6D8KBW
	 Qs2DOE2Y69D4kTfZhgREkFcnrfyfDUdiVZQFTBaNxqPyLVo+Vo2VJ7cctCiMmLmRakjV3
	 HUQrfuNlHQF58i+ictiR55c3t/vN8Qh2WDr00nyCk27f+EdcUAXYtm1Wz/KSw65ghTbi/
	 3gokES0o9WUr37N65vBDuUtEcFTwjV6FYx+8M3NTQaM9Z7SR0tblClTHw5o/wUSa8sC2A
	 tEllrsIHFdQpq8Se/grk5gYYixEb1JIjt+brR+IMqRqf2AsFEPwIYdA/l0gvtnAQN1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=r0ahVwUO;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94876606A688
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94876606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=r0ahVwUO
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67ea52372f7so3279678d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617529; x=1797222329; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PJgqNTsRO83srO7tewwhiY1dT1FECllkbe9HEQYGapw=;
        b=r0ahVwUOBoRc5NRtOlqowpWCRZW4eSGLcs5byrd0Dbn3ONy4DV8rcmq+sl9//CaeCI
         71idlfI9dmMt9u0lL9ozmDPr2dkNwpLgGcxebXlxO0AQSxGE0g+9zyPZS1AAvnhT6Gry
         Y8jyyGv2iU2IFHtFcbAU5p4oCjgl4/sUCeYrk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617529; x=1797222329;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PJgqNTsRO83srO7tewwhiY1dT1FECllkbe9HEQYGapw=;
        b=kueHXFNUGa9sd6/JaVyaWJ3Ehgl14G3lDGjigrzLKX12wPAHJ+T0PC8wbcmhFYor6D
         +lRjSIusocfJqFVfqeDQWHDnvTgRa9GVDt19HsgFOV4IttO/Z0xwKoxa5VDFvoGsYo/5
         kuFgT6E/bVscNa29NZ2+EJISMHbLF/AIHAyY1+Uh0Jl474qAn9IlFZtSTCXTIrHHM9b6
         gkAKYwDvqqnmd7u1CgdI3+VudVvyyc4Cae0S5VnTfxV3HZcA3yz2y71rufJ/uII4amPd
         06+IVtgeRzkRNcCLWckAF9O1/XL/SsaF/mqTBwGc7bMJLzwZSvz79R7Q1stCCJwKDoRi
         VJ7A==
X-Gm-Message-State: AB4q+uGrW4UdfJptuMizH++g5UDT5dj88ObQG5YggbNWrleMHfS76+1H
	/J/DKfqGg3gNTS47F0rv1DCViWz6MVYlJGYV+GysJ2y0aI+ppIeDTiKCrFl5J0II8+Q=
X-Gm-Gg: AZFdTZfa5h2gs/fGDfiBimJAjH3CbsS78cvIacl4Q3dVVZY4BKv/8x9gJo+qguZ8mH1
	+8zJTd0O8wrqzkSHI1wTGT0cWHvjQBFC7QfCWA3QmaCseSMThQ6Gwf/6ixKyp3zQijaGtQgvqay
	0QDgae/KfKVMjiDehs3ODixW6M1+MUQnuhRZJgZbJLvzSuuSmLgCDbMEUh0yYYlrChX7Zz+jzzK
	9G+NV5/UR45x+iVpnLjVD6GvVLJfpseIiGuoGFtJLmVhDKzcLqgOpmdjSDsDcNs5DQ4uOkZTUSX
	M1LL9kML05+0sC//rb5f8nwFnrmEj75IL5h4LBWpxAMBnB9vAhf/tzrw6mnOpSDc++SjObjKlr2
	nd92JyFiXPzPNa7XY6xaAVkAaWp/JxBkVVJly7UFXL6HDNe4QR/xM8lFQK1PIpsLRwi4s83D11f
	8wwngYuQgv9tWU4jh/i02TXUomJbrfp0e8/dJJvNHA4YcW5ZFY9ckw+IwXVML+TgX9OWQlQ3HCS
	JU1l4n/egVi916empLvdizzjGw6Smf0LIgNkXZFsQk2fFAeIf4E1iKghPj0i+3gfsMRCb5AIa7O
	PVRSCr09YqGq7e8O9wNyqfKncLhHezIasoFnYTEFgKrEApYSdP7wvv5kDDtuz93AOEK++vPkO/f
	JnnOpgaGRB7d+7+dJBEu278MflpU+EnSFbiz6Dg/hsRFlMMwpFYN9g1PZkjpEk1UybRuleuufln
	vgtq/iB2au87uXo3LjL+45MwEejHWy8LbBxlvdW/C7DzZoru2HA7IV+mWRt5YWE7L0vWZBaucv/
	VYFnOYulAttqhT3UG0L3dQ=
X-Received: by 2002:a05:690e:b8e:b0:67d:ab84:3bc9 with SMTP id 956f58d0204a3-67f6a3a0db8mr3867586d50.5.1796617528714;
        Sun, 06 Dec 2026 20:25:28 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0be01771sm4030788d50.2.2026.12.06.20.25.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:27 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:25 -0800
Message-ID: <5e68fdd58a841dea5cff7faa05b052d95dd532cd.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 11/18] printk: Toggle ignore_per_console_loglevel via
 syslog
To: Petr Mladek <pmladek@suse.com>
Cc: linux-kernel@vger.kernel.org,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Sergey Senozhatsky <senozhatsky@chromium.org>,
    Steven Rostedt <rostedt@goodmis.org>,
    John Ogness <john.ogness@linutronix.de>,
    Geert Uytterhoeven <geert@linux-m68k.org>,
    Tony Lindgren <tony.lindgren@linux.intel.com>,
    kernel-team@fb.com,
    Joel Granados <joel.granados@kernel.org>,
    printk@lists.linux.dev,
    Breno Leitao <leitao@debian.org>,
    Xuanqiang Luo <xuanqiang.luo@linux.dev>,
    kernel-team@meta.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

The syslog() system call provides SYSLOG_ACTION_CONSOLE_OFF and
SYSLOG_ACTION_CONSOLE_ON to disable and re-enable console logging.
These actions save and restore the global console_loglevel.

With per-console loglevels, simply setting console_loglevel to
minimum_console_loglevel during CONSOLE_OFF is insufficient - consoles
with explicit per-console loglevels would continue printing based on
their local settings.

Augment these actions to also save and restore the state of
ignore_per_console_loglevel. When console logging is disabled via
syslog(), ignore_per_console_loglevel is set to true so that the
minimum_console_loglevel applies to all consoles. When logging is
re-enabled, the previous ignore_per_console_loglevel state is restored.

A forced flag tracks whether this code path actually set
ignore_per_console_loglevel, and the saved state is only restored if it
did. An override which the administrator had already set when
CONSOLE_OFF ran is thus left alone by CONSOLE_ON. Module parameter
writes don't take syslog_lock, though, so a write made between
CONSOLE_OFF and CONSOLE_ON can still be overwritten by the restore.

SYSLOG_ACTION_CONSOLE_LEVEL now emits a one-time warning the first time
it is called while ignore_per_console_loglevel is off, informing
administrators that their level change only affects consoles using the
global loglevel. The level change also properly restores
ignore_per_console_loglevel state if it was forced by a previous
CONSOLE_OFF. It tests and resets the same saved state as CONSOLE_OFF and
CONSOLE_ON, so it now does that under syslog_lock as well. Without the
lock, a concurrent CONSOLE_OFF could force the override in the middle of
that reset, which would then clear the forced flag and leave
ignore_per_console_loglevel stuck on.

These changes let dmesg --console-off and --console-on silence and
restore every console even in the presence of per-console loglevels.
dmesg --console-level still only sets the global loglevel.

Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/printk/printk.c | 55 ++++++++++++++++++++++++++++++++++++------
 1 file changed, 47 insertions(+), 8 deletions(-)

diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 8437b8b1dbae..33549b1216bc 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -1874,6 +1874,8 @@ int do_syslog(int type, char __user *buf, int len, int source)
 	struct printk_info info;
 	bool clear = false;
 	static int saved_console_loglevel = LOGLEVEL_DEFAULT;
+	static bool saved_ignore_per_console_loglevel;
+	static bool saved_ignore_per_console_loglevel_forced;
 	int error;
 
 	error = check_syslog_permissions(type, source);
@@ -1915,9 +1917,24 @@ int do_syslog(int type, char __user *buf, int len, int source)
 	/* Disable logging to console */
 	case SYSLOG_ACTION_CONSOLE_OFF:
 		mutex_lock(&syslog_lock);
-		if (saved_console_loglevel == LOGLEVEL_DEFAULT)
+		if (saved_console_loglevel == LOGLEVEL_DEFAULT) {
 			saved_console_loglevel = console_loglevel;
+			saved_ignore_per_console_loglevel = ignore_per_console_loglevel;
+			saved_ignore_per_console_loglevel_forced = false;
+		}
 		console_loglevel = minimum_console_loglevel;
+		if (!ignore_per_console_loglevel) {
+			/*
+			 * Remember that this path forced the override, so
+			 * that the saved value is only put back if it did.
+			 * An override which was already set is left alone by
+			 * SYSLOG_ACTION_CONSOLE_ON. Module parameter writes
+			 * don't take syslog_lock, so one made before the
+			 * restore can still be overwritten by it.
+			 */
+			ignore_per_console_loglevel = true;
+			saved_ignore_per_console_loglevel_forced = true;
+		}
 		mutex_unlock(&syslog_lock);
 		break;
 	/* Enable logging to console */
@@ -1925,20 +1942,42 @@ int do_syslog(int type, char __user *buf, int len, int source)
 		mutex_lock(&syslog_lock);
 		if (saved_console_loglevel != LOGLEVEL_DEFAULT) {
 			console_loglevel = saved_console_loglevel;
+			if (saved_ignore_per_console_loglevel_forced)
+				ignore_per_console_loglevel = saved_ignore_per_console_loglevel;
 			saved_console_loglevel = LOGLEVEL_DEFAULT;
+			saved_ignore_per_console_loglevel_forced = false;
 		}
 		mutex_unlock(&syslog_lock);
 		break;
 	/* Set level of messages printed to console */
-	case SYSLOG_ACTION_CONSOLE_LEVEL:
-		if (len < 1 || len > 8)
+	case SYSLOG_ACTION_CONSOLE_LEVEL: {
+		int new_level = len;
+
+		if (!ignore_per_console_loglevel)
+			pr_warn_once(
+				"SYSLOG_ACTION_CONSOLE_LEVEL is ignored by consoles with an explicitly set per-console loglevel, see Documentation/admin-guide/per-console-loglevel.rst\n");
+		if (new_level < 1 || new_level > 8)
 			return -EINVAL;
-		if (len < minimum_console_loglevel)
-			len = minimum_console_loglevel;
-		console_loglevel = len;
-		/* Implicitly re-enable logging to console */
-		saved_console_loglevel = LOGLEVEL_DEFAULT;
+		if (new_level < minimum_console_loglevel)
+			new_level = minimum_console_loglevel;
+
+		mutex_lock(&syslog_lock);
+		console_loglevel = new_level;
+		/*
+		 * If SYSLOG_ACTION_CONSOLE_OFF forced ignore_per_console_loglevel,
+		 * restore the previous setting so per-console loglevels continue
+		 * to work after administrators re-enable logging via syslog().
+		 */
+		if (saved_console_loglevel != LOGLEVEL_DEFAULT) {
+			if (saved_ignore_per_console_loglevel_forced)
+				ignore_per_console_loglevel = saved_ignore_per_console_loglevel;
+			/* Implicitly re-enable logging to console */
+			saved_console_loglevel = LOGLEVEL_DEFAULT;
+			saved_ignore_per_console_loglevel_forced = false;
+		}
+		mutex_unlock(&syslog_lock);
 		break;
+	}
 	/* Number of chars in the log buffer */
 	case SYSLOG_ACTION_SIZE_UNREAD:
 		mutex_lock(&syslog_lock);
-- 
2.56.1

