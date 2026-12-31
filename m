Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798688019;
	b=ofX1aJqWiqA++fDeLQH7KRd64zgVxLTwNztl/ijROtb0IsKvyKL7Y/11EaoMwONv6b4Z
	 FwpWulPHfxA/i9APuuN0p3zcgDdbitM8ZlEaYrXJ7VLRZmCS8mwdXayiSHsqQIQ7JS60i
	 EJtQ6GvxVSWiF46FNkeiHvnJOb7qdTZDyLl9IDxRt7pCk+xZ9ZzgmSqLA9P9fK4il4q56
	 LJYKWAMHSu1nfOuUbiKm/RyW8dELseaCC5wgtC6CL5kyo7h8ha69Qb/JZW28sc4YOwCUC
	 XY1pv1IlfGvJj96o15PyD9LQxzlquwuIinVypezOsp8OoF6w4QuKUP94ONkLdKWNqCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798688019;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DHA6bCHPwqVE0N4zarZs2p7H2eNg/7siuFihHzVo8Fk=;
	b=o0aIhNKn7lRTlw0CZ+wYWWKs9XlTEZYtQQ/XIoukgW+TUrjuV9eZZ2YbhcAoe4ttk61M
	 ecVElAXy7adqTFJfAAtzIB/0ThBw5mr3Sbgr1f+jRJ5PJ2UgUybNtUOjh+f+Lpj/M/fP/
	 Dtji+SU7AJu53/7mxHfdPW6k6UghKykjPHpfVxe8qQLx6wP53NZYQXZUvPByESW+i9xt2
	 LSMkBSCUqnnXgWK3zUIDnt92k2Ih67fDm3iPSnjF6iQIYqvtcsqcfPJwe/iRjYKRSqgfk
	 z3LR+eLnjpFYyRJ1pgni7yiZCFXECMDH6OoFbYOE6nLZFQA1bc0UZjArhQrAps43eUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BXxRc9Na;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iem+cn21;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44443606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44443606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BXxRc9Na;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iem+cn21
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26Hc93854495
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:33:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=DHA6bCHPwqVE0N4zarZs2p7H
	2eNg/7siuFihHzVo8Fk=; b=BXxRc9NaL7N6i0GfUBOumAP2c5P6boszGEl9llTG
	2tOqBKrN2ReBHyvhJlYdtYWH3J0wfNWmTyQkm+ttGaZejbrlfN73jtKWqmwujnHM
	4pCne/pbyTOpos8WpKBXTZYpSMcdxWEP5n+VQ0JX6TeDTnmahYO5RzJSqJLOs9sv
	8XE2IzEKQWln24MYoSadyV3fZC9VDHL0VXclqEIa2le9ic9LYTpnPs/1c9tq3asY
	+VBt/fc5q38dHiQD5ysR51InEu092LSAuhotBeeEizTc/P4RIJHPrqYhIC8Uw0SI
	Tftp922iXdq8QL/64a0N9fYQa6ykqxgRDqndTQ9FjW4+Wg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw9bx8q58-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:33:36 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b930598cf0so10027132b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798688016; x=1799292816; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DHA6bCHPwqVE0N4zarZs2p7H2eNg/7siuFihHzVo8Fk=;
        b=Iem+cn215/LrCGbBen0rWsknOp4VveYlO6QIWNA0eXkL2ti+u5g60Otft1/h6GbBot
         KrPQDCs2RItZJPVcA1rWSSV7FZLHYABUZOzA6Pz3LOq3rxgNPAxv1nVKgfHTtD3BxaRr
         StLnL/gGovkAkY5uPD8eG2W2MruK5HOiJoM52Ecq3aWI4GGifFz1U9xQkaULFAPCtKrC
         gefiuGHUOIidGtN1gLtu6y6367WClInww9lmYK6Sz+gH5WywE8kJAcTd+rQ3fHLL3/pS
         eumNJ3Mv6sJZ+mtkKnM3nMVJBHPLelnzdjA1Qc4/Hfcfq3e+RQXSY0CJoH+keENQkupf
         ux1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798688016; x=1799292816;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DHA6bCHPwqVE0N4zarZs2p7H2eNg/7siuFihHzVo8Fk=;
        b=KrmLtDcuyYbIzWT/6Gxtk/F+PWTump+wrYcMZTGPQN0aQZNiZi5XIvoGsDcOOoOFbA
         COqf/1GtAq4d09HQCL3ryxrGGZQ0+zO0Lof3gwYJK99SlyWr380gSYiWBVwbGVuAXb6i
         ztoVcdye1vVkFIT37AJQyXJfzca8qa5wwM/d55tbiCWdEOQtz8qYORCYYl0brQIwau6I
         PKWv92PYKRe1aNbmm5hFezs/xn92x9CY/viUZL4qhYaCaKu2D3IweznQBuouyaJmj8N/
         NiBOrS9ycfUBD4ypOh8UE8L0CxPtj26Q5k12tgwhPBn/baC2z5FL84/UgDLGX9enfaCw
         yCLg==
