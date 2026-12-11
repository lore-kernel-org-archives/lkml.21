Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982833;
	b=kQYW6I+dM5KYgqtAWon4DP9ii01saKGZKhv5LTqNn294r5ZoawalFSqpZ8VtoQAMo6sJ
	 NZEazNKYR6w3vSkAgPlI0aajhRMzdXS4AutMwb9FwliWh/jvnB4nqQpqZ4Rs4QDpvGA0o
	 8e++NXa0skKNLtWifs7Z/OCfU4/nK3B++KeZIO6gzPlUIeUCkoaPNY7w/ZHHyCsOGSAEd
	 CEqxnGfTLnSUXTfz/37BZC5F9c9SELluQO+f0L957jSFZRrnZry0ILIhYPg/Cy32yzJwa
	 lVRhvTYKeMADms9/CzbCvqxoHzCUkTZncThg93jUUUopPpNz+HDbi5J7YH6ourCoaKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=W0Zh2vwDIlR6551P8dJ1FpGsmjIC0eKKf3yZonnBJUo=;
	b=BveypQlNwfi8+Vu1Y4Ves7tjch+A1FscfQAlLmILsBN5hkvrZ1KSWTcuuF2bk6OBdJw/
	 lacgE5vAqFxM6VaKA9cN8RKvN3r/sl0CzcCYhA59v29kZSN8qAR9iqxY1eCM8FXs8u1yz
	 SYUOaYpoTDKCJyj6Yjj4omKf86G3r6mIOXJY6iPuRge9rWYxCp8aiTtT+wuTnC/Y0RjYZ
	 Lj2Hu7Oc0Bm5mO5Ye7OW8OqixYTkU60OcJxXGH+hP3KgKTsuLiwMI4tRYznOhkflVRgT5
	 xTWtQD1a1fIVLVIgk9OFzEXgViFzdBeVtw734rrUPop00V7Xxq//IvYa5nTH48iHtTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXSGl36D;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9478E606A681
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9478E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXSGl36D
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f046b0adc0so3424655ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982828; x=1797587628; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W0Zh2vwDIlR6551P8dJ1FpGsmjIC0eKKf3yZonnBJUo=;
        b=xXSGl36Dc9yLufPmmXIsW4zOu54pZeDYd9oKapJawkxytHTh54TbhJG+Od/JJ23Khm
         KzyuZ+llCh5EOxaKInJTD9NAVFf4X/7zG5DP8RFM4oOYQaaRUvX2HCGUKt8Q8H2SwR3a
         wS9GOutTlaxB+9hNjLjPDN1O7mCl89JflvnwgvIj6e4vcj0/clvc8wORwVJElXmHVQIf
         M9Ry19EHwVF5N/HkjYK57FVGRFSHJnT3EC4qPpjTsJ94N5pMz725mLgLYO5wE949bOQR
         EnOqSMYiDuhHmv6VGd+A+HDPgb5krckaBYEKsO+TMP/MkC9Ne9JVaTqGy94P6MOeWC+V
         m2tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982828; x=1797587628;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W0Zh2vwDIlR6551P8dJ1FpGsmjIC0eKKf3yZonnBJUo=;
        b=CrB65PMiDPFboomZKTFJkQ53ALF1dUVKFCV+lzKlBscoB4/48mVZp3/wraA6irX9Li
         CC50T2yBMDh6rM2z3PeyVsv/6Agg16Q9jUfdeHGRIfdssGZuM+jzQ6S4PfoA6QYG7b62
         FV9By1caWICsepJKfBPaojf0i43wrdoFqQ0Gs1mHvraVHIu0TJ51tmnzEzDhnIGP0Ub3
         RRXLkmvuy7BfrFHl4hStixZCtDGRkaPT74sBMs1whwPT8Maw0vQbWdZmRrr9DMvDfYpm
         HUWEj31XRFSXz/zN0J2MaYgYLFVxDwW0BF9M2IucgdRpNdNrslS0MTAB97HolgxIfjlC
         ZUvw==
X-Forwarded-Encrypted: i=1; AL+hErEvgpBstD1f/kr82Om4ytp+kDnjfEAE5dge802I9QTRNB8gpY0YtHvaPjtxpzsuJfCPnGArTKa5rpGADDg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbtBptFtAYkONm9SXliBrz279h9hwlQWus/7mvj9hyc66jEWgs
	aVuDTlVfOZlg8yWWfc9668KDXerdMrRIpqaxgQ+2oDdKh7FmYrgMajU7
