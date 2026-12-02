Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199187;
	b=RGEfjLmDMR2Oyi/WzqRzHG8+LVFn43bYAPiL6sodBfAS0E3ZwfvFyNcDykamUdZ+ZdQ5
	 Oga2rozOBisZNYhg4YWfSnTaJYu4nXzUy+2m0I8n9DT6gyUjtYUYdHD/z/WGhPGxzLUXO
	 D8kpdaG6Y64GyyOH8/1ejIW6zsbqhZfBbPQEVW4YDESNRyb1V288H6ZDH1S2Q9UaAOzXt
	 E68NcQDYXW+OuEpTdtwAlxmt9LRUURurfnaJ/wcfb7n1bZI+xyg0fkiy1LLsi8CB1EOKR
	 x9j6ahV3zycTU+z9lDZ8jNNYfxiktIbHrL07xrlLakJjXcVvB/MKk5NrvkgUFW0WoBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x2x5IDv++3Y83cK6jRY79K2de7S4aD3xKEVLyPlFjeA=;
	b=HDXLNtYWyUCVyKxqgR9MPFeaWWumGfryuMppxtUX+9ZOugwgnqjiCdn1/rZmdZIphBaH
	 oYwkth3WJsqZ6GrwhL7SjrNXSCpYPKNpNiZunBa0IQfhI41vkQG+iC8BaMj7nuQRmlyQG
	 Ip0ajZNlvyvwpwYiIixiIcd3pfLmKjCyGnUn0q9WT5ieM2RzJbqCMkD9uJra0qBZGUfk7
	 UTLMYFSXDIWjMztdxBs9gJ9JyEoAYVHSYuU1Fn2lHVYsckYNMbZhgMMhwJndmHH0hi6+g
	 OLzpS7AQjQa4eoQvg4VkT6JU0VWJpa0x3y57sT5MQd11PwfduIZK24y6yTAlTtXIuMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O/mEFsHS";
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0F1606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C0F1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O/mEFsHS
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b0ae87069dso5273558a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796199187; x=1796803987; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x2x5IDv++3Y83cK6jRY79K2de7S4aD3xKEVLyPlFjeA=;
        b=O/mEFsHSqgRYeh2/6++QK4qZ4bbKloY1a5rL0rAWOHS253SWgQeOhugne9pc6S9ObO
         M7nZNL+d/X63uoYiVcIGSD18lBaRfYSLO2J8YHVnI0a4KVhZ8mma6wAiUyzQtS9U7H7u
         hWwBtXRNJZdeGA3INsKPRuhsEvxxM0oS7z3uiZBH+KxP/0nqfESlb/ZzEkcXLYBFNQHn
         IELroqYmrmqv6KGUDzrfriMu2v/IGH09atQVphF5bWBBKRyPVITv9309yXPwSslpCxYE
         bJpbCY/ebN8Z3thEi/TUoPVgLkQsDka+T//jjHz47r4TKwnmKgplHv1QoWdA5UZ+kUOP
         3h3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199187; x=1796803987;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x2x5IDv++3Y83cK6jRY79K2de7S4aD3xKEVLyPlFjeA=;
        b=rqZO0jMDNpwlllR1LiRS1lZ7iFJ+IjBdR66vTTRaxiRwglFvPN+cwDkYFEDMV4BUCn
         XC12SnBEyjzSeCXeTmKbU4Q8kWIYqMqSo6yO04iI3lN2y1/CNoX0+z0bGIYXLIFQM1IN
         weu1DGHaYVJnaLlbJMnDkJoE0JCmCaig0SOgHMQ+86r0I1Wu6ZzESZjzKOj8g9PAZ3Ue
         ++wIn1bP1NdUMj88Z5se9uwoqHJk7ZhZHkqgpNQqNCDgIzVhwBHVPLDf2U/Mc8NPrXxu
         6zF+DlaIoVLYtcN0ojHgYG/z2qWb3bXeMPN9f0DRB8yeFF6vrBwaCyfMKu7i/3qatPme
         JnbA==
X-Forwarded-Encrypted: i=1; AL+hErFzg3H7LTuARGZrmlX4TqE1Zrs6Iy/Kwv0z9LvBQsa5h5oR+tQTbo8qyrczSXlT+1xXLl4vkXZc0+0tgaQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vAY/forWY1/+sLMJCxK4jTRqAVPOQec9fxt4QCeIJ4mmmS+ha
	6jw/bngMSnv35N6LNgIXpgyfVtHS6B6Di+xk6x6RordP1VTsameMSUr0
