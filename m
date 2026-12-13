Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.10.244.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154381;
	b=QGf7LxLR4vvqi8Q7J4eZP1wsFPGIHCwYsm4/B79yxhMuW7/zlQFGffq58+Oe4BKoVQtV
	 9n3iIcGzG5CMFTgSk4Ylm+mmLBseYMs5D60lLx3lpLI8lh7UhlYJ2/fqzMwiXPbqBem3l
	 W5v8SYmPxKUEwPe0wY2BsdBvvPyeL5Du1ZgengWzJdZnJiZIpx2yLvR2S3hvRtW7sx9dr
	 +OEsTrl+dCCNE6jlIiesNIVmLOG/BrTaZ4gRAspIdQKIGInx2lTHws+AlFOgJ/2pAytze
	 zGBElh7hA0i3Lz2ytFLJ+yOo39G6YLQIDgRERUiHU08xDAo/FBXdJ5iHtr6vy/ET0dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154381;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c5/CWjjneZzGQRIsEuoIbblvBpmReSrelp6SpLSHkdQ=;
	b=yl0sHxezc0BH0zrdRWO/1LckkpXQAC/BG/+VIJPCB1erPcIyFoyIV0FHFD2KoWdR8YCc
	 Cb9KFQKu7EC1/zRv5mlgiWlYhdskT+Y8uFQ9CLRuAcQSlRko6S/SsY9o5BsrF7WFKh2S9
	 4mz7QwLeYiiX55OfqrX9MNnSGuJdn8B3Dp7xm2po/XUfzUVALp0cvvuVLl1OZxZW6WKz7
	 F0PO6k4hrWgknbHFx1V1cysD9aK2G77QkTcGq+35YXupyTSiLroeFyUB7kcDFMZursZsK
	 eQ8172quhyZR8piz3krVBTMVWF1hiJGJ+eeIdjfsE0qyhHWY96lIfxCO6+6FlunW/sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=mUBQICyN;
	arc=none smtp.remote-ip=106.10.244.37
Received: from sonic311-20.consmr.mail.sg3.yahoo.com (sonic311-20.consmr.mail.sg3.yahoo.com [106.10.244.37])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB1DB606A33B
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB1DB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=mUBQICyN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797154378; bh=c5/CWjjneZzGQRIsEuoIbblvBpmReSrelp6SpLSHkdQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=mUBQICyNd2UvNi7z3vZJ8755zUA2jmU2tIgXaIBVc68Hi++oX8uTX5NflmtekzD4SSYTknIM6Jq
 BUo8pOq0n2oUoNsT/Yjk3cEhdAxib4V4fHgZZNSEur8onftMyVG1nFnQ//Fc7dI3TzmzsjpMQZNU6
 vxeeLLjcMll7h5xGHOBFrtJYZBS4MlkJ9Yg7oXZIY8Sn1wIYFICsOuxnm/GviVTpUWui1MCAg0LXF
 pbcdN97lTY1tgvC4I6BfoxeXfJ1Aa2BMNOMNqk+P1Y7Y64JEjU0JA5ZyeOUSFwPC7JKaV91GVSKOy
 HgVoacc5kpuaGjXHPsgb+fbGe3IWfNRhRRXQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797154378; bh=iiVggoawkcEN4iZJ2cjMUOySpstSZhFBRcxHGdvoKOK=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=kxSWYL/8njGT8n1PJuJdrG2WKJs
 OAcx12+SFfDy6Wrq4Wjou0z8V1UG06DIjuzJWBp/tnAww/6fmy7AROGk01NyQf4tvkTOJ0zsErQAG
 1M7D7LppgZS01MiaJQbP/HycjQg3+NToLVHEjbV2NIPLzjGXhBCGGlpdmBjc6328wq0MY+j6AJf4T
 WtW1+rkSUOn9dEGcX9AyjlmZgdsyrAJC9hQ59VbJelsvVPID6O8dmPz4SaqZnUZ4yvD8ugcJpm5Mo
 Y2R4pib4xOOOSROMgmlOgQ/VpbthiRkjgIJhQfvDv6HWWbAsdF2S3Tw9VI4xsetv7z71G1WFncfrf
 C6a7qpw==
