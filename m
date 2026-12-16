Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416895;
	b=iRmzhaD9RrX6tJ72C4FnvDVpOa68ibGiCv/tLin5pnEvXh5hb1OFKFPKQ66e31Mz2a0D
	 atkOwr3pKS29qlrJDeN62HGMnzPoicKkiztGUM4JJUEMuRcfIFouiOZ6ZuLaEPRBpm12e
	 uUGvB75anWibohRDlyWxKJB/JzgBV+KJ8d4bFci5EdVnHb/NyZ0fbcFa52jlOwIWo4EUf
	 73abRqhrfM9Jkdh5NhRgJe5lHCtUC8JgjcwM5lj6od77Omd6XiR3EqqGoVl7Aqs20WwzI
	 i9PvlmDmAPcYdt/OGCVM2YaVGbiIHW4CEToaM/9Cmwji+NcXSSqVNaotz+zUV0RmDdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416895;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=jHdaxnBZZviIUqjB5lE+Prj8kr+ByXo7q8NfUPAkmx8=;
	b=2sCPgBCpK9TWgy4eaDZhN2d/UZFKqTctA9Ibr0hsD0DMGCbBPRMvr53/QduZpojcFd1u
	 1adaDwz3ooR6Sl2MOkz+1OMAqRKzqAh8IUCsV71jvEJRwz95quF/vH5KRFPWTEwwt1rJn
	 KNlrAS2kVEDdxkrvP6RAJMBWspuhv/kKIFvR+1kIuJBmg/Y9PkaLoYbUTFpWb3s1V07ja
	 lQsU05vqYdA9DFV5F6JTgtWOfr3adOj+Bza4qcoRRYE3YY+P1gtEM7g/EZULSAKsy91wE
	 M9orHRuIPGeUoEWPbOHuzBHstKmaA7hz7e29S3M1hXDD4DILNIFRoQ8hXq/7axi+kKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b="6F/twUst";
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A27A1606A337;
	Wed, 16 Dec 2026 10:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A27A1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=6F/twUst
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jq9993hFKz4x5TB;
	Wed, 16 Dec 2026 18:27:57 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797416877;
	bh=KPxiZgnwS7MRFhZcebWl3DYKWrX/780/ckatJl3vEpI=;
	h=Date:From:To:Cc:Subject;
	b=6F/twUstvD7CtxQnL+9CUrMuudkgDuhYJ/14wHyQn5FJd3Ke5I+/sz9i3mqP/WxRN
	 J0fKgAgfNBMoRNYwPBwvd72CqhVw/62h3k/klyh+KJ7qPVYpFuxjwQj9CC4U5E2jLU
	 93kYuWHyCZlg5RXaririw7R/KYx4EjWrY36WGsup2WSLLKVNnHK2jnUmm7YhnAMDkM
	 n+bfMoRyTGxSkNiinWDbjs0VQjQhsdvwytU9OZLYrvQiNJhL+DO8GKtNlMOzOeK9qM
	 BA3kM5Ss1u0tk0JzULTvUlhD8aEYmeRfwaf0pCpAR9RqUgW1h6PWKbBrtck96aKjVD
	 LVSNDjZCSO6jg==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl2.zte.com.cn with SMTP id 6BGARr6f067691;
	Wed, 16 Dec 2026 18:27:53 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 16 Dec 2026 18:27:55 +0800 (CST)
X-Zmail-TransId: 2afc6b2267ab582-e88e1
X-Mailer: Zmail v1.0
Message-ID: <2026121618275562926dldI9YZxdvJ5Ovov1it@zte.com.cn>
Date: Wed, 16 Dec 2026 18:27:55 +0800 (CST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <dm-devel@lists.linux.dev>, <agk@redhat.com>, <snitzer@kernel.org>,
        <mpatocka@redhat.com>, <bmarzins@redhat.com>
Cc: <sarthakkukreti@google.com>, <ebiggers@kernel.org>, <bgeffon@google.com>,
        <stevensd@chromium.org>, <linux-kernel@vger.kernel.org>,
        <linux-doc@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIXSBkbS12ZXJpdHk6IGRvY3VtZW50IHRoZSBwZXItZGV2aWNlIHZlcmlmaWNhdGlvbiB3b3JrcXVldWU=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BGARr6f067691
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 16 Dec 2026 18:27:57 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2267AD.000/4jq9993hFKz4x5TB

From: Shao Mingyin <shao.mingyin@zte.com.cn>

dm-verity creates its verification workqueue with WQ_SYSFS, so it can be
inspected and tuned through the workqueue sysfs interface.  Document the
workqueue name and the max_active knob, which bounds the number of
in-flight verification work items per CPU and is useful under heavy
concurrent read bursts.

Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
rst2html.py --halt=warning renders the document without warnings;
checkpatch.pl --strict reports no issues.

 Documentation/admin-guide/device-mapper/verity.rst | 23 ++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/Documentation/admin-guide/device-mapper/verity.rst b/Documentation/admin-guide/device-mapper/verity.rst
index 9e9d4b8157c0..a9f20f3ffd3d 100644
--- a/Documentation/admin-guide/device-mapper/verity.rst
+++ b/Documentation/admin-guide/device-mapper/verity.rst
@@ -321,6 +321,29 @@ is available at the cryptsetup project's wiki page
 
   https://gitlab.com/cryptsetup/cryptsetup/wikis/DMVerity
 
+Workqueue tuning
+================
+
+dm-verity verifies hash blocks in a dedicated workqueue named
+``kverityd-<device>-<id>``, where ``<device>`` is the dm device name (for
+example ``dm-0``) and ``<id>`` is a system-wide ID allocated at target
+creation that distinguishes multiple dm-verity targets.  The workqueue is
+created with ``WQ_SYSFS``, so when ``CONFIG_SYSFS`` is enabled the standard
+workqueue attributes are available under ``/sys/bus/workqueue/devices/``::
+
+  # echo 64 > /sys/bus/workqueue/devices/kverityd-dm-0-1/max_active
+  # cat /sys/bus/workqueue/devices/kverityd-dm-0-1/max_active
+  64
+
+``max_active`` bounds the number of in-flight verification work items per
+CPU.  Under heavy concurrent read bursts, verification workers blocked on
+dm-bufio reads or locks can otherwise make the workqueue spawn many worker
+threads.  Lowering ``max_active`` limits that concurrency at the cost of
+less parallelism; raising it allows more outstanding verifications.
+
+The attributes are the standard workqueue ones; see
+Documentation/core-api/workqueue.rst for their semantics.
+
 Status
 ======
 1. V (for Valid) is returned if every check performed so far was valid.
