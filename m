Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138553;
	b=gB/uQ8RSNMtJL2Bih0AnlbPYhlvI4f1oCIzqMUKy2e60ckYnLvwNjKRthOonO9P/hnd/
	 2TnPUSwksKRRA87rzzOAeBUyQ3aT4rhsT+zvCjUlfr2b2R4Rr9WfQ4MkkAeQ8yCK3sWyZ
	 r0TTGlXLv7ft3BlWD5c+1wVrFt6BJfzyECSURdn9bG/m2GAMzoqoht/8MgZk722LSux82
	 lrWYkkl93NS6QENaKGBGDUEjpJ1d5delUsTJJWMthNo/KdlZFovAF7L10k8ETxr7xeMTL
	 tNgHKaKlNwVk2PjkQU8N03Lgn6BTYudY2V1P30SwEzCfyCOIT2oX+EXSiTW7kswcn5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138553;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+Zn++mrrq91JvSeYzaGTyY6PksngOCof8ydp2fgFTyk=;
	b=YBQu/DrHkbIv3xATZHUMYFwezrKsf0tz/Mzy89EBROWKe6TuyMuZK1T5myQMyNBa3yWm
	 BJ3yNwPjVa4m0yHR1m5xtPrag2w7EjBow6FJJ55Icb+6Y08uFgsQ+16y0+TORobVP63P9
	 MABZWivv4dRKR+2zv/5mWhN7oqIK1Tvg+9JQb2ZPbOKR38mEyT4VC9q0MfpXKsXVk6Bnb
	 pc5Bf+2TvH9a7KQR10zQa4kwHJhs/qgvOJ9wF/e0f2pHSzJlJ2WoSzIdgsRYDOcdjH76N
	 5YsVsqnHfSSU64ZtDaXH3/ozag7RNmOI76yuin7VxHDOecsmHGptHWqrn8lrdKlwIDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=i0HDaIFm;
	arc=none smtp.remote-ip=79.135.106.121
Received: from mail-106121.protonmail.ch (mail-106121.protonmail.ch [79.135.106.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D08606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39D08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=i0HDaIFm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796138543; x=1796397743;
	bh=+Zn++mrrq91JvSeYzaGTyY6PksngOCof8ydp2fgFTyk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=i0HDaIFm5z44m+e2l7tvco6nALQMs88985PfD+V4vwVW5aeuJrCPPuOOiPYem547D
	 9UHBZ+k5p4DbAuLw5kvoQL5rDam9KZZJnHB2eY4S94cK9yn4RCaSvldcgcNF4xtg76
	 iJe0bviiTqnMb8TKDKPR7mJSdcV8z4meBPMQiAtS6n9OA4xhkR3383H7patx6mWoi2
	 dPw5rzhgUpcZgLu7aJ/VevwFMmkiuGJ11SDTQFV3PZ3qOItE2vewQIpcPhqiM5GpmO
	 y8Pn9XB/YQxYZYHGwzMqPTlM+J/Rhbb8rgtVxNlatfrpVPDjDzZlA67I1FtDxVqT0N
	 OVU5YM42T+p/A==
Date: Tue, 01 Dec 2026 15:22:18 +0000
To: Jason-JH Lin <jason-jh.lin@mediatek.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Matthias Brugger <matthias.bgg@gmail.com>, Project_Global_Chrome_Upstream_Group@mediatek.com, Jassi Brar <jassisinghbrar@gmail.com>, linux-kernel@vger.kernel.org, Zi-Hao Huang <zi-hao.huang@mediatek.com>, Olivia Wen <olivia.wen@mediatek.com>, Paul-PL Chen <paul-pl.chen@mediatek.com>, linux-mediatek@lists.infradead.org, stable@vger.kernel.org, Chen-yu Tsai <wenst@chromium.org>, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/1] soc: mediatek: mtk-cmdq: Fold the PA low half in write_pa helpers
Message-ID: <hwOiSB3BdSJBZKrhT0G5pSjdztGu_UV8Oc-Klj2MGbY0P7lK1rnl_SRYPbX2qe_Xdhcrm7JOW1haqXfae21RpSqSgPkph_0fipl-AsMjnZ8=@protonmail.com>
In-Reply-To: <20261201112523.643035-1-jason-jh.lin@mediatek.com>
References: <20261201112523.643035-1-jason-jh.lin@mediatek.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 48b63bd819e16d072e039aa0fb3d798114ce2a05
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

On Tuesday, December 1st, 2026 at 1:25 PM, Jason-JH Lin <jason-jh.lin@media=
tek.com> wrote:

> From: Jason-jh Lin <jason-jh.lin@mediatek.com>
>=20
> cmdq_pkt_write_pa() and cmdq_pkt_write_mask_pa() build the WRITE_S
> target address as SPR << 16 | (arg & ~BIT(1)), but only load the SPR
> with CMDQ_ADDR_HIGH(pa_base) and pass only the register offset as the
> WRITE_S argument. When pa_base is not 64K aligned, its low 16 bits are
> lost and the write lands at (pa_base & ~0xffff) + offset, while the
> packet still runs to EOC without error.
>=20
> Fold pa_base + offset into both halves, so the SPR gets
> CMDQ_ADDR_HIGH(pa_base + offset) and the WRITE_S argument gets
> CMDQ_ADDR_LOW(pa_base + offset).
>=20
> Fixes: 40dc5bbad63b ("soc: mediatek: mtk-cmdq: Extend cmdq_pkt_write API =
for SoCs without subsys ID")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jason-jh Lin <jason-jh.lin@mediatek.com>
> ---

Reviewed-by: Roman Vivchar <rva333@protonmail.com>

Best regards,
Roman
