Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184961;
	b=aTNsLwRr6YuftQkYX/9PQLLF0Irw6JgWwExmH3WkqzQgMj8iw35S48MGwxCIFkFl/g91
	 b3jEcRBEb0aD4YtXqD3Znovoz/Rbf1bMnEpQPognXCZw4v+Tit1ULzh0Xo5hpqVfNPZOD
	 Dwgj4h84PyPzxBcZKfZ0VkNknXDwBTM9vjKVL2qBkJ4FjigHgoICp8Wqcr1iTYoM+h5Ot
	 EcRf8GLJmasL3d02kZhW20xF1XwO8hGRtIM2TraoFdSWrpC0qzwvKZ6BQl+34Z7XuJslI
	 aNYcacW6pTlP5blMb43D3OMeHg8HkWals73XpwgLPhhUSfiZZvi3D8YN9AK5dwwe0qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KVIuH0j+U5MruzWUsyT4Ku3W/P377XKHbICOU1JvJls=;
	b=WxX783Oo2QgkfHAz6zJmIx227nFloSyjGwgrgYJozFqGUg6js6XTIulnr46SpwRe0xSK
	 oanoVeF2Ming9LSIZ7YEbrhd3vA2KoJwNn2IGQxDIkem8Jrn05gE/zKLTGccbxDjNjExl
	 R/AQq//WGB0D0jsFkcnVpjHuR22zMML6cO4qMdE5cvups68NKSFj8qEMOm3oWKiWMaHgx
	 FZRIiKGBqtZ365FpRb4cx7dY/XORCbOpIn5VIF836R0gqkJimeZMVz0FcU9WlCsAtaWs8
	 EYFoGa3SVJA31rtFoi+MWUKK1CDz1X/dtGLSjFdsvHtgBhaZYoUxISA2jpNaZMDvXhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=coIiOShh;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72B6606A334
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D72B6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=coIiOShh
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f02ee04378so97245375ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796184959; x=1796789759; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KVIuH0j+U5MruzWUsyT4Ku3W/P377XKHbICOU1JvJls=;
        b=coIiOShhCDUZeBru7+82DWrngYpweFhSHsypZb67IWj0sraUOegiS/TrLSBGW9SQo5
         hhZblg6lJeHgs7sdbXsK9UZvV9KgKKvKJW1PesaambYh2GR2H2N+5EDuanju7IuNOyPp
         oBAbpKvVCknaJUE9uE2CGKzuv2FiYIOcycnig=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184959; x=1796789759;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KVIuH0j+U5MruzWUsyT4Ku3W/P377XKHbICOU1JvJls=;
        b=lwIIW7mx9DtKhOS82nKgGY5vZrkFH5zUCyoP1NSc9LXx/QF2PVxRjt9rW8npLvlzgx
         Rw+h0gQOkIKepXOVFKcQnze8p4PFDv1JwI8vUAWBUb4Z4+huatMVOLzYAMINxldaCjJM
         RGYY4KoC5KTuYf436GSE5zBy1bUb/CPNS84/Oqeklgs15aggilAZWaVecvi2+fHa3JKE
         G54efrwXzV8yMrBtfw+mnUAX4owTYUtg41GaRRdYtCMz6xEjpjWPLLgSd4KwbZs1FL3a
         oeiQH4uQs6E/a3iZNwzt1dZciOqN0AxDrSh9VLoCqQltfvMcjgN0t3mVuLVVARsTNxa6
         LFbg==
X-Forwarded-Encrypted: i=1; AL+hErEuuoLi1tRKdqpMnyMkxeNKj+DBZ2VBLVAHLoUH1Fb+Z3RyIh9rWghMtIgFuOKt7XHn14gqWO8DpyNbSto=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MZqb1F7Ucn39OrmxrZomeeiHozDN5PamUPkm72Jp9/G0jMHqa
	G18Jw0a5R4B/P5DTGLXOWFBHydlMpXPmQFm8RHruY2NIeUu1rJZoGs5C/TfLYvU7+Ru10+R5cwz
	CQ/g=
