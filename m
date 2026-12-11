Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003676;
	b=jrodBjq7vBJQaj29+/n9TeHr09ytvSJOC8WP8HB8OlxfwdlL5apgkAec2R4QkpIxUPhD
	 90kEBb/8fcpcKi5HL3EcETPyFfXZNWYNQn6Mz8xM4eDQoZcwiY7k5iUJ2zUEGJKoLfb6T
	 v7VS41fUwrkp16bSP34e2szG7KD0IAmJAR4u4CfNZAVD5C/WvURSdTnU4EZ4ibyejYsyg
	 qRV1pfzIVqmCpyW9+KVci68nddfoEeU6cnEZsfhCB2aetqvADLQyd1H7ieQKPWzPl5h05
	 Z8bsQdHscqaeXkaaOYfUiX4ZDKHyJt7r6h6mVWrw78kVvPBvfEyTr4BrjqjzB91Og+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003676;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6WLOJUhbbmGfw0lN57nvmz0epv3ji/Gy/18YlIF2mkw=;
	b=C2HbgJiAYcIxh2kb5wU82guua3Azrls7YmSGbRz160uiayQbNjzaONCPqfrh0x+no9xw
	 qZC3F0knSShsxy0RDlQCPE4L6NkUynhDraX/TnCnyHRz+bqCAqJLkB67+bDsTwsV3bvkW
	 1PhcBwzlgpZ8lOelI+X0wGce90KsuiLSRNQfgRGAlKzvhTIlmkXxyupwXSvboQT4jc41/
	 bL2Fh1Ay8Ui73xzVyosQnnbWeC4yx/9tTPUl5mwDRSwx50by3mtWBrfjl/1sPcD5CQQBV
	 IgpgcXQXPLocveDJUb3+yh2k7WjdlcitDCnFh1zZ5hUB6A9wWdj2btw7p7Ob/W/zrpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hlDAZAGw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AGj6fYli;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0918606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0918606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hlDAZAGw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AGj6fYli
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvTgl897035
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:41:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=6WLOJUhbbmG
	fw0lN57nvmz0epv3ji/Gy/18YlIF2mkw=; b=hlDAZAGwtzpusc7oxHbDcxDzI0c
	uL2l1ePhqqJ/SHaLIzRCPZ05uabak8gdOlwnx8V4i3BCN/nw2rgM5Efvo8E5iaKW
	mikIv0aX9hV38ZIwUDnvu2mHbLbYQbzwrRZXMZUQZQC+kbuyj1Vc3FOZftWw6Y4p
	6Vu3Fe2NnjqDTBE0ex3+uTQkT6J+PJoaNcM0/6QaaDcXUNXzayfsqixYtXsu0OS7
	g8UXOaZgu3M4oGKBX2MmI5+2pccuhhamQbu97NqnHa7bfCcPpTTmKz9gRl7PqP2X
	Nqz+KDnr4paAvTiZmqKk7ycfH3dSzSW2qL0L0fs79zcEtjtojFnqVuZDmRw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt920a1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:41:14 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso698705a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003674; x=1797608474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6WLOJUhbbmGfw0lN57nvmz0epv3ji/Gy/18YlIF2mkw=;
        b=AGj6fYliBm24XLHiRZcVJ4sJb9NIf8EhjlsWZHWyNRhWsvBRiNh1vDyXoRcTIKIWgb
         6e8sz0N6PWAJivl7zM+qbArHmim7UY+ip0PRjQ/9SNNJSpGH7WoW/1NEGR6TizRsCVED
         sxkitrveTB6PA9KI20dFrkXQNj6tSRGbVo/l3O1/PC6F5/j0y7YsDsknSUydif079xLb
         W0/Zgna8Avhu6t4+Epb50LyrnCZUw3aIdxJPFbTGgtgL3T6QN0e6rRNWvXYU4d+y3EOT
         33DlBzJsgSoxWWNYMJTV0dmHKe2Sav7Lolbp5kcl5bCP2qacYum6JARP6ieAdqH5XIA+
         gW9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003674; x=1797608474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6WLOJUhbbmGfw0lN57nvmz0epv3ji/Gy/18YlIF2mkw=;
        b=SwK/LiiSnecDInrF5h8tIvBBPMDezYpbGKwSrJHB+0V8kqChMfNHnZ9uzsGs8Kz8Y6
         CV1R6cAHzs01dZAU2Sv426JaCv6hpmZrg9cuJsh8f4r7uRnTcJiEIC0COXem0V31aix9
         75oPsZUgS4YEjI7LQHi4X6movX7yMzqYRIIkGmhdQJ6X1FWYNnnNgYd1HT8linZTFm0E
         7A7qFPluRB4UFZ9lst1fl8meBZaMtP/uMorSMpQJQh1yhqs2D+Kjm7MssfeXY4ZQxGbu
         CcUztpMBlhyjT0YKVtgUQiFntQhLLb+9eL3yBmMJygu/rkeFf2vp7MCP0N/DHO73/Gzd
         p9Rw==
