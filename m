Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648598;
	b=I1RCLnYLvm5MPFy44yDu7xJFa4BWW4C3Uf9pONviaUvirypNVnJ/nXuNLB6LLRw+rvzF
	 +EPMGj0b1c6WABNQHEoY3SNH841lL55j4/rQ2fuUjIiXv7xQCpp2dJFgpawWrEYiMC8nY
	 XizhE/eVoHpokwBUKhhv9JbCCK/Paq058pNu+DcJZNmX3MpJh1fdfdFTxXoTyw6P4m4uK
	 b992W4pVzicvf/+SFFsSJDJpO9LX/QIeu70aHxkErVITF54adkPPX6YMaklIeksyfwCpO
	 AZ3NVNGH0dj8rTrtKuKPCtLbQjJEw3BggT2xkMUkM/nkKcFhokvL/Ml/nokxJiw8jMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1KB2JjGsamT6rtNWr+he6fuIEmypeXgDyhSUzmAdN+k=;
	b=uNPD4Jr5lrWB9FjVE43C80l3gWauhbM9yrRRQ/cue5xIkiAAmL0cv/lMT6HHiU4NzJeY
	 lpV7QwDVg+rMCF5i3kZLYeAgqgRXh0hGi8c1uGeeB4WZpFcW/OSNkFT06pulz4qA1eieA
	 sKMufZoOgbwlT/LHC2z2JOB+FT9wp/OLJn/Ty2R+5Bcnyh2JVRMT8ctr7VWajldGJWhmf
	 d12RntQpjv5qNez7V8IGcwItpv46OiZgZHVq3t2/k9nGr+FXK6kUd3lKi7SD01vvS5JMU
	 MDNWF7iv3V22hLikv9F3AAoh6JeP1o01MScM0vGrgYINELseUBTZkZCQxgJLA2dW4PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6vBCTLI;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6195B606A332
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6195B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6vBCTLI
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921d1820958so59666356d6.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796648597; x=1797253397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1KB2JjGsamT6rtNWr+he6fuIEmypeXgDyhSUzmAdN+k=;
        b=K6vBCTLISJCt6huaZ8l0q1WyYxvnoFf35mrwksSMcBcAyBkNO+PkSdmHfnbDliJeOH
         DbbUQLj3YXfFvBKspZs6ZDa7TCsTEJgGaeQK+RfMbOLfDSflDWIDZEZrqW2u7DNW3Tso
         opMJA4MAqS9RUuoLJ0RrIYR8XtOxF/keyzDKB+zB4I01Jvq3lCA5xsnpHzw27qfJvkWE
         4+Dx8sOkc7LqEw26f9UQQkGQMmvIJbzLaTUheqsuiDY6D6zrMvsfoQuSDp0SixDncVaj
         fX2AAW/5qF5Eo3LRxEML+SjE7Fl3u6YVZGHOeCMQ5GvZlXoiTYvSujQnU/WLhZMAuS+R
         8b4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648597; x=1797253397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1KB2JjGsamT6rtNWr+he6fuIEmypeXgDyhSUzmAdN+k=;
        b=aK2vKMVu375kcUt+i5dFSeddZ1I8snrB5gkezqeecSp1KudJCmo+Z3ZwTDgvYJpk+y
         d62eN/iNQm5ITIqiYLoc2TSAsJby7UYjlklTJeyeeQ4zFD9PsBxmuU/wG0ly1xeOq1ar
         kUNV/HaSq0DEl1e89K3uihpzbw7Wj4p3lDJT4uK9dUdirXBtQHhh+exv/kSsT8xNh4/k
         HcVyr0rqAuNzKiiBSoiiV6pf4A8SA7IFsS83lcog0THzpYaA+VoXI0J4kxg7uChX4hc3
         nIFvW5HFJRsY4lXJJkgH+JafU2IDsyFoJXVbKLkpx34mLo7RGbE0DM7McarYWT22A8YY
         tDFw==
X-Forwarded-Encrypted: i=1; AL+hErEA3BEp7h5oYvZzcwiczlEM0Gg1/ig9ME+Zf9OaAqAO9rFO5F+rs+jTqmL3Q8g6OKboEHtQi3uEcVcP2LQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nLVUhDkVp96Th2RWAYZPSfPpdavUKvXqfe4G7pNfNGBF44ze2
	62OKD7t5l6XH9kfZPOoJZPct4vgTqHHVcoBkXLRbX25QlfpxkwL/AMtK
X-Gm-Gg: AZFdTZd6PL8lFdRo/c0DFQ+yO006Ew3lrRjEbmY83yFrTkfU6dIxyxs7jR9lE6Hupa0
	6+Aisdi2vGCimuvZon2of3noopox0HAgfG91wgDYidyPpU4PsLuONFCRfG9uxIh3tW5zQy0P5Bm
	5JCQNpol9PGOdkPQtMR3CSCdgLYg2XWSwoqTlUP+NQwOy4N6PGJOpg+yK93JfiYAadAyLzxlAht
	Tt2no+iRGQ3ktqKldx/NY2I5oOCgpUwPYt3U9sl+9LkwU3Hzee0WY/iBMGBw7TiDV7wk4L9ndp/
	tQB5AkFbbi7AGZ+WYI6ORxN6L4dc1jXjPuvYUN0xMfsWaRXz2iOEVaCCo3XybdBG6BGhyM2Q8+q
	Buqi68fd1GZV4poCnAlU614wP9tXszuNC4/8EMh0NRZerHlrl4/0NSxSfdhfWcHOz5jaYzRT75r
	toMYw32UkrmP9RmFDQoMAiglg6aKTTVq3PiweVHpk2NIX9u6QGz08RiPaJDzAri6fGFOEIIJ9Kg
	rY2EJEUwIVuAIjQaUi73/ZCW6G0DlNTLUeIXV1iBMH4xjy2VRIP77C7ocvNvwEB1OHg8DE/63Z9
	4r7mUbEgrwEbTr35r5rUfhO/
X-Received: by 2002:a05:620a:4405:b0:949:959f:e213 with SMTP id af79cd13be357-94a82e0f6a4mr1331883485a.37.1796648597144;
        Mon, 07 Dec 2026 05:03:17 -0800 (PST)
Received: from Gentoo ([145.63.172.185])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4eba7asm926861685a.28.2026.12.07.05.03.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:03:16 -0800 (PST)
From: Bhaskar Chowdhury <unixbhaskar@gmail.com>
To: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org
Cc: Bhaskar Chowdhury <unixbhaskar@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] Added FS_STACK help section
Date: Mon,  7 Dec 2026 18:26:31 +0530
Message-ID: <5e78b1430cb79b08489ae56364f73a2105a16c4e.1796648184.git.unixbhaskar@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796648184.git.unixbhaskar@gmail.com>
References: <cover.1796648184.git.unixbhaskar@gmail.com>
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

Rudimentary verbiage of the purpose of this variable.

Signed-off-by: Bhaskar Chowdhury <unixbhaskar@gmail.com>
---
 fs/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/Kconfig b/fs/Kconfig
index a6a51462303c..7a29ad91dd27 100644
--- a/fs/Kconfig
+++ b/fs/Kconfig
@@ -26,6 +26,8 @@ config FS_IOMAP
 # Stackable filesystems
 config FS_STACK
 	bool
+	help
+	  A stackable filesystem is a file system that does not store data itself.

 config BUFFER_HEAD
 	bool
--
2.56.1

