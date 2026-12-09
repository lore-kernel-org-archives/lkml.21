Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826035;
	b=bBBbiCBeJlGs4bklWZvumE1Ee5E/3jlmxY0LZ8HHv66Ts+CifDT4gbOIIS3hsPx6KmpX
	 mM1GHvHYAkNomf1vflM5wEYaO5VTsh7G9FncLXDWEEGjyi++p6XzOdFMBbSfBY4Chg2y+
	 4oFBLS0nWQtzqubmo4h+JZtcYIm0SFNm180MjWvzpgcNGN+6f5JZzOXnmnWYy62e5KKib
	 D4JobwIjlGDTr98ts4NnduwR/TOT22Jo9eaWfPMzxfOwxgRqZceF/rMjMZJeB3zJVxxCe
	 2WeO6++ac+pvHQOfXqUDJBVg/FSYfrZ1yWUGRVLSN7AIXqHsDNCsgq6R5LoTmDXHvCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W6Ibzy8rAvscyZT+t5W6szvgYABkhN3Ytrxq8+qo59I=;
	b=L4rM04A6IKvBKS4GfCCWstc3hC9+siHh+6d8UIUH4rQNojXLffOLwXpZGZN0sEbIIRq5
	 tjhivlJgmpAjdsr3WO5KKo9oj3iYIDMGJa8Cds02UN09gXLf8O7I8saUd1TUSB+gHnoDp
	 8g/OnKjWYwymdlPKGgy1ZqwevkhqYYd5AYqRdESV74RsbFNhUQLoa8G1uZbW5FpSTYBv/
	 199DQRWIjc8BfEkbbA1NjFB0mPquRniC/oYUDLHN5ybigVDvdJ2MUMYoihHCfng7nirSD
	 eJ+sJJ4RxEVel40restrKmqP4Mhngp8Tn8lgVAnAop+05Nez7ahBCgWfN8Bv1m3vGPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b0Hx5RZO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GrGflcL1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42AFA606A6AA
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42AFA606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b0Hx5RZO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GrGflcL1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkV42234391
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:20:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W6Ibzy8rAvscyZT+t5W6szvgYABkhN3Ytrxq8+qo59I=; b=b0Hx5RZOxvUuBtMw
	/9jv448nIcxdaJoDtY2u6Vh+xqSquwpW6XShDNy2JbU6RCeKT0rzGc68xyyFfKKD
	CnG2H6y33/s+oBTVhHd6FxnlC5JUlqfeFev7R+1vNBxkus5x8Bfh/Ggr54nCl6D3
	x/xfl3bMO55zoqZhTcZB8VbMZbuxzy3Np23eSWGhIGrjn12m26lMYJLCWeez+ghf
	M7JxqWEcHkPaxQOaEwgTg1LTXgldAzcrSDHxAfO79VsL14EHt3V0Tr1WCc6M+Yp0
	s6NySAVUBK4MQoUiCWjRa2WdI+EUYhc2ary8YwCneG1CAHewJi13fXZtHHPxm9Tl
	w2zUrw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjqfa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:20:34 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d3e7ba879so20216341cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826034; x=1797430834; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W6Ibzy8rAvscyZT+t5W6szvgYABkhN3Ytrxq8+qo59I=;
        b=GrGflcL1ykwzjq0xDEDv28ZjoKwO6HSdl/9sQXWRijv2hT4VOp+VobJyx/aFDwHmzH
         pCTULAama1pE/EIM9tozf6AErEUaDXe/YJmSnD8a7aAepnFnrXQtdAw8V6Dc2ta2LyuM
         3kb3E2aaC7iMy+0GTBfuGy2gqrLsZaqXmKzWCem5LvTFqNyPZyfVBszISBmQUPUiJRSP
         pGsN3DkZHhteymefPyY1gP0wDVBfbMw7aO4e3c76yqHpnsy5TNwZI6Vq48ZZ4wZGTASr
         mNwxSJ5R6BCRKonxUxXZTn6iDfE1APk8g9UcNxjAfnF6LeIpjf8G5TxbTGOqTRF1a1jw
         7L4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826034; x=1797430834;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W6Ibzy8rAvscyZT+t5W6szvgYABkhN3Ytrxq8+qo59I=;
        b=Hg9a9Lrl/pGD+PalajYX58E5RwZZb9XHz7Z3maM1AQrAF/OCnl2VXDkeBeqkUL7QuX
         HzO6gNNKWcFEy1MrFST7kvvlwGWN9LIW8Nkq3+OINipBATdEMre0/Uk3MrPQVO9L/1cX
         MTqH58YshMmnn9IxDtn7gpttBPBZ9lNdYVkEWmIBmf7dV7YhDud3/BlGE320CS0DfCnD
         RAh4qN+m+VnvtC62Oyj9EgIsgShKocFa4n5wwYpTQP/OeOftWzuV6yrELhIZbxNcRVaW
         o8ZxIeBQ9RiMzccN9QE5nTkSpX8i3cEwwwXRE3M0PLAhTkwPgnhzQAuj7vMiQUEknylx
         Gy7g==
