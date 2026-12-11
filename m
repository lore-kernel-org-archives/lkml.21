Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982250;
	b=xapszcZIF9A9O6mOg6Yn832wM45rybNjB3k7V317aE3W9DEisAFMB4wOC3PYO3EguS1T
	 2/H+7P8a6PRyMCFBpvl0ijIDW+ZYYKUaPEiEwH7lbiHplizhHNoDPAaSFCDE/2i472lbi
	 AQK79rTbcWOEOgCDmPXyuuneMPMjM1ButpnUjJ4zWSgtHnK1Y8NHvY2wUG3OciFFltZmN
	 Bf/UIzqxFyqVIgqeRyXhnYzT1ymGAeewPX+h5pNRwP1ktdgPDL0F19oaWlkWweGrWwf22
	 0tKZgmweEjEnHNwxrFAxkeRBx2p1CTIY8boUdRdYJaukl+jAgopaPcl4JQ3401XcfzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JkhmvgzfL/ndX7XjNjFaWydKGD7uppwyyfhqpzc2xAg=;
	b=DnBjtPsQmwKT8DTAJNtq/8BSeKWHxOpdr4e4l4Lr6EitwMlY5Cr+B2OvORx5PcuVTtZW
	 jYUetoklI4uKbgMomJjmxGhIDPnqIJvq9JifHrv/v1zd5SygV6QzmLpXLD+GTMpvXjbQn
	 nLIHPK77FkVyx4j5ZSZ5IkuIwrMqWFEUXxV2t4V4JTOruw0JoeIAkziJEAuxDVvf3aFcj
	 K9SBVoz3n+FMEOQCUcinqupzMHEbWhRM0B7kOnlk0l1jUXAkrgEfWPy8akMsQL9gJq9Fl
	 p9O54l//9U/bilcCpWkHDDB9ozcb4GocBY51jV/+5G2xxKa6ncTqMB/bJDp4o1cIFIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGwdj4vW;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C302D606A6AE
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C302D606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGwdj4vW
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so520871a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982245; x=1797587045; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JkhmvgzfL/ndX7XjNjFaWydKGD7uppwyyfhqpzc2xAg=;
        b=iGwdj4vWKB1JvZJ+QiGy85/VwbqR9ajCVty6+GRlbpXFpJlxx3NolTSIXmoKTMOdwA
         g5sThUbsCIUtbCUT4/nNQPYAXh7Yx9qma9l4BNX1Y+0gf0l5bngwZ4hTFC4ug3eUaqzo
         xNZj0ugmHZvRAovzec83cEr3F151sQ8Ynd1zMrpnqHxmvLGgZEOxYA2W1ZHwkPFNtbbn
         lZL9Y6w+IhahGzGa2glXHNLZSCkbACbhdiwEfeKu0VOauHE+sPvcNf+fbzEmxATBOJ9S
         ibic+NOoXicY2OGfDwhRA4P5aYzqn7SgtCy6FRhd2Z0aTOcz4pDaFC7R5XRo6Z5F1+Tf
         MhjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982245; x=1797587045;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkhmvgzfL/ndX7XjNjFaWydKGD7uppwyyfhqpzc2xAg=;
        b=GOYHgS+HoZoXWA6D4khmd+Ybi2sEAtjzcUxJR7vogIjrwe42mMB2w4oB9LZ8QB9P6B
         1zm2yBNJ+cFwEQnL83Ps4TDjjTVTnIbFMckHdI260jrYywNKaTXEtMnIuHK3W/rW7M1n
         K0eeLKruqolyFw0bkRx4c2sJ0tPqt0H2ErGD+ZtHM85Q+S6D96gvY4vKS2xK5OWAfzTj
         //WbC3VGHacVX3q/nfU9HELIiVPa8gIwccj3q/4zWdIHSegxROPHnjKDjzESIi+WJ18Q
         mj7mKdt01lDbtnY3OAqs/fA0d4voFnMr9cCAwRLpGtiuH1cmBTpgmCNA5MXnuEudQ/kj
         Bm2Q==
X-Forwarded-Encrypted: i=1; AL+hErGnRmpFu57FxtjAkXWJAuAfpEwn2WMWFbmeTjBRQ4dH7wJSuLN8s8I7t4d9F8iZbG+B3cjuj1OReLfq1/M=@vger.kernel.org
X-Gm-Message-State: AB4q+uECcj+AV0qzM70fHuOypSy2VEm2yGFWToSUm2VaHGfyHsuwDTvu
	Byiqnoknsf1qoE3WVBe3ktfS/o0tzp8ZOGJjxYULGL87buyNlAGDQxwt
X-Gm-Gg: AZFdTZe+KlcwlY8xh0uXOrt78amlwSPsh4VFUMfFFwoR5o2coeTeJvWLn+ZRvEWS/+Z
	3pMG/7bhScgQvDlfOLlmmHxlNPZCWlCsZH2MzQF5BxDM74AFkeUI2ZxzXvXcnCUDvivUrS6cgbW
	WwOXjNajrtvphFIolWoQa9W+kci8A0oF8W1FLWxw5qKM4NlE6wt24YdEbTWYtVQmtpMgBJdniQq
	yWHnl5vWZHmYRJ2Fl7xPHQEOpu1YMKpYqPb2KIr5YTMwmycoSDwZ/h/2QVHKBngVOkKMmR+lItZ
	ZbfWbSx0b7uKIPxVaZseBURDamFCJ17Xot2EKjWg9T7++ebrSEj48TIkdoqDF9N0ei1n+MGIpkT
	bbvyAFKvr2pHistkxF6KDFy654JMhWKPkTm8hCS9jcrLkTH67RITDOZxSVkwuitKCWJmLbuhXmS
	0svjfRn1StFL1uIXWLSAtAEr5OnosBZlXQQ7G6te13oOBl69jq+3wpPreXt5EcTiON94iu93zK/
	d9MmIGg8xegpvf7oy9JX6eb7VIyTujooDXiL7s9NQg7ZZub/5tjZUcTYels56p8JiR8aUBcR/vL
	VaQDcWzdTq8F5zVxPksuJGjYpmcUu1M1GWkkucsucOeF3+5poVizwxnte+8yPoqct4EeATbfx0V
	NY7Oo6sGv+eCxbL7khG6MG6rJIdt0eSpm03U=
X-Received: by 2002:a17:90b:3c11:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3b8ba6bcc90mr1710766a91.34.1796982243570;
        Fri, 11 Dec 2026 01:44:03 -0800 (PST)
Received: from codespaces-0b46bb.ktkhmpmw22vebpok31ngjx2qsb.ix.internal.cloudapp.net ([23.97.62.117])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm2722140a91.6.2026.12.11.01.44.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:44:02 -0800 (PST)
From: =?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <bobitanoshi2014@gmail.com>
To: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <akirasumeragi699@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: [PATCH v2 08/10] docs/translations/vi_VN: translate submitting-patches in full
Date: Fri, 11 Dec 2026 09:43:14 +0000
Message-ID: <20261211094327.45605-8-bobitanoshi2014@gmail.com>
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

Replace the submitting-patches summary with a complete Vietnamese
translation covering describing changes, splitting patches, recipients,
plain-text email, review replies, DCO sign-off, Acked-by/Co-developed-by,
Fixes and other tags, the canonical patch format, In-Reply-To, base tree
information and references.

Claude-Session: https://claude.ai/code/session_01CY6mfC1JEHRmRrfMEH1SAH
Signed-off-by: Lê Đình Quốc Hưng <bobitanoshihung20140502@proton.me>
---
 .../vi_VN/process/submitting-patches.rst      | 895 +++++++++++++++---
 1 file changed, 772 insertions(+), 123 deletions(-)

diff --git a/Documentation/translations/vi_VN/process/submitting-patches.rst b/Documentation/translations/vi_VN/process/submitting-patches.rst
index 9fd3a2bd5fc..752bbd43de6 100644
--- a/Documentation/translations/vi_VN/process/submitting-patches.rst
+++ b/Documentation/translations/vi_VN/process/submitting-patches.rst
@@ -2,180 +2,829 @@
 
 .. _vi_VN_submittingpatches:
 
-======================================================================
-Tóm tắt: Gửi bản vá, hướng dẫn thiết yếu để đưa mã của bạn vào nhân
-======================================================================
+Gửi bản vá: hướng dẫn thiết yếu để đưa mã của bạn vào nhân
+==========================================================
 
-.. note::
-
-   Đây là bản **tóm tắt** bằng tiếng Việt, không phải bản dịch đầy đủ của
-   :ref:`submittingpatches`. Bản gốc có nhiều ví dụ và quy tắc chi tiết (nhất
-   là về các thẻ và định dạng bản vá); khi cần hãy đọc bản tiếng Anh, là bản
-   chính thức duy nhất.
+Đối với người hoặc công ty muốn gửi một thay đổi cho nhân Linux, quy trình đôi
+khi có vẻ khó khăn nếu bạn chưa quen với "hệ thống". Tài liệu này là tập hợp
+các gợi ý có thể tăng đáng kể khả năng thay đổi của bạn được chấp nhận.
 
