Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982846;
	b=NridNREMZ7vSQ3Hf+HrTNmqAeAx9S04me3DCcq8x7WnJr2mrBg5qxcyHLZ+I8iQopA9B
	 tU4hqzFRlvETfNNCRgKT9HOqRqfe2H+t1KhfszSikHqztR3GKBQWT8qas6y3OLvZMlq2p
	 y6uTRN7RF/buzX3JehWA7gRoJb74+LQoHMHaO7pPdXNo4UKhTWT9GgcHGMWOI21axYlWM
	 6gd+uQybtlGr4PEj5T5ixJQ/w8lJNU11OQ3RftBJI+9+WwDEZ/h18CazIguWWTKwVgPT8
	 IjnjVISBK2zQtdRtf2Fad/iq8aSnALLQ0kSxtJ7gZ9f+FZJ76R70CRbw7VtL9CxSjGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hQxHeHlFyxoOGoZeANO3TfrV/6aYGcQumUffuS3gj+g=;
	b=T9IbdPqnZRPsT4a02/PmAsNcwpiMFeIsdx86akn/dYEHcKc5JY1J9u5iRnMkoADfFapP
	 53RXr3f7TYWbg9TaAu9CvpeVhlheVcHvkfSMkB4487aEhKI6Hv5/F59ymae+cmzzKZa6c
	 k7npJnVp7MxvlAhliaeDXgaAZm4yw4gvbtvK4kQpNliHA8lhA5V2aTIaz9kfTdVYxw7Au
	 i7qCR6qPBhS7fShpE4Lhd/6Vef5uaKow5etiQUv3oqbo8MTV/7RfXsbArn1G+rKjWa9hU
	 SyU1EJmk59YIw32OrJtUudc/MdLw0+ndaZPAqWtmZos2cr9dYpRvNlpmTKmbQhR8KrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lnPjf4UC;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A72606A680
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A72606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lnPjf4UC
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso3012365ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982845; x=1797587645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hQxHeHlFyxoOGoZeANO3TfrV/6aYGcQumUffuS3gj+g=;
        b=lnPjf4UCBitLU9Dx3Mc2CBUQSShCyRfjSSsAnPK8PCMk499PpM9ijhqAAW6ZJsh9ma
         8UutNcpDCaB01QBEUOy5w9iOT6fPhYWHnoK8fse20VXpCdhUJutPguV2YUGkIIF+d1TQ
         2636HLLowPGNlX1Ah6r4RcuJVYQSQoegM9Kkd7KnWedmli6j4k0kIegC0ofNr5VZZooB
         9lK+O48YOPpfugN3NgM00QTxutREiy3XasgHz3/lwkwImP/bAk54mNtnyFzwR0WpxIVG
         ywBFC++x4dc9bEtCDEcAQ4S2rwYWdpIqAoLHUf8Jp2ftdphlK9Cno+BVo5RIJkh03Iol
         a9aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982845; x=1797587645;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hQxHeHlFyxoOGoZeANO3TfrV/6aYGcQumUffuS3gj+g=;
        b=ayxcZoQob8f/AB3LQdLj1lOv3miYX6A1jvaL9m5W0lTgeL5h6Ho/XvnrDAD6WVqjoN
         ZR9VAmXyE1P9sXQ8YAgDkpR0NMtUlHi/ZNq2vnwVAmgV2h/SxajrXXIvZxf0PcM4aOMq
         wyXdwkn6SncEZ/Rrp6rQVSRY6pE5RKaj/SgkjZmKg0KKUesKUlKSi876ILPKRm2ridsX
         qoJDjFyMllxgrEbOyj88F3OkcWduTNMljdcD01/I+uyKkK0uPjFeXP3dlgD13h1jmcvP
         JQEeELug+WpGXd/1whEMdBz00BoGM/eYjlIjW3IXEDII++OtyvRvVNAj3GpKRmqGr4Pp
         o4cw==
X-Forwarded-Encrypted: i=1; AL+hErFafKJY3Iyf5XFTE8EYRxQJ32TbeINymiemvGwD6hRg9QsMmZmP7k74435Bwd7i1jIIZ6tROpbRSjAlswc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWpHtdQAOgSknw8r0WcJtvOwILU3bKCAwaqqnOo98pfabDRzfi
	szxQtKkDvXvQNNPKXhvf8D22ljB7O3WKstC1KsYaqWjT4SpeGmMKdOEb
X-Gm-Gg: AZFdTZcJhqlnz1wu1tU+pVuXngZx8jTOTfJ0G9uUoYPs7ZACO5wnKudTiBoFdWqAvQ7
	7LlVQWqsXUD7W0iGih9zJd4lEx9RutINy+VVnsMMsuP9oj0LcRN71zr+0rdr2j7Q/KHgcWJUco+
	Jg8ge9o6gqvF7RGCIWELrepRtY1WGalwjh7Qag/mAKdOQJTTMh3nUvoDGdywloViPSBSpZjwXs8
	U+t529ens15WIE8DVW+wwEKXAWJGCo4TltLZpMyY6dbNNbSl8Vt4zQWIhkoLZ79GeCGDJp7gNQx
	i10neulcxkTFUKc9dOge8zO2Qda+WlApm0et/j29WXvfhXJotyPm7IFvVFdpM4+qyLOQd4JLVnR
	ZhQBhEW6IiAqTV5cDcGd6dZAD+o13y0VZpfyaNVJJvuyJOdhNM75qk0HziljIS3BClAwUJ/xjco
	Qo6j6oprX8P7ygHYrzJB//BaV80vxhrflHqYoqOXN9j2IAxvsGbuAH92vG7uqkFhQKdGxq50aUl
	6WeTqfOVXA7vtqG57ABieG1jg2sEpT4EDjRtCcOr3c7q4GtG+DVALBx9ug7emzbAcCil0g9fF/7
	ROq6B35qcpmsqxoI40tus6+7CB6EnR88/YQ0QShg0+jXAfIpjadsXadyLy7eIbFkeElfcRxyAdC
	CwObEUAU6x2ZiJ3tBRFMZ0kLdoIYu1c71HH8=
X-Received: by 2002:a17:903:1c3:b0:2e9:528c:b9ea with SMTP id d9443c01a7336-2f486b755b7mr7116935ad.11.1796982844570;
        Fri, 11 Dec 2026 01:54:04 -0800 (PST)
Received: from codespaces-0b46bb.ktkhmpmw22vebpok31ngjx2qsb.ix.internal.cloudapp.net ([23.97.62.117])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm13549745ad.31.2026.12.11.01.54.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:54:04 -0800 (PST)
From: =?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <bobitanoshi2014@gmail.com>
To: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <akirasumeragi699@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: [PATCH v2 04/10] docs/translations/vi_VN: fix submit-checklist title markup
Date: Fri, 11 Dec 2026 09:53:27 +0000
Message-ID: <20261211095342.53762-4-bobitanoshi2014@gmail.com>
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

Restore the section title that was overwritten by the previous
commit and make the over/underline match its length.

Signed-off-by: Lê Đình Quốc Hưng <bobitanoshihung20140502@proton.me>
---
 Documentation/translations/vi_VN/process/submit-checklist.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/translations/vi_VN/process/submit-checklist.rst b/Documentation/translations/vi_VN/process/submit-checklist.rst
index 9a309be795a6..83208056ba58 100644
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

