Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459228;
	b=vDRcabWoZ65nuHC1Opgy4lHUiYjADshGJ4gU3jF1PRRmz/6sq+C7iGMtaxVGt5kFSnvd
	 C7YFBTjPJDOOlC3xZDNcatEgRIXZwEnt6SCgTGTKKGdAq/jtjxwMmD05g1MaM6HfpjiUH
	 GS25rNkpLcLkx2IIg2uOpyGN5grtuzjN9vjMV0Qwi7+BJ66Dly6PMkTLHcTtAkqOZ6PWC
	 ztRk4IL7PEIfjv2NtHOGKB5zz2m5tIFKAQY1OxkgbDCNko1apLcapjpLMnErtD0PXp+7H
	 SD92el8r8HVDfd2dPIs+/s5eoOE3c0HltRNr3fgCaZq3yp0WhRDfQQsDWbFijzCbOLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/RaoFo6FJNoMcqepx0W3emB0+2j6GmPouTnNSI+dFGY=;
	b=kaXZwXRlbIBTDkeb9DWauAr8EElo9O4gI9DW57R7xIyynLCBe8XkPww9zBFg4EOsYfRb
	 pRoG4STnt3VUqK+s19frsq/rLSyKipxO37VbxCXYq1esMKfBWfKw1fY1HiM2ILFcbIajM
	 laTQfca7RorQrospdz6To0GlMU/F+1pjny9QumXm76Ay8/hSNZDidUuIsfRCqQjPR50ET
	 VQ2ZxPwkg4nhRG2OtEX7FyYQbX3MsgsRUO/bkW5Tmi5BVaXLeEyt14W9UrvTdej693lis
	 GhgCTzsMTevqJkW9Kx+PBJW0u+I2dRL19Qm2fI/XLi3j83+ooptBQOum0tPvEWkMtIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nO4YkM3d;
	arc=none smtp.remote-ip=74.125.229.134
