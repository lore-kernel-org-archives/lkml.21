Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982862;
	b=pV1emhXDjBTaG+jpvL2WySenQvmk1iw0TeatC1PjzYCU+TAYbVGxlTGmEAyRur3aJr62
	 j/L3Y4ohmUc1HfiBV3T6uuNp0s+AvfruoWbxV3PS/onU9+uTP3x7Md8bQwN2T+75fopMJ
	 sX+KRg9Cs5GxBX8pHA5IyoXx5fOZHlkaLsl9yWRr6IYTUD1QtDn5HKdJTZSmCF8JFD98J
	 d1E95DNC2aCGQtTm3W9R0VqDDuIShneGRzMP8rrJ44KLohE7iewHwukafNaHRzUdIJVO8
	 JcHtdW5cVV196oO53tMsA/ya12dseQxxrFs+GOHVnCWN2ck+tUSOnte0de1C/aDzE6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JMySeHVLDH33UI+uD6FtwTa/hhloeokxwi4JYHIZSfE=;
	b=4MxYIQjDN4g5rKP/Ukw/u2Tekld66CruA80pKpVMnkd2eH2RaN82bFGGDPqc6Y4mz4IM
	 rLC4jhp/GvMpS2EL6khMOPtEo4SWWurbCApbiZ9oTE3IjRcnzhXZNKENTAqpl1C/eQg68
	 QWmJQOgC0dcfJnJSG8mwUfvbX2RFMsniGCblW10dSEstXoW2ALitSgW52hpt4BUcX4uDf
	 eT/3jtZuXi2ulL7oLKr5BZ5wpTVg0r0h6Cmj9YCoi25sPzH4mrHaeDhxJb28jKFZgWRza
	 9x3kIYmGqJJ83n8qv0EpiH0vCGCbOseVx2k1es3gPC9KkSXf8WzXjUsRlr+eU65lNWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SrcFDbts;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC50606A69E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AC50606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SrcFDbts
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f11330e550so3936195ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982862; x=1797587662; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JMySeHVLDH33UI+uD6FtwTa/hhloeokxwi4JYHIZSfE=;
        b=SrcFDbts12UdX4dI93tJlADmj7rXJ+xs97cbqjR78sujxI81Qp/fc1uA4DGB+jqSM8
         heYYkHgH9LPAyuNP5FzjrSEBzsH0Ur07Ge26+s5bLg3nT1qt3xJ+IlYlzFaChMWsmju/
         AuRI85V+EXfzXmE5if7g5JPIpjhGDplDV29hJqP2NC/gotLWxuc/s9YT6lK/No5sMAMV
         VB6/mW5b0eNy+uTuIEjy01rCefJ0LQqvTeog3vA+CvvD4RpYrF197/HjVVzIxiYKJY0K
         CicgJN8+ZcECzMmkUJClr0ts4T1+3qnCEDmu0DgcScKHX41pIPid8rLl9+2Ld3oRlezx
         xmmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982862; x=1797587662;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JMySeHVLDH33UI+uD6FtwTa/hhloeokxwi4JYHIZSfE=;
        b=hS/PKljfkx9RO8Jq4plD9MDTL8ScLtJH6FyYoDNEZiDJOMbWg+mkk4PDILgVAkWedF
         ixAN1WGhxhOf/1gzc92H8x9KKTIhbuMqPU23un0sBXW3RJ50CczYmMypQQZMydTiNIWR
         JVQpNY3VXN4EUxCANCL6dQ+2ObQx2Rp4Jetzz43yA390MzgqHPIhn0TlxA17i4bQiZdW
         XwiD6kBnD2VLnetRdTYGbps+NUuZ1ptHseldqM/sSVXyQdn2IalW21VpBj6nhN99VL6+
         ERbr8TM6SNEWMsoZciJ3aQf3PsX2N6JsfH9yMwGZ80SVSiw2ncJBllALLg47vpjevnkW
         SuJg==
X-Forwarded-Encrypted: i=1; AL+hErGkjA1bMhwKrHnolQoBYFJx0fwuX8RAHshD+VDYOI+FJ55Isrve7kEYfRw5yAhkMqOTpyt4LPsvjlNSUx0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjsEAJC7cMk2N5VSk1rQNDRfcCe58QYu7P21ui4m+6odUotc6G
	nCnjQeTGMNYp8kKnfLINS1ZANt/gotkTt8iQjgm9GThhWofDtHRxN74H
