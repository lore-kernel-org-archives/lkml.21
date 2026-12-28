Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462636;
	b=pfyB9CFC70dhcH2I35IGmvLwiTqUTua2YPxisbdVf8HsHNbhfNtH4AD7kTfc9r5CPuFG
	 QClrELSkNu4yrkuJ0F13HjgNpsCEzE79d2KbflW/JG6jZKVqGGD1D1qUSML5z/SAAIRVn
	 lv7ZUvgNRIh8ie02NHl6xS+DxUctDxO5d9HYvVlbNo437xfuEEgdShqUisPYuZiR1R5O8
	 2lmLnX8YsFqfmG4kQDgopL5BUJj+hn+9ZMSEq6GGAqTZaUqC6lAWjNerW84m94qfE1V1X
	 6AXUIlANHMcvvSS/beBFOH73o3s88ifvqkLvwHi/3vkgFyyFsj4Ix7RuUlsHAZ70Emw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462636;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=MN9/fpll372RqEnMZUIPfks1yptAmHZlh1+pY/w67uU=;
	b=z/whjttomaD/ZZ1CCkUBmwu+NOHEIVbcxkAfyl101DtwAz2s7appKx8wLjCCSXxtT3LW
	 S+KzQoEhr/cbWORSp3bLzKRSnueDnKsWkmqVR6cKc2PY1Ct9aGXSOrUZV0iSKkr/UPToy
	 tmw7hFoeYfYJGnYVdWcMnrVoebZlPR27jWrSGSOx7eZemeA20BGBzU9NlBsA9tCxbDKRd
	 UTlkRYjJrtnDY9YQU/y1Ra9D9jdwc3rwBxFCQ9XtEK7lWgwZQrqw7IQbWqgdUhZA/UQRr
	 C0HlNKCYS4i1UbMEG4e/HyVU8ZUA7ys/Ewc0e9lP8H2G1RzF2pVQbNleErDCqaurIVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=l9GsncGt;
	arc=none smtp.remote-ip=95.215.58.91
