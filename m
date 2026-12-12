Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117460;
	b=hVJzkNVcFGo6kcG2ijNnlYTnl+eau5fq42h9OHICbGZZOIBYevMavl2W/fO+5jAWK5PH
	 bb1eRQazWULU1XO3RPH/QJpVDumQmJi5N+QpxDlEwIWW10UTMcpoXbTzKKuPQIMgL6PYS
	 WKQ4XzyxfryBMwR9qaSdjJCjgiB0q6xTuAYFh8CmMXe8WtScwlKSjEWr4s7mVjIP/h0ej
	 8Ts5HTCjmbNDbsuKHjro92QtBqnrCmRQLafTdUImUHFHh9gbQuwB2xeyIi8pw+fOmvTWq
	 /CKGb6hgdJcvP/0EW+4fELPy+Rrf4GwCEhdwa3sM8Uwb0r4WH8dmXnUHFAuOmLdOsMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117460;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tvC/T5+bBtXqd9lre9DUaRXUOJz7vpHELHiMibnqTjk=;
	b=vb6gR3d2MS2NLgXt1X4ThKhudb2UPNrIIikjVGtSJ2Ewn7h3Za8kEcl2IJZwrfSQhS2+
	 tkpG0MLG0BmYLhdW0NxWlyS+9SWP0e5kyYaU8U7bO1Ag1M1YmypN7Cgz/nn6o9UB4FPXa
	 rIQGqECNAgAFXuKduC4if+owy5aW89z55aUVE3uNkfi+fiSPwRoj3IWrWiXofnuELaKS7
	 5bIlSdl9dp42zZRAiuXWPCzu0dpSCGosDc19xQU9RGzxVPoKiw/jCI/xZOR5cH/tHN1K0
	 Hts4y9VP8HTcdL8kNK+n79js1Zpsq/on6b1d9E03KqBQABM771Capsn3fQBkTyqZ4vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BflPAd9O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6CwOtvX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A456A606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A456A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BflPAd9O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6CwOtvX
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaD9f2221832
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tvC/T5+bBtXqd9lre9DUaRXUOJz7vpHELHiMibnqTjk=; b=BflPAd9Om65/T06f
	tyMHIR8mjT7K59i0a2MZLDNBFEHPgCVvl8Y6QhPJaRJsd+RKaGCw+LsnaIxHe7PX
	6QfJME8w4JUL6Ch824wIqrzJcqfk0t7rYMqEVBDtShJKMeJ8bbCJQG5SrRcXI/KU
	4adyNf4SqBCpC895jBskNandsBw4IKBNqbSSyi4V1b9J9LgdRhZnQAfRVEBonU4Z
	VQd0BoNabkCzJI5qM+ezfqL8qWDctfBU77w3LyS2IMkNFeiJiuZI9QgkCcHnPVSa
	OgO27hW1nsn0wHV8J/dXJSmWjf7dJ3nSMcbS5A/qH+iQxTnDquyXj79Bc6p1+BFt
	+Qe/iw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrhmwr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:38 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844cb60so258332485a.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117458; x=1797722258; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tvC/T5+bBtXqd9lre9DUaRXUOJz7vpHELHiMibnqTjk=;
        b=J6CwOtvXIs/O7557oiRXhf/EnQy3Ba8GorVJlex1uF/ZS3oO8ubT3fZvTAQm4VR630
         hJaCiF8iuRIniZh5yW1Au13Gd072Xl2wq/Ec5IlrBvqv8A0QnzQc7tPLgSBZJ1M/T7fX
         sR9S6nCrH/0l2GN7qL4dBcuF+YWwFH3oFmUCtHEKtrkWoPQFSo7SPmu3DgcWQqinv3vk
         egaFeKbH59w6KIkRv8OhAheR9aWrbj0vlnzWc1zMKoX70Zuh90DCQeeywZAprlJgEhKZ
         FY0oQv4VNmxXqfr7B6dQPBHuYURMW8F8dLQ1ZyuIhlM10QJOaig0Znq/oAD6tDHjWg09
         u23A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117458; x=1797722258;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tvC/T5+bBtXqd9lre9DUaRXUOJz7vpHELHiMibnqTjk=;
        b=nVNehes62Gv2/ahrcb97f1n6rvp+nIJ6z3Q4Qmia/aXpytwdlDjMaTdtJiNKEINYnW
         k45wf/4QCMcghhauqolMA9l5mYtfGhAA5e2rm4S6tMAw8eNPx2JUfyNbUN/YO+UUnjel
         cg1rVvbwI9Ohg5bdsHwcsEM44qOrWcJTxqmJylN+PNeI+sGSiOmiof/xFUTzpcob3EB3
         wJTv0diSVKRgZ2rAPq7E6k+030QbykDr4HhNKDS55ql/s5RXHWo3O7qV4DTaiDlkfaKm
         sppifNzN9LejU3jOk4tQJ+RMDLxMQ4gNX0CDdcurdH4feo7O7V7DymXTh8apOMqPIE8j
         98zg==
