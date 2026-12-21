Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860831;
	b=cGafsPu0dZhQyNjv99mfYGIG8EkNohEtGfp54z3NTElqbFgv9qpajYlDSW0HDxUO4MHb
	 sT2s/fXAIdpZvgTtcZeHJfd/ERsFyWjuEntPt98YOkeQqE4C1RG5xXZz5RB4BChaG4Tbi
	 O+dOiFcHgF15aKKqb8ml9ogYCOEG3pHvR7A8okyT+R3W0uuhX44HUnaaqyox0ajsSewac
	 k5fTCqPCdWAVSryelN4JBhOvILI8TAB0e5WdIiY1DNUa9Ea/pnb+Fo99AEMJGMU7q7ILo
	 VDS/NH+eW6YXvHcO3UxHlmMdgB5mwUff1kOvRjAUs/Mink5FGqpDCGkYlc0iUmmwn5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860831;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZYYvTS5DIGbqAwLQO6gWQPLAYEY0CjBoYuFi1nQUXX0=;
	b=LjmWfo7zcNqhzVh19LialnyXLggEECcYGIwCFV/Q2DVVGDjGp/OZ/YpzD9RwXmdv4Dpg
	 LlyV1KQ0TW2y39qFppvMxFTp5AT0PfnvpPa+FgIFB43YhsB8c8QPIkbAGcdC2OjpXdkho
	 PUENbqJ4B+UXsPzJ6bqQFLKbWOMmT0Hk5DIvYh2Zk3lVihWxMRov5z72I7QCfo6y6Xvw6
	 mYNdB9QYyRKEPHj5J9z4gqtkJ6fmLQS13o7WzuRVdQrc/bKLTw6s0sM7otk42IdLxR63L
	 M52IQ9kI8jGv4vBJYkq6wUvdgzIoi9aakGPnYQxSNyjsqemHvN++KXPh5h0mLFRSaSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XNKyNrtP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jk8OOyVV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 909F8606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 909F8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XNKyNrtP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jk8OOyVV
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUwha2924290
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:47:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ZYYvTS5DIGbqAwLQO6gWQPLA
	YEY0CjBoYuFi1nQUXX0=; b=XNKyNrtPJsKeixqq/zu4z2fUaJp5YNtyS/W8Vpl9
	OdXHP67PNm0dJzsXMNyqV/IrEeKTs7IzncTnZaW8D9R3y+rQvIYzhj8l9rzJ5Z7m
	Xtfz36BDmj+3RqbRcTJqfSJjUoTgl8pf1LIABz7tFLOgqT40kKWM4W2CjvZ0ACoX
	9DFy7hyB5Rsdz/p6t3InIwfvq55osBLeIn2f0B8prEUEsOSw/x2NDi/VWB2DRoYD
	5BjQ+qpAPwsZRVKrTMCConruWyJI3SeWKYwnifXKijdAwAjzpgBRrOM+pJ6u0fL/
	spmzuUWfdn2oOjwGBupKqwpNw7dHoKBXtv9Y0K6BDaN3aQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jscww-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:47:09 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dd8e051bcaso143506137.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860829; x=1798465629; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZYYvTS5DIGbqAwLQO6gWQPLAYEY0CjBoYuFi1nQUXX0=;
        b=Jk8OOyVV/fQfaO5MTdOhdosYNcdRatd8A3CfIHjMRVNYjhVFVH+kG3o/St1DDNbvUU
         38gUPHIdNqxbpP8p3IzOYypIscf586SAomSN0FaBnjWLxgIP/r8pZ4BYZYr/1ecq6fMK
         q9pYhk/U+32E05A5b3RwSG2Go/XTjEqccuzixWg0T0SsQf4dh8pECixtWlHVSxSH+GSY
         bz+pAXJADJM1aReH/jx6PHndDh1gAv5H1CJ5N/ZsxoX2sV9OZv/o+t/JnyUkLfqBjxU6
         m2sku6sAS0DaJiL+twqYoFGItJ1VMfRadhgF85oqwYPj6EqZwHtHiQ6tAESOwqhwW2yQ
         tXew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860829; x=1798465629;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYYvTS5DIGbqAwLQO6gWQPLAYEY0CjBoYuFi1nQUXX0=;
        b=24wOOe0s2pWMarR5Lf0hdgTG7LLPZbjQT4XoS0lmqqqcaZPFbjjL082d+94HoHMPV6
         5jR8NptoNzJgH30rvMGNORrs8DdteNBDfJbWC6+8ZGs2v5prvmQr0zXz78ZTMCTE6P8v
         X+cwnZE+HwYPVi/9np6/WSJartUEiIw3dMeHC+0cp/v7bQ4JyY+uFY0AOsY4qxvGgTY4
         9Vaa3IkzSCqvxdvs5+eh4IKBhGCHE5Hych910ShZaDrp3heUiNxBcRRzNbIEtIazV7N9
         I8jEpM/fVj0AYVHISOqgz8gUwxeX6V5ZiWsR87DJwjUBaaCb0uoyTPC3fiPPwbze8rLe
         mkoQ==
