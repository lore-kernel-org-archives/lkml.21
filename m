Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.32.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062514;
	b=pzKbjJhCY3mU9tk6kbd4DWTVwkUPN7sQiQXjAhySiH9KdoOAMhdRFmyHAlrYFKrAA4E5
	 JgLMrk7u6XgUWg2vcrq1e8QF414gwPu24TnlIoA7HUVJFhmqXh/ex+9kSyIq0MIcfGq6j
	 ZL78ytds0spChoryoztIDEWT/4aLg+Qa0+RktUWQcFtfy6KWrIPRBSR9bo53OMfFxPoxa
	 ejm+TKJMLQLdDxmvAnTFB6dZN2XRsh2oBHw5ekLe+Jw4W7zclKqWn935ZeMhpwm/cF+vP
	 o01rYPp0uASjkclYF/PD0dphCYXIzds8p5bKzzeguKCUjhPhu7fu9+HiykV44LXdxZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062514;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=SJdXbPUmDLHET95Bf3/6mS9Y5H+s1Xf4IwhofFZGFzU=;
	b=fLWjx6vaqIEctqyCrpVxUVVOKTSzsKLv59W7z36ZPZNyxqqZIK472OTn5wteBctNY/qD
	 pfc426Wn3/96KOodlwX8ueGAGFThsMTZEoRDv1P1Wd6gnk128cF9zeWo+e8mlViKx6933
	 AiZI7miF2ppijeyjx178ygybEZhqYh7nF/mqAydn1RqMRBRPITCxnKnFRVMa6x9DK8M4r
	 irT9/A07ckVKjyurTihmO1v752d8bWB6klUU/7iJ5SYEbXNem0Fbuck5y6wM6JDbyb+IV
	 AUF+Iuh0oH51nUoPJlok/zDrhQntneDYaUeWO0b0r7OOrUwFec/AmM4wa43HTjqq60Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=nmb+cN5t;
	arc=none smtp.remote-ip=220.197.32.17
Received: from mail-m16.yeah.net (mail-m16.yeah.net [220.197.32.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FC6606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84FC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=nmb+cN5t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=SJ
	dXbPUmDLHET95Bf3/6mS9Y5H+s1Xf4IwhofFZGFzU=; b=nmb+cN5tkAZI59tTJs
	j90cHUo53yghA/MXvsIFNjbq1KH+boRtg6fFD0GQtNl6zE6EfHsWC5yPMj2fz1Rw
	TZlZCBVkZHQAuGSK1iTBWjbF6vdKqSxFr+RI79i9hjSQDJ3DdrJ7tRpTw8YhFOom
	IEphW2N1yTG6vNZy6wzEE3OBY=
Received: from deepin (unknown [])
	by gzsmtp2 (Coremail) with UTF8SMTPA id Ms8vCgBXl9Mh_xxrsZFoBg--.44367S2;
	Sat, 12 Dec 2026 16:00:34 +0800 (CST)
From: Ziran Zhang <zhangcoder@yeah.net>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Nilay Shroff <nilay@linux.ibm.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Jordan R Abrahams-Whitehead <ajordanr@google.com>,
	Marco Elver <elver@google.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
	linux-kernel@vger.kernel.org,
	Ziran Zhang <zhangcoder@yeah.net>
Subject: [PATCH] list: Document hlist_move_list() behavior for non-empty new
Date: Sat, 12 Dec 2026 16:00:30 +0800
Message-ID: <20261212080030.13009-1-zhangcoder@yeah.net>
X-Mailer: git-send-email 2.51.0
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
X-CM-TRANSID:Ms8vCgBXl9Mh_xxrsZFoBg--.44367S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xry7ZryfKFyUAF47Ww15Jwb_yoWkWFbE93
	4fXr48Ca1UXrs2qw4IkF9avw1jgr17XF1UWrn7tw43AFykCa15t3WfG3sxAw17Wan5Cr98
	A3Z5XrWF9r17XjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: x2kd0wpfrgv2o61htxgoqh3/1tbiIQLpqmsc-yKHtwAA36

hlist_move_list() overwrites new->first without checking whether new
already contains entries. If new is not empty, its original entries
are silently discarded.

Document this in the kernel-doc comment to warn callers.

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Ziran Zhang <zhangcoder@yeah.net>
---
Resend with collected review tags.
Link: https://lore.kernel.org/all/949dbee3-36c6-484c-92a4-2d1392609bb8@linux.ibm.com/

 include/linux/list.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/linux/list.h b/include/linux/list.h
index e3753695e..70b35d968 100644
--- a/include/linux/list.h
+++ b/include/linux/list.h
@@ -1166,6 +1166,9 @@ hlist_is_singular_node(struct hlist_node *n, struct hlist_head *h)
  *
  * Move a list from one list head to another. Fixup the pprev
  * reference of the first entry if it exists.
+ *
+ * The caller must ensure @new is empty; otherwise entries already
+ * linked to @new become unreachable from that list head.
  */
 static inline void hlist_move_list(struct hlist_head *old,
 				   struct hlist_head *new)
-- 
2.51.0

