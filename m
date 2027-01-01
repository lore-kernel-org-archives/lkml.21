Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832293;
	b=AfROk5knPeF/isJStmj1IFLN4EZ1MMuv7LFAjFJoS8ibxUTOEDBEYAmi+w6w1ROOC6nZ
	 jYDHcfli5U4AjD6yEkdl3jq/Ia9Gk/msq5Swt+0PT4R70yQVzstV/qfbXbLSSsp811pMJ
	 J4A6B4eGns/RE2Xlr7qLfuJopq4xTM8USlYvqvSqFTjBj6dZDIKxe+UMEHL8GqXzj0UZ5
	 WibgFXha8Vo1whcoRkGSDBZoR62+P00+cLQTMdMigQq2Sx10Zel3alOfUlA1b0fWDoUvm
	 mcHmyg2irtP/8cA7PJBhzYzKTGs5MIcvzfWMkFuRad1xO+RfXpVZfyh3PlaCIfmBy2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B3NL3zheFGjEXKpcoRe8DHeS2150md5V3P2rlr0W1Z0=;
	b=CpEhL/GBazerffSmzbJ2QyhccQEO4FwrlwaUp7zWtNh2RXiuoxPx0S0Gy4DsDgPiZF10
	 kza6gWKuM0oxiOf7RUAbgxT5xDmS80ZWUhAd9mz/4dJFR7tTkJV5DWpKy1XWm5GkTFqxI
	 y+E9R9X93fsMASPLrgy4WSyH+E50LO6UKDza7IJVeMzNT40oQXIosKDKYj8m4+8boDqXM
	 cXCPL52DSwA5wZfLzlDZJDiLbdM1dxa0VfIS21iOmnKRlMkpmrh04D7Mk1glwx2WoyRvW
	 KsTKvbChhQSavIvkA/Y3vKeBK5y+8qEtw3Eo7gs82VX/qaa/9s3HYBnsJxKwTOx37iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XWG6Y61j;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E978606A68E
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 19:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E978606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XWG6Y61j
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5ab770017bso102893966b.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 11:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832292; x=1799437092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B3NL3zheFGjEXKpcoRe8DHeS2150md5V3P2rlr0W1Z0=;
        b=XWG6Y61jgA/vmWX3rTf+TN45A+ni77cYm8R2DmADPht3YnWo/ne2RGa50D44G/LxjD
         XmHGzPrB2FhiFeXW5BvCR+murnvrYKRFC3S0nyuxDyn7G8YVNK6HNSmJ+BB8HZEiin0D
         mqEvVcF0m63HeKPioQCtNPvC+73KOkFhZO6evnL+rztgAupVVqxy2cfpJ7MhhJuE/FL3
         d9xlM/E9w8ju3aQMWyGOmyByvIGyPSFIk1N3d6BZi7pK8Xo/2V9+gony+YIaPSy3q80z
         XUAq+ZJ42iskzj68K1qK9MUKIvbL9bqRQY5JkCy4aajL0iKSUIV80O8buj9XRYREErYk
         gxvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832292; x=1799437092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B3NL3zheFGjEXKpcoRe8DHeS2150md5V3P2rlr0W1Z0=;
        b=LBe+zj0ZoYqHPV408zwMA1NSfyrKRvbIgFH703XxJEeVohjYnT3oRu1AwOdOM6VZc/
         uFERe/I/+jd7IQb01odbheihlf15HkkrBeuabsvks1rsHaXFpfedlKAj03tqmiqMpMV5
         b8nsjY8y1EkT3LSFT2P3anZdShA6DjvVQyMcKePXhU+WjheaSfi6qkAYZWXNUkbef/3a
         BdXra84+W9pbLdOYRGHqKu/kqRbvc2NRykD9l4p9+hHD7y5qXU2Uug2ZO96I+Hz/AYXs
         J2CJ+cawczgjD1uqH9ZqDGGcxrUNIrkpbzz7zX/l6KZzBFdW6m0jQi1X1WU9pWu/OdFF
         IadA==
X-Forwarded-Encrypted: i=1; AL+hErGou6M233XqN+OjydyxK93Hl8pt2v57sJ/vW0rWqhil/vov3WKq8Du/egjTxwVEM+Ldd/CHYCk0stPdCvQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQma7iBwWSkHH/JZJBtRTnYsbqWDlJGMhOJCge6br6hFBeREiw
	HIeY2UGYiCYdATjRpw0gdZOQYnO1SI34nvMY94GOm5iTuNP+dzloSE7LrtmST5hD