X-Forwarded-Encrypted: i=1; AL+hErElgsXjWtVZP2M2hV9twAepmCMmibHQ53VNMyZLvCsy9jw7ZXLwLz+6LwQlJjEmS01IjFBVs/BPf7+wzMM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hrap+5l+YmBnMzv557+2Tcrt0LgqY7UnD2pJpLQlnR40/Pk+I
	gOIWhoYejChDGPMfpwEJgwQIl9KUOJAp5+feC87jfrtvC06X+OJ9OJAZz4NdsIhLQmoJnql7I01
	z7b3co5103M04Dte0FPjq3HR2bVa/Qc9UPl2p8DXrTCPwU0ysFW1OxLZ4AhUtlCXgcRw=
X-Gm-Gg: AZFdTZcMSMNkBZKlEUB/EKI38UCvx5zwVqYoyKg6YoIsv2nzQwg6tr8Ck0nO7wwxlYl
	axmQMZQpa4BvbQUk5Y9fV2g8aZUZ1dVeJkUZMIQzW/u0vBhr+FFaye8aONZIzxkRY/TRmEKT7oC
	Nr48Wl15OXzk2EJTXXxmz0s3QmxNEo0Tz2VQ56ciu9JDMF87wzaaHxX+C5SGR15kSf9bS9VwudB
	xbxC3LllpFe1C9B/Vo5253NBKLImGs2wuFieQBrjJyesnt8VSQDiKYOYm6wFMNr+OWj5parD7BN
	eeragWgsM+WxWXsBfm+xJIwzLcIQXExz+xrvFpivzLjRyz45trPfo9jjG6WcPzA+9AWpAyO1jUU
	2ClTxwyQrN630N9qRrb1mXEdaOcgcUPjqiTmbCWsWCsyiVbNllzlu2EsoGZSujGt5vC31HH4ywN
	998ujHz51qewSDLWveiNltg8GWlIe2dLhNiYH5MSKotZycq+GmrVkQA9mqVbPecQ==
X-Received: by 2002:a05:622a:124a:b0:537:af9c:1538 with SMTP id d75a77b69052e-55e7da915a9mr37255741cf.69.1796826033443;
        Wed, 09 Dec 2026 06:20:33 -0800 (PST)
X-Received: by 2002:a05:622a:124a:b0:537:af9c:1538 with SMTP id d75a77b69052e-55e7da915a9mr37255071cf.69.1796826032801;
        Wed, 09 Dec 2026 06:20:32 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm41398515e9.1.2026.12.09.06.20.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:20:31 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Mary Strodl <mstrodl@csh.rit.edu>, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Bin Yu <byu@xidian.edu.cn>, Cheng Wen <wencheng@xidian.edu.cn>
Subject: Re: [PATCH v2] gpio: mpsse: return -ENODEV when the USB interface is gone
Date: Wed,  9 Dec 2026 15:20:30 +0100
Message-ID: <179682602795.61446.6697370639702954588.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206163150.3310-1-25031212351@stu.xidian.edu.cn>
References: <20261206163150.3310-1-25031212351@stu.xidian.edu.cn>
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
X-Proofpoint-ORIG-GUID: PnaDfLW3asUtz27ni4AoVHNoPtgenDhl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX+0CslQU/2WLL
 ZTiGqrj7qbou1HbO4CElDTuF5lA8lu7LxuFgLPSpFwKXFHdN3KI4yre9JSLdtggWpidF+qdZyVx
 aoyZVDJy+cQ+9PshaXIg9Q9nkK0scVI=
X-Proofpoint-GUID: PnaDfLW3asUtz27ni4AoVHNoPtgenDhl
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b1963b2 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=zHFEvKq4NLa2QZ3oVoQA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfXz3lWNH0OW32s
 d+wN1VN8q4ETcbit3vVXfpLyLgM9r2b45Y/clgwx3EiumYTMzIQvfqVbLlHFSnsqaaVgiSbn1Ah
 l6OtfbeaSglTANNRvKW5vz1245XdS2js77brJW5OJ+bnPmQSdAlbkoODmlmjzvZ5FoqJ6z4eKro
 qoIX5FX+3hFNR77W7Mqmq1yUvd+MlrE5/YEO9VA9s1rJ1PYcGNzhtpT/pPYraMyetK1GM+Iojc6
 sWftvHeXr2vkyxlNqYP3DRw7pH5qEK792EoCLsgkyeJTd03rn1DdK1WAfYz1Yclp84esnDskRk0
 o5+3NT0v+tq4wrPhtH3ynua8bCq0+GSPh6qYpRCFYyuNirMB8Yomv5O8FPhsXqgGpkn8ZFuf/H5
 yY5YH6eus3VHxjzYZB0LuQRG+ol+j83wbp4DZGejIZWI5q5JB7q4sre7FaaEmh2N91MAj4P3hL+
 aPhdh1vqPb9Xr1Sb9SQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090053


On Mon, 07 Dec 2026 00:31:50 +0800, YuanZhe Liu wrote:
> gpio_mpsse_disconnect() clears priv->intf and the interface drvdata,
> but the GPIO callbacks keep dereferencing priv->intf.  A line request
> issued while the device is being unplugged reaches
> gpio_mpsse_set_bank() after priv->intf has been cleared, and
> mpsse_bulk_xfer() calls usb_get_intfdata(NULL), which faults on
> &intf->dev.driver_data.
> 
> [...]

Applied, thanks!

[1/1] gpio: mpsse: return -ENODEV when the USB interface is gone
      https://git.kernel.org/brgl/c/ad0efeeaea17057249a7fd126df141115fbcba2d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
