Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982241;
	b=luwBCVrsqhd4lhv4mC1qYYQrxe2szua2LdtppZNDc3fHm819znALyeqDhoMq9ahNBWi6
	 9HGdr4TTFN9drX1g1hZYR00e//LDr6H0EYwo7fxLK2xtDpDJbOEzSuxFSFlaD9bzcQl/w
	 89eVnnpBTRESEZQSBMLdM90I510UYKEWyvRXM1zMldjQuS8BK0k8Au/d4L9gPYJ8B5jdF
	 iaIFUatptYXYRslWQ4+UpsEvi4GKK6VvzjLKcD514ph1TEBgrcsb4BibguQQroEpPV2g4
	 X0F97IbZFTdyTp8sHN9FCC0ycuMWK8jFX1lbgdb+tsrA2fkZjK5ZipaxQIfsozWHPww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DkQE9EHMNOXXKliOd/htPbWVuvf4qC0jQgydSgIcKbY=;
	b=OUtwrN8RCEsEAq9keHR66+nqGGYMRTKRk8kBy/upO/Kz/pDgVHw8PVXhw9qr4YyE5JOI
	 jy6M1OfQ8FdLm7how3qfmlqHGbmy6afDMzvLKrwAfqIakBrX10o6/riHjAhWh0yLtQPQA
	 6sH5EFBIVAAVpvg2nukQKlv9XR9kU5JDsYS4w960N06iR1pqwVO8RqwGXZaZObyU6Rk49
	 8x3A82c6cXBP6ahm/9wKRyuxUVGf4353fPYW9/CD132fGUygzP7axLnz89IUTPqryq/lh
	 AIYG7p2UUEnSwRFweF7aucvEUtThagHqHp9ihqcfgS0gIuCWcPT2puVBb3bSHRGtNhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhHmEQp8;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D151606A338
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D151606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhHmEQp8
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b877050391so309977a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:43:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982232; x=1797587032; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkQE9EHMNOXXKliOd/htPbWVuvf4qC0jQgydSgIcKbY=;
        b=LhHmEQp89sWCY/gEIbZ/dDeyplOE3KWLa1VBMaCVVZ8TG6CxU4tOWdZKbzVVEH9rbQ
         nGTJY/Qs9Byvx42lmmgdbs7deFx3g+7Jcg0GCqmZMk74UZM1x/lYPShbLQzfNokr/Zu8
         dI2jrRQYEBG9Y0t1mHEhp6DrLOKz2LmI/ZlhoVg/CCJ/kHc0XZdNqH48yZNBN4Nxqg4X
         TvxfaeCXj9KHIZRADHEgejyqtM38sbwPu+EFQ7XsyqWl2eGyOVD0nC9gytiTYjBTsDeF
         yACsi5SojswGKywf1hPn1EX+w6dekTwOQwHPPSXafGnh5RoPNq9/UuDmSqCHw89IuWQE
         E9jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982232; x=1797587032;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DkQE9EHMNOXXKliOd/htPbWVuvf4qC0jQgydSgIcKbY=;
        b=eohvuWFOkUysl/fpJ/KdwsQ0umMAYC4OmNeMLMzU7XRyiGYQ1Fs8vF6xXrtzn+Zn0y
         P9bBr3qfKLjrLfzHe8oW/CmgO1Ua7QBS29tnnrp7/fZ2HbNQwkhZPSL3NYQcmMSDMHUx
         Bx3eJjaVPGaPrjMp44kj5WM3AHwvcewf92tpMFadD6Wd19YL8PUAuKRQtHUVj4yn4MwR
         QygTFf7Nq8wGpTi5fZ6YBGwIPEUhRJrFpxGrGoYzQiCJ3+HwIqfYL0qqT9V8nwuWNLLh
         BciLM8OJeQNxGJujGKzc7sFdwrsWZ+2NFYXogjdUkbL+kLqJ6B4XxgBIbPWCUvAwDYpe
         i5Dg==
X-Forwarded-Encrypted: i=1; AL+hErHTDj96nqU3ZCXFYjPSTjBNmg78DV2/nd3Hva/3qfwXcIZfzdar0wy9P7mEdIt5kV1hyloY6sw6eFv552w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkNiqKFZM2dt7FBfFRKkMue+1jZKuhEfwdZqAt7q9KiBU5r3Vb
	QjZznnwRORx0VT3Zb3MdqyfkR5HUhY13JmrbJjpctAMl3cbIPfkte6ij
