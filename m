Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832708;
	b=R1Sym3awIuySLt+dDTXF6yhDI/LNDCyrgg75KB1D4SG6uomPXIBpIMCIrtT1tOLJE+Gd
	 XS3RxIIbBUzkzG6Syt9ewyn/4w4S5ocbW4Sg++bih+9nZod+2Rb6csV/4ZgQTQ57XjDES
	 28FulrudFEARiIIxm7wSw2PmW4tyFaqyW0DtQ51gBeotNzevUanbGC/cMcL9Nwg0th0Hw
	 X4yHfbhkQyHJzvy291LZGRr3JQaL7cU4gvL+LKHoRdm0YPo80pvaEskx8od4Ggm+fOzky
	 6sfsWwdxAWbemN+z73Vp0bjt+U83BiAnIfhKW4nNUnzrwYeF2Yj45TeArIM+JdMN9Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B3NL3zheFGjEXKpcoRe8DHeS2150md5V3P2rlr0W1Z0=;
	b=A6FOxRaWjghqIFmw4KGa3/dFQwDgUBCW2eCmKNMj3iCXVDBJC0AJk5Rd4i/cYQNbWf0v
	 WN2HbXd1FtdPGfWJZX8UyV3JWt5t8c5ZIfGmjVtKoaGizDMEqm3K2Z9Lbfz97GPJ0fM0c
	 uGFnjM6lDbJowpOq2XNPYiEirjoEdoev8JWvAi+v5tNpHF5kWufO1M/zu42D4mKluI/Of
	 DFS72syydokAksR2PGqkWLCPqD+J84PxLwo4Nlw3umBC78F1/mclXyQi2ZFc0WwJWxUjQ
	 RggJVpBNTaRXS74LRZ9kRZzSQUbceLh4zvZ8tyBSnsvih/3RrjYGQl5qS/r7lJB41eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+IZJSDt;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17593606A691
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 19:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17593606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+IZJSDt
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6e37784cd7cso1205988a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 11:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832706; x=1799437506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B3NL3zheFGjEXKpcoRe8DHeS2150md5V3P2rlr0W1Z0=;
        b=H+IZJSDttyKnNrFt0LD6oKvLh9y5c5ItEmhueZS9LQ/hwWrbTuF2xVtd/aGIn2eESp
         FfDvMEaGwB7ihbHt50dua1e9660PpeYv9vxMOc7WKdTtfWxfgRQ9UH7sEGjnhUT66+iD
         gCcsqFNU6hRepde4FOHGz90fbj1xzpKNE801XHvPHRm42ufqdzPbsaInC+KExNjLPYEa
         pk/tCLAhJI+94sMU1YfhpTwtx2Vx0+IWmINk1rEtqiDScLbG4pSXS4ItfdNFKiVhvYmc
         u/4gtaRQS1X+MyTHpvumKiiq8OI88ufCabDk1OOde/wtArLbGompXkAJZZZlu+0Ccobr
         MVhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832706; x=1799437506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B3NL3zheFGjEXKpcoRe8DHeS2150md5V3P2rlr0W1Z0=;
        b=uYnl+s74dm35kfBcBObU58M3G7VFt7pWPtOO9EKKU1bDaVHiWTJaVYIQdKXmQNi0HG
         pHZgy/984sKh5lZ3rUjw5VAmB9EqNRxFhv6xkoemtH0TPVnqEt7VU+juZ4gqvS+faVDE
         K0hWUEeQnSRg78EnM4SFHyEhPA6zeRmPNjMDnowgJc6Gxos8FhQFMJtE0ZNKCphp2R0r
         Hj7YaiwG+9kEiSHztRW0lOwcm73jYaHMfaBJV1qcpBCeJCwONXRj2+obB10HqOo3pVQ3
         n0j+ot+5dFdxM7aklXZi66jSMXUKEChAOOhE1H/urszymAkc/vmN0Q5bFWhIrw1WflqS
         Eanw==
X-Forwarded-Encrypted: i=1; AL+hErEOhO+LmPlM/VSL+zWfuOrOywIDCgaS1W3UVwDCj8muALm58KA094VqQ2/k54A66QhI3ElOc5rJ3cOJXYc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGX21dEeFmK1j0LKVHAMpvIi55+S27M3BK4UT1wg6dTjcS/RNGK
	gKWdUDFjo5C7s38hzo+fn0Zdi1kgCQllPzuT1Oa8lIscid7XTF0YtR6q
X-Gm-Gg: AZFdTZdQLsdy7C4o0jh5CyNpH1soCGgjGOlDQ4mTP4rDnYjbv3kE9AaCOe+2SM+vl8w
	f/J7TluSmZTgLl/4vSp0gEYwFdfKZssecgekK5sNU5Utv+UX3TLGs1HZKNtjUx92KPgjcYHFyNM
	R2vdKlG59W4ILWyMpSTAtdqpikEitATR2R7A5OXxkrMtaQwtVC1OMmWiG37Cc4jsDHfvO5Ei9dw
	65cXxyZHIaZOt9l2lUE+mNEpwsFPmYn9ooKX709nYdkLRe+iVTXDmOzto9CdU9JLb4S2VRAW0n2
	zJX3L61fgKn93v7ctzfQKQrgL6HpQTUUAl53v0y4q1sUfPue2nNVyecfRdigj/fiOe4ROS1YxeG
	99G72Woja80VsiSGA0aZ7WqG8vl5nNFY8soG6nKQ8uu1UW0XKkD33avnLAvmk+yFSd1pyRv7aTa
	Mxcqm4fNZmg4+ix/62emBk5txhsz89wo52OET9ZutqeOG6ZDFUfS4uxAw30nOsbUP3VO9aoenw1
	Yt0eqM4h9n9LF9NV/R+4gfznHv5OJawLri2rysddxhNipzvox9vZHTrnV0PeQZphwiQMh/bU8a3
	BEkRk2Xz2xozsa5TtYpmdWw+yL/c7nVDjZ6DkT1cMjYX1pryG4JLOzeUdbiTwPLhZOALio35sDR
	bjQKP2nvCmnOn4srDlC7okVDlrUo=
X-Received: by 2002:a05:6402:2489:b0:6d1:d898:7e15 with SMTP id 4fb4d7f45d1cf-6d300088d47mr16952350a12.40.1798832706384;
        Fri, 01 Jan 2027 11:45:06 -0800 (PST)
Received: from morgenster.lucifera.local (84-83-157-156.fixed.kpn.net. [84.83.157.156])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm9883885a12.12.2027.01.01.11.45.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:45:04 -0800 (PST)
From: Koenraad Koster <luciferalinux@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Koenraad Koster <luciferalinux@gmail.com>
Subject: [PATCH 1/2] kbuild: deb-pkg: allow overriding Homepage and changelog message
Date: Fri,  1 Jan 2027 20:44:28 +0100
Message-ID: <20270101194429.798828-2-luciferalinux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270101194429.798828-1-luciferalinux@gmail.com>
References: <20270101194429.798828-1-luciferalinux@gmail.com>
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
