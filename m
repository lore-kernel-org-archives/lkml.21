Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157652;
	b=txotY17sD0mOzEr3CspVUPgv6gbshoI4DFCKJvAo0E+TJBUVVlN3pmyzewv++PZ4txaW
	 RDCm28iAhrGIkS7miAv8O+p1+xC8cAew6I4WjSKuG+KTLtrSxQN+CDjQ3vqCTPI0jXAbJ
	 BPAOiNzt9vK5iEFOQHn2WvyTJeCqzjVeMBv1DS7fNB4TJTrFOr3HwieO0xy9tmtq5vTMf
	 G5EArPBq+2kdpmwJ3pF70Bhuf9vf5N5cib/wK9V6nDJ2H6KApTCGpqKeCv+TD4CSOm1F/
	 vvquPJlvor7XEODKmr9+FUOGUV9hXlQQO5IyNSGOKMmGN0nX+PxQh8RAPJurJHUSsSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NV3hWz1WlR3JCbNKJCOHfjUxvsn7RQZiPmJXpC/XMOQ=;
	b=BBgXpYqLfAL52V9OwfxMXgIZq6VufP5hP+nwX6Qd8YN9Q38qMSD0bhpNyeHjnZrrLMQ3
	 diRH4nlxL/lBFNInpz5SxEYT73UjUjOLYTWp7hw5O8lX6+Ia4Adu/S/76qJMIOl8Rmxq8
	 jWXw24SQUxrLjJ5ZW0MfNGWduDX+yF7A2jJfLhjx0q4fJrBsQFyOLCZKOIqL/gYPggKW+
	 zu/eoMvo7k7M/69dBp9idYaMlrDD5ZIPgu7lrPjbBUn/sT4ucyN9H4nUz2m2Ng+lJlEY2
	 qadBuqaUMQFeyMwK/EGLRZNCe46m/VJyYL9Ct6v5VzKKZVcPvvmgA7cZzzPy/w5f5cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hNCgD2xL;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D643606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D643606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hNCgD2xL
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3b3bbd46625so690223a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797157652; x=1797762452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NV3hWz1WlR3JCbNKJCOHfjUxvsn7RQZiPmJXpC/XMOQ=;
        b=hNCgD2xLYfGz1rSeVDerEgPohwFLPaK/1maahMRrVxH1vnY0nNLgcgNUeCVp51aRaE
         VsgleIJd5wFppq9bnBW9mzzUFtB5k37h6yPnej0Ay9toPTDfRXyJN6/pu7ngxvhPz4Ll
         PLCShahkVp77DRjJUcaMqD5EEgRQZ8yQD1x2XFMXXwBTjbGSQGFYC6G+aALgyHhusUcE
         cAJeB5eqz2n+6BqU4nx5KDKxNl69yNqrN7IFmWzlourIlHqGyJMfwKnpseCFCVM3p8PX
         yHfJmZ4EXlwLJo4NCtRye8xyx3znCHv3d2iuDsPFEc54eBynayM8ZJLSQx0LiuowsXHD
         2rwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157652; x=1797762452;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NV3hWz1WlR3JCbNKJCOHfjUxvsn7RQZiPmJXpC/XMOQ=;
        b=KDAdJ6mQKWXrVqORPbrzCt7WoU20vjgjWGnfXd86f/IhnyJrSf63V0E+agh3cD1vKU
         Hn/5WjuFC7QBX4QVlb/4AQVfPi8ffEXGbPE+ITT6wSbs+kxEP6TAPnohXdRwi3smNC2J
         9rqwU5P8L2yloOOYwVQ+Fxu2GfByyga0wdz7rV61qSZVRPVvUW86unXdLE8IQMeE3+4H
         PGlFwPoMMZDHY2yFYwkF//fOY0LMNgEfBEnNrspoa+/A/nmBD1MUoCfpO8jQmznKrkHD
         8EuFpokimBpvEXPA310zbuWDCNSFYCDndn/G7GB3vRcL3Og1eEqSPE2SipSLh0EQtilI
         2hsw==
X-Forwarded-Encrypted: i=1; AL+hErFY66sEC8izxGsnfN3V9d+UgDkKUwV3PeFriTg5RTpsKx9yUSwS6MC5ORJsEWCjjVhGDP1Ok9yj1t2Vrbo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWFrEopyEmSCFBOnUOmpkB98NoXheT4vS2y1c2Otw+TRd4rQj3
	q45fT5L5oHejpHBhVx7Cj8PlEDGL2/csy9i5PniIzR6typ9OwaR9aIsKorgJFJ5d
