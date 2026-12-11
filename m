Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982245;
	b=1OcvTIwcO3D8xAO1hszXuosfZXOrKZccO34XO3aO6fCSdMnRIhaJuD+yMusEeNNFuqau
	 pXZ4JkUYeFqn7cmV6TxhiPT1+NZuVIYMOREVJyIDXDTZXOogPy9JvqjcNdMqqzWgUpHLY
	 PtqHpc1geTo3GmYEuHNb0k0qRRLyaGPXn61yL9QtAS1cBiN4gBldQb/gayR5Jp6pW82a7
	 F2mW84Od7IGvJxRjKTOfUhwsZABcLhtPlkLMvWsx9ImGQu8lwKW8991WIrN1Te7RpqRH6
	 75QQ4TEq00Vzk99AX2xVJj9vTPjtmLOot3GFroxRvJsS1iBvM1uioR+hIFuwnjqUfMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7jC12TNUIo8Fiy5/ySIxscjh41/JjazPtlp0V3Hs1w0=;
	b=nXK1jq57+c7Jp3avQRuMNnZhrFNrwo8g5bP4e1Y/UM3dY30g9OczK1fUSRnM38xVilJy
	 FqHdHKdtPuZIs243WPBWC4ZmsX4iEddXC9k6mp29w5Z/CoUgHHRE1l5Va72RquRrfO78a
	 Qpq+ffkl71HtqkOSVYvPKP6tfJod123wenMq9cMd56kDBgHgqo6OHYTjCDOs2gahacuKi
	 wbl8sxRjLsIVPAuXqgWmOGDjfvBHEXkOYEXyxW5PXUQWpITXirWyAKpzYyYByNRJsdJ2i
	 00wsBlilqy9uFeO0kzeCKbAyeljeNsgeUABrCXF592zG5wvoZV7F8ZFBa1J8lk5wc4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPT2YAjj;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87755606A68D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:44:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87755606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPT2YAjj
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso404109a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:44:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982241; x=1797587041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7jC12TNUIo8Fiy5/ySIxscjh41/JjazPtlp0V3Hs1w0=;
        b=TPT2YAjjE2Oo+PLdNo5yypi+9Fg00KorWY44v9rVHIF4VBhhkPQoSTQX+C+0JBkFUP
         FmQ6gJjWYc1GwztzfQTYvYwviSZEHxpIJclfudReYARWXkvbr0guAf7vNkDxLebbdTrW
         FE3E4Z+cnaVoluc/PalgjvFK8KjT/umnMgNUFsvAE6M0SZ0ccLlAH6IRliGjCKsn8vnO
         3CBLLooPhBqFwUVG70opZYWRfsg5aYwBAHz5UNTkLOwVdFrJv3Yo8NfOewwTvVcU+rUh
         fmoog023hi9vNd7kuUUnJxZjv7Kz5UKDgYByHqVehKysW8/P4EgXkBtAFYWak7d6blHa
         iXJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982241; x=1797587041;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7jC12TNUIo8Fiy5/ySIxscjh41/JjazPtlp0V3Hs1w0=;
        b=2i31X+sCS1RbeVLNl0oTIqZEOv5RjPqlNZ3gt3mCifuRR+C22NunpxJ6/+QcDcShgG
         YFIGEG2Eu6cVMUY/d0f9uw3aQroyRrI41s5pc+y/MkKxlqk6ANJtJ/pQAOYjzKUBI2LC
         k/MemgNak812cczZ+8L2DDa1nzVNuGE6W8lz5hFiVeue6IOSBVaGLkw1fFIBHPVWFjMS
         muSYp7Blg1T8tksSPc7esrN+cPrjef2S5NDlI61jW8Vul5rtD+C1P5xRLNh2A2IA14C/
         i9GZ0WlP4vgTYqoMSW2qtb/emUXfW9a/+xL1ZcAWUO8qywUw6QMRZBUbkc1SVYHjRC1S
         QiNg==
X-Forwarded-Encrypted: i=1; AL+hErHp5mDihl3x2tQTbedRUrfY22L8hqqwV6Drmq1KLLA4mkc6RDZZSq56tmJc0Vs2FXxzCoEsHxaHQtMAVUs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPGJjvst76xo215LgMCqX42FM/wIHBrL+5PUh/RYBVgxPhNoJx
	t/FxDEUlXpTc7J93fqHdnAJLT3WjiXLfKR8bZgkcc/TUVn0CLDwoZucj
X-Gm-Gg: AZFdTZe6ssJ4oT38gnd5ON2fIZVIcB3zY4MLwBnTQ6tTYiUkvcPW7nogCzZ7YKv85gL
	JPmkaJ40yN0IMKqdIvzir3lbd3/uhWiieU6GzO9ZvpAcS0iTdOPEuBGketzCmU/ZPJz8OfqBGKD
	0GwRgsqixN+poufJWLlDV7JPaCq0jBTcNldbbPafwRc049gnpETeSum3eYTrlyfcnhT6xHij++h
	YIHN0fBADJjR5tI6oYJKnDj9ksIVgFa8BJ4lyyG1hgFf+7/g7uM8BiAX1iHe0f8+UqGiYeLjydz
	wmA8kEJ85Kj7P7zA+W5mduvrREt1z6D0ZzwMcJSAcIPpOuyrCR0Ms23ukYa1JwViqaIiynYuQgI
	AmLHqF3HHNPypfR4PR+G9vejZld0qyf/BMjM72dG+b6PDWQugli99Zav+wWhlubv6uoaXb1gagz
	S5SKSXLMzih52e9CXg/IMbYWXtVlD7GogecfcoBWNigh2RAkqUHStNCHlRvmluy6qiN8Gu/pwoV
	VMuVaZzsos5fLEtgQrqRr+XTkg3eAWQHr02bKIKOXOl3K/M7J6NE0DixdP0I8mewdTVWnoVLCiQ
	hmBky0msM/GKLDOPaksNnoCQZEP+rLQ7wORXHssb9xAKJOON+F/1q3k4LgIkzdxtgkihE0WLb/6
	mlPsIVmZ2q29O2//5XJijU/4JI0wKyPIJjCg=
