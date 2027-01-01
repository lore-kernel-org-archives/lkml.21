Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832292;
	b=1izKFEWppBgR/wYfe+8Pn3Tbp4uIjfyO7Mk6detmNzuyA2d2xXbazFncooiO9n2F04x9
	 e1pkdXymZZXAvCT6UvLQ7zFXqkVVmLnVA8BOwD5Ydgg94j2P88CZTKSdyDXdzXZuPu93r
	 WeIhvgznarV4GgkDcAVfXjuhk8XFRmEx5ZndMRgclkCzWJTZ3v+rVCr+mkacuNLV2CJ/z
	 llCMClazuIc+BcYoibgCCNvziOmiFergy3HDRDFQJRIM8fSiPP0bnc2DooJwPmQTfX+M9
	 w70q1ZpdjICpkS3j2Q81DPNb3OZ5qoLEQ4qgmHlZ2tYofM3a90QWgCwr+0vh7zfSQ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eNVc3puWJt+MBSmxGAHjss8cENpTOuMkZ4EUqT8bReg=;
	b=Lndr7RyD8AZ3E5UmtX+hbkJgVYZ1Lsr1B620t4piYNR3wz5SHVUovwMXvACZmLFeW38R
	 YA/TIUcEK8w95aQannVBpKRXbR9+E2wQvb4yq4iTVuXPyrsxSef6c5vX4zjLRKf90JAkQ
	 rz/aSrkAgFhCb7PK3AH6oQ9RAy1Z2dkIGE0cw7ksou7phf+BHyMg8LgCF76pqSrFvzJ8m
	 7ANfhVaW7dPl8Ym7axf/y2+EBs1bewqmGtHfd7yoz/vG+ziQOfdgLO5DclzgI5APmscqZ
	 KelKzmgUNmVZL+qAQeLiMvAGG2rVUzmmjU9B/fcq9m3UATDpth62DpBwttxE6UDsKJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlpCBk2L;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9455C606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 19:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9455C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlpCBk2L
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso1219542866b.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 11:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832290; x=1799437090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eNVc3puWJt+MBSmxGAHjss8cENpTOuMkZ4EUqT8bReg=;
        b=GlpCBk2LYS/dhMd335wu/uyEgKF8/zeb55ddRhC7OWeq+JoypBVb36fO/4lTpfRZns
         y7FqPGtKxDiP7gHCBO74NK9okG+nW8x3sIvbhqEJFNr5xktjZG/bKVqJM2BwFV7/DZ/r
         HqBkLHyXE1Jc3/VG3kkWO1RnwAbJBi4v3V4CZMftRIWU+NeQYzCb+CS9cXC74fAxeJTf
         w/EU8D0Z2aexROP0/xQFYtfe5ZRfrHSGfjKlNqYm1jIXWN5jFyg4nBEasSnm0r7s9vVH
         hpAWPopfeaqU9lDzE0blH0rVwZ7p+U8ndqwGISgddblnDeoJiIoFGAV/WQYlEFDO/u0q
         9EHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832290; x=1799437090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eNVc3puWJt+MBSmxGAHjss8cENpTOuMkZ4EUqT8bReg=;
        b=HShYtsf1+smOAiNYoNWO6rh1d67d5QEILjaQYlErUCWVLCR3+fwlGe6sxYmBKkiSIK
         JIUI5hWAG/3jpQdqbBH6oLqpCkgBIont4ozjONsTAv2183pJksgpXZE0pIKmSlbPr8ct
         w+5mQmAutEOV1SOCXYD30kSUQE3mealBcw2gHz7u122c+orclMNUR30LC8FDHhK+yFjZ
         mnwotU27Mt+unqDEWzPOw7GX5eJn8/WvJyPhdXOtQrZHbJ2Tf8U8SJb1oG+VpAZIb9PE
         BviL4tUi69yJUV1HKHeHnHj9fxlP32fiDks9qkE2fIlz6g2gitxH3c9N0kDBsRWm8Wcy
         UtZw==
X-Forwarded-Encrypted: i=1; AL+hErHgfw5BXOVpbV0yX/Pm+8kuf60wLEgCtPHRammzVlS7zwEDxmPTn/8Ty0Ivjp8q1PLs2ReP4wtxyiqfC1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvt2951XiIg+7ZsA6cNmPJJcqcZD0ZRjhg+oRSQ08+VQSl6S5N
	ts9uh3Ey72lW+2y4jJjY+OEZpt3Uhzvda+Sy1eRnChXP0tiKHCQQ5jN7qVXsXWKH