X-Forwarded-Encrypted: i=1; AL+hErHt0fAq0YsLVDyEHXQs7Yp0/niJwQ8/SK3y5fiJiXoeALNTdyU+zyST4/dAEPAwbnwYXCXu9etwF06q5Wk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwd4zE8NTh+9bfBI0EKU7z9gHeAh3iQzD6jRj6M7gyHvu6hOjW
	7isKWIIAWw1EheMlWra7iF7UAnXUwCmWFXr7OdfWcND0+W9VFNKngtSaNfkv7XQSKQhNgRfKiDH
	42ZCos1S1/tkWV1yR7K0iItvXlVHRBAc9sMyxeUIyPJUyC1ExNZ4y6WBoAxcInCvP0yk=
X-Gm-Gg: AZFdTZdzUMOXno67dUAz6Ymtek1AEYX6BtuqYN2RMJm3SD+qCWwMUMIrAzu7xCyjaRQ
	YhWsMuS1gi1hNmz+ojsvZXUCvxygGVae+BPnMsyOIlKfiQQReUlq12ErUU5SuSDXsoS9ygB9IOF
	gHnDa29kIBKtz1SXYHfywBI/7qmcM3+a+IIN26ReD1L1GIZrOde2sfhjUSL1e4dMCmGKgioLaTP
	Fe2kC2s/8+3CB9pRH/NUtSQLPcNeMGOVCH46d+sWgLpaId4yXnpnP9vi5ICS+QZZ3ipRuDMoqP+
	CWR6dkAeQ3OUWKU9e+7zZl4d1jJxnYdNcucypY8PGG8KVu6ClQEuookExic10RSNnPQjtm4snVh
	oNUGefI8Z65dHvs+egXWpMbuIr89oae92mnjY0vwc+bHkYH45A+jhCzkMnI9ERgFdMtYLOy89Xe
	GrgtxSKb2mfqY+hjkrQ3was2O03nufPQLv9yu5JGOy/6BSjSHpxQyUA8kX025uXG/zgAtXLT7J
X-Received: by 2002:a05:6102:5344:b0:7db:831e:8dc4 with SMTP id ada2fe7eead31-7dd90346571mr1913347137.5.1797860828787;
        Mon, 21 Dec 2026 05:47:08 -0800 (PST)
X-Received: by 2002:a05:6102:5344:b0:7db:831e:8dc4 with SMTP id ada2fe7eead31-7dd90346571mr1913336137.5.1797860828240;
        Mon, 21 Dec 2026 05:47:08 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9e58cdsm1436549e87.33.2026.12.21.05.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:47:06 -0800 (PST)