X-YMail-OSG: N_Q2umYVM1ku9I2aTmj2KRZtFIHtd2hbz56eC7vGPwMNVvYboUFcf6HWvXCs6IF
 .ZdD_F488.3RtdffYr9BIJrD4JAwmc.XJzBZR6FjwwqYIt1KXedEDraL8bu3t67CaCPUgo7icGRp
 UbJ2W6iFohrtwGT_wOuyLAbDKKC6.ZY4CmoSwjQCJSUKQlqrnRcdihtS5WByUNpQE3gavAmHZlZt
 wn8Exeu3DtUQuoiM_kzaV4ZPPHhREPsN2WaQbaR8GG_Lc72JJbpS6c0ti8LSGgA6wrudeUHx87IE
 YTdjjNCmUCisEedKHGGSqX36VpjEw5F.7QButnlfuWQU9KiUdLpW1_wIrWz.wKlN5ADoi5TGm8EW
 8A9nQ0Xs3WBN6pi9UoG1lHtTw0ZQLZvRYvV3fFS_wieev_z_BlNihEN3tRM.hfnDeVGBXL6qZzKy
 g9yA1ClnNkcEWYeMzM_ReCg.u5C2w5nm7roVzuLO_Z9Gcjphdo_AqtgfUB30QXBczFcZddGG6bFB
 A_.ZMn0ykaSRClcqcuaZUCBU.zfwHd6pGJf5GV9p7hN8LRnby634JaasDVv2_p98xKnjDeunCkCy
 MuRVLZKrSOzv8pgUNAhA8pQ_JRA8EYT6O_GcO52Rh1EacWifsgSxVhYZEatdzwwPCdX8ftbX2240
 661P8EZntrzqjYdLtKTXoLw_o8P45WWPKPpX4wdMP57671xa4i6xmf33HKyXuQpDMQOqSUQdjjEr
 agu.DK25BfQBIUscnWtM4O5od8Z4brOHKHspAukPlrql6XxD47aMzpdrmCS6No4iFhp7.x0xSLrV
 qmSqLZDbUXsNkjPwJVFHvZ3xUkThzbrY1ud7N2zD7zdWqiIqkrlDpgd.Zv9Uu0.KeDfCY9RD_VZj
 .jgljvLPDijssc2NYX5zNet8kjkKJTHE6oi_vH6LXCDNu_dRyT9fIWQyLILbZQp8H06U8m59IstZ
 AH2kfAUaiuixDTyETMeXM4zmW3oyWO8XXO8tIzjk6Nj9CVOX_Yn.L1wC_LGBV9y67_nBh_33VxMh
 hA8ltlZBaEumWjJNWkZM3zCWw5gAxm2mtuW1aw5_smYbXqJ4fWfFYX0sk3NRu.9TDEZjeB5YuC69
 OmK2jD6YutUzQMhH1AV1FlqBBGTVnYG9g8zOYgciMYnLddX.oX4GkMh3Y.lQxgcJBYAJ.QKMHquD
 EhEQthHW.ykaGFxorh4QaOiRK0kJRIMxSu6FDnHqdwoSERD7VSsX0VeN_P4gf3tQeJf.4VUSxrqE
 Eo6Uhn18taPybGslyTSkdzPqAFXACtvcpuFrcYSOzxQh6SWHfz302IE8Qnt6P89ZM9bxniJoL8nd
 Fpw_bIEQVZXi1kty1qBVY_oXwhtbe6VMwAEqTYmIvUcox_JAu5nIV9TNBy0hNi6Ie1SpajDR7u39
 0Fxmxo4rk5nGQ3nGaaTdsIPbUpJkEmS7QDNwySIT7j1MMTGW1FrBQLVrxOtWusb3ufB9RjBCnzax
 TnFzyYM0af3be03Z6hne4ZhQ5KMP3n7HI70l.B4jzcmSGwhnG.Yja6Yw4EAiZE8cZhtEmHlz5Nn9
 ZJdebon2XwgCsF8m_wi2A42Pxk3xdfn2gsQ1ZllAxKNrNLIBcqw8GzdQtWprwQSnm7vrQEa9tl4S
 OV7ggNu7IaDr9f6A0Gv7jxWFv6TdezhOqSGLFZEgmqq935MZlkuvRvX8Qn8xzn6dBjKsCHDo0fwJ
 Ap4c5jyLjwu5T831a0a3D1WkMsV55VsUYma1HFBQLzPaD05RYOHFlH3bsQ_6OifvNE6NoJPK3uQ1
 ROe9pAG4IEgVFekUw6cqK4bORLtwPkskUM5OEuAie6GkpYWsz3H1KlxFQbbFjA369.p1W3G13MNo
 Sfona5yYkDQgfTunHM.2az3q.S7Bfh9t0QkoTFJCji5lvKg1WgLYyyCetJIG7YPYsht_i0mIfXty
 8rTpZsDACF08qVi_anTprDpzG_cWz.QJMFMRB7o7KlO_I6kERXc.DnVE6HAyAdJw3glkX._DN5Rf
 BpsZodPeJ8PZd4TuN2ITfgUjC3gnJQ.4TAD0eeqVuswSNevzGkp_hvav2me_gkPow_doyJCOpJlm
 N8xcRRDlwYOHba1whC_qBcm8ZSxpHdZj0qi5Shl.uQe0c.b5_alift8X530YFBfthZ14MfTpF_S.
 _Kx1Q6TFUdusI0wwSNp9ccg3VZwmc.1ccmvWmPBykJVCIML_NH0uwQCB9BJN02v719tVXF2DkupR
 QTXxtj2F39jS1s_bHWtRSmzJ2ZE898tAuY0bjVbubMUrfosxUrDWKDwTE_Q--
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: fe5749b5-0a25-4798-b233-ddcde517657a
Received: from sonic.gate.mail.ne1.yahoo.com by sonic311.consmr.mail.sg3.yahoo.com with HTTP; Sun, 13 Dec 2026 09:32:58 +0000
Received: by hermes--production-sg3-5ff9d6888d-46797 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 6a7df143e77738209e879f37c6d8986d;
          Sun, 13 Dec 2026 09:32:57 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v7 6/9] regulator: Add support for MediaTek MT6373 SPMI PMIC Regulators
