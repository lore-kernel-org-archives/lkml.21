Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798211770;
	b=jokA/ahUrOxL18DYRFz0Vgp2d/Dar/LH3iQJkDQUL7XIFZ4CKu3hXwVJabp2piBuhm+i
	 JKlGeu4AcyoGbSsy4wVdkYj7XQ9liLiq31UNLglgvb5B+EG0AnviNRj0RDYmOaF//HWhy
	 LhfpWjv0xAbphiU6brL51jf9lqjYxAbK8XVpBh6JWhdzTZV7/5W7tYhIghgSqc8saU08a
	 asPRcptEemix0jJhEjI54VNVjpdQAr8ijCZYJPgiNqa94LZwri8qlN+zSYIYxeem5HFdp
	 5LT1gWXRORWkx2qPv4K4KxDxbiHI7QzWy8DuDJz1BHaU9SyE3teHr88egcCU9ZOH9TQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uJgQVqaEDnXA5/kkFVEIzCIJrI4PdzXyuGWTR4Ll4Eo=;
	b=d3/uKEhka0y/74aWRUPHx9060qpZEEJ4IYl1lGhaeQJpu4pJ3SXKyi71Qcu/eBSRmwnQ
	 cQwC/JKfqNkhSeq+lTuCQZ1RjMnXFlH3zBKAUrs9/agqQOlKPk7uIPlWZzMvIfyiz/BbI
	 rC04Bq7inxep4TfQZ67Aa+GYVfVqf6ASmbLuzrQKAkOkudLChaEAwchSbObAU8pHKQWgh
	 39d0C6S3OHiicHQIfscp208VCDnUPdSR81yJtLGpSJowb58zprokwJBQy9edecwhOBf61
	 Rvw3Xw8iHGEPg3bo+EfQL4ictg/vaEgA54x8NaywG2SdO2RGWvFHpN7jwJI2rqSQnkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S6xf6nYm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OshEkK4O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6283C606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6283C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S6xf6nYm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OshEkK4O
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPCAwSF495528
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:16:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uJgQVqaEDnXA5/kkFVEIzCIJrI4PdzXyuGWTR4Ll4Eo=; b=S6xf6nYmpCrS8+dg
	QLE4yGt5S6cb34Cv+//VxHUpEnM+cZwfxN1gD4Qc/WaWDyoF48xu/LfuD1dUXKjI
	WsxNQBL9MoRnQCoPkG0Dg8P+DthJsCoU4D1zHJTf5pCfgmO/ZH3H19m22fptqcJU
	wsenNQr6qbFl3grN8R82ExieYrsOx+rLwxVFJWNFI4x/uA3RXYJqIMyThh7UvsSh
	wC5wZd91mwsqMV0iJNesd7now06um871xyYRGm4nATFPE7VQ5Eyk8ELFWyx9ldoX
	ZHI1RoFE3UEIMF4cmFx/ug32Xf6yXhvsJmSjhXyz2IwxmvrkwlJpsXV0L2qElpI2
	gsldkw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js86bacwr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:16:08 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a9d455ee4so8252896eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:16:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798211768; cv=none;
        d=google.com; s=arc-20260327;
        b=QM91pwrsvRMiMkMV3AQuRFiVtqg50psZ8y8U5VL+CzKUq6N8qiMWQca01xba1Xd266
         UBM8NfctKCaxGWRKhmTh6KKULaAkAuef2UVXJ5JvbDWpi5J0JdcXTmUAnOqrDKIxmEBn
         TxuVQ+kgHQC+Qqjmgmtt53Dx8QGzdx2xr4uIUuXbqJyMrEsUPtt8at32awa7oi4dJ05W
         L9YW8IM7jp3FCsi0hdLMcU0rS/6xpbveHVaUgknC1JSGurjW3Qiiku1XJq/5dnwfQKWn
         j6cw2ljoTY0LglG9hez+SAHP9WjxsTpSlZjtTsz1a0qYfXQ5eKEEY7oxZBlMHZbs84bz
         Id6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uJgQVqaEDnXA5/kkFVEIzCIJrI4PdzXyuGWTR4Ll4Eo=;
        fh=IAirDtFOhTnAPO6Ra8a63lIfA/XNlZLspn08ATJBrMw=;
        b=jxQdPoyQ60H1uuhJhVsPQ+BmGL6jBGYLFdBoWeVCsWDk6kdvNLj9M6kZ+ooLtiQDWb
         0FCxl+U8Kbvd2sqHpUmYvi4cVDSQIdM4JQP893ZqylqAWaTwOFCKmyAzN2bOYxu3Sovz
         QtHu4GskySHtDDrXca/qLhEbUvZDzHKHgayBFSZUKFcrkYZZXhwwhtSygo9UrGxB0H80
         SeQ0hwwBGzqPv662CTMdgLBHGBpltodRM+Xs6I27fjWOVRSEpFyc6yD3EYGApb84SxZc
         /1Vb8FfeKcVm9RcYiYnQLOJX4dmHd42rhYqRiijGdrcvaS49I5loPbEuCWbGTlQxKFj9
         0Nsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798211768; x=1798816568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uJgQVqaEDnXA5/kkFVEIzCIJrI4PdzXyuGWTR4Ll4Eo=;
        b=OshEkK4OwD+OKRdIpeiPBCaO60fUcVpvYXC1W3yNcaIMlTIQGBenGGBNOgHPZH/XPp
         Z403hk+57kPsXV9wc392/ndk8Qu9dLsDDBKbQOBuKuFtP/tekxr8vuhY396K4ZREqECn
         RESKmH7zlP32PN2iK/ICfevpwITUO3iTTxc+nfUXedZq1gLe5kiVJb/4vuV7pYLDy4bL
         JcUIHrfFA5Ci85pqqP6ziNHDJc/JGPUVN9+g0ogsLlI32TNF1u8eM5oi2sVMXjvLMOTt
         GBOn8X4mDrP9C+cj749As5c1MrHMD5BJCSZeQCFDZ2X8PNMV5jvFcs5bMDFKmbwbO6TU
         bZoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798211768; x=1798816568;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJgQVqaEDnXA5/kkFVEIzCIJrI4PdzXyuGWTR4Ll4Eo=;
        b=hKRlcDYTJybawRCXycVC+bmJgXrwHes2Z2ZQbZx1b0pddnYM0v4Lyw4uPf7erJN7ws
         DzlLKBaPh9ePDZr1MjkKA2QuFRwRd2DvfSUWRk1J2pNOPi3Gi7ONXXIaLfE7ggb/bvOE
         XBndjQIdVHau1A7G9uxrPscWnjYpRCcfJF9Q6yMQIrpcs/9a/nNNQQaUkf3j0QRCYCGj
         bYuF0S6dM+YQPJt2cxdzENeNIlfbX5n+i3nnN77Wrv7BxnunpqibgybWses4qHEHftdp
         wthAa40RezbxsIhG1ZXC7OF+FYyaM1kbC5g219L8389+bIvO6/CFkNnrZ4IQRypzIs21
         B/Ug==
