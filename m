Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797218058;
	b=DMBI6dZrPnCV+VB4A9/uVAWDP0SVR9KCJHOGf+rmW16eDrJ56+uqDrnDKBJ20XJGdyH9
	 GQGByg2qAsoUeSmTh6i9DlCt0I4P0d3/JjXWg2Jkwz+jfBuH6ed+NetAlUUp2q6AQ8qCL
	 4/A+Ii4fIGeW+RZxaUMgJ6QDnCnXS2UPk82UjKoVecoQZ2NFiRSCU+wL/Qew1G7aZx3P9
	 zJDpJNi2J8kFhWWIVZD8S/U6+ppEpSXFawPeyxz71vtW7ZVsoRckFy9nayrOfIHbFz2nd
	 4a5CBaOSoV+B/lU7pNmtt9cn53CvAD0jRrkYS2fO1wYmzQsKtg/+MvQ9PRP3Q76OR0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218058;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jvlKUono23jKK8C+TMEfUNEFTkPCnyOMxJNzlAD0FEI=;
	b=LW5GmR32Zf8WpsrYhyoLu7JkDyZmL/8ObvMnO4Lr5iyARP0xSOlhnI0GmS+O+GtKqjuK
	 eW24ZuYAeWI1Q/dOcnUHnEg4b2qGEadA2byvT5ByK+g6NcryGriz8R5sW0KxEgoUSCFGz
	 tSWn6iEI8//KrkzGv613incRYmuPkXtpmdXJE6TZoRgTFOu8UlIWvoIZOS/ei3ElVXdz0
	 TdboWUOf+9tCTa2smzBdC48Tw72nG5w/PomAUdS275ySy1J/BmJajz3pe+oHlKz1kM8+K
	 MRpUNHbGmgJnMjrvelA+qVZRZ14Jzu1lnsKdHk/biDrXCTNXaIjypQMT3A3bwQdEuMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l1rm9Obf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bEgfaAJT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1823F606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1823F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l1rm9Obf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bEgfaAJT
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE01FK03896138
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:14:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jvlKUono23jKK8C+TMEfUNEFTkPCnyOMxJNzlAD0FEI=; b=l1rm9Obf6nhPmkkb
	cw9hriSnzhpQCNtBv74bVSrXKkYA1qUel5DfmXDCosj0oV0AvAMBZIDtCG5Xu7WG
	FnDSHSgOCZcyW4SeVr5ghR1n0kZ66ikIaug+k3CQ2ddQaMurYMlEGDl7gi8zpyxy
	BQMoizbP9EkF/fCayLxjuQAmYdFuG6oGSjm0dcdbB0abOAMsdwv3q7sFNCp1HMN8
	b24jmQIMNjQ6sjGPSeBkMlq+a7qVSajBBzYiBu0t1g//sSom5QcsoXm5k7ezuDRd
	G61e3phqZ7i7v+5CW6gkxung5ztvx7tBFrehkISpntz0m26slSTjqoa4ea1Zhw5F
	GH8/Sg==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkv56f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:14:15 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-6803d3bdd31so4389836d50.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:14:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797218055; cv=none;
        d=google.com; s=arc-20260327;
        b=hY4RRcl948fg90ID5wgKGjoyAPZ3j/a19SP6bHzgeJYmcakF6ljnMVHySimuRsY0NZ
         HIPONBktVgzxI2mPGo5/Qcj4h/R39zuKyW9UDWSWB7CC9zmFz96a6A/cZD8tRpaiqhUK
         t/Pk3pyHlnbhN/eJwqzMof3OwzxcoIa9KCcBWLYoGsnjbDVl0HcgNMblx3t7GBNpDJge
         6pCLz7zJ0c2BXaOotEwt5qkxSmMJd/QjQYQxb/nRbfarUjSW78s9PQgJYHw3A/gQJlM0
         d4QJk03iHmJxgG+2t1W7aLKO2SsC3JiwYsGau8wrj7JMpyFzg5sX+cTnutJMiCxU0Vef
         lVLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jvlKUono23jKK8C+TMEfUNEFTkPCnyOMxJNzlAD0FEI=;
        fh=tDasO+FgZb7tsZolqTyskgttn+4vBUXtaKg4AviSMJU=;
        b=iynio1cb9vo/XMObMpu+UhMp4ZTNHF4mCwTiC6sDrVqGhpZ+WVj5w46zT40BJVrQlc
         LvNQ4VOPaWp9+296Cn0WnfYZc6EASVx0B9wFKDv8qFMeBb63M0PPIcxqfDWX8jVov2xR
         g2wmbxhxIz90y3wWFBfY7sOZPbfVIR/0Dkh3Gj2gESGfyZ8MFau5/8MUAU5BTUMkycRY
         IKFayrNnDiZ+TIPSYDAPBTAuZIuIlWvJPEunmZKZP9vIa5ym0Vof1Zhamav+4woN+zYJ
         yhakow4Iq+4d87P3cx9J0Y/HDesoJS4nJ9/iu9dwlIUM4FE9KCgDTHMaT2yJWXwbCkTW
         Jzsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797218055; x=1797822855; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jvlKUono23jKK8C+TMEfUNEFTkPCnyOMxJNzlAD0FEI=;
        b=bEgfaAJToPmA/CXPQ1Gq2/IUTPvRirgGl9oKtTs4qLEuoAoZuzH77eOxIEGb+IdE4s
         dpinRMRg05YvLFLDkW/+Wp3FVVEBTMSbG+VaLRuFjjrEG6f4RPlNmcF8DiTMQJxhoPZY
         7kxOVkT4KozrPjnTwx6wTkureIGTsWpQcB4/wmBtBrq4L1HXUe/8WBn7YuFMT0zEqxe7
         +TyhoLQ6pBO49/UyeZsXIwv0gN0j1sEOHJU2FGHDVYISvlvQPL0nOsxk5M6HxWwRUpbD
         X6rBApg9tTCdtahfe28xmYBzGnXoDXgpvf+odSj1m48Fj36ZdV0fmQ1rkt6+tsCNoIA1
         ZdQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797218055; x=1797822855;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jvlKUono23jKK8C+TMEfUNEFTkPCnyOMxJNzlAD0FEI=;
        b=ddMacZsa74UexAiK5KgwVX3osTj5Ryz6y1L117LTJnOTJwlGmoKaciyVRdpYSXzOYb
         mfpV8s8ONZcFDa+wgApJJppIV96qCqhiye1ERtT8ryaKhlN28Hhm6/KDhQr0P+JHOAJh
         R8lur4RLQRQ/1CAXqg8ZaWm2v1lYIrwF49ZVd+WUfEgUm3SRdyIg4cOXGn+r+L3tLBJP
         go91dpxg/quvBv2RrB9mxjDSqvTbEHXFMiDx5teYpehf1IjaIChIQN9ECYyFRADhyEXB
         RRRXGHRMh9nSLajB+A2XUyt6WV22M3XwDLwHmxxJjbAnPqA6yxanvm96XsTfMyzV7tqG
         DnKw==
