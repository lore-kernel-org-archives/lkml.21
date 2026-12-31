Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703507;
	b=g4AbOet1lBEsyiIAIZ558tY+iHPW2AgLzPxKh6Y9Lg+6LUwrxk1TcV5FrJjtJ0M6AdR9
	 XWjp82uyUFGH3oCQYa/YXyMJE1YbCV2/kybnLjdouFsDt/vhhilQ3/IJ9NqWcI28bDLI0
	 KqfywuHX1Fyr/2Cq+RG9cPdpkZ/X16C7IaD+Thwv/GjpmdBBcR/SX3yCvpMcyF0R8luik
	 PUlLLQktAzdvepW3ivgeWSf2wh9ZMvmOsGGCnkXMgQ2HtNPDNOhEdffBtgX7Io9sKlPui
	 5x5ARTfz/iuuXjy8uLkEA4kleYhXFlqhEI6VQTHz/2aRmEVP1fB5hEAVqPxOCemj5Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703507;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Fj1D9pzfXZUFJdyyTN+rqbm/5H6RcLmuFFP01bU2DZ8=;
	b=WW0RigbiH3R0yrXOKj3xMRctf9/QAQwL2mYMRzN3LNcw+5CknMlSx77jdMFJxSVTHjCK
	 M/0lKSRM6i/P8earpNk55klEaiiqDSvIjH79FC5chBeWQFbzpTRYYOuvLy/ROwLC9qUtU
	 Yi53CgNGRCYIoLAVYYJpmMlf3gU2uEmBypeT3aYNAAiZ6LfGap/iRVpgsRaBMjULG95/o
	 L7ZQig1SvYJT+YsVqonCIU3xH4Ui7hIhisvbRF5FUyv+VBamzi486DozR8Vh1IU0ChDv9
	 WIfzyevp6E7azoL2CxtVb57rLg1ds7lmxBYATzg9dEt+qual7Dd+vwdMdrFJ2IBlEXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=akGwBuvs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NbP0Ldxk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943E1606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 943E1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=akGwBuvs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NbP0Ldxk
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5uj4p2840048
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:51:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Fj1D9pzfXZUFJdyyTN+rqbm/
	5H6RcLmuFFP01bU2DZ8=; b=akGwBuvspUnn59qBeWcLgPTJj70/Sp2wS4vveIJZ
	yFCguHUKRt3edYUVELqtAsZ68Rfye+XRnxkk2hQy/O1ujD0RF8XcgSZCCbI/NZx8
	JKNUYBmkkrHogf0DHZePd8MpCTj88OadHjgD6qi6mInHEzebi3TJyAJACEZXSLzx
	qgI1KlEf5ofjyy9fRAS9cRq8Fx20AMj1zyHSQqHFCv/s14mofb0wNbM1IVd4/22D
	iKwXOemSYf0+fvXjUzwsObd5YBTVAg4b6yI7l4QoOxkyNM9CBlCk5qSFkmDRALoe
	msUrh9cNrGR6xjFsYo+Gn6F7dCzRHDoxs2wPcVNUoFuyKQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawmub3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:51:45 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7316bfdd6so76475995ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798703504; x=1799308304; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fj1D9pzfXZUFJdyyTN+rqbm/5H6RcLmuFFP01bU2DZ8=;
        b=NbP0Ldxkio2dfkyXnY+59MfHznMA8x/yj15vo1hXv0YR5Qdfy4AG8OluuGEMon/MKZ
         fZRI8hTquourjcZjfEbRONgnQekAc+hyvjKDbTx+rWnvtkQpDdfgY6bM6PxTb8zoiYXZ
         K19aQi0iNThpE9jvx9jmP3B8aP9A1btHnonDu5jOs9JxAwbG5At5MuBIpva/772Vsmpb
         hGBgh327k+bldWBxR62oTDw7gYB/q8cDl97gSpHkUX+G7QPrUwT7DyyZ0QFLUJjCVWDU
         VDkz0eAkbEl6LVfCpEu49PTd22LM/PS2Sip6pqNYQ4OW721QH8HUfov4khGzRaWYxYNr
         qA1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703504; x=1799308304;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fj1D9pzfXZUFJdyyTN+rqbm/5H6RcLmuFFP01bU2DZ8=;
        b=eHQP/U+9l9Mz14TaO8YRgTChn31uY1CWlPPtaDTpIF/0oicxvGICoES70EZJVC3JUR
         szuOXt0M88Ifswhgs4stREPLOcMSD8BDtyL8CIFsiUkgKhliPk1bpo9o72STgHO+gqjS
         NvW1l6zAVKDACaUjg8pcv/ynoCaGMf6ckoRWVfwP/oQzXgd7LmpgvhrSEp25XF4iIMUE
         VAfCzQdTfaWmikpPIMOjIbM2HyQFZOgEeZlaxk1jKYa7MWmLakT88oa4nUZyALkGNVeG
         cgH1v0vI4Ym7vEe+hG9iP5HU/ZgrEXerJmBk3Zuh85S36d1eHW4TCVqcqgKxHsBdByoA
         pc0w==
