Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982248;
	b=OJ0t7VODVlFxufs+8sy62YMsEXopuQ3NQGHsnHUScoFrpSAialprgBHIOHIjFQTLRQ3m
	 fOFHHbmRA7afWUCyLwbnFybkXyHMwYJjYAOSu8wd+kPI9KSn+F2IJD5vCFUf+0naxTOxo
	 0eulbAfbkVtkbjyOySILLY08U5ns1Y2v2pz427a7uedexA5TGSrAGRDsmlAX5TwPvtgtN
	 tTFiNtzRk0xBxJ39RVxF1gEZ0BSgwvJeW7sv7P/rW7n9rmbSpJwDcSTxirDmm68h5I4Rk
	 KW937t0AfVi22WiVUAq79oi1fRLqS9b8b+2Utr/knGhIvgOQkNq2vLVG6O67bvHsmMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SQXJlOdHkYptUu6L1FAds66pyNOcYWKlcpFlKPqhYsA=;
	b=AL/DTA3ZLZ9IVred2xaC+dkqo0wLE0oprQ5AC0NONh74j18SWrw9rYrM90IuypWUFwmX
	 EIc83bCsWURducgOIWmNkWC94Rm+lnjbtqhtqbw7AYWgaWL014yGO/sH95nKAB6fz6EsE
	 kAOYm2ZYu/Ry/NnkduKslY36zt/rEhJKU2qivM+1wy+cMPtFdepQLQy8rMWXF4Ymzdy81
	 acOpz7MUegxoI6T+uUBaljC21q4SvU6jl+Tx+1jY/7emSGygeZmeYuS83mxYB72icHoI6
	 VRTqt16LO1gKCdBuUTvSM2xc8nWBcOKV5qQBKWD03Yxrt/xBGsuDzkannRDSy/5tsTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttnv22hK;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4666B606A695
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4666B606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttnv22hK
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so482984b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982237; x=1797587037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQXJlOdHkYptUu6L1FAds66pyNOcYWKlcpFlKPqhYsA=;
        b=ttnv22hKNz5M/z49LlLO0TRfkgwmcdotwOzYDGU75ljugtQ0I2+TRVLquAMWdxTS/h
         RvlzMBoh2VJJJu9vc8uZ9EtwTv6FgSjuml1jUic0xLUDIoukrbijFSMZJdb2eNArE1XO
         4ySPSn/qNsCB8XUXCTW3JNl2qscW2Dkth6a4qhUX9gmh5JbULRlZNjoLHW26ozusV1Do
         7Baoabcr7oozMAxX1hY7H6s7/egyinmV4LPZTrDMo7ubFxBGXPzNpS3UZklk/OoVrhvr
         hBX3mcV0b2qIP0bUJT8tUpBXHsqkAeBh95VwO8pOi4HpoyzwFBwb+aoNPMsI3qv03RRB
         BXSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982237; x=1797587037;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQXJlOdHkYptUu6L1FAds66pyNOcYWKlcpFlKPqhYsA=;
        b=QG1tSUxX6rrG3CLH0ycGSMKWJlWdYliH1wtmEt/b6GLntwnpmScMjTpR/MXdzP+twj
         RX6BC8PaL5lAHffUnrgb6AUKwG4HjjUC+jCgh+Yd88/fLPa4GM5WbycTGW95M6MYSwO2
         uRikKD1Zzu2SZ/7gp6RkJfo59rIUWBFy4+b0apmmq+4F2MvUgKvoddGzyOjmsQuFXF0z
         DKbu1pyrzhspLEVHBIRZdvKdnXCpnhxrZnQjh4++DoxDIv/bxV8f1f0pdkR9TbLVzfx0
         unQddEAQhKQPHgLcOixkef3FzguRnGgZDWQb+oJ+1yigFCFluQgytw4ued2izl8P4av1
         Sxtg==
X-Forwarded-Encrypted: i=1; AL+hErEm5Y5xwehfH8C/eqTNb13wU0rzEhhIgRvNXna4yCESFTwPaEo1Vsp6Y21xVyRy9tg4Pl6PhWR43ik+JdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhrb6c+J6QmTxPDh/sYasOs8eVoKwRb/Ds93Qx3B5X6bTdG3+W
	5TPk2ef/yE5U9JR0+8fujxc3W/utwK3ljTpLa8p+r9jxF5wv6nzru5iTn8Mv8irV790=
X-Gm-Gg: AZFdTZfZ26QH7cG+YBpdIcQEbE3cOFaY0o5RJTkQ6VFtPKvjpA1fcjIB4cfVAsfQPpn
	syQChmd3jqO2qUn9Lf/4sjDcqHEIPpxMblm0XNuk6ATy0J8x94Xv6xMwO/hb1wsDhFpwzDNmRe2
	JIvqucoH4Z4Pgtlf5SPeKdhW/LlH9tNoByL8flPm+hYILu8pCleyJfaP8vVCLl5WS6nCAluWXcF
	kifJGPHP2unXjG0t77zFXcvkVIvuzhOH69wiYGP79iVbdGRDkqljX4o+H9kYZCq3uUzfncDkSly
	hq2R/ge1Xw/TbcLkworP4x3DU0wl043ntaLx+0jxq2j+CoWh5l5q6hfYsYSB6ThWgxjQII3Xgxf
	RpLXxJNjiMcm3h7DVhv+OUwUem/DI5dXaJIovFh1sclZ7fHWwsVdXjXT2UceackEwgoyE7pUUu+
	Hx9HMQs/b7Z0L6ZQZU8WB/klf4oZ5oJBXe6QmqouFOXlRN8DBMTfenplKYO9quTm2h5r1PvpD5k
	vUweOAFkl2CWTw2CtwfRMjgnlD2nGr4qETWoVVuEYLFd53fOUwE2T3MY4EzmgqD4WxS2aUjXO5U
	wXWld3QyHOF8GwUa0ojezobd+juV8xUqdVbe7qF/CQ1MvFPSFbWHVMZGy/6vx3zCaj0vvQ8X7wX
	SJyK7Duam8NuvP7200KnNTWHO1vBmO0h9SCU=
