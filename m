Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462711;
	b=5XNG9mp6pCAqls+LST/mnb+2sK9xWIq3lxJ2Pe/G3EnMrKKyRfIu3lqx53vWPlXUj918
	 BXNc8RFc7+ApScYs15k+UhZwv46bhiAy53BDBYC36caS+RgALSMr9lHjlpOSHtEjeyKAU
	 QeBwZFCqS/onjYq6FmvXGD/QqTtVOiRopoQGxvRcY7ZsbJ+d18VeOtGg3ug7p9r29ndpS
	 fadm20M7nDbY/eK9jZrj1wmnkmFUG7hvgeqM9djEX42Q0WCY+jpFWvqv2xthBiXvFhPDX
	 hd0fRy186Qly5F1n3WCpEfeOx+hktQBjEStx1sbebh1fvUQ8F+IPurLMpL6GfWXVhvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462711;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=QyI6/nkyfCTe2Fd3v053LIMA6CBiMrckHBKxzrZgqdg=;
	b=e6tQ7I96Xu6uqSRfZOcZyA+nnUa9RXhQz2LAyQ4uQQUOON1V49R7FwqabDjZyjirU90U
	 e14WgufSbxOk2XIHzIbKXHOECeoD+W9fsuqBCMwnrKt0x3YjMnoVqsdIPHELAllsOa8s0
	 3dlpHF8OvtyXLzSWgwyscQOEAnMPYrdmcFkC+2v+rst5Id5Qwr4B4cx3wsR0vq9V/be7e
	 sT17hOQjHUOhsLuvd2rVa4yynNoDtHNEniKi987m6czKN1j/xCLd1A7bduM2AGeJh/50U
	 6JHTmOceECo2HpYVhWoEVLSFAjmj0ojLd/A2hbOzElsgLqJFoHTagU2u2tK6dsyoQOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RaQGS+lH;
	arc=none smtp.remote-ip=91.218.175.1
