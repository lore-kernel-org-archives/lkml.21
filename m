Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832710;
	b=xAVFH8pcydE+Anq43ACeB94C/3feFgb476UN+4kLPjbET2305rVrduJcxkaqbDDxfWh6
	 rDBZ04IWt7GEz5dTpF4Zah0FECJzM+BFj9EzBUsx63PxTJskjnIHPVniDULqskQNZ582u
	 v/08CY0u8ZDf/N3IAC3fz3i8J7m65aIBSrsnarR7HJkZet0A7fFZ7ToKikvRklPXXNUfH
	 2adEpStPhtm9fjiljc3aT39HBWPSSMmcOHRNZxWXWSIp7H2+3ZsmLDRRwp7KXgdBNYstQ
	 yjFk1y++iWunvKWmxADX1vNVOy6fWlp9MnqUu+OYXSeUMp4hZLfkjU7rtUJBKK70KCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+A4dm1pXpaTx47wBoVa5wyYQjIeZRl11aplAM+9DeFg=;
	b=RmIbfd5wtHZT6vQNYgtsfDY1xz2XZoPeguGMfCWS2xmcktWcfaImKB3OvLMlMaVV5W03
	 ebMCq4FWwYXJEfiToviOkDce4QR4h3LsXJC+88bUOrB8TV5cSaT6m622af8omSWyThw6f
	 SC1BDRA/rnhrJ25O39b5DVXxjSUiO1QlIaqCYjWythNlNMXCS1g5Bjzikp+50vwoeHWZh
	 Q3ZRmMRnJ/kxDj+Qjciv1FY/iy6Q4krhEdWo4Fup/nIS+EM2LjtRbdGLXn2CW/B8rAY5b
	 uP6/QIvWYX0Px1wNnXzt/AG1TxyH11oItHucWPcpb37CnjwHe9rPIZaZM21GA1UykEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bAJ6Bkxo;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC8E606A68C
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 19:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC8E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bAJ6Bkxo
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6e37784cd88so1205592a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 11:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832708; x=1799437508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+A4dm1pXpaTx47wBoVa5wyYQjIeZRl11aplAM+9DeFg=;
        b=bAJ6BkxoRYNYYzNhiXsDTetGILE0lWEvaiub9Tz+FLH5/kcWPY20JUfFM4UR36PmtG
         xzBN4ha2RmlKuUPmQzOV8DW7EcJD0j0Jj05lW6+v/mQol++AYRXi1WbemGkcu9O/f14E
         cMdjiOJwq3tCF5NP+ivfLgGKNpv3Zl6QjFw3McRIs7q5RN6jHTxRXA1A1utYcPo/TeI7
         IA2afqz1OeijycGz2PPJw/VyjWmzyipG8ninG+B4usCznfGQhsjLapRGzKR6/K+kkppf
         YgxvLzQlkwimNts84PGo3r8kuPRbt03Ly3+KHz0gXaMMw7w/xXT57axvXfsjcR889bKu
         AEOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832708; x=1799437508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+A4dm1pXpaTx47wBoVa5wyYQjIeZRl11aplAM+9DeFg=;
        b=pazNFM+UVXczEBShxOx2DWps/3SY3MRIA7nik5UIcPkUjUQ7zKFPx+YM7QvQFO00Bx
         oIBvp0PzS0iOHHirN4Vajo+wMoGTpk6GELdFJLPW4CwB0hNqrWQyEwrYk37qtSTJhpdI
         HzFHP5n5y9ntGLQ/XDP28SFY4JX547LxKQP1OJuNcRPytToEJHdwRbTD8Zx/g2I0/6TR
         caeKQL7XaHe0AKidLNZar5WbJ5M8H3fHY0OpPXvsFsaTdrEjNtQqyvntKBPBz9sF8OjT
         cJ4a1rd/oIiFoIoRn/3cYIs5JB6xiogyh85FMEGPwJw4KK6HoGuaCSTItGyEBn1G+5DI
         KU0g==
X-Forwarded-Encrypted: i=1; AL+hErFTCyfTho5xhF7/M7T9bfOtsoZLSSW31Owox/y92itJv56Mw2bvdgRltNfrQQcgPuSKQ85B7uu9iAMSBFA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxRffIaxzSYwMUBjtTQu3v47AfgK4yUz/EnyEy6+4KiZHMh5SS
	57A48mIVZ5lg2lIflBLDm2mzU25CQzr4cbas2eXh+lnU8qzxhUsw4HUGbttnZ3R3
X-Gm-Gg: AZFdTZef3AZhqE/qO9Aj7Wd3zE6kUTV5BG5ne6b/D6or3rOfTQOVC7HML6KJURyPglN
	K7dk4+mghbCSn6jtNfm0MXfYwIJzq6vvoF6ziCG5IvlPLhovnZ2sE4njACbIwYAbnOkFKyxdshA
	u+hbGDuEgsl03OyOFtlkzqXk8R8fkIL5Eakt6pAorz9+qGv3ZSf+8lIIbm9gdA7CpG7VnM628PU
	DOgD083F+3VO1fX3E+Q9qxqWoV+CI/XZIApCn5lK+9wB/PAxz4haDB6ux8kn+z71emO6cAEl3f9
	mqznv/vr71lM3u1nRQFf3+yFSqQsJzDomu4wx1V4tvXMiFCxGkr+3v3VpPGsR3NIUMsrUaHpNBk
	WRndHofZ/Ef8Up1GOf00o0HqbC4kIOZUNn2gDmgxVeLglz9VskK5bsH/D8NHQUSWimjuc1Xudms
	lIZUX0vQKto5XJo9ibIfeJOhKZ9IcdTxlkIScTteoleaQboLIUskQb+/jk3KkGKsaWm+4TzRpLM
	xirCvAgpc0+yk1glISg5Qv05PlDL2EuEtzJj8dmhys2rSM4Y/sLY+B5OJFJk5kxQSl5xlA/hl7l
	BOWoRG9PbAZIbo72KP5nALYThODhi/yTZmf1kkZjfrCUbHtlWfGvXdUPK1tIinb3/foHX7yQHM4
	GMzN8izaK0JVlMcODeRO1+X9IFoA=
X-Received: by 2002:a05:6402:c50d:20b0:6d6:bc7:179d with SMTP id 4fb4d7f45d1cf-6d60bc7197bmr7862665a12.34.1798832708247;
        Fri, 01 Jan 2027 11:45:08 -0800 (PST)
Received: from morgenster.lucifera.local (84-83-157-156.fixed.kpn.net. [84.83.157.156])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm9883885a12.12.2027.01.01.11.45.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:45:07 -0800 (PST)
From: Koenraad Koster <luciferalinux@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Koenraad Koster <luciferalinux@gmail.com>
Subject: [PATCH 2/2] kbuild: deb-pkg: install modules under /usr/lib/modules for usrmerge
Date: Fri,  1 Jan 2027 20:44:29 +0100
Message-ID: <20270101194429.798828-3-luciferalinux@gmail.com>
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