X-Gm-Gg: AZFdTZeOBDwIa+IXYuhcy/3mAPAFvgvBTyFkCeM2avP0hTXJxwAXDgfRtONLWy8i9sQ
	g2zwUqoH7Qssd4C412XslGruXiJeJPtFsne6p+x3mcnej4Z5w4vYs87eNuNJAo8YqFD5GO1L88m
	DxD095hvxHfN0WJkf6BNbFsvKvdwJrtqMrUI3j/AbGIKfqJvZseLqKznZgLeDAKG19dasIVACJn
	vv1EmPYJqLYYCV5Y6cHk2+13blCWbh7Kl1VQlQHtoVYY+MDe79ysR+X9ZQbnwNIVasUKG+FEbpJ
	NzQ6/229szp8KhuMyuvKijz1VSyD9+gT5nDR0RidaZ2eFf0h90UtwNHCkhycRZ9/+Ik5YItNyF2
	ObBrAnc2IRhOhHpt5v/4taDMgJ1IgdN8XAsoLE+pa3bp9ZfY/BH5y/SvY15zQW5P8hi4yoknIgU
	p1+lv6uoutJa3rv/Zbrpd9UrU0N7+dPN6JKjDoZVI752PktsJKmNnZwKNctFKds130PaiLLrTaW
	JZMIzHv8M9YxOTxUR+cjhVoFuAlRMr2aMZ8x1688FiX/fDv5CeK7wfOKO2oKBz+Jy82vmI4EoNi
	OMTWw3TML65BLEcAaH5mlfMVcIrUIOvlRX0z3lZQlE/2ShkxaaCyLenNaRBIuwqawn+ofW/8gGa
	oWBIYRBiL4R9mUVy2yekuqO2GzhwprTW25kI=
X-Received: by 2002:a17:90b:41:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b8c2f27092mr671336a91.14.1796982231477;
        Fri, 11 Dec 2026 01:43:51 -0800 (PST)
Received: from codespaces-0b46bb.ktkhmpmw22vebpok31ngjx2qsb.ix.internal.cloudapp.net ([23.97.62.117])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm2722140a91.6.2026.12.11.01.43.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:43:50 -0800 (PST)
From: =?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <bobitanoshi2014@gmail.com>
To: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <akirasumeragi699@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: [PATCH v2 05/10] docs/translations/vi_VN: add maintainer and MAINTAINERS entry
Date: Fri, 11 Dec 2026 09:43:11 +0000
Message-ID: <20261211094327.45605-5-bobitanoshi2014@gmail.com>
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

Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01CY6mfC1JEHRmRrfMEH1SAH
Signed-off-by: Lê Đình Quốc Hưng <bobitanoshihung20140502@proton.me>
---
 Documentation/translations/vi_VN/index.rst | 8 +++-----
 MAINTAINERS                                | 6 ++++++
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/Documentation/translations/vi_VN/index.rst b/Documentation/translations/vi_VN/index.rst
index 626061b968a..9d7b6801dea 100644
--- a/Documentation/translations/vi_VN/index.rst
+++ b/Documentation/translations/vi_VN/index.rst
@@ -10,7 +10,7 @@ Tài liệu nhân Linux bằng tiếng Việt
 
 	\kerneldocCJKoff
 
-:người duy trì: (chưa có; xem mục "Đóng góp" bên dưới)
+:người duy trì: bobbyshop-vui <akirasumeragi699@gmail.com>
 
 Đây là trang gốc của tài liệu nhân Linux bằng tiếng Việt. Bản dịch hiện còn ở
 giai đoạn đầu và chưa đầy đủ. Các mục chưa được dịch sẽ được bổ sung dần.
@@ -56,10 +56,8 @@ Anh, bạn có thể nhờ người duy trì bản dịch giúp đỡ.
 Đóng góp
 ========
 
-Bản dịch tiếng Việt đang tìm người duy trì. Nếu bạn muốn nhận vai trò này,
-hãy bổ sung tên và địa chỉ thư điện tử vào trường ``:người duy trì:`` ở đầu
-tệp này, đồng thời thêm một mục tương ứng vào tệp MAINTAINERS ở thư mục gốc
-của mã nguồn.
+Mọi đóng góp cho bản dịch tiếng Việt (bản dịch mới, cập nhật, sửa lỗi) xin gửi
+tới người duy trì ở trên, đồng gửi danh sách thư linux-doc@vger.kernel.org.
 
 Làm việc với cộng đồng phát triển
 =================================
diff --git a/MAINTAINERS b/MAINTAINERS
index adb803905de..c5af93e1c7f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29566,6 +29566,12 @@ W:	https://linuxtv.org
 T:	git git://linuxtv.org/media.git
 F:	drivers/media/test-drivers/vidtv/*
 
+VIETNAMESE TRANSLATION
+M:	bobbyshop-vui <akirasumeragi699@gmail.com>
+L:	linux-doc@vger.kernel.org
+S:	Maintained
+F:	Documentation/translations/vi_VN/
+
 VIMC VIRTUAL MEDIA CONTROLLER DRIVER
 M:	Shuah Khan <skhan@linuxfoundation.org>
 R:	Kieran Bingham <kieran.bingham@ideasonboard.com>
-- 
2.56.0

