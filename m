Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832705;
	b=Rd9fY8nbiErkYlDCeivCDiJPeebn0hP8FuaVtpgA8fNKH8ly2aQA6N8J95w4KpXbj/go
	 PZbDMjIp9CbZA7QyWWZph7KQiaCAvTLkAkpGtOZSYesIvCPRlnXuy+0s0ONQSdAvL/JvZ
	 E/A1fgFoH3lsZ6D/9Jxv68UuzKxbzCQPWnm0FLh9W/UpOB6G3MmOrekuIarmiiAcHUeoz
	 D3eqaguw+hHJrHC1gY9p77DcT1ypTlYQKRNzyWXwvrBk6HXvT1vwP6+rNB9Uj/6XZhFgt
	 06hLngTNEA7xW9/chDR6AAaUTlgh3CVPfVnibj1CE1ueJrFUscqadzKWjpZCHXd2CfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eNVc3puWJt+MBSmxGAHjss8cENpTOuMkZ4EUqT8bReg=;
	b=xDRji5EoxwahxozBqGJycJl0QIi6T4R+EJQeBlM5UPEzbml99K6wJwiD5MU3BtQK975k
	 XyHm7CHM6k3MlBvxJzYs58KVBUVKQ1j/BizS/0xfrPLxo+RnHwzREWndrJI73zi/p77iY
	 Rph0IPmXJ63IHr7rIdbS05bLjCNNN5Bli7w7Be7wj/1K2MIT3pdfFHMfkB8fnB7dcmkmE
	 l2h8oPiSWcbxoFaQhbMiLiHyPHJnJ/1yn/H406DuMPGuPTk7rL/No1B06PCrQaBBnjyiZ
	 +R0CdY0+TMK8PcNp+gq3ic5e1Wol7kYrNRzA17u0wi93ummbRwxB9itVXC+m7b7sgVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j7RpEF9p;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6A4606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 19:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C6A4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j7RpEF9p
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6e37784cd88so1205527a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 11:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832703; x=1799437503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eNVc3puWJt+MBSmxGAHjss8cENpTOuMkZ4EUqT8bReg=;
        b=j7RpEF9pmP19Jtifel0nBscz7i218I6Z+95NAVP4GpkF5JF9ti4fo+3M3fKeSEVUrM
         YIjycgsYd57NANuCewiPQ9ce8Y2YGcuGDoPO4kqJFWSNIEOtA1eq7WH7lvsr1AC/3Bbf
         yx8ynutw6nG8u8EjSCqwutTi/qMCCsZ4CmYYdZD+13BbrTIT/8/9z4YvdcF0RvLnJOY2
         JV2skqdPxPVcTFigdLwfs22t9A1yKTLvYcdG9NLyQTOjoi3TUZ7Y+NAvgo56AABLZ6mS
         1yM1d5Egv+EgeRkrHiu0NXYIJJrVEdlkEn8FHwjCDipirZIUjxQbSHh9Pq8vd4gYAQuA
         CH2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832703; x=1799437503;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eNVc3puWJt+MBSmxGAHjss8cENpTOuMkZ4EUqT8bReg=;
        b=LbKewROM8wWpFDTBBI7IUYNc7/rOd2QEedakuajaZyGi2cJcnGkZSz2YDMp+kbIt/q
         8oEbOJYTtLhpGZTYdnJmILiekhrDSBw0haJVl+QE2+ngVBPkXwdcITa273zuYi1jXQk5
         YU35cv2LJ0MhIXKGjdIvb9WUqElOp1dYkTr/oB/7cQ5gBENidaHrERoOFeqeFn92vgMF
         mNrElepUqNbDppzmekDi3ZLtZkBpPBPrB19zSIQXVU+joYTCnGUcR2DGgsZ3GrD4H4N0
         kQwRr5LI+KB1gr51nSHHCtsdOlz6JjlWsE7OM0F/RNAHI4yMaG/7csZionwMq4o4Kkzi
         Zh8A==
X-Forwarded-Encrypted: i=1; AL+hErG179qmMl3sLgMJCwilmfaQE8NPxNcvu7iaU4CVyHcJKdKayqJDRQRq5oEktnsZuFhKlR3BLNvmgvRSe4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFt47w51gk8uUKuLA2jkTsSeWgqG7JFRtpvg2oymsGZ+nxtu5j
	Ql0qYvoOQt1wz5DqB1RfmRHPnWoqWVupWU8hpnti2Apye6qa8W0zWcno9QD/3F5a
X-Gm-Gg: AZFdTZf2JMZKWgliVOshcHuXGiX7TKofWygq9fx70IlJ7zYJCpIBJ4AU+/y9XZiAaTd
	H8s9Np46hiI/8xnGF8C4zTfP4VHiI0TPQsJ7bENd6n99d57UabyUipO9W7VKwwJtH2bPWuh/J+l
	nvW6jmLCsQsSgXvts6y25+a69gsLppQelgIkbnVaBkc33St6KRrddoflm7+iDZPRGP/TbB41KKJ
	gWlT1Z9thRQCO+6SCYQsnKoM27+MLqVBFFb1sSBD6eAjsypFxFKU59XzWbiZp0z5c85ZLTB2mHY
	g9E27Q8rYxZTpb+TnuH+ZMHBTv9q4rt0VGoJ0jGmETTFnrisXz7cquU5jPhQivQ2il1DpkQD9HK
	MpZ6sFmpNlzVRpqxA+rK3ZH3cFrwCno6hiOX4VLdpzRIp+3wnzuiSQNO48BHRsxVZIBMr4A2G0C
	TzTedewA/HE7PWK5m/+uHTlIb5cyqW/UEAuI2Pe/o9YNrCp3GPdHz5kPYK72dXNYQQHH6yT09BH
	UJjzJ2HYCKMHxLtCQTKFf4WGJzEIQaEIBu3FiDnuvsBYEG+97CMl/2kdAuYQr6U81BULcAErXGI
	sFp2uFiWJDBYOYtFknpwrdHUtEwzoEAI8dvlEAotvqtNXYNr3KSrTVtEFi/F8GWiJmL5d953D+d
	sQhXxZkqZ2lr5EMPoq3ZWWaP5Q08=
X-Received: by 2002:a05:6402:2109:b0:6d3:597b:f297 with SMTP id 4fb4d7f45d1cf-6d3597bf8f0mr18067127a12.31.1798832703355;
        Fri, 01 Jan 2027 11:45:03 -0800 (PST)
Received: from morgenster.lucifera.local (84-83-157-156.fixed.kpn.net. [84.83.157.156])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm9883885a12.12.2027.01.01.11.45.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:45:01 -0800 (PST)
From: Koenraad Koster <luciferalinux@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Koenraad Koster <luciferalinux@gmail.com>
Subject: [PATCH 0/2] kbuild: deb-pkg: metadata overrides and usrmerge modules layout
Date: Fri,  1 Jan 2027 20:44:27 +0100
Message-ID: <20270101194429.798828-1-luciferalinux@gmail.com>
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
