Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095715;
	b=MBmIq3Twvv2tIYVO2jqmssAKw2e56iivd1aOOch+1Ty+Tcxjq0DA7aXzo8+WGGtNLcqz
	 fdE1HTrNKnGUXuglelIWXWZZLlhGeNhPCNEB/gCD6ATW2l/eo0U9TkDDQ9bD7wI9yK/nN
	 N4jiXZdTRLCVvsttdD39SRotiN7KdgZLWAW/tgLRxLRd6/0BhQwg1xiRYVvTLD7RHac+d
	 lVfTdUHbcSI0M4Xyo1ZxD1tsN2yNnq/AmBGTbunmq8YiWFDmJSJk3LzTpaM1orykv2gUJ
	 H+q2yDvjMuCgV2bUdOH0NLy5o7MUZrMsq+Q88CretfPV2N6FSK4Iep/BzPZ6TUNTuiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095715;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ErxSLjTI7FE9N3DcXTobXsxOlpm8i37spwKX/z0kMHY=;
	b=WIDmRvc11/vtp3aJ32kFKPh0JIu4OjbnSxJMAimdbuWq/XTrE0bQoFDTvb+DDoltJN+3
	 YVBv3Q2OWAJaRbMd/G7R1YluWzyEwcrP+gc3TP6hJA7SFCgw5E2zt2bkYhU29Sb0q48dI
	 7zbaYrgjZ+34x5D/9gfsuFKzZhWzxYFXnJWcTAJW+BRRO50DsjU5q7BYu5eGipqJogDIn
	 ngtKKD74ZrZilA7SGii9XGQrbLVuMedb4excuB8b5xjoBMT/C8Jz7RZy6/5wCsSMGSOrG
	 LahTlUdvLCZWKjtzhr37stA5JlwZwLdimAiK7m95O0mg1ihfIfulvSHpnrpq2UcGD7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=n4iHZN3M;
	arc=none smtp.remote-ip=91.218.175.169
Received: from mta0.migadu.com (out-169.mta0.migadu.com [91.218.175.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7035F606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 03:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7035F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=n4iHZN3M
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Wig4F916w2aEJmo3tlyk8g8KRSqJKBHdWRQBVTeqIMM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796095712; v=1; x=1796700512;
 b=n4iHZN3MBeSxJ9PaAuHyM1T0qg0iBBf1vzIb2pNOpWJx3zbAGw5mCU1vpac5JpvctQyD//H/
 bwi+XpmAcRnDIS+Vsii1BOK/WqrEPiZeoEPgVPBtKrkXAJsHb2vkdXSbnN1K3+wVf/mWJb7hM0T
 Jm+DfKcO83HMHvOrjKxZ/RLg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e91677b989b15657;
	Tue, 01 Dec 2026 03:28:32 +0000
X-Mizu-Trace-ID: e91677b989b15657
X-Migadu-Flow: FLOW_OUT
From: Huiwen He <huiwen.he@linux.dev>
To: linkinjeon@kernel.org
Cc: linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	tj@kernel.org,
	jiangshanlai@gmail.com,
	stefan.chulski@broadcom.com
Subject: [PATCH 3/4] workqueue: export attribute and sysfs setup helpers
Date: Tue,  1 Dec 2026 11:27:47 +0800
Message-ID: <20261201032749.2224354-4-huiwen.he@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201032749.2224354-1-huiwen.he@linux.dev>
References: <20261201032749.2224354-1-huiwen.he@linux.dev>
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

From: Huiwen He <hehuiwen@kylinos.cn>

The workqueue attribute helpers are not available to modules.

Export the allocation, application and release helpers for GPL modules.
Also export workqueue_sysfs_register() so a module can apply attributes
before exposing its queue in sysfs.

Signed-off-by: Huiwen He <hehuiwen@kylinos.cn>
---
 kernel/workqueue.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index a2a441837a9d..f525618afdb5 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -5012,6 +5012,7 @@ void free_workqueue_attrs(struct workqueue_attrs *attrs)
 		kfree(attrs);
 	}
 }
+EXPORT_SYMBOL_GPL(free_workqueue_attrs);
 
 /**
  * alloc_workqueue_attrs - allocate a workqueue_attrs
@@ -5040,6 +5041,7 @@ struct workqueue_attrs *alloc_workqueue_attrs_noprof(void)
 	free_workqueue_attrs(attrs);
 	return NULL;
 }
+EXPORT_SYMBOL_GPL(alloc_workqueue_attrs_noprof);
 
 static void copy_workqueue_attrs(struct workqueue_attrs *to,
 				 const struct workqueue_attrs *from)
@@ -5878,6 +5880,7 @@ int apply_workqueue_attrs(struct workqueue_struct *wq,
 
 	return ret;
 }
+EXPORT_SYMBOL_GPL(apply_workqueue_attrs);
 
 /**
  * unbound_wq_update_pwq - update a pwq slot for CPU hot[un]plug
@@ -8001,6 +8004,7 @@ int workqueue_sysfs_register(struct workqueue_struct *wq)
 	kobject_uevent(&wq_dev->dev.kobj, KOBJ_ADD);
 	return 0;
 }
+EXPORT_SYMBOL_GPL(workqueue_sysfs_register);
 
 /**
  * workqueue_sysfs_unregister - undo workqueue_sysfs_register()
