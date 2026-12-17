Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483023;
	b=CJz3H1ja3gKgVEl/+toeM7SIkFgRNIK9NmjqLL0i1A3/A3mNCswhj+26QN/k0I5IAoPW
	 1M5CR+z8C7tmcnkVG++FRzOYHtnbBZyvb0LYiI3bbJJmqlundhNbgpgjfUZ0wiW1F8r2R
	 ENZEG2OogN1gruAay7WX6v+zz9/fTa86QTT2O5/R6B/dZsMec6pZJGBmWtVVzSo9yGIhT
	 9yXFHwnFrXW985dGDCxT7o2SOMUreuqWeqf88i84g1pont9aTDqJeU0mSPj1sFwOjobq5
	 /YfPR21BN+5UfOzmsuRdCSm1UrVpZOe5ROOm3MfOiVghmnDtppjs2GnYCrwd7Z4izbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=l3A29F/vWnMAUbJQ/zQVdAPX8fhbsZwzbF3iTlKl0bc=;
	b=jf2ruy8NcreDQj+8Gu+lclH/RNXpPuInSDCySB8aLkIeTnWvhsJ33ie4K2InLCvRHqHY
	 vEKeUpWu1lxXbIk7WarH46eI4sNSi2HrUIWd6POxU3hNYlCqmWcu8GGF33Ftdg5tSpaCi
	 IJndLfWL5Hv5ur4FWfKizbxz+6hfLv0QIwl3O6Dgipu8W1f+MvYJBMAUHsOoovKp4e3TB
	 yaNQAh0oV4NLnkKd+Tnxk8Y5Ae0gNwV+RYrubn5vaBR8ZmZtvBAJCyB7j5ncq20JhSANB
	 B/sTE+obEe42M+5Kyxbm/vAxrDdFY8UcH6q8LLkQQkpZ/HM8THbKjrLr428TRG0Y5CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=VooDOtX3;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B2C9606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B2C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=VooDOtX3
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38699cf08dfso443363eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797483022; x=1798087822; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=l3A29F/vWnMAUbJQ/zQVdAPX8fhbsZwzbF3iTlKl0bc=;
        b=VooDOtX3SslDoFw3WR5RTP0ItA/WVGI414fZNEgwYmC6zXuX5kUbaVdTR7llmmP8Ms
         aifWl1yqPrwPtyjjZ0BqKDkE/769nAuOZlh1kXZfEIssPqFeNfdRkxsggucULNErGnxA
         l7TvwWG7dcg17sORpUvLJIbWQpP/CF9lO7HSGF9QLw75skidtenBSDxdRYF9+nj2sMj8
         +lGgI9uS1KCQA0VXKhIk+enXh+E7hLgfradOYVCiLA9HM8M9xbtjLvdE5RF387XHjBrp
         uHuwyZkbSOLaL491ervvGQ9YEfvN7qsxDRgaqXAJCzxBldo+IP6KtnLKguDFxRdi9Xw9
         KfGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483022; x=1798087822;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=l3A29F/vWnMAUbJQ/zQVdAPX8fhbsZwzbF3iTlKl0bc=;
        b=t/bLiIQMkv2wXtRn4Im5PIK3yd5J5JLLgZ1fnWAxKe+eWuTS1dl5djeVc2eYJ2zp4z
         0rw2RxmML8BXpS3HpeOK7ngR3xbhstcJfkw4XnRbqjx1Ud5/HYEA9qOBvejzNguILNvi
         qI3keOuFtbKAT8ZYexkjlyXnvC6t0mRxYD0eYRMURPTsRS5neQuGhvSoWbMkOwfgn6lI
         g3RqFL1cDUKnE/lnI0KPrPfWoTX17USfOi4YVLCGrxxuXSB3pJvkGKpSV2VWCaIb/w6T
         hRN/gsMRK+n85ZpEPEnqzp0ZXafCmbuBI3RXoEk7i3n3DfPTRzkWh+eECayM6qcWIt9o
         B+bA==
X-Forwarded-Encrypted: i=1; AL+hErHDqV/HNSUafUDbXNWfrnq0cp6twRVbsYlcRq0FokSwmw0zWrqc//RfNI2doebOL6FjXyNRwW5dT5kHzrs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHHH36ZTJVk5GqKW6LBWqxvJh1ApUFYNUnR9K+idrNwbC+DpLv
	HbD1LNSjwK3KFczlBBJ/AtegArjJ0ws/zJuYf9Affv2Uir/UmJyF5ifYpFMSYFY0NO4=