X-Forwarded-Encrypted: i=1; AL+hErHt0/cmYueZIEjvKqSPeuFhz9CngI3rff+boF48D3A+j9kTqWN0h+rS8rDq9DR1rIwEnW+C1O32jYxulkA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMY+5tr6usvpINCdR813X86+i7ng2/gypiPXthU6BvABKVbF3D
	L1Tx7IJ2e8AiGBUwhkzevZYHFXU2ZqoJBFNA7PDNY53hl+ciF47MLOlbLgrTJZ3BLWCXkHl1YxU
	z7uBQCuLHaHvJlWs/L9v7fqxHEkzJRJsTJpBcEygeOTdgYG7at1bPsuHBFrTkTVEeIHYkbD4gx+
	owrnAEJumk5GP+405r4ayFe+gMUi7QHv7ROtTRcDuf9A==
X-Gm-Gg: AZFdTZe8VsAHAfNi0xFSWGwW180t7DAu0W2tc9b0NzuzkGEMgw5uadjkl61dTdCmraq
	UY18g/cVaKwlc2GVcv0M3F1t0Dxf8mgLFnSmFInxB1Tnh0fkjNLOFOLAcYfkNy5hiEg9JRoWKVG
	ltze051Zl/ZxWDqhMPPZUw8M2FxlB1F0xVG7MrPqahqzqC6sZmdJ2gqqEbz49Kcgj1ag==
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr18406236eec.9.1798211767812;
        Fri, 25 Dec 2026 07:16:07 -0800 (PST)
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id
 5a478bee46e88-38b182068a6mr18406204eec.9.1798211767269; Fri, 25 Dec 2026
 07:16:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
 <20261225-qca6595-bt-support-v5-2-e46f548b0d61@oss.qualcomm.com> <20261225-white-tarsier-of-pluck-ee6bb0@quoll>