X-Forwarded-Encrypted: i=1; AL+hErFOiej6Hp8xxMqaH+bePF36zKJtz+RGlmYag0L5R8SDFCPC5gs4e1AD3Cb/Ciz/Uw6LvaIjEldhIfcZKtE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRs+RhDRwxIgdF4zYec0uG/WJuFHvPvWhVf5V2AAWBOI2Jpms8
	NMKLuvCPyqvgOLP6Yhsi6qPDksOO8ebXzJBDyd99mXe0AOiknX+8AadKrrNP4rs846NARriKCfG
	7+CSR1QCwe9CHw4YkfSZWNWPOi5906qGggu1tQhQNm9MqUAsS6PmMNZApFZFd8j+gvhVlokviz4
	KEXGKShtoaS7ZvTwMcH1jgujQ6um+ziabbL6/Rtusd2Fc0E+BhnvO8
X-Gm-Gg: AZFdTZeHTnXxF1N9fsEqK+mr59FFnGSzkW/MzYHvTRwlhx6CEZYO8BlAzNA/VAqiU0F
	2CR5obYqDXq24ShQS9SaYt1G3I4nu/1acEM6YhTBKLyi+NKj8UT8tx3aUZtVyqKr2ykkhv8I38Y
	phWHkC+Joz+reXtBxnv+dqTkAV1/SymlyJFJR9HSMItgNh8Xrdwq8gBrKfeg==
X-Received: by 2002:a05:690e:1907:b0:67d:e499:b287 with SMTP id 956f58d0204a3-68067dc8439mr2129257d50.22.1797218055211;
        Sun, 13 Dec 2026 19:14:15 -0800 (PST)
X-Received: by 2002:a05:690e:1907:b0:67d:e499:b287 with SMTP id
 956f58d0204a3-68067dc8439mr2129242d50.22.1797218054555; Sun, 13 Dec 2026
 19:14:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com>
 <20261211-safety_fix-v3-1-b083bfdba935@oss.qualcomm.com> <sashiko-outbox-265207@kernel.org>
