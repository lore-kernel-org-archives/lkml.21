Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798485844;
	b=2qwMno/3tMPovL20fNpZE80A9cvbv2HS11ch+NEvFIpn5vo8nKSAqILWskthOzEmc6Re
	 IbHIL3liMqA5H3/jruWtAi5gbJG+QYEFjP8m4hTSykE01ndZJ3GZ5y3C4vdcMXUsA90uo
	 WfTQrZP0ghH7TXQ4DH63Ctsy8YyO/0JlMTuUMjrhFmyv8uEtHH41RF6b8UzzA/R+0olHt
	 AZu9vjwgE3QtsvXzwotxd8ld2QSPR2dCllewviIZQ6wnhvSeQYew8EOH5c4CYbWKdB8XZ
	 hfRJr7Zh6z0+an+xDdSF7wTBBuYjX4qxaSzH3MroNixdmHeNRaNjuo8aQoJ34DBumiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=;
	b=wfhm7bbfvQTn9qXt1BcNrSVu8H1rVDDrsVvULb1szWTSgUrElxBoD9pdULqMytDbS92Q
	 YYcd6K+M0+CVD342uJagf7xrCmCxxS0rvhDRkfts+8yFxvIJj55aqo0fVFGjlFld9N0NE
	 TmLypS71gPqErdFMJgWHscg6S1X0aYiGMbkEcW41FkZ8fFjmEmPIgRiPX5g03UjMSiepp
	 bdnGcEjMDYdy26lQ2mGbnYQnKk41ITV6xdFD0kfaJMRGeVBQDluxGqE0nFgEN0hUSBnZ3
	 QgY3taW48oD7WzzJyu2mXEfIYJFM2EkhFUOlNNaovaFzgThP1nnBkCg940zrEwJe3gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=H6VgmCto;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22BB606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B22BB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=H6VgmCto
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b92a98d179so29375477b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:24:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798485843; cv=none;
        d=google.com; s=arc-20260327;
        b=D4De58IgTDxzOxlZa0koWq6M9VVFqvo1LiTEMGPfi8DdNF1eoSLU8Wg/mr5eqKzkOE
         sudg5iD8ShADT+RqJmJUp04K+vOSyrMKSplls6nWpD2bOmCkY5bdFN76X95Dc8rSJW6n
         RPOHFnc6M+E6EcqczorHiTXD2v9x6nTwSufWExVj8g+Xmz5q2P7Zpnae3Z0GgKfH7kaP
         wsVClbkb2h0LHaz45pP1QMAYvfMJhhJELzE6A6vGv6jg4G2zQFvfiU15Dbfec3gAfccA
         BrnzYIiVr8w2VrXr873krH1lcTnGmLIzoFxphrfQCO1uOQGCUdZmj3myxDhSI75yGL5s
         Wd3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=;
        fh=E3NoOieZZgyMSgh9nh1MiZFgprtHsPOU6Ide6M2nqBQ=;
        b=hrvHb6c4sA/b+/W9YzcNVjvwO1MVr+HNx+weOQD2UKRFQ0wLVJMNEjhO0dcAtmefGm
         aNDJbVEDPqcsmcYHru4lI/w/RqTo7QzkYNJskJ+T64CIWNPOpFOwqUglSPSePoXowZGB
         Wc7sPZXGG9jcBrvzzTueZE9Et8L6NFkNVXJ9EUgWVo/Ea4XoxxBE/8GmpfA1OfMLkTFW
         C4MM8gFU13IrIxrFIdB4kATFohBLFyCx0YG8vHrViT2xQPiUiss/RF9mAlLfZ0r3QSnS
         cHhFiw01iX7Swqnc4NSQEAQ7zxqxNODQm8xhJGEWK0sy9HXOeXu4f1LI/bbb+hV/It++
         FieA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798485843; x=1799090643; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=;
        b=H6VgmCto1rTSn3FpFYDatiTq/TFSZFDUl94uPcyUSkDg4QWPbtk1QdHm0R44zvhb9M
         tSWmiS8Jqo0+rOEjEyM3E70wTeGp9/F/82seIiEkwZjrs8MvM5mdy/y7wRlVoClPO4aL
         9N77QhUH9Gyz0zllKmc58X60gS8qfxmelg3AkdpRb4ZO6bAFjZoAT28iJlEpW0BEZFzq
         MKHOqnej37W/kOOftkq/SzBrgf/QUv8sOOJvE6itBMHLqqmwppPSyks32AzkMsS90CvZ
         //5EYKZbD1uyADUCgdPANDWnqcf1oUIkxFeJbBfltuClnByGKHDAhFi08qlVtNim4piz
         tPug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798485843; x=1799090643;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=;
        b=HM9ILJ9+lrvyHxQ33l+GBkGd+zsqM2rQIPEb/q0nCcM0XV6CGD9YCj0RXa2sVHQ29A
         b/P8NlaHQGr0HnUq5OqWRpUzuiISTgXrqBZeA7n97gtzSn2ceow5HgZ9XP5Gnv81brKT
         1T/A6E8a02yzWMP/ivwLX47G2hib/YoiF7WDkwB7a2RZF4sOIXDPWcWMFC7yJVyvASff
         zFLPD9CQRAPAZ8n35fv5kQs59NyiPq9RXmKwbqU3lGsY//WsTZzjTR3DJh1+VET1rfDf
         MGg98BuYRyGdpAZGmdhOW+Bd1fRzd7M33IZY+WnAPsEgebvtnUaIACzlfGclTHSPNylk
         nZEQ==
