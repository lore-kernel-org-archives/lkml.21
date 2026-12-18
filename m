Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637515;
	b=R48bCLyKctKS2vmZjxvYfJ+wtsxZ1aG1am8KmP3weiC73FsxdMb9CzLCV/yUZsaWgM6W
	 xYs/lzIkf408Apl4et1NQMlEh98KU0cKpkq2XA0ArRMrsxt4IRq/YzctvrNBWk4ZbPXTT
	 hlUW2et2YFU74Y9AyQivhN8Icrn04zKaPrgRiNLQ9jpQL7zuUsCjlthzbmmxVGbuLpuD0
	 hMqlrvX9FwuGDUiN54+00+3/XR8LPvwvzKCpyDoxuE79SFuoQaz239TSscKDhvY2OBpVk
	 Cs4CwbDPfsgM+RPMT0ExFWD0tUNzkpMYNvf8a8xc0RAFJMaUrelbIgV01KUOYCKdh2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637515;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Dw04RDGHghD68UWpwKM1ACrx+S9Fj3WiIh1ggxHfFJw=;
	b=Iwjva2EpspFt9Yx6vBsAZiUgvqCE/rXm3Z49cGGpLeEXInQWB/wHtxmHtliUjSGAvR8v
	 6e29AKRsQ4W+XEIdCo0V6m5iGzoOnz2wDOoakt4VDw/7T2BQuSV2I78c/CDDOg4e2Mxk2
	 xJxDJA9EDUN2PxuqFJHmtRVarH0G/XprrirdbYZ/pohFogXVh1d7ZXJHPFzMU7toP6Wi9
	 wnD6mFZKiIqCLmxV5Ut0OW1cJXeLOD5c3PZWL2O+1GLXC2W4DDvo2Wg/EoYhQHksUOzl3
	 iLaINMPDpZ2IvpOgto9I/aGkcbNiAzpH56kPCm2gmIQiLXrp5U7o/1LZYHFB+T19eJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTgjuT3H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TY8Ct4sD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA87606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BA87606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTgjuT3H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TY8Ct4sD
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRcTq3119755
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:45:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Dw04RDGHghD68UWpwKM1ACrx
	+S9Fj3WiIh1ggxHfFJw=; b=NTgjuT3Hyywh0aRAhFVcREHcsYFQ66/HjnfScd/H
	H4GLHib8KQEMJsM8drMS+ZNpHrzJSbhYUtUggjYTcwXwO82+tL85DrTGaiPh0nf6
	pr9qLTCmzha6ItGWnzxcBWWngByh4kxno/hopMckifBgFKk5xWSJt7eRxPZmRQGk
	ZCSOlO/4s9d9jN7Y++72Pk2kD/46+F3ZKmxxTB9neLJ5CrfUEqaJzx95Ym2Yld7P
	GYoWOjsN+xcmh6plnR+jPgwQy1+sJfo4YOndacLogmLxSUxU2mZKyhY9IQg+wDZc
	TtywtxNBc/aNB63tZ0qnkvWckuIN6A+iW9DCNZE97IlZ0g==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3tchp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:45:13 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso3124109eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797637512; x=1798242312; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dw04RDGHghD68UWpwKM1ACrx+S9Fj3WiIh1ggxHfFJw=;
        b=TY8Ct4sDUJg5V5lubff9QILWY0R1qQwAfxP/nvL9qkawPQ0QiERPgJ8nNcIHt6daEg
         ParZTFtPV0fI9qxZvw+ZEgbILZ/oH6qy28s2svJm19nYaFL5zFk8lJvAeV+cAjkAaSTv
         XWMZQRfe/7THhQNK2/JXdTc3CFGa03SO7AVn8nUVb7LS/O5m4omAQs0yBHKRuMwIJMMZ
         x7ukx6cecmwswgOUMLCvMLFPd4A6Cj9TCcB6UmAcQB2hOB8pjgsGyl3v/mTyBc6kuGij
         1oeepXYCJiRoSGjUY4XfAZgpHT4OmaTODrTDMN1AvpeqoAsxSDByzj3cz1/XXhI2SJlU
         dA7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797637512; x=1798242312;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dw04RDGHghD68UWpwKM1ACrx+S9Fj3WiIh1ggxHfFJw=;
        b=W5JV0XgtOBXnkZgiQ9o2X/5q/oCcfnphNnaGvQ9YYstkV7qBtW0Dx06wOpU1OFXHTz
         HhYIwNZkZMnPhwtoxMR/JCWjXFeYPyyXjnHx96rqwhfKA7A8JnSMwiPpNgOFjKXPIG6W
         HGWVxoClYdlqoccDqr+yWgepZFtjgw0c7BphDzRgMbLktu4ZKjezkT8MqVV9KzY4xE2A
         8KwpqYgfAzr4sRMGHBEWDPy0Ojz3fMlkVKu6SxbunXvRbXtWlLXQ9WqowOsiWsb7OLO8
         bbhSM8WKtmXnQP9S05FnTF12uz7+Fqkgh1Y/X9NdRIME6eahEFP76ROzgBz6Q4119U6X
         Wfdw==
