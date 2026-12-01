Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165139;
	b=QvGqKyVGFrodL0gYyZ9XW+BFCuNbNUo534tPwpIqhN50tbTnkCvy7w0FsNgJ8zlA/zMx
	 c5vQ43TR5ccAiIEod0VUrz17llPg8eQu61KtFusc3aHiFPS9Ns6o/lCAx+X69wQbOPRRe
	 QH38By2OeI2xqqrCUCTYZ2/RLpGZdDAIP7UwFBGs1nJx8UQMTTUA+sZiM8msDPBpGFJ9E
	 JzNbet+RT0TdOqAuyUmHpwAQHRSZRBudD6oMgZpJqnX0TxYuvdErYy4uO2biP74YFfMe0
	 uvXOxUhPCzqyWy+EJdZZWtH4WBP0+JRGeVV92gWaYaiFo0SfIcrW9TwwyiqKoBhTyFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A19lfRG/SCZ9U0AELlgPs0I5XpI/wM2LxZrOksW4slY=;
	b=vww6+c79BiXpG39KTDWNypYZ+IUiqhw4nJZa3nM4GsvFrfNMxMjhcUViPFxYVCJzDOvu
	 mTECKKd0QuvT+xEvlFaN5nzhh2fgWPSsCob92z2BOXuczu5yEx9u1RLJOJdHN0aUZchOC
	 E6EcwNPeS3W0wONCAibgZZn2J8O3WbP364I8bbghJrEu5FhyMrIa+9DByxIaCD0jbBvSo
	 mv2mGRLml4uItRM95BOhdgcSgTgYOMZinepHnCHm2bfIukPI2LxsYeo3U7k1i8k6w7rxf
	 DoHWR9ugg4GLFCauh1MbiRwe3j05d9Iz5Xgb4DnBgVls819JE5CCT7LVGFSzaIZoGkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zkCL+kZF;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8538A606A336
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8538A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zkCL+kZF
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a357b1c649so7001576f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796165138; x=1796769938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A19lfRG/SCZ9U0AELlgPs0I5XpI/wM2LxZrOksW4slY=;
        b=zkCL+kZFi/P64Oah3GdCs5UABN3UvXKnuhqDZGZ3+78MhSoT/7OFUA1YmDN86panv2
         +E9X3xtZ3M+peL2YWa/Lp7mmgbz0ENSnNnIsU4EUgifthTTxmo+AlVXQUciqLQ3x7TCs
         bjHWQtMERSgEowYArI/50DYFtJJhvepyGlIkYXPMlHAZv8r8ua11VvvD3YXzo55wF6sW
         NSE/PsOjm7on3wLPakmE9wOu5xhYxElKUTrVmaszi4r9aQI3Tnx4Hof3sVekqTa/08lf
         8DLuVBVT3qI5yy/pq4cNNDSkt8rm6h4DND/E0s8+5mUEe7Eq98mHUCzx7jwrIX6H3HIC
         Axtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165138; x=1796769938;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A19lfRG/SCZ9U0AELlgPs0I5XpI/wM2LxZrOksW4slY=;
        b=SgTweOHlTfjozbLSwxFGsbqgdXviUB9moD03YjvjJi9WF3fdjTph9nzwdx2CdkjzXz
         aIxUedgBeatta6D5Yfs5jbCCRw7KSlksnN0/q+/9D6iUfFslQWgHJBDsO4ZMuWmDP5f5
         63Hk5NTq0iqM5AYdj/f5FtwnWubg+1zqFNFdfEJWCm/79YO2v/PQcZ2GM/ZuOG9V/Mqq
         FzuuqFA24Fz7uvLOi4oSSGJwERwmiwgsmkS/izBMecDXmeEphMnbjVklZEPipt13b9lP
         wkv38lxUJT8pebzwG8KvpbGzD3aRx/zFjwEAdhkj41oMU3dTs0kU9taluHPnipdqbfap
         DXuw==
X-Forwarded-Encrypted: i=1; AL+hErH2aqAnpE+QlcTMcAziDSU+eF3NvtFtzxJFSSqRkmqvO7UWx/NbEUj1Wc8aDqyuG21sTQcOLvqa7DGLpjw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EwI0m9S/qfCOHjv3jCAPVdpKXYI6LhXdRJYn8TJcHOF1VJjQz
	QlsNcv4QRqaG+eWykDp/YFfgPRhm+sah0JbT6UBwLpFe8jgnMpYCwJV9