X-Forwarded-Encrypted: i=1; AL+hErHXXejV3xAsHXfqPaG13bqzfQRwoJTnbilnmuCy/X+kRWdRQrNEFYQysMVCFnd4gy87U8ISKz69XHTJ2aY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkK1++HL9HUQKFehWfThhdfA6sk7Br5yCIseXyMsCtLXehBbAa
	n6k2lnmGyGyjO86yjw86nTxKl258MnLHPkTYnXGxV1Mz7iY2RAlWwYxde88OFqgXqxoWU7Eymf0
	gb4pNSom/rCg2aZtCPntXY92e3PUPaUOfMJzFhkKZ8g==
X-Gm-Gg: AZFdTZcwkcsjzOPROuvtOu7TNT9H6kn0qvjc2+P+HnwfyDqYCa1op5KkGazr9LQDG7p
	6ZODS2yOWSGW5uIVg4XSwdkWNqbJS60NJUMFc1efSLKvBdouFcdcoOmeCHYWg2USjqyEctetI68
	roj9lM7y0eUPGdJRaxBw1KULFPPbW3p1iPtrk6dshnm5A1CVsepfi8HBFrWUBcdM01ftaZa0qLB
	vQJL+MY7a8LVPnwbo1Ysx3u9rfxAAnBY99aiu6EVmcJ8G+82NKsoM6OPGhxgSjgMDHkS6axrKYi
	qfniZeEf5XKuECGC5sNYUYHIkMdPzXTLf5YM+duIM2m0+E7XOEQZ4Fb2FPZO7+B5aw2JzQCbyAi
	AqO/MkiPQNfLhaejanrN4YKUNWbK3xlMvxaju9iUiKrdeh9EQzIl9JpqnyqmmN8bbux6QkLJl92
	RO00C9yjiznGdEffASlkqLE1JciiSgIkr7n9Nj
X-Received: by 2002:a05:690c:ec8:b0:8b9:d6f:7344 with SMTP id
 00721157ae682-8b9193bc6e6mr47513937b3.100.1798485842804; Mon, 28 Dec 2026
 11:24:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797916149.git.gahing@gahingwoo.com> <19644a7d6b1f11f0012b357f27de168c117dc87c.1797916149.git.gahing@gahingwoo.com>
In-Reply-To: <19644a7d6b1f11f0012b357f27de168c117dc87c.1797916149.git.gahing@gahingwoo.com>
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 28 Dec 2026 15:23:26 -0400
X-Gm-Features: Aa3M54rzL2pOmHXShGbMzJwD5WjOLSeVWrDuLs2EEKX2UFh11H9uKoMT09W3h80
Message-ID: <CAPGwodqfA6Mszidym2qnpsL-BYqKJmaBkomLjZ-md4oNU-E+=w@mail.gmail.com>
Subject: Re: [PATCH v19 5/7] accel/rocket: add RK3576 NPU (RKNN) support
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
	robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
	zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
	ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
	sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
	shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
	alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
	jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 01:31, Jiaxing Hu <gahing@gahingwoo.com> wrote:
> Add the RK3576 NPU. Its PC_TASK_CON has a 16-bit task number, with
> pp_en, count_clear and last_layer_clear at BIT16, BIT17 and BIT18, as
> Chaoyi Chen confirmed:
>
>   https://lore.kernel.org/all/4f300b78-d96d-4d98-8819-dc292b0c9b97@rock-chips.com/
>
> Add it to rocket_registers.h as TASK_CON_RK3576, generated from Mesa's
> registers.xml, and use it on the RK3576. Count the cores in rocket_drv.c
> against the match table, not only the RK3588 compatible.
>
> Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
> Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

Assuming Tomeu is happy with the register being defined in this way
(will have to agree with Mesa):

Reviewed-by: Daniel Drake <ddrake@baylibre.com>