X-Received: by 2002:a17:90b:5690:b0:3b8:adae:ba7e with SMTP id 98e67ed59e1d1-3b8ba6d6849mr1928836a91.13.1796982240061;
        Fri, 11 Dec 2026 01:44:00 -0800 (PST)
Received: from codespaces-0b46bb.ktkhmpmw22vebpok31ngjx2qsb.ix.internal.cloudapp.net ([23.97.62.117])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm2722140a91.6.2026.12.11.01.43.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:43:59 -0800 (PST)
From: =?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <bobitanoshi2014@gmail.com>
To: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <akirasumeragi699@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>
Subject: [PATCH v2 07/10] docs/translations/vi_VN: translate key sections of coding-style
Date: Fri, 11 Dec 2026 09:43:13 +0000
Message-ID: <20261211094327.45605-7-bobitanoshi2014@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211094327.45605-1-bobitanoshi2014@gmail.com>
References: <20261211094327.45605-1-bobitanoshi2014@gmail.com>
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

From: Claude <noreply@anthropic.com>

Replace the coding-style summary with a translation of its most
important sections (indentation, line length, braces and spaces,
naming, functions, centralized exiting, comments, memory allocation,
return values and not crashing the kernel). The remaining sections
are kept as short summaries and the file says so.

Claude-Session: https://claude.ai/code/session_01CY6mfC1JEHRmRrfMEH1SAH
Signed-off-by: Lê Đình Quốc Hưng <bobitanoshihung20140502@proton.me>
---
 .../vi_VN/process/coding-style.rst            | 609 ++++++++++++------
 1 file changed, 427 insertions(+), 182 deletions(-)

diff --git a/Documentation/translations/vi_VN/process/coding-style.rst b/Documentation/translations/vi_VN/process/coding-style.rst
index 8e88371e391..507089e4906 100644
--- a/Documentation/translations/vi_VN/process/coding-style.rst
+++ b/Documentation/translations/vi_VN/process/coding-style.rst
@@ -2,233 +2,478 @@
 
 .. _vi_VN_codingstyle:
 
-===============================================
-Tóm tắt: Phong cách lập trình của nhân Linux
-===============================================
+Phong cách lập trình của nhân Linux
+===================================
 
 .. note::
 
-   Đây là bản **tóm tắt** bằng tiếng Việt, không phải bản dịch đầy đủ của
-   :ref:`codingstyle`. Bản gốc có nhiều ví dụ mã và phần giải thích; khi cần
-   chi tiết hãy đọc bản tiếng Anh, là bản chính thức duy nhất. Công cụ
-   ``scripts/checkpatch.pl`` giúp phát hiện phần lớn vi phạm.
+   Đây là bản dịch **một phần**: các mục quan trọng nhất của
+   :ref:`codingstyle` được dịch đầy đủ (mục 1, 2, 3, 4, 6, 7, 8, 14, 16 và
+   22). Các mục còn lại (5, 9, 10 đến 13, 15, 17 đến 21) hiện chỉ có bản tóm
+   tắt ngắn trong tài liệu này; khi cần, hãy đọc bản tiếng Anh. Bản tiếng Anh
+   là bản chính thức duy nhất.
 
-Tài liệu gốc mô tả phong cách lập trình ưa dùng của nhân. Phong cách mang tính
-cá nhân, tác giả không ép buộc ai, nhưng đó là điều áp dụng cho mọi mã mà ông
-phải duy trì, nên hãy ít nhất cân nhắc các điểm dưới đây.
+Tài liệu này mô tả phong cách lập trình được ưa dùng của nhân Linux. Phong cách
+mang tính cá nhân và tác giả không ép buộc ai, nhưng đây là những quy tắc áp
+dụng cho mọi mã mà tác giả phải duy trì, và tác giả mong muốn chúng được dùng
+rộng rãi. Hãy ít nhất cân nhắc các điểm nêu ở đây.
 
 1) Thụt lề
-==========
+----------
 
-Dùng ký tự tab, rộng 8 ký tự. Không dùng khoảng trắng để thụt lề. Thụt lề rộng
-giúp nhìn rõ khối mã bắt đầu và kết thúc ở đâu; nếu thấy mã bị thụt quá sâu
-(quá 3 cấp) thì đó là dấu hiệu nên viết lại hàm. Trong ``switch``, đặt nhãn
-``case`` thẳng hàng với ``switch`` thay vì thụt vào. Không đặt nhiều câu lệnh
-hoặc nhiều phép gán trên một dòng, và không để khoảng trắng thừa ở cuối dòng.
+Tab rộng 8 ký tự, nên thụt lề cũng là 8 ký tự. Có những phong trào cố làm
+thụt lề 4 hoặc thậm chí 2 ký tự, nhưng điều đó giống như định nghĩa số PI bằng 3.
+
+Lý do: ý nghĩa của thụt lề là làm rõ một khối lệnh bắt đầu và kết thúc ở đâu.
+Khi bạn đã nhìn màn hình suốt 20 giờ liền, thụt lề lớn sẽ giúp bạn thấy cấu
+trúc dễ hơn nhiều.
+
+Có người nói thụt lề 8 ký tự làm mã dạt quá sang phải, khó đọc trên màn hình
+80 cột. Câu trả lời là: nếu bạn cần hơn 3 cấp thụt lề thì chương trình của bạn
+đã có vấn đề và nên sửa lại. Thụt lề 8 ký tự giúp mã dễ đọc, đồng thời cảnh
+báo bạn khi lồng hàm quá sâu. Hãy nghe theo cảnh báo đó.
+
+Để giảm bớt thụt lề nhiều cấp trong ``switch``, hãy căn ``switch`` và các nhãn
+``case`` cùng một cột, thay vì thụt hai lần các nhãn ``case``:
+
+.. code-block:: c
+
+    switch (suffix) {
+    case 'G':
+    case 'g':
+            mem <<= 30;
+            break;
+    case 'M':
+    case 'm':
+            mem <<= 20;
+            break;
+    case 'K':
+    case 'k':
+            mem <<= 10;
+            fallthrough;
+    default:
+            break;
+    }
+
+Không đặt nhiều câu lệnh trên một dòng trừ khi bạn có điều gì đó cần giấu:
+
+.. code-block:: c
+
+    if (condition) do_this;
+      do_something_everytime;
+
+Không dùng dấu phẩy để tránh dùng dấu ngoặc nhọn:
+
+.. code-block:: c
+
+    if (condition)
+            do_this(), do_that();
+
+Khi có nhiều câu lệnh thì luôn dùng dấu ngoặc nhọn:
+
+.. code-block:: c
+
+    if (condition) {
+            do_this();
+            do_that();
+    }
+
+Cũng đừng đặt nhiều phép gán trên một dòng. Phong cách của nhân rất đơn giản.
+Tránh các biểu thức khó hiểu.
+
+Ngoài phần chú thích, tài liệu và Kconfig, không bao giờ dùng khoảng trắng để
+thụt lề. Ví dụ trên được cố ý viết sai để minh họa điều này.
+
+Hãy dùng một trình soạn thảo tử tế và đừng để khoảng trắng thừa ở cuối dòng.
 
 2) Ngắt dòng dài và chuỗi dài