X-Gm-Gg: AZFdTZejH2YAtvT4TBwKB5spgymOObQ7Id8HTrpqAqSVjrWC7R24+chPcpfkl0PxApj
	I47ZZVShGKS3VUFf3ASr8x+dW8fj6MX9gq0ghsa4ZL41z+chrQ2T3T825OSbNzPsqTYKCs8nsDa
	15QQWX1SVaf4mtKKCxSG10UVCRoXNPdBy8Y+wfa90NPkQjHcmUBLV1kTyh1kkI0O6feETs9aMRr
	r2RjGDmD+rPfoqfZa1PADD8WjLSaQnuqtwBHsteQrK57G8AHslv/rQ2bRGKAKbHhfpN88nu6TF/
	Faw118VCxQXIOep6x4wbtG2XjSe9wZs2vx3Bg1UMFGN+CuzYhDDCronpPFxodrCngB4VGxyBjel
	iZUFRv5gRJ5lgEL69JlSjeDzDo0Euw4FhbbEoSBSFaR3Hlcry7Zqf7jdFBOLgYTjkjYr/I1jj8t
	5G0RXprn5d9nySxkFvx3nXB8LRf/zrG6AYjQpnA/sJnInlVczzWxTNczs5hEVWFhgnguo2k0phB
	bfPh8aeJsy/twipOd7t5QD6JJKO+YG8t7NtgzIuMw6xnaNyAkBO0ckcdyhISjutdgroqLuORUl7
	iLmmngHeSKJWWMGv5lyyDZCDhPHelGFwWmFRQQ8Fqx39PKlMv7sruUF7iWwv7M0p6u9+3tGfYwU
	5S6wNCaGTTXWkSjBJMg==
X-Received: by 2002:adf:e010:0:20b0:4a8:647c:f965 with SMTP id ffacd0b85a97d-4abb348dae1mr55750105f8f.41.1796165137738;
        Tue, 01 Dec 2026 14:45:37 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf62f7sm72876406f8f.13.2026.12.01.14.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:45:37 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: maddy@linux.ibm.com
Cc: mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [RESEND PATCH] powerpc/Kconfig: limit the PPC_85xx DATA_SHIFT range to STRICT_KERNEL_RWX
Date: Tue,  1 Dec 2026 22:45:35 +0000
Message-ID: <20261201224535.1812143-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.0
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

On PPC_85xx, enabling DEBUG_PAGEALLOC without STRICT_KERNEL_RWX activates
the DATA_SHIFT range of 20..24, but since the PAGE_SHIFT default is
outside the range (12), kconfig adjusts it to 20, causing 1mb alignment
instead of 4kb. However, the larger alignment is only needed for the
separate kernel permissions provided by STRICT_KERNEL_RWX.

Since PPC_85xx uses page poisoning for DEBUG_PAGEALLOC and does not
support KFENCE, let's restrict this range to STRICT_KERNEL_RWX.

This out-of-range default was found by kconfirm, a static analysis tool
for Kconfig.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 arch/powerpc/Kconfig | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
index c3b6cd655606..09e6027389b2 100644
--- a/arch/powerpc/Kconfig
+++ b/arch/powerpc/Kconfig
@@ -896,7 +896,8 @@ config DATA_SHIFT
 	default 24 if STRICT_KERNEL_RWX && PPC64
 	range 17 28 if (STRICT_KERNEL_RWX || DEBUG_PAGEALLOC || KFENCE) && PPC_BOOK3S_32
 	range 14 23 if (STRICT_KERNEL_RWX || DEBUG_PAGEALLOC || KFENCE) && PPC_8xx
-	range 20 24 if (STRICT_KERNEL_RWX || DEBUG_PAGEALLOC || KFENCE) && PPC_85xx
+	range 20 24 if STRICT_KERNEL_RWX && PPC_85xx
+	range PAGE_SHIFT 24 if !STRICT_KERNEL_RWX && PPC_85xx
 	default 22 if STRICT_KERNEL_RWX && PPC_BOOK3S_32
 	default 18 if (DEBUG_PAGEALLOC || KFENCE) && PPC_BOOK3S_32
 	default 23 if (STRICT_KERNEL_RWX || DEBUG_PAGEALLOC || KFENCE) && PPC_8xx && \
-- 
2.56.0