X-Gm-Gg: AZFdTZd/FRKu3UP9KfRwp8JJ33WxfPxzviUyayjYKpeK55rRju1s7fX+VjMrXYXYyMT
	hZQP3U+CInJLl8muppXJhyESHd/PAsegczRJf5JQlsEjYhHKt5zvNByE16RzzqJzWLMyw7OArR9
	E5ATmDbFHqXGWwop5lBVmVj343gjo9HIdJKlcWc32FgYmHU3C1yrbEsvtqCBzWcSV3FHjIgbMBO
	DUmU6kmxmVgEpg0m1+g7a9PoV2NF+U8CLSHl+9LcOF+AhjxTqzyqU63YlXAvISuTwLGCmk+UYth
	+n3RjKUMnE8ZABl09CGOhRAVoY0efNLsSj4hH5tF7iFEE7rQ+LTDBf2k/EFVvmOQ12haIXZVg1j
	F2r2b5IjBZuTodLGb/zc7GwInvY9nPf7V59iK3WAIZiNpdtbux+QnBs3UWev4sZyOVgmTetZ/g9
	LOE9jhT0VHx2S4F5vY+QRkhU2o5oGhQzCr10Q+N7RxVzvVo7zmFF6mYFqq2xSynypueQ1QDZFbo
	MM93WMgJCnc5wZPfirJkHSt3nNaybASx1StnLWQNikjDf7xm8GT3b9yiDoV3sKSgjOSO6SQvYqO
	vvjD3NSGFX+hUpLuzYf9yQmZliBXAXh/+RitTgT4/a+mVZy6HMvgxGePa9yMd82ySFEf1MJ8UNo
	06mZP+LB/K9VtFORKj/Lptrdr8Vo=
X-Received: by 2002:a17:907:2d2a:b0:c52:1f8f:33c6 with SMTP id a640c23a62f3a-c59ea7f8d18mr2014623166b.23.1798832291543;
        Fri, 01 Jan 2027 11:38:11 -0800 (PST)
Received: from morgenster.lucifera.local (84-83-157-156.fixed.kpn.net. [84.83.157.156])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f57c5sm1179481266b.47.2027.01.01.11.38.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:38:10 -0800 (PST)
From: Koenraad Koster <luciferalinux@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Koenraad Koster <luciferalinux@gmail.com>
Subject: [PATCH 1/2] kbuild: deb-pkg: allow overriding Homepage and changelog message
Date: Fri,  1 Jan 2027 20:37:28 +0100
Message-ID: <20270101193729.798622-2-luciferalinux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270101193729.798622-1-luciferalinux@gmail.com>
References: <20270101193729.798622-1-luciferalinux@gmail.com>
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

Allow downstream distributions and custom kernel builders to customize the
Debian package Homepage field and initial changelog entry via the optional
KDEB_HOMEPAGE and KDEB_CHANGELOG_MSG environment variables.

When unset, both variables fall back to the existing defaults
("https://www.kernel.org/" and "Custom built Linux kernel."), preserving
full backwards compatibility.

Signed-off-by: Koenraad Koster <luciferalinux@gmail.com>
---
diff --git a/scripts/package/mkdebian b/scripts/package/mkdebian
index 44ca9991f..d35071daa 100755
--- a/scripts/package/mkdebian
+++ b/scripts/package/mkdebian
@@ -197,11 +197,14 @@ echo $debarch > debian/arch
 
 host_gnu=$(dpkg-architecture -a "${debarch}" -q DEB_HOST_GNU_TYPE | sed 's/_/-/g')
 
+changelog_msg=${KDEB_CHANGELOG_MSG:-Custom built Linux kernel.}
+homepage=${KDEB_HOMEPAGE:-https://www.kernel.org/}
+
 # Generate a simple changelog template
 cat <<EOF > debian/changelog
 $sourcename ($packageversion) $distribution; urgency=low
 
-  * Custom built Linux kernel.
+  * $changelog_msg
 
  -- $maintainer  $(date -R)
 EOF
@@ -219,7 +222,7 @@ Build-Depends-Arch: bc, bison, flex,
  kmod, libdw-dev:native, libelf-dev:native,
  libssl-dev:native, libssl-dev <!pkg.${sourcename}.nokernelheaders>,
  python3:native, rsync
-Homepage: https://www.kernel.org/
+Homepage: $homepage
 
 Package: $packagename-${packagenameversion}
 Architecture: $debarch
