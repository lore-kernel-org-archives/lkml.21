Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508230;
	b=BMNdp1PO36+SPKFr2l20FSaWhgZwSiGR09wcwM9w6Oza97YBAJ0RJZTOkafb2USp/tLH
	 eACqgitDZN1Nnui17a7c0mTS5FGa90cD04jRTUuhdR0Y5vS4ueQv5J+85pM1XlwfZKNXK
	 jBnDpBypUDeRaWWGnwpqUc2ui8e6KedET+udr8hOygLKQbrBQcMCYPeJaoTlNowDLFrXi
	 zE6HHGUwwDaoxLZS2GJFHpsCDouhqCLvw2rbWINGsesy6/Wq2iFLNEQ3Y7TkSTPe96Tur
	 fCIPLO295Wwkuoj9Zxmuq7v2IO658LISXTJmQrSCAyWMineeEz0eqCUp9fwtCA6ElsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508230;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IdEnCFt3AJw7d1xBSKRtKl+DJIrrQnwK9ChBxuAiDQA=;
	b=t9p+Zx2+qFG13VsYcLfF9DO3gUby16ATuMxuo7UYp5zu0flib0NcWsFaK2zRUnxDI78C
	 U7KPa5Hx23ujD4+94BqQjWLa6ErHrYENWKFK/eeetSQirq2qSt9LgdWjXM/n661laGTPf
	 9jLrBu7oOssPSVylbWpgSaqHB8eM4Q2X7CV+cJOVhLEo91cFgPzRtAQzODfyr/ybUoNOk
	 P5C0WyqFs/JpuLRNafIVAhmDmuElzjafElbZocWjTia9/SQIQAFu4IY/Nn4BjiS2IDNKz
	 xj/SkpBwtVOgAccMLj4cJUtUkTTrBp3nDXNRfr1xIuOutzx5tMPSSlnn/wz73XC+kIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hvkh3Mm+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LhQBRAPH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7006606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7006606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hvkh3Mm+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LhQBRAPH
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K67Rk3617194
	for <linux-kernel@vger.kernel.org>; Sat, 5 Dec 2026 22:03:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IdEnCFt3AJw7d1xBSKRtKl+DJIrrQnwK9ChBxuAiDQA=; b=hvkh3Mm+r4RFcSOs
	7utJnZJggO+SV2kmooLJPJmS5EH1xlBWAw+tFilHNR2dUiQSbjaxgwN648u6Hsc2
	cpkBImTvJFWxgPdPVK5/gHwWR0JA5b3sbKsyLvwI7JT6Y7qJJivwOxLJVP2AFkzf
	hqJ4pinfgby+cA1Re0ZXVT2aNUlFAbHpp2k872e9wTzL6250XYFj/6pUSONZ1uoz
	DrouKqaodJH23uKdhe9ygy9tifPZ9xE80bUypS5okktehVZL0Nn/ZZ5CfSmvMjYH
	86u5bUUft30ctEzQxL7SOys79d6t8sKTI9dS5r04F3bdwKI13/qKq14B2Q+Piere
	30r6YQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh27be-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 22:03:48 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-946038e22f5so467958585a.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 14:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796508228; x=1797113028; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IdEnCFt3AJw7d1xBSKRtKl+DJIrrQnwK9ChBxuAiDQA=;
        b=LhQBRAPHnqlSdLvh7udFFmXVFcy3MbOeZTe3v/KCWWp5YFWjtzKt7fGCh/3ZGP1OZy
         ToA0pObPkTiEcA6JvMVEhK4FxXnc+4QmfAvYKDbD3Gs03ri/nak/pdM0BDYDId/vKjMR
         TmeWyl5plMKIhWfXkpXYOPGwNJ1i4ztqzgPwEI2BJi5AEt5pdGMgNL9XnTDcwLdSBv84
         sVZv4pNm9jufp2AjYXCUX1xYbmEupj8kuXSELpwFsJh5E15OWS+cwjXWVTAoWtm89kzz
         7TAVmgjl+/VOhIKRdCYCRi/VD9wgblABZTAyIJKKXGvfLrAjkvSfQ+kGbq2F5vCT1cn7
         Q4Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508228; x=1797113028;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IdEnCFt3AJw7d1xBSKRtKl+DJIrrQnwK9ChBxuAiDQA=;
        b=lUk1SVyx8nYYNpvQPC3f7Z25krJgFHoMO2K5wD+E4feShTzxHH0NzFkW5em0P+SCTC
         2w9xhG4ZJ4+NHQzHVghY6cgyvo4dCoieoJlUmxW9yuCzOG3XGFeQGhtVVWRwv1DkgdaI
         D/0hi54u3Dmb2lObjqH90eLtm1b3PemwswY9Kts2YywlJU3PK11+FwfIezhKWT9O63uz
         sdiond+kQejIFGiJaZEwiA2qQTYm3QTyTxJl3pQTrVDiKMMJu01exdSYm8/VVOJYCbF0
         cgLzdVOBaEBSbx2J7YHXDULR4qgc8Nt5W3T3QwacXezh4LNlWSYlmdjdl9O1BXkHRQfV
         H0lA==