X-Gm-Gg: AZFdTZdqnubmA/Bm4NojTHQL+9MFg3dILNTHjq519qkELuMkumbuqzkLu391yxXANdZ
	8q2VrHcVQh3ybdmJL8ykiRgpZ2Gqe27SnYkx2OnZIbt/sOAsPn9DBK8LiGJNYRhw4cHOu5GN3M1
	I+ydJTbl5jjaiSJweib2PVune1H6w3uTQex8dph2SckYqVyzzh5VPOAM3A44AV7joOHB+H2EjTd
	zMHqZxRbVDTcSx/Ip2o70iS7XGMYj03Hr9jjE4kBqqgTISMunrD/NbO9cXsGVM/Q4x71O5mIloT
	WU6ZyIqHP+q/cOcu1z7cxmJInlxdizJS3Fn30VC6V3BURe9imE9CWARSwv0PhnxRnmCszkkYxLJ
	jeQW1I/ECl+gMvNPf2hCd4nVvsmeSm6FMJUxhSju7x2PLe3A1SAqMNBQqfyirwmSBVpmmtVqeKS
	5FgCIZm25oYnwRf3Gm5YrJhL2mydmGbSJ4vWI7c9LcnfSLl/kNihZZJS2JpBnaC8MA5MZIFVQTx
	Dqtb2d89/7ZbVfyVcq90PA15H0NPCwwV0PsrU6H0KoBDT8KM3Z6e2ekIerJFRB0gzHX5SG43eNO
	BHizleakJ38IhC1cjq2yvrR0d1zZSdYk+KYXg4Xzuc1Y40PBBs88F3MQRrISN8bf6sd+XpTDVZ6
	L7nU/MO7i+VRG40M1InJRycl9+Jg8XK5zsUk=
X-Received: by 2002:a17:903:124f:b0:2df:9556:6848 with SMTP id d9443c01a7336-2f47b585069mr23008595ad.4.1796982827786;
        Fri, 11 Dec 2026 01:53:47 -0800 (PST)
Received: from codespaces-0b46bb.ktkhmpmw22vebpok31ngjx2qsb.ix.internal.cloudapp.net ([23.97.62.117])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm13549745ad.31.2026.12.11.01.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:53:47 -0800 (PST)
From: =?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <bobitanoshi2014@gmail.com>
To: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	=?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <akirasumeragi699@gmail.com>
Subject: [PATCH v2 01/10] docs/translations: add vi_VN skeleton
Date: Fri, 11 Dec 2026 09:53:24 +0000
Message-ID: <20261211095342.53762-1-bobitanoshi2014@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Lê Đình Quốc Hưng <bobitanoshihung20140502@proton.me>

Register Vietnamese as a new translation language: add the vi_VN
index and disclaimer, link it from the translations index and add it
to the language list used by the Sphinx translations extension.

No documents are translated yet; the maintainer field is left empty
until a maintainer volunteers.

Signed-off-by: Lê Đình Quốc Hưng <bobitanoshihung20140502@proton.me>
---
 Documentation/sphinx/translations.py          |  1 +
 Documentation/translations/index.rst          |  1 +
 .../translations/vi_VN/disclaimer-vi_VN.rst   | 10 +++
 Documentation/translations/vi_VN/index.rst    | 71 +++++++++++++++++++
 4 files changed, 83 insertions(+)
 create mode 100644 Documentation/translations/vi_VN/disclaimer-vi_VN.rst
 create mode 100644 Documentation/translations/vi_VN/index.rst

diff --git a/Documentation/sphinx/translations.py b/Documentation/sphinx/translations.py
index a03d4402b4f1..dfefc89809e4 100644
--- a/Documentation/sphinx/translations.py
+++ b/Documentation/sphinx/translations.py
@@ -27,6 +27,7 @@ all_languages = {
     'ko_KR': 'Korean',
     'pt_BR': 'Portuguese (Brazilian)',
     'sp_SP': 'Spanish',
+    'vi_VN': 'Vietnamese',
 }
 
 class LanguagesNode(nodes.Element):
diff --git a/Documentation/translations/index.rst b/Documentation/translations/index.rst
index b6d24f6f17d1..821eb38c9ce6 100644
--- a/Documentation/translations/index.rst
+++ b/Documentation/translations/index.rst
@@ -14,6 +14,7 @@ Translations
    ko_KR/index
    pt_BR/index
    sp_SP/index
+   vi_VN/index
 
 .. _translations_disclaimer:
 
