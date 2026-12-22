Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939409;
	b=P3+JCOy6sC6S2B38zSor2wj1laYPf2cBBh8hWxxfHpAmkr0YP2g+iILo4wUa6dAZCjik
	 i0jeE/gRmw5L5PfEcUABBhLS++8XytFEJWifFFXvewUWCrobMKLj9Sd2posIpZ3ik10YK
	 c7QTeavlG83Ppdw85p9uMGvfNed62lgq6eGjImP8+fVU3dAPpP7aB87anYhEmTUCc3MpG
	 afPLVGD2RH+ILunIKBjPkdsDx7c/0VmSUjkekNSkbIFszt80esRJcQeinT0f6KZYLRxny
	 LAxCpcBVevq3Sf7JuMokbsu7m+kStgq7Hfsk+ag79JEaqEyzbzwCYc8wJpG4F44u9bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Hf5guWocBGjnJvUvGtc25DU/UbiHv1XVsg3V5qgY/Fo=;
	b=g1p5PbJ5lDC/Fh355RbHt3dOQ88s019OI+u0g0P1qJuk+deuyC8MtPv45iUJIzOV/V9m
	 1U0rBeYXhcebUCRAr4/ABgDq+3HVVfU1KNesa+UJRFIWw/H6Do9+fJE/qydQvEVTk1BWb
	 a89dWTnZZ38l1iuMUcWs1VX2rsanTY8rNHBEgMJtFMZcCM0Og82TraV1nXragWHw8fPZm
	 c457SytK+FwGqyaPCsLTXhzeMaFk26uaDK5yYQ7wdbetfC1VeC5JW6yBuv+5BrFOZgy2N
	 w4NrVfPKqGkwheJ+79XWNTXyx6Y6VaEvnbdRR4ED69au+5X4AFqG8KTau1oKlPRxzcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AWbD9yh/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X3QQyiuo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE6C606A6AE
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFE6C606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AWbD9yh/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X3QQyiuo
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9npL83412389
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:36:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Hf5guWocBGjnJvUvGtc25DU/
	UbiHv1XVsg3V5qgY/Fo=; b=AWbD9yh/7Scwh3s7V0hOHre96Ut/T78T7e0M6NcH
	hrcNG+oJA6MWlIqLnM3+gSbus3mdvt5uWntF/gkEZbGnIv03qjWKTFILtRjNPbre
	sAtcuxGN/5UrSHOPThOmfzbHI91UqwnFa5uM+VHDwUQjlM/R7RoIFYV8C/cvOeti
	G++k+yTOy6K3xmP1T7dWXfmESZ2Ifzzit5Dwm8c44fZkyNuzbmpo1hSgyeT3cozh
	cunxfi2HbBYzsFL51oP2Aa+wlSnN3+ouR4w3dtdoPiVtlft/KFGIGR5waWd6JDGX
	3WTOlIwvAcCPHDopFxDell1+iHhzAPHcszElezAfcxttpg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww0bma-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:36:47 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso989352eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797939406; x=1798544206; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hf5guWocBGjnJvUvGtc25DU/UbiHv1XVsg3V5qgY/Fo=;
        b=X3QQyiuoxfTLzY29tO9mhUCEJxNsrfRxJHsCXxFSNVdhuIgutl8ChxGcj9+zTkH3mN
         v0PIUuaZEa1cxP9npa8qei0axsVfBYZsl3gBZO+hNq0WW2dzrW/JVxis4LvaPSMUOXg6
         3bCwz8x3qB31YlYWh+rl3rvMLdhUj7kr3bsUSaV1THPNiYAUMvXH/lA7jz33rOxwHF9Z
         vUHJX1ef8VuHJIh3OnwuKMM7VtuPnr6ihZW4p86rWbaFd3hOj4HVCQl7Wz69nTueXzvv
         L539kohIPGf49N5ObOKPHhXaT9JGnuOLtywdKnG8u30gD9GTmP5J5Kz2V32yHQC2hpNk
         exTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939406; x=1798544206;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hf5guWocBGjnJvUvGtc25DU/UbiHv1XVsg3V5qgY/Fo=;
        b=lwiEWXB5wNtdUdHxgsjzlej220U7F+BHMeY2wWc8gy3yU9mvVAU6YGdbuPym1wnWiE
         fFl2ZZA6DVz8I0yRwSefpZXhdNOfB/0Ry+t3n78v/FSTvyD5JDQOZnBFVaBeX/vHkX/2
         HN6PD4DxK67xC7JgEeKC9j9gBfq6RzNgL5UCVxot8EKK3PC76mGUZffznlc+VmnsqLQ8
         gmBWf/tA2RZ/Sfg5iBCVaOQHJkDYoicpauS+EXte3PMW+Gi02+CRwpce/RNyb6zJ6RFa
         I8Xe9l0ArLNF3Cm52kYQ0WPIuak/Zu+aJ9tthtpoUN7LrIZ+63L0ydCdosNB/cGhxkgv
         tP1Q==
