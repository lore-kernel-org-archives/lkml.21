Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376592;
	b=Yiy091A5DksnxWeQdAOYxxFmqkMnOLn/vy6n2lY8MoLnVRBA0JIAFGilRiaVgMG0ysEk
	 SE0uOkGgiCXa9c87dxd66WixFGgnMu3+fBUga+EKANVZ1QdU8T9fLOBM4u+0DW8ymjztA
	 rc2SS26EXcmnpwzCEZVPt9Z7hgDNBUKuwPCtTLBr9UvbUJj+LDlIbrUxdhciecc3vdr2K
	 I8/IfaW8aemg4mCtkv78LENYnjMKLU1Joft0uLilOZWJkolVHnDc6plHTx7hc3+ltUO7Y
	 wHnf1J8icKnB0FlMhK97WXYgJpDUSo1dPh/CFHM79dcVITFzPJZTFW1NQnCcQPp1SzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9LnVLy1ty7qkwz451uZBik/uMPg+GD2TwcDndStk9no=;
	b=TF9hFjDftqJ2fBvoNf6eEliz5F0ULDPqhrRLEdKOQBt0AYIIwQ0/ZCahi7ULSKswF74O
	 7mF289w+zVwfWm0FZ4FFi2G+dJfAi7p42Tsh9E0kQ2wrOJ8skorn/l2SpA0UlGubVUbMS
	 dopohiP1VvjsZD+lWYaquzNjNAu0PcfQuhz2EHgW5ft+pqdF7+uhE2tnuVoVG8PU4XcFj
	 1xvbiXB398C+bLLMkcJpvDmTW3N4RSHoHsly46YZarXokCMimWQLb8NiQ/7af4tOqne4K
	 m6HHusF83umxpNtXVHMPd5e+YPYlUl7FvKh9naGdw5sxU9MPFoyU53rP2GBnKgF5k7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jb2q3v+C;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3866606A680
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3866606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jb2q3v+C
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f402a5e13bso7792755ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797376591; x=1797981391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9LnVLy1ty7qkwz451uZBik/uMPg+GD2TwcDndStk9no=;
        b=jb2q3v+C6ZZF5mnfIhf4Tu6rUWc61akJW/xPuIeR3teFDNBxOTs9+cDkLJD3M6XGU5
         gqcyrPn5HG0EdILy2MiXbPdBN3wToj54an4gY5p/vkwPfDxt0yJ5Ta/noHFGv5hZpX57
         JTWVSOpyljZnu8NSZ3yjdbuVHABLYlwl6neexFZR/2FT5E5CWy6p5XAGRf32PloObOpS
         DIRUPAcBt9aQXQGC1FTGBOrt8XfUs47dESz2R95uX/3LKDdwyTjmZ3ey9uLuGdqzBMyE
         ZajBaKf2xv2jjYb/O+SR18QJwTPPPnoJvvMLNjHrGikpG6SO7t6XNLnoKrtNRyzQzvYw
         BSDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376591; x=1797981391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9LnVLy1ty7qkwz451uZBik/uMPg+GD2TwcDndStk9no=;
        b=oRpYhLaXjJB6OFF1x1HXg4IH/cKWOAAA5Si0p6PZ1knl/FSjl7il2VRFHwoSNu9rwW
         HAZhJLkTcIi7ev54eYInAoqptCNcdvUs2ki06MPyoYGpMlfI4jvZ6FVVg17WAPX3vmAU
         QIpphskfzcOphAjlclI01RxZGCeSfT+gLnAWhiet6rRERkBIegIr7nJFwM2TVpQL6WIe
         HAXjYVZAA+TvpzzYV15mPWKki0sDQ2wY0YyxJQ8SYSV2U+KSz4zinU9MgI8hv+Hl/6M5
         C/NJ+FWN8CyImcgC4412EDnN0pBRThKw13p7TW40XqcQxIaT0ZewPqfFK7HQbOuOQP9T
         irmw==
X-Forwarded-Encrypted: i=1; AL+hErFR8lQ8yX7YZ9puzdb9usV7NOZ4HXjXB/PQPLSA9nhH7cMUoD+pQoZTSf1bH9gwZrROiC0a6PaFrd/VLmg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6iuPg+bM2ZNqxn3Cfp6ERSluRfhEAsunT/xp9GXqXjxAmICdm
	wodjOsQK5iK7uSZ+jLCt6dHa3/P/2HaFOi8Nnf55IuDdXzaoGWEykah8