X-Forwarded-Encrypted: i=1; AL+hErE5rWbPjzaz3/ZyZcINfMPfpL8b/ul15ojob/uxwxoN5gpeZIZ7Yiv/GJFRd6qxku+JY5qFHORyt2ZntC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHU4S/W8ZPArRJZovJ6kjNAusHMcFppu4RSGrGTXvto5w3bg8Wd
	8QT7hkRNcZSvC4oN6C1jWvaGd8oUZsaais/CxedbR7FFNosVuCT9GNLvaXTX8O6pMvGBOVoDlKe
	mMYKzewBELYp3+WwnKvC6HofqCrJ3TuMQmSbvRQSQuw/g8bZO9qQ1tf8W23tO0WWFxZQ=
X-Gm-Gg: AZFdTZf7ZcwnF/BQ6GNcWBjUnnJ2zhWd0rFFPgGsVaJY9Nfnp8utBJRaHdRqJ1Xj4Oj
	4Wza9LvstpBuqmoXz/icf9G1MvNNENGt/iMO6NmrUZGonje/S53YoCyLrounCDsb2fSZNEXQzw4
	kwJCAlND8vctdndElNklnyg4wMk33BLSwfyJzkz7GxNQCRdSLb37nS7r8yHMIbN0eQE1PNn3ZF9
	vAN5hynoKvWGri7iTZaQdmmvo/um0+KPXCQSnhaZ8dhu5mEIDbsi3SrLq/UJNcz0YJNOk0T0KJ0
	Ssm7j5jAmzjHofVFt9ZeE6gY8hByKi/cEc+vdiLfMHDCIykKuLVXU/4curqyamK+aE5yp3phL1x
	pPFK7HnWsN9kcKcuQyNjdB04gbGltEtuOO117Oe1HduIsBoiL4PWSrg7Le/CI3O6tROw/FcBxEL
	B7NqRCM214dEdDVEKA6fPM
X-Received: by 2002:a05:6a00:2e09:b0:8f2:3f2d:3812 with SMTP id d2e1a72fcca58-8f274d930b1mr23614827b3a.39.1798688015917;
        Wed, 30 Dec 2026 19:33:35 -0800 (PST)
X-Received: by 2002:a05:6a00:2e09:b0:8f2:3f2d:3812 with SMTP id d2e1a72fcca58-8f274d930b1mr23614817b3a.39.1798688015428;
        Wed, 30 Dec 2026 19:33:35 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm26084787b3a.22.2026.12.30.19.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:33:35 -0800 (PST)
Date: Thu, 31 Dec 2026 11:33:29 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] pinctrl: qcom: lpass-lpi: Keep the LPASS votes while
 pins are in use
Message-ID: <azXNCdRRJDqwTEAu@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261217034527.259113-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261217034527.259113-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-GUID: 6rBa3KxAIhQJa2aYeyQcOWWCj4TU7Z67
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxMyBTYWx0ZWRfX9vrGKRQEoEej
 ltDkbrCaY4ynRz8/8z4UIk8dzc3C6/Lboi0wyRmrpMZCEin23vh9U+dgcFwlXrwnpapv7XuWi+m
 MJ+DBBr+yGuecS7nDI5iZ8+Rcvg6gB2jjeAPzyQg747TbPwscN3tFgLwy/1tvc0jXyfwXpcYYVg
 Dpgn3YyT35tJXwaMzZ79LKPSvTeO+cl/Z2ReMNNtLrkRJHF5NVLW+ygxn4TTeqKn71dk4/QqNV4
 8lHH/cFtHxXfNip18fBGSqJw5LoH/OVWIv4Egv/QpF1bYATlC1POiSzz8K4Ih+LLfB0qPp2ZQ/8
 StLgCTwMx/dsDkpehUFXwteTuBfTRbGCyuVbNM+x5NrPS1iDcMCl/gZg+1lg2siHavRa7P+pg8O
 l5xwsCCt5bVRw1Nf6PHe6Dl3qaibnad9bwDZ0EwchP3CGP1pGKafehQEkC4T7bZ6EU5MECpHcVg
 KGbA+ETF5W69UHBuLEA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxMyBTYWx0ZWRfX7a8+zVPIs2Jk
 ZCfaWXF7CAWEDGFyxVTORGoK4efP2c/7hlp2yD+IajIfkHz1oAI0drqA+XHxK/dVX7uVWgGdYjE
 k0H6npYVGlAXcJe+6MAFcaAtTZzhwSg=
X-Proofpoint-ORIG-GUID: 6rBa3KxAIhQJa2aYeyQcOWWCj4TU7Z67
X-Authority-Analysis: v=2.4 cv=e9qT2qp/ c=1 sm=1 tr=0 ts=6b35cd10 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=PSaftAtngRhjnNTBEN0A:9 a=CjuIK1q_8ugA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310013

On Thu, Dec 17, 2026 at 11:45:27AM +0800, Shawn Guo wrote:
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
> can still drop them. System sleep still forces the pin controller to
> suspend.
> 
> Fixes: b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock framework for runtime PM")
> Cc: stable@vger.kernel.org # v7.2+
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

I will send v2 to address Sashiko's comments.

Shawn
