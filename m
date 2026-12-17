Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797500753;
	b=gjFe5NcPixJBBH1SRqzQvPgq316mmLS72pX0kgtiMIJEi6N2DNjcRn8X8EOltgf5V8Yr
	 XcOJS9vW4coS/czgDrawHpq+GVadQq4K3J2fhKd3AO+uivtFFn7xdh3rLs1QwURo+Or4H
	 YmtPYdfByoFWRxuwJi79DU/MnmR/q7ksVyVRoVsnjxH3kOLB4VwLjWjD1WDLJiKOWSrD7
	 IGM/iUNS5kAgH716cfTFLZVnrRkTXQjv8tfU4pTdd7ISWL4/B6ilrFaR0shGjYt0WP7Jw
	 Yzdk0iuPGc39Ie6lGfT8uQ4BHd9SuEJcyWsEHx3rgRonqcB1duJKKwDD8TEJtFwUHDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500753;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=a4GPGbDjvLAMkFOh/ilIXLlhiLHObslCZn7kOJZRSiI=;
	b=ZKNqO62/RGzF5j0RUx9WTYC/7DDHIV4FQyFM8aPESvuSF6MH5Qyu7bUNtylTelieLoi0
	 blSPRXjWEgqNQyItAMJHiHWS1oz8ErNxQY5LpK3DSPQ/DIajNNmzIBII81lBKvVrTxppT
	 htijZaUSa+M9bCIVd6Db7Sr+kSdJHiS/+aPwEfbhDY20VMDXlB7z29Hqfr08rCYG4kjm7
	 qVAFXI1jvJTO+n1aY8F5M0K+bx1Xy3NHFQXEcUG9RHGYrxHpD3Z6swWn+9aifYoHVpZfm
	 g1Qm+pA9SsKaBc5blrHD//7v5Xm8xciM4wkeX/eJMqgWStVrYaKyomqnaD6VhwMGqgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rzc51QYh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="K/82btkQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42675606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42675606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rzc51QYh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K/82btkQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c3bv2772772
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:45:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a4GPGbDjvLAMkFOh/ilIXLlhiLHObslCZn7kOJZRSiI=; b=Rzc51QYhwDMMRA87
	ylMlxT0iE3Dm5EJUljz7l9BFRJh9xmb0DJs4YeGf8wrc77xyIGPaYBEmoSZpf9H2
	tqpvDxzJZaZfsBFPtk+bNY0oOlNgAAuzX8Tl+AsF9hBpr1UxNFXVIMD1RpHrH4VQ
	DQg+EQnyGSbC7HIF5SXj8b55CXvNMpOoCtuYfGd5b8QKm9xVKgmPgVIsh+tVRNAQ
	5HFv/K6hIbaUF18dOWsvmvcVDmKV5rgTKhHid1vOmFKPRJThV/VIK5Z3XNCc4SRq
	qEQ08uUP+/42MOuWODTFiPsY6O0NDMoIo/irF5DxYb74ZsuOP9PBEbRrvC8WATid
	lAOr7A==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e38wt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:45:51 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-6804505ebe2so1464509d50.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:45:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797500750; cv=none;
        d=google.com; s=arc-20260327;
        b=s+b88Z1vonwqLoWGraJ3bFJqIc331dCEh8kM9kP+GxMxTx6c9wagIO+RVDp0llYpNn
         piXWrpAUHcusJAfp24SVfipGwgKt4ipEB98mb+W0T9pyBedhzVxOT6hkG3QWZ/PYVzSo
         WrYaFpFXykNb1/3jPVlMR6IaXLWJySTTM+P6SNqWYvffNe6La+51au2GrRi793ZhvCb7
         pWONmPkVnqxOaCC5YH7vqVQxNK8OD7CSyN8r5QpsHf1vc4Nw4UMbQXH5wu8a+sfCmmwY
         PTDkgXXSm8SkFL50Kl7QcXigV5+H6wEnwxoNpnVprX+0DKHfKdmWMlTNhg8RnzMrFWMZ
         9aGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=a4GPGbDjvLAMkFOh/ilIXLlhiLHObslCZn7kOJZRSiI=;
        fh=Q4Jt7MIFUoEgwDM8Mgk4CzoRDbwDdvrnzvY/cLv5kKA=;
        b=i3RffhxL7XiJ0dvkbzo3yAAvgxRN11oS1lEKos97pygZNxYzsrOwEUUFOQK8M6H6XP
         YGN5QN561ck82jvjFV1hX9hjnUd1ohoq6HfaTcfsMzcV9phWHrumpOD2igmMCeGeh6pB
         BwjnHcCqPiQmYwaiCOLl9ZFmawmH5zsTcQwSrqKtL/y5Retrg8Y8l5OKIYq0xaqqNTq3
         HCCisGslUAW1E/fxMme1TGqB4c2Kg/SKPiVpeukbCYYqPKXv7ReKDHLIn2Uk3l28VeWT
         kaSHF+8r6e+DrUVLIpGu3zqNoDTrtin9rnpB0ZDEBQ55J/KWpWY9DoO0/GHTWQcvc44N
         xgZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500750; x=1798105550; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a4GPGbDjvLAMkFOh/ilIXLlhiLHObslCZn7kOJZRSiI=;
        b=K/82btkQVPVxBQHmQjiXnGgf/SNZTPk9NRUfTVZdft11A2igcw0N5YrS9c0z2+tJms
         zpqbykupeAIcZ7sGQVvHUwMGaE3n8rGrEEXxF9wMzyd38VgHNNViDkOU/HdFyg+pz5GD
         Beh/O4bQEMgvwAR+0neUVHqB5C/oQahvPPy2LcVVI4qxJ09B5wLKNc7YfxJDvPpS7T4+
         YDIp4XY69rKnWJmd189EqxoKyDWcJTKtFkmcIkNIlwwrOwz/gl+wr/LU5aUMy9eSK8UK
         rgYEscv/AvQ25siZmlnSDPE2hJCPCUneN2yRNco8vCho62dKb1k0gfeO4flbuBVi0AeQ
         I/Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500750; x=1798105550;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a4GPGbDjvLAMkFOh/ilIXLlhiLHObslCZn7kOJZRSiI=;
        b=koqbeSdtuYpaZ6IE96i/T7l/+lsfTkqrpS9d01NH/hTCrW1eHFyUsA+Jt9mGC1ca//
         ilDCoyFQlIVZQcwywYiwc9VTS5N0t1FXZYCsl4ykH0Wk2rQw1EGV6nYtTnp6GOzfl+bS
         1TPGho48n9TjmdMl6w6y/+1wYrBep6nrEuiW98XA31CcB1P0jShDDXZQ0zzjWmYOwuJU
         UbgimEFHwZ3HOdBNm0dB00u4ROSgLqaRIZC8EzlzSoKjlcFm1X12B4H52b9L8MoYasWm
         TdA5YgrJ6aAxxdgnkcY4JTLvqIyqWSWlKFvVj4UMs2IIl2MksN4r17z9biMQVEneZ92a
         yg9w==
