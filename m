Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797442236;
	b=skU4/X2xnl9Z/faTXMbljkWwML1lt0p+i0R4vZDmUcO2Jp/Sf8nMO03PZlNDVJ8PlYRU
	 HAKqi8shC1xOl9tPJjD2nSlbRWl9toVs5ADlulohm5/hLeUUCvC6bzLxRqj1/8gz8vHhf
	 c2OAkC6xsMMo9XhbAUJDTVg6CjyHlnsdY7yJ3gnnMpnvABlBMtAjOFr3Ovdc1pyaLPCnd
	 7lDQCRFAwngcGCXfJ6p+0g/85u/1qCr71lLeNwlnsSiSqiTDOMJ/5fjYHsj3A3E9hmQCS
	 lImyLBGnKUZ1mnWAOqVulRnx19pw6Q4XCAMapsECN2gNYqSDZjnCWfBfY0vvfbiJLiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+bqB8Xze3bndpScpE1+nZODYAECsxAEXgjA7eU7T2Io=;
	b=36tC1RyHGDiG8iPjkOqlvynkq5zvqqWfP8amdpQ8tZHlQfNuqBi6+C/mumgr6P3EAaVd
	 Zrxgm+YqeSt2G++QXIEzcSZwnzbN8VXqjM6dQ9QwUkQyok6k5GFhXhg2/KSQAuX5DO62D
	 sPsTM0B9VwdtHzTQz/Uuiz+elBxj3AcaS+4uccpVtrxGEgzZqxvMDqIBiAWngs1BqvU7r
	 teQqTHcwpeRcths73LPPDfonDgrRZ3nWA5qBkhShOfGQtRgOJozXz6jKS9IPxfueiT999
	 ehD6amT2NcGc9LMSf9FTJ758bbOa4jcu1QexzYP8/Bl0lAa8bPoDiz3EXFs11BIsifQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HO3XaeOR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967CD606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 967CD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HO3XaeOR
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b7c4178744so9036277b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:30:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797442234; cv=none;
        d=google.com; s=arc-20260327;
        b=Q2iruXNAVFkd2dLChFsPJxeAMnNKYlXqG2jIsMw1OXfxpeJPwMeIH9iEwje3FiKWSs
         0aUKcKzE8W1jxSOYItL96+0mQAaW27j2XJnrisgm+9K8KPITOCAl19+/KkYtvSlvnMP2
         dhqaaa2UP3tRhwu79DxPkxsB8kNt92zL9689gFWmpeGQcm+oyWFIfZkLdNi+vqJSXy0n
         4WTPqPVtcGGHptZfbkNVeYMIiOERfSPvB5vwePNmzERMeLTZ5c9RVIrovOr4CLOhNCn5
         ee7nh+7MAnVHqWniHQwpybH84lsroosE+ok6elCMd8WLZZ8URkNMdTuk2lQQembAbePt
         3S1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+bqB8Xze3bndpScpE1+nZODYAECsxAEXgjA7eU7T2Io=;
        fh=TGcyEWmKZ8RB3JgblgJmxlBn9EgPsBcQQEPxVTHR3IQ=;
        b=oB/5dLmJHug9sPGkSLOnRV+zJesEewK97RvTlkSwOeVqBnFCJ3JLhxBfDzQ7asMZwL
         GJNcMYCNAqsMf/Nwu1kXBcN6YG5qyg7IA47naWxpQ6dTg1QyU1OMI3d5hmEt6325ytgh
         clbDoiabTMhsG/LVHgWfPTursyAz/mddrlkGzIMEkmFwb2wovTX/QTjgCOFAPNZV9X3D
         8B0ahf2xYdGukCgiQTMU6+adgfamWDlDEks1A86Hjm7xkhydu3X6YeZwH1Q1o5IF6CI5
         vQLiIUFyh8z2hAWMYnUIG/fygbnSXAXwZWNCNt7Qra1FPOMq440Px81ktmTFXw1Sg8Zl
         Ggiw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442234; x=1798047034; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+bqB8Xze3bndpScpE1+nZODYAECsxAEXgjA7eU7T2Io=;
        b=HO3XaeORy+kdMTW+b8II5k/P1kV0OvBlbs/ufBYNWkHcyCFvf9jRgt6wfrn3Hh6Tl8
         py5NtBgcgyvRby2IqtQIfMJjh2AJGvIQpLhye2TB/Noc2aqDd3DfOdDLhX1LPtwF5JgA
         Zvp32mPC/7107IqwOXJeQEMoX5vez9t0zpFXYyXFi2GlJX8Vy47yRYaamamzmsbfMIPr
         h/7jWg2hblefvUceVAZxE3Qz1+3v7cxISECrwEwI7bFsBZdqFzXrZnMyuPvoKeNNVfZK
         pC5x4P1AV8hXzjf//X7EeTj11GYmKNmANDch1nRtBu3928g1E0kijiF8v27nJRyqt/VX
         84yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442234; x=1798047034;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+bqB8Xze3bndpScpE1+nZODYAECsxAEXgjA7eU7T2Io=;
        b=VIWbgn/FhNrDbbNJpIcPXNS3KEq3jkfN1uB/QFM2RIfgNqmilQ/auqPJSE75BJWfWn
         Ge92zwpIdiYqpcJUmkjmSh7tlBnqopheQ20dyQ5WXxP7R/+xbl/MiZQvX3AkKh459+5i
         SCrmggCKmqSM8qm1LtfqJZsoq+irY9d1JoHSeu4Xj2m8Nxo7ysXt80HiTS1YZZOf+mUH
         PZ6APIDqf6MwI4sq3DWZ8hl4xk2p41rnqU/P9lIdicggeRU68CN/R6Shau1Zw8Qy4Vgj
         nIuYLP25D7mlC5h0hqkpW1Kg4qvVpkx1jYLg05N/kcFWooUkhZcVY+fXx+nW2uQQkgqw
         D1rA==
