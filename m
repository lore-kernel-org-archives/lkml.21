Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582892;
	b=NgBkR62AixgvTU+iLI8yq0Bu7gq+Ohq5AXfrg2125aLrEWoQtg4d9u7Og/e+xHpNIfYh
	 Yi96VOIRZTc03IbWpaXhtIBWPVBw/iuo92Kxi08pTk4Qk1Nw+LqOpAZmlZ4T5ox2LdrYA
	 qhiQllosq2eTDd6QMHX2/HAL0JyL/v10q0MwZF8Wdotzlk6fsU+HVMeD/iaRwep0OaIVp
	 C8SgIk3DajazJbgwJdaEA3mgLPUQHyyUuNKKN7Ir2ISoaaZUmoNOZ4roOI0cyLxSlxB6o
	 JW7jq0bcSpYSMfWBCpFMnpg+pR3rcA3EBGr8D9vjDzEsJ7hJhhdpKdgO8OpmDyouW3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582892;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cxtaQ4+UhOXP3HfeRAzLwYKOqvNCMPZ5wPinK28UhqU=;
	b=xWi8CxAqzAJcO4vyk67+MQTQs7HitNHaOlG7tYV+cDTDi7ur4wqLjFBqDM9dR9p/dwDx
	 OOkkjkJQJxz9la/ns7u51TIjysqMqMpDCqK3qoLrSxjDc+1EkgKjdYgMHlWYxo7YKZAjD
	 smq6GoDDdeJwJ+oMqiPovJF8s1eac7XXh3RrEoqoORmPeSKtIYoGQvtTJ3grpw2fCvbZR
	 30wXO1TSSGtIYWN9lA+pd8PPNDS3aRBywkzXMkimi4xVWH6e8cWa3WG/ZTcmILaAZ1UXY
	 77Omyg/2Yi9kIEEtgw1a87qCGxmOkLZQi9Iiqk7/ioJ/VUexAJmbjDofH6xf00B2Qew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KStEU5l5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="dKm/Z9qf";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B22E606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B22E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KStEU5l5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dKm/Z9qf
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QBgt1837295
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:34:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=cxtaQ4+UhOXP3HfeRAzLwYKO
	qvNCMPZ5wPinK28UhqU=; b=KStEU5l5jEN12RyoannMgmL8H6NjCzalyEjXKmuG
	B+jlveJ9uG0kFV8WBhp7PGOVv96xwrhfcWWXLLWbv0KD/LYNwpnG3csQLujRgF+8
	1jIBSkqvRZuqpOsTkM8abFHGgDv+QMyLZmiw3wdkhdniSAZJyv6KYDVYXcLVHq96
	dkqPsmNtyhQ48BgbBQL7N/pUqFi45WLwXmexWKUExqw0W27f2nYoppe0qgjyM5fU
	NNQejMAy1leXzON9NxW9OBJOrdqZJ/nTXyZF9MuF1M8sFXH8qmkm3x8nrKPTYiIv
	E6g7rks8/TtioBEUZvNIEeCRSDxOTjI27DYl3zCjUP27yg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a1nx6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:34:51 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94c92342b0dso249191685a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582890; x=1798187690; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cxtaQ4+UhOXP3HfeRAzLwYKOqvNCMPZ5wPinK28UhqU=;
        b=dKm/Z9qfIg6ZIZ/SleqO4NOJpIozMaJtgOiFKDhq30pManLfbZBlu0vpY5OdUIc4y7
         R6erpKn9vomqiWcV0vBEmx6eulcHOmsDtBSfauMF+x3p9aBvAigDfqfP+4dI54srIxVz
         0SMugRaxhTFdDBjgxyHrzwZ1YWuR6UheaKFHCPvQXKwkSSmreMfECIlsdN+aU+OlRIro
         0f2nHBH/8S49i5fCH/kVvY6/QmVp8uyIoyUKu/ZijRX8qFlQY2YPA/hk9nmv3xnlZYNy
         +Iof6vQgP0DO5Fh+CfM71WP+Uklu/+qL8krZPQDitTJktom+cO2avJBj++WRf9O6eZcr
         jpOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582890; x=1798187690;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cxtaQ4+UhOXP3HfeRAzLwYKOqvNCMPZ5wPinK28UhqU=;
        b=uiLYN/bdALNtrzJXEM5d/KSdUV+26pZ0CcEw+ceeAP6nKc2rOxvdDEcuxS/s7XIsqF
         FvVm0zIdPDjeXLTsTVGl4vsGjNuxHb/Q41b51YC86okmfRg6D2TXxq4uhy84q8e6w5l6
         39Wg0syfGhBtJpeVpg02sMsu+ic9xoIjHLbWaF0JglP7GmXozOjR02lea7BCo899juPy
         JpanFh+oHu+q1IQY2mz4pP1wd8CEN1kipTZPWlDScQl/7XfI00Wo76oONw8fR7+zOYQw
         ojZA+PY2/zUPVtLaIgmPSqksqHocy9zlyLgLeHj051yyfJsMixUy62zd+tQqg/aZLAOg
         r7jQ==
