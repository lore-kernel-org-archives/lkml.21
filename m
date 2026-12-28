Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798489923;
	b=3CXw337tmpZprqVua4+e+kLwTExMBk2RQKxygldaxWCYRlshvF37P7yZH5BzD0S3f+ir
	 9F5OKF0b8Gqtrs2P0vxk9jJPF3ufSkdNTzSETE+hj6kQyNRUcRXzuA0KBrAd9xU52FBDB
	 VxT+asPD2THcZUOOBoDHZO0B/mLraCvq+brfYtZH22WcWa7NrZPEUe0b8pD6GNVkVzj58
	 8rYxk+uoTVnv7gUpN8V1Q6o4zI3cRjL3cHtdTmIe+5bEvmzQqngU3BJbJHCvHrNCI2Wy4
	 q2EldNLRdpNQi/RnjkDIFY2v1R0r589sybU9afpMCvb/Y8MjMYDnu+TBpr+v7SkCcLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798489923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=p8e1lZ2FA3l+2QoPVV14F26OqLTpNfoAZrSZ+7AFkDQ=;
	b=IxaQG3fgnWOhkaGmud3fhQo9ctX1DCKbdrNNxm8PDDCg28Drtx/5Qip/rAjbGUMJTsX6
	 m8uCu/MQ5iEWmWpAAAlDYVessiZg+3/JqZiTm1hDh8E6GLkHE9A7Pen+COeY/KzJAy4LY
	 vLAw5c8kV8sc7VQ7cZwaL7O7aHxuoYwO6729vAFOFdI5AW/M1CJRPvaYf4qwLfjrwYMqV
	 rdtq6RpQTWlteTjzUk2QZZbvbTgkWaMzSznhAK1ijmvi1Mc75p0tQDklY58AhpkHIJrGY
	 J0oF4FPS0JBjFyfwUBMVsI+QKGbfesClNyZZsyfWjXFscNLQlPcUxPOhn2xjSIZVrVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LJtH7OaM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QkJcz0QZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC3A606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FC3A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LJtH7OaM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QkJcz0QZ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSJqVnL1728080
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:32:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p8e1lZ2FA3l+2QoPVV14F26OqLTpNfoAZrSZ+7AFkDQ=; b=LJtH7OaMHSVcvwWK
	sN9Dyj5lc00c9sLgGcR4tC0mQfT2D/ewaN1ymanijUiOcK6BRkYicMCNQgQzy3H3
	gIrYnu06PSOiRDUA2jaYFlRqTTWsFyt/Z438ovjLBKye35H2ztUK/bvv073/vXRL
	REGzSjLVm+Rd8Fz/JFoC1WR4DIr1HWMcRFGYiFB/E+FA0mOnlV5q9JbWoFTS5J7C
	PoGL9l98+4e1GbX17r+NQuEeZ9Ro81XEl+imWe14FTV1rpak4aw4KBaLqQAw61mw
	Jtx+ALqskIWc2iYAOxLx33ajNHrIR9adgWWlNgdh80pEsTSYMua7Quzlxo/rrHPJ
	elGBPg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jum1rt03b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:32:01 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d3232fso819780285a.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798489921; x=1799094721; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p8e1lZ2FA3l+2QoPVV14F26OqLTpNfoAZrSZ+7AFkDQ=;
        b=QkJcz0QZ91Bpe/+FvgGeLDpO0xCgn6IVBDk2YJZYXPnYOF+5nL5vWP9dclFfrZ39+2
         SRpIlR/xecwtNrS3/yQb3tsfXZ9u5p7BeFzs7DM0CKooBx7aMouT1Ew3wOWhN243rh4D
         8/iFsK1CdGR96UOT2BNLzG7PMtMtdwCHtrtd1a9gti13ZjSKV+7GqND8YfRYsqh1hN3U
         4DITv0xiXBH/NBKxbqVY326+lesOnsZLg9sBRNMwq5NPRgFV8cL0m9/eoWkQvSOraqWC
         9T+kF4IdQo8piQ5xG8RV2E/Nm4Jo71tRnu6BGj0HGbXeiUEp+c+m/xX6w1nhIGIoOHPL
         uHdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798489921; x=1799094721;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p8e1lZ2FA3l+2QoPVV14F26OqLTpNfoAZrSZ+7AFkDQ=;
        b=S0WNfByQAVfHpR0c34vmCfqLmniXjj3XLsC6KMteUN4O8px4Ge1YohZaT8gIUeXhCW
         /jF/WBUK38bbMqo6ntj5v903P5nK9t3IJAlFOOS4k+GTQwN2Ugl1dElvGXaDYY53duHA
         R6tt8gYuEGlMblXU1GVriBT/Sj6aK6hOA5NprDEmUrDfH1UtaTFIMd6cDYQoS7G3ReR2
         ugdaetOHYcrr2Czuje+yAc60dsqmXGCSUYGoBfcizSLjsKTNnmAz6xbHDnOr7qK85UcA
         njSocdFZisble1qyC11ngaqTB72cajcV28VK841jFSIzLF16m5R/1/qNd4NEztz4OR37
         nkLg==