X-Gm-Gg: AZFdTZc796liZX8Np2EWmNj44qDkHZW1g09cq2X0CEDXMo4NvG9EJOIlkflN6B1AxG8
	EbJf4PDGCATIJpqe2+hVGJOrCNSfPhrCHM3F9bmmMs99KF0IztX/sMip971HYMOVx7TNpiw7k5K
	zr9yZ6PHpeZvhReUBXCGRZ7qkvrEpInfe26YkONXsCD1nBot3guFTOt8m7hhN1AD94PNF4Q7dKo
	Jy99yVi2KNpaw3mAQtUAXSeAu7dczIRlNe9/utl3NKWsKg4gHrDE+u3+UEO4Kado8hNV+jdOZSs
	9O+cwprG05VrisFv1grkBO7cVcDudWK7dsdiBCaex46iH0E0kgKjWp3syPwIWdXd1vsglOxYr2T
	GDludNAYhYGDaysOHGoddWFxCEUvHVgaVrNprY01anl0svDY0v5R1dLdRMfPMkLPJHnvWm4XB9z
	RnfrzSNPy9pIZ1NI2DOGTZpOxplQk6aqn1ooKQ+MZF7J861KH96fCChMQPocZf7tdWyoGFnl9vA
	z2JUeewoO2kL644gKHZlYpoYNuDAoafrQlOK9cTjJXbL6gR1/HYNEX17mu/zZkmqdmgsIGcKALb
	Md1TfExtD3ZQg3jBgm1WhCY+CRvTbzbESgx3RaA1wgUxHQIa5FOva26U0vfwkXqZITwbHM/8wHC
	aQnZ3vjB4a6Sqj+rV/ymUVpSb/AZXZnUkT1DgxyQub3zloXa6Krbu2KzgDOy36SAmzt+HYqsiPI
	u4ODizam4Rsmt0BSfpf7Gr4HmtBeDl0KEEFRuL
X-Received: by 2002:a17:90b:388c:b0:3b4:1877:8d35 with SMTP id 98e67ed59e1d1-3b41c975320mr41068214a91.52.1796199186594;
        Wed, 02 Dec 2026 00:13:06 -0800 (PST)
Received: from localhost.localdomain (c-67-170-60-64.hsd1.wa.comcast.net. [67.170.60.64])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm65002888a91.16.2026.12.02.00.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:13:06 -0800 (PST)
From: Gabriel Changamire <gaberashawn@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Dan Carpenter <error27@gmail.com>,
	Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	Teddy Wang <teddy.wang@siliconmotion.com>,
	linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gabriel Changamire <gaberashawn@gmail.com>
Subject: [PATCH v2] staging: sm750fb: clean up sm750_hw_imageblit() kernel-doc comment
Date: Wed,  2 Dec 2026 08:12:48 +0000
Message-ID: <20261202081249.9303-1-gaberashawn@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The @start_bit description contains a stray ">-----" artifact -- a
literal copy of an editor tab marker -- that leaves the continuation
line "0 to 7" garbled. The @fg_color and @bg_color descriptions are
also missing their closing parentheses.

Replace the artifact with a plain indented continuation line and close
the parentheses. Comment change only; no functional change.

Signed-off-by: Gabriel Changamire <gaberashawn@gmail.com>
Acked-by: Dan Carpenter <error27@gmail.com>
---
Changes in v2:
- Resend as a standalone patch; patch 2/2 of v1 (removal of unused
  ddk750_reg.h definitions) was dropped after review.
- Collect Acked-by from Dan Carpenter.
- Rebase onto current staging-testing.

v1: https://lore.kernel.org/all/20260913040140.4517-1-gaberashawn@gmail.com/

 drivers/staging/sm750fb/sm750_accel.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/sm750fb/sm750_accel.h b/drivers/staging/sm750fb/sm750_accel.h
index 6db54c6526dc..a0fda56d955e 100644
--- a/drivers/staging/sm750fb/sm750_accel.h
+++ b/drivers/staging/sm750fb/sm750_accel.h
@@ -223,7 +223,7 @@ int sm750_hw_copyarea(struct lynx_accel *accel,
  * @accel: Acceleration device data
  * @src_buf: pointer to start of source buffer in system memory
  * @start_bit: Mono data can start at any bit in a byte, this value should be
- *>-----      0 to 7
+ *             0 to 7
  * @dest_base: Address of destination: offset in frame buffer
  * @dest_pitch: Pitch value of destination surface in BYTE
  * @byte_per_pixel: Color depth of destination surface
@@ -231,8 +231,8 @@ int sm750_hw_copyarea(struct lynx_accel *accel,
  * @dy: Starting y coordinate of destination surface
  * @width: width of rectangle in pixel value
  * @height: height of rectangle in pixel value
- * @fg_color: Foreground color (corresponding to a 1 in the monochrome data
- * @bg_color: Background color (corresponding to a 0 in the monochrome data
+ * @fg_color: Foreground color (corresponding to a 1 in the monochrome data)
+ * @bg_color: Background color (corresponding to a 0 in the monochrome data)
  * @rop2: ROP value
  */
 int sm750_hw_imageblit(struct lynx_accel *accel, const char *src_buf,
-- 
2.47.3