X-Gm-Gg: AZFdTZfZyTvCBTLPPxhJEr7w/RRcgNIGhD+QT+1H8ryTalt05zKp55g0o5Gmhv+aSPc
	kOEMptrduoPJWeYpAEwRMMa3oZs2cvFfaQGiMCQT8rktrYvXHjg5ol7jZxVnp5DJmzG1V8EErGN
	Q7ijYlElI4BACOWXGVjBTG1FByGPnTG0MgBxDDDo0Y8oeyxA2/OCudL9odqHHTIQPEMQCBtdNP2
	pbdJyup/s3KX3P8v/MMRAHLxIzRG6fDD7qsKM9ydxTmuMI2cQLEAunA85/YK2EcJOwFLWc7LcDQ
	HMsnXK5s/WtJz6vSqAH0eUrNXoteFy1RwJjKKkXkjalUYbZAxvWaXK8TqFqOUPP4uOuD8d3NqVw
	XYIQDp8q7Ifu5lR5kmVQLceySbfaqYQWg0w4B2EHAP0GB2JvIWVEinp7QGP3i1UNdstx6wwHLpf
	Dc3xDEg3sb8UW4TvqgVeOS6HHVv3xqfJ4wAYi2KKqip265Vvl6N2Ej5muA11KEtVMottU4lMpta
	iGPWPKGRDJS123EVM3eVfpMtPsr1IB2SacBGn0jYXLdcTP8T5cnipBG0BVD+pNzr/+tq+wx1eZx
	YcZyCAYE3Btl0hhZig5H/sViqI3QtqVssKpRrtt76nvaLF0XmvO/fNkTL+VizKDgXXkn1m+Gm35
	eVObTDtyZhCE=
X-Received: by 2002:a17:902:e88d:b0:2ed:916:2a98 with SMTP id d9443c01a7336-2f03f23e4bcmr437587255ad.45.1796184959059;
        Tue, 01 Dec 2026 20:15:59 -0800 (PST)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com. [74.125.82.182])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1542d2db2sm35921855ad.36.2026.12.01.20.15.57
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:15:58 -0800 (PST)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so358377eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:15:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFRkNkDFSjcFDZR18CnWCzxy+F/ntouPdep1L6xzi6zyR58xqrUrMnkB46iI1HMAbL9+yn5dXwMSL8SbPQ=@vger.kernel.org
X-Received: by 2002:a05:7301:923:b0:36a:1709:458 with SMTP id
 5a478bee46e88-3856f859121mr41729196eec.27.1796184956334; Tue, 01 Dec 2026
 20:15:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201112523.643035-1-jason-jh.lin@mediatek.com>
In-Reply-To: <20261201112523.643035-1-jason-jh.lin@mediatek.com>
From: Fei Shao <fshao@chromium.org>
Date: Wed, 2 Dec 2026 12:15:18 +0800
X-Gmail-Original-Message-ID: <CAC=S1njmYg27DqJ3VkhSHUN8gGG+jz0USqqYLfM=X=JKTw0dGA@mail.gmail.com>
X-Gm-Features: Aa3M54oB3SNvRWXVxMB1wJWw_QSZJdD9KZvUHLWHP-KyCJv0ZbljXelYq5XMSQs
Message-ID: <CAC=S1njmYg27DqJ3VkhSHUN8gGG+jz0USqqYLfM=X=JKTw0dGA@mail.gmail.com>
Subject: Re: [PATCH 1/1] soc: mediatek: mtk-cmdq: Fold the PA low half in
 write_pa helpers
To: Jason-JH Lin <jason-jh.lin@mediatek.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Paul-PL Chen <paul-pl.chen@mediatek.com>, Zi-Hao Huang <zi-hao.huang@mediatek.com>, 
	Olivia Wen <olivia.wen@mediatek.com>, Chen-yu Tsai <wenst@chromium.org>, 
	Project_Global_Chrome_Upstream_Group@mediatek.com, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 7:25=E2=80=AFPM Jason-JH Lin <jason-jh.lin@mediatek.=
com> wrote:
>
> From: Jason-jh Lin <jason-jh.lin@mediatek.com>
>
> cmdq_pkt_write_pa() and cmdq_pkt_write_mask_pa() build the WRITE_S
> target address as SPR << 16 | (arg & ~BIT(1)), but only load the SPR
> with CMDQ_ADDR_HIGH(pa_base) and pass only the register offset as the
> WRITE_S argument. When pa_base is not 64K aligned, its low 16 bits are
> lost and the write lands at (pa_base & ~0xffff) + offset, while the
> packet still runs to EOC without error.
>
> Fold pa_base + offset into both halves, so the SPR gets
> CMDQ_ADDR_HIGH(pa_base + offset) and the WRITE_S argument gets
> CMDQ_ADDR_LOW(pa_base + offset).
>
> Fixes: 40dc5bbad63b ("soc: mediatek: mtk-cmdq: Extend cmdq_pkt_write API =
for SoCs without subsys ID")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jason-jh Lin <jason-jh.lin@mediatek.com>
> ---
>  drivers/soc/mediatek/mtk-cmdq-helper.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)

Reviewed-by: Fei Shao <fshao@chromium.org>
