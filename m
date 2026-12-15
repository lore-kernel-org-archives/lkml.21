Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344726;
	b=HrDa6p22ZlE5X33yK/iMAJaZ0XoG9L6JItf2NUO70tcXxtd5v0b8egWYTduEADkJRRZ8
	 jL7rtoF6IwO3ApWotTKjoW8vI0VCDr1AbcCNV7n/9WS0GTGuiZ8TwdwFbK3WXDhySz9m2
	 EVkax04OAILnnvr1APXxdx+pxn68IbXE2vc2bsETAuFDR3x4ILQ3/108XFPKG0BNYQLXl
	 VkC1YH7jEVFhZHoZfyl6M/V+r+RRg1MgTRGRoezZligteuVwTYkAVPfioa/1mSCVK5H08
	 GRH/3kXcuyNdtgu6Ax7FyJUIGQd3snv5XP+SThAOTyvBMuR/gjl7BQU2TPsvetB/x0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mTRbeW6mgerv4AKRvBWmVxp0RZtlX7EEfQGFTMQA7iY=;
	b=hpmtQ0AHRwp5FBcmhl+cPiBEtk2a/poUFZ+2YoeLnrYXirUkL4X8GizoSprWT9Z2IT1z
	 rE9DU4mTg1Dn3sY6dIvpfd8hY4s3FMyYvgcwYUIqnTj9TF3U4CSmtMEfV3SPkcPFZumFT
	 IYk2JuLilcZ+PuPkaWBpKg0KxJaXvXxXGD9X6Z3D2og3RyAHTjD35uWXlbi3YUQjkqQer
	 MLfMNGthtNLikc+hEzCRTLNr3H6HZYLNQH6pRuLKT0g8vC3KO7tqeFUZAXAp5wp/hspSA
	 woiAGVKCv54a+hqDeCv8ZCTd2KJB66e42hRWd+J4fuWwuCkmvTY9oSBrtqFMLJefeew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZoCNBYqx;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CA2606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0CA2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZoCNBYqx
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so555959f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797344724; x=1797949524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mTRbeW6mgerv4AKRvBWmVxp0RZtlX7EEfQGFTMQA7iY=;
        b=ZoCNBYqxWMPpl1X03h4hsy4yYQVp0lCJj02EnSRvtgybBvPm2OMTM5JjMyRwCHcY3c
         m8CeGdSyhpA1WTDWmNtOQI7r45+kt5gqMnCLceqeyTdGI+WjLJPZjvbMN+mQhfI5TsZd
         S0dKWLywq/i65O+eyjoMMKiM13nwzOOdIyHzqWnhKZekn5iZuhSaLoWti2PSP9Nx3L+3
         mmO2g+cMTlEN64ELV2/JOcquf6TqJMQ95aja/Nw6k/nzulK27diQhRCfwVxPZq68gyEk
         BMzYQNn5llHZ0vvuJA7IF9OePxJL0B+YvHfMRuFtnfS6ZEi9rlkwui17Z/CIMztwNM4f
         c+dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344724; x=1797949524;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mTRbeW6mgerv4AKRvBWmVxp0RZtlX7EEfQGFTMQA7iY=;
        b=GFc7UQWvG1usS5PeIoGjo03kLo4GBVk0yXWRYNoEZyDMvBSxjeuI56x3RbP6qXBN3A
         tIEsi8ri9WXNIEi2vbtvvMUWgYhJDBW/fpbY0jzFTt40Vnu3hJaxFH/npDOS/x1og5+t
         vVTubgFCcUafHwu9Wgxaxe3Awr5XZyS1ZkmaG4di5VQn3kV+GuELCObpuCmBGfC09a1x
         r8+znJ9TRnAZMHEpDlUVN+XgWW8yMy5oeNZB48XKixUdIHT+X9JefhcF0Mnxdd6lSXwi
         GXUxxBJf6jzO4mQk3r14/Cl78/jPhhqXcRmaozppv2ryU0SZdVw5Lr5jRKkRiBgZ36xp
         fZpQ==
X-Forwarded-Encrypted: i=1; AL+hErEiLcjxh7P1jrdge49hOoFTc7N6lQhu1vgLmLxrewsv0HPAk4JMkzFXzWpb4TOi2nbcxNRrlaDVIrmZLDs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyO0kDdRgaGBeNd+G9YdUpfLCZHZs2KrhsGoE7TOFHCAEpjYgL
	d2mQqULpc58Dw2EHj7vpPvO+zMIWWytqedh1rYFLobpnCQMs0NGP1B+qR2F6GUOwpkc=
