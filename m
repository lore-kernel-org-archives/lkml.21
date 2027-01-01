Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832296;
	b=xYkus+Ok4U8WeQcrHwSRXZAno8X66fhcUCcVgpsDda078h1Sz+D93w5u/qIP0GBUvEKU
	 MjQRnjv8RkwL4AjHqk+pWPJS4bBpXwePFe0fJWSpkhxbxjj8FLD44T1IfmBqdIPEC9hCv
	 7UAkphqu7dGPBv4sBrHtIhWZh31oULApyMaP7gsQmhaAYaWiNdZqHOYyqMZMhFLYfBfvy
	 8yZK1VRXJDOIlW94xMYf3VpCPeZvCC0WQqeCx0cJJJJ/7QTjAAfD4e+4KaIN7cUFljGJD
	 7qZPPslrpwliu0qJiF48lBlak5jGRd7fjiJgq/2RLa/KFMMS7sDvLC9WfK4j7PQU8HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+A4dm1pXpaTx47wBoVa5wyYQjIeZRl11aplAM+9DeFg=;
	b=nI793a18fvvsnfqOncGednymbHkQUuno1So9k1DCy/GRTifkQ3xbx6Y/EbpjVuI4AOON
	 JqoR0YaJcgx6AzVtpX2c+Z6DR/x0CnLXoS1Mb36ql6jiC879796LufSCJEBcakvDThjjr
	 CX+HayRPo8KKp/UYF3KCpXYHEY+nZvGZ665w7V/a/lnnpP/evUAZnHGBTZupnsxBnMh/i
	 Yh6EiQKNCNEbo2J7QDwqm6rZTED+DAtwwPL+V2CeMvCfRt1xOhPZFZT9Uo9P2S6vBbUKg
	 mX4uNeuKXDQyffHcQFUC7sF4hwSjQQPJgOmWBp089YdiNmr/pAVvli9Pfw6/XSKp6Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0P5QM9t;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A0D606A689
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 19:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A0D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0P5QM9t
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5a89895a31so337757466b.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 11:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832294; x=1799437094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+A4dm1pXpaTx47wBoVa5wyYQjIeZRl11aplAM+9DeFg=;
        b=c0P5QM9tHD9rRIsJbZeXHTdzDx6eDXMrQRT0h+E7e7n5yv5hEaXZOu66x9TW1nv0en
         uFcwtYQ7263ukIEHJSg1ai2IEwvzHf3qrZp4qGh1NUrMOsJPphXqD1LZzEqJ8AegDgt0
         U+Iudmx69iLpSDTl+WAhPC8Lk2cL2SyWLF26w0u2USfA4EkUbtgcDlgqtZ7mRvG2g8FR
         xTz20R6uJAGHgNbdQQmUEu2LLObHgw8D0ynvn3XuVwqs98AW2p4lsrDXHcxpJLm0UFU+
         Ceb1vbWfMJ5C9dynUAztcxiFUojSQcpdZVD7+b1iAglzk5loL9uLLcen5Y+pOYXC3PTo
         vX4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832294; x=1799437094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+A4dm1pXpaTx47wBoVa5wyYQjIeZRl11aplAM+9DeFg=;
        b=w1/Fn2TBoq0k47eFjaZHzPF+VTJDU/WXzeV04SWN54vEUAMSYE6SsdVFdxwHBaYKuQ
         PRezCWVP68r3XurYHSZx5afJr92a85lCrC1tz1fr8k06e+y6TOdJJZco5GRvcd04ftdB
         jc8E4Y0k78dllcnPPYz/HPSUvuI7OvJQoxDCv6LMlAtkZktgxZeBXMmLI6olR1V3qm2a
         Cp/XBK4hW5ulXI3wt2grUs52o2I23OtbjVc5ISp5x9lfaJKdZJXNr3ZPBGbh0iBf96ne
         9WAcG3ljm/1KXfYIhMoeDxUh8+rAdVw1jhLxSWxfvus6mbgCVVU69148fYHevlkyTMrf
         l0nA==
X-Forwarded-Encrypted: i=1; AL+hErG0WG+eQiM0l/f1b6cerZsJVZPsXSiV7a1X5owmZSzO1pbMSo5V/ROETGzsvzEGpVCCTI6wbKdlZaX1YqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEV+Nc12X1Ss94V+EDabdSEiTZ7lyCEfWHAFsZaXMnvQkJXaLxZ
	Mkv679NUnoLMbv15xq6dfIzrBAZZciyuIvES19xLEfsJeo9m01bmQznSKyPoFgIL
