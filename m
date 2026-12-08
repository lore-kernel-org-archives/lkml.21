Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738695;
	b=khHuUCtxKLR7Fuef/wWH5Q0A0r2z/+/bPPlEe39f5bvktuvYihQ7WU8RiFwnrVHvn2eJ
	 qEjP2sXvTcnZSuWzZba4lNQXb0gWazUmGYrUNl18wH4RgX8UkH3vZELnyjqQsSEEC6Fwe
	 BADXAaDvjwqR/AfoZTk0nm4OgtdA2WPqiA2no63j/EMp4Dx1FSRgE5al0bs8UFWCCkZXE
	 8xtkOn1Ca+Lddy55bAf+3APoPXU8ejXV0WBXIBSZZrPL38jatEUuj2bhbmbQFu9c7VzCq
	 s+VlLWbSGMom2hnzPn1s0UKCEA5SFF0v0fPecb8tqFLXVnQ2q+Au1QMJo3Y4owkzf6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738695;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qsZZGPfDDb4P/4ReMRwtRjBxXPd8rKDWwAXHKKlweRA=;
	b=ESL8MSV8X4DKCxAPkyZORgcwXmGa8pKnb5D/JwYKcdsJv3rGoRkJl9bjcBVV56HtEaF5
	 MGHdGedNcyv8rpwnYmd6fbu849atdxWFX+qjHLE4UCJPbGQ/l/XxPvdDnVd3W3bLc3zo8
	 bSfI2iGeDX1EWC9NxM7HEqVuS21/iSBCZznwBx22tye6R8O/kGY2NNkuUm+puJlPsZSG4
	 5VGbJyYz1eB/+eFKUU4pHwUB6uUVk48LT85o4+8RQLCoy3RiOaCiFa4c1OSDN4+1/TcNy
	 OhINoOuxGTrJLd9CRFcHn0B6QNSEj14jl7EYbfmqC2te+ND2lBgg7HMV+kHsxA9OH5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EsrLjrrN;
	arc=none smtp.remote-ip=95.215.58.213
Received: from mta1.migadu.com (out-213.mta1.migadu.com [95.215.58.213])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF128606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF128606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EsrLjrrN
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YnZsemh9Ge+OGLloKaDMd91qpbSIUmDhPvd5ySj9/XA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796738692; v=1; x=1797343492;
 b=EsrLjrrNbf46rAPHiO4jHJIO/Nmz9JOamul1D2yssQTKuFWK6DxK8mJcXF6bvBvjDi/YiADd
 OHBnEQCItQe+6Ct9gmYQHlsIieDg0qwxzsva95pTWzKLj452XCZri2TAdaTyzXc5nmyO+uXAUYF
 rpafYBEFQFfHws4Z7sMN7qnA=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 762b5b461a1ddf1d;
	Tue, 08 Dec 2026 14:04:52 +0000
X-Mizu-Trace-ID: 762b5b461a1ddf1d
X-Migadu-Flow: FLOW_OUT
From: xiongwei.song@linux.dev
To: alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	wy@wyuan.org,
	boqun@kernel.org
Cc: corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	paulmck@kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xiongwei Song <xiongwei.song@linux.dev>
Subject: [PATCH v4 1/2] docs/zh_CN: Add RCU/index.rst translation
Date: Tue,  8 Dec 2026 22:03:47 +0800
Message-ID: <20261208140348.8057-2-xiongwei.song@linux.dev>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261208140348.8057-1-xiongwei.song@linux.dev>
References: <20261208140348.8057-1-xiongwei.song@linux.dev>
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

From: Xiongwei Song <xiongwei.song@linux.dev>

Translate .../RCU/index.rst into Chinese and update subsystem-apis.rst

Update the translation through commit b3eb16109ae1
("doc: Update stallwarn.rst based on RCU Tasks Trace as SRCU")

Signed-off-by: Xiongwei Song <xiongwei.song@linux.dev>
---
 .../translations/zh_CN/RCU/index.rst          | 43 +++++++++++++++++++
 .../translations/zh_CN/subsystem-apis.rst     |  1 +
 2 files changed, 44 insertions(+)
 create mode 100644 Documentation/translations/zh_CN/RCU/index.rst

diff --git a/Documentation/translations/zh_CN/RCU/index.rst b/Documentation/translations/zh_CN/RCU/index.rst
new file mode 100644
index 000000000000..6e4fc7919b82
--- /dev/null
+++ b/Documentation/translations/zh_CN/RCU/index.rst
@@ -0,0 +1,43 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _zh_cn_rcu_handbook:
+
+.. include:: ../disclaimer-zh_CN.rst
+
+:Original: Documentation/RCU/index.rst
+
+============
+RCU Handbook
+============
+
+.. toctree::
+   :maxdepth: 2
+
+TODOLIST:
+
+* checklist
+* lockdep
+* lockdep-splat
+* rcubarrier
+* rcu_dereference
+* whatisRCU
+* rcu
+* rculist_nulls
+* rcuref
+* torture
+* stallwarn
+* listRCU
+* NMI-RCU
+* UP
+
+* Design/Memory-Ordering/Tree-RCU-Memory-Ordering
+* Design/Expedited-Grace-Periods/Expedited-Grace-Periods
+* Design/Requirements/Requirements
+* Design/Data-Structures/Data-Structures
+
+.. only::  subproject and html
+
+   Indices
+   =======
+
+   * :ref:`genindex`
diff --git a/Documentation/translations/zh_CN/subsystem-apis.rst b/Documentation/translations/zh_CN/subsystem-apis.rst
index b52e1feb0167..4488a97934ec 100644
--- a/Documentation/translations/zh_CN/subsystem-apis.rst
+++ b/Documentation/translations/zh_CN/subsystem-apis.rst
@@ -29,6 +29,7 @@
    power/index
    scheduler/index
    locking/index
+   RCU/index
 
 TODOList:
 
-- 
2.52.0