X-Gm-Gg: AZFdTZdc+vfLK8o7f82KqY/l0Tq9Re9BKSOZcLCek+G3GqhGyvprBLEMobuSBILZTfM
	zJRL3rLEF7S64rDakEnHFtB8VJglIl+0m/Awyox0vQJBm7pwLVZdCAHVeUtx2VxSTvkpBYeU2SM
	wRqKLF4Clx/MKWWgZI06Ms5Gzb4dSOfC5ikxXGIWIUs9N069s/PR5subnnc2o46+XT5Ka1FK1kt
	aSpRAoaVgUs9k8BYxK9UeFghHcOqqd9yazhUHFJhbgw2jm0hYmB2wCIOFK5LmAVGG9r6GaUCjDU
	JdU/5P2zaEgCy+gBmPmloroggiHO2ApEYYTcQVAsUODkLNSyNBwDObbz49eK4bd95ZX1iNY6xeA
	z1pvJru7z9QMajOIQ3TyDEfCiqXfnFGcsQM1Gu2AsGhb91QGiXIJiBZAghYg+mbqXhCQqZylBN9
	cNpaQVDRGGcdKJ7gC01ilCZOhUz5+3Qaa65/uPgsufMOVyLJw1VX6iCw8EQwWRpgD1FgxI1cRQU
	BolkcD4ixVt6Z0KGbC9ZvunIxu7oD0hBg5qsFerjRB9K031MwP4mE9mBImZO2oykzkvsPbVOxZz
	6LOFKoZON4JW3GeqBQZUI0qh7a+uJNcjlKJblyYH79FztvpdIkXyHBJlkgDfDULn0yLXQCs=
X-Received: by 2002:a05:693c:23c9:b0:386:c6dd:261e with SMTP id 5a478bee46e88-38a725faf7bmr614558eec.19.1797483022146;
        Wed, 16 Dec 2026 20:50:22 -0800 (PST)
Received: from sw07.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm16450212eec.0.2026.12.16.20.50.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:50:21 -0800 (PST)
From: Yong-Xuan Wang <yongxuan.wang@sifive.com>
Date: Wed, 16 Dec 2026 20:50:18 -0800
Subject: [PATCH] riscv: remove --no-relax from LDFLAGS_vmlinux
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
Message-Id: <20261216-rm-no-relax-v1-1-3cae68797270@sifive.com>
X-B4-Tracking: v=1; b=H4sIAAlqI2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Mz3aJc3bx83aLUnMQK3SRTA6MUc8MUY5PkRCWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgBBNAf+bwAAAA==
X-Change-ID: 20261216-rm-no-relax-b502d71d34ca
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: greentime.hu@sifive.com, vincent.chen@sifive.com, zong.li@sifive.com, 
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Yong-Xuan Wang <yongxuan.wang@sifive.com>, 
 Craig Chen <craig.chen@sifive.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797483019; l=912;
 i=yongxuan.wang@sifive.com; s=20260424; h=from:subject:message-id;
 bh=1kuHDWr3QmsYUbDWh86lW8yGAnNkm2A5xgo5s6qMom8=;
 b=otlnvDcUZcd7rVPRNnFtmIUvgJCddc/dgOKuXOebQvYKEWHEmMZVkLXBtILFDtWE61t3zmB0f
 zTvE7Vip2yKDAOnbJBTWMdV326u1cC1DGiKbyHXxOpQu+jir1CrC+5Q
X-Developer-Key: i=yongxuan.wang@sifive.com; a=ed25519;
 pk=+8NCHB1ZJvZthQAmZspOAaqjo+/snaW8mFSiDx45HxY=

--no-relax was originally added to support MCOUNT-based ftrace,
which required disabling linker relaxation.

Since riscv ftrace now uses PATCHABLE_FUNCTION_ENTRY instead,
this flag is no longer needed and can be removed.

Signed-off-by: Yong-Xuan Wang <yongxuan.wang@sifive.com>
Signed-off-by: Craig Chen <craig.chen@sifive.com>
---
base-commit: 52318cf0fa6e095371c3a93715fb7634ce71ac46
---
 arch/riscv/Makefile | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/riscv/Makefile b/arch/riscv/Makefile
index 44f5a439741a..f69303e4b90c 100644
--- a/arch/riscv/Makefile
+++ b/arch/riscv/Makefile
@@ -12,7 +12,6 @@ ifeq ($(CONFIG_RELOCATABLE),y)
 	KBUILD_CFLAGS += -fPIE
 endif
 ifeq ($(CONFIG_DYNAMIC_FTRACE),y)
-	LDFLAGS_vmlinux += --no-relax
 	KBUILD_CPPFLAGS += -DCC_USING_PATCHABLE_FUNCTION_ENTRY
 ifeq ($(CONFIG_RISCV_ISA_C),y)
 	CC_FLAGS_FTRACE := -fpatchable-function-entry=8,4