X-Forwarded-Encrypted: i=1; AL+hErEYH1Rrj3dEnw0JTNAPfg+7VB8p6hme2oefmr7UpYMiCByAeSBn0VQwTvV+nmPy7XQ8oh/Ns74igvEw/CE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFK5EE3r/47IyAHaGCwc5ANa/kYg9XtuqGVAMWhWKs0s98zwYyP
	3YCenhzJnZzWwc2hB5zRycmomg0Th9Bt6K3p+Lx5cf/tnM4HmZm0hf31SiSi5rilutCmrlTXUqw
	340BsEvaDGw6IBR4zitHV1/9G9wVvkxF7ekn4UwL2+yXdbKO5fqQJxT+2tLJ7D1auzYY=
X-Gm-Gg: AZFdTZcEYlwIPm4ALHtETghcZEZHo9mIImK2SdZVqQi16srjgopcdDtkeqhIlkJeJoK
	E4KEDy07sUCXEwq+3LyVbuWlFxYN1Uiov9fKSoa31KS0C/JAgHupz6qkcL8VZbi60xJcneDQ0aR
	U2G7tJ1QOxKOagrapc9gmqtflPkMC/q1g/+v6H1xIaRv0FvZE6ev0xps0XnS2uw7azUCMs1AIGj
	DX/++7fKsM+Db15cHcCEmjLhE9Rcj3HORaCcYVgxXBnhFYTDtlM/UdTwzPO71NJcV7nUP8YhSjX
	sRdPoeyUpkypl6RmXuywIwLs2fSEDswI7LtoCOO5h6TZs2/ZmUaMfIu5cvzhx4rkfv/bzOoYGvI
	iCxd8E8QyrGv+P9I8waYG+vTsGsDoxxHjYID/7gejvvJkQqMOWrwLTSIAY/KZlkSjIImL0f5Qjm
	mPdgmAoS65Dy2YT18tOIQZMtA=
X-Received: by 2002:a17:902:f60b:b0:2f8:8b37:5197 with SMTP id d9443c01a7336-2f88b37527cmr22100485ad.58.1798703504296;
        Wed, 30 Dec 2026 23:51:44 -0800 (PST)
X-Received: by 2002:a17:902:f60b:b0:2f8:8b37:5197 with SMTP id d9443c01a7336-2f88b37527cmr22100385ad.58.1798703503833;
        Wed, 30 Dec 2026 23:51:43 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7610e4ff8sm197094875ad.31.2026.12.30.23.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:51:43 -0800 (PST)
Date: Thu, 31 Dec 2026 15:51:37 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH v2] pinctrl: qcom: lpass-lpi: Keep the LPASS votes while
 pins are in use
