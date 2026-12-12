Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075250;
	b=RUSQqamNo6G3gO8jYL9nr3rgArEiQFbKk1dtsvV+rZAhigLRMqhVxMwHsn2Bi1VKN4ci
	 XlY+JmX8n5Iao06q0lBf7Y9vWrXbV77CBtoCdMkucwp5NRzynrYEsva7/4MPGKhV2vKgR
	 c48L2OFBFYtlj+SCa0kGXbCKD4cimFxHnuojJOno03a6uJcwyM8UAO/FLXzv+lsTuacXI
	 24x639qWaQKO8A9nwTIJV7O6WlRmxIsD1a5fXEJ2HykD4zzDRZ+tsKnK7f+nuVltIayZH
	 r2vxwGGxrhEGxHr6PY0I+1gNG2Jx2iV1ad96VHksYgV4uE6dRlAhHnrIkTGqCOkm2yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qA0e35EMfOCgnIl43rHwnMQqWm0kPwmE3Z9hp9rj/R0=;
	b=K2BN3bpGyZXnSQvK4EayRO+oGF5OU990mBLPY5JC6HUnSVjIDMHgWYDKmPp1dh0ihE+I
	 uswgQQZYuEhTbROseCxyFqlGapfBfVGnoavv6cE8e3jT5hVmvlezoj6TWpTyagOO3bJzf
	 axJsmNWSUzMe9xBD+H5Sr9lDurw7aiPP+l4S8Yt5L5nyX0uQRRO/8wwmla8J0uRueywJp
	 Hf9oLVuFckTF6snqQTXHqmpoeDhvOa77NrGFe0IpVnPtGRgXZqyNqD6dJWBtGZ6q81agW
	 hftl2yiMBA9P+E5F4FQe8Sd/fo4t7WPqraQGZWcg8MmF2cW5rI12c3tGqCTlk3d3IVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=powQig5r;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5451606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5451606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=powQig5r
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c55d3b13b11so166208666b.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797075248; x=1797680048; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qA0e35EMfOCgnIl43rHwnMQqWm0kPwmE3Z9hp9rj/R0=;
        b=powQig5rJ1+X1gOHZi32FfRfDQM51nMXM7/IZHfa9v9p9DJppsNMOJ3iweGTrMCVH9
         Rhpo6YrY1F8kIWAvs8LGwlGnjKjC8BbJDmLSIyFz7I7zReVK+/JenqDEAZDTOZm5GV5B
         WPkoZrOZSX3XKgttfjpqoJARk+t1O7NFonekjtLo8IWp/SI2ZUrShKbAb/JRR+uDW0Rh
         kEo+iTEleufmEJUbqq9iwtUYmJ5VihSQEu1KHaCfq7ECrf6tAmzP18eL5AjOxIN/rT3R
         Mk3xII5RzbHO5ZgY3wZaCmzIf98dcAILi7lf1Oj0bdpTobCxWCTyQjfYKGXgo5YaWDT8
         +bGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797075248; x=1797680048;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qA0e35EMfOCgnIl43rHwnMQqWm0kPwmE3Z9hp9rj/R0=;
        b=StB+o8Lw/llRmxaE21G9qEPwhMiO9cctmEMxvXoun+vXLnLT2Fle9QZIG6MmIqUMKc
         tEynCrNzRQSj5aj35tKuF/9rJYCp4AAraRr7PpAKoZ3jOLAptR1J1DfeNa6RoRPVezol
         V4H9lu8uYJLYONo3p47OL1cZef/adyRH4gCVezG2PyPHK7+Rhax/EzaktYHiNm/2fPv6
         dSeSuWGYDhxj3xlphctfs0Om7PsDzsQgVbJ968YRXbD0cw1jyoUKRuvdrn8WOltIIvAJ
         YG7Wing+I7mAAt1kBzhC2YdrpvIqo1sSN9Ac6hkxgfsZIOQPCYACObP9keYcoJpjHX8O
         VQtA==