X-Forwarded-Encrypted: i=1; AL+hErEZhIw39cdUHNptppH25iUERPnsTvTJtgpN55iCgu5OdGhMy2Uou/Hgx/rLrIKQQyUT5NWDd3kDunPoy20=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8LfXMJyfi5K2COwenWxUqD34K6l1Q8LPacXJ0gsRTeKhec+cn
	Mqon8T3qhRDCW6qvXTQZjmwS2GJFRleo6i85f3dhCsko2z2I+45D43MS09HXewK1Rww0Wq2f0l/
	6NIE0zSB2bNyy8h6HyC/3m0prfF517JvZbxs5vo1zmlSqUzy7yypGMxwTc0cL/4JljPs=
X-Gm-Gg: AZFdTZdHPv/LgZrlXsXs3/SClSFCYIA8+mOlbrA0uKkl/BHDcuDz9KHhZ0yoOfei7b4
	7HnJcV4gD15c9Udbt/+fU4UQOGGgCr72WGM3LqETMf3E7cTM1IN7g9FVIoXYYwkljzjbqr5FhJv
	mow6PjIo5f9gFIdtaNYKzyF6/yubAzi58yMw7JTegJpbqS7hxyN03AjBm0BDb1FAh50OQy+0Oj9
	Eyq31u2RMUTqTht2IcjrijTLS1/4859xf/KN2K7os/vXR8xdJMYUGuIbEime/1bmVxhbDGAv9l6
	F/jCOFl4iCwVtIQpfa4BvtYfzJFPRA+vojiGs0ZpbSpaRZgCOoNzVyffQiV35F36HGXu06nECbV
	4RPo87iWZdYUb8cE3PUADxClO3itrpyxmC7fPS540LV83uaYEt6oCP8ZQLQsbE55+7T+eHj5Npn
	ApnNo0dLNeqLhUoJnGGh56Lj67Mg==
X-Received: by 2002:a05:7300:cb85:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a9a3af162mr137567eec.23.1797637512000;
        Fri, 18 Dec 2026 15:45:12 -0800 (PST)
X-Received: by 2002:a05:7300:cb85:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a9a3af162mr137530eec.23.1797637511371;
        Fri, 18 Dec 2026 15:45:11 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm250430eec.10.2026.12.18.15.45.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:45:11 -0800 (PST)
