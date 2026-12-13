Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143478;
	b=NmdlZ3sY1DgeOkVrtSUDBqQK1IYTIa9ntKWCFldBVUrJfDcEl7R6jIsfF8kgqRQWVXHf
	 eGBJdiGc1Yl2TQCbgj+7wuhaQ1nDn862+DEXF9leTVJNR6+3908rKO7ZBmbZkuF+ydx6B
	 dMeKt+NiiHbshbeQH55D54ryh+hOyFIRXFYRvY4pECEPag+tPFxOnGQzpEcxT3XxgGOYd
	 VssVf8AeCX2KGjFtWwTFGvV/zuHG56RuO7cn+jHlr03C/C4588o+7NTzNq6Dk1mu0LF1n
	 n9VumgX86juGwGR+ZtRqCNNM/MtwvJVJorXU1gwVdvhDOwQv1YYiNYI6LxgT8wPeJLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8MLrEHFBU58UnF+3MNOfvf+Ej4yORahafY64ncuRRCE=;
	b=k4a6j/sDnChOTmd9mysjCUPHPsAaOswSnTZ91TQWhbLCqG6uN3qOwcTpkZ99Xyb6c9W7
	 QYDhq4rjOIMtGa5LStUU7kX3zVJ0Np8tiuBjBDBO590D82WiQXVdm9WdTFvVUixZWI34P
	 uef9dUER9glLAmq0REEUMLg4Nulv1Fc+CGGQ0qicpevfSTbG+x/me/mwNJW79Mpwn5oT1
	 pcAAVQ0ozrEaXGBkALu790Kf1NHmAxbjKxA2p3Gz72KrbMqs4QH71b+otoGsD98QqoCd0
	 ZJqlf4WW9nmy7aRsgdLdX4u47ZpDqCzxQ4QetFD/3ipdswN5hrdUzV0U0fWYF91Y5xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2AClZnx;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F9A606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F9A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2AClZnx
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38699cf08dfso3355239eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143477; x=1797748277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8MLrEHFBU58UnF+3MNOfvf+Ej4yORahafY64ncuRRCE=;
        b=v2AClZnxf/ZW961iJrYinCbe3elqGQ164zLVfIHjdKpJDDk/1f90N9JQRZk2qQwmj9
         MNKZDkErrcto38Ci33b7JWCaJ4qXzwAVPwADYM1frbNzhUrVHnv8Fn1vAhut6ALnGdGR
         kzhdE5/MWOeo+w+nOf6RXA9VnjSp8T0/5aPwtf6xe4/9pIh60IXyG611Qm8q0j6aP4er
         9FMXmtGz7fCC5iJAynWOZe1XDSnK093oJcw12NHzG7Ecnj82YVy8W1KP0AtwtReFeQCH
         pI+rj5a2Ko9ExyYLctVuGXVBSem7voeb8HbtbFtYGTQJSOPjr6AetNbV6whsTKHhePKn
         DrGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143477; x=1797748277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8MLrEHFBU58UnF+3MNOfvf+Ej4yORahafY64ncuRRCE=;
        b=RiX9tuOeYkzoCUwQedc+/zpE07X9LFwk+n06BwImeEdlDW5DQVrKB6e/7XOOKhKjzc
         2UbBght2B2wzOht+RKML+eV4NOnvt121saLCwnCcXje9qYhb2nSiHbn66+48oVZKwTGt
         9jNHnTEV21839ozFIAvSZ0SLyQD9JVmG+aAbZRuDtBkwG7sFyiCLEX4bzhPujqvR4919
         HfRMEvaSamRcsQppEa/V7wRvmlbCCS1qX7Ne3o3+6D7eBY2jGD9zg8PtCaWIWoX8N022
         WBTwG1NGKoT9ZJwqeYwbqNOoWkPqL4WUW73RaH4gTXT/QrX7xWgRBqW+jLkNRTVik3Py
         B+QA==
