Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744128;
	b=h1Mqxd+07URjEbzUK08EV4R6R6aQqSIeqCOvt662ykDQuqE4HHkNgMP/gbT7A2ZDR5LH
	 3fxioUHnsiXvQb70bDLDZ6STyF7DbHODscWefKZNd9B9klds4BP3Odop0InO+LvxmMdR3
	 gu7eem+eopmq6bJHL2a2SZGmDmVuJoWP3B/xUmRv1jPdl56G31z/15TkTjXuPTLPQIQGA
	 VG8+y0OMn45RzgKGSD7vQKg4XrpqTRJ8UcrySnvcCEhwTG7HfoaI5v13l2SD1h1BCiT8/
	 hnkwsbwaGdwyJixE/KRuoadVDlW2TyU+3DGwmkwSRF0JXArRtHf3zo5gaKh+AssqlTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xvY862QYi0zXthKPrOqepbzgU2/psdMV8NOgg4KUWVY=;
	b=Qn8MrEJRS4Cu+bDR3cbFt6UTUI1ogUrOE0eGaCBUj/Yj52IIhTikvfYTjYYGlPvjOSuy
	 1cMvqfExdLtoNk9gYhY10ccz3rl6CjP6MnY+anTSXPqcOy2eMYdC5C48xzP2FIsjqYjN/
	 SE7WlpwEgSLbqK/VHb4LtC5/kNOSzfq6qjOfazV+rWI9DUP763eby8HGG991S63MKvrR4
	 RtztJdqYODYCowqROukCFvByKwlBb13eptxCfkxjYOApdHmWWYbb+7+9qf+qPWrheJNrm
	 s+XQSvpJHE+n3rwKXqYPaMfR3+IAm8nZ5Hphnq7lfoJYWnvlUZrURkCJs8rNYb3E2eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eIqa4FYG;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1299606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:35:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1299606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eIqa4FYG
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso620013f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:35:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796744126; x=1797348926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xvY862QYi0zXthKPrOqepbzgU2/psdMV8NOgg4KUWVY=;
        b=eIqa4FYGCTLwH/yS2bU03ueVm5j81OJuvFDHdm9+YsGeatDaRcNvmYnaX12XWWOdJh
         CYgItgS/2GmBl2c5RCi32fQQasxw+z8vkb2LT8ztdEOpFB3agVgGNS+o7pHLmoVkJCnK
         K5FXN9J7QB9mhnzxqh8lelRJxtBzXIySocrsKv1dkVZoF5NwWfedtIN66iKqXExA6cAf
         CmFsYmI264ZyYmSo5PUuhYY/QmZB345ad6Zf/PpV24YGEPCGAGrFDo6ncBHc/V3VPzAI
         faTif2YhH0gKvDWxWFt9PXtU7+V48gP7zsMRuq4YUiFoksdJynP4wmFkD4Mtcqdkm/+v
         e2AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744126; x=1797348926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xvY862QYi0zXthKPrOqepbzgU2/psdMV8NOgg4KUWVY=;
        b=RKvx/KOdptFwAGuAK7AeucvILu+CvkcBGNenotB3p2cneO6z6E8CVuR7MJch+a9+Lj
         vbfMrEVXsF3aqUObkvs/+9VKA/idS06Qvjy7oFKHRUy36xPAYOPQ3TrbtsEhUXgDe/JO
         Rbvn2SPklAW9kvyWgocxwFSDETf+F9BeohWOhL3K/5x/RwrPlu7EJ3qjI7mSXWUro2QA
         /WTc5Az+zp/sgvwTp7qYZu7b+otEqg24QvcbVP/vUPEjldAdP4a99yeUdWME8oqY4xKc
         c4HOEbcvlHcKNNfmcDrIbH5hQW24ej0kfaquQPL78o2cW2VM9+jOilyGMo1i4HFv/iRy
         hreA==
X-Forwarded-Encrypted: i=1; AL+hErHB+q5xA/SUUnkCK0uUOe9oWWss4EhZKHyogwlJFyn46PO6sbFmEFo70uOxmgVRCBlVSPwSoMc8/JrdtZY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9duE+ILYre0kpoGd0FIoua7ASToiQfMOgzg/Q0Fh5cNeF9l/Bc
	aFMWu+4uGG7pqzU2yxyRcb+KsDdZGBwok/5QpsT6fKpK85uBjofHPFuB
