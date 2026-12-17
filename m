Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527495;
	b=zgedA83aV6UNW49TonuZkkEzsRyDJOL7aOpE9z650ks8RExy/Fq3dgcqoWDG+BQUHRDF
	 wTPkaZ/npefwQZSrYyOi+7vjOGSWR1mHlhZb+JonjOAEzTKG0HG9XHLd9fiS6LadtXRDh
	 492zp+Dj1yKAJOKJJ+f15YGsdFZ/mDG+Xr7pJ/F8BS5lsxeu0Q9JD1q/pQLIxQjwB60cB
	 clog3Ou5i+6FI8w+LUpZ7l2Dr+cavpGCihzlckwHRdQZdTNUv7WnUIOPJ/ceKpV3DCS+d
	 8fYOSPR0Yvh7on/9R5aXasC1JX2hrhxZr5q5OMHpknCps+EazfEFf8GkCtJ+tWMOUhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Mc8UPkjLsBUiYHBA/PZygEnmq8GIX2lodqIrHxaE8os=;
	b=siJseGIN2NaInZyBHsIC0LdNestmUobWmdSTriZD8LBNnB8jOh0K7Mra8MaCy+TcRG/e
	 Sq5R7YZdQRcmBZo1Uk8EvgvsaXGRaLf9Ign9w8ofkhvjhrQ7/3togcbwjqVcby+dFfkcT
	 T2k02cTPs0M8ZG1uCvoTI5BYqIMdBjn+QJcUnTavxMoKCTjf5eC5fIpKvmKcgCrLZznrF
	 WRC0NJpefxORR6y2keMs7rp2m9gpa8uJ6mo3Cv7Sd3OyT8/v5k2E8yUzThR1dy9FTitgy
	 EGB1xkF74LA9BZ+IwBdHsPDXQOB1NmLQs+H5uhn6uKVz/6VbrQTTG1JOADouXZW3HKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzO9XxMU;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AEAB60A2614
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AEAB60A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzO9XxMU
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-498f5fa5103so580068f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527494; x=1798132294; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mc8UPkjLsBUiYHBA/PZygEnmq8GIX2lodqIrHxaE8os=;
        b=AzO9XxMULVmxCELJjudpZVJbqrXfUvyn+ryHbsM06ns0DqphAwg2ueFY+k6XDkGMA6
         Ksc/d4j0MXC1+LiCDVreLm4WfyUlAhO07H29rYzc+amhcVsGH9xDT7IY1nR6XBbuDCsE
         pSi818csxxaUUt36wNZJkiXDDRj9m1tMzkSrfjebTQ4v0Nvf2EWWaJzAheJSuY6RdLQT
         2DqIaidKOKOY0bvuAi1sh9QInvcBGBCYZwX4uy6p2XYvdI54E2YoFHD+EHRaFggHABCF
         kn0vS/5cO0arsdN9Gtmizr0MZvUYwnpDfgN7BWMWTbwiq+nS1XWtqGdaqcelB/Ibxnnt
         ZhgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527494; x=1798132294;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mc8UPkjLsBUiYHBA/PZygEnmq8GIX2lodqIrHxaE8os=;
        b=BXlRez4d3xe+BW1v6TriqUEoj08WgqrHMFSsWVH0VNg/AvYja8OKqXcLuFnhrirBLT
         gOjRx2lhaa18r5PIuy7xqxOXMSiTa2ngVTaP+02Xaeik9ONBBFyhX9l4twwb5APP46Ae
         rLd0qAEZtkyrKj2+utgfQkcc3kRLvmaZEyrKBC0QERU5LByNnZd0XxqIg51yvnhiIJEi
         VYbDNQXVlad5u5P1BcQVjCX8djiEpNFRS7cOsG0tBu9DYXHuBW4+4H8MNvVYeeqw0tY5
         50/+hNc+RSvpKiXl3oOJZEO+i42Sa55+jN+eoFop6e6FWHBfUJcsTjTO0cvND0CuxuHg
         X2lQ==
