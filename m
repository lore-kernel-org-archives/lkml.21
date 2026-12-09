Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784167;
	b=V/Dj4mjCI8E+/r+xgOtfduO2liMm/bV67MysLKOLNIxAnenR0ke0HD6vqD7WkJ2FLgIe
	 LpC9rjVzEQ2v+0vlwQXDaVu/2Gpbx+1Uid3O0Bj3sAdWrfRLCLtZXNpTgq3FFL3tGiA2c
	 duzJy4YdzykdLg1GsN3bM/8RubMcQY6f/w7DYpjA7JGdusPETTI5754BcCnMv/RFiIPa3
	 iuDQDHTm+JUi4dJJkUsQXSrFI8FnjfDKDiCpG/Hh7Fc6dvjnScwdVpmUMfHl/6GrUDCsY
	 /D9Sz1yVMZYdyd17jKj7lokCLSeg4XVrt+GkFhRcYGXB+0YpxcBzLvUwNS5domrdimQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cmsk6FWHlaHISPsz9+6VyMD3OQnyVGhCiualu6PNAvU=;
	b=cEmoh7XjSwAIM8o0BZPX/lqg1wwgfeH4WnSA150BVA/KvA7WKIzz3HeLuwP4A6gZ/g7/
	 Hw4esd01Uzy7d9KRetxcYyliyMkbLBwrHplz7wkr34GJKwSUm3bW1YLCoowkysDIII5od
	 qO+M2tLoGkjmsxZrHPDZ7hLDK6/TmGGZJxqee5A5G9qeSB9I9oy3K+kxd0Fwx+11LCbhb
	 UWF6pGxBRbjW8s/RDs2z2Zq+fH0JSGUNgmYwv7ym6Na990mj1uYWz8oe/hDt20SPgeQ62
	 UEs9dTdal+2POKogUpEumPSMqO71PjjPkGl+ahab5PnMTuQb8l74itcYB6UAWsp/LAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oWm/UPM7";
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA0F606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA0F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oWm/UPM7
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso106734a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 18:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784167; x=1797388967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cmsk6FWHlaHISPsz9+6VyMD3OQnyVGhCiualu6PNAvU=;
        b=oWm/UPM702ZnHBRkPPNrViXduGQPwNlpAVoceDRGQmQ5zbHDijFTUlT1EC/8qZWE8a
         tZiU9TfBsbBuL6bzis3P/nowEpigLrgA7xMlmKLPfUrqxBpaNm+HHenZoVnZV+Tbhi6w
         OWhsdMDnPlbf3aADHFyVgQrhkgq3i/ivk22nvfwJbpb4BNgz4Cfdf1N+XZi9vNLnwsav
         hkb64xPtKd6HLbO8ZEKE/XXk4U9LVGLwkB4Y1QPdR/7WEy6D4EHPIVn8tk8t9kP0AEjG
         pouXsHDhICxz9P6lDL/2yw70eJxSkNQ5IQJbh74skmmF+W12Eo0B4rERQQ8TtieYhseg
         dlEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784167; x=1797388967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cmsk6FWHlaHISPsz9+6VyMD3OQnyVGhCiualu6PNAvU=;
        b=CiydOhogMdR3XrvGLHip1s4DURFXBGRzQhCOt2qgw/hyQh8FbIrBcs/QGejjgsvS9f
         bMvwBFaDUJDhGtFvgRvDE5by22dc/nScvhk9BhqI4+A1xBYkUFG3BCvzvbistnT42Ymq
         HJlfY89USuUwvOMc830FWrxOa3Bk7i2rexnQocttIgMJkaVwHI1rl+XH2AnLaWVGLzM1
         B5Ha/W5sEq/9UfG7oXpCfP9PE4MuJ2ILbUUQGUtxMGe7umCpDpxKvUA+7Xt8nROOep7o
         jt2smdAk8d7JxNw6YVCUHELD4/3RfJXKuIVYw6opY5eXDeWvlCAOTU8V/3bKPACwvVUY
         l0sw==
