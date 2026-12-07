Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657060;
	b=YdEInomUlEM7tSqUJRyc4uxYhh6bF77ctjUYU7pBx4X9U0iyEDVIlkJMHSbIVxg2DY4a
	 8F/YTNbW2ZFNlLOh1UTG/hgpWVadXyeeD61ePu3j80N/gBeq/QX6mvDYAj7KfGq3/Zvdi
	 KzXWW0MuclwDYUKaqS3VPzZrpd+eQb9PPy895zanE+2Ys5BuMDfn0l3QYBGjvmk/uZFHI
	 qZU+iRi/R6VvNx//tnbRpDAEPLMHhpf7eBn0VJ6jicBsyYCUJfeoR7wcFgKhnDfuRLpLO
	 +afNeZa5GyNsy4b4DMt0ZkIjD/QSwothAc8H8XzmKoR2dgQ4Ud/cPhzB0HCCNsjH76A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=GhUSREPT/WotYapagTBQdaDHXnsfTf39DahKK2nILxU=;
	b=omo91clffc7WdrYPIRAc0mjC8/nfA7fSqshVecy+QOqtWprsUmMGJa8w3dD+GAft0b8G
	 jDeyn0ySo0qS8pJIj5fEDH/GKjqrVKuXDvYaBRyn5xBv7EVKAD4n2yCrd26mlsp/wR+aj
	 R4y3xHfjdXXuxo6wa8ErrIaK8nNn/jOeBfbCxTVmaPh8L1cNmKdThitNIyKylwzEIceF/
	 2D3cyXPXNOCqsUtgATVD66A3Cx+wSQB9t2lhCcd6goNuLe0nH3ZX2cyW8bhB+IBKerZKv
	 oZMs8oXxpgd3fWBvc/V8ZEq19cDpS3Zf3wJPgI0wOBGf1lJe9nX3IaErMkckpFyHYFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXjBmedn;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C7D606A6AF
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C7D606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXjBmedn
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-49412eb1474so1932746f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:24:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657057; x=1797261857; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GhUSREPT/WotYapagTBQdaDHXnsfTf39DahKK2nILxU=;
        b=TXjBmednjbZFn8FYLK5E8cO8TZoag8ryKy5d37az3tVaw2DNq4nKiC5QeQGVXS6z5v
         +9f5YeAGpHEYmHy1+Sc+GGlP8bXC/vNbU/OdUBQgS2XDC2GArEpj4t0yzxUYg1spV8lj
         xLqKdFTHUfYaSteMvi5Z/JFOwjBcdU31ULpFwTTV3+3mkznTeXeesxCHetjCY+L3qiNn
         j673WynhHhaA1CNmjVjlYfk7EW1qds3Llh8JPCQJlGpO7PwETuRQqDFDSYM5veLScRfM
         N9pnufUHiqUxwKncwIXhiu5JAC7uakQCMHc9dYKem5O8D+b0NFydiJ2KGuJpTF9HGR2k
         PDWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657057; x=1797261857;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GhUSREPT/WotYapagTBQdaDHXnsfTf39DahKK2nILxU=;
        b=TbL+/tQtDsy/gHmr+eY4bxB60vSDLn65+07qnfeIMiqbMAIHwvtCmnBPEGmiJEeNnR
         2U/TGrokgZTGxD+4KiQ8Civ3/Be3+4Nkx8ygzKDBrGsR9++sqJWmgTEyAtHftYp1WDVP
         3dwQsSN72c8GKp9N1pZDiVJL97RskcLuH9v/h3ZV1sNkcSJ7xu+5ulyfRi4fxHlGH13H
         G5sda5wBTPAHvuBBBhsdh1k+vOfaA+38lpZLgk2DSPCMtJ/O41i6ovW/1AOPEFfjFqXM
         qn0OMbowyK14Xg0LHbqAEnpCaIKY9uJud1VnG8q8Cee0Lsnlc0EqaF3iFk+KEm4kXz8e
         ODLQ==
X-Forwarded-Encrypted: i=1; AL+hErFfxQqi8YsrSnoc3BxFKx10zYL6kqXVa44Q7A7lRofhE9H5xfJwYIUh061zlrU4C6aulv7HVyqcuPwBPwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGacOWtpgHYv2zDQHAjCy77smfY+3sWT/eHOxDk7inoxk++lm4A
	YkMxCXwvFf8OCUGJu00kBm3Zv+yoiuqrsnlaPEJXFO47vl4BiBfXBmyb