X-Forwarded-Encrypted: i=1; AL+hErHBNPd5isGzPyvkT4XA6g5pywsebFm0wgJft9WZCntyxpMvWd0j08sFpA7qgq1jH5RfHhYScJ+Xld0uTVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGk7uSb6wxdUslNu4lT3UTlXyaI7KmXTDihBsQjRKCbxfpzrjFe
	8PZ4qNXPrLp/kHSMneAO7/NxcX4/o6rgcgyRfIpo1NvtKcwSacEfcNeYhe8jiJPumx/VkkvRmo0
	P+WBu+JroSZQkduwWf6nX9eEws6mBy7YxKGXPSjkxkNEPKcToN1JyvQbTDQmyJNWsYxA=
X-Gm-Gg: AZFdTZdh1y8jTbZe90UeOGY8I32pJL2OlF8cm4G5FMPnXg/i2vlR4QduyCLqCl3vQyr
	TT9MeIGpkfqWNQK0UCQ5YG86ub4kTqWrR/iINnBwroXdyZ/vJqldNM4XR4hzNgVrLJd7+I8Zgpu
	DTNk9MbdkrK2xaxW4pemqyIyh+ruIthzp1vYSly3N7Strj4DWJEfINIW4tE33fHTyvQY0B5eOeB
	tpGAdHQESe6kMKs41FubH6fA0buAPerwNJXeETEcg9eRI3MzgwHNLqW2fzGk6QewiwfZOo7ix74
	8zYmuUTXEEf6gS9BJuxnslN4rgpyDZNq5ofxph4m/e55I7IT0UD3CWHuHL0uM7arCpSLLWUQQZv
	xHZqlKci6boUtTVQJ92P46MThyHd6LmZ+jJfItH1he2Ysw3y3kXf0tx/7sryO1gyBP0v5Sj91nc
	WqG4dDq7ogR8zNp9CsWriHr9AcHU1B2iiQcIbvz/ED3qzVgH2w/UyqJbdrPDMHYUldW40CeXY+H
	9uSogA=
X-Received: by 2002:a05:620a:7114:b0:957:249d:5ea7 with SMTP id af79cd13be357-957249d5fefmr3472651385a.42.1798489920763;
        Mon, 28 Dec 2026 12:32:00 -0800 (PST)
X-Received: by 2002:a05:620a:7114:b0:957:249d:5ea7 with SMTP id af79cd13be357-957249d5fefmr3472647185a.42.1798489920246;
        Mon, 28 Dec 2026 12:32:00 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm64748637f8f.56.2026.12.28.12.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 12:31:59 -0800 (PST)
Date: Mon, 28 Dec 2026 21:31:57 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Wei Deng <wei.deng@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        quic_chezhou@quicinc.com, cheng.jiang@oss.qualcomm.com,
        shuai.zhang@oss.qualcomm.com, jinwang.li@oss.qualcomm.com,
        xiuzhuo.shang@oss.qualcomm.com, mengshi.wu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Rahul Samana <rahul.samana@oss.qualcomm.com>,
        Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>,
        Vivek Sahu <vivek.sahu@oss.qualcomm.com>