-=============================
+-----------------------------
+
+Giới hạn ưa dùng cho một dòng là 80 cột. Câu lệnh dài hơn 80 cột nên được ngắt
+thành các đoạn hợp lý, trừ khi vượt quá 80 cột giúp dễ đọc hơn đáng kể và
+không che giấu thông tin.
 
-Giới hạn ưa dùng cho độ dài một dòng là 80 cột. Câu lệnh dài hơn nên được ngắt
-thành các đoạn hợp lý, trừ khi vượt 80 cột giúp dễ đọc hơn đáng kể và không
-che giấu thông tin. Phần ngắt ra phải ngắn hơn và thụt vào đáng kể. Không ngắt
-các chuỗi mà người dùng nhìn thấy (như thông điệp ``printk``) vì làm vậy gây
-khó khăn khi tìm kiếm chuỗi bằng grep.
+Phần con (các đoạn được ngắt ra) luôn ngắn hơn nhiều so với phần cha và được
+đặt lùi sang phải đáng kể. Cách hay được dùng là căn các phần con thẳng hàng
+với dấu ngoặc mở của hàm. Cùng quy tắc này áp dụng cho dòng khai báo hàm có
+danh sách tham số dài.
+
+Tuy nhiên, đừng bao giờ ngắt các chuỗi mà người dùng nhìn thấy, như thông báo
+``printk``, vì làm vậy sẽ khiến bạn khó tìm kiếm chuỗi đó bằng ``grep``.
 
 3) Đặt dấu ngoặc nhọn và khoảng trắng
-=====================================
+-------------------------------------
+
+Phong cách ngoặc nhọn ưu tiên đặt dấu ``{`` mở ở cuối dòng và dấu ``}`` đóng ở
+đầu dòng, như sau:
+
+.. code-block:: c
+
+    if (x is true) {
+            we do y
+    }
+
+Quy tắc này áp dụng cho mọi khối lệnh không phải hàm (``if``, ``switch``,
+``for``, ``while``, ``do``).
+
+Riêng hàm thì dấu ``{`` mở nằm ở đầu dòng tiếp theo:
+
+.. code-block:: c
+
+    int function(int x)
+    {
+            body of function
+    }
+
+Dấu ``}`` đóng chỉ nằm một mình trên dòng, **trừ khi** theo sau nó là phần
+tiếp theo của cùng câu lệnh, như ``while`` của ``do`` hoặc ``else`` của ``if``:
+
+.. code-block:: c
+
+    do {
+            body of do-loop
+    } while (condition);
+
+và
+
+.. code-block:: c
+
+    if (x == y) {
+            ..
+    } else if (x > y) {
+            ...
+    } else {
+            ....
+    }
+
+Lý do: đây là kiểu K&R. Ngoài ra cách đặt ngoặc này còn giảm số dòng trống hoặc
+gần trống, và trên màn hình chỉ có vài chục dòng thì dòng trống là tài nguyên
+quý giá để dùng cho chú thích.
+
+Đừng dùng dấu ngoặc nhọn khi một câu lệnh đơn là đủ:
+
+.. code-block:: c
+
+    if (condition)
+            action();
 