X-Gm-Gg: AZFdTZdoxX8t08sG7XsKC9PTsgFJwHdxSKGbjmkw+MemQ71aB2tUpDTDEjnyswLQGMB
	CuAvDoTfU1HtDsuhsa9MzJ9Am+f2Xntqox/whLEPBq3J86gpuK0FilPyQqChtWPKXV1A5TU4wO4
	/iF4APHBDQlVfHQLTnR4ADrb7215C0PRGr9kUHhdSogD0FzL3mucIdVhR/RUUVGopfznCNr66UE
	F7vTxJZqMSv2U8GrsExBgOtUDDqUj25ab66zHGxouL6dLWClM3BnTVE8m99g4peprZgq1Y2Z5mU
	kzgvn/jN1BXiCbG7gJH62JpGnxOM0+ao3Y5NK7I4+QvofYn+rHNFzQ7mgQYB0nICW/tc1WFPisF
	jcYdPq08rbnlq+xKdOKjNfFRrTYRKRNx8JveA29SPmWm9+wcGrXS6bP6q9HHLE3Rv7Qjsr3Q4Gv
	kY9VHf6lr0qIqhDiOBTztAd/LdQDb8UavuHQ6LMcaHUEcsHX7OmFXN0jGK5FnppH0ylrxrnjEZP
	9Ki9/CI3wh6o1ORB1d2a8DiN3cq6A2V6ccodH9C3j1uQMnVyy0kc2RgPg+q50HonkAy5q0NLdRy
	VYC3dYlsEPrgjySHO13a0McZ8+mRNrieiHsl244vrWVu331DWq0AGX4ZtuFefeUD4v1bjlO2FL/
	TEbJefomHcuO+5wTt8esKvQDt6zI=
X-Received: by 2002:a17:907:60d2:b0:c59:a638:7767 with SMTP id a640c23a62f3a-c59ea8114femr1761596966b.21.1798832289722;
        Fri, 01 Jan 2027 11:38:09 -0800 (PST)
Received: from morgenster.lucifera.local (84-83-157-156.fixed.kpn.net. [84.83.157.156])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f57c5sm1179481266b.47.2027.01.01.11.38.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:38:08 -0800 (PST)
From: Koenraad Koster <luciferalinux@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Koenraad Koster <luciferalinux@gmail.com>
Subject: [PATCH 0/2] kbuild: deb-pkg: metadata overrides and usrmerge modules layout
Date: Fri,  1 Jan 2027 20:37:27 +0100
Message-ID: <20270101193729.798622-1-luciferalinux@gmail.com>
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

This small 2-patch series improves Debian kernel packaging in kbuild
(scripts/package/mkdebian and scripts/package/builddeb) for modern
Debian 13 (Trixie) and derivative distributions:

  1. Allow overriding the generated debian/control Homepage field and
     initial debian/changelog entry via KDEB_HOMEPAGE and
     KDEB_CHANGELOG_MSG, falling back to the existing defaults when
     unset.
  2. Install non-UML kernel modules and the linux-headers build symlink
     under /usr/lib/modules/${KERNELRELEASE}/ to align with Debian 13+
     usrmerge (DEP17) packaging layout.

Testing:
  - Verified with scripts/checkpatch.pl --strict (0 errors, 0 warnings).
  - Full x86_64 kernel build and packaging tested with 'make deb-pkg'
    on Debian 13 (Trixie) / Lucifera Linux 1.0.0 (https://lucifera-linux.nl)
    with GCC 14.2.0 and dpkg 1.22.22.

Changelog (v1):
  - scripts/package/mkdebian: add optional KDEB_HOMEPAGE and
    KDEB_CHANGELOG_MSG environment variable overrides with backwards-
    compatible defaults.
  - scripts/package/builddeb: install non-UML modules and headers build
    symlink under /usr/lib/modules/${KERNELRELEASE}/ for Debian 13+
    usrmerge (DEP17) compatibility.

Koenraad Koster (2):
  kbuild: deb-pkg: allow overriding Homepage and changelog message
  kbuild: deb-pkg: install modules under /usr/lib/modules for usrmerge

 scripts/package/builddeb | 13 +++++++------
 scripts/package/mkdebian |  7 +++++--
 2 files changed, 12 insertions(+), 8 deletions(-)
-- 
2.47.3