In-Reply-To: <sashiko-outbox-265207@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:14:03 +0800
X-Gm-Features: Aa3M54ro8H2zQdydLgiuvcPOSCiwViaWZYHYQtiqJUvjiVqYBftcLoB6mG2F774
Message-ID: <CAPTcHHQN6JGqsBzUo+WTsCCTBDQY4FnkQJmePpCHnu6+uX8JUw@mail.gmail.com>
Subject: Re: [PATCH net v3 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxMSBTYWx0ZWRfXwzaEXrnIwNX0
 8igcPpD9X905xkvt5To9ob+YBu/Af8f7qOpBoCt5fXB1zj6UuNk1X6so6rc5ca6XJ0WHEs4XGFc
 O1KE91yOws7FR7NvS0UKrgMoxf7pygc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxMSBTYWx0ZWRfXylVrGGoHrCup
 BNLdNe2xdpsHFY7sFDHRruNxuqj/+MfCNSoJSGyM3UAAuXhpTJY3Os8oTLh2Wo12qlNIwxaYJID
 o3v9pY3yS2PIcJTRkWIVu/lvtbxYcbLOBkmDYgYw2YfjIk291SCQJsUBHgOEKPwEIxJiQ3tPzL9
 sM091Fxpf0hOn37t0FJr5p4XlFPPNmpWfirzzSAphylFK+bStnYsKi7xRhl7psHCnwkMl+GrMF9
 cuQYpX4wVdg5tmOW/kZEQnNrkPUEqYuv1sEkCUbMIPD2oh2JTAAtOrNQ028O5C9n70LeSmDsPY2
 UGfVs6mU9tfWKJvA25HY9P+UnPvdcHrdIbuDg3QHL1uD09oipsbnZzUjVY3YM7E/A0SxRNKYh2n
 P63WXLCEDEHCaUeuh3WuFrg5l9KpPpLm/qpyF5i8hgeHHEcBLhqgbjVF+SaAQJrHPC2a/c5OeZo
 v8PmZAlB/RL8Y/XtmCQ==
X-Proofpoint-GUID: r79VAcnaCq3zm3l1DldWgmecvQfsjqG7
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1f5f07 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=bAGYG0Omf3XJt7FE5RYA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-ORIG-GUID: r79VAcnaCq3zm3l1DldWgmecvQfsjqG7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-13_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140011

On Sat, Dec 12, 2026 at 4:21=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] stmmac: qcom-ethqos misuses fix_soc_reset and internal
>   stmmac_do_callback()
> --
>
> commit d337172e9daa426033673cdc74d549e8354838ac
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
>
> This commit registers a fix_soc_reset callback in dwmac-qcom-ethqos that
> enables SGMII TX-to-RX loopback and the functional clock before invoking
> the DMA soft reset.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/=
drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d24509a4b4d7f..dbd3b53b31c88 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -632,6 +632,22 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_p=
riv,
> >       ethqos_pcs_set_inband(ethqos, interface =3D=3D PHY_INTERFACE_MODE=
_SGMII);
> >  }
> >
> > +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGM=
II
> > + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g.=
 after
> > + * a safety error brings the link down). Without this loopback, the DM=
A
> > + * reset bit never auto-clears and the reset times out.
> > + */
> > +static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
> > +     ethqos_set_func_clk_en(ethqos);
> > +
> > +     return stmmac_do_callback(priv, dma, reset, priv->ioaddr);
> > +}
>
> [Severity: Low]
> As reported by Mohd Ayaan Anwar on v1 [1], should a glue driver override
> plat_dat->fix_soc_reset and invoke the core-internal stmmac_do_callback()
> macro here?
>
> No other stmmac glue driver calls stmmac_do_callback() or reaches into
> priv->hw->dma.  The existing fix_soc_reset users (imx_dwmac_mx93_reset()
> and loongson_dwmac_fix_reset()) replace the DMA reset sequence itself for
> custom delays or register writes, whereas qcom_ethqos_dma_reset() only ru=
ns
> pre-reset helpers before delegating back to the default reset.
>
> Instead of repurposing fix_soc_reset, could this use a dedicated pre-rese=
t
> hook in stmmac core or another agreed callback?  Note that moving loopbac=
k
> setup strictly into qcom_ethqos_serdes_powerup() would miss paths like
> stmmac_change_mtu() that call stmmac_reset() without serdes_powerup().
>
Previously I replied in version 2: the fix_soc_reset is aimed to be
used when SoC has its specific dma reset sequence, same for qcom
DWMAC4 SoC, this can be considered as the specific DMA reset sequenc
as well, so reusing fix_soc_reset is reasonable as well per my
understanding.
Here I have a double think for this comment, this suggestion is also
fine, define a pre-reset hook in plat_stmmacenet_data struct, and
assign a callback in glue driver (based on needs), then in
stmmac_reset(), check and call this pre-reset before doing
fix_soc_reset or dma_reset(). This avoids reusing the fix_soc_reset()
hook which is defined dedicated for replace the DMA reset sequence
itself for custom delays or register writes.

pw-bot: cr

Best Regards,
Hongmei Xu