Date: Sun, 13 Dec 2026 15:02:50 +0530
Message-ID: <20261213093255.1122251-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20251002090028.1796462-7-angelogioacchino.delregno@collabora.com>
References: <20251002090028.1796462-7-angelogioacchino.delregno@collabora.com>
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

Hi Angelo,

A question about the MT6363 and MT6373 regulator drivers before I send
anything, since the MT6373 one is yours and not merged yet.

On the OnePlus Pad (MT6983), the secure world keeps the CPU buck rails
of both PMICs to itself: the PMIF MPU blocks AP access to their
registers, and any read of them is a bus error. Both drivers register
every regulator in their table at probe, so the regulator core reads
the CPU bucks and the board dies before it gets anywhere.

What I carry for now, in both probe loops, is to register only the
regulators that have a node under the PMIC:

	np = of_get_child_by_name(dev->of_node, info->desc.of_match);
	if (!np)
		continue;
	of_node_put(np);

That works here, but it changes behaviour for boards that rely on
undescribed rails being registered and read back. Two questions:

1. Would you fold something like this into the next version of the
   MT6373 driver, or would you rather do it differently (a per-board
   list of secure-owned rails, for example)?
2. For mt6363-regulator.c, which is already in next: should I send the
   same change as a patch to Mark, or would you rather handle both
   drivers together?

Also, is the MT6373 regulator driver still planned? The last version I
found on the list is v7 from October 2025, and the MFD v12 doesn't
include it.

One small thing I noticed in the MFD v12: W=1 kernel-doc complains at
drivers/mfd/mtk-spmi-pmic.c:46, as the comment documents struct
mtk_spmi_pmic_irq_group but the struct is mtk_spmi_pmic_irq_grp.

I used an LLM-based coding assistant while debugging this.

Thanks,
Venkat