X-Forwarded-Encrypted: i=1; AL+hErFAZxxM8fyjFKWG2kuUTZT84uffrVE81VVhYQ40e679o0Q+mQwSFMVeMURVEM1DAdEazAyCSaPYX7uG99U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzgfaBBPQlbN9FDi1lA4q7L+yaWNpxKp+/cHPFX7eqO5C40+nV
	DyvfnMNwhqXE5rcAnKNbyNvAkjtBe8q3F2j0QHtSYgKOIYfWSixqXUgv
X-Gm-Gg: AZFdTZe/SYxC8u1yCgc0E7X23jsiZTDCBb6Prh9Z/9Hu4Nn0VkrtBayCbZ5asMgbJ5a
	lYbjC9f4TEMHgbtUQdaAGydUTVPhWFPJ1/bEvuIrZTSMPbWAh9eLe/gGfNu/GFxAceI5VMFICMn
	typdCCkB3/ls6cryyHl1NJ2msIeyWZL2dFzglrxRgLPGrk/N91UdKwSBLkqflGhRFc5YIpPdkxn
	DC0cM52J0plCOi/8B2yd8fht1+sK7Ch25SpRwNWPIXmEfZt/w8qCQ/pnmeSh9WHABv81VKkZDzT
	BL4kFP5GP+Fa/E6lkLAy3bGoH6LKKdN5EIgEiHfW42FwLDs6JyV7tcgwwKAQyfUg/3y2YEfO9x8
	vaSigK28aaSATJBr/Nqr/ZANfp9ykSDJFzHyaTW7NaPjaWjsI/YI5Uy0yNggOyoalzeqlSNc1Yi
	07siWV0NRKFbt4u7keB7jqKEd+Z0b+iezf0eQcThlR8F1Q6R8HZPSAuKwNDCE8ZjqvW9g04V6Wv
	2aGpTD5kyrRa5KQ1E12vApIf3TQOwHqQNnOqUB0UsJueIDdK0upQ8LtK1DgMZtF4zctpiDbuuoe
	a2sEkzelbxTXLiy+SRdx9xpOby+ghTlm7GXfyghHmC3pfW+De8THgigq0rR9NgCcMPr+IkjgIuk
	=
X-Received: by 2002:a05:6000:2383:b0:4a7:b365:19df with SMTP id ffacd0b85a97d-4ec1d5ab538mr4401974f8f.35.1797527493838;
        Thu, 17 Dec 2026 09:11:33 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14083598f8f.33.2026.12.17.09.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:33 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:56 +0100
Subject: [PATCH v3 06/27] selftests/landlock: Fix the reported clock tick
 rate in fs_bench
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-selftests-refactor-v3-6-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Since time is measured using times(2), ticks per second are obtained
using sysconf(_SC_CLK_TCK) instead of CLOCKS_PER_SEC.  (c.f. times(2)
man page)

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/fs_bench.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/tools/testing/selftests/landlock/fs_bench.c b/tools/testing/selftests/landlock/fs_bench.c
index 78d1efcb2d20..05082562d272 100644
--- a/tools/testing/selftests/landlock/fs_bench.c
+++ b/tools/testing/selftests/landlock/fs_bench.c
@@ -32,7 +32,6 @@
 #include <sys/prctl.h>
 #include <sys/stat.h>
 #include <sys/times.h>
-#include <time.h>
 #include <unistd.h>
 
 #include "wrappers.h"
@@ -206,7 +205,7 @@ int main(int argc, char *argv[])
 	       end_time.tms_stime - start_time.tms_stime);
 	printf("User  : %ld clocks\n",
 	       end_time.tms_utime - start_time.tms_utime);
-	printf("Clocks per second: %ld\n", CLOCKS_PER_SEC);
+	printf("Clocks per second: %ld\n", sysconf(_SC_CLK_TCK));
 
 	close(curr);
 

-- 
2.56.1