X-Forwarded-Encrypted: i=1; AL+hErE+mKJLYqD+sRWz5QLkxhUn0jxr5bdYYDLaix/PLqPk51KNLQIDThN/atlaaXZsxRCJG2tep4FYOl33j+A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HvOz12RC5cz99v7cpMmf3JK7lHn17H4ih2GsoJIFljNYtcXrz
	/bQBNg3TZRWxVIE4lDm3slls8FNIsyFVdLv2xXlTMj6n4qNNibT96zorY/6tK8C/iAxDEPjbrwn
	NwOZ1q5kcjq8MxtKU7KNPTrKdeXgGMMY77rBA9oElsqRCdd2u2yd7dumGHiW8YQrd56A=
X-Gm-Gg: AZFdTZcqD8RJ5faIt2Y35oM8k+I1QGolfHyRBQbHYyWmhgCCewNx5GpVF2nf3QV40c/
	+VB27JhT/QBM2gJfonCaeU5htP73YwwEX2im8q9bU1xG+gCnN/w/lSq2nuhR3FtLy18MGwFaTua
	j0fqS1+0gCMza+sX+m8qRmjpLsMBmKZ5cBJ9Va7GNbnp/t0wGcOm3ZKPUUlsuFHCFmwqKOFXVVV
	f78IqWxmYR1bOLAjDsDcMlZqRIoKFpZwz0KRrEwktsOuLLfINczfTMrH2cIO2bJmZJKUkuTb/lV
	v/K91zYJBxq1g4lAHlkfVk3EDpxJWltyxaEzk08TVM9tqOmtEChOTTLRG1knVLy/8YIST6ggLw7
	TVmKhIxEZNlZE8iUQxId0nOjAgUDpwW6U9Et9LtvLvUtnU6EXjzGbJD4/rBqIDqynwY7iSgjYD9
	A=
X-Received: by 2002:a05:620a:450f:b0:93f:5445:c661 with SMTP id af79cd13be357-94a82de282emr952381685a.57.1796508227802;
        Sat, 05 Dec 2026 14:03:47 -0800 (PST)
X-Received: by 2002:a05:620a:450f:b0:93f:5445:c661 with SMTP id af79cd13be357-94a82de282emr952379085a.57.1796508227287;
        Sat, 05 Dec 2026 14:03:47 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm289977885e9.0.2026.12.05.14.03.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:03:46 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Dong Aisheng <aisheng.dong@nxp.com>, Shawn Guo <shawnguo@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 0/3] clk: imx: imx8qxp-lpcg: Fix the clock-indices parsing
Date: Sun,  6 Dec 2026 00:03:27 +0200
Message-ID: <179650806957.1763228.5964750472600461124.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261102-imx8qxp-lpcg-duplicate-clock-indices-v1-0-1c3fc3fe727c@oss.qualcomm.com>
References: <20261102-imx8qxp-lpcg-duplicate-clock-indices-v1-0-1c3fc3fe727c@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfX2WaNVg5suNjk
 gbp6jHnZ++Zu/zWD6bcspAy/LSIQXqv/ocrZQRM4YDgCzARbhxxVNbYQzxXxPq8V8FzInchfdEu
 ZTbUgn/GP7per0SyF+yFf0vo4FEW1Jk563UiNZmdpLXMDHBCb0MrJXcVDF21/BEfjTEcMKOLXRs
 fFjR1GXOSQiUlZr82Fn9Xq2wUadWNTFpX1TQ6Is0d90BMsCVu2HYEMulgvO9oRhwipyppm29fvB
 OI2q4X4dlptZWPnAVShgu/IpXNozUpgTs4o4Um9erW5iVdzJP48MZjvqT15myo1b6teKkGdXIx6
 gP4bnPggK+xPJM8AtgbQeOTlPplwgmVHq82mD4m2pvN9KtTre/WDKwUv3+qobjX+L+Dn++hXBs7
 8S8gArKsA+TUJEaze9EWstZmJe6jT/tA4iHztJwYqP3rlVjLqyQYBno8imWZQ7ixalkNVLNcq3d
 Rsmxlg8TeVV6bFa496Q==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b148a44 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=tLMlQ72j2-ukZg8GgxgA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: JfLxUpJoN9qPW29WtEhx9pcyhF6siu2W
X-Proofpoint-GUID: JfLxUpJoN9qPW29WtEhx9pcyhF6siu2W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfXw4HP63F9f8D1
 pu4tUNd/nX2dmWryxAqIr/R2RiSs6CvgG2+raJxHwn775SDIUHBzq0SIYYjkqEsfjaa/ZHEVU/d
 8OTJ2pOJ4610c166dminGVZzXAprlyE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050087


On Mon, 02 Nov 2026 13:48:48 +0200, Abel Vesa wrote:
> imx_lpcg_parse_clks_from_dt() trusts the clock-indices property of the
> LPCG node. Duplicate entries leak a clock and make the error path
> unregister another one twice, and more entries than an LPCG has clock
> outputs overflow the on-stack arrays the property and the related
> clock names are read into. The first two patches reject both. The last
> one makes a failure to read the parent names return an error code
> instead of the number of clocks.
> 
> [...]

Applied, thanks!

[1/3] clk: imx: imx8qxp-lpcg: Reject duplicate clock indices
      commit: 1c13bef128b6644ab53e08e8b1d8fc5ae38d171d
[2/3] clk: imx: imx8qxp-lpcg: Fix stack overflow with too many clock indices
      commit: 0e8978abd53e82556af0ce52a9ab4df961afb0c8
[3/3] clk: imx: imx8qxp-lpcg: Return an error if the parent names cannot be read
      commit: 6eba3fd48a2e8e488063e43fcabe1ea84fe5a562

Best regards,
-- 

Abel

