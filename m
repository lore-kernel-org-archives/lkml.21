Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639589;
	b=gnr6uOh0McqXBo870eqZIhNphkRsgRErVee6mugY9zg6qEOUisVNSVayH9qUGTokMCGp
	 5FeqACdj6dQC4clMurFdkqIfyGFBPBTPVl70G5I+TSAPAYAiby1yaryBEMLeEb/T28UZ2
	 v3evL7m97GV2bslb6vO97wpLqXhpDBtOV/hMBeZ+BnK2zPU8budEw37j/0rovK5s/5Rwq
	 De8xQ+54UjdOesCSphY5wBbR+9rsWyIwiAo/+oyi6gS9zdwL3pVORKXf1FEZlvK2KFYS/
	 AkYzh3CcRnplS8XtqPhXMgnNj9Bv6SqNHQMcoRm+uHV6ekF6OqEEg/yRbUS4yVG11Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ik2KkV6dGYEdFCSNZG09vu/rWZSmZIvlM0b8tJif9xI=;
	b=lswz1kB4oQL1otlFZc/qympmBPgIubE2xUbpsoCLovhxqLJJlYDZz9cAQMy1/7FjzuaI
	 JZpEm1b1hYEloRK+U2rMn4J7J+9Xcp+f3gfVjhTxjyK/zpBuxS9LKg2Ehahuf4MFViheW
	 z2SIMB2o5POvEBuhG5IX2MJXtw/4kP3XWhFLYvHOEyjiUR4WyrGi+4SGxrR8o3T8tLjJO
	 O4thUNKbBWx/7AqeqYgWWUzrPJ05gCLUwQIdXmKy1P3wLLgM90h3S0yo7KiEKAJe9KXaM
	 LX6B+uA7rsIJC3Y/FhE01P7UkY5o2S5vJYwtHDNzRKcy4mfHH4xGBLeWYX/fxiz0Saw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wW6YYSAH;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B227606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B227606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wW6YYSAH
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so32221455e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639588; x=1797244388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ik2KkV6dGYEdFCSNZG09vu/rWZSmZIvlM0b8tJif9xI=;
        b=wW6YYSAHOvnfvrDp1SWQBOB/ULsMtM2lNIfyS0B2ltWyAhY8m27bvak9ty9ROo+14c
         K9YhXq6BrxoO4Il9bBMNJvTjWo2Tx3S6KyqCbnHXZrKbM1pjYaz1s0pIxFSlx6lkQkLS
         P6eovI/fulCObNxaBSfS3JcZJB8SHykfPj4WMlYwtcw7S8iUOBybYEKLhPXLC+yngNfz
         pjQRoOw4zcbfGUeT10uOLkI8BOydScCdgEiCs2eMNHi5BH+5P7KRPkAw1ZEKwu8fqw4N
         TMYKoqicn+PnDHiftBD4Wpu3PQDI0usaP+pOhDCOKxZw4CiexGkIeG8kzG2U1kKJDRdh
         3Ogg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639588; x=1797244388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ik2KkV6dGYEdFCSNZG09vu/rWZSmZIvlM0b8tJif9xI=;
        b=AtNgDX2dtgKbXDzh6E7Qka8j6HxzZYamMbViza5iHCPKfuALQCQCb1vuQtV3AcBvdy
         /W6IpouV/UU6WQ0McS6qheaWwcBJduKRD+Max+9tko6mPns6qy2XDnt3rATAJB7+ylOC
         w27R1VlJgfL4ZeHgYwruHQu6VHfKpVCowmigT4YwzMM14w2io8WK0Y+1Ib2wa6j1/a/B
         L9Z2depWV5nZ+q2mScQHDqfpztJaK50gRS9pd2yb7zZlhpG0blAG4T9REd9RHK0nX74u
         SkPDJQ/aZgzCc8ny23DO7rNcCQ1o6SpPJFMQW2ssLw03rak3tbpykq+09l/N4ZH+YDAo
         pMXQ==
X-Forwarded-Encrypted: i=1; AL+hErGHFEtPnQkvEwfC5VRLY8+9CVuNjABkhGbsr4wECwAonpapTgNANGmiNE9v0x8VZXA3T5//u+20Hto4AS0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Kd6lecSVzbdxGcl79VhWT9+ec2+PbRTLpS5oYI/tyDqpfZHTB
	3pdjjlzxUpr4d5Wp7f7E3x4YSxoxfHQctMF+CzKMmXSA56UGub95fOgQ
