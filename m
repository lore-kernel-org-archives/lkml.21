Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462919;
	b=ZLlvir8VSgut0+WcxXV0kRiCptD/pS+hXKDEIBvgh1pcDqZo+95kHEJQyH4z8UtXD5bx
	 x7xpJW/3AJpRDfbdojxWC2t57BrbP966n3ZVKEcqF7vGDGKLygyOwNh4qcGsfRYtfE150
	 nZN25BPkbVcYQVsJRyCVaVUdF9T+fNFwaUbx0EtK8Vx4EWPBHgsOKePLm4rVA7wna+jKo
	 nVhDhwspOyhYT48Qnxog67ec1peEXhxfpEWveLbTowFJJKSTt8zuy+FsAR+8djxHOdcbr
	 0SQj4Rc7hwEI+YgMXBQPRjGHtjD4DoZfd4nZd8yj7FxnhKezxvNgOTLRAgw0iDOYy5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462919;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=4B4fO2jAKpU2jJtfhf6AMg1DcT5H43nSfgJPo1Ojb+A=;
	b=Ak/cgg7shoOAoDp90g+0MnmY8Kh3+BBdhQIECNGTbhiIeFDo3W+MfbWngfv0LMNcoGP5
	 7gFO0F2R51CvLsgIXrrKfJTREf5D7SPp2p95BzOcfMAVsjGj8UiUj7Rv5DZGJUKBjJqOi
	 Ab+jtYecONMlN5d7Y8eVrUZYdScXDRiCJqXyikECAYWPlLPEFdMVQxZrY966mX4pjjbGe
	 DmPGSXHY11Df4tEcVg7dYgHvVW3e7p/5yF+R3gjNLcPG6SL45E8rg0MUiuc6qFhGL43SN
	 lNTX6ipMJWcF1yymsxUlu6uSawwIrqsczCt+qjuSlY06ddXtS7qQjy3H/Uga51jXiiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oYxqKhon;
	arc=none smtp.remote-ip=95.215.58.196
Received: from out-196.mta1.migadu.com (out-196.mta1.migadu.com [95.215.58.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81248606A689
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81248606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oYxqKhon
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=rFUQU1NfwOBnn7Bv1HKlV31ytJok6Jau5nFAPgCC9oQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798462916; v=1; x=1799067716;
 b=oYxqKhonsoWI9hpBEy9NDCNpoKQ6X7OjUPNwWwHyAZzB/nW2H1qz3nOLD6SVIoUr3UBuWk+A
 FOhaw1CNumuExSXuHPGUfyaEKmAMcUjpi/E+wYRu5bXUNm1btvA6b5oGkNDfzU/JzQ5vHovUb2Y
 etuPBl57rAQpa4WYX+cBAVR4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8d1cbbae031208c4;
	Mon, 28 Dec 2026 13:01:56 +0000
X-Mizu-Trace-ID: 8d1cbbae031208c4
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 21:01:46 +0800
From: Weijie Yuan <weijie.yuan@linux.dev>
To: Alex Shi <alexs@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>
Cc: linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 14/38] docs/zh_TW: process: sync
 kernel-enforcement-statement.rst with the English original
Message-ID: <a9b50424e5cb365b6922ee85160d121559174f5e.1798459083.git.wy@wyuan.org>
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

The translation carries no "update to commit" marker.  A comparison
against the current English text shows the content is complete: the
signer list matches all 109 names, including the later additions such as
Arnaldo Carvalho de Melo, Kees Cook and Luis R. Rodriguez.  The prose
was converted from zh_CN and needs the following updates.

- retranslate sentences whose meaning had drifted: the additional
  permissions apply "with respect to any non-defensive assertion of
  rights under the license" (rendered as "as any non-defensive
  assertion"), and the uncertainty to eliminate is "about our
  expectations regarding compliance or enforcement" (rendered as our
  own uncertainty about regulatory compliance)
- rewrite the two quoted GPL-3.0 provisions so that the conditions
  read in order, without the duplicated "reinstated permanently" in
  (b), and use 版權持有人 for "copyright holder" throughout
- localize terminology (內核→核心, 社區→社群, 用戶→使用者, 項目→專案,
  分發→散布, 爲→為), and translate "Except where noted below" as
  such instead of "except as mentioned below"
- wrap the :Original: line to stay within 80 columns and drop the
  blank line at the end of the file