-Tài liệu gốc là tập hợp các gợi ý giúp tăng đáng kể khả năng thay đổi của bạn
-được chấp nhận. Nó giả định bạn dùng ``git`` để chuẩn bị bản vá. Xem thêm
-``Documentation/process/development-process.rst`` và
-``Documentation/process/submit-checklist.rst``; riêng bản vá device tree bindings
+Tài liệu chứa rất nhiều gợi ý được trình bày ngắn gọn. Để biết chi tiết về quy
+trình phát triển nhân, xem ``Documentation/process/development-process.rst``.
+Ngoài ra, hãy đọc ``Documentation/process/submit-checklist.rst`` để có danh sách
+các việc cần kiểm tra trước khi gửi mã. Riêng bản vá cho device tree bindings,
 xem ``Documentation/devicetree/bindings/submitting-patches.rst``.
 
-Lấy cây mã nguồn hiện tại
-=========================
+Tài liệu này giả định bạn dùng ``git`` để chuẩn bị bản vá. Nếu chưa quen với
+``git``, bạn nên học nó; nó sẽ giúp công việc phát triển nhân của bạn dễ dàng
+hơn nhiều.
+
+Một số phân hệ và cây người duy trì có quy trình và kỳ vọng riêng; xem thêm
+``Documentation/process/maintainer-handbooks.rst``.
+
+Lấy một cây mã nguồn hiện tại
+-----------------------------
+
+Nếu bạn chưa có kho mã nguồn nhân hiện tại, dùng ``git`` để lấy về. Bạn nên bắt
+đầu từ kho mainline::
 
-Bắt đầu từ kho mainline
-(``git clone git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git``),
-nhưng lưu ý rằng nhiều người duy trì phân hệ muốn thấy bản vá được chuẩn bị
-trên cây của họ. Tìm mục **T:** của phân hệ trong tệp MAINTAINERS, hoặc hỏi
-trực tiếp người duy trì.
+  git clone git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
+
+Tuy nhiên, bạn có thể không muốn phát triển trực tiếp trên mainline. Hầu hết
+người duy trì phân hệ có cây riêng và muốn thấy bản vá được chuẩn bị dựa trên
+cây đó. Hãy xem mục **T:** của phân hệ trong tệp MAINTAINERS để tìm cây đó, hoặc
+hỏi trực tiếp người duy trì nếu cây không được liệt kê.
+
+.. _vi_VN_describe_changes:
 
 Mô tả thay đổi của bạn
