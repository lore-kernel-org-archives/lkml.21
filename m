Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797775643;
	b=txKtRR3oFrbyVf3bFWzz7jcbEDUQFSGty0iBm9jgrCxCIyMCq6LCBEAvCFE6PN0laTBg
	 NcsMM/ftqt+PpHnxZK+NKCGXI8dbABhBo0I+mAe0pAyxhJYLNz/PBiy39CUQPBU7LTB+z
	 umFNqbesI+o/zj8i1un1FWusdtncNyO0wD9eFmAJ10cQvSUweF7nZrxXhxKlL7HzpKUYg
	 FUjfRviECzAwT3/Hqo1k0SR0x/v1ZrYHkjR++ZuoPLrmknX/IR8ueSIqC9U3rfj1iLCcy
	 6PvSqkOorYQSiZQY2gCMdxlMU2IqJ3E4cPgppdGYGjFHp+ZnwuYhy4OTwS+sfX0t+WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775643;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jfJChiGzdNDhlUI3rQBboTwmj6TlsnSKXvhDGSA6HzI=;
	b=Y/WoKClhM2pzIe1+J89FZwVYUZ0KpsR+by1B11KGZ/N5/ZszqL1X0IcW7cAIoj3KNvLZ
	 gxpeorwCKRD0YPk95j8jdDoPWFZX0lDWHQzB6z0eCoP3r/6BxC2dzkWpF5LG+MeEf85A3
	 GSfboefk4aJGYiFa3jTqkKfYi5xrDqG6D35aGFXfpwq6Q6yyiBK0XZu0BmC5kgeGHeg/l
	 T96bGJtVHm+RytQJON3qxNaM0WTiQ4m6htAoIfUxH0QLQYpsiENWQKfmdkoOrgFJ165em
	 qVDt04V5sjII9f94DOR3+9VOWVUPUg+kst1rFg+z6EkesJKnQgfJN/ZZU1iXjlhidNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVBIrS28;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22365606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVBIrS28
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797775642;
	b=bnFqc+E15OmUEx+z+u8oKf7cnVBpIl83dU6Yi85gfj9bmT8zbvouGX1711azcjTvM2Mf
	 Z4vH4o90u6wGAsYEw4cLVIEPWhRoE4uieL0kG5Iyx8XXTy/8D8VK+D6vmMY7ZVRW8H+ia
	 lx0bYfsosbYVuhIiZqhMbU6eqPNykMcte0lDvBpsrtYAIpQbKWF1DRLALStlosW/U1JAj
	 92lyah43xZdtX5lYSL+Mffqo/KYyHmVhbDKg+Y3NGEnu1Apm2xAWYXUEZJpn7PFDMcjWo
	 o5j8PdKcQvYH+9Zp8rFQlvabzp2NKaPYY8vcAaY8AXlgRDZsg26YEveT7RjjcCdBUUA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797775642;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jfJChiGzdNDhlUI3rQBboTwmj6TlsnSKXvhDGSA6HzI=;
	b=O9XPzgDPXyW+/ZQz0v76N3D0dVwZwTyAp1S2SUmuqLRm58AKVITWGEt9/Dr8zEuQ9on6
	 WaOo8AnEnSoQCgLZ2tdEbQBtRvGro0iTy01vwdSK4SxhuYqa46TCYsAa6j+rH/0TbRrvt
	 j5DirT4ZF4zlCglIziJjz4DmSyBmd7SyY4Ag96atY8eYTS+n90VrYctrvsg58VPThxeMx
	 w3ZLH4IhREnwIYOZYIiVcrOu0V8GpjWBApDx2dsiof9LtlmKdqjPu6XESMjtee6DDJ+8G
	 McENtonRs+0zeQCjkSo6Zi3E1LISqmYW3Um0ym9q6U+4JgWQwBoYZZwH1QQQjci1fqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 58C8B1F000D9;
	Sun, 20 Dec 2026 14:07:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797775642;
	bh=jfJChiGzdNDhlUI3rQBboTwmj6TlsnSKXvhDGSA6HzI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=eVBIrS28wEw+idK0I2EuLqxE2NXUFi/a/u5HjNp3MR5c3CvHggUacXt4VWALKN/Wy
	 /mKMb04+fKjc/+DPBf6vr5nNJyj3ULCXU1eqhJ9JexiDUInjfLa+U31oEYD4JpYqm1
	 /FMofBxBDShqBaaHb1F5F/GL1uXlugUg2c0IUeerIrglaex+ieUWfS5PNHB7AwwgmL
	 mecbKvcyw4JCSj74SAI3Jekf1lzZfa7po4PrfZJMACglB/qjqJcKP7yWxzErCZKoV6
	 DfcbPTSv1ai5N+3+iDv5o2Rr2kM4EgUDDutkgit6o9goFR9VeVZpPikK+5oVpPVI3E
	 9IiqJR7KoQSqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C64C055CE6;
	Sun, 20 Dec 2026 14:07:21 +0000 (UTC)