X-Forwarded-Encrypted: i=1; AL+hErEDN64BYf3D/xs+H+sD1p47OEO9hMy37DUIkolF5JBZD+mw9TupqwxmF7kTIKLhR5x74+XHc/HMBix7C8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhi34kecyGSP8co6lRVtFxcI3+ypm1Fh5lnjaR/V3B6JkwQwRN
	DihcinPUto0mZP1y/ajkOLP/MCbf63FMA0q8YBbMP5clZYH6sYgkBRNDB/s0kmfR8oF9dC4TrFD
	ipva9LJwxmS8zKAm0EWneQSeIwt1RCQpf73P2ab1EDL10HbXuwrMkiaBvwIioLGlKFMJmI0wylb
	6nag4mWS+1yX0NstsiXjz0UgifczC0mwz0HWZUDUpQfQ==
X-Gm-Gg: AZFdTZcofOdT9H+SnvP1YiRhb8nc/jJp+c0mPhGjOzw7hWWrt3a75zPwfhyxXInwN7i
	6eHqmk/Vjn3ExuI5yFPygHGPohZJWq4udRVicspJUCK6BUsnVp8xDoqme/tt/nxz+DNvdFCOPi7
	2gvoQEep7zceXhR/Jt6DwprRki+xKNfddirLPxVGTQ8iJUdl+1ky1v8zeHmpqNbYLjGlzz
