Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982229;
	b=CcqptC9BeTZTdjNlROAa/FxqoRaMChXZko9i17MY7iKeS5mRUu60qSXHnJ+XvGWrfrg8
	 llGaTOFyVvV9G6InWRD4QzHDmhArFeR/1E6RcmSVrlNPVaHa91zB5ZiWHBCoQHIj/+GXj
	 rs/2KGlfdjgu4pTrDPhIinL/rXK0C9quNY07JpaKwswfLAF8BVi78fOar6ghtgRe8kT1d
	 6BhvdRiVSCEGZYPaadudmsYwhotXHaPaC8JJq/8QfGjM7Uk/WrcP/pREaCYz1H4H9YTkI
	 ru8jddlpxmKn8OAawvrvOceRntfz1O27x7m2ReN0Ab6jxsVAp07lRN90vjWdyDeJ14Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UK+BT8n3o+1M2Z02wtviOWa1L5TwZGSHGqvg9bgvXXg=;
	b=fjWW0x79jgZNxLXkM0vTD0+Hldqm+mHeNGTUq4N6q+uRAw9xgqgb4K+CNuo+M2mfH1eT
	 tmRxH/EFqIN2UcJEe9YU1rGANUwviRKJPGTwfJb/EP7QgM4GAL09jtFQYvtOOrWCvz/3e
	 qq7Aw80TrNKNAy4YXpW4bJQdPYKuh1l8X5r8rv4Q4RWTHrkbBMk1T8TBUHIbUtkPozp7M
	 2fzM+vc5MdMm7BY7cvXG7i0BzSzW5fc6E7xD3YeGgaQF5B42iXl8fTna9Of6ihKg9q5PI
	 W08QWWiOtsa5hDWEvulz4o5HoXQ0DY1bp4Rgm9Wh0la2UfvhCYIuTWgrtUPXKX+eoTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U8HQoRTL;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27DDE606A6A5
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27DDE606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U8HQoRTL
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so539275a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982228; x=1797587028; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UK+BT8n3o+1M2Z02wtviOWa1L5TwZGSHGqvg9bgvXXg=;
        b=U8HQoRTLi9vrgZKt1S8qjs8qjgQDGZdRCRcmT8doaB3MZParr6cdyf1q3ekIaxzIXx
         Z5WdxvOF+yJGjRPJHntLaAkg9PLcHxkgEn4unKhBEA3amtmovXSrcnogj9J+xPsMFW2A
         FOlCXjWTGeFGrx+yTrsZBXWJgh+FaSt5mfb2HVFE7MWIalpqkucK//4opGoXIfB5r529
         D6CMF6Fqc45memzo6kloPeT1VW/Sy3XY38rdagrWYj+1igyPvCDrUECwReadrTKy9Orr
         AtSxdmDw9qddtEZL3ng7p+2btHhgfL69LhhPDMe1Z7ttvpOD5JTX10et+4pZ8lducWjV
         jvFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982228; x=1797587028;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UK+BT8n3o+1M2Z02wtviOWa1L5TwZGSHGqvg9bgvXXg=;
        b=NaQGV+UHo4BC27U2ZeAxmwEF0XSm7EY7Etn+y9AaMcl/2TvekqyNyNkvma7KSSkjm9
         q4e2BFa3lZ3ihgJcTkwPn7xcyCy4orpsn2jS2WYDO6QX+0mVZWIbd3gpe5IenKFe8PX0
         cJKehHudRbkrnIWkDVRqkBybsisFap9I1zAYd6ACen2VaVQ/0EAiFVJdBaVoBRyvMrNk
         jNGkYZb4Hu+TmT+cAVZXgEoMdETRQJQZi71V1Zk7zuH7A9XZNvVYzsVx+tIMX7pDQe08
         567MfBi1KcBU1UGXntbDdp2tQiEausBslQHc/EOEOsltslDEK0CSSaX9z+t9EqPT6Gov
         Wa/A==