X-Received: by 2002:a17:90b:4b92:b0:3b0:9deb:d991 with SMTP id 98e67ed59e1d1-3b8ba6caa2fmr1880157a91.35.1796982236121;
        Fri, 11 Dec 2026 01:43:56 -0800 (PST)
Received: from codespaces-0b46bb.ktkhmpmw22vebpok31ngjx2qsb.ix.internal.cloudapp.net ([23.97.62.117])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm2722140a91.6.2026.12.11.01.43.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:43:55 -0800 (PST)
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
Subject: [PATCH v2 06/10] docs/translations/vi_VN: summarize howto, coding-style and submitting-patches
Date: Fri, 11 Dec 2026 09:43:12 +0000
Message-ID: <20261211094327.45605-6-bobitanoshi2014@gmail.com>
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

Add Vietnamese summaries of howto, coding-style and submitting-patches
(clearly marked as summaries, not full translations) and set the
Vietnamese translation maintainer in MAINTAINERS and the index.

Claude-Session: https://claude.ai/code/session_01CY6mfC1JEHRmRrfMEH1SAH
Signed-off-by: Lê Đình Quốc Hưng <bobitanoshihung20140502@proton.me>
---
 Documentation/translations/vi_VN/index.rst    |   2 +-
 .../vi_VN/process/coding-style.rst            | 234 ++++++++++++++++++
 .../translations/vi_VN/process/howto.rst      | 158 ++++++++++++
 .../vi_VN/process/submitting-patches.rst      | 181 ++++++++++++++
 MAINTAINERS                                   |   2 +-
 5 files changed, 575 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/translations/vi_VN/process/coding-style.rst
 create mode 100644 Documentation/translations/vi_VN/process/howto.rst
 create mode 100644 Documentation/translations/vi_VN/process/submitting-patches.rst

diff --git a/Documentation/translations/vi_VN/index.rst b/Documentation/translations/vi_VN/index.rst
index 9d7b6801dea..ecb15df92d3 100644
--- a/Documentation/translations/vi_VN/index.rst
+++ b/Documentation/translations/vi_VN/index.rst
@@ -10,7 +10,7 @@ Tài liệu nhân Linux bằng tiếng Việt
 
 	\kerneldocCJKoff
 
-:người duy trì: bobbyshop-vui <akirasumeragi699@gmail.com>
+:người duy trì: Lê Đình Quốc Hưng <akirasumeragi699@gmail.com>
 
 Đây là trang gốc của tài liệu nhân Linux bằng tiếng Việt. Bản dịch hiện còn ở
 giai đoạn đầu và chưa đầy đủ. Các mục chưa được dịch sẽ được bổ sung dần.