X-Gm-Gg: AZFdTZdtkla/ekoqoVYoHHmnbF+gO/txSi7eakF5nKiiAlgRb+hqemI7Kcyg44RBQ+2
	8PUlQNbIC51FQC8CdrYW2KLMsn4wRHJqgjzFlv8Llb1vE93KW1zkpaTIkKXv7qQ4iHohcLVmAXC
	pZIplPJA9WP3eGjSelUHFsohq1mVEI6CDXotK4nAVa84FqrRN2YZwk+VUy8vWwNOS+Iryu+MoFD
	y9tOONLsH2UxsSmkaG/ySLTLlSqtW93BRh2wHnBin2VHDfLOXWHanrLwmPHOEsiZSJIYo+jCPT6
	RjYLvKPIAVzpQp2STHY1dYyGrOJS1gkW45FtrrRQnRhqoNuIMDmoHQDEWsqRgrVi/1apTv0w63z
	0K+OHrR1o6iLgzHtVx+tFwHeA9CbuanTqY32pCa1bs1uGc3VER8JkNPTH3ZlNdO10/od/XQMi/p
	XjQrUoxHXhCiYVZOZKf+I8mX7Ohm7WJcFaF2LmuBL367cFga0bnkr7L1hp4jEPnQTGkju3S74yR
	GL5X8j8Wcc6DVvyimcESqhthUzJwBR7OtauX51OlYpj34WhHkzxUg5fVjyKk1QpuoQgI/G/skQo
	NpOx7HmCFw0Zi84zfJlBiJdqPjlr8+AX4GTKKQVKTOActdrTsjrytWsq5zoJ171XjBCJQpIkh90
	9kL+LNgOMeNtbapMumsuv30r/VPvfTFR2ticH7q8zRVu0H86kTJxU8muN/YkLWoN10wFlC6NLy4
	IJKCCF9NuK5dpk5DuAc44QNBMkjUhXqYcMvO4hpBvi2Xn6hlt6pjK92E/JuES64MjzmVFFm1fa/
	mTKRXHwCWe+WVmbng==
X-Received: by 2002:a05:600c:4f47:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bbeb89d91amr203218855e9.18.1796639587616;
        Mon, 07 Dec 2026 02:33:07 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-1522-cbbd-1bcd-6dbe.rev.sfr.net. [2a02:8434:fda5:4201:1522:cbbd:1bcd:6dbe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm24841047f8f.44.2026.12.07.02.33.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:33:07 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] tools/bootconfig: Return success for -h
Date: Mon,  7 Dec 2026 11:32:49 +0100
Message-ID: <075c4754f9116b96487b72f48d7df3929151550f.1796639569.git.edumucelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796639569.git.edumucelli@gmail.com>
References: <cover.1796599025.git.edumucelli@gmail.com> <cover.1796639569.git.edumucelli@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

An explicit request for help prints the usage text and exits with the
same failure status as an invalid command. Shell scripts that check
whether bootconfig supports -h therefore report a failure after it
prints help successfully.

Advertise -h in the usage text and return success when the output is
written. Share the stdout check with the display modes so -h also
returns failure if stdout rejects the help text. Keep the existing
failure status for invocation errors.

Test a successful help request, a missing operand and a help request
redirected to /dev/full.

Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
---
 tools/bootconfig/main.c             | 21 ++++++++++++++++-----
 tools/bootconfig/test-bootconfig.sh |  5 +++++
 2 files changed, 21 insertions(+), 5 deletions(-)

diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
index 1a0ac55ba3eaca..4f736934805ce3 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -538,12 +538,23 @@ out_rollback:
 	goto out;
 }
 
+static int flush_stdout(void)
+{
+	if (fflush(stdout) == EOF || ferror(stdout)) {
+		pr_err("Failed to write bootconfig output.\n");
+		return -EIO;
+	}
+
+	return 0;
+}
+
 static int usage(void)
 {
 	printf("Usage: bootconfig [OPTIONS] <INITRD>\n"
 		"Or     bootconfig <CONFIG>\n"
 		" Apply, delete or show boot config to initrd.\n"
 		" Options:\n"
+		"\t\t-h : Show this help\n"
 		"		-a <config>: Apply boot config to initrd\n"
 		"		-d : Delete boot config file from initrd\n"
 		"		-l : list boot config in initrd or file\n"
@@ -577,6 +588,8 @@ int main(int argc, char **argv)
 			render_cmdline = true;
 			break;
 		case 'h':
+			usage();
+			return flush_stdout();
 		default:
 			return usage();
 		}
@@ -600,10 +613,8 @@ int main(int argc, char **argv)
 		return delete_xbc(path);
 
 	ret = show_xbc(path, list, render_cmdline);
-	if (!ret && (fflush(stdout) == EOF || ferror(stdout))) {
-		pr_err("Failed to write bootconfig output.\n");
-		return -EIO;
-	}
+	if (ret)
+		return ret;
 
-	return ret;
+	return flush_stdout();
 }
diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
index 05d88b20a251fc..262a379742219d 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -41,6 +41,10 @@ xfail() { # fail test command
   NO=$((NO + 1))
 }
 
+echo "Help command test"
+xpass $BOOTCONF -h
+xfail $BOOTCONF
+
 echo "Basic command test"
 xpass $BOOTCONF $INITRD
 
@@ -290,6 +294,7 @@ if [ -c /dev/full ]; then
   xfail bootconfig_to_full "$TEMPCONF"
   xfail bootconfig_to_full -l "$TEMPCONF"
   xfail bootconfig_to_full -C "$TEMPCONF"
+  xfail bootconfig_to_full -h
 fi
 
 
-- 
2.53.0