-Dấu ``{`` mở khối đặt cuối dòng của câu lệnh (kiểu K&R), dấu ``}`` đóng đứng
-một mình trên dòng, trừ khi theo sau là phần tiếp của cùng câu lệnh (ví dụ
-``else`` hay ``while`` của ``do``). Riêng định nghĩa hàm thì dấu ``{`` mở nằm
-trên dòng riêng. Không dùng dấu ngoặc nhọn cho một câu lệnh đơn, nhưng nếu một
-nhánh của ``if`` cần ngoặc thì dùng cho cả hai nhánh.
+Nếu chỉ một nhánh của câu lệnh điều kiện là một câu lệnh đơn thì phải dùng
+ngoặc nhọn cho cả hai nhánh:
 
-Về khoảng trắng: đặt một khoảng trắng sau các từ khóa ``if``, ``switch``,
-``case``, ``for``, ``do``, ``while`` (nhưng không sau ``sizeof``, ``typeof``,
-``alignof``, ``__attribute__``); không có khoảng trắng bên trong ngoặc đơn; khi
-khai báo con trỏ, dấu ``*`` dính vào tên biến hoặc hàm chứ không dính vào kiểu;
-đặt một khoảng trắng quanh hầu hết toán tử hai ngôi và tam ngôi, nhưng không
-đặt sau toán tử một ngôi hay quanh ``.`` và ``->``.
+.. code-block:: c
+
+    if (condition) {
+            do_this();
+            do_that();
+    } else {
+            otherwise();
+    }
+
+Cũng dùng dấu ngoặc nhọn khi vòng lặp chứa nhiều hơn một câu lệnh đơn giản.
+
+**Về khoảng trắng (3.1):** dùng một khoảng trắng sau các từ khóa ``if``,
+``switch``, ``case``, ``for``, ``do``, ``while``, nhưng không dùng với
+``sizeof``, ``typeof``, ``alignof`` và ``__attribute__``, vì chúng giống hàm.
+Không thêm khoảng trắng bên trong dấu ngoặc đơn. Với con trỏ, dấu ``*`` đặt sát
+tên biến hoặc tên hàm, không đặt sát kiểu:
+
+.. code-block:: c
+
+    char *linux_banner;
+    unsigned long long memparse(char *ptr, char **retptr);
+
+Dùng một khoảng trắng hai bên hầu hết các toán tử hai ngôi và toán tử ba ngôi.
+Không có khoảng trắng sau toán tử một ngôi, và không có khoảng trắng quanh
+``.`` và ``->``.
+
+Không để khoảng trắng thừa ở cuối dòng. Git sẽ cảnh báo về các bản vá có khoảng
+trắng cuối dòng.
 
 4) Đặt tên
-==========
+----------
+
+C là ngôn ngữ tối giản, và cách đặt tên cũng nên như vậy. Lập trình viên C không
+dùng những cái tên kiểu ``ThisVariableIsATemporaryCounter``; họ đặt tên biến
+đó là ``tmp``, vừa ngắn gọn vừa dễ hiểu.
+
+Tuy nhiên, biến toàn cục cần có tên mô tả rõ ràng, và hàm toàn cục cũng vậy.
+Đặt tên một hàm toàn cục là ``foo`` là một lỗi nghiêm trọng. Nếu một hàm đếm số
+người dùng đang hoạt động, hãy gọi nó là ``count_active_users()`` hoặc tương
+tự, **không** gọi là ``cntusr()``.
 
-Tên phải ngắn gọn và rõ nghĩa. Dùng chữ thường với dấu gạch dưới để phân tách
-từ; không dùng kiểu CamelCase hay ký pháp Hungary (mã hóa kiểu vào tên). Biến
-cục bộ dùng tên ngắn (``i`` cho biến đếm vòng lặp, ``tmp``), biến toàn cục và
-hàm toàn cục cần tên mô tả đầy đủ. Tránh dùng từ "master/slave" và
-"blacklist/whitelist" trong tên mới.
+Mã hóa kiểu của hàm vào tên (kiểu "ký pháp Hungary") là ngớ ngẩn: trình biên
+dịch đã biết kiểu và có thể kiểm tra, còn ký pháp đó chỉ làm người lập trình
+bối rối.
 
-5) Typedef
-==========
+Biến cục bộ nên ngắn gọn và đi thẳng vào vấn đề. Một biến đếm vòng lặp nên gọi
+là ``i``. Gọi là ``loop_counter`` là vô ích nếu không có nguy cơ hiểu nhầm.
+Tương tự, ``tmp`` có thể dùng cho bất kỳ biến tạm thời nào.
 
-Nói chung đừng dùng typedef cho struct và con trỏ, vì nó che giấu kiểu thật.
-Typedef chỉ hợp lý trong một số trường hợp, như các đối tượng thật sự mờ
-(opaque) mà người dùng không được truy cập trực tiếp, các kiểu số nguyên cần
-tránh nhầm lẫn, hoặc kiểu theo chuẩn C99 như ``u8``/``u16``/``u32``/``u64``.
+Nếu bạn sợ nhầm lẫn tên biến cục bộ, đó là dấu hiệu bạn có vấn đề khác: hội
+chứng mất cân bằng "hormone tăng trưởng hàm". Xem chương 6 (Hàm).
+
+Với tên ký hiệu và tài liệu mới, tránh dùng "master / slave" (hoặc "slave"
+độc lập với "master") và "blacklist / whitelist". Thay thế khuyến nghị:
+
+* Thay cho "master / slave": ``{primary,main} / {secondary,replica,subordinate}``,
+  ``{initiator,requester} / {target,responder}``, ``{controller,host} / {device,worker,proxy}``,
+  ``leader / follower``, ``director / performer``.
+* Thay cho "blacklist / whitelist": ``denylist / allowlist`` hoặc
+  ``blocklist / passlist``.
+
+Ngoại lệ: khi cần giữ tương thích ABI/API của không gian người dùng, hoặc khi
+cập nhật mã theo một đặc tả phần cứng hay giao thức đã dùng các thuật ngữ đó
+(tính đến năm 2020).
 
 6) Hàm
-======
+------
+
+Hàm nên ngắn gọn và chỉ làm một việc, làm thật tốt. Một hàm nên vừa một hoặc hai
+màn hình văn bản. Nếu hàm đơn giản nhưng dài (ví dụ một ``switch`` lớn xử lý
+nhiều trường hợp nhỏ) thì có thể chấp nhận. Nhưng nếu hàm phức tạp, hãy tuân
+thủ giới hạn chặt hơn và tách thành các hàm phụ có tên mô tả rõ ràng. Trình
+biên dịch có thể tự động inline chúng nếu cần hiệu năng, thường làm tốt hơn bạn.
+
+Số biến cục bộ không nên vượt quá khoảng 5 đến 10. Nếu vượt, hãy xem lại và
+tách hàm. Bộ não con người thường chỉ theo dõi được khoảng 7 thứ cùng lúc.
 