diff --git a/Documentation/translations/vi_VN/disclaimer-vi_VN.rst b/Documentation/translations/vi_VN/disclaimer-vi_VN.rst
new file mode 100644
index 000000000000..81e9a5c57036
--- /dev/null
+++ b/Documentation/translations/vi_VN/disclaimer-vi_VN.rst
@@ -0,0 +1,10 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _vi_disclaimer:
+
+Lưu ý về bản dịch tiếng Việt
+============================
+
+Tài liệu này được tình nguyện viên dịch sang tiếng Việt. Nếu có bất kỳ khác
+biệt nào giữa bản dịch này và bản gốc tiếng Anh (trong thư mục Documentation/),
+bản tiếng Anh là nguồn duy nhất được xem là chính xác.
diff --git a/Documentation/translations/vi_VN/index.rst b/Documentation/translations/vi_VN/index.rst
new file mode 100644
index 000000000000..59c3a44afdb5
--- /dev/null
+++ b/Documentation/translations/vi_VN/index.rst
@@ -0,0 +1,71 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _vi_linux_doc:
+
+===================================
+Tài liệu nhân Linux bằng tiếng Việt
+===================================
+
+.. raw:: latex
+
+	\kerneldocCJKoff
+
+:người duy trì: (chưa có; xem mục "Đóng góp" bên dưới)
+
+Đây là trang gốc của tài liệu nhân Linux bằng tiếng Việt. Bản dịch hiện còn ở
+giai đoạn đầu và chưa đầy đủ. Các mục chưa được dịch sẽ được bổ sung dần.
+
+Tài liệu, cũng như bản thân nhân Linux, luôn được phát triển liên tục. Mọi
+đóng góp cho tài liệu đều được hoan nghênh. Nếu muốn tham gia, bạn có thể đăng
+ký danh sách thư linux-doc tại vger.kernel.org.
+
+Lưu ý
+=====
+
+.. include:: disclaimer-vi_VN.rst
+
+Mục đích của bản dịch là giúp việc đọc và hiểu tài liệu dễ dàng hơn đối với
+những người không rành tiếng Anh, hoặc còn băn khoăn về cách diễn giải, hoặc
+đơn giản là thích đọc bằng ngôn ngữ mẹ đẻ. Tuy nhiên, xin lưu ý rằng tài liệu
+chính thức *duy nhất* là bản tiếng Anh: :ref:`linux_doc`
+
+Rất khó để một thay đổi trong :ref:`linux_doc` được cập nhật ngay lập tức vào
+tất cả các bản dịch. Những người duy trì và đóng góp cho bản dịch theo dõi sự
+thay đổi của tài liệu chính thức và cố gắng giữ cho bản dịch đồng bộ trong
+khả năng của mình. Vì vậy, không có gì bảo đảm rằng một bản dịch luôn được
+cập nhật theo thay đổi mới nhất. Nếu nội dung bạn đọc trong bản dịch không
+khớp với mã nguồn, hãy báo cho người duy trì bản dịch và, nếu có thể, đối
+chiếu thêm với tài liệu tiếng Anh.
+
+Bản dịch không phải là một nhánh (*fork*) của tài liệu chính thức, nên người
+đọc sẽ không tìm thấy ở đây thông tin nào khác với bản tiếng Anh. Mọi bổ sung,
+xóa bỏ hoặc sửa đổi nội dung phải được thực hiện trên tài liệu tiếng Anh
+trước. Sau đó, khi có thể, thay đổi tương tự sẽ được áp dụng cho bản dịch.
+Người duy trì bản dịch chỉ nhận các đóng góp thuần túy liên quan đến công việc
+dịch thuật (ví dụ: bản dịch mới, cập nhật, sửa lỗi).
+
+Bản dịch cố gắng chính xác nhất có thể, nhưng không thể ánh xạ trực tiếp một
+ngôn ngữ sang ngôn ngữ khác. Mỗi ngôn ngữ có ngữ pháp và văn hóa riêng, vì vậy
+một câu tiếng Anh có thể được diễn đạt lại cho phù hợp với tiếng Việt. Do đó,
+khi đọc bản dịch này, bạn có thể thấy một vài khác biệt về cách diễn đạt
+nhưng vẫn truyền tải đúng thông điệp gốc.
+
+Nếu bạn cần giao tiếp với cộng đồng Linux nhưng chưa tự tin viết bằng tiếng
+Anh, bạn có thể nhờ người duy trì bản dịch giúp đỡ.
+
+Đóng góp
+========
+
+Bản dịch tiếng Việt đang tìm người duy trì. Nếu bạn muốn nhận vai trò này,
+hãy bổ sung tên và địa chỉ thư điện tử vào trường ``:người duy trì:`` ở đầu
+tệp này, đồng thời thêm một mục tương ứng vào tệp MAINTAINERS ở thư mục gốc
+của mã nguồn.
+
+Các tài liệu đã dịch
+====================
+
+Hiện chưa có tài liệu nào được dịch. Khi có, các mục sẽ được liệt kê bên dưới
+theo cấu trúc giống tài liệu gốc.
+
+.. toctree::
+   :maxdepth: 1
-- 
2.56.0