X-Forwarded-Encrypted: i=1; AL+hErEqYPw4vD3JUn5tDrAt/a5zvS/6g0o1+md/3+bJnsBlaMqkXjSqlyTdruBTXC5Qb5iMHtu2ebA8GqDi6eg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCdUl0CvooD84exFpq0wXXWAkjEzcFpRQE7ZHn8IUMcR5yDHoX
	zyWUVG7J3X2sC+A9ropAoWxCCSB0pIT4fv2oq0pDRcVh1daONr9lnA048aVqqRe0zp/9611ZFHe
	fV8LooxWJ8JtFrfYGaBZPTb9/UpjDIA0=
X-Gm-Gg: AZFdTZereyaiMmE3174mig+iNqRZl8OvuKLim0t5DCrYZpaKv3iLa+OKEy0Tg7YVoRQ
	0W0L0XFo4qmAHM8BL/yV8nCk3gmhHWX82dROQQK+vYg9l0SMDFBRitCICKDL4YJ4u8VrIAILhwS
	GGI1fqjE43QDSHYpSMosOhjIrrDryB1tSvldciUCpD6zgmf3J8WHSCGA0ESiOlb9l41k2INwa9g
	GenVodoAQ3YnLFb+ZQ2WSTQLeamKoWF5tGxw4/s6a1usbcWtluuJ4ef0GivAanPnO0uhaaKaBPQ
	JrZsj5nzEaz4268sQgxloCH6QVHy0ErJQpfBn2DqwOdWhjiFkmJg0FUBUHj84bkkZq9XRZLcoUL
	goX39jmDQI9oog8BOF0exY5nSbuensTG23Pjxk6NxHsnm62aWLFFqJZ5M2EY=
X-Received: by 2002:a05:690e:1348:b0:67d:ba77:6efa with SMTP id
 956f58d0204a3-680a5a7cfd2mr1059555d50.59.1797442234222; Wed, 16 Dec 2026
 09:30:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-mtk-ppe-mib-counting-v1-2-ed2b00f6ffc3@gmail.com> <179740248428.3136.3156921193530140172@kernel.org>
In-Reply-To: <179740248428.3136.3156921193530140172@kernel.org>
From: coderbri coderbri <coderbri@gmail.com>
Date: Wed, 16 Dec 2026 12:30:21 -0500
X-Gm-Features: Aa3M54pi_n_HEArMslXWjuQp8V9KIA_WN5OPNnGmZnSwCZhqeZiZSRBRenTyDkY
Message-ID: <CAMpyy8qYQtWjNthRKW0j+OqxT-r-nQkOBy1ZVou=J=mMfKZbdg@mail.gmail.com>
Subject: Re: [PATCH net-next 2/2] net: ethernet: mtk_eth_soc: set MIB counting
 before a PPE entry binds
To: netdev-bot+sashiko@kernel.org
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	daniel@makrotopia.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

> With this reordering, which ib1 does mtk_foe_entry_ib2() look at when it
> picks the ib2 word?

[...]

> Would it work to set MIB_CNT in entry's ib2 before the memcpy()?

Yes. With ib1 written after the bit, mtk_foe_entry_ib2() reads the
slot's previous ib1, and a type that puts ib2 elsewhere sends the bit
into another word. v2 sets the bit in the entry before the memcpy(), so
its offset comes from the new entry's type. That is also how MediaTek's
SDK driver stages it. Tested on MT7986: every freshly bound test flow
had the bit set in its ib2 and was counted.

v2:
https://lore.kernel.org/r/20261216-mtk-ppe-mib-counting-v2-0-9c013ce46845@gmail.com

pw-bot: cr
