Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.42.244.94
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423151;
	b=uiSbKeQgaDZpGf4dVoH1pBpeJR3Tv1arKtnld6YjRVOtb8leSwuxMMbYH0tVcUPPbsX8
	 KiivoF0w9ru/MrrtiJTaR1g3EBErlIjR+C6Gd7qsNTI5+dC5MP8j2m8HthuyWQTuGxTaB
	 lHnv6AeYylSLawnaQWKsagGvkX5PrUN/8Io5Te4Knp/XdNAsXTwVzR97QGo1fGBSBz2HB
	 18XnSepxuQw4PDHTjaA8anD1xlv5bb03m88gETNuarT95hIelByEHVvT6CanUGqy087++
	 DVwurulZSmERRBTvga+ph04pHT8eSOsKhzteSNHvAz20+Jwz9EzJ82hGcGguy9JzznA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423151;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Organization:Content-Transfer-Encoding:
	 X-purgate-ID:X-purgate-type:X-purgate-size:X-Notice:X-purgate:
	 X-purgate:X-pfmilter;
	bh=a7KBqgkbKq7x0KAe026aPHTdLzNdZBIt3ZOVQfnalAw=;
	b=3IzQRngdQ54WHgaPPUIhvnh9u9FR8Gxk2kha0uLfdqLv71pEuRWyUBjdralfdUwdDc9F
	 ZOoCLW56m5sFF9lJzbac7Jf5p0AgHPSXAQDG3Vewm8fvQTL1/GhUB0ZlCGeYu/39WQ/Ha
	 7GSobPPSbeypxTROkRI7KA/ObLqi4T7Fl9eWewvhh7z3q97od1G2wyXC61RI9q8jLgL1E
	 tUWS1eorlxWjQc8ty3wW8MHq4iHCosLPj8xxujcC2dqdUFEctANKZeLHBkeR3msTuRlb+
	 ClV/5VpwXYh7kpQqm/kh1fqaQeTSwVoDEEvgqsP9N9Y0ozgDGzCai98zf6SSuOGRp2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=avm.de;
	spf=pass smtp.mailfrom=avm.de;
	dkim=pass header.d=avm.de header.i=@avm.de header.a=rsa-sha256 header.s=mail header.b=StMoSgo5;
	arc=none smtp.remote-ip=212.42.244.94
Received: from mail.avm.de (mail.avm.de [212.42.244.94])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D83606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0D83606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=avm.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=avm.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=avm.de header.i=@avm.de header.a=rsa-sha256 header.s=mail header.b=StMoSgo5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=avm.de; s=mail;
	t=1797423140; bh=ULx3AoNMwGbGqfV9IruFK3BpdAkf+T5mO9S3UZPwTC8=;
	h=From:To:Cc:Subject:Date:From;
	b=StMoSgo5YYsrmpHJdMCsSurZtcJpBufpvEOtZL2C8BVQzrSsiRDirHcc3hmAwNnF1
	 GFjvFlWKFUKk1a3h/Jf+AfIvA4b8kT1vkefoQ13WDKhgVv3theCBL3nWLpxhzUdnLs
	 3Y7oJ5jSfLe8H3cgcV/hqA8OF9juspG1tgKw2Uuw=
Received: from [212.42.244.71] (helo=mail.avm.de)
	by mail.avm.de with ESMTP (eXpurgate 4.57.1)
	(envelope-from <p.hahn@avm.de>)
	id 6b228024-bfc2-7f0000032729-7f0000019fe2-1
	for <multiple-recipients>; Wed, 16 Dec 2026 13:12:20 +0100
Received: from mail-auth.avm.de (dovecot-mx-01.avm.de [212.42.244.71])
	by mail.avm.de (Postfix) with ESMTPS;
	Wed, 16 Dec 2026 13:12:20 +0100 (CET)
From: Philipp Hahn <p.hahn@avm.de>
To: Andy Whitcroft <apw@canonical.com>,
	Joe Perches <joe@perches.com>
Cc: Philipp Hahn <phahn-oss@avm.de>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] checkpatch: Lowercase codespell dictionary keys
Date: Wed, 16 Dec 2026 13:11:55 +0100
Message-ID: <901103ce27da46630ec7c760db61df0c9cbddcba.1797417437.git.phahn-oss@avm.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Organization: FRITZ! Technology GmbH, Berlin, Germany
Content-Transfer-Encoding: 8bit
X-purgate-ID: 149429::1797423140-006DD283-CC6097E3/0/0
X-purgate-type: clean
X-purgate-size: 1732
X-Notice: Whitelisted
X-purgate: This mail is considered clean (visit https://www.eleven.de for further information)
X-purgate: clean
X-pfmilter: host: postfix-mx-03  mail-id: 7C64CA050F  external: no

From: Philipp Hahn <phahn-oss@avm.de>

The codespell dictionary contains entries with capitalized misspellings,
e.g. "Celcius->Celsius". These are stored in %spelling_fix as-is, while
the typo regex matches case-insensitively and the lookup is done with
lc($typo). The lookup therefore fails for such entries:

> Use of uninitialized value $typo_fix in ucfirst at scripts/checkpatch.pl line 3576.
> CHECK: 'Celcius' may be misspelled - perhaps ''?

With --fix the misspelled word is even replaced by the empty string.

Lowercase the keys when loading the codespell dictionary, as is already
the case for all entries in scripts/spelling.txt.

Fixes: ebfd7d623753 ("checkpatch: add optional --codespell dictionary to find more typos")
Signed-off-by: Philipp Hahn <phahn-oss@avm.de>
---
The root cause analysis, the fix and the changelog were done with
Claude Code (Opus 5.5) from a short session: I reported the checkpatch
warning, it located the case mismatch between codespell keys and the
lc() lookup, proposed the one-line fix and a reproducer. It verified the
fix with a one-entry codespell dictionary ("Celcius->Celsius") and
against my real codespell dictionary.
I verified the fixed version manually against my original use case.

 scripts/checkpatch.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
index 57a1109cf2f21..8acb682eb7a0c 100755
--- a/scripts/checkpatch.pl
+++ b/scripts/checkpatch.pl
@@ -1003,7 +1003,7 @@ if ($codespell) {
 
 			my ($suspect, $fix) = split(/->/, $line);
 
-			$spelling_fix{$suspect} = $fix;
+			$spelling_fix{lc($suspect)} = $fix;
 		}
 		close($spelling);
 	} else {
-- 
2.43.0

