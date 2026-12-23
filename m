Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024865;
	b=GYutSx+o9jLLgTPbjiJT3TVWLw7lvOQBn9DzS3vsp+OjrATCUwpiSTIO9OUFU4bE8MAl
	 oU/LycqUrUqT30/l3afH41hNPOjIunsR4OYa8eFr+XfXXrYQTmAoTBaII+Anhinf4NHoG
	 w+ymC7lH5riNgY4rKJyz8coT/syYioFgf+eA34kJB3P/39P428EEOVQbJIxg4PClrFhNt
	 cbYjOXwQrugxYQpi+6XrOjNvH8eGIKSdY8Whyu4ruqKXsXsX3F+41qbxMS9zRZSgah1sa
	 MI7mIdj/eeO4aJBnpz47xQnDhuTijDvB3/Yi7OVVKmn4Vc2/F/HNPOtfAVFgd9+U5Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xt9KBkQw/hFvQwNQzB9HwBzS4oaQwIVLiCaMc6olx/Q=;
	b=i4tEpBz3Tf8+8SJjfog1UmTLEcITO9U4eohACY20xr4RwoEX1QiF47pui4XWhpqtR7sb
	 Oewtc+xcH9GlR4lBomS+vD4sD8eQH1VHLV5SJ9MvOGUWH3LR2HLK4VBO2LpFT3UoAUD8K
	 qXjedgx9M7tWAmSh+k2jH2I0j49f0Bjr3qMUNZrQfJ1oXFuHIk5td/UoiRtV0ASeBPtN9
	 aAUC0c9fRPW8tU/kgLc5aS6k6QoluDxm/GfVojZz101+ayctsRH0YFrjxT/1ONGqN6XuO
	 xxh3JyYrMIUC8MTDt9Ld+di31q/fn3gTgiOlssB1ewW2W6t0xmc1e/zwCYlGrVkyNxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yjK2Txf3;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1778606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1778606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yjK2Txf3
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so1198305f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:21:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798024863; x=1798629663; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xt9KBkQw/hFvQwNQzB9HwBzS4oaQwIVLiCaMc6olx/Q=;
        b=yjK2Txf35dsc541G5OIii7pzynEewCpt97RWPT4m0jaAA03n63BZB/ze4e+6ftVr/i
         JPSj330BFPQw8m+VieeO3a0Q+e0Lr9hWEYiFtOpKS0fpYBvdWGT4TSq1nqng3d9Lq3UA
         cpX+Baj5wTQSEKJSBaaYmsSVA4rEJYVX3WnnlPd5Qm2xV8kYD2t3skJSON6EAG0k+ucj
         WV4/fEyKPnU5QfOz214dUflzr+wLDxsrtQeA/JEmjQ46HJIKs2qIDETMQADmrOlq2u8u
         Q81g8VM25lwxevKBjM3R9IRtgGKQ+Z2QUxPjU/oaB1LApAbOXUlib0QprxG42Rk53CMJ
         g2QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024863; x=1798629663;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xt9KBkQw/hFvQwNQzB9HwBzS4oaQwIVLiCaMc6olx/Q=;
        b=k5Pmkaz1eLtFY7qtqiDXGgjE27fan33Q2k10m1iMPA+N0WbXM75ibehIknhmhm+Ohi
         0+sHqrxEUmsEekJ9//r/TelcpD8kJW54OABjbFBeYkzXw+Fhomgv3N0Z49YBJPhEqSjt
         1vgyXM5EC5C9zA1LJoZRH3NAq/WiP3Pe71ddKlsVXxsmYH22oNCVZwFWhXuTZQmB4Yxz
         Mk83ygPnil7yW5ye3LVRSu8BbkNWmOO80T1j6TroRI92c9auabRgUbneN+emIq/3nezp
         ADw28FbZ9fz6pETI/Y604sH3Gcf9LdxKgu8xsY886mCuU2U9pxjoQX+mb7vzQ7g6T85i
         bFWA==
X-Forwarded-Encrypted: i=1; AL+hErGF9e/K61ENGRZIiHV2z/a7Y0Y8hwDqrGrh8rngd6ZNt2rWL01YelC72BPgdq9VYgSGhXBHbDR5whAnXzU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFx1B71iryq6lFPjhca3ord75ULC1wo6eGoV3MIJu/yc09E6j6f
	Ui1oU+DwzV0MojUGI5n6iXIfk/TCBUF1MMbpVvV0Qzk9oTMuZmIjcoxO
