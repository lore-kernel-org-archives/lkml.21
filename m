Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958656;
	b=20RFi3RhwOOA9kf68N04fTbNRp3Vz5QIYtu0lEsIV2UD3/CdG1Acf1RUltPsTzgf/ecO
	 H8iXa1XZYOQKwu0Gcyffbg6pQ+gQx0iKZwN7zd15FuFY6DIXh8uafWyN6IKmgWGIegYO6
	 oBXT8V2nKcW1qrzboM4P3nxdr7LqwSl//DNTiqz6hs3YGG+KstFbi0ThSOCHkROe50/Mi
	 uCVnQncgDO4xRMacC6Xh6KqiEgaGURdDqCBpweZPrY9C21tRmx3H+G2O8YWbRtG5vdIII
	 wX39gW2JZV5Fkl7u7KvobjARWRj8ovv7Dl9ZI/N9Dwvf/J+jYDq/5w1JSsRkmQovjuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6uPikkPrzo/yXSe/JHlfYC09/nTvMtN+iU38F5/zBMQ=;
	b=f7SxeW9RJ8XmkGZjiFKnk0mCbUk9/cMK5zjXnuofEobhZSfKJlJGOWNyMnmrRLZssX/x
	 LG4X4QwDQWzCVTxjxJ6JN5VZLXD86I2KaJbeYTSwO6KYvP7bC8fnmMz686Hy2XdMqj60v
	 edIFm5oFlsGWSAZSSsRauRJAn1zJ52bOGToc6LhOFnM8NKrdOT4aESHb0VGBzleP/tGVE
	 11bZGHOFYPAG01krfe0RJj6P6NWHuNDNIYFpnZDSZ0sabjf4abJafJV0y64RgBHAGqoCS
	 MTJ4OrzMptXSHY+SnWyK8BdqXXH7W55HzfusSXhwzPJ9Y/JZcgXUFI+Qwc9W6srpMUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UfAQB31D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fRP/YCF8";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCB3606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CCB3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UfAQB31D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fRP/YCF8
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMGp96W3001866
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:57:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=6uPikkPrzo/yXSe/JHlfYC09
	/nTvMtN+iU38F5/zBMQ=; b=UfAQB31D/WZbzfD1iPFDYOAxC7Y1BoCQJP39NF6J
	6qeqYefXuIIlYWkglcHRhnF/ipbDWBdfQNKfQ3jSAgJiWfrje6hTTMXt1wAWFYbD
	xyg+vA2yg2ddrf5zLKtzql0KMZdjNKRhVjI3xdA8CnbsejCesApZNIu4qRTTy383
	7mg4HhuVbVxBy6kl290aH6YaVowFNj4OAQ2bl7GK6QesglbE9mcIhBKv+V7x5+3v
	fgAMMPP1na+AI97WVhJI0A9kcSngfjYSlL9EkuznE1smxjreMClty5m1ghw1w3YM
	4VQxTxdB3cTW3zaAmFA6VcuE5n3scNBc82JtofmkTs2DnQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr30943x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:57:35 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9c4f48b8aso1254792a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797958655; x=1798563455; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6uPikkPrzo/yXSe/JHlfYC09/nTvMtN+iU38F5/zBMQ=;
        b=fRP/YCF8zBqkskv2umwZ2YcBVDNsHdfZStPYOA5ezVzMhF1zXsCbXPyOq2Qv2D6zay
         CdS2+i901YpipYiGhQgDjT9fOLBBKoHldKoZ5yjRjQ9Ijgp4+2drA3XhL9e3x+Y1ugpN
         wyP0p+FWzzKv6shHm6blxnXihTAmhHBG2O8bX/d6Y+8jZs97teVHCG9Mblcy8XFuEPsn
         pAGlmJigM5tkUWjgLWc97B4PFgXgoIxNkHPRWe788FVAIw0dwas+xQOuZclQSC3l0/ro
         I0o3O2ptP1zZPvahFgwCkl9uwG7pUwLtBt9wQT2T7zuAIg1Bqnf6+mx58LVX/E4VljSx
         SuAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958655; x=1798563455;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6uPikkPrzo/yXSe/JHlfYC09/nTvMtN+iU38F5/zBMQ=;
        b=pABfgpDjHjmQJ79yVEjSsXrgqVJWq+DrOFgPnttt6seq6PGLGRt9gncIaxCNJ3aHLz
         l+Sw0ZrTJF2gP8CzlwQ0qip1gdpvLVCiiavVGxESJURzw6TG068PmxsjKVxXCyuUYHvS
         oZ0nsY26hUEV+Z1YPPAk9Br2/Z/wgshvosT9tDqyGslBhxqqxHcHlxKvieY0EzhFo7do
         6vm7qroctR7tyruWyDV9aRcsntzNiLOhu0my1RS5pH2byZdy0UE39AD5N0s1JVfqj65X
         aDGqI/lKyNLQbl4T+VSWhXN24Q0Tk4nbudC6QwrluoO6Vk6HvdEh2L848LrtGfUXmCS0
         c0Bw==
