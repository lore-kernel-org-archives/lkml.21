Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247115;
	b=I9AgZtvu7VbI60Xcrv9mCZf/QnkKsgC8uSmBlHWpzLxZkqHeh1LREDbixCxJE4J45yyy
	 enH4b6Bt9rL2gQX76j3GFyOamCWRv3KdgdN2pZdvXbHAiLf1+TCD9GKxj6ZeV5BCu0LS5
	 NNKzMR6ZC3Wx0cSaex/F6GAxcsUPVNjTThc4Wz16dIfGOIUJITnh5Tio80RNyD2sDR9lU
	 m5SfoUEc0QYwuR07SjMOG12bPP5AN4ykEllu6xHX/FG133HlOS9vOYSnB/qDkjQkXmCiZ
	 GCB0Is6RzuWH6fM1K3SXVc42/9SG3PeNtBo9NI6Wdhr5hSAaNXcWiHrpY2dd81t45Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247115;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=87jcJKuFqRGRpp51xots2AVeTCV9XelTPvbP36sDst4=;
	b=2eWz05aqEFqbmrs3Ry7c3ucsuXb2T/LYp3HYk/UiYN7HqKL5Jhks0NJTzjnCjRLdaCEb
	 C1wnDaPPrPlnZm6ThKvbXcL8SN5JuRIgMRL3DahfqqTykYU6VOLvzcfwtzE/dV3WXb5SL
	 FeM1+q6/Cs0xfROy41HU0pws11/bkJguyWyyw4M2K8bpn0IGvLBNHtsKMrhEuCGNUZQNX
	 LNHS3RYBdl5I4RwkYIT+MQZW9a8NuzQp3tteyucvoCLHvlRR92MhhHxTNKJO5bRCzS+3+
	 zedrxcHO7C5PLbeGHezxrMO/nEXrJtQhiIi46PIUREfBHrdb+iGwjofmkZ7EPfPj6sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfMKy6hy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ExOJjy0v;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA8760A2610
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BA8760A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfMKy6hy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ExOJjy0v
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHD2k039005
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	87jcJKuFqRGRpp51xots2AVeTCV9XelTPvbP36sDst4=; b=WfMKy6hyVhZ3yx72
	7OXyPxDZjCm5235UE5Ihswif8Sxlbjt1XsI4OYfUyZCe40ioNwr5h2Mka7gf3UwL
	PNn0wLvmNL4S8j5EycS2uPkakb1SOLhPL/K9gwmtZ7YPHW03xzG4vp8mgNvVyATb
	Z+vE1YiYoRZSd6Aqa6HrSKvi89EyF79Hmqh8TveNn+DrjX8LcaVXQkqHwiOOJzj8
	/jv5RGCeGJLF4qm1/x830+eA2+7RQPCOO313Q6LVhm7W95Dkkoh2byfo7rSvZDQl
	8tqZg/w9eLrsqFLlhHmbYhuNmm95vF+QbK83KNe1SLKYE+q3RKnlH5szFBYcOSwP
	Ovy96Q==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2gjwg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:34 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-990aa76e3daso943753241.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247113; x=1797851913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=87jcJKuFqRGRpp51xots2AVeTCV9XelTPvbP36sDst4=;
        b=ExOJjy0vU5bcnrihFPLbGuzn/L1F347XMJv1Gyfu4QHlqno23cdvOYatx7OmQc5Dhi
         cNwmrpcelCJ/exqQo6KJ3i5YmqUHz3J7pON8Ej3AbDBrGulGRdh3jLD+7lrjRwmBZill
         X1vmUDwSlERXpPpPpEG/ZdqCRSrFUKUrWiNl4DmhU++METB8tS1XLVFL6E/FShbcduRr
         o+JQ3qWq527O1kbzd8TSg1GO6Gcz6u8MCDNYsMvXKmcZEZupZ7uQxHREDgRNUSz0ovGo
         Ndwtsl+1Al+O6Mb2kjLybPMfSjsW+rGLn+7mS+38Rd1AW9YuoqBr3NFHvBf2fenZF6cD
         Bggg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247113; x=1797851913;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=87jcJKuFqRGRpp51xots2AVeTCV9XelTPvbP36sDst4=;
        b=A7PnY8c2WveHgcvkwtecrjxeUhMo+X7Rmx2Q3uWaRIOGW/YZ6IFyeXv5ajKUbtGhAB
         IJjkC8O5veNZ66Ms3aU9PALgahTrCshTo2o62+bonShGy+GlmyVYyxgmN1pLPEIpLEvy
         sWOIqDZeWRq+NFH4X8LFpXwN2086XPy73am49h7M/oZCblA6JqgNlDU/SQ06j91Znq+v
         gnFSV7Kzpr9uV4SD+d/zfCiHPmFCw9k86Cs2vsfcRqGv2pCBMBOts5jAavDpDopbOZxq
         ngf/VSnn1lihG96wQGl2QDEA/3T3WdJtDdIRjmEUyE2KR1N3+Y/BZzb1QaxwF+O5PL18
         EFSQ==