In-Reply-To: <20261225-white-tarsier-of-pluck-ee6bb0@quoll>
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 23:15:56 +0800
X-Gm-Features: Aa3M54oLacqnuHVCfcYblGbys9f1caGWui-zbxG2UMqjGo0iM0c9yuH7nWfQ3P4
Message-ID: <CABEgwVO6TZPUmcs3z=qQjWn8rjjfkMvy0QHFf+9ox+G2mya=-Q@mail.gmail.com>
Subject: Re: [PATCH v5 2/2] Bluetooth: qca: add QCA6595 support
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>, linux-arm-msm@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfX5Z0l9K8IvMH4
 lMdTsUCbGM28xJdvS7F8Oxoua5tYF0J8c0dbxAQs5M9VqmrqRm1/6b81RVquzvOxlpptFtbwsyg
 TbW9eSBV+ojkPHtoe2Ckif4zJowlYFc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfX1Z/FSb7Q1bd1
 9eTPCl07geJU+CRxv1OAUAz/g0lzV9YLdZyMx8uI5bO8TkWAsrs08IkhvbCls1U3fsucTKEATog
 gOkf07isanUds+G0gCnHlRjoi65rfsWaOOrpk0D48kFX3zg5BHbp8vYGwHqBosx2hT8/g3fxhPD
 NhZ/R9XGAhYohutVV7MWjMZ9Sn95VM3IXWezjHa3I5qQZTGhLqqiPhtaqV6BiBkNyTIWEQ0YhsW
 X/xPS5Ge7aZMMzbS7msxN0pCZ0KIpnPK+vH6zuNjhMF2/qeNDIqlUxtdTejUP0/bPzkWo35PfLB
 xX1tjQLFW41kETjhKOdnZYNRSrV7N6oc7DYS6WOfoEveqr1WchMPE+k5VBcYfpN03PenZLFMxeI
 X/ZFteYpjoqEE9WltVj+zo5odxdFQhriFSX8OcCCB4vvFi6WdzaoGGcCancnCmIs1ows/M1iskf
 SULIK/3OcKKjhdn4C+g==
X-Proofpoint-ORIG-GUID: FOPe9v_y7OPL3ydbzMRyPXj4u3pLhlSB
X-Authority-Analysis: v=2.4 cv=Cr8q4X4D c=1 sm=1 tr=0 ts=6b2e88b8 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=8Z8VypbD5iNTPSuifuYA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: FOPe9v_y7OPL3ydbzMRyPXj4u3pLhlSB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 clxscore=1015 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250060

Hi Krzysztof,

Apologies =E2=80=94 my v4 reply explaining this was accidentally sent only =
to
sashiko-reviews and missed linux-bluetooth, so the explanation never
reached you.

QCA6595 intentionally omits qca_disable_soc_logging(). Its diagnostic
logging is configured by NVM, not by an explicit HCI command from the
driver, so this call does not apply to QCA6595.

v6 adds an explicit no-op case to make this self-documenting:

    case QCA_QCA6595:
        /* Logging configured by NVM, not by an explicit HCI command
from the driver */
        break;


Best regards,
Junlin


On Fri, Dec 25, 2026 at 4:25=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Dec 25, 2026 at 10:09:40AM +0800, Junlin Zhang wrote:
> > Add support for the Qualcomm QCA6595 (Genoa) Bluetooth controller.
> > QCA6595 is a UART-based Bluetooth controller in M.2 Key-E form
> > factor. Power sequencing is handled by the pwrseq-pcie-m2 driver.
> >
> > The firmware uses the "gn" prefix: gnbtfw for the patch binary and
> > gnnv for the NVM configuration. The chip advertises wideband speech
> > and valid LE states capabilities.
> >
> > Also fix a whitespace error in qca_power_off().
> >
> > Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
>
> Same comments as v4, v3 and maybe more...
>
> Best regards,
> Krzysztof
>