X-Gm-Gg: AZFdTZfb7/OqxLDJX4lXhqrK9YZ3q0pWvOVlQ/h+DaILxr+yjg4J5L42ZeoIsJ5yb2S
	yfAu75atgNRFxUOZ50AaFivCUTawzYwUiHwscsgF9dL0COX2V1+MZUuNnBBr1Qh257yW8ZsBTyP
	e+fwBhrY2KWWXmaOzia1Ap98Qi/dCLpduhdq/wYQDCd7ot1upNn0Qn6D8be2FYTHwRewXEZ05Vc
	YMnSjW73Xcty1CiLKHPIktlWhUTJsF44e9fTlXJJSPpDLTcMp21xVCbhIlwPHLJ8He5bs+F2CSx
	ZGo9+TTHVN1IEYhiq3QBKwmlxAQHlCR8GeiVwvVOKc612iRYcHifwSvsLZE7T0KTbbGJDRfcnuY
	qz9JlKkaijYmp6Qw39R4+DG8j4+IpxpdeAmQAHdPWVU4tTdRTTkg61NnwoKi6SaMbJS1FyIxBrp
	HKPD8b5+LObcMw+WnUYJOT48OkA8jxnuN16jbqp36UWP06AtwwkN9GuOYGIyuv/AuxETZudwxic
	JN0dq7SNXucqMkqeMW98J6xIxYGaY3nt2okhWQ7t18nIj7dEsqLRrjcTQ0ArQH7uCjueS4DJFeD
	q3vXq4AgiodqVxej4smvjuXuCAuki+RfatXg50FmE3OaiI4XnISbGz3YvkJ60u5sGp1SnV6EL82
	ao6EgM7FH9oBUESGETMEB7XVkecpLK75O8WFi3TwjoOMtf5DkAkIAVOoH/+gsf5Hxwrl71vIy9X
	ud
X-Received: by 2002:a17:903:41c5:b0:2ed:118e:7fa3 with SMTP id d9443c01a7336-2f521264f9dmr5062915ad.39.1797376590956;
        Tue, 15 Dec 2026 15:16:30 -0800 (PST)
Received: from lenoq.localdomain ([49.43.113.204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm28889065ad.16.2026.12.15.15.16.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:16:30 -0800 (PST)
From: Priyanshu Singh <singhpriyanshu9838@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>,
	"Yann E . MORIN" <yann.morin.1998@free.fr>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Priyanshu Singh <singhpriyanshu9838@gmail.com>
Subject: [PATCH v4 1/2] kconfig: randconfig: parse KCONFIG_SEED with strtoull()
Date: Tue, 15 Dec 2026 23:16:14 +0000
Message-ID: <20261215231615.11165-2-singhpriyanshu9838@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215231615.11165-1-singhpriyanshu9838@gmail.com>
References: <20261215231615.11165-1-singhpriyanshu9838@gmail.com>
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

set_randconfig_seed() parses KCONFIG_SEED with signed strtol(). On 32-bit
hosts where long is 32 bits, valid unsigned 32-bit seeds in
[0x80000000, 0xFFFFFFFF] exceed LONG_MAX (0x7FFFFFFF), so strtol() clamps
them to 0x7FFFFFFF. Since randconfig itself prints seeds via
"KCONFIG_SEED=0x%X\n", roughly half of all generated seeds fail to replay
accurately on 32-bit hosts.

Switch to strtoull() so the full 32-bit unsigned seed range parses
identically across 32-bit and 64-bit hosts.

Fixes: 0d8024c6ebad ("kconfig: allow specifying the seed for randconfig")
Signed-off-by: Priyanshu Singh <singhpriyanshu9838@gmail.com>
Tested-by: Julian Braha <julianbraha@gmail.com>
Reviewed-by: Julian Braha <julianbraha@gmail.com>
---
 scripts/kconfig/conf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/kconfig/conf.c b/scripts/kconfig/conf.c
index 31c6fd25e6ec..11cf158c8b4e 100644
--- a/scripts/kconfig/conf.c
+++ b/scripts/kconfig/conf.c
@@ -94,7 +94,7 @@ static void set_randconfig_seed(void)
 	if (env && *env) {
 		char *endp;
 
-		seed = strtol(env, &endp, 0);
+		seed = strtoull(env, &endp, 0);
 		if (*endp == '\0')
 			seed_set = true;
 	}
-- 
2.53.0