Date: Mon, 21 Dec 2026 15:47:05 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Robert Marko <robimarko@gmail.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, andersson@kernel.org,
        konradybcio@kernel.org, abelvesa@kernel.org, ilia.lin@kernel.org,
        rafael@kernel.org, viresh.kumar@linaro.org, ulfh@kernel.org,
        lgirdwood@gmail.com, broonie@kernel.org,
        angelogioacchino.delregno@somainline.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, Konrad Dybcio <konrad.dybcio@linaro.org>
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
Message-ID: <p4jxhr5ezmxi3lqtiof5txfzj2rt7xu5pmqlyeo7gjc5nrdkin@iionzgtkyeq6>
References: <20261201213534.343361-1-robimarko@gmail.com>
 <20261201213534.343361-3-robimarko@gmail.com>
 <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com>
 <CAOX2RU7FViZPh-W1-_+jWKCE7x9Xk_6ii9800JSWPSrOseRL0w@mail.gmail.com>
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
In-Reply-To: <CAOX2RU7FViZPh-W1-_+jWKCE7x9Xk_6ii9800JSWPSrOseRL0w@mail.gmail.com>
X-Proofpoint-GUID: Uot3CsqePhvzfRitTo39j306631k9WZ7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfXyCvhmGfZl0PT
 ytJ7A0urt/4sczX16rJKmelugPgBqQYRurrxIcs/viRvIjL63ZJ3P74W/Um8bF0bnpGQB5knuIC
 B3Vj2HYEArAUzhVijfzuKVuT+18MY1g=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b292ddd cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=tVI0ZWmoAAAA:8 a=pGLkceISAAAA:8
 a=uSwl-76bPHLV_ZvB6toA:9 a=CjuIK1q_8ugA:10 a=ODZdjJIeia2B_SHc_B0f:22
 a=cvBusfyB2V15izCimMoJ:22 a=-BPWgnxRz2uhmvdm1NTO:22
X-Proofpoint-ORIG-GUID: Uot3CsqePhvzfRitTo39j306631k9WZ7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX//g9Pi01B69K
 B5J5QegLvi4VkmZc34Xaod8ruY+E9qVdGOnldVk7np4gJ3enzH6GIRYbdL9vjmHnuRJhFUlptvd
 JPQxTIt4dijHVOjJkw0RrTCWhBw2ICxssaK38aQKt7pwYVsZrzhjYoig8KNCHzKim63Af18RXwr
 UoGMhuwwQjW1ps5xsbBqfSwR+3CpU5mo+nW8thwb1yali0EN7e3LG2nB+Pucap4ZswXAKzHjizk
 RI72TlvA21BO7r2k/ftXoRQgntcpZya3erKDaxvK2g/eNZW18jVili4tWGFdsEkLWpr/fkkFduS
 JRfa7IlJbO3fo1bpvjZx8kPH9hbaKdG1TV/wzZpKqg6QnzPH1ADq5ev714dhQcDr/UrqzqJpzIH
 +lbpDUKhVOvQYpdHvPDWyhK5xqsphtcIr9w4PDGTlSL8oOR2/gYSqMafUtaCE28VEbetAYtR4W0
 ILsTZReYbnsAwyRwaIA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210032

On Mon, Dec 21, 2026 at 01:12:10PM +0100, Robert Marko wrote:
> On Mon, 21 Dec 2026 at 13:09, Konrad Dybcio
> <konrad.dybcio@oss.qualcomm.com> wrote:
> >
> > On 12/1/26 10:34 PM, Robert Marko wrote:
> > > From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > >
> > > Add a power domain driver for Qualcomm CPRv4 controllers. Read
> > > calibration fuses, map OPPs to voltage corners, and handle CPR
> > > interrupts to adjust the supply voltage. Expose the corners as power
> > > domain performance states for CPU frequency scaling.
> > >
> > > Keep controller and SoC parameters in descriptors, including callbacks
> > > for SoC-specific OPP selection and array power mux control.
> > >
> > > Based on the CPR3+ driver by AngeloGioacchino Del Regno and Konrad
> > > Dybcio.
> > >
> > > [Konrad: rebase, a whole lot of cleanup/fixes]
> > > [Robert: retain CPRv4, remove CPRh support, and adapt for IPQ APSS.]
> > >
> > > Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@linaro.org
> > > Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> > > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > > ---
> >
> > Dmitry picked this up in parallel - can you rebase IPQ support atop
> > that?
> 
> Hi, I saw the series, it should be possible to use that as a base
> instead, but it's going to need to wait until after Christmas.
> I am worried that it's going to stall again as it's quite a huge patch series.

I need to take a look at your patches too. Maybe it would be easier to
land yours first.

> 
> Regards,
> Robert
> >
> > https://lore.kernel.org/linux-arm-msm/20261219-cpr3-gfx-v16-70-34de6f321794@oss.qualcomm.com/
> >
> > Konrad

-- 
With best wishes
Dmitry