X-Forwarded-Encrypted: i=1; AL+hErEzaiA4eh5/fnIn9J9ymqRWK08jWs7RwSbZptQLsVpuZAg5g23BilqIN602rzMrhKj4KQ/j8J2UAggjD1c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTE94jtQj2ezX/JnJFmDHsmc60lM9fE09kaEIIcSKhIpU8Yeia
	4mAFhrSJL+hNWZUQB+gPVJPc65THk+WymI/Wov9czzdBhak32L72xIyb32cBNaGZtwrfUhC/Awd
	vjH3Vy81cuhr5EEqHNvT4Ly9d0xZUoPai/RqkrbhEJKcVns3QvCDLG+ycw4h/VXdF8Q4=
X-Gm-Gg: AZFdTZesjuk3cKWs0meamxOeDK0VNptwyvIFUfBkIk5LUnVHrEDsZQmulqyKLXNUIcm
	TFOUjlXJB55eeRECFVryLKB/l1zW4ZZIszL7gvfamCddllN66vRgsJfZnjT1Bl9x6OvVdyydGNQ
	UOviJPrHDDzjuvQ2Eii/zvmXwDIxdyodcI7BMd123T4wneQ4dqCSv+ZPxuqoFmzqg00a28mtQaV
	j5kRDeenYPQoBIKGbatPHL6Lg/aCrbW4S70MKYGGdU9P+JmQCAZ4BqTfPdquQKbP/8irq4tl9YY
	2ZXeQrl3Gy2G+ts5nRv3PA1MmIKEn7BoEIaJN+gw3wakWl8odHMOIlv1F3Luu2y31j0/AwbcMAz
	WKqpv4z7RMcBKe4Xi9y20Xd2GuhvuzO2XmSqU3grKIUGVIxKntJKKITxCyamXL3xKz5fftIVIzS
	pkxLG5sDk8dOQLmJEOFy33ranGiA==
X-Received: by 2002:a05:693c:8949:20b0:387:4726:abb3 with SMTP id 5a478bee46e88-38b2787d8d4mr1552368eec.29.1797939406444;
        Tue, 22 Dec 2026 03:36:46 -0800 (PST)
X-Received: by 2002:a05:693c:8949:20b0:387:4726:abb3 with SMTP id 5a478bee46e88-38b2787d8d4mr1552326eec.29.1797939405836;
        Tue, 22 Dec 2026 03:36:45 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm35333534eec.6.2026.12.22.03.36.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:36:45 -0800 (PST)
Date: Tue, 22 Dec 2026 19:36:35 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>
Subject: Re: [PATCH RFC net-next 9/9] net: stmmac: qcom-ethqos: add Qualcomm
 Nord support
Message-ID: <aypgwxAGLE6RmffH@QCOM-aGQu4IUr3Y>
References: <20260923-qcom_xpcs_nord_emac-v1-0-4b1c682af70f@oss.qualcomm.com>
 <20260923-qcom_xpcs_nord_emac-v1-9-4b1c682af70f@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260923-qcom_xpcs_nord_emac-v1-9-4b1c682af70f@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2a60cf cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=w0clWalz_IrJ20n4SzUA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: dCyUGD52Y5nqV2dxOA-y8eVqdKGc2iIp