-Hàm nên ngắn, chỉ làm một việc và làm tốt. Một hàm nên vừa trên một hoặc hai
-màn hình văn bản và số biến cục bộ không nên vượt 5-10. Hàm phức tạp mà ngắn
-vẫn có thể chấp nhận; hàm đơn giản nhưng dài (ví dụ ``switch`` lớn) thì được.
-Khi viết nguyên mẫu hàm, kèm tên tham số có nghĩa và không dùng từ khóa
-``extern``.
+Trong tệp nguồn, các hàm cách nhau bằng một dòng trống. Nếu hàm được xuất ra
+ngoài (export), macro ``EXPORT_SYMBOL`` đặt ngay sau dấu ``}`` đóng hàm.
+
+**6.1) Nguyên mẫu hàm:** khi khai báo nguyên mẫu, hãy kèm tên tham số có ý nghĩa
+cùng kiểu. Không dùng từ khóa ``extern`` với khai báo hàm vì nó làm dòng dài
+hơn và không thực sự cần thiết. Giữ thứ tự các thành phần của khai báo hàm
+nhất quán theo tài liệu tiếng Anh.
 
 7) Thoát hàm tập trung
-======================
+----------------------
 
-Dùng ``goto`` để thoát hàm tập trung khi hàm có nhiều đường thoát và phải dọn
-dẹp chung. Đặt tên nhãn theo việc nó làm (như ``out_free_buffer:``), không đặt
-kiểu ``err1``. Cách này giảm lặp mã dọn dẹp và tránh lỗi quên giải phóng tài
-nguyên.
+Dù một số người không thích, ``goto`` vẫn được trình biên dịch dùng rất nhiều
+dưới dạng lệnh nhảy vô điều kiện. ``goto`` hữu ích khi hàm có nhiều điểm thoát
+và cần dọn dẹp chung. Nếu không cần dọn dẹp thì cứ ``return`` trực tiếp.
 
-8) Chú thích
-============
+Đặt tên nhãn theo việc nó làm hoặc lý do tồn tại, ví dụ ``out_free_buffer:``
+nếu nhãn đó giải phóng ``buffer``. Tránh tên kiểu ``err1:``, ``err2:``, vì khi
+thêm hoặc bớt đường thoát bạn sẽ phải đánh số lại, và khó kiểm chứng tính đúng.
 
-Chú thích là tốt nhưng chú thích quá mức là có hại. Chú thích nên giải thích
-mã làm gì và vì sao, không phải làm như thế nào; tránh chú thích bên trong thân
-hàm. Dùng kiểu ``/* ... */``, không dùng ``//``. Chú thích nhiều dòng theo kiểu
-mỗi dòng bắt đầu bằng dấu ``*`` thẳng cột. Dữ liệu cũng cần chú thích, đặc biệt
-là các trường của cấu trúc và biến toàn cục. Dùng kernel-doc cho hàm và kiểu
-công khai.
+Lý do dùng ``goto``:
 
-9) Bạn đã làm rối nó
-====================
+* Lệnh nhảy vô điều kiện dễ hiểu và dễ theo dõi hơn.
+* Giảm số lần lồng nhau.
+* Tránh lỗi quên cập nhật một điểm thoát khi sửa mã.
+* Giúp trình biên dịch khỏi phải tối ưu hóa mã thừa.
 
-Nếu mã của bạn không theo đúng phong cách, hãy dùng công cụ như ``indent`` hoặc
-``clang-format`` (kèm tệp ``.clang-format`` của nhân), và cấu hình trình soạn
-thảo cho phù hợp (ví dụ chương trình Emacs trong tài liệu gốc).
+.. code-block:: c
 
-10) Tệp cấu hình Kconfig
-========================
+    int fun(int a)
+    {
+            int result = 0;
+            char *buffer;
 
-Với các tệp Kconfig trong cây mã nguồn, các dòng dưới ``config`` thụt bằng một
-tab, còn đoạn trợ giúp (``help``) thụt thêm hai khoảng trắng. Ví dụ:
+            buffer = kmalloc(SIZE, GFP_KERNEL);
+            if (!buffer)
+                    return -ENOMEM;
 
-.. code-block:: none
+            if (condition1) {
+                    while (loop1) {
+                            ...
+                    }
+                    result = 1;
+                    goto out_free_buffer;
+            }
+            ...
+    out_free_buffer:
+            kfree(buffer);
+            return result;
+    }
 
-	config AUDIT
-		bool "Auditing support"
-		depends on NET
-		help
-		  Bật hạ tầng kiểm toán có thể dùng cùng một phân hệ khác của nhân.
+Một loại lỗi thường gặp là "lỗi một nhãn" (one err bug):
 
-Tính năng nguy hiểm (ví dụ ghi vào một số hệ thống tệp) phải nêu rõ điều đó
-ngay trong chuỗi mô tả, ví dụ "ADFS write support (DANGEROUS)". Xem thêm
-``Documentation/kbuild/kconfig-language.rst``.
+.. code-block:: c
 
-11) Cấu trúc dữ liệu
-====================
+    err:
+            kfree(foo->bar);
+            kfree(foo);
+            return ret;
 
-Cấu trúc dữ liệu có thể nhìn thấy ngoài luồng đã tạo ra nó phải có bộ đếm tham
-chiếu (reference counter). Khóa (lock) không thay thế cho bộ đếm tham chiếu.
-Khi có nhiều người dùng, hãy dùng hai mức bộ đếm tham chiếu nếu cần.
+Lỗi ở đây là trên một số đường thoát ``foo`` có thể là NULL. Cách sửa thường là
+tách thành hai nhãn ``err_free_bar:`` và ``err_free_foo:``:
 
-12) Macro, Enum và RTL
-======================
+.. code-block:: c
 
