Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982223;
	b=RqiiIXK9u5kZXwUHmdfHQp18c0B1OBM9+ndES5SG2fkuRpvR0PFLUGu5QYwf1FX0M0ok
	 axw0gaDynJD2+SgqP5MN6uqnW+sPhc8uGxNv8irsGoeJ/LL7Skxeox21KwUrXJIsU4GSJ
	 qdoyk7JCAGaIFhbO7kH1Y/UFfsf01c4shs7YSNWzYyt4TzWtSOjo3R/1XjE2cN3At+60C
	 CiUQoFAYVqK7zUE5vHtC+zZVojN8lOyy4tSF+ZdnlW6m9rcgj3pAp7gxBOT5+5Ton7073
	 lKjKfpBdQskpZkvnIKc92yKANz87SAddDj/6pY9zEmOTLu8DBev7UFYpgiIaKupYiaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=V6EdLP/BB8Mm80OL+AA6cD2stFffIIbm4z4H4K3hUTk=;
	b=nQtCsPu69pG28xhKXBmJt49txYuZ2Vpw2aqsysYc0W6LNHbq/Ekm3kcUxVR7zIs1jNIy
	 RueN2eWhnFABiocJrlLpx4WSea9erwZrcNW7W8pUPM0VUu+PEBAn0XxS6VtBl0dD8iEZC
	 TfCNh3As67uO3G6paIfWjsLjzXRrhY3ITc4CxOdklSEKmuQ6BE4CSSp+w6FejvButRN8A
	 HOgTetI7v/zXyjrvqKd7+B7eQr98bBZfaUcR1PDcoCoZcajM7bB51Oj7RltGuljeNecc2
	 b2n2R/tq7Dh2Q3d9TfIwnFZ/WP8Lp/4B5WBOQlSVCUMCegUvqzjvuAPxqPTpjnVLKng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z++9abTs;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A248E606A6AE
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A248E606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z++9abTs
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b439e37813so254544a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982213; x=1797587013; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V6EdLP/BB8Mm80OL+AA6cD2stFffIIbm4z4H4K3hUTk=;
        b=z++9abTsgIvPnboxeQq8ECJR0LKOhQFOBKxXmDs125d3KIRFNP1gVgtI8Dgt3iN9WX
         lczaLFdHiHQaSLQ0So/XAP2xyBkFuh4VST9WWS/ElEXfVLQ3IUvmSesifwn1p+seOZZs
         wZS+LJqbRXzM8eq+WKnuw1DlU41fw4C5PHUB8kesToh5GcevGsgg864VZiwBz//1MEE/
         rqjji9mQ5JviCT7TuZ1ZbbmvUOaR3EfLMlDSF1VHxMaJfcLcs4VZl/uRcY9u/M128Q38
         oEnr4CctStCmcCL52Ogdo5jUCEFtDYKGdU6UDVWol7Ly0+gSbONIhTfTuhilUmvRK4wv
         fyfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982213; x=1797587013;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V6EdLP/BB8Mm80OL+AA6cD2stFffIIbm4z4H4K3hUTk=;
        b=Oy6kCR7ix9PEBEI1G7a8JxHTe/6uUwK4R1UeyFlOHvNtQv4iY9v1hUY58HG2F4tpFH
         VZBs+KR9LHgYTq7RTkiOH/eEhDAHoYcNEImQLdLmhAU4yHV9h1r5DNzBJ/tt8WeMV07k
         noj0t+kzovxVFIUxkJwPqTz3IIMw/tNRONM3bz8GecPPs/GxO6bPEJy5/c4GcPTYmcX2
         uGqjx2NiZ+Mwdw1sLw/kQlbennwojgah5EGN92QZJlS80M+I7mPA6+HAwNbDMNFEAV8r
         4uyHcukp/C5ifWc/a+R7nkP/3eA16trV1Ia0dMQ3AZ8XoGofcv6KX0RpivLbAMfOcsSN
         HSSg==
X-Forwarded-Encrypted: i=1; AL+hErGdbPs5NWj6g7pwmw2I21krvScvm6s1UsfEkKHrUfS7vYttHUmzrdo3s6BH9S2f1IGyVIlDoirr4cKg+aQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uETmUMXPTSCcDgTmHcCazjvON4yg25UbW9gtllNO/dZNqXK8izP
	w5Ik7pvfpWi62eI1uusC5i9AQ5AC/GL2TN/8a8t7lIRWUHilrtGNYvHf
X-Gm-Gg: AZFdTZewpMfbF4YPjzB2L4ENWEFCY/TRM5ncmaVOPYXpLqijqlE4Em/TaVAZkwWXVra
	O6EL2Sp4xRcTFN3JzBf9Y1VFqkFF2wswQZj+oEkZxZC9osVmPqSfFDMQMps12LwUuSmN3WY1Nlg
	QVSBXLCp91bYod16x6bLhig6fTQglWbjUdiQg9LZ4bToU4eVuiAvwaBOUj0Nn6Ii9zPxs3XK7he
	IO7df4fKUPfOfLNBAMq44OIm3Sg7ylmhMiMK+2+NSnx8ZxvcSzPhycDLHStJpsXGLdu9dZSDm2Y
	GBKMRvmy7JY0Pk5iwxNKDVKxhmmZz9TyxzXaa9hu5f6o4sg5ALw7RlJn+7314ydED9/tM+JPpZ8
	TyM849GI5zMQynlai/lV4zZTyDe3ZhpUM1jOK5l4dTms9dMHvgEXrp7NSLHrKYnX8SyzwiV+GVD
	zo8fR/6bXhGPtsn/qkRZJGb5GoFVmNEmOwsBlaAFJ4pUJaMPloM89gmfIh6Qg/dqBuStsjZPmN2
	Uit0t4MTu4LQWDmv29QDbwvtJPVBqX3TBXNv6dXig0R73b4+9/+jH/5Nvz4lTT49coMFEuRDUgg
	zrCW9Hh/46po3BRhT1xWxHQKtnIn4eu4ylAk9q8UniEHziwqqX3mVzuW4mKp2HE0qTHTn/6dHJN
	iW26LC7ZIN7p4PYjdDiJSqe2nXr3l0YDn1Vc97DcYelnKC91mPPdP5HeY
X-Received: by 2002:a17:90b:5628:b0:3b4:d22:85fa with SMTP id 98e67ed59e1d1-3b8ba6e281amr1642665a91.14.1796982212700;
        Fri, 11 Dec 2026 01:43:32 -0800 (PST)
Received: from codespaces-0b46bb.ktkhmpmw22vebpok31ngjx2qsb.ix.internal.cloudapp.net ([23.97.62.117])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm2722140a91.6.2026.12.11.01.43.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:43:32 -0800 (PST)
From: =?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <bobitanoshi2014@gmail.com>
To: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	=?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <akirasumeragi699@gmail.com>
Subject: [PATCH v2 01/10] docs/translations: add vi_VN skeleton
Date: Fri, 11 Dec 2026 09:43:07 +0000
Message-ID: <20261211094327.45605-1-bobitanoshi2014@gmail.com>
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

From: Claude <noreply@anthropic.com>

Register Vietnamese as a new translation language: add the vi_VN
index and disclaimer, link it from the translations index and add it
to the language list used by the Sphinx translations extension.

No documents are translated yet; the maintainer field is left empty
until a maintainer volunteers.

Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01CY6mfC1JEHRmRrfMEH1SAH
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
index a03d4402b4f..dfefc89809e 100644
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
index b6d24f6f17d..821eb38c9ce 100644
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
index 00000000000..81e9a5c5703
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
index 00000000000..59c3a44afdb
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