X-Received: by 2002:a05:690e:c84:b0:680:2dbf:4f0 with SMTP id 956f58d0204a3-680bd3f2de7mr418322d50.1.1797500749516;
        Thu, 17 Dec 2026 01:45:49 -0800 (PST)
X-Received: by 2002:a05:690e:c84:b0:680:2dbf:4f0 with SMTP id
 956f58d0204a3-680bd3f2de7mr418317d50.1.1797500748822; Thu, 17 Dec 2026
 01:45:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com>
 <20261216-safety_fix-v5-2-29d639b506a1@oss.qualcomm.com> <sashiko-outbox-274612@kernel.org>
In-Reply-To: <sashiko-outbox-274612@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:45:36 +0800
X-Gm-Features: Aa3M54o3SdMIlGPEVsiqKy90GMIREZXP7eejcS9FQwlpGnUpP5YfgY3LQ2UocIY
Message-ID: <CAPTcHHS1PQYW1mu4HKYFFxWLMw1NPUGHSkYZWz-=GzJ2vt3byw@mail.gmail.com>
Subject: Re: [PATCH net v5 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23af4f cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=HK5IrV070X6ZHfZGPgAA:9 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: RH1gk5uSoIIj-zZglJdOFtpGudD54AGo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfXwnl9YdQOBwIW
 axxQg0X4cU1w4CLnhowCz7EuhW9AypL/btQJquJZ1CT9mn4QiXmgw4GvJBDOovOJboZPhlFJqtV
 Q+p6ZYm4i257CO5VeaGDS/Rg3XmUbB0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfXw5s4DIXun+Mx
 YNavJLp336WPExKmuBo8ID1n+S54QIYzRt9qNiN8z1a/kgqM2NseHCwNMqRb0T1mLnRNffo9WT4
 3MmH3eavFy9BYIC0SMElN1avXXregtCJj4dVZF7GK5c/sZPTnBHHWUeuOvE5cvB6wtdP9AR19Hg
 i8w1uTxm3sULztVpt6PTotqE5vwUlimH7BQuDCEyzvwamgNQFlZXQ4hzXU46B2FRTCLv2ONexce
 MXMD6CpKT9hEEM3OjZdz+Y21GeMu1F65evesmlKRD7gULkm9uEG80MjwAUGapgweFQKVSoiV3IZ
 2CzKpB40zEw9UtbnWdx8v4YyjqlLip6Cw8xCDkxzS2u9UmPE9bvN+YTRjFWj9BQt1QXTNt7LN3H
 YDbiYpgj2xHzASko6OPkF3Q/YkfAC3ag3brWebOp0y5WJ56ilVR+xYB5toVTWewumjei3YDcqx+
 KoPnHM9pICzzrecJgDg==
X-Proofpoint-ORIG-GUID: RH1gk5uSoIIj-zZglJdOFtpGudD54AGo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170038

v6 is already sent and received review comments. V5 is suppressed.

Best Regards,
Hongmei Xu

On Thu, Dec 17, 2026 at 2:38=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [Medium] net: stmmac: XGMAC_RXFCEIE uses BIT(16) instead of BIT(20)
> - [Medium] net: stmmac: incomplete XGMAC_MTL_ECC_CONTROL mask and
>   ungated DCEIE
> - [Medium] net: stmmac: NULL safety_cfg skips status drain on link up
> - [Medium] net: stmmac: XDP guard breaks safety lifecycle on link and
>   XDP transitions
> - [Medium] net: stmmac: data race on xdp_prog and TOCTOU with
>   phylink_resolve()
> - [Medium] net: stmmac: safety_lock adds single-IRQ overhead and false
>   sharing with state
> - [Low] net: stmmac: commit message omits hdmaee, 5 ethtool stats, and
>   XDP gate
> --
>
> commit de8a9d594c2bcd5dd54db6669178d3868f81ebd7
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> net: stmmac: fix MAC safety IRQ storm before handler registration
>
> This commit disables and drains MAC safety interrupts during hardware
> setup and on link-down transitions, re-enables them on link-up when XDP i=
s
> not enabled, adds per-feature safety gating for XGMAC3, and serializes
> safety register accesses with a new spinlock.
>
> > Rework dwxgmac3_safety_feat_config() and dwmac5_safety_feat_config() to
> > mask all FuSa interrupt enables and drain stale status registers when
> > called with a zeroed safety_cfg.
> [ ... ]
> > Rework stmmac_safety_feat_configuration() to accept a boolean enable
> > parameter. Call it with false in stmmac_hw_setup() to drain and suppres=
s
> > safety interrupts before the safety IRQ handler is registered, and with
> > true in stmmac_mac_link_up() to re-enable safety features after link is
> > established. Also call it with false in stmmac_mac_link_down() to
> > suppress safety interrupts during link-down/up cycles.
> >
> > Several functional changes:
> [ ... ]
> > - struct stmmac_safety_feature_cfg gains mrxfee, dwxgmac2.h adds
> >   XGMAC_MTL_ECC_CONTROL_RXFED and XGMAC_RXFCEIE, and dwxgmac3_mtl_error=
s[]
> >   exposes a new RXFCES ethtool -S counter.
>
> [Severity: Low]
> The commit message does not match all of the changes in the diff:
>
> - struct stmmac_safety_feature_cfg also adds hdmaee, and
>   dwxgmac3_mtl_errors[] exposes six new ethtool -S counters (SCES, SAMS,
>   SUES, RXFCES, RXFAMS, and RXFUES), not just RXFCES.
> - stmmac_mac_link_down() and stmmac_mac_link_up() gate
>   stmmac_safety_feat_configuration() on !stmmac_xdp_is_enabled(priv),
>   which is not mentioned.
> - The disable-and-drain path in dwxgmac3_safety_feat_config() and
>   dwmac5_safety_feat_config() runs for any non-NULL safety_cfg, not only =
a
>   zeroed one, and dwxgmac3_safety_feat_config() also adds per-field
>   safety_cfg gating.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net=
/ethernet/stmicro/stmmac/dwmac5.c
> > index 37e70b82c8b56..79114ec86432b 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > @@ -204,8 +204,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
> >       if (!asp)
> >               return -EINVAL;
> >
> > -     if (!safety_feat_cfg)
> > +     if (safety_feat_cfg) {
> > +             /* 1. Disable and drain ECC interrupt sources */
> > +             writel(0x0, ioaddr + MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + DMA_ECC_INT_ENABLE);
> [ ... ]
> > +     } else {
> >               safety_feat_cfg =3D &all_safety_feats;
> > +     }
>
> [Severity: Medium]
> Should the status-register drain run even when safety_feat_cfg is NULL?
>
> All in-tree XGMAC platforms and DT-based DWMAC5 platforms leave
> priv->plat->safety_feat_cfg as NULL, so stmmac_mac_link_up() takes the
> else branch in both dwmac5_safety_feat_config() and
> dwxgmac3_safety_feat_config() and skips draining the ECC and DPP/FSM
> status registers before re-enabling interrupts.  If a status bit latched
> after stmmac_hw_setup() started MAC/DMA, or during a link-down cycle whil=
e
> XDP was enabled, re-enabling on link-up fires a spurious safety interrupt
> and can trigger an adapter reset via stmmac_global_err().
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/n=
et/ethernet/stmicro/stmmac/dwxgmac2.h
> > index 1fd501728b184..36f16976abe54 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > @@ -277,10 +277,20 @@
> [ ... ]
> >  #define XGMAC_MTL_ECC_INT_ENABLE     0x000010c8
> > +#define XGMAC_RXFCEIE                        BIT(16)
> >  #define XGMAC_RPCEIE                 BIT(12)
> >  #define XGMAC_ECEIE                  BIT(8)
> >  #define XGMAC_RXCEIE                 BIT(4)
>
> [Severity: Medium]
> Should XGMAC_RXFCEIE be BIT(20) instead of BIT(16)?
>
> Each correctable-error interrupt enable bit in XGMAC_MTL_ECC_INT_ENABLE
> matches its 4-bit-strided CES bit in XGMAC_MTL_ECC_INT_STATUS, where
> dwxgmac3_mtl_errors[] puts SCES (MTL SGF GCL) at bit 16 and RXFCES (MAC
> RXF) at bit 20.  With BIT(16), enabling mrxfee in
> dwxgmac3_safety_feat_config() leaves MAC RXF correctable-error interrupts
> masked while enabling SGF GCL correctable-error interrupts instead.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index d5bcbd6dfadf0..909fb1aa4a7cf 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> [ ... ]
> > @@ -841,26 +843,110 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
> [ ... ]
> > +     if (safety_cfg) {
> > +             /* 1. Disable and drain ECC interrupt sources */
> > +             writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> > +             writel(XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTRO=
L_MRXED |
> > +                    XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTR=
OL_MRXPED |
> > +                    XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTRO=
L_HDMAED |
> > +                    XGMAC_MTL_ECC_CONTROL_RXFED, ioaddr + XGMAC_MTL_EC=
C_CONTROL);
> [ ... ]
> > +     /* 5. Enable DMA Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> >       value |=3D XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Er=
ror */
> > -     value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
> > +     if (safety_cfg->tsoee)
> > +             value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error *=
/
> >       writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
>
> [Severity: Medium]
> Can the raw writel() to XGMAC_MTL_ECC_CONTROL leave omitted active-high
> disable bits cleared (enabled) on the disable path and clobber unrelated
> control bits?
>
> The disable mask sets bits 0-4, 6, and 16, leaving bit 5 (between TSOED
> and HDMAED, corresponding to DMA Descriptor Cache ECC) at 0 on both the
> disable and enable paths.  Because XGMAC_DMA_ECC_INT_ENABLE only gates
> correctable-error interrupts, leaving a checker enabled during
> stmmac_hw_setup() allows an uncorrectable or address-mismatch error to
> assert the safety IRQ before request_irq().  Using a read-modify-write
> with the complete disable mask would avoid this.
>
> Separately, step 5 still enables XGMAC_DCEIE unconditionally for any
> non-zero safety_cfg rather than gating it on a safety_cfg field.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net=
/ethernet/stmicro/stmmac/stmmac.h
> > index fcc395321816f..997945cfb703b 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> > @@ -362,6 +362,8 @@ struct stmmac_priv {
> >       unsigned long active_vlans[BITS_TO_LONGS(VLAN_N_VID)];
> >       unsigned int num_svlans;
> >       int sfty_irq;
> > +     /* protect safety register reads/writes */
> > +     spinlock_t safety_lock ____cacheline_aligned_in_smp;
> >       struct stmmac_msi *msi;
>
> [Severity: Medium]
> Does putting ____cacheline_aligned_in_smp on safety_lock alone still leav=
e
> it sharing a cacheline with priv->state, and add lock overhead to the
> single-IRQ datapath?
>
> ____cacheline_aligned_in_smp aligns the start of safety_lock without
> trailing padding, so msi, dbgfs_dir, and the hot read-mostly priv->state
> field pack into the same 64-byte cacheline.  When safety_lock is acquired
> in stmmac_safety_feat_interrupt(), it dirties that cacheline and causes
> false sharing with readers of priv->state in stmmac_xdp_xmit(),
> stmmac_xsk_wakeup(), and the multi-MSI RX/TX handlers.
>
> In addition, on ASP-capable devices without a dedicated sfty IRQ
> (priv->sfty_irq <=3D 0), stmmac_interrupt() calls
> stmmac_safety_feat_interrupt() on every RX/TX/DMA interrupt, paying
> spin_lock/spin_unlock (or rt_mutex on PREEMPT_RT) overhead on every
> interrupt and serializing the primary ISR against link transitions.
> Moving safety_lock to its own cacheline (or the end of struct stmmac_priv=
)
> and using disable_irq()/synchronize_irq() on the cold configuration path
> would avoid both regressions.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 15a3fa41879c2..d0ca4506c3a52 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -1086,11 +1086,44 @@ static int stmmac_mac_finish(struct phylink_con=
fig *config, unsigned int mode,
> [ ... ]
> >  static void stmmac_mac_link_down(struct phylink_config *config,
> >                                unsigned int mode, phy_interface_t inter=
face)
> >  {
> >       struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev))=
;
> >
> > +     if (!stmmac_xdp_is_enabled(priv))
> > +             stmmac_safety_feat_configuration(priv, false);
> > +
> >       stmmac_mac_set(priv, priv->ioaddr, false);
>
> [Severity: Medium]
> Does gating stmmac_safety_feat_configuration() on
> !stmmac_xdp_is_enabled(priv) leave safety hardware out of sync across XDP
> attach and detach?
>
> If the link comes up without XDP (enabling safety features) and an XDP
> program is attached on the running interface, stmmac_xdp_set_prog() calls
> stmmac_xdp_release() and stmmac_xdp_open() without disabling or draining
> safety hardware before freeing and re-requesting IRQs, and later
> stmmac_mac_link_down() calls (including __stmmac_release() and suspend)
> skip disabling safety features.  Conversely, if XDP is attached before
> link-up, stmmac_hw_setup() disables safety features and
> stmmac_mac_link_up() skips re-enabling them, leaving safety permanently
> disabled even after XDP is detached until the next link flap.
>
> > @@ -1200,6 +1233,9 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >
> >       if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
> >               stmmac_hwtstamp_correct_latency(priv, priv);
> > +
> > +     if (!stmmac_xdp_is_enabled(priv))
> > +             stmmac_safety_feat_configuration(priv, true);
> >  }
>
> [Severity: Medium]
> Can stmmac_xdp_is_enabled(priv) here race with stmmac_xdp_set_prog() and
> re-enable safety interrupts while IRQs are unregistered?
>
> stmmac_xdp_is_enabled() performs a plain unlocked read of priv->xdp_prog,
> and phylink_resolve() invokes stmmac_mac_link_up() and
> stmmac_mac_link_down() without holding rtnl_lock(), while
> stmmac_xdp_set_prog() updates priv->xdp_prog and cycles IRQs under
> rtnl_lock() without stopping phylink:
>
> CPU0 (stmmac_xdp_set_prog)        CPU1 (phylink_resolve)
> stmmac_xdp_release()
>   stmmac_free_irq()
> xchg(&priv->xdp_prog, NULL)
>                                   stmmac_mac_link_up()
>                                     !stmmac_xdp_is_enabled(priv)
>                                     stmmac_safety_feat_configuration(true=
)
>                                       <-- enables safety IRQs early
> stmmac_xdp_open()
>   stmmac_request_irq()
>
> This causes a data race on priv->xdp_prog and re-opens the pre-registrati=
on
> safety IRQ storm window on XDP detach; the reverse interleaving on XDP
> attach can also re-enable safety features after attach completes.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-safety_f=
ix-v5-0-29d639b506a1@oss.qualcomm.com?part=3D2
