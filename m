Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583217;
	b=bctvltvaoGnu/WtRpOShbN1E39HZV+aoULZkynIpUcxz0cxRvjSerRXWiR+QFqFJQbSA
	 xBI1h5/N7opgczJV7xGc0yPJLV5jRC3F4IVktpe8+MTwl3NGvCthKrfryjXIr3wm78MQR
	 rWAMv7DrOTeIs2JjrZHxkaz25+NZIbPpj5MMQE7rRmAd0tbpKectiZpEZ+nysSnXnqVoz
	 JVEbw7BNQgVDtAZmoGakAFLWq5EyMrzXBc2zExL2tGVBrbJXCcE+vL8d379qsBcJeqhTh
	 9mdzGSm9JZes5hA1wLQXgG+Gsj/p1R4ttE/qYFPxfZ/9SuP2ctXtY6nfKEFGAN0zrbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cA067+foT3nkR3qXghLwVZnRywMN4yOtMp9bpHqg04w=;
	b=m4gqD1gQlSLj1AtOl4pzUts5S3nJNput/+ABPiwU7bIXZ/kGt+TOJX06CdodSp+FYgct
	 6c0w0uRNuahRPFYcUP6Orp0RO13iR8SheCGJPgIPpuCstDFMr0Xk8uG9UUzY5pX8+c5MG
	 JOeDFZzxSm0z3grh8JyyLKx5e+20o6uOYNDYwO5gA6NiJUIA0sLF94oNmoX+NXZiqFAIY
	 os5u8tM3hcwhUSJoyU3hbaBjzeaMIm5pHeHDKcFTf3k5Xfk0GT+NVRuazuMSeoYezqhiZ
	 WGdOu+n62n7ApG5VMVOE3Ik3AkaCWeBY5sS2Tp/lZIpqpBSmmPnwaXp+BbtjABDZYMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H0aAJa9m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZMLRHcHl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D7A606A68B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34D7A606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H0aAJa9m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZMLRHcHl
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QB3R2015670
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:40:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=cA067+foT3nkR3qXghLwVZnR
	ywMN4yOtMp9bpHqg04w=; b=H0aAJa9mh7t+a5s9IShAv3+3f8AZuIboMnVSFsN4
	wJTVQMrRP5du8gXYAF81RfQD8VnL4ag0ghoHAaTTWnszfiHn3e975p5XzNw1j8JK
	VXcp3NYKkOu2Em/JlYkWzNNPzS9modDZhWv2iKOhKp/BSsZ9h38LhNGOEfGt+o/L
	LWMtc3YSEuWe9Z9mmVkuBZLwezxFpp3g7S48T7KdLCGtMH86Xu+qzQQGdZMuqsm+
	y1IfbmQXYx7LnCvn9zWQZJgDvd5i16oBDzHe4qlYaYi1W7ou4lt/Kfv2YheA+/wa
	dijZ0hUlsb4I8mzRHwBu2py3lHc0FyzV/JNp+3+dEjHJYw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aas3v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:40:15 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f32050e72so496364185a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797583215; x=1798188015; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cA067+foT3nkR3qXghLwVZnRywMN4yOtMp9bpHqg04w=;
        b=ZMLRHcHlAomeyieyB1/RDkwisYeqNQs5QwFDOpjNP6dO6UNUomJ8TX0MsOw9qBgGKJ
         RskG4OHR9drqZ2HAgccCiY+hq1heuDbfccMf/r7elRh6hcDii3cXih0vlWiC+HfYtaKH
         VM6v6Hy1pksu+Jm+8oIw+cHb4cz0toF9ImCR7qQ9h+scoa4CGH/l5s9b851SWHrDMU+V
         NYEd22w1Ltu3Nqpf9relsdE8NyfamdVmDlEEB5dfw+LaIULCXAFI7Rp63vOLbYuvOFaQ
         roK4OJX3KMp/p/Wrvo9Lz2JsrQtJ3fb9ZCuRkU23bRRRZ+8+F27GWczvgMfwtppMWXOw
         78lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583215; x=1798188015;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cA067+foT3nkR3qXghLwVZnRywMN4yOtMp9bpHqg04w=;
        b=s0QTIuIEDOAIWQq3+xax/YOqFJ490Tz8nj5mhSJz1jDGbbh8mOTs0zqbGgXH1tgpJZ
         2ESG+iKGdXmfeyWdaA64BBWdcrSuHp7W0W5dtpaEa/q/muTXm3VBUpKQZEDbHuoHpfmH
         QDav7txxFIttFB9yxLyHnhTpxD0caDKyP2mNOOUKI6vtrIyE5jvTw5TAa+TOCozeFuK/
         yB5SC8I17BzexSsESyeRIiInTX/mROS0npn6ykIy5i1mnVhIX3F73igY5OHTE2iFYO8/
         nvRBSvrNNTTVEqh0qC8hJeA00zyH7xJJdXHKHLCsFPkfWYLibrJNld3b05p/6bdaN3Se
         AOGQ==