X-Gm-Gg: AZFdTZdqaQZeQJjSJOxaPHitJ3bFOzYcyMg5YWRn0FxxHWopy1oblFaL5brFli/UG/E
	LH/w7PG7rhLJEf5YeHzexfnDqBkyITRvY84Gkm1JlSkBwdYBlZf56Xpr4hQMOoYIbAQviaG9QbU
	ok6Me7KQO2Ai6bYXeNLSK8Ut2uogIUOdYBLRYCAr0TrSarr4fKVYObZdSJoaqlOqOtwxu76X9VE
	ce+A/GrZTv5TED+2IhAZ00sarmvhz6KZJuNlVHe+s9ZXtieVYpsGEvNJ3R586WhVvrSRrOePFOm
	T/UbhuYLqBgm+VpQ7AOLtvWzQj/ZoTWOqG0HHqAYW1nPAZg+gEa25l8pKuzzAbsznbI/558rbZh
	rmOjg4G2szSitrZzFvyoW9h16o6hbiD5kq2KDD9bSWTg3UuqGxjXilqDzk4q2yWkikLVINM6iRI
	vcOVwiTaxEaJX9fQ9URsge/sQ9C4Z0q7mCiGO+NyqWoNSG/BljUEa+tDTblxItdJdM7YXCyMFwm
	/VVOd6GI2SyuH+tgpMwVbxrjLzxnOWh7RufuIeLyynQwuoC7/vzXLo0IHp2eBOW5Y7o1Lc3axoJ
	5YQURim8qmSUzmBN0E01qx8eX7EyEnOHw80o2jpyPOReTwi32cTSqC557e84WHOEkyP9gOUcw1I
	KzRW3kr/kiWVjEV2ctImvK17x3k1L07IYHdkZr66YdbHiapoA6fcEq/FAMy6oMFdfnxEUrkNKyi
	0p0X8xpEuR5BsIDasR9BAJfCJ01Cc0DjNc29KippsI5zhBmaWQMxXrab+NQlz98W5EOEh6bJYx2
	t4fyq5KguzOm+2/DA==
X-Received: by 2002:a05:600c:8b56:b0:4bb:6a78:7c42 with SMTP id 5b1f17b1804b1-4bc06ba0276mr64535125e9.1.1796744125905;
        Tue, 08 Dec 2026 07:35:25 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-2846-239e-c306-fd67.rev.sfr.net. [2a02:8434:fda5:4201:2846:239e:c306:fd67])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06ba1898sm123554295e9.2.2026.12.08.07.35.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:35:25 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: anoo@us.ibm.com,
	rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] tools/bootconfig: Makefile: Create destination directory
Date: Tue,  8 Dec 2026 16:35:14 +0100
Message-ID: <59a5d7371b55a65e09b53273c283c51327d4cd5c.1796744114.git.edumucelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <1584373766-3509-1-git-send-email-anoo@linux.ibm.com>
References: <1584373766-3509-1-git-send-email-anoo@linux.ibm.com>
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

From: Adriana Kobylak <anoo@us.ibm.com>

The DESTDIR path may not be available to the caller, such as
when compiling the bootconfig tool from a Yocto native recipe. If
the parent directory exists but bindir does not, install instead
creates an executable file named after the directory.

Create the destination directory before installing bootconfig.

Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
Link: https://lore.kernel.org/lkml/1584373766-3509-1-git-send-email-anoo@linux.ibm.com/
Signed-off-by: Adriana Kobylak <anoo@us.ibm.com>
Acked-by: Masami Hiramatsu <mhiramat@kernel.org>
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
---
Hi Masami,

I noticed this install issue while testing bootconfig/fixes and found
Adriana's 2020 patch when I looked through the mailing list archive.
Thanks for reviewing it back then. The issue still reproduces, so I
rebased her patch onto the current Makefile.

I tested the install with a fresh staging directory, with only usr/
present, with usr/bin/ already present, and with a custom bindir. The
bootconfig CLI suite also passed.

Thanks,
Eduardo

 tools/bootconfig/Makefile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/bootconfig/Makefile b/tools/bootconfig/Makefile
index 3cb8066d5141bb..c147ec6bbcb55b 100644
--- a/tools/bootconfig/Makefile
+++ b/tools/bootconfig/Makefile
@@ -24,6 +24,7 @@ test: $(ALL_PROGRAMS) test-bootconfig.sh
 	./test-bootconfig.sh $(OUTPUT)
 
 install: $(ALL_PROGRAMS)
+	install -d $(DESTDIR)$(bindir)
 	install $(OUTPUT)bootconfig $(DESTDIR)$(bindir)
 
 clean:

base-commit: 56bb11fe6aacc7666938e8e6765b44aa0cf1fcdd
-- 
2.53.0