X-Forwarded-Encrypted: i=1; AL+hErE7V0Pv+MitMcNmqcy0m/umwtjgYvWkwF2PQC5s45UI3tcC2yT8+23lcd/4FMtUQcmM5f5BA+ojCfKlBoo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5VpPSM5Ga1YebSEiO4Gt+tCfTHKl2qySgBHgSNfsNYxCkrBqw
	NU4OvOTwlzDYlC+CzdW+57sUaWOcvqaj4ZanAomVJfdL9BKYVXZoJwn3
X-Gm-Gg: AZFdTZcgrWUPncBtp7loi2Qz43Q9TXOLf7/Ys5rLQkyO6jmqq8dpUgslNyXJ17JTsLn
	d/QrWtjzJbrA7OruYX0u+nIZMDPpmBPIiVhygk3+a7XfTDNyyfhQ9oQ1cZxRC7ClfnFeEnv1UBI
	EXHs2yv8tD0rBSlLeUWgpfUEAvC6zKZamnAYJgC+VkGjC86L0enfjRx6DymXaaB67G2PtVqQ278
	dVeZ3L+N4FiTArRkd0vzUCY1UPhZu59eWbuFl+seLSiW15GzmvYyv5uSseSL5+2dA2wn2YGFXXz
	en1WLiMlkaIdWLRhfvvDCGo6tw2BtZZ1F+sDRMTwRAYQWU+7zfgiZqRMuu5+HPurk82ZXCwqlqu
	1KSRCkhsdR6h2Bu2ELYDmc5K6K0VHka2cpVt+eRJ6GeGKSbK+N7czvqS0FAmzxMPpe8FX78Z9Hq
	i35n6/aFz3zRICnTecmFpSkMhOR5SinbYmkvJhRb/3B2FWxZDfxqEPoilg8n1t7f6cdxPljNlED
	iO70VAzjOEuDSZigP9K47WCGfIka0C9lktnBOIvPrA8Za0FvhKAMz8H0l50zWAe+gSCEiEbVIts
	a+9L+NWO7IKbLT4KT8E3+Ej9yxk/R1/8vIeYDFxjGJfEY57jcxFwH4wPTrmJpOvw5lpdkmdIrzC
	HXgPkSiZo7pt4BHnkGALP
X-Received: by 2002:a05:7301:6787:b0:389:b843:d67d with SMTP id 5a478bee46e88-389fc804e23mr2865546eec.4.1797143477157;
        Sat, 12 Dec 2026 22:31:17 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm25165238eec.6.2026.12.12.22.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:31:16 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 6/8] mfd: bq257xx: Add support for Southchip SC8886S
Date: Sun, 13 Dec 2026 06:31:00 +0000
Message-ID: <20261213063102.1815983-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CADOC9A9oS45dPRraMxDZWtPi=DeH70de+cMdAhCSRQ2dc+usVA@mail.gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com> <20261210150003.853955-7-jerrysteve1101@gmail.com> <20261210163450.1573095-1-weihong.guan@gmail.com> <CADOC9A9oS45dPRraMxDZWtPi=DeH70de+cMdAhCSRQ2dc+usVA@mail.gmail.com>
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

Hi Jun,

On Sunday, 13 December 2026, Jun Yan wrote:
> I'm happy to add support for sc8886. Based on the datasheet,
> this should only require adding the chip definition and
> updating the dt-bindings on top of the existing sc8886s code.

Thanks for the datasheets and for going through the differences.

That explains why charging has been fine with "ti,bq25703a" here. This
laptop doesn't use the OTG output: no regulators node,
REGULATOR_BQ257XX isn't built, and EN_OTG (0x34 bit 12) reads clear.
So the OTG register mismatch doesn't bite us today, but a proper SC8886
entry would let us drop the bq25703a compatible.

I'll test it on the laptop when you post it.

Thanks,
Weihong
