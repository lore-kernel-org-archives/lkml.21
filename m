Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117252;
	b=r5v0BUhopBGOGNXURL6QTAuJMu4oxbf4x6ZccyoWdsZ9V+0xwpmtCHAZtgf0gd0uAHzv
	 jzX5Mxa+fP8wisS9aQ2YVlCGPvLENC6y65bYZHsOp/l7PjZe1/r+OpBFspPlTSZ5iGWQ7
	 KbELcySYwrdOffrtWfp3GCAIgJtCKW6Ywnc0H4vkMfNrwgtuYc7UQozWgx5tcg+kPPSv2
	 PD3eJ6RwZhSJkgMaEe294QpKrVC8aeUIjt89o/178PSWHgVyHSagd+1lGvLQ9HXSgrDtx
	 eRlfY2RWCqvsvYLN/fq8x+FzXFbtNRmCXeIcH9P5Igd8lwTBPKCt2JCUqVVSkHY/IPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117252;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Evc43kd4PZ9+M5QttfCLkkemqhWt5TbedMQdkmTYMMA=;
	b=1oogkefePLhNwbqtMMzWH41WIeUAjZegq6O1KKK33BpCRXCG97dE++E+CTiKnuvuD9ge
	 5WDktwE5RHHWW8kLyXHRE9g7GVaWvS6WOUJdwMIL1CD5U3r4WNOzJRCf+/HeZySoA/T5Z
	 OyjFj0BR6HjBOgbJ89SyXBSXm0X5QZKfUgpMPC3teNfppxcfu03XkonWAU9vkF9jyGgGr
	 aYrXFtatVz7Td67Liw8cPrU/xF0hltapklkgyId5rmkkIvFweR4vsDy4aPFGk22TFK30T
	 hEqDdo7IL+XTKC9mSBIa3ghf27kspjxxh6dWa8Fg9KIu0VdaqaiQCjC51VfFCzgx+Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E4C8606A33A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E4C8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so6946445b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:27:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117251; x=1796722051;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Evc43kd4PZ9+M5QttfCLkkemqhWt5TbedMQdkmTYMMA=;
        b=daYHN0S0CqOCRCAnf/h/YWntadoMsH55CCO+SoPC2aJnIyamSVNk96hoXvKbINDc0e
         4m4ZkoouO6KXe1mZFBl1I2r6hTgIQE/CJtL23yxR2r3BUsHiRE2UfLpMWZSlMYhKUokD
         CQdt6PTWWjtmAoTrS5G2ZtE6Jzo3S+zSP8JgCQOQTHFL9DbmebgrgPtx699XaDRbtNw3
         pcTxs8+2ROdrXYrQARAqsAKsJz71iHeSRcDSHpWbSd11mDMQ4GwKK8XB+bLvNCfc7d9e
         45pGpv6YTTpcjfDeGSWR6oi3O7jF6vGIWrpWutC3Zn8oL/4zZKN5PCKrgsXlfxkEQGU6
         l5WQ==
X-Forwarded-Encrypted: i=1; AL+hErFqksXg8J6d9SgNZ7v4rIUSfWybauWCuVevfgyQD/IatDfcVUNKhoH2fsi8hWo+aYtyGu7gk2D5H4OUlYc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1m3dxDKZrLh23DNMuGzlK0RKoxVFnefNX0XBNCMMWLMy4ohP3
	lESUez6NThtHn+1wFm0LF/O0fyyWulbJvYC0xiEDM68c6RE8c2C+UQ+UV/VQdd+q
