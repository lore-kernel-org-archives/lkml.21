Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196745;
	b=aiIZGmcCPipuYEEc/b1Rv/EpPYx2xzIdofn5Ll/YE6bzyQnS7gnchfz6iSy708lpwc5h
	 UrdDkwyMZJL+ODdQeSw9Av/JfMWex83pdNrEZX+zt4jvNR9sX7KdH9y88wdQWO3t2Za33
	 wo1raRsR1TZayYgrjLVaS1ByJEqYzIt3dnn1UeKu0uZeEZcOZ62PSfokzRzjKgKfip02D
	 RNMQfspdHHerppXUYsDq1JlBFJjXT668T4XDTWG9dka/JtqWQFNuKbLzxgQboTFvWh5IA
	 UR4NOR9tOLC6MsbmE056hiCw8k+9nvHrJroCE6mLR88cYKzc6LQVyW+WwxX/oc5bCzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=02KOPYzyABCI2qfSPF1UmZNnpEfKM1diwA3GF6SGd8E=;
	b=uYXfUTZfzMbAdkM4JWY0gSrWn5Ds4QEqsB+qATGO5d1gDFwDm9smkeTXLzerPrt0KCEK
	 asIyrqbOjm5beC+7KGkk6ONRvca1VTTq+IjUvMNH/4mXoRWbkYvmAiUFvs+SztnCaDW/V
	 xFvCyu0BtMrhSrWyveySCZNEY3iQsRfmPo+2uxLGFv77RYav9sJUUHSCFRRRAOSBdEdOn
	 oK1gpSvPjuh7ek1TthN++fP7kzH1gBEYl/jU0xcKAo2rt4RoI1alM5jDIgEZIz5oavHxZ
	 JwOOVapKiCV3wcKUTw51k/BS6j4vjLPTbZYFKqa7JqWF6U2hbO8ypP4VEOfCtNQbl5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zbI2uU6j;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013B6606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 013B6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zbI2uU6j
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8a05b210703so5974540b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196744; x=1796801544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=02KOPYzyABCI2qfSPF1UmZNnpEfKM1diwA3GF6SGd8E=;
        b=zbI2uU6jPONAYti/8oks713xSuSbz1b3gXK20aZvkSCY3PmjkzKdh+5MSiGWHtoilr
         SAIt0wyoZo3GjqR+bRLKUHPehMapDBGoQoA5YJaD8TPnmv8A5yKhcoT3lqMN3RQ8h23E
         0Em3SySCoa6/xrRjISymTNRRUDrORjQgBVoK3ADr67RYOCIAuSDaj1eS7QRNngoCNO2T
         +Ua1q4wQr27Qi/YH4yc/DqMwfhkWTI8RRxjb8ca0d7DouCPjj0qIAs5SW5/wzEJ01lf7
         iqwb3eWtJNAl9h5LZrjb/MO6OuqNSCpWKVPB2xmeIRi56y+S5yoHxfqSF0xAh15pmPwt
         9c+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196744; x=1796801544;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=02KOPYzyABCI2qfSPF1UmZNnpEfKM1diwA3GF6SGd8E=;
        b=MiSwELm0OYuaUlO8DPoDKGNAJiWF3ZrUrUUpo7tErjigFoDhj3pJpBFOZFo1hcWaUm
         eIWxC/JWGvQtQ600N/jOFm+3GxDtAVOhf0BdutZ3lAVKKfxLeijtv5iad3QR/xrAsblD
         R2fzba28swleUi+sMuxsxpxg33Iqnon4fjFubsVhIDj8W23tYlrnSWBUF8alHFe9YC3+
         Y80fn1ZSTHveW7j3k07Nj4AtCx3F4n/4WNgM5Hy1ufKyJju1VDiPhsFXS5u+q7LveGMs
         o7F+ldKOW8qO+gAZqdI3ZokoHlKrMvt36uy2257UYj8EuLXIAoIMaDYIrqDmWrpBgAVV
         C2Vw==