X-Forwarded-Encrypted: i=1; AL+hErG+PbUqeX+qmKqXSEnMAwXaGt6wbC46HU9ptI8cqWJlgGmk5xQ3lh3HabTPN5TrMP96mxbmoiqES09bMRE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKI7mtCBF9r56UvUnQ5MUVJDGD0nRSI+YZ0+Qp7zV2itGEMPRf
	9vnDD5wZLmzdJHHC/KLaknS8zacDIgEqj7YQ9RfCAJZ0mH978J1GinYb
X-Gm-Gg: AZFdTZc2ItJ0L2OAdte6Ib5Ef8iFXP5HRQOCftRv+RLv7eV2y/EhrPVUqZ05KYKoNMm
	Tw/ayNbHBchMZvY/n4QSzLKeztoQ9rrMFzArXNq7cA5U2CnGatw0l2xFizWI94mFQ30K7NkZ+Yb
	H3XmmlP5DnGFaGCNAvnkNYDPcbKBY8HWEFWtB9Al2ZTyRihlYxmh0N8aXNr/V19T96mVd+NN9hS
	wFVti5edy1twFG0CT4FkPcDZkQnEQrkn4+dNTcUyfNhEvxLJ4Sl6g6kV9EH4ORhAOwG//aUWj2U
	v/8j+SaIrBIqsCsd4+V85ZPLTdGFfIjTb1CYUwnLMoop2g1vAKMfqGXmeuvqCLP/WRn5sPNtZFg
	RVaBZBz1l/Mwda9rWhmY8U3UWclsAgDn9m9oaMnntYUpi77jECKavXQmkTx1tmXM7MyGVhOU8P9
	x3AzsGyNLEK6a7jjUe8+/JymsHUPZ4Z78UjnBAVkjsNbOxjDwCwGCLa+oATsa9XZ/Z9QUeqc9xu
	iQeodVP/KJR9xACB4v6ODgc5hzuz7CMaX/nueYbJUp+61AKE8rjxZwor7Wa1nM1uhjHxAD7rENI
	BMRnE9V9JwpTUunMQcD2PgLcCOySRysAy7zFFunygm4mEcTI0kHbrP5r+nc=
X-Received: by 2002:a17:90b:4d02:b0:3b7:e593:f98a with SMTP id 98e67ed59e1d1-3b86f7529famr1734550a91.57.1796784166767;
        Tue, 08 Dec 2026 18:42:46 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8cc85sm6772125a91.4.2026.12.08.18.42.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 18:42:46 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 7/9] arm64: dts: phytium: add PE2204 SoC and Phytium Pi V2.1 board dts
Date: Wed,  9 Dec 2026 10:42:39 +0800
Message-ID: <20261209024239.38122-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179662867069.586375.1845603699771499087.b4-reply@b4>
References: <20261204005905.29740-1-idleassetsd@gmail.com> <20261204005905.29740-8-idleassetsd@gmail.com> <179662867069.586375.1845603699771499087.b4-reply@b4>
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

Hi,

I previously wrote the DTS from bare-metal testing and the vendor SDK
and Gitee kernel tree, which carry this mistake. After getting access
to the E2000 programming manual (V0.8, Table 2-2) today and testing on
hardware, I found that 0x30840000-0x3087ffff is reserved and reads as
zero. Listing 0x30840000, 0x30850000, and 0x30860000 (GICC/GICH/GICV)
in the GIC node causes KVM to register vgic-v2@30860000 against a
reserved region.

In arch/arm64/boot/dts/phytium/pe2204.dtsi (gic: interrupt-controller@30800000):

-			reg = <0x0 0x30800000 0x0 0x20000>,
-			      <0x0 0x30880000 0x0 0x80000>,
-			      <0x0 0x30840000 0x0 0x10000>,
-			      <0x0 0x30850000 0x0 0x10000>,
-			      <0x0 0x30860000 0x0 0x10000>;
+			reg = <0x0 0x30800000 0x0 0x20000>,
+			      <0x0 0x30880000 0x0 0x80000>;

I plan to send a v4 updating only patch 7/9 with this change. Before I
send it:
- Should I drop the Reviewed-by on patch 7/9?
- Would you prefer v4 to keep all 9 patches together, or split patch
  6/9 (perf) out separately?

Best regards,
Harry