X-Gm-Gg: AZFdTZf4tTLdPM50z1Xx+rPnTpL7491zlQt8jv4JBepWHzWI2rOluYajnjTsfRWFjKN
	Up1N0crzKJceph1OD0O38utDuYy1ZEnxmCoVKY0WxX7f+9t7VsYyrCIB1APpZqIruGt7CKR3rNG
	FQBCWL+BNR945Z+UVQVo7yQu8uFbRopvtDKQ6hta+YOklfjlNQRqYQ4BO8RNxHt6lsUXpR5y0mS
	wkpzHdGL34MRdTwVS5AmsOOsw3IfuoeOMWBOrcrLScN1lYYf4hBQGkw+pycJpeXINL5Yloy8+41
	H9hqwbeKqyE0F1lrzzdOtGTy9dRowDX7R4IKqCFdpeYyDi01E8pgv6qaFYRDOesg85c1ViC7yL+
	qJsgcjfXuyLiNR2Zlb16Cdcelj8d1v1pui6RdcF16xrKcolwdmbZAFDbiH0HVnG4F1efVql3ETK
	pGZ56DwSXDZksFVGPMEzuCDJ3r94HLf4FbOyaIz9pDB8ryUsNXzL6jdkErPvXfslWNmmQKHhJDm
	f3q7Go61W2pvueCMyQ3wO8/bf2WxyrBgjDdugNfn7vQ8qZ5k70fNnQvQyvmt9nf6FXuMH7OQW1C
	LviyuJNlemcJnnx87bfCv4vL64UjfIppU/n3kiJqqlG+DqOZQtnB6q/RfvrK/fnGIlqsZNZjak2
	sPuhApp6i5v+rXa9tNJVPkDbgKsSqCAdq6kQ=
X-Received: by 2002:a17:902:cf4a:b0:2e9:4175:3065 with SMTP id d9443c01a7336-2f47b59a41amr24424725ad.4.1796982861853;
        Fri, 11 Dec 2026 01:54:21 -0800 (PST)
Received: from codespaces-0b46bb.ktkhmpmw22vebpok31ngjx2qsb.ix.internal.cloudapp.net ([23.97.62.117])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm13549745ad.31.2026.12.11.01.54.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:54:21 -0800 (PST)
From: =?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <bobitanoshi2014@gmail.com>
To: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <akirasumeragi699@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: [PATCH v2 09/10] docs/translations/vi_VN: fix Sphinx errors and list summaries in process index
Date: Fri, 11 Dec 2026 09:53:32 +0000
Message-ID: <20261211095342.53762-9-bobitanoshi2014@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211095342.53762-1-bobitanoshi2014@gmail.com>
References: <20261211095342.53762-1-bobitanoshi2014@gmail.com>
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

Fix an RST emphasis markup error in submitting-patches, drop a duplicate
label from the disclaimer, and add howto, coding-style and
submitting-patches to the process index so Sphinx no longer reports
them as orphaned.

Signed-off-by: Lê Đình Quốc Hưng <bobitanoshihung20140502@proton.me>
---
 Documentation/translations/vi_VN/disclaimer-vi_VN.rst  |  2 --
 Documentation/translations/vi_VN/process/index.rst     | 10 ++++++++++
 .../translations/vi_VN/process/submitting-patches.rst  |  2 +-
 3 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/Documentation/translations/vi_VN/disclaimer-vi_VN.rst b/Documentation/translations/vi_VN/disclaimer-vi_VN.rst
index 81e9a5c57036..c09a46c9367d 100644
--- a/Documentation/translations/vi_VN/disclaimer-vi_VN.rst
+++ b/Documentation/translations/vi_VN/disclaimer-vi_VN.rst
@@ -1,7 +1,5 @@
 .. SPDX-License-Identifier: GPL-2.0
 
-.. _vi_disclaimer:
-
 Lưu ý về bản dịch tiếng Việt
 ============================
 
diff --git a/Documentation/translations/vi_VN/process/index.rst b/Documentation/translations/vi_VN/process/index.rst
index 63c60a51840c..e637ba37d9c9 100644
--- a/Documentation/translations/vi_VN/process/index.rst
+++ b/Documentation/translations/vi_VN/process/index.rst
@@ -36,6 +36,16 @@ Công cụ và hướng dẫn kỹ thuật cho nhà phát triển nhân
 
    programming-language
 
+Tóm tắt và bản dịch một phần
+-----------------------------
+
+.. toctree::
+   :maxdepth: 1
+
+   howto
+   coding-style
+   submitting-patches
+
 Các hướng dẫn về chính sách và tuyên bố của nhà phát triển
 ----------------------------------------------------------
 
diff --git a/Documentation/translations/vi_VN/process/submitting-patches.rst b/Documentation/translations/vi_VN/process/submitting-patches.rst
index 752bbd43de6f..bd5dfd8b69f4 100644
--- a/Documentation/translations/vi_VN/process/submitting-patches.rst
+++ b/Documentation/translations/vi_VN/process/submitting-patches.rst
@@ -673,7 +673,7 @@ nhân, oops, v.v.) đặc biệt hữu ích cho những người tìm kiếm tro
 tìm bản vá phù hợp. Văn bản nên đủ chi tiết để khi đọc lại sau nhiều tuần, nhiều
 tháng hoặc nhiều năm, người đọc vẫn nắm được lý do **vì sao** bản vá được tạo ra.
 
-Nếu bản vá sửa một lỗi biên dịch, không nhất thiết phải đưa vào _tất cả_ các lỗi biên
+Nếu bản vá sửa một lỗi biên dịch, không nhất thiết phải đưa vào *tất cả* các lỗi biên
 dịch; chỉ cần đủ để người tìm kiếm có thể tìm thấy bản vá. Giống như ``summary
 phrase``, điều quan trọng là vừa ngắn gọn vừa mô tả đầy đủ.
 
-- 
2.56.0