Received: from out-1.mta0.migadu.com (out-1.mta0.migadu.com [91.218.175.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F03B606A697
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F03B606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RaQGS+lH
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vzyVuGus0AQI0dwdIsFLmy4R96bcKV+GXf79T/sdye4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798462708; v=1; x=1799067508;
 b=RaQGS+lH57ksyzGuLdDOOaEHP1uUKiyC8IQTWdaNuMbAdATeqtgdqO+GaSjJKHg6AbmpHqlu
 yy5zoSZmFYPHqa60AD8Tju/v8+e7GcQfVBS7P9UqKrEvzOcmdIRAP/nCpDHT6S6bbL0LDD1v1FG
 k5p/njCDGPSWjaK0AczCa6hI=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8eb2a8e52b1d7f87;
	Mon, 28 Dec 2026 12:58:28 +0000
X-Mizu-Trace-ID: 8eb2a8e52b1d7f87
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 20:58:23 +0800
From: Weijie Yuan <weijie.yuan@linux.dev>
To: Alex Shi <alexs@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>
Cc: linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 07/38] docs/zh_TW: process: sync 8.Conclusion.rst with the
 English original
Message-ID: <13b1929bbfe8f17c0d4acf312c2450b3455497b3.1798459083.git.wy@wyuan.org>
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

The translation carried no "update to commit" marker.  Its first
paragraph still followed the wording from before
commit 9db370de2780 ("docs: process: remove outdated
submitting-drivers.rst"): it called howto.rst "an important starting
point" and described submitting-patches.rst as "something which all
kernel developers should read", while the English text now simply says
to start with howto.rst and also read submitting-patches.rst.  A
section-by-section comparison against the current English text brings it
in line with the full current original:

- retranslate the opening paragraph to match the current wording, and
  write TeX as in the original
- retranslate the sentence on why the kernel has progressed as quickly
  and as well as it has, which had been rendered as "as fast as before"
- wrap the :Original: line, the cross-references and the LDD3 entry to
  keep them within 80 columns, as in 7.AdvancedTopics.rst and
  5.Posting.rst

update to commit 9db370de2780 ("docs: process: remove outdated
submitting-drivers.rst")

Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
Reviewed-by: Weijie Yuan <wy@wyuan.org>
Signed-off-by: Weijie Yuan <wy@wyuan.org>
---
 .../zh_TW/process/8.Conclusion.rst            | 25 ++++++++++---------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/Documentation/translations/zh_TW/process/8.Conclusion.rst b/Documentation/translations/zh_TW/process/8.Conclusion.rst
index 2436263c6506..e0737d6e83e8 100644
--- a/Documentation/translations/zh_TW/process/8.Conclusion.rst
+++ b/Documentation/translations/zh_TW/process/8.Conclusion.rst
@@ -2,7 +2,8 @@
 
 .. include:: ../disclaimer-zh_TW.rst
 
-:Original: :ref:`Documentation/process/8.Conclusion.rst <development_conclusion>`
+:Original: :ref:`Documentation/process/8.Conclusion.rst
+           <development_conclusion>`
 
 .. _tw_development_conclusion:
 
@@ -10,13 +11,13 @@
 ========
 
 關於Linux核心開發和相關主題的資訊來源很多。首先是在核心原始碼分發中找到的
-文件目錄。頂級
+文件目錄。請從頂層的
 :ref:`Documentation/translations/zh_TW/process/howto.rst <tw_process_howto>`
-文件是一個重要的起點；
-:ref:`Documentation/translations/zh_TW/process/submitting-patches.rst <tw_submittingpatches>`
-也是所有核心開發人員都應該閱讀的內容。許多內部核心API都是使用kerneldoc機制
-記錄的；“make htmldocs”或“make pdfdocs”可用於以HTML或PDF格式產生這些文件
-（儘管某些發行版提供的tex版本會遇到內部限制，無法正確處理文件）。
+開始；也請閱讀
+:ref:`Documentation/translations/zh_TW/process/submitting-patches.rst <tw_submittingpatches>`。
+許多內部核心 API 都是使用 kerneldoc 機制記錄的；“make htmldocs”或“make pdfdocs”
+可用於以 HTML 或 PDF 格式產生這些文件（儘管某些發行版提供的 TeX 版本會遇到內部
+限制，無法正確處理文件）。
 
 不同的網站在各個細節層次上討論核心開發。本文作者想謙虛地建議用 https://lwn.net/
 作為來源；有關許多特定核心主題的資訊可以透過以下網址的 LWN 核心索引找到：
@@ -31,8 +32,8 @@
 
 關於核心開發有很多書：
 
-  《Linux設備驅動程序》第三版（Jonathan Corbet、Alessandro Rubini和Greg Kroah-Hartman）
-  線上版本在 https://lwn.net/Kernel/LDD3/
+  《Linux設備驅動程序》第三版（Jonathan Corbet、Alessandro Rubini和
+  Greg Kroah-Hartman）。線上版本在 https://lwn.net/Kernel/LDD3/ 。
 
   《Linux核心設計與實現》（Robert Love）
 
@@ -54,9 +55,9 @@
 以及您如何參與這個過程。
 
 最後，重要的是參與。任何開源軟體專案都不會超過其貢獻者投入其中的總和。Linux
-核心的發展速度和以前一樣快，因為它得到了大量開發人員的幫助，他們都在努力使它
-變得更好。核心是一個最成功的例子，說明了當成千上萬的人為了一個共同的目標一起
-工作時，可以做出什麼。
+核心之所以能發展得如此迅速、如此良好，是因為有一大群人數驚人的開發人員協助，
+他們都在努力使它變得更好。核心是一個最成功的例子，說明了當成千上萬的人為了一個
+共同的目標一起工作時，可以做出什麼。
 
 不過，核心總是可以從更大的開發人員基礎中獲益。總有更多的工作要做。但是同樣
 重要的是，Linux生態系統中的大多數其他參與者可以透過為核心做出貢獻而受益。
-- 
2.98.0.224.gaa1675211e

