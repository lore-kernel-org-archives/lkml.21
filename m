Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065835;
	b=Xp8raP2CYqq9A0qLD/6hFWOc5Av4dskOhcqCe6gOBeDEOUJm215gNQ2wR2OT32ctkA8Z
	 8832N6lGNXkIJKz4hmUPP9PJlF62t/5lwYvDBTlHvCHQ5sAWQFv1u/CHQhVUOgM/lmNh7
	 oY60EJyPrtiwYl+5pWktyIYxXLictVN1LO0y1VI8boNBur52Nq4Fme3WIRs2BksSRqDwH
	 XGATPEF3mKL3kxJ2NBdP5urx0IVlms+gNhizi8bqMIzCrTa9yWiXMeiqZ+LOUBJnwfjf5
	 WXyEs/Edrs+Q5GXjEVJ86DWegyNJC89qj20sf9LRo69J4chb04x6LNkg7Xe1w08nO6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065835;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status:X-Rspamd-Server:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=h5M9SDOQGA9Ehx6TEyeHOUxhhRKEDnXaeY4VY4Tnh5E=;
	b=0rJaZO2A0TJo5hsIDLrNr4ItwU0e+1x2hlV0zzw2nLy1awwVZT/gDk9epEyZqosuCe2d
	 gL1k6i4QQGqi3kFIL/+YLVp5dQZQOpym59TWP9iyd7rsyko/ht6DoLJvHzei1i4eFM+SB
	 65Awr+tHHhVQ2WPKvBoz1WjacwQ3dbLXDRzg8SkS3T0dHH9l8yFrzc+ErLAmJcP/vaHUI
	 wThczgdTHK58Qz1a6VweD0B6M3Eipdp7kY8iKbUtcsNVZ0v1f51rPJEUGTBW8OQlj2BIb
	 qmirCoofzGYjYCYR97GPvtZA/i0Ovxnxov8excl+ejSX013kaNF6SA26VOadGbFHbTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=e+SiohkE;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B50F606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B50F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=e+SiohkE
Received: from omf20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E84741C4435;
	Mon, 30 Nov 2026 19:10:32 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf20.hostedemail.com (Postfix) with ESMTPA id 7BA9420025;
	Mon, 30 Nov 2026 19:10:31 +0000 (UTC)
Date: Mon, 30 Nov 2026 14:10:30 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: LKML <linux-kernel@vger.kernel.org>
Cc: John 'Warthog9' Hawley <warthog9@kernel.org>
Subject: [PATCH] ktest.pl: Add total run time to email
Message-ID: <20261130141030.0d955a5b@gandalf.local.home>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 7BA9420025
X-Stat-Signature: si1j7aqmhjxnqfqxbr1zgtmzjbuc4two
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/pBEe3QWSD36HkgJ4RSAChWM4kMyAh2ss=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=h5M9SDOQGA9Ehx6TEyeHOUxhhRKEDnXaeY4VY4Tnh5E=; b=e+SiohkEmPr6Xby2xOugWYnDjrEs9mRSuGOidv1++fQcmPBYKjJy+VaoQtnocRssvraTOPwTwYGWB2ZznwBizVhYHejWFFpVUNkUQqRs6lt2l4P9PJk4/Pj5R2udvy85ezKf5skLaanwNfF51HTsoUVKocHgny+i9Ho7POui5oE=
X-HE-Tag: 1796065831-997992
X-HE-Meta: U2FsdGVkX1++ImPMrWOTNCfa9bDB0phZ7Nr9ZNKTnrCinxqJ3R2oERBb56jX82bFhDcHab6HEqfvmDL1QaFkbEGaJa0XU44b2EGVHEhByOtzDFxf5KecfjU5eRTMTjbY+qGj7SD2k3a8fFihqX/AnESiMTjPXG3fLrpV3ZANli+//KQQigOvhQXKwIuhiDWYIwIx9drbB2Nn+KT1hOydI0TGxG1LnEbB6Nz+V6yCJp1pxnk63aTD0lB5uyiK71IwbxKXKADyuQiC+fqGRf4DMxO19sgGw2vki3sLcJfIscWD+2/MEIqYNm0Y7FkojcZZE59TeWIlYhzZJfV7lwrRAezHQM6kNM8tD/bZOv0gl8xLGVGfdEQxXxSSXmi8yA+7

From: Steven Rostedt <rostedt@goodmis.org>

When ktest finishes, it outputs the total test time. This is useful
information to include in the email so that it is recorded.

Move the "stop time" to just before sending the email (where it currently
is just after) and have the email show the total time as well as
outputting it to the screen.

Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 tools/testing/ktest/ktest.pl | 44 ++++++++++++++++++++++++++----------
 1 file changed, 32 insertions(+), 12 deletions(-)

diff --git a/tools/testing/ktest/ktest.pl b/tools/testing/ktest/ktest.pl
index 66fd98b6b04b..982bf067a721 100755
--- a/tools/testing/ktest/ktest.pl
+++ b/tools/testing/ktest/ktest.pl
@@ -687,9 +687,11 @@ sub get_mandatory_config {
     }
 }
 
-sub show_time {
+sub make_time {
     my ($time) = @_;
 
+    my $t = "";
+
     my $hours = 0;
     my $minutes = 0;
 
@@ -703,19 +705,29 @@ sub show_time {
     }
 
     if ($hours > 0) {
-	doprint "$hours hour";
-	doprint "s" if ($hours > 1);
-	doprint " ";
+	$t .= "$hours hour";
+	$t .= "s" if ($hours > 1);
+	$t .= " ";
     }
 
     if ($minutes > 0) {
-	doprint "$minutes minute";
-	doprint "s" if ($minutes > 1);
-	doprint " ";
+	$t .= "$minutes minute";
+	$t .= "s" if ($minutes > 1);
+	$t .= " ";
     }
 
-    doprint "$time second";
-    doprint "s" if ($time != 1);
+    $t .= "$time second";
+    $t .= "s" if ($time != 1);
+
+    return $t;
+}
+
+sub show_time {
+    my ($time) = @_;
+
+    my $this_time = make_time $time;
+
+    doprint $this_time;
 }
 
 sub print_times {
@@ -1610,11 +1622,14 @@ sub run_post_ktest {
     $post_ktest_done = 1;
 }
 
+my $total_run_time;
+
 sub show_run_time {
     return if (!$start_run_time);
     my $end_run_time = time;
+    $total_run_time = $end_run_time - $start_run_time;
     doprint "\n   Total run time: ";
-    show_time($end_run_time - $start_run_time);
+    show_time($total_run_time);
     doprint "\n";
 }
 
@@ -4355,6 +4370,11 @@ sub do_send_mail {
     print HEAD "To: $mailto\n";
     print HEAD "Subject: $subject\n\n";
     print HEAD "$message\n";
+    if (defined($total_run_time)) {
+	print HEAD "\n   Total run time: ";
+	my $t = make_time $total_run_time;
+	print HEAD "$t\n";
+    }
     close HEAD;
 
     if (!defined($mail_command)) {
@@ -4774,13 +4794,13 @@ if ($opt{"POWEROFF_ON_SUCCESS"}) {
 
 doprint "\n    $successes of $opt{NUM_TESTS} tests were successful\n\n";
 
+show_run_time();
+
 if ($email_when_finished) {
     send_email("KTEST: Your test has finished!",
 	"$successes of $opt{NUM_TESTS} tests started at $script_start_time were successful!");
 }
 
-show_run_time();
-
 if (defined($opt{"LOG_FILE"})) {
     print "\n See $opt{LOG_FILE} for the record of results.\n\n";
     close LOG;
-- 
2.53.0

