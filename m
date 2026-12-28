Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798416197;
	b=rlc3qsyJeoApYNxejUI73cFdeP9JOlyL8pqTSdWJ7kWN8im2a17CpT9/B82NQtC7UrjD
	 MZRC87ClQvQ7U8hZwSYJ3edYn91qU50iP6EYsWpIGPPUl/xJJhT8ggfexPDVZHBkouHNN
	 4J2qz8NfWu39b0VeS4MlBo8gwAyxUbC71ZhEo1wHlBCvV7kOYkyCwN9lcOs1DXH4ro86i
	 QNIMn7pC8h3DrYJhckI1t+CUEU/m6UoK4j0s4381bvOVm+fVg8j74b0lN/eogJYVeNP5g
	 Ry4f83M1gmfti2691bpBrp/uCG2Vy0LEz8eLgBdybJ7P2t6hzLUta5oBFnhyCFxKRYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798416197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=p/RqagLlC0cHaAP7FK1IWYPBBfD6uuR2dQUodcgGGdA=;
	b=C59nIkl7q2iS0zn9+EJ9UfpuLa3cQ5ldf+dwOlkj/dPuikYihBWav03XlZzq4GFRVb4j
	 9q/CQ7Y49AICtyguGfPDPydfvnlEzj0NCmzGM0xb1T1Z1kTjlYsTqgM6y8ZgRa36CZo85
	 3huwfT8F70RwoEN9k20sWA1/bxhhlQMv8hVfB8XyN/GIVFw340nhXGuNa7JF+nLpyRmiU
	 IrDBRiKnf0y7hNFrspsBCyABNrnevLYuv9dMo3Wvpa0Jsd4hNQ4ZWsWEtrWOHjfEPJ1Tu
	 xoMaYZYsQ4iH2Zy/SV26380RQ58gyYSOVlpd3TOUAxs/qNoykxpn1D98mwIuxKGaMWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBhlxN6O;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2ADF606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2ADF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBhlxN6O
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b9c28596b3so892842a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 16:03:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798416196; x=1799020996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p/RqagLlC0cHaAP7FK1IWYPBBfD6uuR2dQUodcgGGdA=;
        b=XBhlxN6OY2ToEiqwf7F6/DmHFwU8xv+7rD1ubFqg1bjDbSySiqwqW2oFhQ/p9BOHnW
         u5mjHdgk5XqWlr8ms7/zZpXykp7oiBR+zzmrr9rnHSqvFFmEhwQ+UbVcBqa0b4rpT8RA
         H816pZw/Xt2gPn2nzgXXKPSltIXll5tCw2FqnbEzwcMU2ztKBkExoFi1smfHLxDBc17c
         pu/2NHOBMkLHVsmtsFmvw9BCRWIX/ZkL9jSaWb5I2JWJ750ITS4n5EsExEL4+h27exbI
         kjvmcNa6O7V9+BzR/6ZSYfW5Cy39PLyeiMKB7Vwbcn2VsBjIXbLneDHPkC5V14Kzzh8r
         ApSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798416196; x=1799020996;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p/RqagLlC0cHaAP7FK1IWYPBBfD6uuR2dQUodcgGGdA=;
        b=dZ30s4PatN3aCzXPjAHihTvWFWlDeVEwnyLngmkyLLvHuKmEl8DhJxE+MOd+hsGnZo
         x5h3SBd5CUvlhDaNEg+QWAEyjOiOCGRwKtMmkhViRROD6x5kKQYEZ2bORhMgolxHS8dj
         H7tpQJXyB492YUsMEKrdF4XvD+5gGyTF3IMo8R3hXVbZ9KMrPNRIeWLCjfrLWjaw9NNt
         ttTYTl3Yyvkv8PU0K8DTh6Zvt24JhswtUIEFRt+3446zeYtwKGaJTbQr7KxmNQt5NQy1
         nlgjgk/rcnbYKjaIWNUHFx4yDEd9Lz+Vjzmp1R+qepEwXLeM/ztBzar6EzNd8esUfbkS
         xxkg==