X-Gm-Gg: AZFdTZeZPSXZ4w5H8/skEp176PdWMq0JH64KId/FdsC96ZNXXKbE/gyVS1ywG7IyF0I
	5aQ//QI/vdz1yeb/E6dpooMOBNaOEw0+6Hw4ILzIMimDXtzHYOFtx5gkZovl9vYoNx90I+pPvHp
	PQDYUYWduxiBb1awfWKtfMv8uLFD6r25uL9uOCYPrfsgQHQY13MtiUI8aOKL6RLqnGzKZeONcpQ
	rsr6kDB3VnxXnYPEswNcHgV2CQgVmYjsTYCn8WHUfTcnbVprRCLwVq/73M2ivsJDckPNwnp6Ezr
	LnaXsmuzQjkizA5alP/QuNeUeQID/4Bx45c6w4f6jdAL72Aqhmu3gCxJ3bIrqjqnxqATq0zngw5
	hsGwjHYPnHrdJK1JSBKKqquERV3acXjG2MzQuamXeCqaA76FawYCypqKRl34+CP//OOtCDKUVxk
	IcyT6LTDzZvHmIXCy+1d/Kx+ltQc33LBd7dQMi24HtBbQX0X44vR2O0cPBZe8wLAKDACdotsefL
	7DCZcGKJSNWqMojilmK3uJFe+eXeYBCyB0Kkondl4L8wKyXG90OyoXDO44+H1IRqXf7mX6qsI/1
	k3YztW4sB9dlfYFU8kFlZBoXSaBZV9lbPIqjopKg5QQYgxIMmg==
X-Received: by 2002:a05:6000:288f:b0:4f1:3e1b:1d67 with SMTP id ffacd0b85a97d-4f13e1b1ed5mr5181361f8f.21.1798024862984;
        Wed, 23 Dec 2026 03:21:02 -0800 (PST)
Received: from localhost ([2a01:599:10c:ecfb:f84:9f08:f260:ccfa])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4f134464036sm8873044f8f.10.2026.12.23.03.21.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 03:21:02 -0800 (PST)
From: Jared Frazier <cscidev001@gmail.com>
To: jic23@kernel.org
Cc: Jared Frazier <cscidev001@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-iio@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] docs: iio: Link to the hwmon documentation
Date: Wed, 23 Dec 2026 12:20:12 +0100
Message-ID: <20261223112013.46640-1-cscidev001@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Link both mentions of hwmon in the IIO introduction to the hardware
monitoring documentation. Rewrap the paragraph to keep the source lines
within 80 columns.

I proposed the links and chose the final line breaks. I used an LLM to
interpret the kernel's submission guidelines, suggest the Sphinx link
syntax, and draft the commit message.

Assisted-by: LLM
Signed-off-by: Jared Frazier <cscidev001@gmail.com>
---
 Documentation/driver-api/iio/intro.rst | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/Documentation/driver-api/iio/intro.rst b/Documentation/driver-api/iio/intro.rst
index 3653fbd57069..6787c3706e4e 100644
--- a/Documentation/driver-api/iio/intro.rst
+++ b/Documentation/driver-api/iio/intro.rst
@@ -7,10 +7,11 @@ Introduction
 The main purpose of the Industrial I/O subsystem (IIO) is to provide support
 for devices that in some sense perform either
 analog-to-digital conversion (ADC) or digital-to-analog conversion (DAC)
-or both. The aim is to fill the gap between the somewhat similar hwmon and
-:doc:`input <../input>` subsystems. Hwmon is directed at low sample rate
-sensors used to monitor and control the system itself, like fan speed control
-or temperature measurement. :doc:`Input <../input>` is, as its name suggests,
+or both. The aim is to fill the gap between the somewhat similar
+:doc:`hwmon <../../hwmon/index>` and :doc:`input <../input>` subsystems.
+:doc:`Hwmon <../../hwmon/index>` is directed at low sample rate sensors used to
+monitor and control the system itself, like fan speed control or temperature
+measurement. :doc:`Input <../input>` is, as its name suggests,
 focused on human interaction input devices (keyboard, mouse, touchscreen).
 In some cases there is considerable overlap between these and IIO.
 
-- 
2.53.0