X-Forwarded-Encrypted: i=1; AL+hErE+t2HKyMrUH57N/f3x2KE7ZeNPEEwgGB2IbdjRRyNORxBEkFZPb/6JGVm3wL+xgLJlPwo883x5AmwgMAg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHN5QI9JyHjEJBQ+D41PSnuxJB0D5T90QCz2RjqfbBg+6P5A3qW
	pSSJsdFEPdGLPYSJhbW2ieG2iBDQ57sXR/skp7gdMCDOzsVByWBOLyggykTVa7UTfekxFYiM/Nw
	88w==
X-Received: from ejdf4.prod.google.com ([2002:a17:906:844:b0:c32:b659:5925])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:4fc9:b0:c49:bc1f:fe2d
 with SMTP id a640c23a62f3a-c55eddc23d8mr73665366b.28.1797075248089; Sat, 12
 Dec 2026 03:34:08 -0800 (PST)
Date: Sat, 12 Dec 2026 12:33:38 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIABExHWsC/x2MSQqAMAwAvyI5G7DBBf2KeKgx2uBKKyKIf7d4H
 IaZB4J4lQBN8oCXS4PuWwSTJsDObpOgDpGBMioNGUJ2wvNhT3Y46o2r1aW3PCP3lRR5XdBQE8T 68BL9f2679/0A9uL4v2kAAAA=
X-Change-Id: 20261212-checkpatch-fix-mailback-cb7e54952d92
X-Mailer: b4 0.14.3
Message-ID: <20261212-checkpatch-fix-mailback-v1-1-f66fcddc7622@google.com>
Subject: [PATCH] checkpatch: fix --mailback missing SoB/Fixes check
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Joe Perches <joe@perches.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: Andy Whitcroft <apw@canonical.com>, Ingo Molnar <mingo@kernel.org>, linux-kernel@vger.kernel.org, 
	tools@kernel.org, "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

In --mailback mode, checkpatch currently exits early on clean patches
before checking for missing Fixes: and Signed-off-by: trailers (as well
as author sign-off mismatches).

Notably, `b4 prep --check` enables --mailback by default, so the trailer
checks go silently unreported whenever they are the only issue.

Since those diagnostics were already emitted whenever any unrelated
warning or error was present, existing users were not able to rely on
--mailback to suppress them, but could already do so if desired through
`--no-signoff --no-fixes-tag`.

Therefore, defer --mailback early exit until after the trailer checks
unless the input is not a patch. In that case, reuse the pre-existing
--no-patch infrastructure.

Fixes: 8905a67c63ff ("update checkpatch.pl to version 0.12")
Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 scripts/checkpatch.pl | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
index b8b64f720191..3bdd19d39b4a 100755
--- a/scripts/checkpatch.pl
+++ b/scripts/checkpatch.pl
@@ -1298,6 +1298,7 @@ sub git_commit_info {
=20
 $chk_signoff =3D 0 if ($file);
 $chk_fixes_tag =3D 0 if ($file);
+$chk_patch =3D 0 if ($mailback);
=20
 my @rawlines =3D ();
 my @lines =3D ();
@@ -7867,12 +7868,6 @@ sub process {
 		exit(0);
 	}
=20
-	# In mailback mode only produce a report in the negative, for
-	# things that appear to be patches.
-	if ($mailback && ($clean =3D=3D 1 || !$is_patch)) {
-		exit(0);
-	}
-
 	# This is not a patch, and we are in 'no-patch' mode so
 	# just keep quiet.
 	if (!$chk_patch && !$is_patch) {
@@ -7923,6 +7918,11 @@ sub process {
 		}
 	}
=20
+	# In mailback mode only produce a report in the negative.
+	if ($mailback && $clean =3D=3D 1) {
+		exit(0);
+	}
+
 	print report_dump();
 	if ($summary && !($clean =3D=3D 1 && $quiet =3D=3D 1)) {
 		print "$filename " if ($summary_file);

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261212-checkpatch-fix-mailback-cb7e54952d92

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