X-Forwarded-Encrypted: i=1; AL+hErHvv99wBzOSi79jC7iGgBYAijSbTtlt/nbZ+g8f8rbboSR6aAmpie3iRktjYiWxS6mclN9FOSd4YnGby/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGW5O2Nq+/YGnqzWz7OggvQ6eaUpY85KmdGUJhjHxNA8+kqnMuG
	If4AyTje4e7LmjSwiyZdwY9ghtJHrFM7ClQTtnhuwA2pCFmViodict24vVDnuZ9HHEvF/ldxWyr
	R2af4ZS1U5/W2/WPg3y7me6FyblwP32B/+2h5jtJZq/hnaZaHkQ7zV+y43psunY6S5ms=
X-Gm-Gg: AZFdTZeqFesy0ZO0BuVXt8nIaoV9cDiqwjCbBdBEG3/mAuDrPL1LKmo2VzUzdw1pWLp
	pbrTYzPpXmoNOETuAeeYOHAwuu3gLvshZF+mXcaH5SkAR9rqkutpTdjtEjwy7QpONfBmnm0X5oI
	mZCC3nPE7aaP8YJuqnuQcXdACkC1eBSaFiAbXCBp5YaG8Dm4cTWRENySmzrEEONPIsdFBxzI6MN
	RUzwkmzOzRubhtD+1RHsUXdW46/IrZYfnApDSnn8EtTNem3ZUTU8CMnVw3Cdv6vBq9io/ZU6qXP
	QAeUOs1OfYa3giOjhj7aHIgkQhlkNjIvfFiqjJDju6iQ6VuOZC+W2x0JimkQt4T453M56Irdme0
	MStLALOAREQ980jGbw0qXVh6HNVLscs18kFEXwGDfH2KyKKTII4bfVNetSytRK8FuQcFKaKFtVd
	1IGO0KKqO5
X-Received: by 2002:a05:6102:5cc6:b0:7db:831e:8db5 with SMTP id ada2fe7eead31-7db88f37694mr3231656137.9.1797247113170;
        Mon, 14 Dec 2026 03:18:33 -0800 (PST)
X-Received: by 2002:a05:6102:5cc6:b0:7db:831e:8db5 with SMTP id ada2fe7eead31-7db88f37694mr3231642137.9.1797247112594;
        Mon, 14 Dec 2026 03:18:32 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm9895417f8f.2.2026.12.14.03.18.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:18:31 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dan Carpenter <error27@gmail.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2] spmi: pmic-arb: Fix the driver data used by non-data commands
Date: Mon, 14 Dec 2026 13:18:17 +0200
Message-ID: <179724681407.601956.6177418050728433981.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210-spmi-pmic-arb-cmd-drvdata-v2-1-5aacb99d9713@oss.qualcomm.com>
References: <20261210-spmi-pmic-arb-cmd-drvdata-v2-1-5aacb99d9713@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fd08a cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=iIjFcUpxeKKIKpRhZhQA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: 4OS4AwAGaGTK7LmYyTS4xJtXyAZ2rghx
X-Proofpoint-GUID: 4OS4AwAGaGTK7LmYyTS4xJtXyAZ2rghx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX789FGqHi5zjx
 xtJIq49rNQomrhU3gpzOBCs19Vit9GOkTY5eaoq68LcbeHaCs+r4X7ByWFA6HHXpBMA9s26flEc
 6WldIAuuEveF1EKiSVfm6fG5uTMAeYUL620yIWGiyXDIq0BFC1z/LCfjvvTyYJUBiAVIQtElMZA
 0YlllC6+QcRuW8feRUYlAZsEI+8t3LZnzeCiNB82reqp8W836nQAYTcRO/Unl16C8ntuOaZKxRF
 j4U2eVDbff9oQdwxY4uAea6ZUjYdHW6JGnyUfQ4Innc7HhOJkhz0Au+cp4E7K4iFlm4ZMGr7pjX
 kxv3SOURR1pXhIm1HJHkUuZCjPQ5FercT/RtWnVT1gMqDki/3DX6D6pnfBx104ALjBwgmRSt9jH
 oaA2AP8HWg+wsuXGj6PLZmWMsIafozUixc0J9b7egUaijXlqnwS7lCX4MwkVslq7jM/tKOC8orI
 E+WGZMTJyQMgG7GAU8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX8jeljjzlhbuk
 r4H/dJ+q17FjSnmojDOCRbhgm/oVUfRrT4dQvY3JgocnNJMRC5e5AvZBQ8loUY4jCJ7/8Ql+GFK
 iT6QG7BTFh+jcK4VdQXDgiMZQh7Tjss=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140044


On Thu, 10 Dec 2026 15:07:36 +0200, Abel Vesa wrote:
> Since commit 02922ccbb330 ("spmi: pmic-arb: Register controller for bus
> instead of arbiter"), the driver data of each SPMI controller is a
> struct spmi_pmic_arb_bus, which points to the arbiter. pmic_arb_cmd()
> was not converted along with the other controller callbacks and still
> takes the driver data for the arbiter itself, so a non-data command
> reads ver_ops from the wrong structure and calls through a bogus
> pointer.
> 
> [...]

Applied, thanks!

[1/1] spmi: pmic-arb: Fix the driver data used by non-data commands
      commit: f54909131762cf1ba95b595c99654bd9da75d165

Best regards,
-- 

Abel

