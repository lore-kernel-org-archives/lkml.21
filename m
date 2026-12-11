Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982247;
	b=2e/rxuzkQ2/qEMaY+mj8zJee0bUcqHy8Mxbtb+Adg/i+TCJbynpxceJIDx2+SEIgKaqx
	 vwAwuPUMODacuU6TDUJwTZw/1eVxqQzXMTMAbgahNTDBALmyidytrMFarcfsP7AsG6Qv8
	 jVxP7vmM5cHbTY6ZlSZ7nq4iPCTySAIJ9Q9l436nivJX0IsWZp7cIp5tnRYHoct6VtiY2
	 smOFHxicXz/Qx2ZcnJSdxOBAU5AbBwuWGfVsVyEWPwa4wPftFuls9PKLv/M5G47zrwuLq
	 Zaa/1rCAp3iY6nDUg+CcuCbZqvC0p/yho6PWaFXg0KJQXRpymVx+nHPEUEOuReAXndw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zQ3fAYsAZ4owbS+sV2S3vWv6QOExL4p3GQlFtrS+Wug=;
	b=cdmYMbEz2xq9fxCqXTOKTF9KpIPLOvzkz7CkT7JTMu4MhMOblWLJhndB9BRc+1v7YDcH
	 jZI0gWLSYAOy5VQaJnio2UQtIz0q2GO1/w4KsSx8gPodSt7mj+bCzUUqkCKP3RcCIlcY+
	 NAhRI7L5IZX0PkX2DEWhB6Z6Tm/+y5QJQdYcp4cZSSXVW27mLo7tsvnzbWCGMh0Cr2yw3
	 1fweMxXtuzM+KMhWOP0pVw6Gk/9F2Y0JsipVKNkjgDn35r44s5D2ZHAsNKa9RAAujoFXV
	 yHEVfOXKo1E1oCdEa4ykCG+lme4N895XDG9IDBOUQ2hiSMsxR4wUEEu5KOjv2q5eiMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKU2UE+y;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2288360A2604
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2288360A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKU2UE+y
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so278656a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982246; x=1797587046; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zQ3fAYsAZ4owbS+sV2S3vWv6QOExL4p3GQlFtrS+Wug=;
        b=VKU2UE+yIfFcOWiAiCgZBcQqnIP1Yleawlwg37nmk84TXCQa3kw0BXVh6pMczN2CoW
         VQ4Cwv3V1zNQ1xuJCYBwj6ovYq2+skbzR1G0u8/kqoVE9uoVadW5lu/38IDlA/fQl2NZ
         yrczOurVVg3PMH6Bxt9Dq/nLesEMOuu5etq54rnw59qNVQsVbT3Yw1DMjoZ7xFPAwAvh
         fZMBa72YTrb6H7XosZbmJgLyWKl0NALYSM9mjK4MBzFCeBODjiUE5MdCVs4FzcIvcJPG
         qYUCnRsP3EzipDFcJIRzKeUk1XrgJK0IAF6qie8DXrsuoc3/5jdJc3wdgue9GvuxOa8N
         ilKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982246; x=1797587046;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zQ3fAYsAZ4owbS+sV2S3vWv6QOExL4p3GQlFtrS+Wug=;
        b=JSums2FfxmjHUAgbK0riWI+gDYZ54jwl+FFcSR/HXEu8gZ+0uTqsfUVYbn0o9EynKB
         vkAUfZk53obWI4ibbPNuVMaBlL+diQYmh6FnBQQn1FIEW7AVcMtPSpUmkYYcFp+j/C0z
         YgomKWahGbTvJI1ylFzXA6ODQk12XD9E2GjqbQRqugfqFVc6ivel+eSTD+NCgMt2oiRk
         Q3oD+3oTWXI/K6ZcRNLZiWXsY73oJm/+2ItctDnAMD0KNtq3nTS9vZqJzKF6ZeXNtiAm
         A/ZfDL0kMnKFfR3K1F+H3CisAjJErEqdj+vsgnzo6YZoTCAXOD03sistqxvXixTbCmlM
         BOtw==
X-Forwarded-Encrypted: i=1; AL+hErHfrSTsghBBtByqEL37/KPAKOroZIPW79vwokrh5UBq4LdQQuDcyrhZA8y3iCvmO9dRFsgGhhBhjXdn+dQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvjyF2MwXZgMs4A8aeFzyeWiwy8cW4S1suKfB2VMcClIfPVLgF
	ns8RUqGmugasRQJhItFXBUltE0/8hPkot1DJjuuozGbysaeFx7bjC2JCuKIXPXYv1yk=