X-Gm-Gg: AZFdTZeP7sXvVnRzb5SBxierLFrebDPk7xIKDMutls451hQxnsYxnY7cIC0HPvKfc1b
	7trsQyQvCdRq3F2w73ccOu3baHcKDaRhfwOwR5j+IzbRu1fzhsH9z/HpN+dJrBADc3rk2tNfLY8
	xKNNgebds8DP2n62PCVKjmFskola54Mq7xHAOgkr5JXGD8goq45yv0T4C4rhqG4Qt6eDEKIg3o9
	iq/jpeOdNp4/h0lm1i/RXl/BCw8+H97CzoRTA2eGiTmoxR+p3MUa0a75MorFyySXSE37vujrjaP
	3aJLJQU9wCuRQaUiUyvHG3+m7OMT6n5m/bVNf0JiU5c5oyEzXG29FvHK5n0Z41F+PEu2elOUqKk
	rPOMS4LHcxSPNaTTd2hjk4KdeNjHqqfIFGIVlg8Y5xla9uOkv0BBzx6I44bLaSJhJt+q991uh+G
	gbU7NH6OPgovDuKn2oUmlX8M/EKA/N0jhsql9sP6QpaOUMH4PjZUqaciyd0LqRS9paV31qRWbf3
	gXyyV2fFvuOzWWcw4cpF1siNFyd9uTu1Q6XbvZlyUvp2yX6ft3yyergAFoJHNWI5221cjbRe/s2
	kbTZpHsEbi2dCWYWcFr6QAwTJ64BJbk7vA4jgFQQixEGh7HxKHa13mV2IZDnOqJEZgEiEIL6oq+
	zKb1eAMjgczzY1pLy2np8d/ybHQ==
X-Received: by 2002:a17:90a:c56:b0:3ac:7116:434a with SMTP id 98e67ed59e1d1-3b8e9fd8a58mr1453593a91.15.1797157651848;
        Sun, 13 Dec 2026 02:27:31 -0800 (PST)
Received: from mac (ec2-43-199-73-243.ap-east-1.compute.amazonaws.com. [43.199.73.243])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf500fccsm11371187a91.12.2026.12.13.02.27.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 02:27:31 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: Tejun Heo <tj@kernel.org>
Cc: Lai Jiangshan <jiangshanlai@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tools/workqueue: filter queues before collecting monitor stats
Date: Sun, 13 Dec 2026 18:27:19 +0800
Message-ID: <20261213102719.34914-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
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

wq_monitor.py walks the pool workqueues and reads their counters before
checking the requested name patterns. When monitoring a small subset of
queues, most of those reads are discarded on every sample.

Read each workqueue name once and apply the filter before collecting its
statistics.

With drgn 0.3.0 on an eight-vCPU arm64 Linux 7.4.0-rc4 QEMU guest,
an exact-name filter matched two of 25 workqueues and reduced counter
reads per sample from 1680 to 128. Over 32 alternating pairs, median
sample CPU time dropped from 1.225 ms to 0.210 ms, with a paired median
reduction of 82.8%. With no filter, both versions read the same counters
and median CPU time was 1.262 ms and 1.267 ms, respectively.

Also verified multiple patterns, no matches, and both output modes.
A simulated drgn comparison checked byte-for-byte output and counters.

AI assistance: OpenAI Codex checked the history, prepared the change,
and wrote and ran the comparison tests.

Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 tools/workqueue/wq_monitor.py | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/tools/workqueue/wq_monitor.py b/tools/workqueue/wq_monitor.py
index 7f47fa398..e3b2b5a63 100644
--- a/tools/workqueue/wq_monitor.py
+++ b/tools/workqueue/wq_monitor.py
@@ -67,8 +67,8 @@ PWQ_STAT_RESCUED        = prog['PWQ_STAT_RESCUED']	# linked work items executed
 PWQ_NR_STATS            = prog['PWQ_NR_STATS']
 
 class WqStats:
-    def __init__(self, wq):
-        self.name = wq.name.string_().decode()
+    def __init__(self, wq, name):
+        self.name = name
         self.unbound = wq.flags & WQ_UNBOUND != 0
         self.mem_reclaim = wq.flags & WQ_MEM_RECLAIM != 0
         self.stats = [0] * PWQ_NR_STATS
@@ -152,9 +152,10 @@ def main():
             print(WqStats.table_header_str())
 
         for wq in list_for_each_entry('struct workqueue_struct', workqueues.address_of_(), 'list'):
-            stats = WqStats(wq)
-            if filter_re and not filter_re.search(stats.name):
+            name = wq.name.string_().decode()
+            if filter_re and not filter_re.search(name):
                 continue
+            stats = WqStats(wq, name)
             if table_fmt:
                 print(stats.table_row_str())
             else:

base-commit: 59b3753f37f6b057704cf6edc5e306f1f4d445a6
-- 
2.50.1 (Apple Git-155)