From: Jeronimo Garcia via B4 Relay <devnull+garciaj.uk.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 14:07:22 +0000
Subject: [PATCH] isa: Fix kernel-doc parameter name in max_num_isa_dev()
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
Message-Id: <20261220-isa-kdoc-param-v1-1-42b96267353d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMAyA4VchPduk7KDiqxAO3ValEIGsYEzI3
 t2Bx+/w/zuYJBWDR7VDko+azlNBfakg9Dy9BDUWgyN3rZ0jVGMc4xxw4cRv9ESN3H28MQUo0ZL
 kqd9z2HZ/2+YHCetxgZx/t8e5WXIAAAA=
X-Change-ID: 20261220-isa-kdoc-param-b009e8bd7a0c
To: William Breathitt Gray <wbg@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, Jeronimo Garcia <garciaj.uk@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797775641; l=1182;
 i=garciaj.uk@gmail.com; s=20261220; h=from:subject:message-id;
 bh=058uA/+jzPM8JqYULcfpKiymNvcGDyK+X+Z1OHnxE1c=;
 b=T+m41e1o+sWXHzvo/slVGxA+DU6RRLBQe467L4bf/2fRKdzgcqPvvLZxeZRV2LyWrXzi87jhA
 erCtkUQzbHPBLG/T86EUoIGLU3pGe+gbxPWZjdsUd9eQNTF0InOanPV
X-Developer-Key: i=garciaj.uk@gmail.com; a=ed25519;
 pk=BS3LSKjxjNIWqCpNdAb7AJ5YUhoJ9gmzZqnjKAr31rU=
X-Endpoint-Received: by B4 Relay for garciaj.uk@gmail.com/20261220 with
 auth_id=1938
X-Original-From: Jeronimo Garcia <garciaj.uk@gmail.com>
Reply-To: garciaj.uk@gmail.com
Content-Transfer-Encoding: 7bit

From: Jeronimo Garcia <garciaj.uk@gmail.com>

The kernel-doc for max_num_isa_dev() names its parameter
@__ida_dev_ext, but the macro argument is __isa_dev_ext. That makes
scripts/kernel-doc -Wall complain about a missing description and an
excess one. Just fix the name in the comment.

Fixes: d9a9c6172d1c ("isa: Implement the max_num_isa_dev macro")
Signed-off-by: Jeronimo Garcia <garciaj.uk@gmail.com>
---
 include/linux/isa.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/isa.h b/include/linux/isa.h
index 4fbbf5e36e08..47770815353f 100644
--- a/include/linux/isa.h
+++ b/include/linux/isa.h
@@ -93,7 +93,7 @@ module_isa_driver_exit(__isa_driver)
 
 /**
  * max_num_isa_dev() - Maximum possible number registered of an ISA device
- * @__ida_dev_ext: ISA device address extent
+ * @__isa_dev_ext: ISA device address extent
  *
  * The highest base address possible for an ISA device is 0x3FF; this results in
  * 1024 possible base addresses. Dividing the number of possible base addresses

---
base-commit: 1e61db4fe7c354e8414e0ea90424301678ab0d41
change-id: 20261220-isa-kdoc-param-b009e8bd7a0c

Best regards,
--  
Jeronimo Garcia <garciaj.uk@gmail.com>