-Tên của macro định nghĩa hằng và các nhãn trong enum viết hoa. Macro giống hàm
-nên được thay bằng hàm ``inline`` khi có thể. Macro nhiều câu lệnh phải được
-bọc trong ``do { ... } while (0)``; tham số macro nên đặt trong ngoặc đơn; tránh
-macro có tác dụng phụ và macro phụ thuộc vào biến cục bộ ma thuật. Đặt tên biến
-cục bộ trong macro cẩn thận để tránh va chạm tên.
+    err_free_bar:
+            kfree(foo->bar);
+    err_free_foo:
+            kfree(foo);
+            return ret;
 
-13) In thông điệp của nhân
-==========================
+Lý tưởng là bạn nên mô phỏng lỗi để kiểm thử mọi đường thoát.
+
+8) Chú thích
+------------
 
-Thông điệp của nhân nên rõ ràng, ngắn gọn, đúng chính tả và đúng ngữ pháp. Ưu
-tiên các hàm ``pr_xxx()`` và ``dev_xxx()``, hoặc ``netdev_xxx()`` cho thiết bị
-mạng, thay vì ``printk`` trực tiếp. Khi gỡ lỗi, dùng ``pr_debug()`` hoặc
-``dev_dbg()`` để người dùng bật/tắt được bằng dynamic debug. Không in thông
-điệp gỡ lỗi vô điều kiện.
+Chú thích thì tốt, nhưng chú thích quá nhiều thì có hại. Đừng bao giờ giải thích
+mã *làm như thế nào* bằng chú thích. Tốt hơn là viết mã sao cho cách hoạt động
+đã rõ ràng; giải thích mã viết dở là phí thời gian.
+
+Nói chung, chú thích nên nói mã *làm gì*, không phải *làm thế nào*. Hạn chế đặt
+chú thích trong thân hàm. Nếu hàm phức tạp đến mức phải chú thích từng phần thì
+có lẽ bạn nên quay lại chương 6. Chú thích ngắn để lưu ý điều gì đó đặc biệt
+khéo léo hoặc xấu xí thì được, nhưng đừng lạm dụng. Thay vào đó, hãy đặt chú
+thích ở đầu hàm, nói hàm làm gì và có thể nói thêm vì sao nó làm vậy.
+
+Khi chú thích các hàm API của nhân, hãy dùng định dạng kernel-doc (xem
+``Documentation/doc-guide/`` và ``tools/docs/kernel-doc``). Đừng viết kernel-doc
+lặp lại điều hiển nhiên từ chữ ký hàm.
+
+Kiểu chú thích nhiều dòng ưa dùng:
+
+.. code-block:: c
+
+    /*
+     * This is the preferred style for multi-line
+     * comments in the Linux kernel source code.
+     * Please use it consistently.
+     *
+     * Description:  A column of asterisks on the left side,
+     * with beginning and ending almost-blank lines.
+     */
+
+Dữ liệu cũng cần chú thích, dù là kiểu cơ bản hay kiểu dẫn xuất. Mỗi dòng chỉ
+khai báo một dữ liệu (không dùng dấu phẩy để khai báo nhiều biến), để bạn có
+chỗ viết chú thích ngắn cho từng mục.
 
 14) Cấp phát bộ nhớ
-===================
+-------------------
+
+Nhân cung cấp các bộ cấp phát đa dụng: ``kmalloc()``, ``kzalloc()``,
+``kmalloc_objs()``, ``kzalloc_objs()``, ``vmalloc()`` và ``vzalloc()``. Xem tài
+liệu API để biết thêm (``Documentation/core-api/memory-allocation.rst``).
+
+Cách ưu tiên khi truyền kích thước của một struct:
+
+.. code-block:: c
 
-Nhân cung cấp các bộ cấp phát đa dụng: kmalloc(), kzalloc(), kmalloc_objs(),
-kzalloc_objs(), vmalloc() và vzalloc(). Cách ưu tiên khi truyền kích thước của
-struct là ``p = kmalloc_obj(*p, ...);`` thay vì viết tên struct, vì cách viết
-tên struct làm giảm khả năng đọc và dễ gây lỗi khi đổi kiểu con trỏ mà quên đổi
-sizeof. Với mảng, dùng ``kmalloc_objs(*p, n, ...)``; với mảng được khởi tạo về 0,
-dùng ``kzalloc_objs(*p, n, ...)``. Cả hai đều kiểm tra tràn khi tính n * sizeof(...)
-và trả về NULL nếu tràn. Không cần ép kiểu giá trị ``void *`` trả về.
+    p = kmalloc_obj(*p, ...);
 
-Các hàm cấp phát này đều in stack dump khi thất bại nếu không có __GFP_NOWARN,
-nên không cần in thêm thông báo lỗi khi nhận NULL.
+Viết tên struct ra đầy đủ làm giảm khả năng đọc, và tạo cơ hội gây lỗi khi đổi
+kiểu con trỏ mà quên đổi ``sizeof`` tương ứng.
 
-15) "Bệnh" inline
-=================
+Ép kiểu giá trị trả về ``void *`` là thừa. Việc chuyển từ ``void *`` sang kiểu
+con trỏ khác được ngôn ngữ C bảo đảm.
 
-Đừng lạm dụng ``inline``. Chỉ nên dùng cho hàm nhỏ, tối đa khoảng 3 dòng mã
-(trừ trường hợp có hằng số đã biết lúc biên dịch giúp loại bỏ phần lớn mã).
-Hàm ``static`` được dùng đúng một lần thì trình biên dịch tự quyết định inline.
+Cách ưu tiên khi cấp phát một mảng:
+
+.. code-block:: c
+
+    p = kmalloc_objs(*p, n, ...);
+
+Cách ưu tiên khi cấp phát một mảng đã được khởi tạo về 0:
+
+.. code-block:: c
+
+    p = kzalloc_objs(*p, n, ...);
+
+Cả hai dạng đều kiểm tra tràn số khi tính ``n * sizeof(...)`` và trả về NULL
+nếu xảy ra tràn.
+
+Các hàm cấp phát đa dụng này đều in stack dump khi thất bại (nếu không có
+``__GFP_NOWARN``), nên không cần in thêm thông báo lỗi khi nhận được NULL.
 
 16) Giá trị và tên trả về của hàm