Received: from out-91.mta1.migadu.com (out-91.mta1.migadu.com [95.215.58.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D43D606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D43D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=l9GsncGt
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=l4Y+8CPwsV5ISzsYOj8xi4hNkdykROkLH2qVY9pri80=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798462633; v=1; x=1799067433;
 b=l9GsncGt8lrip4+1j4Yn6riiaJ0TaLsqhrN+rnXZjyzscCvxJOnMOcFq4QC+MX/7tN/nyxZM
 r8FmMndXne9xdG0kH21qwSs7rQg3oZCkIFzl2zT2eZ7ICFilP/+var+MLTffifLydTS6eYFCxk6
 276xAp+0NsSNPxXPPw8+Fhwo=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 74fe51e065a39633;
	Mon, 28 Dec 2026 12:57:13 +0000
X-Mizu-Trace-ID: 74fe51e065a39633
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 20:57:05 +0800
From: Weijie Yuan <weijie.yuan@linux.dev>
To: Alex Shi <alexs@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>
Cc: linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 06/38] docs/zh_TW: process: sync 7.AdvancedTopics.rst with
 the English original
Message-ID: <ae57d584e2fb8b04760c3bd1b6c7cfd53dea4b45.1798459083.git.wy@wyuan.org>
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

The translation was marked as updated to commit 5ce70894f6ca ("Doc:
correct spelling and wording mistakes"), but its content predates
commit 93431e0607e5 ("Replace HTTP links with HTTPS ones:
documentation") and commit 6e55b1cbf05d ("docs: try to encourage
(netdev?) reviewers"): the lwn.net link was still http:// and the
reviewing section lacked the paragraphs added by "docs: try to encourage
(netdev?) reviewers".  A section-by-section comparison against the
current English text brings it in line with the full current original:

- add the _reviews label and the missing reviewing advice: asking
  others to chime in when a discussion stalls, reviews in plain English
  being encouraged even when a Reviewed-by tag is given, and throwing
  in a compliment once in a while
- switch the lwn.net link to https
- capitalize Git where the original now refers to the tool, and fix the
  BitKeeper spelling
- retranslate sentences whose meaning had drifted (pushing changes that
  do not fast-forward, overriding that check, moving work into public
  branches once it is reasonably advanced, ill-advised changes slipping
  in below the review radar)
- keep the Linus quote in its literal block in English and add a
  Chinese translation after it, as in 2.Process.rst
- wrap the :Original: line to keep it within 80 columns, as in
  stable-api-nonsense.rst

update to commit 4a0be1a25d98 ("Documentation: process: Capitalize Git,
Quilt, and Mercurial consistently")

Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
Reviewed-by: Weijie Yuan <wy@wyuan.org>
Signed-off-by: Weijie Yuan <wy@wyuan.org>
---
 .../zh_TW/process/7.AdvancedTopics.rst        | 49 +++++++++++++------
 1 file changed, 34 insertions(+), 15 deletions(-)

diff --git a/Documentation/translations/zh_TW/process/7.AdvancedTopics.rst b/Documentation/translations/zh_TW/process/7.AdvancedTopics.rst
index 392c00213078..026d57204567 100644
--- a/Documentation/translations/zh_TW/process/7.AdvancedTopics.rst
+++ b/Documentation/translations/zh_TW/process/7.AdvancedTopics.rst
@@ -2,7 +2,8 @@
 
 .. include:: ../disclaimer-zh_TW.rst
 
-:Original: :ref:`Documentation/process/7.AdvancedTopics.rst <development_advancedtopics>`
+:Original: :ref:`Documentation/process/7.AdvancedTopics.rst
+           <development_advancedtopics>`
 
 .. _tw_development_advancedtopics:
 
@@ -15,14 +16,14 @@
 使用Git管理補丁
 ---------------
 
-核心使用分散式版本控制始於2002年初，當時Linus首次開始使用專有的Bitkeeper應用
+核心使用分散式版本控制始於2002年初，當時Linus首次開始使用專有的BitKeeper應用
 程式。雖然BitKeeper存在爭議，但它所體現的軟體版本管理方法卻肯定不是。分散式
 版本控制可以立即加速核心開發專案。現在有好幾種自由的BitKeeper替代品。
 但無論好壞，核心專案都已經選擇了Git作為其工具。
 
 使用Git管理補丁可以使開發人員的生活更加輕鬆，尤其是隨著補丁數量的增長。Git也
 有其粗糙的邊角和一定的危險性，它是一個年輕和強大的工具，仍然在其開發人員完善
-中。本文件不會試圖教會讀者如何使用git；這會是個巨長的文件。相反，這裡的重點
+中。本文件不會試圖教會讀者如何使用Git；這會是個巨長的文件。相反，這裡的重點
 將是Git如何特別適合核心開發過程。想要加快用Git速度的開發人員可以在以下網站上
 找到更多資訊：
 
@@ -39,7 +40,7 @@
 快進合併、推拉、遊離頭等。一開始可能有點嚇人，但這些概念不難透過一點學習來
 理解。
 
-使用git產生透過電子郵件提交的補丁是提高速度的一個很好的練習。
+使用Git產生透過電子郵件提交的補丁是提高速度的一個很好的練習。
 
 當您準備好開始建立Git樹供其他人查看時，無疑需要一個可以從中拉取的伺服器。
 如果您有一個可以連上網際網路的系統，那麼使用git-daemon設定這樣的伺服器相對
@@ -50,14 +51,14 @@
 正常的Git工作流程涉及到許多分支的使用。每一條開發線都可以分為單獨的“主題
 分支”，並獨立維護。Git的分支很容易使用，沒有理由不使用它們。而且，在任何
 情況下，您都不應該在任何您打算讓其他人從中拉取的分支中進行開發。應該小心地
-建立公開可用的分支；當開發分支處於完整狀態並已準備好時(而不是之前）才合併
+建立公開可用的分支；當開發分支處於完整狀態並已準備好時（而不是之前）才合併
 開發分支的補丁。
 
 Git提供了一些強大的工具，可以讓您重寫開發歷史。一個不方便的補丁（比如說，
 一個打破二分法的補丁，或者有其他一些明顯的缺陷）可以在適當的位置修復，或者
 完全從歷史中消失。一個補丁系列可以被重寫，就好像它是在今天的主線上寫的一樣，
 即使你已經花了幾個月的時間在寫它。可以透明地將更改從一個分支轉移到另一個
-分支。等等。明智地使用git修改歷史的能力可以幫助建立問題更少的乾淨補丁集。
+分支。等等。明智地使用Git修改歷史的能力可以幫助建立問題更少的乾淨補丁集。
 
 然而，過度使用這種功能可能會導致其他問題，而不僅僅是對建立完美專案歷史的
 簡單癡迷。重寫歷史將重寫該歷史中包含的更改，將經過測試（希望如此）的核心樹
@@ -67,11 +68,11 @@ Git提供了一些強大的工具，可以讓您重寫開發歷史。一個不
 在此後通常被認為是不可變的。
 
 因此，一旦將一組更改推送到公開可用的伺服器上，就不應該重寫這些更改。如果您
-嘗試強制進行無法快進合併的更改（即不共享同一歷史記錄的更改），Git將嘗試強制
-執行此規則。這可能覆蓋檢查，有時甚至需要重寫導出的樹。在樹之間移動變更集以
-避免linux-next中的衝突就是一個例子。但這種行為應該是罕見的。這就是為什麼
-開發應該在私有分支中進行（必要時可以重寫）並且只有在公共分支處於合理的較新
-狀態時才轉移到公共分支中的原因之一。
+嘗試推送無法快進合併的更改（即不共享同一歷史記錄的更改），Git將嘗試強制執行
+此規則。可以覆蓋這項檢查，有時也可能確實需要重寫已導出的樹。在樹之間移動變更
+集以避免linux-next中的衝突就是一個例子。但這種行為應該是罕見的。這就是為什麼
+開發應該在私有分支中進行（必要時可以重寫），並且只有在開發進入相當成熟的狀態
+時才轉移到公共分支中的原因之一。
 
 當主線（或其他一組變更所基於的樹）前進時，很容易與該樹合併以保持領先地位。
 對於一個私有的分支，rebasing 可能是一個很容易跟上另一棵樹的方法，但是一旦
@@ -83,16 +84,21 @@ Git提供了一些強大的工具，可以讓您重寫開發歷史。一個不
 就不必重複相同的工作。
 
 關於Git這樣的工具的一個最大的反覆抱怨是：補丁從一個儲存庫到另一個儲存庫的
-大量移動使得很容易陷入錯誤建議的變更中，這些變更避開審查雷達進入主線。當內
+大量移動使得考慮欠周的變更很容易混入，在審查雷達之下溜進主線。當內
 核開發人員看到這種情況發生時，他們往往會感到不高興；在Git樹上放置未審閱或
 主題外的補丁可能會影響您將來讓樹被拉取的能力。引用Linus的話:
 
 ::
 
-   你可以給我發補丁，但當我從你那裡拉取一個Git補丁時，我需要知道你清楚
-   自己在做什麼，我需要能夠相信事情而 *無需* 手動檢查每個單獨的更改。
+	You can send me patches, but for me to pull a Git patch from you, I
+	need to know that you know what you're doing, and I need to be able
+	to trust things *without* then having to go and check every
+	individual change by hand.
 
-（http://lwn.net/Articles/224135/）。
+（中譯：你可以給我發補丁，但當我從你那裡拉取一個Git補丁時，我需要知道你清楚
+自己在做什麼，我需要能夠相信事情而 *無需* 手動檢查每個單獨的更改。）
+
+(https://lwn.net/Articles/224135/)。
 
 為了避免這種情況，請確保給定分支中的所有補丁都與相關主題緊密相關；“驅動程式
 修復”分支不應更改核心記憶體管理程式碼。而且，最重要的是，不要使用Git樹來繞過
@@ -107,6 +113,8 @@ Git提供了一些強大的工具，可以讓您重寫開發歷史。一個不
 更改。在這方面 git request-pull 命令非常有用；它將按照其他開發人員所期望的
 格式化請求，並檢查以確保您已記得將這些更改推送到公共伺服器。
 
+.. _tw_development_advancedtopics_reviews:
+
 審閱補丁
 --------
 
@@ -121,9 +129,20 @@ Git提供了一些強大的工具，可以讓您重寫開發歷史。一個不
 閱者最好的建議是：把審閱評論當成問題而不是批評。詢問“在這條路徑中如何釋放
 鎖？”總是比說“這裡的鎖是錯誤的”更好。
 
+出現分歧時，另一個有用的技巧是邀請其他人加入討論。如果幾輪交流後討論陷入
+僵局，就請其他審閱者或維護者發表意見。通常，與某位審閱者意見一致的人除非被
+點名，否則往往保持沉默。多人的意見會帶來成倍的分量。
+
 不同的開發人員將從不同的角度審查程式碼。部分人會主要關注程式碼風格以及程式
 碼行是否有尾隨空格。其他人會主要關注補丁作為一個整體實作的變更是否對核心有
 好處。同時也有人會檢查是否存在鎖問題、堆疊使用過度、可能的安全問題、在其他
 地方發現的程式碼重複、足夠的文件、對效能的不利影響、使用者空間ABI更改等。
 所有類型的檢查，只要它們能引導更好的程式碼進入核心，都是受歡迎和值得的。
 
+並沒有嚴格要求一定要使用 ``Reviewed-by`` 這類特定標籤。事實上，即使提供了
+標籤，也鼓勵用淺白的英文寫下審閱意見，這樣資訊量更大，例如：“我看過了這次
+提交的 A、B 和 C 方面，看起來沒有問題。”顯然，某種形式的審閱訊息或回覆是
+必要的，否則維護者根本無從得知審閱者是否看過這個補丁！
+
+最後但同樣重要的是，補丁審閱可能會變成一個專注於指出問題的負面過程。請偶爾
+給予稱讚，特別是對新手！
-- 
2.98.0.224.gaa1675211e

