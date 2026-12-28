Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462856;
	b=cs+9uTJEXwaCzrCAx6EC4ZhpCXvKs8J3eOSXntE22/mGm0Mo4iZcS8pmiVBGj5DAkjbS
	 Ajn+RDaYqDLw8uo8LQ9cdZKmT8H98NGiLeUwbCyFD08zcMwRsK4KpgLGM3E5TH+A0mE4k
	 zKLmWF302+Gay5T5e8c4XNcRf2BDb2Mni7Y6t2A7x1jpneT+Mmvbgze1SKMgnxnhOkbbt
	 OBwUmV7jrsDPqbBrk9B27PbxkUqte1TQjoWv15bnDd7FNhYSnzA48giXU61q+Vc6AEhJ6
	 /oP1mXAmKuHs7mS1+jUqXh6qSzhG7VpXO/vIHjsEYrTIZA7LsG5RnHHXn9GNC+AD1sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462856;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=rVmc9PqRjEGQjuLrKJ/AeNl7Ymct0q/qwBfJcx4SW78=;
	b=vi3XtZ+eoEp8TQ9rUs39SHpXtMURf40m9oMiZnqGoce8cbB2z+AEU/dCyqyJiFv5Zlh0
	 6n+aBLXTUlSiN4BIXeYqmQHF/fTrT/vxBQ7uArh8ER2WYxQoOdLZa4Vp3VHmdG/ezdHE/
	 WvzGxAdGG3PDcGfYeGjSluYUxYP0VRbgaIbh67s1LMIl0XqygqXGkRNmLwZXTxT5rmsxN
	 u/LiU1o8ixVBUi4sOA9KmheJwfRR2EWpkxU4SgqVn0iVaVIyzH/uHo01XuJF3lTDHnsrd
	 nRoxkifcvo7GeSWj3334m8LRzdL2izbrqVNMLvlgTk6NJ8U4Rj2eJiD9S00V0Nq/U1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SxR7ryww;
	arc=none smtp.remote-ip=91.218.175.58
Received: from out-58.mta0.migadu.com (out-58.mta0.migadu.com [91.218.175.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31479606A691
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31479606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SxR7ryww
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ipfBEaTdhDydTCRihrTtS/ZlM7qwl0CYLkWbLwCT7F0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798462853; v=1; x=1799067653;
 b=SxR7rywwmBhrFcsXEuwXh//RwqeTM1twBDcEPectNk1ZX/ccXpl73cCMtxkjnl4hLzBRTNg6
 LqFfE4wvJXotOl+0/rxit0ubhQIntgbu2ESpUbipQ5oP9zZJ+m/7LVDH6s5n20NHBo4DgXGoWpQ
 0ZZCGW1XljggeZ+IHlzZjbLc=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id aa1b2363f98ead4a;
	Mon, 28 Dec 2026 13:00:53 +0000
X-Mizu-Trace-ID: aa1b2363f98ead4a
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 21:00:41 +0800
From: Weijie Yuan <weijie.yuan@linux.dev>
To: Alex Shi <alexs@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>
Cc: linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 11/38] docs/zh_TW: process: sync development-process.rst with
 the English original
Message-ID: <274960af9a77c5bc04dc4b2d3ab7654a2adfbd0d.1798459083.git.wy@wyuan.org>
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

The translation carried no "update to commit" marker.
commit 2b7703e15a55 ("docs: use toctree :caption: and move
introduction") moved the introductory paragraph above the table of
contents, but the zh_TW file now has that paragraph twice: once above
the toctree, as in the English text, and a second, older copy left below
it in simplified-style characters (軟件, 裏, 瞭解).  A comparison
against the current English text brings it in line with the full current
original:

- drop the stale copy of the introduction below the toctree
- retranslate the introduction and the title with zh_TW terminology
  (內核→核心, 文檔→文件, 社區→社群, 編程→程式設計), and rephrase "in a
  way which is accessible to" instead of the literal "可以訪問"
- wrap the :Original: line and the introduction to keep them within
  80 columns, as in 8.Conclusion.rst

update to commit 2b7703e15a55 ("docs: use toctree :caption: and move
introduction")

Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
Reviewed-by: Weijie Yuan <wy@wyuan.org>
Signed-off-by: Weijie Yuan <wy@wyuan.org>
---
 .../zh_TW/process/development-process.rst            | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/Documentation/translations/zh_TW/process/development-process.rst b/Documentation/translations/zh_TW/process/development-process.rst
index 1d22aa0d3711..906e635cf830 100644
--- a/Documentation/translations/zh_TW/process/development-process.rst
+++ b/Documentation/translations/zh_TW/process/development-process.rst
@@ -2,14 +2,18 @@
 
 .. include:: ../disclaimer-zh_TW.rst
 
-:Original: :ref:`Documentation/process/development-process.rst <development_process_main>`
+:Original: :ref:`Documentation/process/development-process.rst
+           <development_process_main>`
 
 .. _tw_development_process_main:
 
-內核開發過程指南
+核心開發過程指南
 ================
 
-本文檔的目的是幫助開發人員（及其經理）以最小的挫折感與開發社區合作。它試圖記錄這個社區如何以一種不熟悉Linux內核開發（或者實際上是自由軟體開發）的人可以訪問的方式工作。雖然這裡有一些技術資料，但這是一個面向過程的討論，不需要深入了解內核編程就可以理解。
+本文件的目的是幫助開發人員（及其經理）以最少的挫折與開發社群合作。它試圖以
+一種讓不熟悉 Linux 核心開發（或者說，一般的自由軟體開發）的人也能理解的方式，
+記錄這個社群的運作方式。雖然這裡有一些技術內容，但這基本上是一份以流程為主的
+討論，不需要對核心程式設計有深入了解也能讀懂。
 
 .. toctree::
    :caption: 內容
@@ -24,5 +28,3 @@
    6.Followthrough
    7.AdvancedTopics
    8.Conclusion
-
-本文檔的目的是幫助開發人員（及其經理）以最小的挫折感與開發社區合作。它試圖記錄這個社區如何以一種不熟悉Linux內核開發（或者實際上是自由軟件開發）的人可以訪問的方式工作。雖然這裏有一些技術資料，但這是一個面向過程的討論，不需要深入瞭解內核編程就可以理解。
-- 
2.98.0.224.gaa1675211e