X-Forwarded-Encrypted: i=1; AL+hErFIw1Y1wrcjKlCGlY49QhMtzztL/2tfeLOrDorG2oIBMzEtBUN19Pl3ogAM073He2+2Ws5laF9Vf7goKiA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoiW72+tdnZqPrvZWxCrRA2iy9zQ+0Dmgs3gbMM5CpMq668L8+
	2VWzXyKD84gLgAMMfVJC3J2nDRmqce9p0lgzolKUh9k5+vO8BsAeI6Rhvb96tkzjymQtieTLcNk
	sMwcoQanIkPjyNud46B8QM+uYJV35sHm7ka912IdtRETUM68/oyiLADgYG9NJ6042tjA=
X-Gm-Gg: AZFdTZdeIoNY3wT2YwDPwseYXWWfgfqLe8mwbTeOCPVp3hZAvetYDngT/1YYxpfvHUO
	q/1sWhjoWL+4Q7tUN0uiZ/M0xzbIE5xq525WJ3O5ktgnTafYgXa1U+2jfkxoIXN3A/bwPQ6HENF
	KOefVCI8koFmfs2uXZNYBNzo6jrxUG3ZaogfGwSXNxtELjqra8ah0lZPlfiyeji/boEe7YHCiXW
	YOMnVbtgebWnEMWHT2+QF6vPzZBq1Tmg8gmUwvXP+8gBoyVY9W3jMUlSYCGWYfcfGARRGrcRTvW
	x1EZOefTY0sRM5V91EcHDzpyqfx2WadgJk1+sqyvs7F8M7Wb6hyyp51AioK22pVOpFnUjoLi8dK
	ae25EEaZpbFryHO6usZ+rR1Z7ebcRIu2PFzx9g4bTWlYWQBouJ9CdTPbhkeWDNac9PzjtMbSCug
	==
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id 98e67ed59e1d1-3bbbbbd6d7cmr2551376a91.67.1797958654695;
        Tue, 22 Dec 2026 08:57:34 -0800 (PST)
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id 98e67ed59e1d1-3bbbbbd6d7cmr2551333a91.67.1797958654103;
        Tue, 22 Dec 2026 08:57:34 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm17699794a91.7.2026.12.22.08.57.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:57:33 -0800 (PST)
Date: Tue, 22 Dec 2026 22:27:23 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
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
Message-ID: <ayqr8+tDRs91frmC@oss.qualcomm.com>
References: <20260923-qcom_xpcs_nord_emac-v1-0-4b1c682af70f@oss.qualcomm.com>
 <20260923-qcom_xpcs_nord_emac-v1-9-4b1c682af70f@oss.qualcomm.com>
 <aypgwxAGLE6RmffH@QCOM-aGQu4IUr3Y>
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
In-Reply-To: <aypgwxAGLE6RmffH@QCOM-aGQu4IUr3Y>
X-Proofpoint-ORIG-GUID: MMrchasia4uzhn5jRm28U3vLrVPTzn_F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MSBTYWx0ZWRfX7nQKwe+s6R6S
 NNt0zn0OhGMiXLbKAWkyaIEH3k57GIPgymQF4ZIXbDdfhivg+MoZ65vKylls/ZSrZ7BoC5jhwyd
 3AXoKqmwS7ML8Up5R0i2YJut1IaZ3tI=