Received: from mail-dl2-f6.google.com (mail-dl2-f6.google.com [74.125.229.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC17606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECC17606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nO4YkM3d
Received: by mail-dl2-f6.google.com with SMTP id a92af1059eb24-1cfa04e6ffbso501229c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459227; x=1799064027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/RaoFo6FJNoMcqepx0W3emB0+2j6GmPouTnNSI+dFGY=;
        b=nO4YkM3duTtG9W8hZsBpn9rw+iKLMGRF7Jl+bTxOGK14ppiF7iJ5+aW7foL3h4dXAh
         ZG/LNQiVlT6xLB2IY+xh6Y42XB+BOapjR+F985R7BzrMMjfP1heD3oEJ6K2UMVxP/eAu
         qcNFZnwmmBxL26m4Nhij5fTQQbveIyDKRltNIf/+RSRtj8O+UhIcX4jYPnTliBwLpWKO
         wfIDfSknB19z9g/Dee3ESF3StKFrU3/xu/g3NbWPsygWdHRNuGPUh4X3p3Fzfs6G8L4m
         hp8yv5vYPAqxy4HhHwLjuBVc58JI9ZFd7VDI2xrcTY6byvPXkjuGu2OcVFVEYyamb4hJ
         8TBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459227; x=1799064027;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/RaoFo6FJNoMcqepx0W3emB0+2j6GmPouTnNSI+dFGY=;
        b=0ByPDT8/R9SyvC45qF5xICagSTksZw5xgsElVL4P3BlWYaCqn9/DDuThU+nphRNibZ
         oKRC9hevsoope9/kA2QKCbkwciEZTMpK/XL1AkTEDOYJvzhkq0dh7FfteCs9CrRpAv4z
         IDD3Uxa9fv3xenfMAaZAw4dmwOXzameK3OwgXcGDPF8nHaT4QPvAJ4ubjYV0zK/fCnzG
         wSYP4jErvQho+ZI7A/fOmxVWSwve+fIO69KLFa0+8a8E3k6EWf8R4RvqoqK0d/BTX9M5
         3wj3b8uaAsxFI/J26X9rbh3GSwtrEZ4zhYngjrWeaU7YDK3vcqPGOpZUOcZaDowLaDfr
         9o+Q==
X-Gm-Message-State: AB4q+uEe30mi0M42uuDiiPN+MWV6NSHjrMLmpDeQR4PT1XQSNoUmLaBm
	JYPdlKcFDQoLZJYegdWa+T5aojkWV7XriTJyA6wwQPiljNczxpK146LgLZ8H7zn7
X-Gm-Gg: AZFdTZe1dOnfklLJrmN5nOw38wlxLYfBy7khB2vh1T3dl1XfeobiWYLO1I+3uPuOtEt
	s7L3LdzRoe95CEVbQSmF4TDaDRfwWwpI3GXxejC58LLgCeyMLVxWbBJ3STd1VtDBGQYS3R7snQV
	DZedWzcpMb5EQ0j7GntfzUTV862bdraD8O97b2LaE1hzqE3FzY3X3zneE+UxB8opZFfR3w2HJVu
	uaqviWT5H1zfcq/RBr7t3satK08QHXqo1pkuljztWRSMRDCz36P+CCCWk1el1tvgLDtV0Zzgo/G
	WBtPFC/3KLpTKp8npIiI3IeNoJUcIwmQCBXIUsxmnN6S5eVcr1T4eluGx6JHgHKStTH0ywa6xKd
	+9tt27b6bbxHRXni16odgRd5ZnWu143mHtw3k1DMIbT7/S15hpWTfqOu5AztAGLsLNcAQmQHM8v
	/KV6CJ2/XTj2s2IRb1kaJItyadadDokeXlykoDYCM6KkLSaydY8bLx8mV2u48eko9l9FkbfOWv/
	UsMe8ZhOEmFcrUc0d97kwvvMqXFnXo2P5Rj/RbVHEcEolJAewAIt3Gu5hEvdI2YO//FkmSqUbJj
	2RcjUVZ+iHX7/mYlxIBBUaAUDFMLEZ19h6umV0a+2Lv1QsrJPo4mbENp0Q==
X-Received: by 2002:a05:7023:c9e2:20b0:1b2:46ca:242e with SMTP id a92af1059eb24-1c9b6883f1amr18648975c88.14.1798459226763;
        Mon, 28 Dec 2026 04:00:26 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm80011596c88.15.2026.12.28.04.00.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:00:26 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Subject: [PATCH v2 0/2] auxdisplay: hd44780: handle runtime font and line changes
Date: Mon, 28 Dec 2026 17:30:06 +0530
Message-ID: <20261228120009.149131-1-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Charlcd framework let user space to change the font and number of lines at
runtime. For HD44780 these bits are changed by function set instruction,
but according to datasheet function set can't be changed after
initialization (unless the interface data length changes),
and changing the function set gives grabage output to display.

Fix the above issue by initializing the display once again after
mode is changed.

Testing:
Tested on beaglebone black with jhd162a 16X2 display (HD44780 compatible)
in 4-bit gpio. I couldn't found a way to run the latest kernel on
beaglebone black. So i used the
Kernel: (github.com/beagleboard/linux, tag v6.6.20-ti-arm32-r3)
with latest mainline (v7.4.0) auxdisplay code,
with some minor tweaks such as updating the remove function signature
and including `linux/mod_devicetable.h` header.'

I have checked the hd44780_common_{fontsize,lines} function have not
changed between kernel versions.

I have not tested on a mainline kernel.

---
changes in v2:
- fix race bug by hdc->reinit introduced in patch 2.(found by sashiko)
- drop patch 3 from v1, as I could not fully understand the proposed changes.
Link to v1: https://lore.kernel.org/all/20261228074547.81959-1-ankitkhushwaha.linux@gmail.com/

Ankit Khushwaha (2):
  auxdisplay: hd44780: use helper function in
    hd44780_common_init_display()
  auxdisplay: hd44780: reinitialize display on font and line changes

 drivers/auxdisplay/hd44780_common.c | 100 ++++++++++++++++------------
 1 file changed, 58 insertions(+), 42 deletions(-)

--
2.56.1