-=================================
-
-Hàm có tên là một hành động hoặc câu lệnh mệnh lệnh nên trả về mã lỗi kiểu số
-nguyên: 0 nếu thành công, ``-E...`` nếu thất bại. Hàm có tên là một vị từ
-(predicate) như "is...", "has..." nên trả về boolean: 0 là sai, khác 0 là
-đúng. Hàm trả về con trỏ dùng ``NULL``, ``ERR_PTR()`` và ``IS_ERR()`` theo quy
-ước tài liệu gốc.
-
-17) Dùng bool
-=============
-
-Có thể dùng kiểu ``bool`` cho giá trị đúng/sai. Tránh dùng ``bool`` trong cấu
-trúc dữ liệu cần tiết kiệm bộ nhớ hoặc có yêu cầu bố cục chặt, và cần chú ý
-nếu thao tác với ``bool`` trong mảng hay cấu trúc quan trọng về cache.
-
-18) Đừng phát minh lại macro của nhân
-=====================================
-
-Hãy dùng các macro và hàm đã có trong ``include/linux/`` như ``ARRAY_SIZE()``,
-``min()``, ``max()``, ``swap()``, ``container_of()`` thay vì tự viết lại.
-
-19) Dòng chỉnh sửa của trình soạn thảo và những thứ thừa khác
-==============================================================
-
-Không đưa vào mã nguồn các dòng cấu hình riêng cho trình soạn thảo (modeline),
-vì mỗi người có cấu hình riêng và việc đó làm rác mã.
-
-20) Hợp ngữ nội tuyến (inline assembly)
-=======================================
-
-Hợp ngữ nội tuyến chỉ dùng khi cần thiết và nên gói trong hàm hoặc macro
-riêng, theo từng kiến trúc, trong các tệp phụ thuộc kiến trúc. Gom nhiều dòng
-hợp ngữ vào cùng một khối ``asm`` khi cần giữ nguyên thứ tự.
-
-21) Biên dịch có điều kiện
-==========================
-
-Hạn chế ``#ifdef`` trong tệp ``.c``; ưu tiên đặt điều kiện trong tệp tiêu đề
-(header) và dùng hàm rỗng trong trường hợp bị tắt, để mã dùng chúng không cần
-``#ifdef``. Dùng ``IS_ENABLED()`` thay cho ``#ifdef CONFIG_...`` khi có thể
-để trình biên dịch vẫn kiểm tra cú pháp của mã bị tắt. Ghi chú sau ``#endif``
-để biết nó đóng điều kiện nào.
-
-22) Không làm sập nhân
-======================
-
-* Tránh dùng ``panic()``. Hầu như không bao giờ nên dùng; trừ khi thật sự
-  không còn cách tiếp tục an toàn.
-* Dùng ``WARN()`` thay vì ``BUG()``. ``BUG()`` hầu như luôn là sai; hãy báo
-  lỗi bằng ``WARN()`` rồi xử lý lỗi một cách êm thấm nếu có thể.
-* Dùng ``WARN_ON_ONCE()`` thay vì ``WARN()`` hay ``WARN_ON()`` để tránh tràn
-  nhật ký.
-* Đừng dùng ``WARN`` tùy tiện: chỉ dùng cho tình huống thật sự bất ngờ và
-  không nên xảy ra, không phải để báo lỗi người dùng gây ra.
-* Đừng lo về những người dùng ``panic_on_warn``. Họ đã chủ động yêu cầu nhân
-  sập khi có ``WARN*()``, nên không phải lý do để né ``WARN*()``.
-* Dùng ``BUILD_BUG_ON()`` cho các khẳng định lúc biên dịch, vì nó không ảnh
-  hưởng gì lúc chạy.
-
-Phụ lục: Tài liệu tham khảo
-===========================
-
-Bản gốc liệt kê sách *The C Programming Language* (Kernighan và Ritchie),
-*The Practice of Programming* (Kernighan và Pike), các sổ tay GNU và bài nói
-Kernel CodingStyle của Greg Kroah-Hartman tại OLS 2002.
+---------------------------------
+
+Hàm có thể trả về nhiều loại giá trị. Một trong những loại phổ biến nhất là giá
+trị cho biết hàm thành công hay thất bại. Giá trị đó có thể là số nguyên mã lỗi
+(âm là thất bại, 0 là thành công) hoặc một boolean "thành công" (0 là thất bại,
+khác 0 là thành công).
+
+Nhầm lẫn giữa hai cách biểu diễn này là nguồn gốc của nhiều lỗi khó tìm. Vì
+ngôn ngữ C không phân biệt mạnh giữa số nguyên và boolean, hãy luôn tuân theo
+quy ước sau:
+
+    Nếu tên hàm là một hành động hoặc một mệnh lệnh, hàm nên trả về mã lỗi dạng
+    số nguyên. Nếu tên là một vị từ (câu khẳng định đúng hoặc sai), hàm nên trả
+    về boolean "thành công".
+
+Ví dụ, "thêm công việc" là một mệnh lệnh, nên ``add_work()`` trả về 0 khi thành
+công hoặc ``-EBUSY`` khi thất bại. "Thiết bị PCI có mặt" là một vị từ, nên
+``pci_dev_present()`` trả về 1 nếu tìm thấy thiết bị khớp, và 0 nếu không.
+
+Mọi hàm được EXPORT và mọi hàm công khai đều phải tuân theo quy ước này. Hàm
+private (``static``) không bắt buộc, nhưng nên làm vậy.
+
+Hàm mà giá trị trả về là kết quả của một phép tính (chứ không phải để báo thành
+công hay không) không thuộc quy tắc này. Thường chúng báo lỗi bằng một giá trị
+nằm ngoài miền hợp lệ, ví dụ các hàm trả về con trỏ dùng ``NULL`` hoặc cơ chế
+``ERR_PTR``.
+
+22) Đừng làm sập nhân
+---------------------
+
+Nói chung, quyết định làm sập nhân thuộc về người dùng, không phải lập trình viên
+nhân.
+
+**Tránh panic().** ``panic()`` nên được dùng thận trọng, chủ yếu trong lúc khởi
+động hệ thống. Ví dụ, chấp nhận được khi hết bộ nhớ trong lúc khởi động và không
+thể tiếp tục.
+
+**Dùng WARN() thay vì BUG().** Đừng thêm mã mới dùng bất kỳ biến thể nào của
+``BUG()``, như ``BUG()``, ``BUG_ON()`` hoặc ``VM_BUG_ON()``. Hãy dùng biến thể
+``WARN*()``, tốt nhất là ``WARN_ON_ONCE()``, kèm mã phục hồi nếu có thể. Mã phục
+hồi không bắt buộc nếu không có cách hợp lý để phục hồi ít nhất một phần.
+
+"Tôi quá lười xử lý lỗi" không phải là lý do để dùng ``BUG()``. Chỉ những hỏng
+hóc nội bộ nghiêm trọng, không thể tiếp tục, mới có thể dùng ``BUG()``, và cần
+có lời biện minh tốt.
+
+**Dùng WARN_ON_ONCE() thay vì WARN() hoặc WARN_ON().** Thường một điều kiện cảnh
+báo, nếu xảy ra, sẽ xảy ra nhiều lần. Điều này có thể làm đầy và cuộn vòng nhật
+ký của nhân, thậm chí làm hệ thống chậm đến mức việc ghi nhật ký quá mức trở
+thành một vấn đề mới.
+
+**Đừng dùng WARN() một cách tùy tiện.** ``WARN*()`` chỉ dành cho những tình huống
+bất ngờ, "không bao giờ nên xảy ra". Không dùng nó cho những gì mong đợi xảy ra
+trong hoạt động bình thường, cũng không dùng làm khẳng định trước hoặc sau điều
+kiện. Nếu có điều kiện có thể dễ dàng bị kích hoạt bởi hành động của không gian
+người dùng, đừng dùng ``WARN*()``. Nếu bạn cần thông báo một vấn đề cho người
+dùng, ``pr_warn_once()`` là lựa chọn thay thế.
+
+**Đừng lo về người dùng panic_on_warn.** Tùy chọn ``panic_on_warn`` của nhân
+được nhiều người bật. Đó là lý do mục "Đừng WARN tùy tiện" tồn tại. Tuy nhiên,
+việc có người dùng ``panic_on_warn`` không phải là lý do để tránh dùng
+``WARN*()`` một cách hợp lý. Vì ai bật ``panic_on_warn`` đã chủ động yêu cầu nhân
+sập khi ``WARN*()`` kích hoạt, và họ phải sẵn sàng đối mặt với hệ quả.
+
+**Dùng BUILD_BUG_ON() cho khẳng định lúc biên dịch.** Việc này được chấp nhận và
+khuyến khích, vì đó là khẳng định lúc biên dịch, không ảnh hưởng gì khi chạy.
+
+Các mục còn lại (chỉ tóm tắt)
+-----------------------------
+
+* **5) Typedef:** không dùng typedef cho struct và con trỏ, vì nó che giấu kiểu thật.
+  Chỉ dùng typedef cho đối tượng thật sự mờ (opaque), kiểu số nguyên cần phân
+  biệt rõ, hoặc các kiểu ``u8/u16/u32/u64`` và kiểu an toàn cho không gian
+  người dùng.
+* **9) Bạn đã làm rối nó:** dùng ``indent -kr -i8`` hoặc ``scripts/Lindent``, hoặc
+  ``clang-format`` để định dạng lại mã.
+* **10) Kconfig:** dòng dưới ``config`` thụt bằng một tab, đoạn ``help`` thụt thêm
+  hai khoảng trắng; tính năng nguy hiểm phải nêu rõ trong chuỗi mô tả.
+* **11) Cấu trúc dữ liệu:** dữ liệu có thể được nhiều luồng truy cập phải có bộ
+  đếm tham chiếu. Khóa (lock) không thay thế bộ đếm tham chiếu.
+* **12) Macro, enum và RTL:** tên macro hằng và nhãn enum viết hoa. Macro nhiều
+  câu lệnh phải bọc trong ``do { ... } while (0)``. Tránh macro điều khiển luồng
+  và macro phụ thuộc vào biến cục bộ có tên ma thuật.
+* **13) In thông báo của nhân:** dùng ``pr_*()``, ``dev_*()``; dùng
+  ``pr_debug()``/``dev_dbg()`` cho thông điệp gỡ lỗi, không in gỡ lỗi vô điều kiện.
+* **15) Bệnh inline:** chỉ dùng ``inline`` cho hàm nhỏ (không quá khoảng 3 dòng).
+* **17) Dùng bool:** ``bool`` là bí danh của ``_Bool`` trong C99. Tránh dùng
+  ``bool`` trong cấu trúc khi kích thước hoặc bố cục bộ nhớ quan trọng.
+* **18) Đừng phát minh lại macro của nhân:** dùng ``ARRAY_SIZE()``, ``min()``,
+  ``max()``, ``container_of()`` thay vì tự viết.
+* **19) Dòng cấu hình của trình soạn thảo:** không đưa vào mã nguồn.
+* **20) Hợp ngữ nội tuyến:** chỉ dùng khi cần; gói trong hàm nhỏ; hàm hợp ngữ lớn
+  nên đặt trong tệp ``.S``.
+* **21) Biên dịch có điều kiện:** hạn chế ``#ifdef`` trong tệp ``.c``; ưu tiên
+  ``IS_ENABLED()`` và hàm rỗng trong tệp tiêu đề. Ghi chú sau ``#endif`` dài.
+
-- 
2.56.0

