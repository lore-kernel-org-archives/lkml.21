Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.42.244.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424352;
	b=XEMT3aeL8fj5as6NT2XtsxmynoAylUMc6OMzRHewHjI35l8DKDU5o0bH7UnR6Pa9UWIE
	 ieauFp1Es6C87O5Kx/yQkKbhqVmWF+ecSJgmceppJz7jLGlYiGjH7Lo5/7elHvbGG35aO
	 XKfELBwQ4eehYj7xOp1ulAPxjqugRU5xoEjRiyMhcaWUiqslNWP5AmRyvLzt/uB6ER2wI
	 X+LF0Y612Qm3IiFxOJtBhQt836jz03ZXXiIgFldFztyCo4zZTQ0izjFgh90SwSwF3Xu7O
	 YX+jxO4i5t+RUtqJYYOugcbS59MIor+h3jruObs5eG7nanhaS9/jhuZtew8FXgaqgXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424352;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-purgate-ID:
	 X-purgate-type:X-purgate-size:X-Notice:X-purgate:X-purgate:
	 X-pfmilter;
	bh=rlwngxB1yl2l8SLh56jplHiD/5i4bjKA2XxLYdi5Lgs=;
	b=5LadA7+3M0zHYYoHmNTRPwFAiXRVu8CR/Thcg/YCo/ZX55TuLXA1Q1oUmbRRvD4tA0cj
	 gWipciHN/iYYUEv1U2HndQV6lP+D+dyRkToMkZmQLcIu+5gZpDdoFcY4rnWFQhggyzwUt
	 6GqO7eAVybR7F6IO5wmXkHeVYjv6c5jgXe3fPoiD7mHA0qv/iPEh31Se89m3Sp4Y0/duY
	 WCuJyb3srepzgwtlaZyDhRlAD4ViQYxtQBQ5/YmOntjMdF1nRfUSOpGe23mbeczv5a2PN
	 yXzRPp3dEGX7NDlq4MjyF5yjd7Mw5pTh55fMOTb/ZuU2o29SwuSTyZdVYngLS99jRkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=avm.de;
	spf=pass smtp.mailfrom=avm.de;
	dkim=pass header.d=avm.de header.i=@avm.de header.a=rsa-sha256 header.s=mail header.b=YtZTN5g3;
	arc=none smtp.remote-ip=212.42.244.120