X-Gm-Gg: AZFdTZeKzDHA8WyBM6H6kXMWP0y2HGSEw/W9bujm1YKKJNe6uOYOPvvZWNUGXVf0Jix
	dGTPnkRqE1RxnH2GpB+qmcWlYDTT+ysmTYeH9+86K4Q9wtSaRFO9YsKiTY848agMhvEzftARyI/
	XzBq6eZeoeKCoEwI6FAFfQ7h7kDbXcpwsJ+NGp1bgWLtmhHa7HfckcczKZDgEw8oWAX1BRI4/bZ
	4L5tQZOqfFfkAkZiAuVNQ4an7INsHDvXH4KaZUvWZ8/ORQ6viBJnLFDjUEQOTq4MX1jw40KGAHm
	5Fhrr3BAp207j79KFw4q5REfglfn+juh7E4dEq8FJJ2fceY5LVn1EfH5Kqi4HIUFnqRuyPCTP91
	OehFFTivR6MbWSPPussNotlH4L53JztxrfsTXb5k7SHJii7tRco9AMUpyf4hLUArRlKDW4g9ad9
	id8VxS4NBon0cLox+90LBQu4PNQ/TctAI8u4Mm2wPNd6F2aZ4WnSonz6/MDHh/pmtGyEG1WWIX/
	RsdyJLf5JTkBzP7Z+hqY04QYozhewiSL5a3wrnsIK6FSDD2WbgAZlzYTJwA37T0cZetQ/0MBIgM
	adK5ZVsu5T3yHiDTvYXJB7ifnfe3qZfcdg1E1+cfyhDII71+AZmYL4PsflOe2s2N/n9QxDw8yKo
	7ist1Y9OCYgGrJjR06Zc4N/gomapHc1oPTp4PmOfNlNFcJtJqCoDG8d7E
X-Received: by 2002:a17:90b:4f4a:b0:3b4:c9f8:abce with SMTP id 98e67ed59e1d1-3b8ba820717mr1687187a91.35.1796982246419;
        Fri, 11 Dec 2026 01:44:06 -0800 (PST)
Received: from codespaces-0b46bb.ktkhmpmw22vebpok31ngjx2qsb.ix.internal.cloudapp.net ([23.97.62.117])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm2722140a91.6.2026.12.11.01.44.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:44:06 -0800 (PST)
From: =?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <bobitanoshi2014@gmail.com>
To: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <akirasumeragi699@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: [PATCH v2 09/10] docs/translations/vi_VN: fix Sphinx errors and list summaries in process index
Date: Fri, 11 Dec 2026 09:43:15 +0000
Message-ID: <20261211094327.45605-9-bobitanoshi2014@gmail.com>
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

Fix an RST emphasis markup error in submitting-patches, drop a duplicate
label from the disclaimer, and add howto, coding-style and
submitting-patches to the process index so Sphinx no longer reports
them as orphaned.

Claude-Session: https://claude.ai/code/session_01CY6mfC1JEHRmRrfMEH1SAH
Signed-off-by: Lê Đình Quốc Hưng <bobitanoshihung20140502@proton.me>
---
 Documentation/translations/vi_VN/disclaimer-vi_VN.rst  |  2 --
 Documentation/translations/vi_VN/process/index.rst     | 10 ++++++++++
 .../translations/vi_VN/process/submitting-patches.rst  |  2 +-
 3 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/Documentation/translations/vi_VN/disclaimer-vi_VN.rst b/Documentation/translations/vi_VN/disclaimer-vi_VN.rst
index 81e9a5c5703..c09a46c9367 100644
--- a/Documentation/translations/vi_VN/disclaimer-vi_VN.rst
+++ b/Documentation/translations/vi_VN/disclaimer-vi_VN.rst
@@ -1,7 +1,5 @@
 .. SPDX-License-Identifier: GPL-2.0
 
-.. _vi_disclaimer:
-
 Lưu ý về bản dịch tiếng Việt
 ============================
 
diff --git a/Documentation/translations/vi_VN/process/index.rst b/Documentation/translations/vi_VN/process/index.rst
index 63c60a51840..e637ba37d9c 100644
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
index 752bbd43de6..bd5dfd8b69f 100644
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