X-Forwarded-Encrypted: i=1; AL+hErFsdUB87sbDLcodW5Bd2Xu2/t73t68cHeBqMk749yc5wc6Wbt0iF6g6gePiH0iWz1+MMFEb7AS1Sl/cJ14=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpxr1Q+KMSCl90Yy/JtgJLCD+MzQK2EeUUni28a37FnS2wi/dB
	sg6I5IYOHNG5B9IHpemonbpcesnirk13gCbGSll6XmI9aFseN98RK6nZ8tuPhVPCerVkZBswBMb
	cjC95qHsbeh0qK0BczwiQj7YBcGqCAJdczBHdnPoRsSuefI5IhgzLhlbWv9HtIKEVzy8=
X-Gm-Gg: AZFdTZfphVAFGUxs9qKNwv4Q8gF/7SbmCpYD2TxpBzud7UOLUOikctqvWM6gjz0VMzh
	dpFwOpUpf/TMSsGpT8m6+SUcoCRR1RHrBfHhmiBL8x2ViIC5Vh24+aD6Lh4V2Sqy8mkZ51VUwkO
	43v0O+Wcmk6qjlNIL/56/RT9bAt7TWbaC9lSR+zA2zAAnTWgzK8PkgQLAS0JLm8yTdKt5tHx15O
	yK8/HvQR4FT1ad1H7PgVNEKXpqfxFNHtnBjJbGlvoG/AIn7nG/c/dDcexZjav7DeNKh9OXjUHij
	KgsZp7EJdTnv5zZrnboxBv/hrTsEcDF+fWq1jMd+AatMQZksRCQnjHHcPkt9YOuylvE0BhE/7EZ
	dfvJ7L3ZZPfF5ZvSol6WX9HPs9HQayjAGuh5PE28xTAhFUbXclKdSECNNhgPh2bNsvLxL2d2IEo
	0=
X-Received: by 2002:a05:620a:298d:b0:94a:a844:53dc with SMTP id af79cd13be357-94f11149ce6mr911902185a.29.1797582890339;
        Fri, 18 Dec 2026 00:34:50 -0800 (PST)
X-Received: by 2002:a05:620a:298d:b0:94a:a844:53dc with SMTP id af79cd13be357-94f11149ce6mr911898185a.29.1797582889712;
        Fri, 18 Dec 2026 00:34:49 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm25924695e9.3.2026.12.18.00.34.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:34:49 -0800 (PST)
Date: Fri, 18 Dec 2026 10:34:47 +0200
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
Subject: Re: [PATCH v2 3/5] clk: qcom: gcc-nord: add support for the Seca GCC
Message-ID: <7nl2naerwyg7spw7dldslq2wxzklupg7x64swinz2mu3mhu7m7@dfmuxxosj5bo>
References: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
 <20261217-seca-gcc-segcc-v2-3-09f0e80870ed@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca-gcc-segcc-v2-3-09f0e80870ed@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24f02b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=Wk1nfZ5mIQiLytPbbT0A:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXz4Rxw08EufXm
 rnazauo5PrM4hTpa4SWhsI5BmxCjf9xChzYjhp06hjJrqLZczklQ3XnqyfImGDmRj2YdkyzK5tH
 0gGfQQZNr4oO9SFY65TvldyOesbH83zTXGMyThFQOA0vI4ii1YiLQNQRnAT4naw+BZCzKyTZAOM
 hySZoQH4CdU0Ogf+7L0MFhIyxkmDxuB0Xp74uWym5Nk+v390YLmcl14jfbvCyYti9JE7Zy7Z9t0
 OEJa1f3MBKRivQfEoDvuHdDBxowEuHOrwyGaT0mpLZHiKDtOhPUw6SnvIOyD4rCOJJ+BGAV1Olf
 HFKQwWNBM7IMjuSXbpOKGBcIO4Au8SLRwGmW4a1UDu3B9PlQDRcAiiPQkt3sJaxepLaCBJZu4YE
 SC3lNKHsIuSU17vYu42PpntAmj1RvhD0i+t4CuPKt78E7mqD4J+d4mBdqG1P9+e5Y3RO/BobxGO
 dvf+JiizfeJEt5Izmsg==
X-Proofpoint-ORIG-GUID: rz9-MWCkF9ckn0_Y4G9j6SAYR39fRsvI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX0NCojaVYrtDx
 rKvzNZ14YaxN/I6sZwIwKvPaZM9CoPGH8YKkacmG9sy9KxSpnRavgwEa+h5QBEGUEUc0/p3AgyP
 wsuJNNxbp+CP+RQTVv1X1/atteGkNag=
X-Proofpoint-GUID: rz9-MWCkF9ckn0_Y4G9j6SAYR39fRsvI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033

On 26-12-17 16:52:43, Bartosz Golaszewski wrote:
> The main GCC on the Qualcomm Seca SoC is compatible with the Nord one,
> except that the QUPv3 wrapper 3 is not part of it (it lives in the NW GCC
> on Seca) and that the PCIe link AHB and XO branches are at different
> offsets.
> 
> Add a Seca descriptor which drops the QUPv3 wrapper 3 clocks and reset,
> and uses the right offsets for the critical PCIe link clocks.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