X-Forwarded-Encrypted: i=1; AL+hErHikhDpJdxUE/j+c8eSMgao7GcrGNJ+OZtT7dK8Gi6oy64XfsKrF19ceGsecQi33zy/V1l1/LK67/lnNNU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvQ5xr0bGi9Q3iBuMIeEEHa0wPVWpAi4wQueDhaV3lXdbj1d4M
	t3zQy04OBM5kW9L5ls/oNZ9/STRVRbmZKr7PdOjZMgjB5jdynp+BTFl9mqB3QY6/RTMwwD6ZTBr
	JNRTJA6EK9S5/NNVN5oM8rcoqKzxTjOLSS69NbPpVnk06yxWYIo+vFcxPO+PjXl+JWWk=
X-Gm-Gg: AZFdTZeuFtw4kXA4Y7QiSmXkgcTM+KhIDvocHxUH4ojfn3LYQXow9sRqUdTJlppB1v/
	3stabNHXToQJA/A7MF8+ZRLDDtyfglFqh8DEHKZqotAz2Jc1gs5nfWFsC/7uIxwohSTsfajSh1T
	B77aBBQTP9Ma0t3QMu6xaAqEwK/qss7XJG2RCgIaX2TQon/PhgPyp5YSOrtp4lpEndEuQrkKBU7
	P7xBECxZNYF3YX+IxQUZY4iJNDN9Z7dJ39SqJ/brPWqAiN2LOkWLaYf4SNS7dYDhqv11Wm9pITh
	UDx1h3v9Vjj7KT9x3kA1V65hIokjqqQdPzPE32izMsn0cLRuFE2dDuFNYkdSf77pYW7AHM8lETW
	DxaXa828nwFpnODuXNHDnKMfKUo8PqPxp+NCa7/cAEGHax6HbirdWRoOtyLAli6hySYOKkqCHAz
	Y=
X-Received: by 2002:a05:620a:a493:b0:949:744e:12f2 with SMTP id af79cd13be357-94f11ff6e04mr701592385a.22.1797583215286;
        Fri, 18 Dec 2026 00:40:15 -0800 (PST)
X-Received: by 2002:a05:620a:a493:b0:949:744e:12f2 with SMTP id af79cd13be357-94f11ff6e04mr701589985a.22.1797583214598;
        Fri, 18 Dec 2026 00:40:14 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm225047205e9.9.2026.12.18.00.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:40:13 -0800 (PST)
Date: Fri, 18 Dec 2026 10:40:12 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org
Subject: Re: [PATCH v2 5/5] clk: qcom: add the South-East Global Clock
 Controller driver for Seca
Message-ID: <nn7xkl5q7eaxj7tk4q522cihnvnmiwjj3ow2ibtdjzvpc5xlmz@joqrodbmx5kp>
References: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
 <20261217-seca-gcc-segcc-v2-5-09f0e80870ed@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca-gcc-segcc-v2-5-09f0e80870ed@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24f16f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=kOp5AsfOnlXlPjYRC6MA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX1BQYU5496Vop
 HGDnJacXjnJYXQ7LhqoAKq477At9DkvDBuRngrirt8zLxR8Fi+0queeFDguJhRaC4COrgguqzy6
 EaK3MCXFtLwESm7mMkLBmqQ7gAltLak=
X-Proofpoint-GUID: 1kuChVXN5gbM09hUST0muLaZM_2lVxas
X-Proofpoint-ORIG-GUID: 1kuChVXN5gbM09hUST0muLaZM_2lVxas
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX2bRvCOkUiHdR
 TSrnMYeJkYfd8bsqTVGP2A4EU9EomI0k/D56bu/fFiEInsU0oiyocjXkewy9GnRAYiiA+1nlUbP
 WeRKk5g7E4YkUZaSc9CiCEtTBMs0z4i309X5uI/diHNBAxIFOzJHDx+4zmke6sZFEjokKFOfPwk
 HI5j8ovOXatRAZ0+oUk51RvUF7VpKT6y+sQK+LCB/M1ryfbXRdIeFso8AKKvSpBTuT26TfJ3MeV
 TZLcOIDVfABBDqC1qx86NsL2O+pzk8Xbj49kYxk83NFpWVOVWYry5i6fShMEgIaOm4ZE02q1r52
 6lVLpABoHBkv4RUl3ByoEyFk/hNa+8XlyPdnzdw8FIDiiHNbbDAN2MwoOOdXYnpfGA26gfVE4rR
 h2QJ1WUiIyhHKekl4dslweL8IuqiBBg+2OOmodbv2tPhSOTlPo6fMu7RCNzSFLGrtO4NN2PN6WZ
 eW6tjmg/3ZyTZrKFbLw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180034

On 26-12-17 16:52:45, Bartosz Golaszewski wrote:
> Add the driver for the South-East module of the Global Clock Controller
> on the Qualcomm Seca SoC. It is similar to the Nord one, but it has no
> QUPv3 wrappers and no I2C slave clocks and its PLL vote register is at a
> different offset.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
