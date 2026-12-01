Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106431;
	b=ecOXoMsh/22hTUikqRPmH9YBF1NgpSQlqhKlMiynJX0pWsf+j8kpZ5gZ3thxJezNiBW4
	 fb5oE0XTMpPzST7SCpiw4kUUL1f8iMi8NZ5aGBIrNO4k6lfqibVvqGvubVxTovhFcHsqD
	 Ueqpj+7FKGkG0k1cL6P7UiWMqNcTluKU6v+qD0A/LppdEz3UHckN0FGVvu8dBuNy7kh7D
	 elKkOAdRJQLa2oSSCNxOicNqIeJ8uEsWO1RjSvzZzSGG86GiEht4yJMDAr8OEQxvOwV3u
	 u5SNuSNTHgNv0tLJmH2pPPXDQbNz4LQJVzP9KPnlxXMCfKYpS89BJrGuFc2ieWsQP1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mQjMvLb8nofHWHDEUXYbiwHDDbsMxUPpMnYdY9j/348=;
	b=h03W1Ix2BIJeTKFHxpyO4xSfVZG9IulhTeB2jFFJGwlknwcIXV136amHGGa0M/6LqheY
	 GH1W/a0/4yQ27jRyfLiBH96LGGQQwpPWe4j21/aIJ6dXsep6Mf2aKlsqb2x0N+rdQwGnd
	 3o0Ymlg9unv1rD3QzhWhf7pjbbzutLKA8lnc+S/gCRZ7MMelR2DIfn/5zf6F8ljQp/K2D
	 qYM613NLqKRnYtXJLrJKksgk9QiHADXt1E2uh+vSNjqXHXjJqcWJMuS6/e+Cghb+zsYv9
	 cf3wE0BXQWWbUEhdL2+dnChSNLF8BJk7KeKgGeRtYzz/15HzLEeWlQ+QPfHuFW6vdhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVK2dGd1;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E4FE606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 06:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E4FE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVK2dGd1
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b5c3288e6cso4488322b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796106431; x=1796711231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mQjMvLb8nofHWHDEUXYbiwHDDbsMxUPpMnYdY9j/348=;
        b=nVK2dGd1ci9dSFd62NdLn0ZCbepyJnA07TXqnjsAKrT9Wx4WygBSYpkX+Oo2AWeX6x
         No70N9zzwUeZEh/1xuUANS4GvEbv4LSyxK1jwwZJm4UrPyCXOyOIjGOKsZxQ19fulCPY
         BZVS4nGbZDYAu+prFjeMLy+3vldsOkokf1ff6Mdq90Uw7MyUWALlJytfbMdf9J7FVIHP
         R89/2BjJoROJWzgCF+1Ph/j+ynlD842odVcIKsaePqsbWBExVHn+QriUnrLmN5Rqx8A5
         2ISQuM5zRPVfovjxgguxTu8k+X0cM09qu+imYkMF+0dXatiZjmN1VYnpGKbJ5f+blOsY
         248Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106431; x=1796711231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mQjMvLb8nofHWHDEUXYbiwHDDbsMxUPpMnYdY9j/348=;
        b=NhT6lu3GKu/TeObbbkEhlV77sT1m1t8FKifGCXl8fLU+L3/o4s61ZKljMFbdxV6pGu
         GOzr5wjExC0As03XFB3vyViyJn+qDpQ+ivOHEeelgXmk+RpOtxbkYXu9PByldmn4D+n9
         EpcYP4E7jXYb6D/3eeK+Dzfz/QCln37+MGv3qghbkyMoncBmDcjL9sbRA8lJ9lx9tnyB
         HAujmiJ7I0NbMNi1vE4QxJHCN68f1sf/hGl+FBCu+uy9jpgrvwmZmI+QLMfN4ZDS7+T5
         9ek2LQqWjCDN74IW6c6lGocNHoh4mKMkQfH+aAmL4BoyLvhfmcMM8AubBda/RcC9cF4z
         G4Bw==
X-Forwarded-Encrypted: i=1; AL+hErFpeze3wUy7FhGS6jACt40BD79uC3R9ZgNA1p1hPo1WpG0YsCVZfqivTzyXj6vMXTqHj75e59lnPVXkWhs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+oqu6sIYwhJMQUbdTdtuj30I8xjap+2RmTwoGy4YztI8ehIHoz
	eN5xNC4nc+NsHSffhCLmrO88Y0PYV/5MBq0E1/9PqMgDT+0alkWFmpry
X-Gm-Gg: AZFdTZeBl/9M1rw2UENvvcmYrIP9vEQ9yKDr69gST390JIB3XkLO7effg/weoHCSz/0
	UTFvtRqf6eYVMyRdyqhfWvwjJx6y3UDZ3qq7exOQ7WWekc+HNifBS98LcP5XT3aODU3ZS14hY5x
	6AQk4CjQiwgHO2Zae/sxf7/LIXxAudtT517GHOrGpnpBC+2V6U9NVLPExJmg3QcVJbBVOFZJXfk
	7UlP7E/IDPFPbFoD7kE0lNeIVCMYu8+erkrQxCJmyuF3WPlEpKKRrSPgNm1Y8rtGgUJEdoyaX+S
	m4T8ZZyj0JmVQZsSp14yQl1ZcQsdDkQ8C3Df1ftPkuN8/lTE+Qt6rNjR9dm6h0nYYLi8Xwd+8Kv
	5AOzGgQl6Aj5jbEEIYJWVSnskTul+/XnpTaHc+hoILZsj+cPAbmQZiubbOq6quoN14MSY3G0wbb
	bJ6aaFUkwxL4Xf1/zNaih45sV8XdVoD964FXw5dUkQdWhBZdHCOUjrRb6iKe+8Et/kcjTLabX1P
	Cvuq8BVnGNdFRgEW92cwOFeWCBwpS6MCl17xAvizeZUb/KvHcpf26TKZYAJwl61Oenr/T6C3Gau
	tES7h6OwfUAeqWhrnx/F2GugeBJnoG3ruc7UhgcEjPpu1nQynRtYPzQjJ7OH4g7F5yQtZQv0rRV
	98W6n7OPu1d88jf98udQeAHjxdNx0ymu9luHPoCs+0abENzt3D+kXpH4=
X-Received: by 2002:a05:6a20:6a06:b0:3f8:443c:4ce1 with SMTP id adf61e73a8af0-4014db57950mr42827434637.29.1796106430694;
        Mon, 30 Nov 2026 22:27:10 -0800 (PST)
Received: from lenoq.localdomain ([49.43.113.125])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1e2f3sm18719736b3a.54.2026.11.30.22.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:27:10 -0800 (PST)
From: Priyanshu Singh <singhpriyanshu9838@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>,
	"Yann E . MORIN" <yann.morin.1998@free.fr>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Priyanshu Singh <singhpriyanshu9838@gmail.com>
Subject: [PATCH v2 1/2] kconfig: randconfig: parse KCONFIG_SEED with strtoull()
Date: Tue,  1 Dec 2026 06:22:09 +0000
Message-ID: <20261201062210.88995-2-singhpriyanshu9838@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201062210.88995-1-singhpriyanshu9838@gmail.com>
References: <20261201062210.88995-1-singhpriyanshu9838@gmail.com>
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