Commit 1c708cdf6c4f ("docs/zh_TW: drop unused enforcement statement
label") already removed the unused label and its byte order mark.

Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
Reviewed-by: Weijie Yuan <wy@wyuan.org>
Signed-off-by: Weijie Yuan <wy@wyuan.org>
---
 .../process/kernel-enforcement-statement.rst  | 57 ++++++++++---------
 1 file changed, 30 insertions(+), 27 deletions(-)

diff --git a/Documentation/translations/zh_TW/process/kernel-enforcement-statement.rst b/Documentation/translations/zh_TW/process/kernel-enforcement-statement.rst
index 45bb50fd1e6a..6c7f6891cde0 100644
--- a/Documentation/translations/zh_TW/process/kernel-enforcement-statement.rst
+++ b/Documentation/translations/zh_TW/process/kernel-enforcement-statement.rst
@@ -2,42 +2,46 @@
 
 .. include:: ../disclaimer-zh_TW.rst
 
-:Original: :ref:`Documentation/process/kernel-enforcement-statement.rst <process_statement_kernel>`
+:Original: :ref:`Documentation/process/kernel-enforcement-statement.rst
+           <process_statement_kernel>`
 
-Linux 內核執行聲明
+Linux 核心執行聲明
 ------------------
 
-作爲Linux內核的開發人員，我們對如何使用我們的軟體以及如何實施軟體許可證有著
-濃厚的興趣。遵守GPL-2.0的互惠共享義務對我們軟體和社區的長期可持續性至關重要。
+作為Linux核心的開發人員，我們對我們的軟體如何被使用，以及我們軟體的許可證
+如何被執行，有著濃厚的興趣。遵守GPL-2.0的互惠共享義務，對我們軟體和社群的
+長期永續發展至關重要。
 
-雖然有權強制執行對我們社區的貢獻中的單獨版權權益，但我們有共同的利益，即確保
-個人強制執行行動的方式有利於我們的社區，不會對我們軟體生態系統的健康和增長
-產生意外的負面影響。爲了阻止無益的執法行動，我們同意代表我們自己和我們版權
-利益的任何繼承人對Linux內核用戶作出以下符合我們開發社區最大利益的承諾:
+雖然對貢獻給我們社群的內容中各自獨立的版權權益，確實有權強制執行，但我們
+共同關心的是，確保個別的執行行動以有利於我們社群的方式進行，而不會對我們
+軟體生態系統的健康與成長造成意料之外的負面影響。為了遏止無益的執行行動，
+我們同意代表我們自己以及我們版權權益的任何繼受者，向Linux核心的使用者作出
+以下承諾，這符合我們開發社群的最大利益：
 
-    儘管有GPL-2.0的終止條款，我們同意，採用以下GPL-3.0條款作爲我們許可證下的
-    附加許可，作爲任何對許可證下權利的非防禦性主張，這符合我們開發社區的最佳
-    利益。
+    儘管有GPL-2.0的終止條款，我們同意，對於依本許可證所提出的任何非防禦性
+    權利主張，採用以下GPL-3.0條款作為我們許可證下的額外許可，這符合我們開發
+    社群的最大利益。
 
-        但是，如果您停止所有違反本許可證的行爲，則您從特定版權持有人處獲得的
-        許可證將被恢復：（a）暫時恢復，除非版權持有人明確並最終終止您的許可證；
-        以及（b）永久恢復, 如果版權持有人未能在你終止違反後60天內以合理方式
-        通知您違反本許可證的行爲，則永久恢復您的許可證。
+        但是，如果您停止所有違反本許可證的行為，則您從特定版權持有人處
+        獲得的授權將會恢復：（a）暫時恢復，除非且直到該版權持有人明確並
+        最終終止您的授權；以及（b）永久恢復，如果該版權持有人未能在您
+        停止違反後60天內，以某種合理方式通知您違反的情事。
 
-        此外，如果版權所有者以某種合理的方式通知您違反了本許可，這是您第一次
-        從該版權所有者處收到違反本許可的通知（對於任何作品），並且您在收到通知
-        後的30天內糾正違規行爲。則您從特定版權所有者處獲得的許可將永久恢復.
+        此外，如果版權持有人以某種合理方式通知您違反的情事，而這是您
+        第一次從該版權持有人處收到違反本許可證的通知（就任何作品而言），
+        並且您在收到通知後30天內糾正違反行為，則您從該特定版權持有人處
+        獲得的授權將永久恢復。
 
-我們提供這些保證的目的是鼓勵更多地使用該軟體。我們希望公司和個人使用、修改和
-分發此軟體。我們希望以公開和透明的方式與用戶合作，以消除我們對法規遵從性或強制
-執行的任何不確定性，這些不確定性可能會限制我們軟體的採用。我們將法律行動視爲
-最後手段，只有在其他社區努力未能解決這一問題時才採取行動。
+我們提供這些保證的目的是鼓勵更多人使用該軟體。我們希望公司和個人使用、修改和
+散布此軟體。我們希望以公開和透明的方式與使用者合作，消除外界對我們在遵循或
+執行許可證方面之期望的任何不確定性，以免這些不確定性限制我們軟體的採用。
+我們將法律行動視為最後手段，只有在社群的其他努力未能解決問題時才會採取。
 
-最後，一旦一個不合規問題得到解決，我們希望用戶會感到歡迎，加入我們爲之努力的
-這個項目。共同努力，我們會更強大。
+最後，一旦不合規的問題得到解決，我們希望該使用者會感到受歡迎，加入我們在這個
+專案上的努力。攜手合作，我們會更強大。
 
-除了下面提到的以外，我們只爲自己說話，而不是爲今天、過去或將來可能爲之工作的
-任何公司說話。
+除下文另有註明者外，我們僅代表自己發言，而非代表我們目前、過去或將來可能任職
+的任何公司。
 
   - Laura Abbott
   - Bjorn Andersson (Linaro)
@@ -148,4 +152,3 @@ Linux 內核執行聲明
   - Wei Yongjun
   - Lv Zheng
   - Marc Zyngier (Arm Ltd)
-
-- 
2.98.0.224.gaa1675211e

