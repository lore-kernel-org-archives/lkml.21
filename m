Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234417;
	b=hnxu8T1Y2m5ZdQ+wxRiwPB/snAge2TdyQHk495t87ug7wLYuG/i/8HhjNNTncQFFiFUy
	 11crP7DsGq7urv1hvnBLqpp+pVFoGWe18tOJCg++IB8SKoLLInxMC+0mz56upBSKkUmm1
	 T04LiHH7ZMzZ2mP1xkrMoFC3nSgi1UIezdykVdAjpf357OGY0/aYKbO6GfqJCMQiZjLeW
	 eyBfQubV2QTXWq0MTgnvc+zXpghL1ynjrtbkZ+GnSD3e48fAIkDWm9a4l/O/b6rskRZhM
	 8Xm0EJOar1OsfXBJpAIryz2BIIhmskjelh3rDS4cVxAB9lUX+Ce0nIoWRr6/b/NeTiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2YWNMSIisU6VqHQXYGeH+peVHcsTinhl2ze8QDKIRWw=;
	b=P31h8zkhhdPABYq0fJoAhdNjObv8B797h4SLk+tVxNrJABeXsmGYR8YnbF/LwuTphdRC
	 Hm4DiiwGIvws4EnlPAb9kKk1kdv802xKKFg8XietQoCdRoSWyg4Y3cRs0P7NW+s94J4ZZ
	 3ZWjoqY86Hap/yAYn8ECK3ffTYC972J4xiQ+ZTq4TB2oLKSsWLe7yVW42IbVRZLiepE98
	 sdiaRxjh59l6RqJCBnuW+C8ALwd3l5Pc3YF5DAmWnHdVQ3RuYUvQgt/kM3T6j5fwym7KH
	 yQ2dIgJf4gEBo/KVlxm9+7MHcUDYPKULtIcPKI8/bTT/ODsYQEsXiD7BC98H2gIdpZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeBX52cD;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C427606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C427606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeBX52cD
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-490d59c3edaso1747255f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234416; x=1797839216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2YWNMSIisU6VqHQXYGeH+peVHcsTinhl2ze8QDKIRWw=;
        b=ZeBX52cD19WyoovBO1/TZdkGgtdSfhH+Hmp62JvMatQbxVap5RHsmD9a+uB7pvtBIi
         UB4ajFKxh4I1FY472R32Tkg46olqMxBYwFilT4JekydHBtZsaVsSJks190MrR28Nk3xO
         n6EIdQy/MPNAuD6dOAYxH1kLr4m+sKJmpilocKnxlZ19lnrd0gtjuyNENY4LyqNQc/1L
         yFtYD9NEGRwWhE/E5tka0kvXsirBCPZ/O+PFixfLCtLl7n41xQO2ysgwL8K7g87vruz9
         jjfgCpo+JM7tgJl2tvg+p96w2wxOteW4tNu4zAfcJeYNGLLMi6PVRcai7hnyO73Ciis+
         /IlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234416; x=1797839216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2YWNMSIisU6VqHQXYGeH+peVHcsTinhl2ze8QDKIRWw=;
        b=bI5pJ0Dx0/kkuNRSQSCI+BBZopaXo0ZpqQU2HOuZURa4g2e68608KRjmu65H4Obgcm
         Yz4uaba2Fezt3tWHBszGhhNsHAvchABbQH5UQmDVV2BeCcsu3HYejrIA0Lg1InfAf6EE
         Y14Sgtvuo7UK4JEFaebf5Maiox4vK+qzl43YhZhsYYMCGv61l3HyY9PP/7iam03j2+E1
         XtmQuiIXNEAQ1HGjVBowjU5lne7Vr30W3g8G/u/VptVEc0G6JgaUctk+VhjRXuMQqoqf
         bft2hW3y3zzAKJkhZRnFy/+3lJIeYH19oDD+Fe1A651OvCJ7wufRvh56wVX5fW1runXm
         GMFA==
