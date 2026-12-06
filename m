Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599042;
	b=thbgQ75wSqCWL2HE/uoi0Ly10M5XKjpV0/JOHeAnMFnjzvDObjYoI51CA43iJ5aNjHGk
	 XqVyKfIWKKI6oP4tYruJvlZMxFfQJ+uBIoOeVFKu7KmSQ7mV7qv3GSsS3OzAVja/+/aKE
	 CQoepEeGs/mJKwehVMRlqMXiYrFzSo03DEEQgR2KXmrcpHcgSEWWE+80jV2yjQ7SNK4wW
	 uD8dXjmIZJ/vC0J1HKlOlyLyJwnF5MVCjkLYC5OnnOEIPFc5fJcTo3XtwH0XiUPGPUbLx
	 95jlME6t4ez8bAs+/ZS6fLrKC87QiMRtLr16iJNfiRuDS3eaSKSyvl6ow7tvAkQ1LWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3pBNL9ACE26eF1AsThxEl8zyYCA16ez0oxaVTpGLBvU=;
	b=sDle1f0lmfWfA3Z9fa44E3riSixeqlrVrkabYaEoQwbnNehntiLLlQdTEOqZwL2G8bbG
	 Oda2yPy8Rb9Xuato6+hFfFkzlum2Reu89tiTrSKOLWBs6R4bN7NN8cFjvVvNL8W3R5S6I
	 BtqPrv9s3Lg5YD4A/6Q3PtXsO+rHRSeuuOF/1sdDBN81Owcpr7n9FjJXPnZrbV6eaoty9
	 6g5AozVXd+dfRS0RXUG9WYIHoqcpP1GCu0RgQqZGU35GyB8X2dcHc6F41epDJ5xQ0u6eE
	 nMspynkqaq+2rH9rlTa+JsyIWZOzW2BnZcEPU3waYCm7KtoJ3EpOjUFjtLAgE1nbkrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CymHG7lo;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A344606A336
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A344606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CymHG7lo
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so28432985e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796599040; x=1797203840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3pBNL9ACE26eF1AsThxEl8zyYCA16ez0oxaVTpGLBvU=;
        b=CymHG7lo2hIV2kyATSLBU0+IcE8mgGRf7qO5F5cflNIWLz8caPVy1zTaUJL7R0uMXz
         lzpE7b+uRHtHTVewnOA0eXbneQLZtQ2V2BzeaBo5pf3GFc6AHhsH3QZbNUoabL1AgqL4
         jZbMOAYsX2giSiYWnT4Az3Ffmos0RseOZo5Ow3+bv3chxbMyv3dcgly/AEuXCECOs78j
         4UchTVh92e9IgRnYqUHAI8MhaE4nyvs5GemV/ygDMuAusP/bq9sF6vO3XWFRja3G8usb
         SSZ+mqX2JDaQFc4WKcpgFTv/+TNGCYhDwgnwbhe/NUtdqVaBxGMdwnMak+sfokjftZSd
         7Dsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796599040; x=1797203840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3pBNL9ACE26eF1AsThxEl8zyYCA16ez0oxaVTpGLBvU=;
        b=Qw1d2OlSwpGJZUVZLkX/8BxYBEKDyrKWvLpxCRrBMKLS5EXc32Tgny73B7Rkk8z4PQ
         fdMUsx05STmkJni29Bbfa7FEEttK0ERZAXBZnbPOAYem54aZ6cCy2MGL3LPpYi6ZzWpe
         uKAupQMycU9Y/ewjEPBYNmIO1TY4/M19e+F8ZbLNh1kS1Wy68wpYtBATjcGv8z+PjlQY
         qKR/3mXTDNNxJPJ3TfdW44I+FbiOlfqlJSFXUMW7sfrL4bbw08v9/lrqbcztCxQjUfub
         4hujJ9/TXlS2ppIT5BtanyZrJKrWYNrW2ze/lDRw08lQ9f6ZF2+kKUkIjfe7z7HI39hj
         n+gQ==