X-Gm-Gg: AZFdTZcQHNq/enM0WJ+mG8hbeUwkx+uhgOt5Zd/ilg6NVvlvrk3Hxs3sA5uwjIQ7zJa
	pOrZqzA1mOeSyxpqtXCuAkq0Kg56V7PfCzHTUThjK0P+AWA6f+CFI04V6vV7qps9tBXODKECxTo
	F1KdlHN0ZKLJMuIDJM6NwfaUrWy+QAEgKilQD4KDK+YT3zhwkv+WTOZFORMMrpAhpjt1m3aZ1Hj
	2guEScZcYCDBnJa73uXKLyGrPW2LViC9aksR3u4H57SBem5gNadsuk81VfhdoEHjUOjixdBwlKp
	fZipX3Nv2WmeW4MI1OJ2HWJrWT4sOnH2myXX3OVaFkkHdAGB6Zwb8hWqIT3rbCsvqC+5luz5vuT
	IOiU0aC8lMbL/aQoMorDVxfpl92HxvFB0Sl5xLmG0R3yR6U54gM0pSWBDzbiVckF7IBZIM+ZgNP
	ZuJZWYErNw9PtgxiBprri6ScbbDj9Jwdz24955ah6fbMcRSaOsXIZu54T28OwTEaVl5glp12ycG
	q85zepm828Uef/AaJ/L/oZjW79HQ/l2Y1vYMJz/+AtP/EGPyCk/cajOyzh6F5yohNLS8xOn3SNx
	WuKwF6PX3HU1p3eogMOkbXx78bEa3VGw6Q/v7J1sEegM/z+9BhKGYyjhPYUkByJQpAN5xHHTeiF
	kCsrWRGF/ReuR/h4YNagqk0cHPpk=
X-Received: by 2002:a17:907:940f:b0:c58:f229:4522 with SMTP id a640c23a62f3a-c59ea81d0e7mr1996545966b.35.1798832294440;
        Fri, 01 Jan 2027 11:38:14 -0800 (PST)
Received: from morgenster.lucifera.local (84-83-157-156.fixed.kpn.net. [84.83.157.156])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f57c5sm1179481266b.47.2027.01.01.11.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:38:13 -0800 (PST)
From: Koenraad Koster <luciferalinux@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Koenraad Koster <luciferalinux@gmail.com>
Subject: [PATCH 2/2] kbuild: deb-pkg: install modules under /usr/lib/modules for usrmerge
Date: Fri,  1 Jan 2027 20:37:29 +0100
Message-ID: <20270101193729.798622-3-luciferalinux@gmail.com>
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

Modern Debian releases (Debian 13 Trixie and later, DEP17) enforce a
usrmerged filesystem layout where official linux-image and linux-headers
packages install kernel modules and build symlinks under /usr/lib/modules/
rather than the aliased /lib/modules/ path.

Update scripts/package/builddeb to install non-UML kernel modules and the
headers build symlink under /usr/lib/modules/${KERNELRELEASE}/.

Signed-off-by: Koenraad Koster <luciferalinux@gmail.com>
---
diff --git a/scripts/package/builddeb b/scripts/package/builddeb
index 5fdc9ea0d..b407da2f3 100755
--- a/scripts/package/builddeb
+++ b/scripts/package/builddeb
@@ -35,11 +35,10 @@ install_linux_image () {
 		${MAKE} -f ${srctree}/Makefile INSTALL_DTBS_PATH="${pdir}/usr/lib/linux-image-${KERNELRELEASE}" dtbs_install
 	fi
 
-	${MAKE} -f ${srctree}/Makefile INSTALL_MOD_PATH="${pdir}" INSTALL_MOD_STRIP=1 modules_install
-	rm -f "${pdir}/lib/modules/${KERNELRELEASE}/build"
-
-	# Install the kernel
+	# Install the kernel and modules (Debian 13 / Lucifera usrmerge /usr/lib/modules layout)
 	if [ "${ARCH}" = um ] ; then
+		${MAKE} -f ${srctree}/Makefile INSTALL_MOD_PATH="${pdir}" INSTALL_MOD_STRIP=1 modules_install
+		rm -f "${pdir}/lib/modules/${KERNELRELEASE}/build"
 		mkdir -p "${pdir}/usr/lib/uml/modules"
 		mv "${pdir}/lib/modules/${KERNELRELEASE}" "${pdir}/usr/lib/uml/modules/${KERNELRELEASE}"
 		mkdir -p "${pdir}/usr/bin" "${pdir}/usr/share/doc/${pname}"
@@ -47,6 +46,8 @@ install_linux_image () {
 		cp ${KCONFIG_CONFIG} "${pdir}/usr/share/doc/${pname}/config"
 		gzip "${pdir}/usr/share/doc/${pname}/config"
 	else
+		${MAKE} -f ${srctree}/Makefile INSTALL_MOD_PATH="${pdir}/usr" INSTALL_MOD_STRIP=1 modules_install
+		rm -f "${pdir}/usr/lib/modules/${KERNELRELEASE}/build"
 		mkdir -p "${pdir}/boot"
 		cp System.map "${pdir}/boot/System.map-${KERNELRELEASE}"
 		cp ${KCONFIG_CONFIG} "${pdir}/boot/config-${KERNELRELEASE}"
@@ -147,8 +148,8 @@ install_kernel_headers () {
 		"${srctree}/scripts/package/install-extmod-build" "${pdir}/usr/src/linux-headers-${version}"
 	fi
 
-	mkdir -p $pdir/lib/modules/${KERNELRELEASE}/
-	ln -s /usr/src/linux-headers-$version $pdir/lib/modules/${KERNELRELEASE}/build
+	mkdir -p $pdir/usr/lib/modules/${KERNELRELEASE}/
+	ln -s /usr/src/linux-headers-$version $pdir/usr/lib/modules/${KERNELRELEASE}/build
 }
 
 install_libc_headers () {