X-Forwarded-Encrypted: i=1; AL+hErGQvDCfPWFTpnJ72Q2wETdOjlzCCwvrekhHJfNStTPRUDgV1Clz9HjSkwaGtvXJsAcBLKs95TKRMKQ5Ud8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3ZJ4BxNUF6tSjl/WfGBzA1SVwSgxOgGXh099Lqrec9CY/+Y5h
	+pp73PjunZgGbT+W9iXot1iK+kFMKNySJK+SrfQBoHvAQumBfp7Nit4VgnGNXQ==
X-Gm-Gg: AZFdTZdeF1weRUPXY4E3i5Pr9A2Qqvk8K+SF5RybnB5Mx/c0d902JHlbthLncanpO0J
	i0nVeFVwdgpOSW+7UbBK17QPpzomOB4cFUMzJfPszFj1wm8UBSrS2kSv4vTuqttSGMRRyWwA34a
	XFArhqfiPBtDzOTy/TMXMUR1R7+Imoa632g8gGZzbHOzfGBsmFLsQrcWwb0SweWeIh0ZRGKnWWv
	E4Eg+vBq+24dgD+FkQWm5RJrP4LSHST+lU/mVqRl8IIVCKL3iAnWQCq9LRHjmtdOU9TStYpqGek
	6ovEu0twk7ivlxLYByPFmh5UGHK/NGzqZ9hOyYZWOglbwGz0foxMS95baMdCUvPgwpw2KBq3AwY
	ieLbbmY5KYaFRZ+uDHjHyuXeFM0LtceJZT5E3DYp9o9RyKaXmClEgCrb8VUYN83VEn7jxqZeSGs
	GVMnYSkF4setPTA7rpukQIwAPcVyAeZPNXtt7u6e/lSchUE1CBd+vDlPE7OJhAwfP0gUMsEdr/k
	5NCKzgqHYEm7FzNA1EZfcj2DFfaUzWDFQWGJ8tMK2hsGcbFaifypv1UPDDjJ61CykMc04bGPeru
	K0pvKpFrS5ZluwNOqlT3cOLfrBlZE6nIuUUR+SCQKOrMhZANNxU=
X-Received: by 2002:a05:6a00:1817:b0:8a0:5f63:5521 with SMTP id d2e1a72fcca58-8c8792bef60mr38090289b3a.8.1796196744156;
        Tue, 01 Dec 2026 23:32:24 -0800 (PST)
Received: from fedora.tailc1fb0a.ts.net ([172.219.65.15])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cc4eb26293sm17743951b3a.16.2026.12.01.23.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:32:23 -0800 (PST)
From: Artem Novak <artem122novak@gmail.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	Artem Novak <artem122novak@gmail.com>
Subject: [PATCH] m68k: add Zstandard-compressed vmlinux target
Date: Wed,  2 Dec 2026 01:32:19 -0600
Message-ID: <20261202073219.96697-1-artem122novak@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Add an optional vmlinux.zst target for building Zstandard-compressed
m68k kernel images.

Follow the existing vmlinux.gz and vmlinux.bz2 targets, including
stripping vmlinux when CONFIG_KGDB is disabled, and add the
generated artifact to CLEAN_FILES.

Signed-off-by: Artem Novak <artem122novak@gmail.com>
---
 arch/m68k/Makefile | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/arch/m68k/Makefile b/arch/m68k/Makefile
index 0abcf994ce55..27086950e7ae 100644
--- a/arch/m68k/Makefile
+++ b/arch/m68k/Makefile
@@ -124,7 +124,18 @@ else
 	$(KBZIP2) -1c vmlinux >vmlinux.bz2
 endif
 
-CLEAN_FILES += vmlinux.gz vmlinux.bz2
+vmlinux.zst: vmlinux
+
+ifndef CONFIG_KGDB
+	cp vmlinux vmlinux.tmp
+	$(STRIP) vmlinux.tmp
+	$(ZSTD) -19 -c vmlinux.tmp >vmlinux.zst
+	rm vmlinux.tmp
+else
+	$(ZSTD) -19 -c vmlinux >vmlinux.zst
+endif
+
+CLEAN_FILES += vmlinux.gz vmlinux.bz2 vmlinux.zst
 
 archheaders:
 	$(Q)$(MAKE) $(build)=arch/m68k/kernel/syscalls all
-- 
2.56.1