X-Forwarded-Encrypted: i=1; AL+hErFUYxU90xFAl+CX/QLCjRV5stYfCn263NyULuiyejQBqXOPPmpSp4ImuIHaOC0pojyFVxekRVT+ZLL5wV8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxe/B7PoqzOV5Msnhmt1Jub8Xhyg4CBXOOIfEKkLFXykABPUqF
	1W7UbSRenbD9EumbDkwPxtF44FOk0lYmhJuUU1vuNs8djxa0vEEiEdnv
X-Gm-Gg: AZFdTZcD02N3kNVECkSwlnNhEOo/EGp+wNyBWItUQ0rNIT86uVL8Lu6G3n0cbn7eP/G
	Izf6K/6rLFwgD9wPGAtJ3SY8b+Eeo+PcZ1f8VDZ3/BJIjK0u+3h8WFtUbTrE7ewVpQZNyEk3SEj
	nzYyioElb3iSC31udAQjqix+SHv7y+648k8LRF9scAWrycqh2ncpmDFGU8shTG0mly2UHb+mbXk
	elSWxTG3rXZLsjE81Riz78X4+/H89PWzru2E0uWFLfqCgFdXcFQKzpXF29nMuguFims0inmE/fI
	dNyuy9o+y99t0816LmU2G0u34glne2LIIRDZLOfoKWn6+MP+TiZXi5F2HeRABnYgYqMJtftLHuj
	8/Bhxaz1FloPzG85jDjzLbFhSwqG6El1IG3fZpw6CAf0vtl6Iq52fcwmA0GWdui3mvTyLvGnpZn
	5frny4ZudzdeQNIkIbU2UqUrll2xdjhADox77N4/MOOOz05JD4aLJp7z7Ge47uHYdHX5WFF721d
	eTzF+druYjbBMyXONcSyY4Y7ZGwXEttXOaFme7LEthsxNoLPeBR8dIzKCT9V9oy5O4GLFlrwkAP
	IWIHccnmaiLlU6uErdf7d41qY0Nyvi6WWvMRr18oULBANx+GXaYqHScUDRvDKkhT3a55OWaVkDz
	Mw9BuC9R7oVEGJSThVO+AEbOJ3esbCXRmWjFNvgTgLI+LHzZi6qtq9qUuygCKUs/UC0utRndzFD
	gBW+1T
X-Received: by 2002:a17:90b:4b89:b0:3bb:9904:9a4a with SMTP id 98e67ed59e1d1-3bbbb41af30mr22389366a91.3.1798416195811;
        Sun, 27 Dec 2026 16:03:15 -0800 (PST)