X-Forwarded-Encrypted: i=1; AL+hErGnKYiaHXiNuG9/61SZwcV5AuO296b+4AJdUOIcbK9V9To5Y5Wk8FGmCvgamswLzI/P2aR96MQfM1KPLN4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ci+0owcJjoG4MMpWJl1d6vB7APuFOzSyiSaoDjXFjZcQEJoPp
	U/2QQYiw0X3SJUQlP/lMNEYUhaQ2mP417M0cghIDjOI4oMHW9WdYqH+2HAJdPKlnvpQXiNRVZ5s
	5r1E2La5Wmp5wlxD/AYUuu3VXVW94fWdQ/DxmacMnVDhjo5eEQjZEcqPwGM7/n1y6DLg=
X-Gm-Gg: AZFdTZdIWtJee9IuJFvSa+7klm9zh09zDrGJT2sOwdvvNyA1vjDZM5tyNvBa1NTlrrO
	86/XXKO1I+8nlB1H9M+jsaVTzY6bNONBN5mw+dMlbFbYUyyfUsZvwsZYcEb4YZoEHymA0hsXzS2
	4WYExxoX2qICSTzzHk2ZLfWV5GgSV6xThG2M8bS4YulN8ir99e3UZqYreo5xh7E5A0tG9Prq45b
	iPXQUF7x6Yj23EMJe7/xEKuiR155jcfrk6kzOsGSwevLBfG7JQmBz4maU+/R1frCunrftW/W5xz
	AW5hMFhblL/pIVNESiDq/uEQSs4zfJYq3Su5ihkU1hO1MXasW7HMcGjE4ZeX2gYYhEOgxfLOwDZ
	++ijMZ6wyGH9wdf/lxY5hpU+f8MoAEltNvkocmkbMivLBssTyZOKbQ1pZFaCC3LNBPxgOBOFRUp
	JFVRpB69N0M3vXbzrmM8XVnqv7PW+LKAoTX2n5udP9J4HuDcHrFpG20ryi0zcZeA==
X-Received: by 2002:a05:620a:4689:b0:949:698f:8beb with SMTP id af79cd13be357-94af86ad47amr611476285a.5.1797117458147;
        Sat, 12 Dec 2026 15:17:38 -0800 (PST)
X-Received: by 2002:a05:620a:4689:b0:949:698f:8beb with SMTP id af79cd13be357-94af86ad47amr611472185a.5.1797117457673;
        Sat, 12 Dec 2026 15:17:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, Dmitry Baryshkov <lumag@kernel.org>,
        Burke Cates <burke.cates@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Xilin Wu <sophon@radxa.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Date: Sun, 13 Dec 2026 01:17:26 +0200
Message-ID: <179711279305.3092400.592821803679941005.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261104072048.3486286-1-burke.cates@gmail.com>
References: <20261104072048.3486286-1-burke.cates@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX2n+Da/IHRDqf
 ANRIkqgaL6Y6Bl+c4P1cPqmzs3dzmIYoX8INiCe74Tq6YS1+oaBEg4r/ITCRZXWVxItrcZIpl+p
 5/9XCSF6T1uFLPWc+Q75SWCg9qyw4jjY3FT5A/ZjPAGatq1Pg/cDl0KN/qo/kEXHCmvo39lHl2s
 JyZJyBqTWPYdhsJCRHStol3ASEKhaORFYLi870AN64HAjPmkWZYCiBGSkXSqgV7w+4Oe6cd5O52
 FUpHsjieGs74C40S0sCd1R6f56zZG3QX451ZN7l/Rqud2zfXPJa8plR1vSci+dwgAqqOGfvJoaO
 I6F/asmV6cfIWyPoMvLf9n/nsVq2CAGB1uWGxfpN1TCQ7RvCN1sOxPk4nbC5GkQ4Hl3xcp3Loya
 uKNZjFgloohzue25fme87OVAjK4YO/++AWnnzk8AdkoW+VRyFzLftIJNGKQfJC4Sx2fNVd37Pa2
 D4ESoSmo7aiSadXHo8w==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1dd612 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=e5mUnYsNAAAA:8
 a=M-c3rn-6vUrDj3x2vqEA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-GUID: OaKI_sVoHdPkuGkRes7tjrSqfZP-NFZi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX/1w7bbFGSkjV
 aREoBfNk1i+8Vbabe8Z7pjKa5qOY4QtEVaYcvLw7P0jszAjxzU4ISjcO50DE7Or/R0sg/ceyEUh
 xAN3C/OUTMBiUoJ4q0AtNbxYWzrBtjc=
X-Proofpoint-ORIG-GUID: OaKI_sVoHdPkuGkRes7tjrSqfZP-NFZi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Tue, 03 Nov 2026 23:20:48 -0800, Burke Cates wrote:
> Commit 1bda647ce61b ("drm/msm/dp: move link-level teardown from
> display_disable to display_unprepare") moved msm_dp_ctrl_off_link() and
> the PHY exit into msm_dp_display_unprepare(). Unlike
> msm_dp_display_disable(), that function does not check power_on.
> 
> When link training fails, msm_dp_ctrl_on_link() has already turned the
> link clocks and the PHY off, and .atomic_enable() returns with power_on
> still false. The next disable now runs msm_dp_ctrl_off_link() anyway,
> which writes REG_DP_MAINLINK_CTRL and pulses DP_SW_RESET with the link
> clocks off. On an ASUS Zenbook A16 (Glymur, eDP) the SoC then resets.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dp: skip the link teardown after a failed enable
      https://gitlab.freedesktop.org/lumag/msm/-/commit/190629f1cdcd

Best regards,
-- 
With best wishes
Dmitry


