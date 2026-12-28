Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463231;
	b=c3+/dMqxci9WIwbgsDrLiV7GxgZ1nkbUBrV35FUTw5wKV9jo5HgWz0u4sFn0EPBK8oYm
	 IJAmceAuGBIr04RdMyS4AsO1i/RtuiFRD7SlAXmRNyx1NCm3xZGTPrdXo4wEi6CTOrJKi
	 xy927EazUsqX8vuetVv7PDSXL17QAVzWn+0XmF/VQZL2mTpvmQm0gi+a+3bzJL+YXWMm3
	 1wQMHsHgF25aJ+4EVpWggIeIqUeQpBxVfBO6sI4Sj0vf2m82bZMDfC/CVZndLO1hk2qeI
	 geRNRDuyCbV+qLigolgdQzGnh0cG7KC0t381hn0vg16c5vrm75KhQMXH/hi/wJKcVrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463231;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=NEt+2+Pk1LptokhUrXIujXtFyJ0gipxq6exbXrpM1vo=;
	b=GSa7WhO/eXFcDvIOrYKsdoC/D5s4ApBqrIchvprZniSJv0FcAIkRt7UEx+GU3JzPqBgn
	 qY4+asaLpb4+yBRIXqjWg37lN1eo7Heg9nc0rpmH36jYk71y1Qd7QryuGL+jP1wqujuXA
	 kcJvRn4WG6I5zfWB+eclxgEc5ntBwkSIs7onmCKRrZ4BT1GXqAxcWaqFS/njEeIy6oUbp
	 coCbngoqpDCNiu7rN99AA49//4rePdqGKp7bd6UZ3DEoVnhT6Bf7yOjtJlGIjYAObQjTx
	 CdUWGKbV2e/8imLhu/8bZJ4KBwy0Y16iZNcbNj1d6xI0JMpZqDgYWo9oRo7/knFtK2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vch7eT7X;
	arc=none smtp.remote-ip=95.215.58.80
Received: from out-80.mta1.migadu.com (out-80.mta1.migadu.com [95.215.58.80])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00EB9606A697
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00EB9606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vch7eT7X
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mvB6/Ucd6572BhgijMWQgi1x3xjBxG5hk3fLVsLFVPA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798463228; v=1; x=1799068028;
 b=vch7eT7Xx9JmECJVFxaAsTUOq/G99FbGMDln2d2GvZkQz7dK6L8N0bnaG20f6vwz/7hV9I5S
 FT9UR0HnLWFyWSXqs6/Ijz7oL0UZV40qk3IJnOR49+Tz7HbLtOuaXtx/q8F1muxf3RSMM+omw20
 Y1u5uxu+irUKOKZApoCCiU3g=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 32df8b2e41c670c0;
	Mon, 28 Dec 2026 13:07:08 +0000
X-Mizu-Trace-ID: 32df8b2e41c670c0
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 21:06:59 +0800
From: Weijie Yuan <weijie.yuan@linux.dev>
To: Alex Shi <alexs@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>
Cc: linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 34/38] docs/zh_TW: process: add maintainer-handbooks.rst
 translation
Message-ID: <39173c8cef9b91f1d7cea725eaac624c88aa5b0a.1798459083.git.wy@wyuan.org>
References: <cover.1798459083.git.wy@wyuan.org>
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
In-Reply-To: <cover.1798459083.git.wy@wyuan.org>

From: Chen-Yu Yeh <chenyou910331@gmail.com>

Translate Documentation/process/maintainer-handbooks.rst into
Traditional Chinese from the current English text.  The
maintainers-profile-toc directive is kept as is, as in the it_IT and
pt_BR translations, so the list of subsystem profiles is generated
from MAINTAINERS.  There is no zh_CN translation of this file to
consult.

List the new file in the toctree of process/index.rst, under
"Maintainer information" as in the English index, and drop it from the
TODOList.

update to commit bda185c30593 ("docs: maintainers_include: Only show
main entry for profiles")

Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
Reviewed-by: Weijie Yuan <wy@wyuan.org>
[Weijie Yuan: link the patch submission guide to the new zh_TW handbook index]
Signed-off-by: Weijie Yuan <wy@wyuan.org>
---
 .../translations/zh_TW/process/index.rst      |  6 +++++-
 .../zh_TW/process/maintainer-handbooks.rst    | 20 +++++++++++++++++++
 .../zh_TW/process/submitting-patches.rst      |  2 +-
 3 files changed, 26 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/translations/zh_TW/process/maintainer-handbooks.rst

diff --git a/Documentation/translations/zh_TW/process/index.rst b/Documentation/translations/zh_TW/process/index.rst
index 8c558bbf30e4..a4ae46350636 100644
--- a/Documentation/translations/zh_TW/process/index.rst
+++ b/Documentation/translations/zh_TW/process/index.rst
@@ -103,9 +103,13 @@ TODOList:
 
 如何找到會接受你補丁的人。
 
+.. toctree::
+   :maxdepth: 1
+
+   maintainer-handbooks
+
 TODOList:
 
-* maintainer-handbooks
 * maintainers
 
 其他材料
diff --git a/Documentation/translations/zh_TW/process/maintainer-handbooks.rst b/Documentation/translations/zh_TW/process/maintainer-handbooks.rst
new file mode 100644
index 000000000000..1a159fccdbd1
--- /dev/null
+++ b/Documentation/translations/zh_TW/process/maintainer-handbooks.rst
@@ -0,0 +1,20 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. include:: ../disclaimer-zh_TW.rst
+
+:Original: Documentation/process/maintainer-handbooks.rst
+
+子系統與維護者樹特定的開發流程說明
+==================================
+
+本文件的目的是提供子系統特定的資訊，作為一般開發流程手冊
+:ref:`Documentation/translations/zh_TW/process <tw_development_process_main>` 的補充。
+
+對開發者而言，下面列出了所有已知的子系統特定指南。如果你要貢獻的子系統
+沒有在這裡列出指南，可以就
+Documentation/maintainer/maintainer-entry-profile.rst 中提出的問題尋求釐清。
+
+對維護者而言，如果投稿經常忽略某些特定的提交標準，可以考慮把額外的要求與
+期望寫成文件。請參閱 Documentation/maintainer/maintainer-entry-profile.rst。
+
+.. maintainers-profile-toc::
diff --git a/Documentation/translations/zh_TW/process/submitting-patches.rst b/Documentation/translations/zh_TW/process/submitting-patches.rst
index c394c3bc92f5..2d72b84e07b1 100644
--- a/Documentation/translations/zh_TW/process/submitting-patches.rst
+++ b/Documentation/translations/zh_TW/process/submitting-patches.rst
@@ -23,7 +23,7 @@ Documentation/devicetree/bindings/submitting-patches.rst 。
 如何使用它，這將使您作為核心開發人員的生活變得更加輕鬆。
 
 部分子系統和維護人員的樹有一些關於其工作流程和要求的額外資訊，請參閱
-Documentation/process/maintainer-handbooks.rst 。
+Documentation/translations/zh_TW/process/maintainer-handbooks.rst。
 
 獲取目前的原始程式碼樹
 ----------------------
-- 
2.98.0.224.gaa1675211e