X-Gm-Gg: AZFdTZeSsv9tRuo0pn5pS5P1JDeLkLkGubq9H8MTpfv0tjraU8aVWbDuf/lQxRmjfq2
	M0/ZIxJmV6s6q1lD8zns+4WIHERzAQf37HEpDSyw4Fkh6ycdvT5lF+3VCM7UwgZlQRaUmZYIhQH
	uD8yLju6GjBTiuNNssXDKMAEaylmU6DSBEPnLubwdH4PjYcZWc/PRDOk1J00pgunVpEMd1djZ5j
	nS16Ol3U6eF16+GNpUWTO1DVHuLvf6FBxUnUuNoI1dXBti64+FE5piBPYyFCd5ROvBs2yDBnCik
	OWsTcaw89Px06r242OtxjWqdZs4fwZw1rn31fRfqueuR4a6eP3TfQof3NKhQGfZogEboX3W9eYy
	VS/KikG7rKBtrRQJe3gpeyyi7gujQuY4lRLDHOVXPBKcUJqnEe4sIzDSdqO4JLy/3Dn5JEUX6yo
	1WVwngxg0iDEW5hNBeGqkUATzj6R5TmPFhTsDb1KrgXb7ogdOAOsG13j6AHUbxt9dU5JDCrHvku
	0kWMqFeA+D5LlKO3ZvqtFw53xyp0DrnObYYneq0+p2U0a/txfhWj746iWjx1DcmxqFhvDdzjZUm
	QemyEK4dn2HdPuYM2g5JqZ6V200+4GWYomDleqzS7lZ9WoIciIC/mf3FCQmNi+sFEepo70xhkXO
	/FQxDVxJACf2NJc3kXZmREQNjrAmAR6z/lH7hfA3PGq8=
X-Received: by 2002:a05:6a20:a126:b0:3e2:7a05:6bda with SMTP id adf61e73a8af0-4014d963fe0mr42280647637.43.1796117251491;
        Tue, 01 Dec 2026 01:27:31 -0800 (PST)
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com. [74.125.82.178])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cff4c1asm19554877a12.15.2026.12.01.01.27.28
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:27:31 -0800 (PST)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3282db206d3so408839eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:27:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG9dHCR6yrl5Nfc/+KdEdQ/gDLk53F3v5dUEeeyfFZ1IvNCVhHJD7PYwX9ukbwlCJcJbHNxePDMVRri0cI=@vger.kernel.org
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id
 5a478bee46e88-386a5d018c8mr29023332eec.37.1796117248103; Tue, 01 Dec 2026
 01:27:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-sf19a2890-mips-v3-0-1f808d38ab37@telaak.dev>
 <20261126-sf19a2890-mips-v3-1-1f808d38ab37@telaak.dev> <aw6Czj8lEWbt6bOE@alpha.franken.de>
In-Reply-To: <aw6Czj8lEWbt6bOE@alpha.franken.de>
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 1 Dec 2026 04:27:17 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ6wCWTVUdPeGuWGddjAQW_R9U7uXtpCcpUA6RHAQ+hkDw@mail.gmail.com>
X-Gm-Features: Aa3M54qTvtnjDnID6xQTKVSblUWyDhUJLT_R3s_iAGRrQDygypv1_XOEU1B-TzU
Message-ID: <CAPY4CJ6wCWTVUdPeGuWGddjAQW_R9U7uXtpCcpUA6RHAQ+hkDw@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] MIPS: Add support for Siflower MIPS SoCs
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Paul Burton <paulburton@kernel.org>, 
	Jiaxun Yang <jiaxun.yang@flygoat.com>, Chuanhong Guo <gch981213@gmail.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, linux-mips@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 01, 2026 at 09:18:22AM +0100, Thomas Bogendoerfer wrote:
> this looks like the same patch as in your clk patch set. It would be
> better to have it in just one of it... So how is your plan to get
> this merged ?

Brian suggested on the clk series [1] carrying MACH_SIFLOWER_MIPS as a
patch of its own, so that whichever tree takes it first can put it on
an immutable branch for the other. That is why it is in both.

I'd suggest it goes through the MIPS tree with the rest of this series,
which does not depend on the clk series, and I'll drop it from the clk
series. If the clk drivers are ready in the same cycle, an immutable
branch with just this patch would let the clk tree pull it.

[1] https://lore.kernel.org/all/179545199778.209212.13754058672210050271.b4-review@b4/

Thanks,
Joseph
