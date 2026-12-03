Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796266555;
	b=IBOU9dBullbv0kkQDzYrLtHFvNfjGLtev+e1QpIBL94fGf2/+I92Ko23GSL9Zo2GHHwz
	 9g0sS2yi32bCvvzK1/Ie3jbKXP4C4OVl+qIM74003tvo/UrZR/ya9Y+24Eas22LUbWLJ8
	 h8MHPyI8G3vpsP3Srt9g77gkX44mAHjTs6+oVUb58IpatGmZcpXTV45kJqIg0oriWR2i3
	 ISGgXEN4sKpMmbxBl0ssfEMhjozKC9vC9ouV9764RGYP0sHNg67yaXvgT1Q9uAXqSQ60j
	 T3jEsTZgBYeFhQJIh2hS8+doVdHZyaexgexONPtL7eQfkO98TOEzytt3iPHzYxrjERg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796266555;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=cUEGAAjnBUOvaZGp2QZritvn7s8BnO2O/oNhWRZTUVk=;
	b=iKc0MfTM9iUD3S9tTlSq7E86lYvIMBmvGhc7Y8NSc54d9Gi1tdpEOsu0r8+eOXjfLIoR
	 pomcTZFQdfb7fVbY9mFRgzGYtZanRJKmevI5OAjZRo4k2AOuX74ltBV3CgpF23iRgneEV
	 VivhsUoUiKs51Z5r1ZDF0qWGehCNbs4kSxVu8Gv1H+2mZPTZdTeGp5coJnWVtw/8Ogz9o
	 UYu9qVZas2xhjgl4W8LDcveU5H74t2KZIuAWc2arXxgIW1DHloCXz7vPzQtFOOQV5vBEH
	 gCVEx6iPGjZgUSw66pE4B+m/GJVDVDv6nIlN5udxozqU5XQUYzdzX9kJtVNow2XtdDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="Lb/a0pCq";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="u/OWhizS";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E51606A322;
	Thu,  3 Dec 2026 02:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9E51606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Lb/a0pCq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=u/OWhizS
Date: Thu, 03 Dec 2026 02:55:44 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796266546;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cUEGAAjnBUOvaZGp2QZritvn7s8BnO2O/oNhWRZTUVk=;
	b=Lb/a0pCqpGqHZUGR5qJyERn1Y07ToFOKStOH7fnkzbu4CLpRtW9X4mPKLSkXueDNWlsg9W
	Y4y4RHvtaVMk4mPh6I3n6Ajk3wVUabwkEFpGshK+19Ow4oEowycwGwA6nc9P/kDkWkf5Ty
	EWyB1SRMxeO6gkoKb1SUWCTsNHIa+ogNX203w4kIkulpiLaSvyROribeo1d/EVB6MDcA8m
	inQ1vbze6ftLTBAQsxcTq0SXl3HTVaGxtN/0WqfioroyghBD0hYp9mgc1vaJhS36L90uac
	WAoD8CACBi+/YWpB5rMToISropIsChe4xoN3DcHINRwwx77ZGicG/DhBoqko4Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796266546;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cUEGAAjnBUOvaZGp2QZritvn7s8BnO2O/oNhWRZTUVk=;
	b=u/OWhizST1xigEvNATSK4it1K7BYoSVMPyJOk39B7lQdVzgfnKVdaWdwRMuj+wgCDDXDL2
	H4VHaOrl+txf4iDg==
From: "tip-bot2 for Mario Limonciello" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: x86/misc] Documentation/amd-debugging: Update amd-debug-tools URL
Cc: Mario Limonciello <mario.limonciello@amd.com>,
 "Borislav Petkov (AMD)" <bp@alien8.de>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261119-master-v2-1-00c5a7d76ef1@amd.com>
References: <20261119-master-v2-1-00c5a7d76ef1@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179626654449.1190409.8243691563453168699.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/misc branch of tip:

Commit-ID:     8ef08ee1b5d1ad2ccbeaf50e12265c2a04915903
Gitweb:        https://git.kernel.org/tip/8ef08ee1b5d1ad2ccbeaf50e12265c2a049=
15903
Author:        Mario Limonciello <mario.limonciello@amd.com>
AuthorDate:    Thu, 19 Nov 2026 12:35:47 -06:00
Committer:     Borislav Petkov (AMD) <bp@alien8.de>
CommitterDate: Wed, 02 Dec 2026 18:53:37 -08:00

Documentation/amd-debugging: Update amd-debug-tools URL

The amd-debug-tools project has moved development from git.kernel.org to
GitHub so that it can take advantage of forge flows that don't exist at
git.kernel.org.

* pull requests
* CI
* automated PyPi releases

Update the link in the s2idle debugging tool section to point at the new
location.

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Link: https://patch.msgid.link/20261119-master-v2-1-00c5a7d76ef1@amd.com
---
 Documentation/arch/x86/amd-debugging.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/arch/x86/amd-debugging.rst b/Documentation/arch/x8=
6/amd-debugging.rst
index 3176a12..6ebb3c8 100644
--- a/Documentation/arch/x86/amd-debugging.rst
+++ b/Documentation/arch/x86/amd-debugging.rst
@@ -42,7 +42,7 @@ s2idle debugging tool
=20
 As there are a lot of places that problems can occur, a debugging tool has b=
een
 created at
-`amd-debug-tools <https://git.kernel.org/pub/scm/linux/kernel/git/superm1/am=
d-debug-tools.git/about/>`_
+`amd-debug-tools <https://github.com/rocm/amd-debug-tools>`_
 that can help test for common problems and offer suggestions.
=20
 If you have an s2idle issue, it's best to start with this and follow instruc=
tions
@@ -321,7 +321,7 @@ Tool assisted Parsing
 ---------------------
 As mentioned above, parsing by hand can be tedious, especially with a lot of
 messages.  To help with this, a tool has been created at
-`amd-debug-tools <https://git.kernel.org/pub/scm/linux/kernel/git/superm1/am=
d-debug-tools.git/about/>`_
+`amd-debug-tools <https://github.com/rocm/amd-debug-tools>`_
 to help parse the messages.
=20
 Random reboot issues