Subject: Re: [PATCH v2 2/3] power: sequencing: pcie-m2: Add QCC2072 BT PCI
 device ID
Message-ID: <azLHPUTReJ4E0tVj@tern>
References: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
 <20261223-b4-qcc2072-aux-v2-2-477c63dbf9fc@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261223-b4-qcc2072-aux-v2-2-477c63dbf9fc@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA4MCBTYWx0ZWRfX6slCfRnxwaUG
 5ssnLFSn7hPSj3IvSMz+gsAmCNfk3OiTiqPkKbWS0nlaWus2fC5hJ4Ia3k3S/hT5mCTUJdUiBMR
 U+CQwc3Tz12/M8Z+5ibc2j1tSpSE92CAX/yMQMUlEYDnjPREt764aN+bKET3taHDMPR562Mlv1Z
 5AZzyOuO9Si4Zd/IGJbOUrG+Y++uI0aRLAktsr+TvsAiLGE8BJUljEkTQDqy6sCta89ZozSDNiu
 eLvPkGSfV4M0WOHvPPyWmXV4J9RCqQIpTlDJyTODHx4o7jB3Ac4vREtw10lc6Vr8T2QuJqvbfZU
 xdBpk2YSLol+3weKTaiM+eADbWMeTL47V3IZmyHEGW2TjMc7SUfsTenpQJASJyes44+vQ9vCl5V
 RZQlV5h3M9tjDdLc6EFBIw3y+GooYnlMDKnZwrr3cOM7RMSQDcDCpUHeFBw7XscFRoEl2PN0cJv
 70I27u8sR7nna5g7Ljg==
X-Proofpoint-ORIG-GUID: jH6OJhl6Bq3iTdg2F66i6rS6Kfn8Iibb
X-Proofpoint-GUID: jH6OJhl6Bq3iTdg2F66i6rS6Kfn8Iibb
X-Authority-Analysis: v=2.4 cv=c4Q+0h9l c=1 sm=1 tr=0 ts=6b32c741 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=oUbFLKuASIDPmWaIcZQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA4MCBTYWx0ZWRfX9Qi1fLRVt8Wv
 Hr7OhJaGu/ESVEGk0NbxKjekTTN77FiCsAQqKmtlL/hp+D7GQhKdQ0hMAX+K8eistsChwMBq1gv
 lMYE5H4s2iKoDc4ewf7eoOZQWIYwPsk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280080

Hi

On Wed, Dec 23, 2026 at 02:11:57PM +0530, Wei Deng wrote:
> +	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1112),
> +	  .driver_data = (kernel_ulong_t)"qcc2072-bt" },

Could this match on the subsystem ID, like the other Qualcomm entries?

QCC2072 also exists with Bluetooth over USB (0cf3:ea00 in btusb). With
the bare device ID, such a card in a slot with the UART wired up would
get a serdev and a qcc2072-bt auxiliary device too. That is what
a39ac4651e3b ("power: sequencing: pcie-m2: Match WCN6855 and WCN7851
UART BT variants by subdevice ID") fixed for WCN6855 and WCN7851.
Sashiko raised the same point on this patch.

One ID I can confirm as UART is Foxconn 105b:e14f, from an ASUS Zenbook
A14 (UX3407NA):

        { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1112, PCI_VENDOR_ID_FOXCONN, 0xe14f),
          .driver_data = (kernel_ulong_t)"qcc2072-bt" },

Bluetooth setup over UART completes there with the earlier serdev-based
patches. I have not tested this series yet, and I don't have a USB card
to test the other case.

Which subsystem ID does your lemans-evk card have? And do you know which
other QCC2072 subsystem IDs are UART variants? The ASUS Ascent QN10 also
describes a UART on its M.2 Key E slot, but I don't know which card it
ships with.

Best
- Loïc