X-Forwarded-Encrypted: i=1; AL+hErH2gPPjVnv2T8i4ttQwU1/S6cuPfPXdzIC42+RyD8OAWpKRKEuQ6SF/jbGQ7f4tgEE3vOL9Z/bXucbDv2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0iY6eWWP+xRN+Yy1Wgy+UdpHOOQY5D/tsQvqG64E4saMsqk7q
	dCSNtmKsVVW/mljrT5H7e6Tbssgogw8XILHiE7F3hKlIELCjjESlm/bNs59inq/y9jsHawMS73w
	DZXRujRjFAN+AaH7T25Wov+VyB6ttR3QrWAvo5pCfdkJf/C232Jd/ddWfpjRzBPC43aE=
X-Gm-Gg: AZFdTZd2Gx4HYyUuhOaa0s7VtHV1OtPQ63+pertv6l1oGgoGQsU9K501gbqHFKMOxpN
	vrcJ3oAE/FwOBXDxv9Gd8rR48KIDgDTDw3/Mmuc04/8WY4P+SrutC5n6EhkCQk+3qajfy0N2CAm
	8nS+LBeDqpJoYoF2AgOsmBb2A3idPwv1SSwpMuJHw4N3HrE2rBPLjwXzswDBCGnITD53dnDTB7c
	hTPnXm7QvhF4h43HijMFlIEbCe7tqsq/rbQR9S6xDq/bfdk3dqdPxlH4NVqkD/hWKysueDdxXfD
	SgiwQbJtMVMSQ/R2U3sCmSszicC6xfKpQ7bS0FTPSfiA4nqaKJckuZLQd7pnEjVNXHVBgv0QEep
	Vxi7bto+nYrIQSby+diOb8tKgZjSHbguMu9ipjkPKx8WCJtlMxhUUPKgrFz7docc3IwtVOOJ2gQ
	4Ly+Q9EP64qVdhUepqu64bpx1lL6ILOMjR+wJlc6FJlWmsjrjR7vnaAmYG
X-Received: by 2002:a17:90b:2e03:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b8ba801df0mr2516194a91.25.1797003673743;
        Fri, 11 Dec 2026 07:41:13 -0800 (PST)
X-Received: by 2002:a17:90b:2e03:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b8ba801df0mr2516170a91.25.1797003673194;
        Fri, 11 Dec 2026 07:41:13 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf002b59sm4158904a91.4.2026.12.11.07.41.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:41:12 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH 0/3] arm64: dts: qcom: Add Qualcomm Seca SoC and Seca Ride board
Date: Fri, 11 Dec 2026 21:11:07 +0530
Message-ID: <20261211154107.1309815-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
References: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX0Qe/MS53Tt6T
 rWDpFj0Up7QmLkSdQZt3rvRcMxMQ/QwUrn9UiBm8x/nRlZ1Zt9LEymCE3bb0thQPR8mt5+XZQKI
 XPw7tMIqQug+4KtPIxTksau6XtchSVo=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c199a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=vwfMB_MLqyGY4CPKKY0A:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: aPCmKyz1BCQn5Me6r0ZwXpKx6-oVFeSB
X-Proofpoint-ORIG-GUID: aPCmKyz1BCQn5Me6r0ZwXpKx6-oVFeSB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX5kcR5A6HGsmR
 bMH0rvk19irj7hH1njsL9AgPHHJPxPPcdrPt9V8C107oCl4hEGeGT0xxo0R6EifWM/3SOsIq9iK
 3+NXkNtlbhxDEkhcXDtAq88HhHWN8W52y3JciXhaUnzaF4Sf/2tTMYIeocjREaeSXPdVCL4fnkX
 rU5NN3MpUfhaV+0SrCyeoZW/kYQ3mFWspkmCYZekA177z/0a7FAJj5HVYWIaD8SOCpO6wcGvVux
 sVPhwno51r9mNokWnqJUVBJnZYFTNixsF1CH74YFBaryhuk7vQparkaE2nF0wtgpTpBZUNtJ1AB
 J10h7cU00kwqgBs5MFqPHyOK7vXxGaYksLB2An2/9rkcbFtI3i8OpsLCFcRvUEHfPB7vMFfjYSd
 tM+te56xhpariI1Vzwpc9ZED3so3NodgJPogOT2jED9xCxQoQOj5UB/65Fng/BZpF5w5VJyDoG8
 xdnPGRWh/IJ2nJqUW1g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110062

Superseded by v2, posted by Bartosz, please drop this one:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

Yadu