X-Forwarded-Encrypted: i=1; AL+hErFTpB9x/coxJBLM2TISNqwZVnmLQObs+tZClWccnY3RkdUjRUoXrcQE091OwXs7+5gmblyC7h8lC2C6UdU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0yX3TOkmk7tCBcIJ4+261vUN6jB0HT4huxnthmfAviyewnGYf
	1hgliYp3yQabwAJiF1EJ931iHswOj91755lkQNUTC3hb2TqY1BM+WQ8q
X-Gm-Gg: AZFdTZdT5iwwEDAtT0GcerCq2UDXu1v5tQ12INzwEK8gP4Dbtl1k29ssn/7VaWRHa7g
	A90Hg37MAAbFrYhzTdiX3JGzlXFxUWxtKpK986w3YTSmTAoj7+zAnJFX5fjIcLNZA+T0FiMKnUN
	vFW430BB3qDJISOPfPihhqyaYRt2ZPTEJTE2HaZ1I4xTttAxXt9MvqzDZmH7jy4ivWc9a1gzKzA
	orP4B/h0XQVDSY2hvl+9TV2+JokQn9v3AH1Eaph54tmEP6JyD3aCBzPZXshamtQ5LqZWgnxPJ7o
	Ab7w9+jXSXxzfjdSPMIxlaZxu5D77ZB5EMg2fXO2YHWCVaR1o0NNEKMpZT5FetnmsXjkbYSTzD7
	BI8h/uH7jpds960i6iLGjpyL7xNAkYDjN3kW0r7WG59JoC3ebzpz7a1JiEEnfQ1tChhEjhqlAsJ
	w92mQSTmVqlFW4+o4IydfSouRIKJZl9vrUpk7Ki3pAfYx3DcIRHt21iR1xVZPwzrNLYOdOIVEsm
	yZ/HfYY1vKHW6iDhIc4oHsPPLPkTz0oOiE9uLqBb7KgSFcJ9UqsaYtGOAj0P9wS2335PqN+o9FP
	N7JefkyijDSDSpGhaWN6Ow/OQoSsNWIJr80pPlBB1F9Jiz3sTLu81Jn5pd7FsLJ34rLvq9BDCjg
	74HqiWlpNJKKEHW1Py+9lht2P1yz2pn9dypM=
X-Received: by 2002:a17:90b:2d04:b0:3b4:127a:2bb9 with SMTP id 98e67ed59e1d1-3b8ba6c4e1emr1784156a91.13.1796982228447;
        Fri, 11 Dec 2026 01:43:48 -0800 (PST)
Received: from codespaces-0b46bb.ktkhmpmw22vebpok31ngjx2qsb.ix.internal.cloudapp.net ([23.97.62.117])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm2722140a91.6.2026.12.11.01.43.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:43:48 -0800 (PST)
From: =?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <bobitanoshi2014@gmail.com>
To: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <akirasumeragi699@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: [PATCH v2 04/10] docs/translations/vi_VN: fix submit-checklist title markup
Date: Fri, 11 Dec 2026 09:43:10 +0000
Message-ID: <20261211094327.45605-4-bobitanoshi2014@gmail.com>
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

Restore the section title that was overwritten by the previous
commit and make the over/underline match its length.

Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01CY6mfC1JEHRmRrfMEH1SAH
Signed-off-by: Lê Đình Quốc Hưng <bobitanoshihung20140502@proton.me>
---
 Documentation/translations/vi_VN/process/submit-checklist.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/translations/vi_VN/process/submit-checklist.rst b/Documentation/translations/vi_VN/process/submit-checklist.rst
index 9a309be795a..83208056ba5 100644
--- a/Documentation/translations/vi_VN/process/submit-checklist.rst
+++ b/Documentation/translations/vi_VN/process/submit-checklist.rst
@@ -1,10 +1,10 @@
 .. SPDX-License-Identifier: GPL-2.0
 
 .. _vi_VN_submitchecklist:
+
 ========================================================
-=====================================================
+Danh sách kiểm tra khi gửi bản vá (patch) cho nhân Linux
 ========================================================
-=====================================================
 
 Dưới đây là một số việc cơ bản mà nhà phát triển nên làm nếu muốn bản vá nhân
 của mình được chấp nhận nhanh hơn.
-- 
2.56.0

