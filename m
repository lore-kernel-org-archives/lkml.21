Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862026;
	b=qVmkGx0S3rX8VPGftYIheu8td/mGqhUxx6pUJPDxseeKc6DPpIpatbLT3EboXOPnnx9g
	 0TgwZOb/ymgElA+V74Ahpa98EP110wuiVm3Du360thxPiCD+aun3vj1bJxUEMxi1XWJDt
	 XwLP7qtUocwohcMp4fJ5amnabBdlqApktqNZU94rpNcSskByoP1PAmDAYFBG59uTMnfh9
	 Y0rmaoQhou+NF6IibLIlIDjSw2NfxhyLpP5VUAPwnfo1oALMmdfruF7dcS7V42bCxBq6Y
	 6/flzzmXZhdZcq8KvNUGzer6h3jtcka67DRm8ZexdjOXoq8uTKbZMRvdr97EPJvXhRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862026;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=4rUORbZLCt0M1s0KdsV1yEHyTiCpd2qwbTafCMACh64=;
	b=exmE4c3UvGAdVUgeW+D5xjI0Pp5P9dUDUfAw+7R3JM0zXJP/JjHVovDwZg0Kc6s6taqY
	 X+zpb0ZIOliqrVeIS6/qrdfqtrzOVzr/VMMZaB5TmC+BHZ1yDykbnriGEA3fEHvf7aEl8
	 A3QEe/JwD47GdvkggbAg/oCSSGFs8ouH/rvjzuApGmEtK/SniIGMj2Xi9CwuCZg5I4HXH
	 Bl9SOS0MpVHzLr7DWndP6e7EpG/6Pl9sEgmpvArnZY2exQPJgDbqubWqHGW+gwtqewSrO
	 LEcGltk7+v2F24dGUxqjqlRQeNHFUdADFpkJ3SPscvw+uOSk+iZKN6eU5Z9dTVGXTww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=jjR9ERly;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0F5606A31A;
	Mon, 21 Dec 2026 14:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE0F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=jjR9ERly
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jtKng3zFVz7QqdW;
	Mon, 21 Dec 2026 22:07:03 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797862023;
	bh=udlZCpZZ+SrXJbKQXP9EleBMGFJTQZC0vJxKKKfRZj4=;
	h=Date:From:To:Cc:Subject;
	b=jjR9ERlyP2Lrf45aOVH02ptHJCNxphUA1cnvO3DG1ZTKzPXZxCZHkNTAvKcCWO8EG
	 5j4NBGX7mex1sKq1UZgrfTPAEhC5YU7qtICVHD73zC95khj6qWFbC/lcSgilvKzgX9
	 RbIfsJOd7740bJc5aYcEne6OlLstX8fpuYJTu/aRUw4u0TmUH9ki+Qk+y3xjffWUTs
	 4jsDL0Du29t1z9Jg1IiYjs16l+zI0B4VGWwG2aW9Fe/PHRFGZe+pTlFLsqRKklku5B
	 tfX7Jd8Z41kD3PJv9X1ZK6QEYjst9YCPNcx/XTV8zdTM0DB2mBkZJHps4l1f70x2nU
	 XNDzGQE4mQp3A==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl1.zte.com.cn with SMTP id 6BLE6vMJ069710;
	Mon, 21 Dec 2026 22:06:57 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Mon, 21 Dec 2026 22:07:01 +0800 (CST)
X-Zmail-TransId: 2afa6b2932855ba-fd427
X-Mailer: Zmail v1.0
Message-ID: <202612212207010903d2ABOnVkftzTuVXaOtFR@zte.com.cn>
Date: Mon, 21 Dec 2026 22:07:01 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIHYzXSBkbS12ZXJpdHk6IGNsYXJpZnkgdHJ5X3ZlcmlmeV9pbl90YXNrbGV0IGRlc2NyaXB0aW9u?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BLE6vMJ069710
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Mon, 21 Dec 2026 22:07:03 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B293287.000/4jtKng3zFVz7QqdW

From: Shao Mingyin <shao.mingyin@zte.com.cn>

The description of try_verify_in_tasklet implies that small reads with
cached hashes are always verified in a bottom half. Verification can
also run inline at I/O completion or go directly to the target's
workqueue if the CPU needs to reschedule.

Describe both ways dm-verity can verify data blocks without sleeping.
Explain why a cache miss or a hash mismatch can force a retry on the
target's workqueue.

Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Changes in v3:
- Drop the Workqueue tuning section.
- Explain why verification falls back to the target's workqueue on
  a hash cache miss or when error handling (including FEC) may sleep.

v2: https://lore.kernel.org/all/20261221014744533dQdG6gfVp9dHi8fqFQM-y@zte.com.cn/
v1: https://lore.kernel.org/all/2026121618275562926dldI9YZxdvJ5Ovov1it@zte.com.cn/

Documentation only. Checked the described fallback paths in
drivers/md/dm-verity-target.c on next-20261204 and rendered verity.rst
with rst2html --halt=warning.

OpenAI Codex helped check the review comments against the source,
revise the documentation and commit message, and run the checks.

 Documentation/admin-guide/device-mapper/verity.rst | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/Documentation/admin-guide/device-mapper/verity.rst b/Documentation/admin-guide/device-mapper/verity.rst
index 9e9d4b8157c0..70e6efa9209b 100644
--- a/Documentation/admin-guide/device-mapper/verity.rst
+++ b/Documentation/admin-guide/device-mapper/verity.rst
@@ -169,9 +169,15 @@ root_hash_sig_key_desc <key_description>
     can no longer be turned off.
 
 try_verify_in_tasklet
-    If verity hashes are in cache and the IO size does not exceed the limit,
-    verify data blocks in bottom half instead of workqueue. This option can
-    reduce IO latency. The size limits can be configured via
+    For I/O within the size limit for its priority class, dm-verity may
+    verify data blocks inline at I/O completion or in softirq context.
+    This can reduce latency when the required hash blocks are cached.
+
+    If verification cannot complete without sleeping, dm-verity retries
+    it on the target's workqueue. For example, it may need to read an
+    uncached hash block or handle a hash mismatch, possibly using FEC.
+
+    The size limits can be configured via
     /sys/module/dm_verity/parameters/use_bh_bytes. The four parameters
     correspond to limits for IOPRIO_CLASS_NONE, IOPRIO_CLASS_RT,
     IOPRIO_CLASS_BE and IOPRIO_CLASS_IDLE in turn.

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.43.0