Message-ID: <azYJiafmeRgS7ikH@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261231034240.2253853-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261231034240.2253853-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-GUID: ltjx1V97TLnUQ8PerKIntNjLe52OhD_F
X-Proofpoint-ORIG-GUID: ltjx1V97TLnUQ8PerKIntNjLe52OhD_F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzMSBTYWx0ZWRfX0pfxTjJrivKr
 oAn1wYSDW5bLCxf9KKim72rOA3up8cP+d0GY7ZdJXAqoI/IXxsVFpYPqDHO7P5ycIVyviiOQqq0
 KQIfz/73m4xLl7wHMkbuL6DOr5gQCUw=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b360991 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ReKTXr2ZSnWCZxxklgYA:9 a=CjuIK1q_8ugA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzMSBTYWx0ZWRfX/TXnhWDk0l76
 n+xjIArVdBMcdvOgGJK6achZh7NovfpN3Dbq/g0U7LD3xTaiRheXbcn08fFdQ/YbaP5GpGoIL/e
 +EOxDQpYFafZ2a8S97lNsoce2KSWGSkcOKOtdnWQGu8ncHOrr/UU6WxPaeuL3hhwMf9k9RN16ni
 kXxl0F24iEvgGVfwm1jD1zhTQWy4BgJGE+2u/fLNDUuqL3Pc1/zu9hso4cdWTUAxi8ZymoQBAFg
 +vWXzL4L1Msvonc3urGLQ+bef5SZUrKoOj5xlv5Kg19c3sjQX1Epvbt2uh+8FvHfhl8mTO+6xj7
 8bemvAsJMxGkolOhU7wtecpt8ir5ojL+E9Ak3f3T1jWX7U9mhqsgnGiGC+BVJHX0lvKYMFRnjxU
 y+OdXPoOyhtHk6runc++g50oGWEVrXdMKE8An6NjKI2XK1rsYwnkbW1xWE+cUf6nFfzMTA45CUI
 JUYMZcSlBaxshusuAmA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310031

On Thu, Dec 31, 2026 at 11:42:40AM +0800, Shawn Guo wrote:
> Since commit b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock
> framework for runtime PM"), the pin controller drops its LPASS clock
> votes whenever it is runtime idle. Its consumers being idle doesn't mean
> that its pins aren't needed: an idle SoundWire controller stops its bus
> clock, but expects the peripherals on the bus to keep their state.
> 
> On the Lenovo Yoga Slim 7x, the SD_N lines and the SoundWire clock and
> data lines of the four WSA884x amplifiers are LPI pins. Once the pin
> controller has runtime suspended, the amplifiers are found reset at the
> next clock stop exit, with their device numbers lost. Enumerating them
> again doesn't always succeed, and when it fails, the speakers stay
> silent until the next reboot. Keeping the pin controller runtime active
> avoids this.
> 
> Hold a runtime PM reference from when a pin is first muxed or configured
> until the driver is removed, so that a board using LPI pins keeps the
> votes as it did before that commit, while one that doesn't use them
> can still drop them. Drop the reference from a devres action that runs
> once the pin controller and GPIO chip are unregistered, so that it is
> also dropped when probing fails after a GPIO hog was configured.
> 
> System sleep still releases the votes, as commit 55d571be69fa
> ("pinctrl: qcom: lpass-lpi: Force runtime suspend on system sleep")
> forces the pin controller to suspend then. Without it, the reference
> would keep the votes held in system sleep as well.
> 
> Fixes: b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock framework for runtime PM")
> Cc: stable@vger.kernel.org # 7.2.x: d4a6257af491: pinctrl: qcom: lpass-lpi: Move dev_pm_ops to the common driver
> Cc: stable@vger.kernel.org # 7.2.x: 55d571be69fa: pinctrl: qcom: lpass-lpi: Force runtime suspend on system sleep
> Cc: stable@vger.kernel.org # 7.2.x
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Please ignore this version. I will combine with the change below into
a series to make it easier for Bartosz.

  pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power collapse [1]

Shawn

[1] https://lore.kernel.org/all/20261216131607.242430-1-shengchao.guo@oss.qualcomm.com/