X-Gm-Gg: AZFdTZctxpb59LDngPczfUhKK8s1togV0LR/Lwpl3s8QBjE6xFqqqbphtWRIV3Thm83
	IRaKhIxo/EetcaY34c1PYxp0KcwNakRFK0Vx1Je3Weuq+IKwh2MpK/qSCUqNg+fW4cRBF6WdQm4
	pCyZ4B7Ap1QuNaSGUPv+5zQAo7mSplIHaJs4byCCljDa2/uYyBwiXy21M2zUuzoKIYFjjzrFqeV
	xrb5WLqDwHiGTf5dMOt7HlVcXz/l5H07QHgiT8peypYxncSveiysXto3CeM5qbeWhiJ3BmFlxWb
	vZdPGC5WB7rGCDOQbiyMsD445gDIrhJuVcpSKHnIemue2ry8jC2S2tZTIsXv5SFwEvYUP690jNF
	zgmqA1t+qqrT2K2VTqsGO6O/0O22l9eHCnCUWlxYRncnbAHUKsaE38W5D+fv58Bbk9jtasvJGYd
	4SvZwL0p4VP2Rt/2xwQgojjR2nTYDt/tYWLwqahLnqzU2Lz9yVKT6h/+/SckeP52zX/1zi48JaP
	dWneFSZzjn+IgYQQWtWUYzdpg2G9jNPBZbVMJVPiq+qKZmINXo8xugjB1OjmGy9zYZPhMRI2UiJ
	bUpi6CEFSoXuewbtuhK3iHjfDjF+1sx1dqE1SIG9wLITpyd0Zq4bNW7ULw==
X-Received: by 2002:a05:6000:40cd:b0:4df:5f43:cdec with SMTP id ffacd0b85a97d-4e5590ce6camr16553687f8f.55.1797344723890;
        Tue, 15 Dec 2026 06:25:23 -0800 (PST)
Received: from localhost.localdomain ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f2952fcsm3831971f8f.49.2026.12.15.06.25.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:25:23 -0800 (PST)
From: Petr Pavlu <petr.pavlu@suse.com>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Aaron Tomlin <atomlin@atomlin.com>,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] selftests: kmod: Remove the kmod binary and version checks
Date: Tue, 15 Dec 2026 15:24:46 +0100
Message-ID: <20261215142518.11252-1-petr.pavlu@suse.com>
X-Mailer: git-send-email 2.56.1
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

The kmod selftest checks that the kmod utility is present and that its
version is 20 or higher. The version is parsed using
"kmod --version | awk '{print $3}'". However, "kmod --version" prints two
lines: the kmod version and a list of compiled-in features. Because awk
prints the third field of every line, the result also includes a spurious
feature if more than two are reported. The version comparison then fails
with:

  ./kmod.sh: line 119: [[: 34.4
  +ZLIB: arithmetic syntax error: invalid arithmetic operator (error token is ".4
  +ZLIB")

The version parsing could be easily fixed, but kmod 20 was released back in
2015, so the check is no longer very useful. Checking for the kmod binary
itself is then unnecessary as well because the test only invokes modprobe.
Therefore, remove both checks.

Signed-off-by: Petr Pavlu <petr.pavlu@suse.com>
---
 tools/testing/selftests/kmod/kmod.sh | 19 -------------------
 1 file changed, 19 deletions(-)

diff --git a/tools/testing/selftests/kmod/kmod.sh b/tools/testing/selftests/kmod/kmod.sh
index 7189715d7960..77b6b1ce14a2 100755
--- a/tools/testing/selftests/kmod/kmod.sh
+++ b/tools/testing/selftests/kmod/kmod.sh
@@ -104,25 +104,6 @@ test_reqs()
 		exit $ksft_skip
 	fi
 
-	if ! which kmod 2> /dev/null > /dev/null; then
-		echo "$0: You need kmod installed" >&2
-		exit $ksft_skip
-	fi
-
-	# kmod 19 has a bad bug where it returns 0 when modprobe
-	# gets called *even* if the module was not loaded due to
-	# some bad heuristics. For details see:
-	#
-	# A work around is possible in-kernel but its rather
-	# complex.
-	KMOD_VERSION=$(kmod --version | awk '{print $3}')
-	if [[ $KMOD_VERSION  -le 19 ]]; then
-		echo "$0: You need at least kmod 20" >&2
-		echo "kmod <= 19 is buggy, for details see:" >&2
-		echo "https://git.kernel.org/cgit/utils/kernel/kmod/kmod.git/commit/libkmod/libkmod-module.c?id=fd44a98ae2eb5eb32161088954ab21e58e19dfc4" >&2
-		exit $ksft_skip
-	fi
-
 	uid=$(id -u)
 	if [ $uid -ne 0 ]; then
 		echo $msg must be run as root >&2

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