Received: from chenyou.. (112-104-168-131.adsl.dynamic.seed.net.tw. [112.104.168.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm39834478a91.17.2026.12.27.16.03.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:03:15 -0800 (PST)
From: Chen-Yu Yeh <chenyou910331@gmail.com>
To: alexs@kernel.org,
	corbet@lwn.net
Cc: wy@wyuan.org,
	dzm91@hust.edu.cn,
	si.yanteng@linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Chen-Yu Yeh <chenyou910331@gmail.com>
Subject: [PATCH 1/7] docs/zh_TW: process: add botching-up-ioctls.rst translation
Date: Mon, 28 Dec 2026 08:02:53 +0800
Message-ID: <20261228000300.3179771-2-chenyou910331@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228000300.3179771-1-chenyou910331@gmail.com>
References: <20261228000300.3179771-1-chenyou910331@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Translate Documentation/process/botching-up-ioctls.rst into Traditional
Chinese from the current English text.  There is no zh_CN translation
of this file to consult.

The English original has no SPDX line, so use the kernel default
GPL-2.0, as the other zh_TW translations do.

List the new file in the toctree of process/index.rst, after
volatile-considered-harmful as in the English index, and drop it from
the TODOList.

update to commit d56b699d76d1 ("Documentation: Fix typos")

Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
---
 .../zh_TW/process/botching-up-ioctls.rst      | 187 ++++++++++++++++++
 .../translations/zh_TW/process/index.rst      |   2 +-
 2 files changed, 188 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/translations/zh_TW/process/botching-up-ioctls.rst

diff --git a/Documentation/translations/zh_TW/process/botching-up-ioctls.rst b/Documentation/translations/zh_TW/process/botching-up-ioctls.rst
new file mode 100644
index 000000000000..cf9cdc1c2879
--- /dev/null
+++ b/Documentation/translations/zh_TW/process/botching-up-ioctls.rst
@@ -0,0 +1,187 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. include:: ../disclaimer-zh_TW.rst
+
+:Original: Documentation/process/botching-up-ioctls.rst
+
+======================
+（如何避免）搞砸 ioctl
+======================
+
+出處：https://blog.ffwll.ch/2013/11/botching-up-ioctls.html
+
+作者：Daniel Vetter, Copyright © 2013 Intel Corporation
+
+過去幾年，核心圖形駭客得到的一個清楚體悟是：想為完全不同的 GPU 設計一套
+統一的介面，來管理執行單元與記憶體，是徒勞無功的。所以現在每個驅動程式都有
+自己的一組 ioctl，用來配置記憶體、向 GPU 提交工作。這樣很好，因為不會再有
+那種名義上通用、實際上只用過一次的瘋狂介面。但明顯的缺點是，把事情搞砸的
+機會也多了很多。
+
+為了避免一再重犯同樣的錯誤，我把在 drm/i915 驅動程式上搞砸時學到的一些教訓
+寫了下來。其中大多只涉及技術細節，不談大方向的問題，例如命令提交的 ioctl
+究竟該長什麼樣子。這些教訓大概是每個 GPU 驅動程式都得自己學一遍的。
+
+
+先決條件
+--------
+
+先講先決條件。做不到這幾點，你就已經失敗了，因為你將需要加上 32 位元的
+相容層：
+
+ * 只使用固定大小的整數。為了避免和使用者空間的 typedef 衝突，核心有
+   __u32、__s64 這類專用型別。請使用它們。
+
+ * 所有欄位都對齊到其自然大小，並使用明確的填充。32 位元平台不一定會把
+   64 位元的值對齊到 64 位元邊界，但 64 位元平台會。所以我們一律需要填充到
+   自然大小，才能做對。
+
+ * 如果結構包含 64 位元的型別，就把整個結構填充到 64 位元的倍數，否則結構
+   大小在 32 位元與 64 位元上會不同。把結構陣列傳給核心時，或核心會檢查
+   結構大小時（例如 drm core 就會），結構大小不同就會造成麻煩。
+
+ * 指標使用 __u64，在使用者空間那一側和 uintptr_t 互相轉型，在核心裡和
+   void __user * 互相轉型。盡可能不要延後這個轉換，更糟的做法是在程式碼裡
+   一路傳遞原始的 __u64，這會削弱 sparse 這類工具所能提供的檢查。核心裡可以
+   使用 u64_to_user_ptr 巨集，避免整數與指標大小不同的警告。
+
+
+基本功
+------
+
+避開了撰寫相容層的樂趣之後，我們來看看基本的失誤。忽略這些，會讓向後與
+向前相容變得非常痛苦。而且第一次一定會出錯，所以任何介面都一定會有第二版，
+或者至少會有擴充。
+
+ * 讓使用者空間有明確的方法得知某個核心是否支援你的新 ioctl 或 ioctl 擴充。
+   如果你不能指望舊核心會拒絕新的旗標／模式或 ioctl（因為過去這件事就被搞砸
+   過），那你就需要在某處提供驅動程式的功能旗標或修訂版號。
+
+ * 事先規劃好如何用新旗標或在結構尾端加新欄位來擴充 ioctl。drm core 會檢查
+   每次 ioctl 呼叫傳入的大小，並把核心與使用者空間之間不一致的部分補零擴充。
+   這有幫助，但並不是完整的解決方案，因為在舊核心上執行的新使用者空間，不會
+   察覺尾端新加的欄位被忽略了。所以這仍然需要新的驅動程式功能旗標。
+
+ * 檢查所有未使用的欄位、旗標以及所有填充是否為 0，不是的話就拒絕該 ioctl。
+   否則你對未來擴充的美好規劃就會付諸流水，因為一定會有人提交一個在尚未
+   使用的部分裝滿隨機堆疊垃圾的 ioctl 結構。這樣就會把「那些欄位除了垃圾
+   之外永遠不能拿來做別的用途」固定成 ABI。這也是為什麼你必須明確填充所有
+   結構，即使你從來不會把它們放在陣列裡：編譯器可能插入的填充裡可能含有
+   垃圾。
+
+ * 為以上所有情況準備簡單的測試案例。
+
+
+錯誤路徑的樂趣
+--------------
+
+如今 drm 驅動程式已經沒有任何藉口再當個精巧的小型 root 漏洞了。這表示我們
+既需要完整的輸入驗證，也需要穩固的錯誤處理路徑；反正 GPU 終究會在最古怪的
+邊角情況下掛掉：
+
+ * ioctl 必須檢查陣列溢位。一般而言，它也需要檢查整數值的溢位／下溢與限制
+   範圍（clamping）的問題。常見的例子是精靈圖（sprite）的位置值被直接送進
+   硬體，而硬體只有 12 位元左右。這可以正常運作，直到某個古怪的顯示伺服器
+   自己懶得限制範圍，游標就繞回到螢幕的另一邊。
+
+ * 為 ioctl 中每一種輸入驗證失敗的情況準備簡單的測試案例。檢查錯誤碼是否
+   符合你的預期。最後，要確保每個子測試只測試單一一條錯誤路徑，做法是其他
+   部分都提交完全有效的資料。不這樣做的話，較早的檢查可能已經先拒絕了該
+   ioctl，遮蔽了你真正想測試的程式碼路徑，藏住缺陷與回歸。
+
+ * 讓你所有的 ioctl 都可以重新啟動。首先，X 非常愛用訊號；其次，這讓你只要
+   不斷用訊號中斷主要的測試套件，就能測到 90% 的錯誤處理路徑。多虧 X 對訊號
+   的熱愛，圖形驅動程式幾乎可以免費得到所有錯誤路徑的絕佳基本覆蓋率。此外，
+   處理 ioctl 重新啟動的方式要一致，例如 drm 在它的使用者空間函式庫裡有一個
+   小小的 drmIoctl 輔助函式。i915 驅動程式在 set_tiling ioctl 上把這件事搞砸
+   了，現在我們在核心和使用者空間都永遠擺脫不了某些晦澀難懂的語意。
+
+ * 如果某條程式碼路徑無法做到可重新啟動，至少要讓卡住的工作可以被終止。
+   GPU 就是會掛掉，而如果你讓使用者的整台機器當掉（透過一個無法終止的 X
+   行程），他們可不會更喜歡你。如果狀態復原還是太棘手，就設定逾時或
+   hangcheck 安全網，作為硬體失控時的最後手段。
+
+ * 為錯誤復原程式碼裡真正棘手的邊角情況準備測試案例：在你的 hangcheck 程式碼
+   和等待者之間製造出死結，實在太容易了。
+
+
+時間、等待與錯過
+----------------
+
+GPU 幾乎所有事情都是非同步進行的，所以我們需要為操作計時，並等待尚未完成的
+操作。這是非常棘手的事；目前 drm/i915 支援的 ioctl 沒有一個完全做對，這表示
+這方面還有大量教訓要學。
+
+ * 一律以 CLOCK_MONOTONIC 作為參考時間。這是 alsa、drm 和 v4l 現在預設使用的。
+   但要讓使用者空間知道哪些時間戳記來自不同的時脈域，例如你的主系統時脈
+   （由核心提供）或其他地方某個獨立的硬體計數器。看得夠仔細的話，時脈之間
+   一定會有誤差，但如果效能量測工具有這項資訊，至少可以加以補償。如果你的
+   使用者空間能取得某些時脈的原始值（例如透過命令串流中的效能計數器取樣
+   指令），也可以考慮把它們開放出來。
+
+ * 使用 __s64 的秒數加上 __u64 的奈秒數來表示時間。這不是最方便的時間表示法，
+   但大致上是標準做法。
+
+ * 檢查輸入的時間值是否已正規化，沒有的話就拒絕。注意核心原生的 struct ktime
+   的秒數和奈秒數都是有號整數，這裡要小心。
+
+ * 逾時一律使用絕對時間。如果你乖乖地讓 ioctl 可以重新啟動，相對逾時往往
+   太粗略，而且每次重新啟動時的捨入都可能讓等待時間無限延長。尤其當你的參考
+   時脈非常慢時，例如顯示器的畫格計數器。從規格律師的角度來看，這不是缺陷，
+   因為逾時本來就可以延長；但如果使用者漂亮的動畫因此開始卡頓，他們一定會
+   恨死你。
+
+ * 考慮捨棄所有帶逾時的同步等待 ioctl，改為在可輪詢（pollable）的檔案描述符
+   上發送非同步事件。這更適合事件驅動應用程式的主迴圈。
+
+ * 為邊角情況準備測試案例，特別是針對已完成的事件、成功的等待與逾時的等待，
+   回傳值是否都合理且符合你的需求。
+
+
+不要洩漏資源
+------------
+
+一個功能完整的 drm 驅動程式基本上實作了一個小型作業系統，只是專門針對特定的
+GPU 平台。這表示驅動程式需要向使用者空間開放大量不同物件與其他資源的
+控制代碼。要把這件事做對，本身就有一小組陷阱：
+
+ * 一律把動態建立的資源的生命週期，綁定到某個檔案描述符的生命週期。如果你的
+   資源需要跨行程共享，可以考慮使用 1:1 對應；透過 unix domain socket 傳遞
+   fd，也能讓使用者空間更容易管理生命週期。
+
+ * 一律支援 O_CLOEXEC。
+
+ * 確保不同用戶端之間有足夠的隔離。預設選擇每個 fd 私有的命名空間，強制
+   任何共享都必須明確進行。只有在物件確實是裝置唯一時，才採用範圍更廣的
+   每個裝置一個的命名空間。drm modeset 介面裡的一個反例是：每個裝置一份的
+   modeset 物件（例如 connector）和 framebuffer 物件共用同一個命名空間，而
+   framebuffer 物件大多根本不會共享。為 framebuffer 準備一個獨立、預設私有
+   的命名空間會更合適。
+
+ * 思考使用者空間控制代碼的唯一性需求。例如對大多數 drm 驅動程式來說，在
+   同一個命令提交 ioctl 中提交同一個物件兩次，是使用者空間的缺陷。但如果
+   物件可以共享，使用者空間就需要知道它是否已經看過某個從其他行程匯入的
+   物件。由於沒有新類型的物件，我自己還沒試過，但可以考慮用共享檔案描述符
+   的 inode 編號作為唯一識別碼，真正的檔案也是這樣區分彼此的。可惜這需要在
+   核心裡實作一個功能完整的虛擬檔案系統。
+
+
+最後但同樣重要
+--------------
+
+不是每個問題都需要新的 ioctl：
+
+ * 仔細想想你是否真的需要驅動程式私有的介面。當然，推出驅動程式私有的介面，
+   要比為了更通用的方案參與冗長的討論快得多。偶爾也確實需要先做一個私有
+   介面來率先實作新概念。但最後一旦通用介面出現，你就得維護兩套介面。
+   永無止境。
+
+ * 考慮 ioctl 以外的介面。對於每個裝置的設定，或生命週期相當固定的子物件
+   （例如 drm 中帶有各種偵測覆寫屬性的輸出 connector），sysfs 屬性要好得多。
+   或者也許只有你的測試套件需要這個介面，那麼聲明不提供穩定 ABI 的 debugfs
+   會更好。
+
+最後，這件事的關鍵是第一次就做對，因為如果你的驅動程式大受歡迎、硬體平台的
+壽命又長，你基本上就會永遠被某個 ioctl 綁住。你可以試著在新一代硬體上棄用
+糟糕的 ioctl，但通常要花好幾年才能完成。然後還要再等好幾年，直到最後一個會
+抱怨回歸的使用者也消失為止。
diff --git a/Documentation/translations/zh_TW/process/index.rst b/Documentation/translations/zh_TW/process/index.rst
index 9ff8932760a2..99d7b9b394ce 100644
--- a/Documentation/translations/zh_TW/process/index.rst
+++ b/Documentation/translations/zh_TW/process/index.rst
@@ -47,12 +47,12 @@
    email-clients
    applying-patches
    volatile-considered-harmful
+   botching-up-ioctls
 
 TODOList:
 
 * backporting
 * adding-syscalls
-* botching-up-ioctls
 
 政策指南與開發者聲明
 --------------------
-- 
2.43.0