-======================
+----------------------
+
+Hãy mô tả vấn đề. Dù bản vá của bạn là một dòng sửa lỗi hay 5000 dòng của một
+tính năng mới, phải có một vấn đề thực sự thúc đẩy công việc này. Hãy thuyết
+phục người xét duyệt rằng có vấn đề đáng sửa và đáng để họ đọc quá đoạn đầu.
+
+Hãy mô tả tác động đối với người dùng. Các lỗi gây crash hoặc treo hệ thống thì
+rất thuyết phục, nhưng không phải lỗi nào cũng rõ ràng như vậy. Ngay cả khi vấn
+đề được phát hiện trong lúc xem xét mã, hãy mô tả tác động mà bạn nghĩ nó có thể
+gây ra với người dùng. Hãy nhớ rằng phần lớn các cài đặt Linux chạy nhân từ các
+nhánh stable phụ hoặc nhân riêng của nhà cung cấp, chỉ chọn lọc một số bản vá từ
+upstream. Vì vậy, hãy đưa vào mọi thông tin có thể giúp định tuyến thay đổi của
+bạn xuống các nhánh đó: hoàn cảnh gây ra lỗi, trích đoạn dmesg, mô tả crash, hồi
+quy hiệu năng, độ trễ tăng đột biến, hiện tượng treo, v.v.
+
+Hãy định lượng các tối ưu hóa và các đánh đổi. Nếu bạn khẳng định cải thiện về
+hiệu năng, bộ nhớ, kích thước stack hay kích thước nhị phân, hãy đưa số liệu để
+chứng minh. Đồng thời, hãy mô tả các chi phí không hiển nhiên. Tối ưu hóa thường
+không miễn phí mà là đánh đổi giữa CPU, bộ nhớ và khả năng đọc hiểu; hoặc với
+heuristic, là đánh đổi giữa các khối lượng công việc khác nhau. Hãy mô tả những
+nhược điểm dự kiến để người xét duyệt có thể cân nhắc chi phí và lợi ích.
+
+Khi vấn đề đã được nêu rõ, hãy mô tả chi tiết kỹ thuật những gì bạn đang làm để
+giải quyết nó. Điều quan trọng là mô tả thay đổi bằng ngôn ngữ đơn giản để người
+xét duyệt có thể kiểm chứng rằng mã đang hoạt động đúng như bạn định.
+
+Người duy trì sẽ cảm ơn bạn nếu bạn viết mô tả bản vá theo dạng có thể đưa thẳng
+vào hệ thống quản lý mã nguồn ``git`` như một "commit log". Xem mục về định
+dạng bản vá chuẩn bên dưới.
+
+Hãy chỉ giải quyết một vấn đề trong mỗi bản vá. Nếu phần mô tả bắt đầu dài ra,
+đó là dấu hiệu bạn nên tách bản vá.
+
+Khi gửi hoặc gửi lại một bản vá hay loạt bản vá, hãy đưa mô tả đầy đủ và lý do
+của nó. Đừng chỉ nói đây là phiên bản thứ N của bản vá. Đừng mong người duy trì
+phân hệ tra cứu các phiên bản trước hay các URL được tham chiếu để lấy mô tả và
+đưa vào bản vá. Nói cách khác, bản vá (hoặc loạt bản vá) và phần mô tả của nó
+phải tự đứng vững một mình. Điều này có lợi cho cả người duy trì và người xét
+duyệt, vì một số người xét duyệt có thể chưa từng nhận các phiên bản trước.
+
+Hãy mô tả thay đổi ở thể mệnh lệnh, ví dụ "make xyzzy do frotz" (làm cho xyzzy
+làm frotz), thay vì "[This patch] makes xyzzy do frotz" hoặc "[I] changed xyzzy
+to do frotz". Như thể bạn đang ra lệnh cho mã nguồn thay đổi hành vi của nó.
+
+Nếu bạn muốn nhắc tới một commit cụ thể, đừng chỉ ghi mã SHA-1. Hãy kèm cả dòng
+tóm tắt một dòng của commit đó để người xét duyệt dễ hiểu nó nói về điều gì. Ví
+dụ::
+
+  Commit e21d2170f36602ae2708 ("video: remove unnecessary
+  platform_set_drvdata()") removed the unnecessary
+  platform_set_drvdata(), but left the variable "dev" unused,
+  delete it.
+
+Bạn cũng nên dùng ít nhất 12 ký tự đầu của SHA-1. Kho mã nhân chứa *rất nhiều*
+đối tượng, nên việc trùng lặp với mã ngắn hơn là một khả năng thực sự. Hãy nhớ
+rằng dù hiện tại mã sáu ký tự của bạn chưa trùng, điều đó có thể thay đổi sau
+năm năm.
 
-Phần mô tả (changelog) cần: nêu vấn đề bạn đang giải quyết và thuyết phục người
-xét duyệt rằng nó đáng sửa; mô tả tác động đến người dùng (nhiều bản nhân chạy
-thực tế chỉ chọn lọc một số bản vá từ upstream, nên hãy ghi mọi thông tin giúp
-định tuyến thay đổi của bạn); với vấn đề hiệu năng hãy đưa số liệu đo; mô tả
-giải pháp, tốt nhất theo thể mệnh lệnh ("make xyzzy do frotz", chứ không phải
-"This patch makes..."); và tham chiếu commit bằng 12 ký tự đầu của mã băm cùng
-tiêu đề của nó. Mô tả được ngắt dòng ở 75 cột (trừ các thẻ). Không nên chỉ
-dùng đường dẫn tới tài liệu bên ngoài mà không tóm tắt lại trong commit message.
+Nếu các thảo luận liên quan hoặc bối cảnh của thay đổi có trên web, hãy thêm thẻ
+``Link:`` trỏ tới chúng. Nếu bản vá là kết quả của một thảo luận trước đó trên
+danh sách thư hoặc một điều được ghi trên web, hãy trỏ tới nó.
+
+Khi liên kết tới kho lưu trữ danh sách thư, ưu tiên dùng dịch vụ lưu trữ
+lore.kernel.org. Để tạo URL, lấy nội dung của tiêu đề ``Message-ID`` của thư
+(không kèm dấu ngoặc nhọn). Ví dụ::
+
+    Link: https://lore.kernel.org/30th.anniversary.repost@klaava.Helsinki.FI
+
+Hãy kiểm tra liên kết để chắc chắn nó hoạt động và trỏ tới đúng thư liên quan.
+
+Tuy nhiên, hãy viết sao cho lời giải thích có thể hiểu được mà không cần tài
+nguyên bên ngoài. Ngoài việc đưa URL tới kho lưu trữ thư hoặc báo cáo lỗi, hãy
+tóm tắt các điểm chính của thảo luận dẫn tới bản vá như bạn đã gửi.
+
+Nếu bản vá sửa một lỗi, hãy dùng thẻ ``Closes:`` với URL trỏ tới báo cáo trong
+kho lưu trữ thư hoặc trình theo dõi lỗi công khai. Ví dụ::
+
+    Closes: https://example.com/issues/1234
+
+Một số trình theo dõi lỗi có thể tự động đóng issue khi commit có thẻ đó được
+áp dụng. Một số bot theo dõi danh sách thư cũng có thể nhận diện thẻ này và thực
+hiện hành động tương ứng. Trình theo dõi lỗi riêng tư và URL không hợp lệ là
+không được phép.
+
+Nếu bản vá sửa một lỗi do một commit cụ thể gây ra (ví dụ bạn tìm ra lỗi bằng
+``git bisect``), hãy dùng thẻ ``Fixes:`` với ít nhất 12 ký tự đầu của SHA-1 và
+dòng tóm tắt. Đừng tách thẻ thành nhiều dòng; thẻ được miễn quy tắc "ngắt ở 75
+cột" để đơn giản hóa các script phân tích. Ví dụ::
+
+    Fixes: 54a4f0239f2e ("KVM: MMU: make kvm_mmu_zap_page() return the number of pages it actually freed")
+
+Các thiết lập ``git config`` sau có thể dùng để thêm một định dạng hiển thị đẹp
+cho kiểu trên khi dùng ``git log`` hoặc ``git show``::
+
+    [core]
+            abbrev = 12
+    [pretty]
+            fixes = Fixes: %h (\"%s\")
+
+Ví dụ lệnh::
+
+    $ git log -1 --pretty=fixes 54a4f0239f2e
+    Fixes: 54a4f0239f2e ("KVM: MMU: make kvm_mmu_zap_page() return the number of pages it actually freed")
+
+.. _vi_VN_split_changes:
 
 Tách các thay đổi
-=================
+-----------------
+
+Hãy tách mỗi **thay đổi logic** thành một bản vá riêng. Ví dụ, nếu thay đổi
+của bạn gồm cả sửa lỗi và tối ưu hiệu năng cho cùng một driver, hãy tách chúng
+thành hai hoặc nhiều bản vá. Nếu thay đổi bao gồm cập nhật một API và một driver
+mới dùng API đó, hãy tách thành hai bản vá.
+
+Ngược lại, nếu bạn thực hiện một thay đổi duy nhất trên nhiều tệp, hãy gom chúng
+vào một bản vá. Một thay đổi logic được đóng gói trong một bản vá.
+
+Điều cần nhớ là mỗi bản vá nên tạo ra một thay đổi dễ hiểu, có thể được người xét
+duyệt kiểm chứng. Mỗi bản vá nên có thể được biện minh bằng chính giá trị của nó.
 
-Mỗi thay đổi logic riêng tách thành một bản vá riêng, mỗi bản vá phải đúng và
-biên dịch được độc lập, để dễ xét duyệt và dễ dùng ``git bisect``. Nhưng nếu
-nhiều thay đổi cùng làm việc thì phải gộp lại thành một bản vá. Đừng trộn việc
-sửa phong cách, chuyển mã, hay thay đổi chức năng vào cùng một bản vá.
+Nếu một bản vá phụ thuộc vào bản vá khác để thay đổi hoàn chỉnh, điều đó không
+sao. Chỉ cần ghi trong mô tả: **"this patch depends on patch X"** (bản vá này phụ
+thuộc vào bản vá X).
+
+Khi chia thay đổi thành một loạt bản vá, hãy đặc biệt cẩn thận để nhân vẫn biên
+dịch và chạy đúng sau mỗi bản vá. Các nhà phát triển dùng ``git bisect`` để tìm
+lỗi có thể tách loạt bản vá của bạn ở bất kỳ điểm nào; họ sẽ không cảm ơn bạn nếu
+bạn đưa lỗi vào giữa chừng.
+
+Nếu không thể cô đọng bộ bản vá thành ít bản vá hơn, hãy gửi khoảng 15 bản vá một
+lần và chờ xét duyệt, tích hợp rồi mới gửi tiếp.
 
 Kiểm tra phong cách thay đổi
-============================
+----------------------------
+
+Kiểm tra bản vá để phát hiện các vi phạm phong cách cơ bản; chi tiết xem trong
+``Documentation/process/coding-style.rst``. Không làm vậy chỉ khiến người xét
+duyệt mất thời gian và bản vá có thể bị từ chối mà thậm chí không được đọc.
+
+Một ngoại lệ đáng chú ý là khi chuyển mã từ tệp này sang tệp khác: trong trường
+hợp đó, bạn không nên sửa bất kỳ phần nào của mã được chuyển trong cùng bản vá
+đã chuyển nó. Điều này làm rõ việc di chuyển mã và các thay đổi của bạn, giúp
+việc xem xét khác biệt dễ hơn và giúp các công cụ theo dõi lịch sử mã tốt hơn.
+
+Hãy kiểm tra bản vá bằng bộ kiểm tra phong cách ``scripts/checkpatch.pl`` trước
+khi gửi. Tuy nhiên, hãy xem công cụ này như một hướng dẫn, không phải thay thế
+cho phán đoán của con người. Nếu mã của bạn trông tốt hơn khi có một vi phạm thì
+có lẽ tốt nhất là để nguyên.
 
-Kiểm tra bằng ``scripts/checkpatch.pl``. Công cụ này không phải lúc nào cũng
-đúng, hãy dùng phán đoán của bạn, nhưng bạn phải có khả năng biện minh cho mọi
-vi phạm còn sót lại. Xem ``Documentation/process/coding-style.rst``.
+Công cụ báo cáo ở ba mức:
+
+* ERROR: những điều rất có khả năng sai.
+* WARNING: những điều cần xem xét cẩn thận.
+* CHECK: những điều cần suy nghĩ.
+
+Bạn nên có thể biện minh cho mọi vi phạm còn lại trong bản vá.
 
 Chọn người nhận bản vá
-======================
+----------------------
+
+Bạn luôn nên CC người duy trì phân hệ liên quan và các danh sách thư của mã mà
+bản vá chạm tới. Xem tệp MAINTAINERS và lịch sử sửa đổi của mã để biết ai là
+người duy trì. Công cụ ``scripts/get_maintainer.pl`` rất hữu ích ở bước này (truyền
+đường dẫn các bản vá làm đối số cho ``scripts/get_maintainer.pl``). Nếu không
+tìm được người duy trì cho phân hệ bạn làm việc, Andrew Morton
+(akpm@linux-foundation.org) là người duy trì cuối cùng.
+
+Bạn cũng nên chọn ít nhất một danh sách thư để nhận bản sao bộ bản vá. Tìm trong
+MAINTAINERS danh sách thư riêng của phân hệ; bản vá của bạn có thể sẽ nhận được
+nhiều sự chú ý hơn ở đó.
+
+linux-kernel@vger.kernel.org đóng vai trò danh sách cuối cùng cho các bản vá không
+có danh sách riêng của phân hệ. Tuy nhiên, đừng gửi spam tới các danh sách hoặc
+người không liên quan.
+
+Nhiều danh sách liên quan đến nhân được lưu trữ tại kernel.org; bạn có thể tìm
+danh sách tại https://subspace.kernel.org. Cũng có những danh sách liên quan đến
+nhân được đặt ở nơi khác.
+
+Linus Torvalds là người có quyết định cuối cùng đối với mọi thay đổi được chấp
+nhận vào nhân Linux. Địa chỉ thư của ông là <torvalds@linux-foundation.org>.
+Ông nhận rất nhiều thư, và đến nay rất ít bản vá đi trực tiếp qua Linus, nên bạn
+nên cố gắng *tránh* gửi thư cho ông.
+
+Nếu bạn có bản vá sửa một lỗi có thể liên quan đến bảo mật, bạn cần đọc trước
+``Documentation/process/security-bugs.rst``: tài liệu này giải thích lỗi nào phải
+xử lý riêng tư và gửi cho ai. Phần lớn các bản sửa như vậy vẫn được đăng công
+khai như mọi bản sửa khác, nhưng chương trình tái hiện và mã khai thác của chúng
+tuyệt đối không được đăng công khai.
+
+Bản vá sửa một lỗi nghiêm trọng trong bản phát hành đã có nên được gửi cho người
+duy trì stable bằng cách thêm dòng sau vào phần ký tên của bản vá (lưu ý: đây
+KHÔNG phải là người nhận thư)::
+
+  Cc: stable@vger.kernel.org
+
+Bạn cũng nên đọc ``Documentation/process/stable-kernel-rules.rst`` bên cạnh tài
+liệu này.
+
+Nếu thay đổi ảnh hưởng đến giao diện giữa không gian người dùng và nhân, hãy gửi
+cho người duy trì man-pages (được liệt kê trong MAINTAINERS) một bản vá man-pages,
+hoặc ít nhất một thông báo về thay đổi để một số thông tin được đưa vào trang
+hướng dẫn. Các thay đổi API không gian người dùng cũng nên được CC tới
+linux-api@vger.kernel.org.
 
-Dùng ``scripts/get_maintainer.pl`` (truyền đường dẫn các bản vá làm đối số) để
-tìm người duy trì và danh sách thư cần gửi tới. Luôn CC danh sách thư liên quan.
-Nếu không chắc, gửi tới ``linux-kernel@vger.kernel.org``. Với bản vá có hàm ý bảo mật, trước hết đọc ``Documentation/process/security-bugs.rst`` để biết lỗi nào phải xử lý riêng tư. Phần lớn bản vá như vậy vẫn đăng công khai bình thường; chỉ chương trình tái hiện và mã khai thác là tuyệt đối không đăng công khai. Bản vá có tác
-động tới giao diện không gian người dùng nên được CC tới
-``linux-api@vger.kernel.org``.
+Không MIME, không liên kết, không nén, không đính kèm: chỉ văn bản thuần
+------------------------------------------------------------------------
 
-Chỉ văn bản thuần: không MIME, không liên kết, không nén, không đính kèm
-========================================================================
+Linus và các nhà phát triển nhân khác cần đọc và bình luận trên các thay đổi bạn
+gửi. Điều quan trọng là nhà phát triển nhân có thể "trích dẫn" thay đổi của bạn
+bằng các công cụ thư tiêu chuẩn để bình luận vào những phần cụ thể của mã. Vì
+vậy, mọi bản vá nên được gửi qua thư điện tử dạng "nội tuyến" (inline). Cách dễ
+nhất là dùng ``git send-email``, được khuyến nghị mạnh mẽ. Có hướng dẫn tương
+tác cho ``git send-email`` tại https://git-send-email.io.
 
-Bản vá phải nằm trong thân thư, ở dạng văn bản thuần, để người xét duyệt có thể
-trích dẫn và bình luận từng dòng. Chương trình thư không được làm hỏng khoảng
-trắng hay ngắt dòng. Có thể dùng ``git send-email`` để gửi. Chi tiết xem
-``Documentation/process/email-clients.rst``.
+Nếu bạn không dùng ``git send-email``:
+
+.. warning::
+
+  Hãy cẩn thận với chức năng tự động xuống dòng của trình soạn thảo: nó có thể
+  làm hỏng bản vá nếu bạn sao chép và dán.
+
+Không đính kèm bản vá dưới dạng tệp MIME, dù có nén hay không. Nhiều ứng dụng thư
+phổ biến không luôn truyền tệp MIME dưới dạng văn bản thuần, khiến không thể
+bình luận vào mã của bạn. Một tệp MIME cũng khiến Linus mất thêm thời gian xử lý,
+làm giảm khả năng thay đổi của bạn được chấp nhận.
+
+Ngoại lệ: nếu trình thư của bạn làm hỏng bản vá, ai đó có thể yêu cầu bạn gửi lại
+dưới dạng MIME.
+
+Xem ``Documentation/process/email-clients.rst`` để có gợi ý cấu hình trình thư
+sao cho bản vá được gửi nguyên vẹn.
 
 Trả lời các bình luận xét duyệt
-===============================
+-------------------------------
+
+Bản vá của bạn gần như chắc chắn sẽ nhận được bình luận từ người xét duyệt về cách
+cải thiện, dưới dạng trả lời thư của bạn. Bạn phải trả lời những bình luận đó;
+phớt lờ người xét duyệt là cách chắc chắn để bị phớt lờ lại. Bạn có thể trả lời
+thẳng vào thư của họ để đáp lại bình luận. Những bình luận hoặc câu hỏi không dẫn
+đến thay đổi mã thì gần như chắc chắn cũng nên được ghi thành một bình luận hoặc
+mục trong changelog, để người xét duyệt sau hiểu rõ hơn chuyện gì đang xảy ra.
+
+Hãy nói rõ với người xét duyệt bạn đang thay đổi những gì, và cảm ơn họ vì đã
+dành thời gian. Xét duyệt mã là một quá trình mệt mỏi và tốn thời gian, và người
+xét duyệt đôi khi cáu gắt. Dù vậy, hãy trả lời lịch sự và giải quyết các vấn đề
+họ nêu ra. Khi gửi phiên bản kế tiếp, hãy thêm ``patch changelog`` (nhật ký thay
+đổi của bản vá) vào thư giới thiệu hoặc từng bản vá, mô tả khác biệt so với lần
+gửi trước (xem mục định dạng bản vá chuẩn bên dưới).
+
+Hãy thông báo cho những người đã bình luận về bản vá của bạn về phiên bản mới
+bằng cách thêm họ vào danh sách CC của bản vá.
+
+Xem ``Documentation/process/email-clients.rst`` để biết khuyến nghị về trình thư
+và phép lịch sự trên danh sách thư.
 
-Hầu như chắc chắn bạn sẽ nhận được bình luận. Hãy phản hồi từng bình luận, sửa
-mã nếu bình luận đúng, hoặc giải thích rõ ràng vì sao không sửa. Ghi chú trong
-bản vá các thay đổi giữa các phiên bản. Đừng bực bội và đừng bỏ qua bình luận.
-Người xét duyệt tốn công sức, hãy cảm ơn họ.
+.. _vi_VN_interleaved_replies:
 
 Dùng trả lời xen kẽ đã cắt gọn trong thảo luận qua thư
-======================================================
+------------------------------------------------------
 
-Trích dẫn vừa đủ phần đang trả lời và viết câu trả lời ngay bên dưới phần trích
-đó, thay vì viết lên đầu thư (top-posting); xóa các phần không còn liên quan.
+Trả lời đặt ở đầu thư (top-posting) bị khuyến cáo mạnh mẽ trong thảo luận phát
+triển nhân. Trả lời xen kẽ (hay còn gọi là trả lời "nội tuyến") giúp cuộc trò
+chuyện dễ theo dõi hơn. Xem thêm:
+https://en.wikipedia.org/wiki/Posting_style#Interleaved_style
+
+Như một câu hỏi thường gặp trên danh sách thư::
+
+  A: http://en.wikipedia.org/wiki/Top_post
+  Q: Where do I find info about this thing called top-posting?
+  A: Because it messes up the order in which people normally read text.
+  Q: Why is top-posting such a bad thing?
+  A: Top-posting.
+  Q: What is the most annoying thing in e-mail?
+
+Tương tự, hãy cắt bớt mọi trích dẫn không cần thiết và không liên quan tới trả
+lời của bạn. Điều này giúp người khác dễ tìm câu trả lời hơn, và tiết kiệm thời
+gian và không gian. Xem thêm: http://daringfireball.net/2007/07/on_top ::
+
+  A: No.
+  Q: Should I include quotations after my reply?
+
+.. _vi_VN_resend_reminders:
 
 Đừng nản lòng, cũng đừng nóng vội
-=================================
+---------------------------------
+
+Sau khi gửi thay đổi, hãy kiên nhẫn chờ đợi. Người xét duyệt là người bận rộn và
+có thể không xem bản vá của bạn ngay lập tức.
+
+Ngày trước, bản vá thường biến mất không có phản hồi, nhưng quy trình phát triển
+hiện nay đã trơn tru hơn nhiều. Bạn thường sẽ nhận được bình luận trong vài tuần
+(thường là 2 đến 3 tuần). Nếu không có phản hồi, hãy kiểm tra xem bạn đã gửi bản
+vá đến đúng nơi chưa.
+
+Hãy chờ ít nhất một tuần trước khi gửi lại hoặc nhắc người xét duyệt, có thể lâu
+hơn vào các thời điểm bận rộn như cửa sổ merge.
 
-Nếu bạn không nhận được phản hồi trong vài tuần (thường 2-3 tuần), hãy kiểm tra
-lại bạn đã gửi đúng người và đúng danh sách chưa. Chờ ít nhất một tuần trước khi
-gửi lại hoặc nhắc người xét duyệt (trừ trường hợp khẩn cấp), và có thể gửi lại
-với từ "RESEND" trong dòng tiêu đề nếu bản vá không có thay đổi nào.
+Sau vài tuần, bạn cũng có thể gửi lại bản vá hoặc loạt bản vá với từ "RESEND"
+trong dòng tiêu đề::
+
+   [PATCH Vx RESEND] sub/sys: Condensed patch summary
+
+Đừng thêm "RESEND" khi bạn gửi một phiên bản đã sửa đổi của bản vá hoặc loạt bản
+vá. "RESEND" chỉ áp dụng khi gửi lại một bản vá hoặc loạt bản vá không có bất kỳ
+thay đổi nào so với lần gửi trước.
 
 Ghi PATCH trong dòng tiêu đề
-============================
+----------------------------
+
+Do lượng thư rất lớn gửi tới Linus và linux-kernel, theo quy ước, bạn nên đặt
+tiền tố ``[PATCH]`` cho dòng tiêu đề. Điều này giúp Linus và các nhà phát triển
+nhân dễ phân biệt bản vá với các thư thảo luận khác. ``git send-email`` sẽ làm
+điều này tự động cho bạn.
 
-Dòng tiêu đề thư nên có tiền tố ``[PATCH]`` (hoặc ``[PATCH v2]``, ``[PATCH
-v2 3/5]``...) để người duy trì phân biệt bản vá với các thư thảo luận khác.
-``git format-patch`` làm việc này giúp bạn. Dùng ``RFC`` để đánh dấu đây là yêu
-cầu bình luận chứ chưa phải bản vá để áp dụng.
+.. _vi_VN_signed_off:
 
 Ký tên cho công việc của bạn: Developer's Certificate of Origin
-===============================================================
+---------------------------------------------------------------
 
-Để theo dõi nguồn gốc bản vá, nhân dùng thẻ ``Signed-off-by:``, thể hiện bạn
-đã đọc và đồng ý với Developer's Certificate of Origin (DCO). Về cơ bản, DCO
-xác nhận rằng bạn có quyền nộp đóng góp theo giấy phép của dự án: tự bạn viết
-nó, hoặc nó dựa trên mã có giấy phép tương thích, hoặc nó do người khác cung
-cấp cho bạn với chứng nhận đó; và bạn hiểu rằng đóng góp (kể cả tên và địa chỉ
-thư của bạn) được lưu công khai. Dùng ``git commit -s`` để thêm thẻ. Chỉ con
-người mới ký được DCO. Cần dùng tên thật (không dùng biệt danh hay tên ẩn
-danh).
+Để cải thiện việc theo dõi ai đã làm gì, đặc biệt với các bản vá đi qua nhiều lớp
+người duy trì trước khi đến được đích cuối cùng trong nhân, chúng tôi đưa ra thủ
+tục "ký tên" (sign-off) cho các bản vá được gửi qua thư.
 
-Khi nào dùng Acked-by:, Cc: và Co-developed-by:
-===============================================
+Chữ ký là một dòng đơn giản ở cuối phần giải thích bản vá, xác nhận rằng bạn đã
+viết bản vá hoặc có quyền chuyển nó đi như một bản vá mã nguồn mở. Quy tắc khá
+đơn giản: nếu bạn có thể xác nhận các điều sau:
 
-* ``Acked-by:`` thể hiện người được nêu tên (thường là người duy trì phần mã bị
-  ảnh hưởng) đồng ý với bản vá, nhưng không phải là xét duyệt kỹ.
-* ``Cc:`` là người nhận bản vá để họ biết và có cơ hội bình luận.
-* ``Co-developed-by:`` ghi nhận người cùng viết bản vá, và phải đi kèm thẻ
-  ``Signed-off-by:`` của chính người đó, ngay sau thẻ Co-developed-by.
+::
 
-Dùng Reported-by:, Tested-by:, Reviewed-by:, Suggested-by: và Fixes:
-=====================================================================
+    Developer's Certificate of Origin 1.1
+
+    By making a contribution to this project, I certify that:
+
+    (a) The contribution was created in whole or in part by me and I
+        have the right to submit it under the open source license
+        indicated in the file; or
+
+    (b) The contribution is based upon previous work that, to the best
+        of my knowledge, is covered under an appropriate open source
+        license and I have the right under that license to submit that
+        work with modifications, whether created in whole or in part
+        by me, under the same open source license (unless I am
+        permitted to submit under a different license), as indicated
+        in the file; or
+
+    (c) The contribution was provided directly to me by some other
+        person who certified (a), (b) or (c) and I have not modified
+        it.
 
-* ``Reported-by:`` ghi nhận người đã báo lỗi mà bản vá sửa (cần được phép nếu
-  báo lỗi riêng tư); nên kèm thẻ ``Closes:`` có liên kết tới báo cáo.
-* ``Tested-by:`` ghi nhận người đã kiểm thử bản vá.
-* ``Reviewed-by:`` thể hiện người xét duyệt đã tuyên bố theo Reviewer's
-  statement of oversight (đã xem xét kỹ về mặt kỹ thuật).
-* ``Suggested-by:`` ghi nhận người đề xuất ý tưởng.
-* ``Fixes:`` chỉ ra commit mà bản vá này sửa lỗi, theo định dạng 12 ký tự
-  đầu mã băm kèm tiêu đề trong ngoặc kép; nó giúp đưa bản sửa vào các nhánh
-  stable.
+    (d) I understand and agree that this project and the contribution
+        are public and that a record of the contribution (including all
+        personal information I submit with it, including my sign-off) is
+        maintained indefinitely and may be redistributed consistent with
+        this project or the open source license(s) involved.
 
-Khi gắn thẻ cho một người, cần được sự cho phép rõ ràng của họ, trừ Cc:, Reported-by: và Suggested-by:. Với ba thẻ này, được ngầm cho phép nếu người đó từng đóng góp cho nhân bằng đúng tên và địa chỉ thư (theo lore hoặc lịch sử commit); riêng Reported-by: và Suggested-by: thì báo cáo hoặc đề xuất phải được đưa ra công khai. Bugzilla.kernel.org là nơi công khai nhưng địa chỉ thư ở đó là riêng tư, không đưa vào thẻ trừ khi người đó đã dùng địa chỉ ấy trong các đóng góp trước.
+thì bạn chỉ cần thêm một dòng như sau::
+
+    Signed-off-by: Random J Developer <random@developer.example.org>
+
+Bạn phải dùng một danh tính đã biết (xin lỗi, không chấp nhận đóng góp ẩn danh).
+
+Dùng ``git commit -s`` sẽ tự thêm dòng này cho bạn. Các lần revert cũng nên có
+"Signed-off-by"; ``git revert -s`` làm điều đó cho bạn.
+
+Một số người còn thêm các thẻ bổ sung ở cuối. Chúng sẽ bị bỏ qua, nhưng bạn có thể
+dùng để đánh dấu quy trình nội bộ của công ty hoặc để nêu một chi tiết đặc biệt
+về chữ ký.
+
+Các Signed-off-by: tiếp theo sau của tác giả là của những người xử lý và chuyển
+bản vá, nhưng không tham gia phát triển nó. Chuỗi SoB nên phản ánh **đúng** lộ
+trình mà bản vá đã đi qua khi được chuyển đến người duy trì và cuối cùng đến
+Linus, với SoB đầu tiên thể hiện quyền tác giả chính của người viết.
+
+.. _vi_VN_acked_by:
+
+Khi nào dùng Acked-by:, Cc: và Co-developed-by:
+-----------------------------------------------
+
+Thẻ Signed-off-by: cho biết người ký đã tham gia phát triển bản vá, hoặc đã nằm
+trên đường chuyển giao của nó. Nếu một người không trực tiếp tham gia chuẩn bị
+hay xử lý bản vá nhưng muốn thể hiện sự chấp thuận, họ có thể yêu cầu thêm dòng
+Acked-by: vào changelog của bản vá.
+
+Acked-by: dành cho những người chịu trách nhiệm hoặc có liên quan đến mã bị ảnh
+hưởng theo cách nào đó. Thường nhất là người duy trì, khi họ không đóng góp cũng
+không chuyển tiếp bản vá.
+
+Acked-by: cũng có thể được dùng bởi các bên liên quan khác, như người có kiến
+thức chuyên môn (ví dụ tác giả gốc của đoạn mã bị sửa), người xét duyệt phía
+không gian người dùng đối với một bản vá uAPI nhân, hoặc người dùng chính của một
+tính năng. Khi cần, có thể thêm "hậu tố #" để làm rõ ý nghĩa::
+
+    Acked-by: The Stakeholder <stakeholder@example.org> # As primary user
+
+Acked-by: không trang trọng như Signed-off-by:. Nó là bản ghi rằng người ack đã
+ít nhất xem xét bản vá và tỏ ý chấp nhận. Vì vậy, người gộp bản vá đôi khi tự
+chuyển lời "yep, looks good to me" của người ack thành Acked-by: (nhưng thường tốt
+hơn là hỏi một cái ack rõ ràng).
+
+Acked-by: cũng kém trang trọng hơn Reviewed-by:. Ví dụ, người duy trì có thể dùng
+nó để thể hiện họ đồng ý cho bản vá được đưa vào, nhưng họ có thể chưa xem xét kỹ
+như khi có Reviewed-by:. Tương tự, một người dùng chính có thể chưa thực hiện xét
+duyệt kỹ thuật, nhưng hài lòng với hướng tiếp cận, tính năng hoặc giao diện người
+dùng.
+
+Acked-by: không nhất thiết thể hiện sự chấp thuận đối với toàn bộ bản vá. Ví dụ,
+nếu một bản vá ảnh hưởng nhiều phân hệ và có Acked-by: từ một người duy trì của
+một phân hệ, điều đó thường chỉ có nghĩa là họ chấp thuận phần thuộc mã của họ.
+Hãy dùng phán đoán.
+
+Khi không chắc, người ta nên tham khảo thảo luận gốc trong kho lưu trữ danh sách
+thư. Cũng có thể dùng "hậu tố #" trong trường hợp này để làm rõ.
+
+Nếu một người có cơ hội bình luận về bản vá nhưng không làm vậy, bạn có thể tùy
+chọn thêm thẻ ``Cc:`` vào bản vá. Thẻ này ghi nhận rằng những bên có thể quan tâm
+đã được đưa vào thảo luận. Lưu ý đây là một trong ba thẻ bạn có thể dùng mà không
+cần sự cho phép rõ ràng của người được nêu tên (xem mục "Gắn thẻ người khác cần
+sự cho phép" bên dưới).
+
+Co-developed-by: cho biết bản vá được đồng sáng tạo bởi nhiều nhà phát triển; thẻ
+này ghi nhận các đồng tác giả bên cạnh tác giả được ghi qua From:, khi nhiều người
+cùng làm một bản vá. Vì Co-developed-by: thể hiện quyền tác giả, mỗi
+Co-developed-by: phải được theo ngay sau bởi Signed-off-by: của đồng tác giả đó.
+Quy trình ký tên tiêu chuẩn vẫn áp dụng, nghĩa là thứ tự các Signed-off-by: nên
+phản ánh lịch sử thời gian của bản vá càng sát càng tốt, dù tác giả được ghi qua
+From: hay Co-developed-by:. Đặc biệt, Signed-off-by: cuối cùng luôn phải là của
+nhà phát triển gửi bản vá.
+
+Lưu ý: thẻ From: là tùy chọn khi tác giả From: cũng là người (và địa chỉ thư) nằm
+trong dòng From: của tiêu đề thư.
+
+Ví dụ bản vá do tác giả From: gửi::
+
+    <changelog>
+    Co-developed-by: First Co-Author <first@coauthor.example.org>
+    Signed-off-by: First Co-Author <first@coauthor.example.org>
+    Co-developed-by: Second Co-Author <second@coauthor.example.org>
+    Signed-off-by: Second Co-Author <second@coauthor.example.org>
+    Signed-off-by: From Author <from@author.example.org>
+
+Ví dụ bản vá do một tác giả Co-developed-by: gửi::
+
+    From: From Author <from@author.example.org>
+
+    <changelog>
+    Co-developed-by: Random Co-Author <random@coauthor.example.org>
+    Signed-off-by: Random Co-Author <random@coauthor.example.org>
+    Signed-off-by: From Author <from@author.example.org>
+    Co-developed-by: Submitting Co-Author <sub@coauthor.example.org>
+    Signed-off-by: Submitting Co-Author <sub@coauthor.example.org>
+
+.. _vi_VN_tags:
+
+Dùng Reported-by:, Tested-by:, Reviewed-by:, Suggested-by: và Fixes:
+--------------------------------------------------------------------
+
+Thẻ Reported-by: ghi công cho người tìm và báo lỗi, và hy vọng khuyến khích họ
+tiếp tục giúp chúng tôi trong tương lai. Thẻ này dành cho lỗi; đừng dùng nó để ghi
+công cho yêu cầu tính năng. Thẻ nên đi kèm với thẻ ``Closes:`` trỏ tới báo cáo,
+trừ khi báo cáo không có trên web. Thẻ ``Link:`` có thể dùng thay cho ``Closes:``
+nếu bản vá chỉ sửa một phần trong các vấn đề được báo cáo. Lưu ý thẻ Reported-by:
+là một trong ba thẻ bạn có thể dùng mà không cần sự cho phép rõ ràng của người được
+nêu tên.
+
+Thẻ Tested-by: cho biết bản vá đã được người được nêu tên kiểm thử thành công (trong
+một môi trường nào đó). Thẻ này thông báo cho người duy trì rằng đã có kiểm thử,
+giúp tìm người kiểm thử cho các bản vá sau, và bảo đảm ghi nhận công lao cho họ.
+
+Reviewed-by:, ngược lại, cho biết bản vá đã được xét duyệt và được chấp nhận theo
+Tuyên bố của người xét duyệt về sự giám sát (Reviewer's statement of oversight)::
+
+    Reviewer's statement of oversight
+
+    By offering my Reviewed-by: tag, I state that:
+
+     (a) I have carried out a technical review of this patch to
+         evaluate its appropriateness and readiness for inclusion into
+         the mainline kernel.
+
+     (b) Any problems, concerns, or questions relating to the patch
+         have been communicated back to the submitter.  I am satisfied
+         with the submitter's response to my comments.
+
+     (c) While there may be things that could be improved with this
+         submission, I believe that it is, at this time, (1) a
+         worthwhile modification to the kernel, and (2) free of known
+         issues which would argue against its inclusion.
+
+     (d) While I have reviewed the patch and believe it to be sound, I
+         do not (unless explicitly stated elsewhere) make any
+         warranties or guarantees that it will achieve its stated
+         purpose or function properly in any given situation.
+
+Reviewed-by: là một nhận định rằng bản vá là một thay đổi phù hợp của nhân, không
+còn vấn đề kỹ thuật nghiêm trọng. Bất kỳ người xét duyệt quan tâm nào (đã thực sự
+làm công việc xét duyệt và có danh tính được biết đến) đều có thể đưa ra thẻ
+Reviewed-by: cho một bản vá. Thẻ này ghi công cho người xét duyệt và cho người duy
+trì biết mức độ xét duyệt đã thực hiện. Khi những người xét duyệt được biết là hiểu
+lĩnh vực đó và xét duyệt kỹ lưỡng, thẻ Reviewed-by: thường làm tăng khả năng bản vá
+của bạn được đưa vào nhân.
+
+Cả hai thẻ Tested-by: và Reviewed-by:, khi người kiểm thử hoặc xét duyệt đã gửi trên
+danh sách thư, tác giả nên thêm chúng vào các bản vá liên quan khi gửi phiên bản
+kế tiếp. Tuy nhiên, nếu bản vá đã thay đổi đáng kể trong phiên bản sau, các thẻ này
+có thể không còn áp dụng và nên được gỡ bỏ. Thông thường, việc gỡ bỏ Acked-by:,
+Tested-by: hoặc Reviewed-by: của ai đó nên được nêu trong changelog kèm lời giải
+thích (sau dấu phân cách '---').
+
+Thẻ Suggested-by: cho biết ý tưởng của bản vá được gợi ý bởi người được nêu tên, và
+ghi công cho họ về ý tưởng đó. Nếu chúng ta ghi công đầy đủ cho những người đề xuất
+ý tưởng, họ sẽ hy vọng được khích lệ để tiếp tục giúp chúng ta trong tương lai.
+Lưu ý đây cũng là một trong ba thẻ bạn có thể dùng mà không cần sự cho phép rõ ràng.
+
+Thẻ Fixes: cho biết bản vá sửa một lỗi trong một commit trước đó. Thẻ này giúp dễ
+xác định lỗi bắt nguồn từ đâu, điều này hỗ trợ việc xét duyệt bản sửa lỗi. Nó cũng
+giúp nhóm stable xác định các phiên bản stable nào nên nhận bản sửa của bạn. Đây là
+cách ưu tiên để nêu lỗi được sửa bởi bản vá. Xem thêm
+``describe_changes`` ở phần mô tả thay đổi phía trên.
+
+Lưu ý: thêm thẻ Fixes: không làm mất hiệu lực quy trình stable kernel cũng như yêu
+cầu CC tới stable@vger.kernel.org cho mọi ứng viên bản vá stable. Xem thêm
+``Documentation/process/stable-kernel-rules.rst``.
+
+Cuối cùng, dù việc thêm thẻ là được hoan nghênh và thường rất được đánh giá cao,
+hãy lưu ý người ký (người gửi và người duy trì) có quyền quyết định khi áp dụng các
+thẻ được đề nghị.
+
+.. _vi_VN_tagging_people:
+
+Gắn thẻ người khác cần sự cho phép
+----------------------------------
+
+Hãy cẩn thận khi thêm các thẻ nói trên vào bản vá của bạn, vì tất cả trừ Cc:,
+Reported-by: và Suggested-by: đều cần sự cho phép rõ ràng của người được nêu tên. Với
+ba thẻ này, sự cho phép ngầm đã đủ nếu người đó từng đóng góp cho nhân bằng đúng tên
+và địa chỉ thư đó theo kho lưu trữ lore hoặc lịch sử commit, và với Reported-by: và
+Suggested-by: thì báo cáo hoặc gợi ý phải được đưa ra công khai. Lưu ý
+bugzilla.kernel.org là nơi công khai theo nghĩa này, nhưng địa chỉ thư dùng ở đó là
+riêng tư; vì vậy đừng đưa chúng vào thẻ, trừ khi người đó đã dùng địa chỉ ấy trong
+các đóng góp trước.
+
+.. _vi_VN_canonical_patch_format:
 
 Định dạng bản vá chuẩn
-======================
+----------------------
+
+Phần này mô tả cách định dạng chính bản vá. Lưu ý rằng nếu bạn lưu bản vá trong
+kho ``git``, có thể tạo định dạng đúng bằng ``git format-patch``. Tuy vậy, công cụ
+không thể tự tạo nội dung cần thiết, nên vẫn hãy đọc các hướng dẫn dưới đây.
+
+Dòng tiêu đề (Subject)
+^^^^^^^^^^^^^^^^^^^^^^
+
+Dòng tiêu đề chuẩn có dạng::
+
+    Subject: [PATCH 001/123] subsystem: summary phrase
+
+Thân thư của bản vá chuẩn gồm:
+
+* Dòng ``From`` xác định tác giả bản vá, theo sau là một dòng trống (chỉ cần khi
+  người gửi không phải là tác giả).
+* Phần giải thích của thay đổi, ngắt dòng ở 75 cột, sẽ được sao chép vào changelog
+  vĩnh viễn để mô tả bản vá này.
+* Một dòng trống.
+* Các dòng ``Signed-off-by:`` như đã mô tả ở trên, cũng sẽ đi vào changelog.
+* Một dòng đánh dấu chỉ gồm ``---``.
+* Các bình luận bổ sung không phù hợp cho changelog.
+* Bản vá thực tế (đầu ra ``diff``).
+
+Định dạng dòng tiêu đề giúp sắp xếp thư theo thứ tự chữ cái rất dễ dàng, vì số thứ
+tự được đệm số 0 nên sắp xếp số và sắp xếp chữ cái cho cùng kết quả.
+
+``subsystem`` trong tiêu đề thư nên chỉ ra khu vực hoặc phân hệ của nhân đang được
+sửa.
+
+``summary phrase`` trong tiêu đề thư nên mô tả ngắn gọn bản vá trong thư đó. Không
+nên dùng tên tệp làm ``summary phrase``. Không dùng cùng một ``summary phrase`` cho
+mọi bản vá trong một loạt bản vá (loạt bản vá là một chuỗi có thứ tự gồm nhiều bản
+vá liên quan).
+
+Hãy nhớ rằng ``summary phrase`` của thư sẽ trở thành định danh duy nhất trên toàn
+cầu của bản vá đó. Nó sẽ được truyền thẳng vào changelog của ``git``. Có thể sau này
+``summary phrase`` được dùng trong các thảo luận của nhà phát triển khi nhắc tới
+bản vá. Mọi người sẽ muốn tìm kiếm ``summary phrase`` để đọc các thảo luận về bản
+vá đó. Nó cũng là thứ duy nhất mọi người nhìn thấy nhanh chóng khi, hai hoặc ba
+tháng sau, họ duyệt qua có thể hàng nghìn bản vá bằng các công cụ như ``gitk`` hoặc
+``git log --oneline``.
+
+Vì những lý do này, ``summary`` phải dài không quá 70-75 ký tự, và phải mô tả cả
+điều bản vá thay đổi lẫn lý do bản vá có thể cần thiết. Vừa ngắn gọn vừa mô tả đầy
+đủ là một thách thức, nhưng đó là điều một tóm tắt tốt nên làm.
+
+``summary phrase`` có thể có trước các thẻ trong ngoặc vuông: "Subject: [PATCH <tag>...]
+<summary phrase>". Các thẻ này không thuộc phần tóm tắt, mà mô tả cách xử lý bản vá.
+Các thẻ thông thường có thể là chỉ số phiên bản khi bản vá đã được gửi nhiều lần để
+đáp lại bình luận ("v1, v2, v3"), hoặc "RFC" để yêu cầu góp ý.
+
+Nếu một loạt có bốn bản vá, các bản vá riêng lẻ có thể được đánh số như sau: 1/4,
+2/4, 3/4, 4/4. Điều này bảo đảm nhà phát triển hiểu thứ tự áp dụng các bản vá và
+biết họ đã xem xét hoặc áp dụng tất cả các bản vá trong loạt.
+
+Một vài ví dụ tiêu đề tốt::
+
+    Subject: [PATCH 2/5] ext2: improve scalability of bitmap searching
+    Subject: [PATCH v2 01/27] x86: fix eflags tracking
+    Subject: [PATCH v2] sub/sys: Condensed patch summary
+    Subject: [PATCH v2 M/N] sub/sys: Condensed patch summary
+
+Dòng From
+^^^^^^^^^
+
+Dòng ``From`` phải là dòng đầu tiên trong thân thư, có dạng::
+
+        From: Patch Author <author@example.com>
 
-Một bản vá chuẩn gồm: dòng ``From:`` (tác giả), dòng ``Subject:`` có dạng
-``[PATCH] phân hệ: tóm tắt ngắn gọn``, phần thân mô tả đã ngắt ở 75 cột, các thẻ
-(``Signed-off-by:``, ``Fixes:``...), một dòng ``---`` rồi đến ghi chú (không
-đưa vào commit, ví dụ thay đổi giữa các phiên bản) và nội dung diff theo định
-dạng unified (``diff -up`` hoặc ``git diff``), tính từ thư mục gốc của mã nguồn
-nhân. Với loạt nhiều bản vá, gửi thêm một thư giới thiệu (cover letter) đánh số
-0/N.
+Dòng ``From`` xác định ai sẽ được ghi công là tác giả của bản vá trong changelog
+vĩnh viễn. Nếu thiếu dòng ``From``, thì dòng ``From:`` trong tiêu đề thư sẽ được dùng
+để xác định tác giả trong changelog.
 
-In-Reply-To tường minh
-======================
+Tác giả có thể ghi tổ chức của mình hoặc đơn vị tài trợ cho công việc bằng cách thêm
+tên tổ chức vào dòng ``From`` và dòng ``SoB``, ví dụ:
+
+    From: Patch Author (Company) <author@example.com>
+
+Phần giải thích
+^^^^^^^^^^^^^^^
+
+Phần giải thích sẽ được commit vào changelog nguồn vĩnh viễn, nên phải có nghĩa với
+một người đọc có năng lực, dù đã quên các chi tiết trực tiếp của cuộc thảo luận dẫn
+đến bản vá này. Những triệu chứng của lỗi mà bản vá giải quyết (thông điệp nhật ký
+nhân, oops, v.v.) đặc biệt hữu ích cho những người tìm kiếm trong lịch sử commit để
+tìm bản vá phù hợp. Văn bản nên đủ chi tiết để khi đọc lại sau nhiều tuần, nhiều
+tháng hoặc nhiều năm, người đọc vẫn nắm được lý do **vì sao** bản vá được tạo ra.
+
+Nếu bản vá sửa một lỗi biên dịch, không nhất thiết phải đưa vào _tất cả_ các lỗi biên
+dịch; chỉ cần đủ để người tìm kiếm có thể tìm thấy bản vá. Giống như ``summary
+phrase``, điều quan trọng là vừa ngắn gọn vừa mô tả đầy đủ.
+
+.. _vi_VN_backtraces:
+
+Backtrace trong thông điệp commit
+"""""""""""""""""""""""""""""""""
+
+Backtrace giúp ghi lại chuỗi lời gọi dẫn đến một vấn đề. Tuy nhiên, không phải
+backtrace nào cũng hữu ích. Ví dụ, chuỗi lời gọi trong lúc khởi động sớm là duy nhất
+và hiển nhiên. Sao chép nguyên văn toàn bộ đầu ra dmesg lại thêm thông tin gây phân
+tâm như dấu thời gian, danh sách module, dump thanh ghi và stack.
+
+Vì vậy, backtrace hữu ích nhất nên chắt lọc thông tin liên quan từ bản dump, giúp
+tập trung vào vấn đề thực. Đây là một ví dụ backtrace đã được cắt gọn tốt::
+
+    unchecked MSR access error: WRMSR to 0xd51 (tried to write 0x0000000000000064)
+    at rIP: 0xffffffffae059994 (native_write_msr+0x4/0x20)
+    Call Trace:
+    mba_wrmsr
+    update_domains
+    rdtgroup_mkdir
+
+Phần bình luận (Commentary)
+^^^^^^^^^^^^^^^^^^^^^^^^^^^
+
+Dấu ``---`` có vai trò thiết yếu là đánh dấu cho các công cụ xử lý bản vá biết thông điệp
+changelog kết thúc ở đâu.
+
+Một cách dùng tốt của các bình luận bổ sung sau dấu ``---`` là đặt ``diffstat``, để cho
+biết tệp nào đã thay đổi và số dòng thêm, xóa cho mỗi tệp. ``diffstat`` đặc biệt hữu ích
+với bản vá lớn. Nếu bạn đưa ``diffstat`` sau dấu ``---``, hãy dùng các tùy chọn
+``diffstat`` là ``-p 1 -w 70`` để tên tệp được liệt kê từ đầu cây mã nguồn nhân và không
+chiếm quá nhiều chiều ngang (vừa 80 cột, có thể thụt lề một chút). (``git`` tự tạo
+diffstat phù hợp theo mặc định.)
+
+Các bình luận khác chỉ liên quan đến thời điểm hiện tại hoặc người duy trì, không phù
+hợp cho changelog vĩnh viễn, cũng nên đặt ở đây. Một ví dụ điển hình là nhật ký thay
+đổi của bản vá (patch changelog), mô tả những gì thay đổi giữa phiên bản v1 và v2 của
+bản vá.
+
+Hãy đặt thông tin này **sau** dòng ``---`` phân tách changelog với phần còn lại của bản
+vá. Thông tin phiên bản không thuộc changelog được commit vào cây git. Nó chỉ là thông
+tin bổ sung cho người xét duyệt. Nếu đặt phía trên các thẻ commit, bạn sẽ phải xóa
+thủ công; nếu đặt dưới dòng phân cách, nó sẽ tự động bị loại bỏ khi áp dụng bản vá.
+Nếu có, nên thêm liên kết tới các phiên bản trước của bản vá (ví dụ liên kết kho lưu
+trữ lore.kernel.org) để giúp người xét duyệt::
+
+    <commit message>
+    ...
+    Signed-off-by: Author <author@mail>
+    ---
+    V2 -> V3: Removed redundant helper function
+    V1 -> V2: Cleaned up coding style and addressed review comments
+    v2: https://lore.kernel.org/bar
+    v1: https://lore.kernel.org/foo
+
+    path/to/file | 5+++--
+    ...
+
+Xem thêm các tài liệu tham khảo bên dưới để biết chi tiết về định dạng bản vá đúng.
+
+.. _vi_VN_explicit_in_reply_to:
+
+Tiêu đề In-Reply-To tường minh
+------------------------------
 
 Khi gửi loạt bản vá hoặc phiên bản mới, có thể thêm tiêu đề In-Reply-To: tường minh
-(ví dụ khi dùng git send-email) để liên kết bản vá với thảo luận trước đó, chẳng hạn
-liên kết bản sửa lỗi với báo cáo lỗi. Tuy nhiên, với loạt nhiều bản vá nên tránh dùng
-In-Reply-To: để nối tới các phiên bản cũ của loạt đó, để tránh một rừng tham chiếu khó
-quản lý trong trình đọc thư. Nếu cần liên kết tới phiên bản cũ, hãy dùng dịch vụ chuyển
-hướng https://lore.kernel.org/ trong nội dung thư giới thiệu.
+(ví dụ khi dùng ``git send-email``) để liên kết bản vá với thảo luận trước đó, chẳng
+hạn liên kết bản sửa lỗi với thư báo cáo lỗi. Tuy nhiên, với loạt nhiều bản vá, nên
+tránh dùng In-Reply-To: để nối tới các phiên bản cũ của loạt đó, để tránh tạo ra một
+rừng tham chiếu khó quản lý trong các trình thư. Nếu cần liên kết tới phiên bản cũ,
+hãy dùng dịch vụ chuyển hướng https://lore.kernel.org/ trong nội dung thư giới thiệu.
+
+.. _vi_VN_base_tree:
 
 Cung cấp thông tin cây cơ sở
-============================
+----------------------------
+
+Khi các nhà phát triển khác nhận bản vá và bắt đầu quá trình xét duyệt, điều thiết yếu
+là họ biết commit/nhánh cơ sở mà công việc của bạn áp dụng lên, vì hiện có rất nhiều cây
+người duy trì. Hãy xem lại mục **T:** trong tệp MAINTAINERS đã giải thích ở trên.
+
+Điều này còn quan trọng hơn với các quy trình CI tự động, vốn cố gắng chạy một loạt kiểm
+thử để đánh giá chất lượng bản gửi trước khi người duy trì bắt đầu xét duyệt.
+
+Nếu bạn dùng ``git format-patch`` để tạo bản vá, bạn có thể tự động đưa thông tin cây cơ
+sở vào bản gửi bằng cờ ``--base``. Cách tiện nhất là dùng nhánh chủ đề::
+
+    $ git checkout -t -b my-topical-branch master
+    Branch 'my-topical-branch' set up to track local branch 'master'.
+    Switched to a new branch 'my-topical-branch'
+    [perform your edits and commits]
+    $ git format-patch --base=auto --cover-letter -o outgoing/ master
+    outgoing/0000-cover-letter.patch
+    outgoing/0001-First-Commit.patch
+    outgoing/...
 
-Khi gửi loạt bản vá, hãy cho biết chúng dựa trên cây cơ sở nào (ví dụ bằng
-``git format-patch --base``), để người xét duyệt và công cụ kiểm thử tự động áp
-dụng được chính xác.
+Khi mở ``outgoing/0000-cover-letter.patch`` để chỉnh sửa, bạn sẽ thấy dòng ``base-commit:``
+ở cuối cùng. Dòng này cung cấp đủ thông tin cho người xét duyệt và các công cụ CI để chạy
+``git am`` đúng cách mà không lo xung đột::
+
+    $ git checkout -b patch-review [base-commit-id]
+    Switched to a new branch 'patch-review'
+    $ git am patches.mbox
+    Applying: First Commit
+    Applying: ...
+
+Xem ``man git-format-patch`` để biết thêm về tùy chọn này.
+
+.. note::
+
+    Tính năng ``--base`` được giới thiệu trong git phiên bản 2.9.0.
+
+Nếu bạn không dùng git để định dạng bản vá, bạn vẫn có thể đưa cùng dòng trailer
+``base-commit`` để chỉ ra mã băm commit của cây mà công việc của bạn dựa trên. Hãy thêm nó
+vào thư giới thiệu hoặc vào bản vá đầu tiên của loạt, và đặt nó dưới dòng ``---`` hoặc ở
+cuối mọi nội dung khác, ngay trước chữ ký email của bạn.
+
+Hãy bảo đảm commit cơ sở nằm trong cây chính thức của người duy trì hoặc mainline, không
+nằm trong cây nội bộ chỉ bạn truy cập được; nếu không, thông tin đó vô giá trị.
 
 Công cụ
-=======
+-------
 
-Có nhiều công cụ giúp tạo, kiểm tra và gửi bản vá (``git``, ``checkpatch.pl``,
-``get_maintainer.pl``, ``b4``...). Một số người duy trì có thể có hướng dẫn riêng,
-xem ``Documentation/process/maintainer-handbooks.rst``.
+Nhiều khía cạnh kỹ thuật của quy trình này có thể được tự động hóa bằng b4, được tài
+liệu hóa tại <https://b4.docs.kernel.org/en/latest/>. Công cụ này giúp theo dõi phụ
+thuộc, chạy checkpatch, định dạng và gửi thư.
 
 Tài liệu tham khảo
-==================
+------------------
+
+* Andrew Morton, "The perfect patch" (tpp):
+  <https://www.ozlabs.org/~akpm/stuff/tpp.txt>
+
+* Jeff Garzik, "Linux kernel patch submission format":
+  <https://web.archive.org/web/20180829112450/http://linux.yyz.us/patch-format.html>
+
+* Greg Kroah-Hartman, "How to piss off a kernel subsystem maintainer":
+  <http://www.kroah.com/log/linux/maintainer.html>,
+  <http://www.kroah.com/log/linux/maintainer-02.html>,
+  <http://www.kroah.com/log/linux/maintainer-03.html>,
+  <http://www.kroah.com/log/linux/maintainer-04.html>,
+  <http://www.kroah.com/log/linux/maintainer-05.html>,
+  <http://www.kroah.com/log/linux/maintainer-06.html>
+
+* Tài liệu nhân ``Documentation/process/coding-style.rst``
+
+* Thư của Linus Torvalds về định dạng bản vá chuẩn:
+  <https://lore.kernel.org/r/Pine.LNX.4.58.0504071023190.28951@ppc970.osdl.org>
 
-Bản gốc dẫn tới các tài liệu bổ sung, ví dụ "The Perfect Patch" của Andrew
-Morton, "Linux kernel patch submission format" của Jeff Garzik và các hướng
-dẫn về cách ghi thông điệp commit. Xem bản tiếng Anh để biết danh sách đầy đủ.
+* Andi Kleen, "On submitting kernel patches" (một số chiến lược để đưa các thay đổi khó
+  hoặc gây tranh cãi vào nhân):
+  http://halobates.de/on-submitting-patches.pdf
-- 
2.56.0