X-Forwarded-Encrypted: i=1; AL+hErETHUvChKnNa+uh7cP5a7rYjmhicIBgiiJs5CyZMb63SNhiWOnYZQqBlk3c1EAZqk1uRgocpQTuFdhadNg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Jv+nrCDB2L+HmdQ+3wr/9V2Dkl4watGIwU8vq3vnhaXG4DlBu
	wkxkuhOP4/QlXgVVbnWzwZaoflF+agngHyoPH9VYo8iRAO3Yi8khVDlH
X-Gm-Gg: AZFdTZdKBM573Lup5dgKdBSnQp0MmC7lMvnlzrBJrjhTtYTHCjopmGKduZcZkRmw9Qc
	fQZYva+b5oCZlpdjm2z2545nImcNs5+BCnW/lMHQMkylHHlRl0rm5bJlBdA5a4Qcq1eKq2hH4Xi
	HbBeWeYH2cjTqo2SQwoLeIanO19NSsJddFr769SHTwJGAa1KX3jv35zIqwSdn7/EXlsY74NQmcD
	6YAJvLLjk/Ku9eVPxtCE6s37FqSPnkJQhok5r+4ie5sbmBFAKTkLXgULkLZlgJUkvWQgUNpPX9z
	6Fk01BDlJjiTvstzKQa7cHj+UBCJyJwg79PvxU7HzzpOg5j0ey/aAXdF8BP7bx51nsZvB2k2q2X
	iVOuOQdgyiHbx9k3JhDiUsKD/+oM+mubt4kF/Fc3XY2op4hkAALZQGewndQBZ3R+ZXMUJJpaKeP
	ZimKrjoHO6jdBLmFsh1Jm3w1ELjgE9E9J66tGpU/ALpjT4sVKvXMxvO5x1mXXl0ACjgZpfFMJUi
	u4PsKkf5upAvv0Wt6gnKEKZ+j178e0fKgCVeNmBCWDN3u5p4AiNmTJ0bB4zjZ2fr+xcwMVvi0ZU
	4gyAjcXuZdFTs/3RYWvLWMNF0rgB4DZLhLoC8voSNpEAdvMCn4EO9i4OpNcDoUkBWFeuC+p3uQK
	bGxfKIS0GTVgG+LNIl3m5K9Qw38bYooG+IN8IFS5UxF7m22lg9iegMyYA6r9v4L40UVSuP372u9
	//2dJM0Sy0Sz1Wjf0Yb0PPo6hJubWre9IIrv+fPdJQ5a0Cyy+Q286gYOb3/qzg4GPjtn0tWx+5+
	/kyt5PeY3gJY1fBsg==
X-Received: by 2002:a05:600c:3b1d:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bbeb8df168mr163015485e9.33.1796599039648;
        Sun, 06 Dec 2026 15:17:19 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-6c6f-935b-8877-4967.rev.sfr.net. [2a02:8434:fda5:4201:6c6f:935b:8877:4967])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d6asm19709978f8f.25.2026.12.06.15.17.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:17:18 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] tools/bootconfig: Return success for -h
Date: Mon,  7 Dec 2026 00:17:06 +0100
Message-ID: <17d6828e190d1e18e7db261d756ff15d27fd0309.1796599025.git.edumucelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796599025.git.edumucelli@gmail.com>
References: <cover.1796599025.git.edumucelli@gmail.com>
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

Advertise -h in the usage text and return success for this option.
Keep the current status for invocation errors. Exercise both outcomes
in the bootconfig test script.

Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
---
 tools/bootconfig/main.c             | 3 +++
 tools/bootconfig/test-bootconfig.sh | 4 ++++
 2 files changed, 7 insertions(+)

diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
index 1a0ac55ba3eaca..7e14ca5999705b 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -544,6 +544,7 @@ static int usage(void)
 		"Or     bootconfig <CONFIG>\n"
 		" Apply, delete or show boot config to initrd.\n"
 		" Options:\n"
+		"\t\t-h : Show this help\n"
 		"		-a <config>: Apply boot config to initrd\n"
 		"		-d : Delete boot config file from initrd\n"
 		"		-l : list boot config in initrd or file\n"
@@ -577,6 +578,8 @@ int main(int argc, char **argv)
 			render_cmdline = true;
 			break;
 		case 'h':
+			usage();
+			return EXIT_SUCCESS;
 		default:
 			return usage();
 		}
diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
index 05d88b20a251fc..ddf32cd641353f 100755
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
 
-- 
2.53.0