Received: from mail.avm.de (mail.avm.de [212.42.244.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE99F606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE99F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=avm.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=avm.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=avm.de header.i=@avm.de header.a=rsa-sha256 header.s=mail header.b=YtZTN5g3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=avm.de; s=mail;
	t=1797424342; bh=L2kzrI3NVh4iq6D4JPdQ0hiEWL0uJ8zBAnC438bdwso=;
	h=Date:From:To:Cc:Subject:From;
	b=YtZTN5g3dyB0Wt6WzV65HOySTDIsZeBFnuOsbN0h077vlyUd0FtP84y82axpylz3L
	 Y2lzQT6DBak6yWIyt36H4V7GnrdapqpaLNDr+f4zMcM1R455Oa9PZMZ8YcOL4d8U3i
	 zpcqvqSXNeJZokZXMiPVpAdP8JQJamH1vyV5N1jw=
Received: from [212.42.244.71] (helo=mail.avm.de)
	by mail.avm.de with ESMTP (eXpurgate 4.57.1)
	(envelope-from <phahn-oss@avm.de>)
	id 6b2284d6-0457-7f0000032729-7f000001b09e-1
	for <multiple-recipients>; Wed, 16 Dec 2026 13:32:22 +0100
Received: from mail-auth.avm.de (dovecot-mx-01.avm.de [212.42.244.71])
	by mail.avm.de (Postfix) with ESMTPS;
	Wed, 16 Dec 2026 13:32:22 +0100 (CET)
Date: Wed, 16 Dec 2026 13:32:17 +0100
From: Philipp Hahn <phahn-oss@avm.de>
To: Andy Whitcroft <apw@canonical.com>, Joe Perches <joe@perches.com>
Cc: Philipp Hahn <phahn-oss@avm.de>, linux-kernel@vger.kernel.org
Subject: [PATCH] checkpatch: Ignore symbolic links
Message-ID: <ayKE0ecvCwkDtnh8@mail-auth.avm.de>
Mail-Followup-To: Andy Whitcroft <apw@canonical.com>,
	Joe Perches <joe@perches.com>, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-purgate-ID: 149429::1797424342-C17F097B-307B8CF7/0/0
X-purgate-type: clean
X-purgate-size: 2471
X-Notice: Whitelisted
X-purgate: This mail is considered clean (visit https://www.eleven.de for further information)
X-purgate: clean
X-pfmilter: host: postfix-mx-01  mail-id: 742D8A0452  external: no

If a commit adds a symbolic link, the target file name is stored as the
content:

> diff --git a/include/dt-bindings/clock/qcom,sm8650-dispcc.h \
>            b/include/dt-bindings/clock/qcom,sm8650-dispcc.h
> new file mode 120000
> index 0000000000000..c0a291188f28f
> --- /dev/null
> +++ b/include/dt-bindings/clock/qcom,sm8650-dispcc.h
> @@ -0,0 +1 @@
> +qcom,sm8550-dispcc.h
> \ No newline at end of file

checkpatch handles this as a normal patch and issues 2 warnings:

> $ scripts/checkpatch.pl --no-summary --terse --show-types \
>   --git v6.11-rc1-1-g99447ef003d19
> …:136: WARNING:SPDX_LICENSE_TAG: Missing or malformed \
>        SPDX-License-Identifier tag in line 1
> …:136: WARNING:MISSING_EOF_NEWLINE: adding a line without newline \
>        at end of file

Detect hunks, which add a symbolic link and ignore their content.

Signed-off-by: Philipp Hahn <phahn-oss@avm.de>
---
Re-sent without any change.

 scripts/checkpatch.pl | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
index 8a7787d228a63..1a875e0d8b084 100755
--- a/scripts/checkpatch.pl
+++ b/scripts/checkpatch.pl
@@ -2692,6 +2692,7 @@ sub process {
 	my $author_sob = '';
 	my $is_patch = 0;
 	my $is_binding_patch = -1;
+	my $is_symlink = 0;
 	my $in_header_lines = $file ? 0 : 1;
 	my $in_commit_log = 0;		#Scanning lines before patch
 	my $has_patch_separator = 0;	#Found a --- line
@@ -2904,6 +2905,7 @@ sub process {
 			$realfile = $1;
 			$realfile =~ s@^([^/]*)/@@ if (!$file);
 			$in_commit_log = 0;
+			$is_symlink = 0;
 			$found_file = 1;
 		} elsif ($line =~ /^\+\+\+\s+(\S+)/) {
 			$realfile = $1;
@@ -3493,6 +3495,9 @@ sub process {
 			     "added, moved or deleted file(s), does MAINTAINERS need updating?\n" . $herecurr);
 		}
 
+# Check for symbolic link
+		$is_symlink = 1 if (!$in_commit_log && ($line =~ /^new file mode\s*120000\s*$/));  # S_IFLNK
+
 # Check for adding new DT bindings not in schema format
 		if (!$in_commit_log &&
 		    ($line =~ /^new file mode\s*\d+\s*$/) &&
@@ -3646,8 +3651,8 @@ sub process {
 			}
 		}
 
-# ignore non-hunk lines and lines being removed
-		next if (!$hunk_line || $line =~ /^-/);
+# ignore non-hunk lines and lines being removed and symbolic links
+		next if (!$hunk_line || $line =~ /^-/ || $is_symlink);
 
 #trailing whitespace
 		if ($line =~ /^\+.*\015/) {
-- 
2.43.0