X-Forwarded-Encrypted: i=1; AL+hErFGRpx3ERWlKiMTNVYwQoBYQTQDQcYboHNLJman7v1SGopgYgeMHa4yv+9tqvopzRodWOu42gvnNN1pHKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmbNBcBZ/n+ytm9D7bmvFgGCiLUYsfR9teUJuKrjzeCnJrsQyv
	2IXFDEwIQXoo0G8pEVi4KtuOGd5VZhQT+2XdQ1dbC3JtJSLK6HwHJvB1
X-Gm-Gg: AZFdTZfKtRlnyalVtcWSM0T95hp5QRi3S5TbeIXYYLS+z5V5l2iHKx2YR0XgB8taraB
	tsVM1FuRs31GQEo29giqmmpVkEAUgneh1sfEbOI9XAitcU2WSC1AcL4UasJI2HWzfMYwyHccwub
	kIec8OX/+l8+yyHGavYP+OWizcXY51jPqnARh+Hgwz+2EDqyMrfo3gRZ537pXWERnrHQ4KNJRi7
	qMEtd8hXhMiK5JGBkWbovwMPU7a7rlKH/DcKqzZ4VXqC6zmEC1n+38ruoJJ+eRnhJKruvwfHTrm
	UPqtp7kY9wUO49CG2B15R0xpbCsq1czLubjTpO3phw2yLMewhTElfbtvxXaO5xzEejoDjwdFWZ9
	2t432BYRQKYwiStdZdXZlKRmWRlCFv8PUaqnA7LXxu3C+dLEszfEuKUNC8DQ7fFcaRbaQh3u4PD
	vrOfbqAjbHEc0Pdv0P+HpKODPVrVBttkJH/2O/eB4Sey/5OncOv9xqhl53DBRi4KlVePDwf4A+l
	UFFjJq5A3DPDp2irdHman5MhFUReCdvlF46mdUc/8LEGjdSIJoVLRr7QqKTqIJtJaM1TBLa5L0s
	3QjRQQnu4zVMCn1ui6NgnulQYtuW3L5nmrOT6KiHleXY+Gs2dAQylqxc4+BHx/jwYRk8hMg+G4p
	7sQ4q9g/S6M42w1Z0xhdciC6CBDPvPymsN+ZahgpDNRu+12U0bjVcdjCRnPUcakbAcR8HSkIeJQ
	GKxXLNeZQbjg85Tf8i
X-Received: by 2002:a05:6000:2995:20b0:4b2:1d92:211b with SMTP id ffacd0b85a97d-4e4b56192c9mr9157256f8f.17.1797234415594;
        Sun, 13 Dec 2026 23:46:55 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97cfsm8417955f8f.27.2026.12.13.23.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:46:55 -0800 (PST)
From: Navid Ghahremani <ghahramani.navid@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	krzk@kernel.org,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 04/24] dt-bindings: clock: Add ZTE ZX279128S CRM clock bindings
Date: Mon, 14 Dec 2026 07:46:54 +0000
Message-ID: <20261214074654.1277033-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <P2sItgLkRqGZa4OOeZAnJw@gmail.com>
References: <20261014072109.1759502-1-ghahramani.navid@gmail.com> <20261014072109.1759502-5-ghahramani.navid@gmail.com> <P2sItgLkRqGZa4OOeZAnJw@gmail.com>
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

Hi Stefan,

I tested the LSP0 timer2 resets on the H3600 with the v7.4-rc1
console-only RAM image. Timer2 is not used, and its control and load
registers read 0 and 0xffffffff. I wrote 0x22 and 0x12345678 into them
as markers, so a reset would show.

Clearing bit 3 at LSP0 offset 0x0c reset the register side: control
went back to 0 and load to 0xffffffff. Then I started the timer and
cleared bit 4. Control, load and enable kept their values, but the
counter went to 0xffffffff and stayed there until bit 4 was set again.

For comparison, clearing the timer work-clock gate, bit 1, froze the
current count and resumed from that count when re-enabled. It did not
reset it to 0xffffffff. So bits 3 and 4 look like two resets, one for
the registers and one for the counter, and not like two more clock
gates. All changed words were restored after the experiment.

I am still looking at the other unnamed LSP bits and will not give them
names until I know what they do. Once I know which reset bits belong to
which device, the lsp0crpm and lsp1crpm bindings get #reset-cells and
the reset IDs.

Best regards,
Navid