diff --git a/Documentation/translations/vi_VN/process/coding-style.rst b/Documentation/translations/vi_VN/process/coding-style.rst
new file mode 100644
index 00000000000..8e88371e391
--- /dev/null
+++ b/Documentation/translations/vi_VN/process/coding-style.rst
@@ -0,0 +1,234 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _vi_VN_codingstyle:
+
+===============================================
+Tóm tắt: Phong cách lập trình của nhân Linux
+===============================================
+
+.. note::
+
+   Đây là bản **tóm tắt** bằng tiếng Việt, không phải bản dịch đầy đủ của
+   :ref:`codingstyle`. Bản gốc có nhiều ví dụ mã và phần giải thích; khi cần
+   chi tiết hãy đọc bản tiếng Anh, là bản chính thức duy nhất. Công cụ
+   ``scripts/checkpatch.pl`` giúp phát hiện phần lớn vi phạm.
+
+Tài liệu gốc mô tả phong cách lập trình ưa dùng của nhân. Phong cách mang tính
+cá nhân, tác giả không ép buộc ai, nhưng đó là điều áp dụng cho mọi mã mà ông
+phải duy trì, nên hãy ít nhất cân nhắc các điểm dưới đây.
+
+1) Thụt lề
+==========
+
+Dùng ký tự tab, rộng 8 ký tự. Không dùng khoảng trắng để thụt lề. Thụt lề rộng
+giúp nhìn rõ khối mã bắt đầu và kết thúc ở đâu; nếu thấy mã bị thụt quá sâu
+(quá 3 cấp) thì đó là dấu hiệu nên viết lại hàm. Trong ``switch``, đặt nhãn
+``case`` thẳng hàng với ``switch`` thay vì thụt vào. Không đặt nhiều câu lệnh
+hoặc nhiều phép gán trên một dòng, và không để khoảng trắng thừa ở cuối dòng.
+
+2) Ngắt dòng dài và chuỗi dài
+=============================
+
+Giới hạn ưa dùng cho độ dài một dòng là 80 cột. Câu lệnh dài hơn nên được ngắt
+thành các đoạn hợp lý, trừ khi vượt 80 cột giúp dễ đọc hơn đáng kể và không
+che giấu thông tin. Phần ngắt ra phải ngắn hơn và thụt vào đáng kể. Không ngắt
+các chuỗi mà người dùng nhìn thấy (như thông điệp ``printk``) vì làm vậy gây
+khó khăn khi tìm kiếm chuỗi bằng grep.
+
+3) Đặt dấu ngoặc nhọn và khoảng trắng
+=====================================
+
+Dấu ``{`` mở khối đặt cuối dòng của câu lệnh (kiểu K&R), dấu ``}`` đóng đứng
+một mình trên dòng, trừ khi theo sau là phần tiếp của cùng câu lệnh (ví dụ
+``else`` hay ``while`` của ``do``). Riêng định nghĩa hàm thì dấu ``{`` mở nằm
+trên dòng riêng. Không dùng dấu ngoặc nhọn cho một câu lệnh đơn, nhưng nếu một
+nhánh của ``if`` cần ngoặc thì dùng cho cả hai nhánh.
+
+Về khoảng trắng: đặt một khoảng trắng sau các từ khóa ``if``, ``switch``,
+``case``, ``for``, ``do``, ``while`` (nhưng không sau ``sizeof``, ``typeof``,
+``alignof``, ``__attribute__``); không có khoảng trắng bên trong ngoặc đơn; khi
+khai báo con trỏ, dấu ``*`` dính vào tên biến hoặc hàm chứ không dính vào kiểu;
+đặt một khoảng trắng quanh hầu hết toán tử hai ngôi và tam ngôi, nhưng không
+đặt sau toán tử một ngôi hay quanh ``.`` và ``->``.
+
+4) Đặt tên
+==========
+
+Tên phải ngắn gọn và rõ nghĩa. Dùng chữ thường với dấu gạch dưới để phân tách
+từ; không dùng kiểu CamelCase hay ký pháp Hungary (mã hóa kiểu vào tên). Biến
+cục bộ dùng tên ngắn (``i`` cho biến đếm vòng lặp, ``tmp``), biến toàn cục và
+hàm toàn cục cần tên mô tả đầy đủ. Tránh dùng từ "master/slave" và
+"blacklist/whitelist" trong tên mới.
+
+5) Typedef
+==========
+
+Nói chung đừng dùng typedef cho struct và con trỏ, vì nó che giấu kiểu thật.
+Typedef chỉ hợp lý trong một số trường hợp, như các đối tượng thật sự mờ
+(opaque) mà người dùng không được truy cập trực tiếp, các kiểu số nguyên cần
+tránh nhầm lẫn, hoặc kiểu theo chuẩn C99 như ``u8``/``u16``/``u32``/``u64``.
+
+6) Hàm
+======
+
+Hàm nên ngắn, chỉ làm một việc và làm tốt. Một hàm nên vừa trên một hoặc hai
+màn hình văn bản và số biến cục bộ không nên vượt 5-10. Hàm phức tạp mà ngắn
+vẫn có thể chấp nhận; hàm đơn giản nhưng dài (ví dụ ``switch`` lớn) thì được.
+Khi viết nguyên mẫu hàm, kèm tên tham số có nghĩa và không dùng từ khóa
+``extern``.
+
+7) Thoát hàm tập trung
+======================
+
+Dùng ``goto`` để thoát hàm tập trung khi hàm có nhiều đường thoát và phải dọn
+dẹp chung. Đặt tên nhãn theo việc nó làm (như ``out_free_buffer:``), không đặt
+kiểu ``err1``. Cách này giảm lặp mã dọn dẹp và tránh lỗi quên giải phóng tài
+nguyên.
+
+8) Chú thích
+============
+
+Chú thích là tốt nhưng chú thích quá mức là có hại. Chú thích nên giải thích
+mã làm gì và vì sao, không phải làm như thế nào; tránh chú thích bên trong thân
+hàm. Dùng kiểu ``/* ... */``, không dùng ``//``. Chú thích nhiều dòng theo kiểu
+mỗi dòng bắt đầu bằng dấu ``*`` thẳng cột. Dữ liệu cũng cần chú thích, đặc biệt
+là các trường của cấu trúc và biến toàn cục. Dùng kernel-doc cho hàm và kiểu
+công khai.
+
+9) Bạn đã làm rối nó
+====================
+
+Nếu mã của bạn không theo đúng phong cách, hãy dùng công cụ như ``indent`` hoặc
+``clang-format`` (kèm tệp ``.clang-format`` của nhân), và cấu hình trình soạn
+thảo cho phù hợp (ví dụ chương trình Emacs trong tài liệu gốc).
+
+10) Tệp cấu hình Kconfig
+========================
+
+Với các tệp Kconfig trong cây mã nguồn, các dòng dưới ``config`` thụt bằng một
+tab, còn đoạn trợ giúp (``help``) thụt thêm hai khoảng trắng. Ví dụ:
+
+.. code-block:: none
+
+	config AUDIT
+		bool "Auditing support"
+		depends on NET
+		help
+		  Bật hạ tầng kiểm toán có thể dùng cùng một phân hệ khác của nhân.
+
+Tính năng nguy hiểm (ví dụ ghi vào một số hệ thống tệp) phải nêu rõ điều đó
+ngay trong chuỗi mô tả, ví dụ "ADFS write support (DANGEROUS)". Xem thêm
+``Documentation/kbuild/kconfig-language.rst``.
+
+11) Cấu trúc dữ liệu
+====================
+
+Cấu trúc dữ liệu có thể nhìn thấy ngoài luồng đã tạo ra nó phải có bộ đếm tham
+chiếu (reference counter). Khóa (lock) không thay thế cho bộ đếm tham chiếu.
+Khi có nhiều người dùng, hãy dùng hai mức bộ đếm tham chiếu nếu cần.
+
+12) Macro, Enum và RTL
+======================
+
+Tên của macro định nghĩa hằng và các nhãn trong enum viết hoa. Macro giống hàm
+nên được thay bằng hàm ``inline`` khi có thể. Macro nhiều câu lệnh phải được
+bọc trong ``do { ... } while (0)``; tham số macro nên đặt trong ngoặc đơn; tránh
+macro có tác dụng phụ và macro phụ thuộc vào biến cục bộ ma thuật. Đặt tên biến
+cục bộ trong macro cẩn thận để tránh va chạm tên.
+
+13) In thông điệp của nhân
+==========================
+
+Thông điệp của nhân nên rõ ràng, ngắn gọn, đúng chính tả và đúng ngữ pháp. Ưu
+tiên các hàm ``pr_xxx()`` và ``dev_xxx()``, hoặc ``netdev_xxx()`` cho thiết bị
+mạng, thay vì ``printk`` trực tiếp. Khi gỡ lỗi, dùng ``pr_debug()`` hoặc
+``dev_dbg()`` để người dùng bật/tắt được bằng dynamic debug. Không in thông
+điệp gỡ lỗi vô điều kiện.
+
+14) Cấp phát bộ nhớ
+===================
+
+Nhân cung cấp các bộ cấp phát đa dụng: kmalloc(), kzalloc(), kmalloc_objs(),
+kzalloc_objs(), vmalloc() và vzalloc(). Cách ưu tiên khi truyền kích thước của
+struct là ``p = kmalloc_obj(*p, ...);`` thay vì viết tên struct, vì cách viết
+tên struct làm giảm khả năng đọc và dễ gây lỗi khi đổi kiểu con trỏ mà quên đổi
+sizeof. Với mảng, dùng ``kmalloc_objs(*p, n, ...)``; với mảng được khởi tạo về 0,
+dùng ``kzalloc_objs(*p, n, ...)``. Cả hai đều kiểm tra tràn khi tính n * sizeof(...)
+và trả về NULL nếu tràn. Không cần ép kiểu giá trị ``void *`` trả về.
+
+Các hàm cấp phát này đều in stack dump khi thất bại nếu không có __GFP_NOWARN,
+nên không cần in thêm thông báo lỗi khi nhận NULL.
+
+15) "Bệnh" inline
+=================
+
+Đừng lạm dụng ``inline``. Chỉ nên dùng cho hàm nhỏ, tối đa khoảng 3 dòng mã
+(trừ trường hợp có hằng số đã biết lúc biên dịch giúp loại bỏ phần lớn mã).
+Hàm ``static`` được dùng đúng một lần thì trình biên dịch tự quyết định inline.
+
+16) Giá trị và tên trả về của hàm
+=================================
+
+Hàm có tên là một hành động hoặc câu lệnh mệnh lệnh nên trả về mã lỗi kiểu số
+nguyên: 0 nếu thành công, ``-E...`` nếu thất bại. Hàm có tên là một vị từ
+(predicate) như "is...", "has..." nên trả về boolean: 0 là sai, khác 0 là
+đúng. Hàm trả về con trỏ dùng ``NULL``, ``ERR_PTR()`` và ``IS_ERR()`` theo quy
+ước tài liệu gốc.
+
+17) Dùng bool
+=============
+
+Có thể dùng kiểu ``bool`` cho giá trị đúng/sai. Tránh dùng ``bool`` trong cấu
+trúc dữ liệu cần tiết kiệm bộ nhớ hoặc có yêu cầu bố cục chặt, và cần chú ý
+nếu thao tác với ``bool`` trong mảng hay cấu trúc quan trọng về cache.
+
+18) Đừng phát minh lại macro của nhân
+=====================================
+
+Hãy dùng các macro và hàm đã có trong ``include/linux/`` như ``ARRAY_SIZE()``,
+``min()``, ``max()``, ``swap()``, ``container_of()`` thay vì tự viết lại.
+
+19) Dòng chỉnh sửa của trình soạn thảo và những thứ thừa khác
+==============================================================
+
+Không đưa vào mã nguồn các dòng cấu hình riêng cho trình soạn thảo (modeline),
+vì mỗi người có cấu hình riêng và việc đó làm rác mã.
+
+20) Hợp ngữ nội tuyến (inline assembly)
+=======================================
+
+Hợp ngữ nội tuyến chỉ dùng khi cần thiết và nên gói trong hàm hoặc macro
+riêng, theo từng kiến trúc, trong các tệp phụ thuộc kiến trúc. Gom nhiều dòng
+hợp ngữ vào cùng một khối ``asm`` khi cần giữ nguyên thứ tự.
+
+21) Biên dịch có điều kiện
+==========================
+
+Hạn chế ``#ifdef`` trong tệp ``.c``; ưu tiên đặt điều kiện trong tệp tiêu đề
+(header) và dùng hàm rỗng trong trường hợp bị tắt, để mã dùng chúng không cần
+``#ifdef``. Dùng ``IS_ENABLED()`` thay cho ``#ifdef CONFIG_...`` khi có thể
+để trình biên dịch vẫn kiểm tra cú pháp của mã bị tắt. Ghi chú sau ``#endif``
+để biết nó đóng điều kiện nào.
+
+22) Không làm sập nhân
+======================
+
+* Tránh dùng ``panic()``. Hầu như không bao giờ nên dùng; trừ khi thật sự
+  không còn cách tiếp tục an toàn.
+* Dùng ``WARN()`` thay vì ``BUG()``. ``BUG()`` hầu như luôn là sai; hãy báo
+  lỗi bằng ``WARN()`` rồi xử lý lỗi một cách êm thấm nếu có thể.
+* Dùng ``WARN_ON_ONCE()`` thay vì ``WARN()`` hay ``WARN_ON()`` để tránh tràn
+  nhật ký.
+* Đừng dùng ``WARN`` tùy tiện: chỉ dùng cho tình huống thật sự bất ngờ và
+  không nên xảy ra, không phải để báo lỗi người dùng gây ra.
+* Đừng lo về những người dùng ``panic_on_warn``. Họ đã chủ động yêu cầu nhân
+  sập khi có ``WARN*()``, nên không phải lý do để né ``WARN*()``.
+* Dùng ``BUILD_BUG_ON()`` cho các khẳng định lúc biên dịch, vì nó không ảnh
+  hưởng gì lúc chạy.
+
+Phụ lục: Tài liệu tham khảo
+===========================
+
+Bản gốc liệt kê sách *The C Programming Language* (Kernighan và Ritchie),
+*The Practice of Programming* (Kernighan và Pike), các sổ tay GNU và bài nói
+Kernel CodingStyle của Greg Kroah-Hartman tại OLS 2002.
diff --git a/Documentation/translations/vi_VN/process/howto.rst b/Documentation/translations/vi_VN/process/howto.rst
new file mode 100644
index 00000000000..5bdc118fd2b
--- /dev/null
+++ b/Documentation/translations/vi_VN/process/howto.rst
@@ -0,0 +1,158 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _vi_VN_process_howto:
+
+=====================================================
+Tóm tắt: Hướng dẫn phát triển nhân Linux (HOWTO)
+=====================================================
+
+.. note::
+
+   Đây là bản **tóm tắt** bằng tiếng Việt, không phải bản dịch đầy đủ của
+   :ref:`process_howto`. Khi cần chi tiết hoặc có điểm chưa rõ, hãy đọc bản
+   tiếng Anh, là bản chính thức duy nhất.
+
+Tài liệu gốc hướng dẫn cách trở thành nhà phát triển nhân Linux và cách làm
+việc với cộng đồng phát triển nhân. Nó cố ý không bàn về khía cạnh kỹ thuật
+của lập trình nhân, mà chỉ chỉ hướng cho bạn.
+
+Kiến thức nền
+=============
+
+Nhân được viết chủ yếu bằng C, một số phần phụ thuộc kiến trúc viết bằng hợp
+ngữ. Bạn cần hiểu tốt C; chỉ cần hợp ngữ nếu làm việc mức thấp cho một kiến
+trúc cụ thể. Nhân dùng GNU C và bộ công cụ GNU, tuân theo ISO C11 nhưng dùng
+thêm nhiều phần mở rộng. Nhân là môi trường C độc lập (freestanding), không
+dựa vào thư viện C chuẩn, nên phép chia long long tùy ý và số thực dấu phẩy
+động không được phép dùng. Cộng đồng đa dạng và có chuẩn mực cao về mã, phong
+cách và quy trình; hãy tìm hiểu các chuẩn mực này trước, đừng mong người khác
+thích nghi theo cách làm của bạn hay công ty bạn.
+
+Vấn đề pháp lý
+==============
+
+Mã nguồn nhân phát hành theo GPL (xem tệp COPYING). Quy tắc cấp phép và cách
+dùng mã định danh SPDX nằm trong ``Documentation/process/license-rules.rst``.
+Nếu có thắc mắc về giấy phép, hãy hỏi luật sư, đừng hỏi trên danh sách thư của
+nhân vì những người ở đó không phải luật sư.
+
+Tài liệu cần đọc
+================
+
+Tài liệu gốc liệt kê các tài liệu bắt buộc đọc trong cây mã nguồn:
+
+* ``Documentation/admin-guide/README.rst``: bối cảnh ngắn về nhân và cách cấu
+  hình, biên dịch nhân. Người mới nên bắt đầu từ đây.
+* ``Documentation/process/changes.rst``: phiên bản tối thiểu của các gói phần
+  mềm cần để biên dịch và chạy nhân.
+* ``Documentation/process/coding-style.rst``: phong cách lập trình của nhân.
+  Mọi mã mới phải tuân theo.
+* ``Documentation/process/submitting-patches.rst``: cách tạo và gửi bản vá.
+* ``Documentation/process/stable-api-nonsense.rst``: lý do nhân cố ý không có
+  API ổn định bên trong.
+* ``Documentation/process/security-bugs.rst``: cách báo lỗi bảo mật.
+* ``Documentation/process/management-style.rst``: cách những người duy trì nhân
+  làm việc.
+* ``Documentation/process/stable-kernel-rules.rst``: quy tắc về các bản phát
+  hành stable.
+* ``Documentation/process/kernel-docs.rst``: danh sách tài liệu bên ngoài.
+* ``Documentation/process/applying-patches.rst``: bản vá là gì và cách áp dụng.
+
+Tài liệu có thể dựng thành PDF hoặc HTML bằng ``make pdfdocs`` và
+``make htmldocs`` từ thư mục gốc của mã nguồn nhân.
+
+Trở thành nhà phát triển nhân
+=============================
+
+Nếu chưa biết gì về phát triển nhân, hãy xem dự án Linux KernelNewbies
+(https://kernelnewbies.org), có danh sách thư và kênh IRC. Nếu chưa biết bắt
+đầu từ đâu, dự án Kernel Janitors (https://kernelnewbies.org/KernelJanitors)
+liệt kê các việc dọn dẹp khá đơn giản để làm quen với việc đưa bản vá vào nhân.
+Trước khi sửa mã, hãy hiểu mã đó hoạt động ra sao; có thể dùng
+https://elixir.bootlin.com/ để duyệt mã nguồn.
+
+Quy trình phát triển
+====================
+
+Có vài nhánh nhân chính và nhiều nhánh riêng cho từng phân hệ:
+
+* **Cây mainline** do Linus Torvalds duy trì. Ngay sau khi một bản nhân được
+  phát hành là cửa sổ hai tuần để người duy trì gửi các thay đổi lớn. Sau đó
+  ra bản -rc1 và trọng tâm chuyển sang làm bản nhân thật ổn định, chủ yếu chỉ
+  sửa hồi quy (regression). Cứ khoảng mỗi tuần lại có một bản -rc mới, cả chu
+  kỳ kéo dài chừng 6 tuần. Không ai biết trước khi nào bản nhân được phát
+  hành, vì nó phát hành theo tình trạng lỗi chứ không theo lịch định sẵn.
+* **Các cây stable** (phiên bản gồm 3 phần) chứa các bản sửa nhỏ và quan trọng
+  cho lỗi bảo mật hoặc hồi quy nghiêm trọng. Chúng do nhóm stable duy trì,
+  thường phát hành mỗi hai tuần. Quy tắc nằm trong
+  ``Documentation/process/stable-kernel-rules.rst``.
+* **Các cây riêng của phân hệ**: người duy trì các phân hệ công bố trạng thái
+  phát triển của mình trong các kho mã. Địa chỉ nằm trong tệp MAINTAINERS. Bản
+  vá được xét duyệt chủ yếu qua danh sách thư, nhiều phân hệ theo dõi bằng công
+  cụ patchwork (https://patchwork.kernel.org/).
+* **linux-next** là cây kiểm thử tích hợp, nơi hầu hết các cây phân hệ được kéo
+  vào gần như hằng ngày trước khi vào mainline.
+
+Báo lỗi và xử lý báo cáo lỗi
+============================
+
+Cách báo lỗi nhân được mô tả trong
+``Documentation/admin-guide/reporting-issues.rst``. Sửa các lỗi do người khác
+báo là một cách rất tốt để rèn kỹ năng và được cộng đồng ghi nhận: hãy chọn một
+phân hệ bạn quan tâm, xem trong MAINTAINERS lỗi của phân hệ đó được báo ở đâu,
+tìm các báo cáo gần đây và giúp nếu có thể. Có thể xem thêm
+https://bugzilla.kernel.org.
+
+Danh sách thư
+=============
+
+Hầu hết nhà phát triển nhân cốt lõi tham gia Linux Kernel Mailing List (xem
+https://subspace.kernel.org/subscribing.html; kho lưu trữ tại
+https://lore.kernel.org/linux-kernel/). Hãy tìm trong kho lưu trữ trước khi
+đăng một chủ đề. Mỗi phân hệ thường có danh sách thư riêng, xem MAINTAINERS.
+
+Một số thói quen tốt khi dùng danh sách thư: đừng bỏ ai khỏi danh sách CC mà
+không có lý do chính đáng; giữ nguyên ngữ cảnh và dòng ghi tên người được trích
+dẫn, và trả lời xen kẽ giữa các đoạn trích thay vì viết ở đầu thư; bản vá phải
+ở dạng văn bản thuần, không đính kèm hay nén; dùng chương trình thư không làm
+hỏng khoảng trắng và ký tự tab (thử gửi cho chính mình rồi áp dụng bản vá).
+Trên hết, hãy tôn trọng những người đăng ký khác.
+
+Làm việc với cộng đồng
+======================
+
+Mục tiêu của cộng đồng là có được bản nhân tốt nhất có thể; bản vá của bạn
+được xét duyệt chỉ dựa trên giá trị kỹ thuật. Hãy chờ đợi lời phê bình, bình
+luận, yêu cầu thay đổi, yêu cầu biện minh, hoặc sự im lặng (nếu im lặng, chờ vài
+ngày rồi gửi lại). Đừng mong bản vá được chấp nhận không cần hỏi, đừng phòng
+thủ, đừng lờ bình luận, và đừng gửi lại mà không sửa gì. Nhận một danh sách cả
+chục điều cần sửa cho bản vá đầu tiên là bình thường, không nhằm vào cá nhân bạn.
+
+Khác biệt giữa cộng đồng nhân và cấu trúc doanh nghiệp
+======================================================
+
+Nên nói: giải quyết được nhiều vấn đề, xóa được nhiều dòng mã, đã thử trên
+nhiều kiến trúc, gửi thành loạt bản vá nhỏ, cải thiện hiệu năng. Nên tránh
+nói: "bên AIX/Solaris làm vậy nên là tốt", "tôi làm 20 năm rồi", "công ty tôi
+cần cái này để kiếm tiền", "đây là tài liệu thiết kế 1000 trang", "bản vá 5000
+dòng", hay "tôi có hạn chót nên cần áp dụng ngay". Giao tiếp qua thư điện tử và
+IRC mang tính vô danh nên không có phân biệt đối xử về giới hay chủng tộc. Rào
+cản ngôn ngữ có thể gây khó, nên hãy đọc lại thư để chắc chắn tiếng Anh dễ hiểu
+trước khi gửi.
+
+Chia nhỏ, biện minh và ghi tài liệu cho thay đổi
+================================================
+
+* **Chia nhỏ thay đổi.** Cộng đồng không hoan nghênh khối mã lớn đổ vào một
+  lúc. Hãy đưa ra đề xuất sớm, chia thành các phần nhỏ độc lập; bản vá nhỏ dễ
+  xét duyệt, dễ gỡ lỗi và dễ được áp dụng hơn. Nhưng đừng gửi 50 thư cùng lúc,
+  và không chấp nhận gửi bản vá dở dang với ý định "sửa sau". Hãy viết lại, đơn
+  giản hóa hoặc sắp xếp lại bản vá trước khi gửi: người xét duyệt muốn thấy lời
+  giải gọn gàng, không phải quá trình thử sai của bạn.
+* **Biện minh thay đổi.** Tính năng mới phải được chứng minh là cần thiết và
+  hữu ích.
+* **Ghi tài liệu cho thay đổi.** Phần mô tả trong thư sẽ trở thành ChangeLog
+  của bản vá và được lưu mãi mãi. Nó nên nêu: vì sao cần thay đổi, cách thiết
+  kế tổng thể, chi tiết triển khai và kết quả kiểm thử.
+
+Người duy trì tài liệu gốc: Greg Kroah-Hartman.
diff --git a/Documentation/translations/vi_VN/process/submitting-patches.rst b/Documentation/translations/vi_VN/process/submitting-patches.rst
new file mode 100644
index 00000000000..9fd3a2bd5fc
--- /dev/null
+++ b/Documentation/translations/vi_VN/process/submitting-patches.rst
@@ -0,0 +1,181 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _vi_VN_submittingpatches:
+
+======================================================================
+Tóm tắt: Gửi bản vá, hướng dẫn thiết yếu để đưa mã của bạn vào nhân
+======================================================================
+
+.. note::
+
+   Đây là bản **tóm tắt** bằng tiếng Việt, không phải bản dịch đầy đủ của
+   :ref:`submittingpatches`. Bản gốc có nhiều ví dụ và quy tắc chi tiết (nhất
+   là về các thẻ và định dạng bản vá); khi cần hãy đọc bản tiếng Anh, là bản
+   chính thức duy nhất.
+
+Tài liệu gốc là tập hợp các gợi ý giúp tăng đáng kể khả năng thay đổi của bạn
+được chấp nhận. Nó giả định bạn dùng ``git`` để chuẩn bị bản vá. Xem thêm
+``Documentation/process/development-process.rst`` và
+``Documentation/process/submit-checklist.rst``; riêng bản vá device tree bindings
+xem ``Documentation/devicetree/bindings/submitting-patches.rst``.
+
+Lấy cây mã nguồn hiện tại
+=========================
+
+Bắt đầu từ kho mainline
+(``git clone git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git``),
+nhưng lưu ý rằng nhiều người duy trì phân hệ muốn thấy bản vá được chuẩn bị
+trên cây của họ. Tìm mục **T:** của phân hệ trong tệp MAINTAINERS, hoặc hỏi
+trực tiếp người duy trì.
+
+Mô tả thay đổi của bạn
+======================
+
+Phần mô tả (changelog) cần: nêu vấn đề bạn đang giải quyết và thuyết phục người
+xét duyệt rằng nó đáng sửa; mô tả tác động đến người dùng (nhiều bản nhân chạy
+thực tế chỉ chọn lọc một số bản vá từ upstream, nên hãy ghi mọi thông tin giúp
+định tuyến thay đổi của bạn); với vấn đề hiệu năng hãy đưa số liệu đo; mô tả
+giải pháp, tốt nhất theo thể mệnh lệnh ("make xyzzy do frotz", chứ không phải
+"This patch makes..."); và tham chiếu commit bằng 12 ký tự đầu của mã băm cùng
+tiêu đề của nó. Mô tả được ngắt dòng ở 75 cột (trừ các thẻ). Không nên chỉ
+dùng đường dẫn tới tài liệu bên ngoài mà không tóm tắt lại trong commit message.
+
+Tách các thay đổi
+=================
+
+Mỗi thay đổi logic riêng tách thành một bản vá riêng, mỗi bản vá phải đúng và
+biên dịch được độc lập, để dễ xét duyệt và dễ dùng ``git bisect``. Nhưng nếu
+nhiều thay đổi cùng làm việc thì phải gộp lại thành một bản vá. Đừng trộn việc
+sửa phong cách, chuyển mã, hay thay đổi chức năng vào cùng một bản vá.
+
+Kiểm tra phong cách thay đổi
+============================
+
+Kiểm tra bằng ``scripts/checkpatch.pl``. Công cụ này không phải lúc nào cũng
+đúng, hãy dùng phán đoán của bạn, nhưng bạn phải có khả năng biện minh cho mọi
+vi phạm còn sót lại. Xem ``Documentation/process/coding-style.rst``.
+
+Chọn người nhận bản vá
+======================
+
+Dùng ``scripts/get_maintainer.pl`` (truyền đường dẫn các bản vá làm đối số) để
+tìm người duy trì và danh sách thư cần gửi tới. Luôn CC danh sách thư liên quan.
+Nếu không chắc, gửi tới ``linux-kernel@vger.kernel.org``. Với bản vá có hàm ý bảo mật, trước hết đọc ``Documentation/process/security-bugs.rst`` để biết lỗi nào phải xử lý riêng tư. Phần lớn bản vá như vậy vẫn đăng công khai bình thường; chỉ chương trình tái hiện và mã khai thác là tuyệt đối không đăng công khai. Bản vá có tác
+động tới giao diện không gian người dùng nên được CC tới
+``linux-api@vger.kernel.org``.
+
+Chỉ văn bản thuần: không MIME, không liên kết, không nén, không đính kèm
+========================================================================
+
+Bản vá phải nằm trong thân thư, ở dạng văn bản thuần, để người xét duyệt có thể
+trích dẫn và bình luận từng dòng. Chương trình thư không được làm hỏng khoảng
+trắng hay ngắt dòng. Có thể dùng ``git send-email`` để gửi. Chi tiết xem
+``Documentation/process/email-clients.rst``.
+
+Trả lời các bình luận xét duyệt
+===============================
+
+Hầu như chắc chắn bạn sẽ nhận được bình luận. Hãy phản hồi từng bình luận, sửa
+mã nếu bình luận đúng, hoặc giải thích rõ ràng vì sao không sửa. Ghi chú trong
+bản vá các thay đổi giữa các phiên bản. Đừng bực bội và đừng bỏ qua bình luận.
+Người xét duyệt tốn công sức, hãy cảm ơn họ.
+
+Dùng trả lời xen kẽ đã cắt gọn trong thảo luận qua thư
+======================================================
+
+Trích dẫn vừa đủ phần đang trả lời và viết câu trả lời ngay bên dưới phần trích
+đó, thay vì viết lên đầu thư (top-posting); xóa các phần không còn liên quan.
+
+Đừng nản lòng, cũng đừng nóng vội
+=================================
+
+Nếu bạn không nhận được phản hồi trong vài tuần (thường 2-3 tuần), hãy kiểm tra
+lại bạn đã gửi đúng người và đúng danh sách chưa. Chờ ít nhất một tuần trước khi
+gửi lại hoặc nhắc người xét duyệt (trừ trường hợp khẩn cấp), và có thể gửi lại
+với từ "RESEND" trong dòng tiêu đề nếu bản vá không có thay đổi nào.
+
+Ghi PATCH trong dòng tiêu đề
+============================
+
+Dòng tiêu đề thư nên có tiền tố ``[PATCH]`` (hoặc ``[PATCH v2]``, ``[PATCH
+v2 3/5]``...) để người duy trì phân biệt bản vá với các thư thảo luận khác.
+``git format-patch`` làm việc này giúp bạn. Dùng ``RFC`` để đánh dấu đây là yêu
+cầu bình luận chứ chưa phải bản vá để áp dụng.
+
+Ký tên cho công việc của bạn: Developer's Certificate of Origin
+===============================================================
+
+Để theo dõi nguồn gốc bản vá, nhân dùng thẻ ``Signed-off-by:``, thể hiện bạn
+đã đọc và đồng ý với Developer's Certificate of Origin (DCO). Về cơ bản, DCO
+xác nhận rằng bạn có quyền nộp đóng góp theo giấy phép của dự án: tự bạn viết
+nó, hoặc nó dựa trên mã có giấy phép tương thích, hoặc nó do người khác cung
+cấp cho bạn với chứng nhận đó; và bạn hiểu rằng đóng góp (kể cả tên và địa chỉ
+thư của bạn) được lưu công khai. Dùng ``git commit -s`` để thêm thẻ. Chỉ con
+người mới ký được DCO. Cần dùng tên thật (không dùng biệt danh hay tên ẩn
+danh).
+
+Khi nào dùng Acked-by:, Cc: và Co-developed-by:
+===============================================
+
+* ``Acked-by:`` thể hiện người được nêu tên (thường là người duy trì phần mã bị
+  ảnh hưởng) đồng ý với bản vá, nhưng không phải là xét duyệt kỹ.
+* ``Cc:`` là người nhận bản vá để họ biết và có cơ hội bình luận.
+* ``Co-developed-by:`` ghi nhận người cùng viết bản vá, và phải đi kèm thẻ
+  ``Signed-off-by:`` của chính người đó, ngay sau thẻ Co-developed-by.
+
+Dùng Reported-by:, Tested-by:, Reviewed-by:, Suggested-by: và Fixes:
+=====================================================================
+
+* ``Reported-by:`` ghi nhận người đã báo lỗi mà bản vá sửa (cần được phép nếu
+  báo lỗi riêng tư); nên kèm thẻ ``Closes:`` có liên kết tới báo cáo.
+* ``Tested-by:`` ghi nhận người đã kiểm thử bản vá.
+* ``Reviewed-by:`` thể hiện người xét duyệt đã tuyên bố theo Reviewer's
+  statement of oversight (đã xem xét kỹ về mặt kỹ thuật).
+* ``Suggested-by:`` ghi nhận người đề xuất ý tưởng.
+* ``Fixes:`` chỉ ra commit mà bản vá này sửa lỗi, theo định dạng 12 ký tự
+  đầu mã băm kèm tiêu đề trong ngoặc kép; nó giúp đưa bản sửa vào các nhánh
+  stable.
+
+Khi gắn thẻ cho một người, cần được sự cho phép rõ ràng của họ, trừ Cc:, Reported-by: và Suggested-by:. Với ba thẻ này, được ngầm cho phép nếu người đó từng đóng góp cho nhân bằng đúng tên và địa chỉ thư (theo lore hoặc lịch sử commit); riêng Reported-by: và Suggested-by: thì báo cáo hoặc đề xuất phải được đưa ra công khai. Bugzilla.kernel.org là nơi công khai nhưng địa chỉ thư ở đó là riêng tư, không đưa vào thẻ trừ khi người đó đã dùng địa chỉ ấy trong các đóng góp trước.
+
+Định dạng bản vá chuẩn
+======================
+
+Một bản vá chuẩn gồm: dòng ``From:`` (tác giả), dòng ``Subject:`` có dạng
+``[PATCH] phân hệ: tóm tắt ngắn gọn``, phần thân mô tả đã ngắt ở 75 cột, các thẻ
+(``Signed-off-by:``, ``Fixes:``...), một dòng ``---`` rồi đến ghi chú (không
+đưa vào commit, ví dụ thay đổi giữa các phiên bản) và nội dung diff theo định
+dạng unified (``diff -up`` hoặc ``git diff``), tính từ thư mục gốc của mã nguồn
+nhân. Với loạt nhiều bản vá, gửi thêm một thư giới thiệu (cover letter) đánh số
+0/N.
+
+In-Reply-To tường minh
+======================
+
+Khi gửi loạt bản vá hoặc phiên bản mới, có thể thêm tiêu đề In-Reply-To: tường minh
+(ví dụ khi dùng git send-email) để liên kết bản vá với thảo luận trước đó, chẳng hạn
+liên kết bản sửa lỗi với báo cáo lỗi. Tuy nhiên, với loạt nhiều bản vá nên tránh dùng
+In-Reply-To: để nối tới các phiên bản cũ của loạt đó, để tránh một rừng tham chiếu khó
+quản lý trong trình đọc thư. Nếu cần liên kết tới phiên bản cũ, hãy dùng dịch vụ chuyển
+hướng https://lore.kernel.org/ trong nội dung thư giới thiệu.
+
+Cung cấp thông tin cây cơ sở
+============================
+
+Khi gửi loạt bản vá, hãy cho biết chúng dựa trên cây cơ sở nào (ví dụ bằng
+``git format-patch --base``), để người xét duyệt và công cụ kiểm thử tự động áp
+dụng được chính xác.
+
+Công cụ
+=======
+
+Có nhiều công cụ giúp tạo, kiểm tra và gửi bản vá (``git``, ``checkpatch.pl``,
+``get_maintainer.pl``, ``b4``...). Một số người duy trì có thể có hướng dẫn riêng,
+xem ``Documentation/process/maintainer-handbooks.rst``.
+
+Tài liệu tham khảo
+==================
+
+Bản gốc dẫn tới các tài liệu bổ sung, ví dụ "The Perfect Patch" của Andrew
+Morton, "Linux kernel patch submission format" của Jeff Garzik và các hướng
+dẫn về cách ghi thông điệp commit. Xem bản tiếng Anh để biết danh sách đầy đủ.
diff --git a/MAINTAINERS b/MAINTAINERS
index c5af93e1c7f..c2472463623 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29567,7 +29567,7 @@ T:	git git://linuxtv.org/media.git
 F:	drivers/media/test-drivers/vidtv/*
 
 VIETNAMESE TRANSLATION
-M:	bobbyshop-vui <akirasumeragi699@gmail.com>
+M:	Lê Đình Quốc Hưng <akirasumeragi699@gmail.com>
 L:	linux-doc@vger.kernel.org
 S:	Maintained
 F:	Documentation/translations/vi_VN/
-- 
2.56.0