X-Gm-Gg: AZFdTZdwgEtR/rRJH+Z0TXhqrLZ7aIlZMrTFvVTtm6QrAazKWQRyFqdNmtVve4yWJnF
	OWpRtRrRO3e3sQz0iie+ghdclDxLP805Q5xOPZB9tGB2bM/+z/HbsZ3eDuzNEPunDvW/UVvmhaA
	gZD7VLS0oVqoWEo7kuJfJ6v80YVqWahQrY3bGoA8w4u5cGQnCgV3A6g/VjTE7hKXlyuIpoFjrtK
	U4ELtaX8dWJ1InWNWFxQnFb2Qniu8h1JaovXxvBeU/m34HlJt296D1tW2wGHqS1Ny8ZayxAVHBh
	uSDNE8ByIftVzCMWYKrO4V3A4H7iGzmbhovBQiHoq/QD/kRfjLehRtJA9igYiZF0HeMKHzuHhzy
	MtJNIaI/nJ2JbTz8Odyt4oZWS/UuozaB1sDQflLukHIvUd/nU06Mpnt4PHV5J7L1zvGfGsLAHKK
	Dqu54dD8SmNCYp29aWhxaRe7zGPfLO/XrzLgCfeIOS8riEtCvJn2M0/+CFyn/XJLR8ZnS9eLG2z
	K8M7ROarAxtqXA5t3zJHTa4st2LKtC1p+0W7t2oVXSgcOn5LGx8VcgzVJq9onKoBw7zSFhPjWmC
	fqfj45nbTFOr4KV0Axtq5X5WcP6Bs/5NR/NtK3Gu64Skyn8y9LHD2/1aJQA=
X-Received: by 2002:a05:6000:184f:b0:48d:f470:6b3e with SMTP id ffacd0b85a97d-4d1e8dbd2efmr20836234f8f.13.1796657056438;
        Mon, 07 Dec 2026 07:24:16 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d2e8886eb1sm19329205f8f.1.2026.12.07.07.24.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:24:15 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Mon, 07 Dec 2026 16:24:06 +0100
Subject: [PATCH] mtd: spinand: don't refer to the STATUS_READY bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-spinand-drop-status_ready-v1-1-e607ec3a3e0c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MwQqDMAyA4VeRnA2kPTjxVWRIaLOZSy2JE4f47
 is7fof/v8DFVBym7gKTQ1230hD6DtLK5S2ouRkixSFEeqBXLVwyZtsq+s77xxcTzl9MJDSwjJR
 igNZXk5ee//f8vO8ffQicSWsAAAA=
X-Change-ID: 20261207-spinand-drop-status_ready-c0e06ae80c21
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

The spinand_wait() function checks whether the STATUS_BUSY bit is set in
the status register, however an internal comment and the kerneldoc of the
function refers to the STATUS_READY bit, which is not defined anywhere.

Update both the doc and the comment to reference to the STATUS_BUSY bit.

No functional changes.

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
 drivers/mtd/nand/spi/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
index df199457fc41b..8f656805bceb8 100644
--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -672,7 +672,7 @@ static int spinand_erase_op(struct spinand_device *spinand,
  * @s: the pointer to variable to store the value of REG_STATUS
  *
  * This function polls a status register (REG_STATUS) and returns when
- * the STATUS_READY bit is 0 or when the timeout has expired.
+ * the STATUS_BUSY bit is 0 or when the timeout has expired.
  *
  * Return: 0 on success, a negative error code otherwise.
  */
@@ -696,7 +696,7 @@ int spinand_wait(struct spinand_device *spinand, unsigned long initial_delay_us,
 		goto out;
 
 	/*
-	 * Extra read, just in case the STATUS_READY bit has changed
+	 * Extra read, just in case the STATUS_BUSY bit has changed
 	 * since our last check
 	 */
 	ret = spinand_read_status(spinand, &status);

---
base-commit: dab547f4666f6649360053a95104b8c4480f46a8
change-id: 20261207-spinand-drop-status_ready-c0e06ae80c21

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>