Date: Sat, 19 Dec 2026 07:45:05 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] PCI: qcom: Mask PARF_INT_ALL_3 events on Nord
Message-ID: <ayXFgQ0uMEITi8C8@QCOM-aGQu4IUr3Y>
References: <20261210082249.828845-1-shengchao.guo@oss.qualcomm.com>
 <20261218190646.GA3027310@bhelgaas>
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
In-Reply-To: <20261218190646.GA3027310@bhelgaas>
X-Proofpoint-ORIG-GUID: AkFptvN8bsneCfv8hraWm-H7u4bl8vuo
X-Proofpoint-GUID: AkFptvN8bsneCfv8hraWm-H7u4bl8vuo
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b25c589 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=ji4-GX6csshvNUGukUAA:9 a=CjuIK1q_8ugA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5NCBTYWx0ZWRfXzzsrSmJtog9B
 7NeCIvUuoHp99eH0eYbD7+E662fYqDHXFq1X9VQ3wuNMCNwyycPcB7R4f/KCfgFnBSVoP9jmzUZ
 wXVoFMUOA64cbQfaumFNK2WvSRuCST2I2FAEDoU3fnR/JypMcOtk95mgkxZIjxJ/OUHmhqfrT9M
 K0CSlwimWwjPInJaYx1Ass7AjkLK2CtSJtZ7mx1i2f8SBipt0LB6SqHgo0l3oTgkF2peW48qTM3
 9fuNAgb9HjDF48wHtvpjz5/saaKNhujITiIGSSdkoE56FGDzhoRfpofyc2D8C3IbGv9M48R2RKV
 GGEBQOzDbW+KL/n2K87qKtcz1AqJ//Nk1yVFdInb+laJkPbzsn/6MRwpCIvsJiFVOhtCef0UB6q
 r6cafjp+2t3ho2NW4vLCJRvl9wDhQC5kzYcheTIKurvqnR1J+SOse7PpM3cPFxrHxFUETPZcX8m
 byGmXnk3zy79lkCGifg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5NCBTYWx0ZWRfX+HqvM5CG85Eo
 uBrM3bgU8uujxGcwhsoDUQKoLn5Rg0IC5V41i8rIzhKV8nhB5tgNzh2oWn/1PH+wFJ4JN/tHYdj
 LNqyGieqGNGzy91cuNNvy72be5W9YFI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180094

On Fri, Dec 18, 2026 at 01:06:46PM -0600, Bjorn Helgaas wrote:
> On Thu, Dec 10, 2026 at 04:22:49PM +0800, Shawn Guo wrote:
> > On Nord, the PARF_INT_ALL_3 interrupt group is unmasked out of reset
> > (PARF_INT_ALL_3_MASK reads 0x43fff), and its events are routed to the
> > same 'global' IRQ as PARF_INT_ALL. The driver neither handles nor clears
> > any of them, and the global IRQ handler only looks at
> > PARF_INT_ALL_STATUS.
> > 
> > Some endpoints send a Device Readiness Status (DRS) message after link
> > up, e.g. the SK hynix HFS001TFM9X186N NVMe drive (1c5c:1069). This
> > latches DRS_MSG_RECEIVED (bit 12) in PARF_INT_ALL_3_STATUS and keeps
> > the level triggered global IRQ asserted. The threaded handler then runs
> > in a tight loop with PARF_INT_ALL_STATUS reading 0, starving other work
> > and stalling the boot (RCU/SRCU stall warnings).
> > 
> > Mask all PARF_INT_ALL_3 events and clear any latched status on Nord in
> > qcom_pcie_host_init(), after ops->post_init() and before PERST# is
> > deasserted, so the mask is in place before the endpoint can send DRS.
> > PARF_INT_ALL_3_MASK is reset along with the controller core, so doing
> > it in qcom_pcie_host_init() covers every path that resets the core:
> > probe (before the global IRQ is requested), qcom_pcie_reset_root_port(),
> > and system resume through dw_pcie_resume_noirq().
> > 
> > Fixes: f75d2d64fff1 ("PCI: qcom: Add Nord PCIe controller support")
> 
> Since f75d2d64fff1 is still queued and hasn't been merged upstream
> yet, would you object to squashing this fix into that commit,

Not at all. Feel free to squash, Bjorn!

> so
> there's no bisection hole, nobody will trip over this tight loop, and
> it's one less thing to backport?

Sure, it makes sense!

Shawn