X-Proofpoint-ORIG-GUID: dCyUGD52Y5nqV2dxOA-y8eVqdKGc2iIp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMCBTYWx0ZWRfX+B3kLVYThlu5
 7pfsiij/i1XbKq4TjYxsgLlfrKGfR75FSKP1l5/vWhNyAlPs3QUtKNVn7REGqjRwXOHn6vRa0ge
 4bMfFgx5vuczaShjCdSEgAUdiOQc1Fs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMCBTYWx0ZWRfX/7bL0S4iwvMT
 3P5sd4FGgijDCpnfRUSZoYfqMVL6YM//Ji1rm5klTaQCzdRvlEJ8vYcrXAScRkbcp8elho9PyYN
 3HuRFUZT72sS8cvMHSJmdEiLPzGUXVV+Cl2IKWVPZzUqbBYqxjclLD9CWYhGnJq5xk4vNh3NjHB
 MK6zbRN6nc/4YZW2ECBx2SF0a03keneBjov5ffI6kA5BSq4K3Tw4fW7xxYzEvP1jc5JklHUo59i
 V7qe90NVFud8Q6LCvc7IkPrNJWSn/NF4/h0rRdetN5RtV47bvwYH9gTN6MCw0Q6AfwsFlT3E4AA
 cpk9Gwjdpmxdo5TiSlYR0748TaLRSa8Yu04eluZ0koKeYTOhVxpzrjMVrzP5z6Myzf1UDPlqrwW
 s2XDpGlrpP5UmBSNWcwvkXRHBZYV2BzwU0RP8RC8lOeZ23RNVRsoBt+xjQ4f6CzLI7J/T7+ao0v
 OZ/dfB2fXVCRd+uytog==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220030

On Wed, Sep 23, 2026 at 06:37:35AM +0530, Mohd Ayaan Anwar wrote:
> Qualcomm Nord provides two ETHQOS controllers based on the Synopsys
> DesignWare 25GMAC IP.
> 
> The Nord integration uses platform-specific MTL queue, DMA channel and
> timestamp register addresses. It also requires wrapper programming for
> USXGMII operation and an EEE clock vote for PCS link-up.
> 
> Add the Nord platform data, select the DW25GMAC core, describe its
> register layout and configure the ETHQOS wrapper for USXGMII. Also add
> the platform-specific loopback control needed while the MAC is being
> initialized.
> 
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Hi Ayaan,

I've been testing this series on nord-rrd, where eth is an AQR113C
connected over USXGMII with in-band (Clause 37) signalling. That
exercises EEE, and I'm seeing a problem there.

Once the AQR113C negotiates EEE with a 1000BASE-T link partner, the
XPCS receive path breaks:

- on an idle link, the MAC counts hundreds of RX LPI enter/exit
  transitions per second (mmc_rx_lpi_tran ~42000 within a minute
  of boot)
- SR_XS_PCS_STS1 shows the receive link repeatedly dropping
  (latched-low), sometimes with the fault bit set
- traffic stops, and most boots end up with a link-local address

What I tried, on a failing boot:

- disabling MAC TX LPI (ethtool --set-eee tx-lpi off): no change
- setting LRX_EN/LTX_EN in VR_XS_PCS_EEE_MCTRL0: not reliable; it
  recovered once when written by hand, but having the driver set it
  at config time didn't prevent the failure
- clearing TX/RX_QUIET_EN in VR_XS_PCS_EEE_MCTRL0: the RX LPI
  flapping stops, but the receive link stays down and traffic
  doesn't recover
- disabling EEE so it is never negotiated (STMMAC_FLAG_EEE_DISABLE):
  10/10 boots good

Some observations that may help:

- With an external PCS, stmmac assumes every PCS-supported interface
  can carry LPI, so EEE is enabled by default on Nord.
- xpcs_config_eee() only programs the VR_MII EEE registers, which
  read as zero on Nord in this mode. VR_XS_PCS_EEE_MCTRL0 is left at
  its reset value (0x899c: LTX/LRX_EN clear, TX/RX_QUIET_EN set).

I'm not sure whether EEE over USXGMII is expected to work on this
XPCS integration, or whether it needs extra PCS/SerDes programming
(perhaps related to the "eee" clock this patch votes for). Could you
take a look?

Shawn