X-Proofpoint-GUID: MMrchasia4uzhn5jRm28U3vLrVPTzn_F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MSBTYWx0ZWRfX6lUSXQPiIiv6
 9VYfWVZtNexZFKWHQgfcF40958VHn5sfHcJX2WlfReSUWj4st9daYEtpsY/YSOoR0OSZVkMhvoL
 Iv+lnHcX+ekscAlhDzPSZn7jCMPWzcqVd0fCzS7wfI/As0tspN/hmj8cywa8sV1CtlDk3Gi6/VW
 ZizBkoWSvvRiIDdWwpv7f9UxoS7LRRFR1Rm3OqBnEhdKaRhCTpx/jZOrg02Niklfw1cGRBCjXxk
 9U9aZ9FmtLUg2bFfQfml1Zon3H1y/M5L7jxepuc3p6LEp2dRt4aeG0jtNHWVSq/Dn2jSE1Lp9SH
 xFlsEufXHbvH3yU9tG82uLfbBMqJeq0hjB6s8lLaBw0zvtoY1LauoBcgn66wDJSCL7ZVQsHb495
 a47tSZpjV4uVp6A8lFA4JQgSTB0AIELHayM6Yhpk1ifNqLHlaE1wnyXbVvZ81vl5MIAWkGlkBiB
 xiKjh3JGxvLAn3WHsHA==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2aabff cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=fqhkWwEkq8NEDA0Fh44A:9 a=CjuIK1q_8ugA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220051

On Tue, Dec 22, 2026 at 07:36:35PM +0800, Shawn Guo wrote:
> On Wed, Sep 23, 2026 at 06:37:35AM +0530, Mohd Ayaan Anwar wrote:
> > Qualcomm Nord provides two ETHQOS controllers based on the Synopsys
> > DesignWare 25GMAC IP.
> > 
> > The Nord integration uses platform-specific MTL queue, DMA channel and
> > timestamp register addresses. It also requires wrapper programming for
> > USXGMII operation and an EEE clock vote for PCS link-up.
> > 
> > Add the Nord platform data, select the DW25GMAC core, describe its
> > register layout and configure the ETHQOS wrapper for USXGMII. Also add
> > the platform-specific loopback control needed while the MAC is being
> > initialized.
> > 
> > Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> 
> Hi Ayaan,
> 
> I've been testing this series on nord-rrd, where eth is an AQR113C
> connected over USXGMII with in-band (Clause 37) signalling. That
> exercises EEE, and I'm seeing a problem there.

Thank you so much for testing. I very recently got an RRD board but
didn't run into this issue (tbh, I haven't really been testing EEE as
I am pretty sure that the link partner I am connected to doesn't support
it).

Anyways, I was about to send a v2 of this series after reworking the PCS
driver and rebasing on top of Jitendra's latest version for DW25GMAC. I
am pretty sure that this issue will persist, since the PCS needs
additional programming for EEE (as per the databook).

> 
> Once the AQR113C negotiates EEE with a 1000BASE-T link partner, the
> XPCS receive path breaks:
> 
> - on an idle link, the MAC counts hundreds of RX LPI enter/exit
>   transitions per second (mmc_rx_lpi_tran ~42000 within a minute
>   of boot)
> - SR_XS_PCS_STS1 shows the receive link repeatedly dropping
>   (latched-low), sometimes with the fault bit set
> - traffic stops, and most boots end up with a link-local address
> 
> What I tried, on a failing boot:
> 
> - disabling MAC TX LPI (ethtool --set-eee tx-lpi off): no change
> - setting LRX_EN/LTX_EN in VR_XS_PCS_EEE_MCTRL0: not reliable; it
>   recovered once when written by hand, but having the driver set it
>   at config time didn't prevent the failure
> - clearing TX/RX_QUIET_EN in VR_XS_PCS_EEE_MCTRL0: the RX LPI
>   flapping stops, but the receive link stays down and traffic
>   doesn't recover
> - disabling EEE so it is never negotiated (STMMAC_FLAG_EEE_DISABLE):
>   10/10 boots good

This is what I will do for v2 until I figure out if EEE works on this
platform. If it does, then I probably need additional changes in the
XPCS driver since the databook version which I have has a differing
sequence than the one in the current driver.

> 
> Some observations that may help:
> 
> - With an external PCS, stmmac assumes every PCS-supported interface
>   can carry LPI, so EEE is enabled by default on Nord.
> - xpcs_config_eee() only programs the VR_MII EEE registers, which
>   read as zero on Nord in this mode. VR_XS_PCS_EEE_MCTRL0 is left at
>   its reset value (0x899c: LTX/LRX_EN clear, TX/RX_QUIET_EN set).
> 
> I'm not sure whether EEE over USXGMII is expected to work on this
> XPCS integration, or whether it needs extra PCS/SerDes programming
> (perhaps related to the "eee" clock this patch votes for). Could you
> take a look?

Even I am not sure if its properly supported in the HW. Thank you so
much for all the details. I will tinker around to figure out a way.

	Ayaan
