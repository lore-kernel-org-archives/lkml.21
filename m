Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215838;
	b=aDh9eQuL03AN2GlhapGq48Af2l/MwGoC1mRjXnyuNksfPtm551fZoQm9lSItrdmSvUKk
	 un+wDPCNm6JQ9fGIhO1QphdPsi1MTtxcUVKljKEbTSFETBJUcGly/A1qoV92z80YpE2i8
	 pMVg0jH1kl/27Jk0g19Z+JS7SfxGqyjjE3YyTeN3M594t30hnKOMGUAA4S8rBjAzqMuhX
	 fNzfQxWz1Z2iPPt8hwGFGF1QncEeFR32MIsiaKgryi3vGXvV0B/gyiVLSWfSFymvc11ob
	 WdGg6MVs8603Z2FAajAXLzBG4cbCaOWbcRUplroRKGwkSXefLL8uptdzyebU+jDtDWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215838;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X/OG3fmKnftaKuCLymm/v+sXFwwFBK8c7nYL7ocK97w=;
	b=y/bF5LyRqUx6DbUPhWOCPlet1FSWyyM2/MlkOibWClsUqUjAESmMWQpBnH5ClOoKfSA6
	 yKIR4IzzQ2RQxYAeZSxhcZZJD4MwChByek86UJIWVJQDzmJ58faeIWu1YOj0g4/7XaUoc
	 ocJpgH524eyCPKROzWdPigfzlJRzITYBgDclV2Hz5t3f8KlKsGWYXs3utFwl98mIN1pMc
	 3M7ML/H1/QmJpyGe7QdAxhyE/Tg+wMpRgPEgrxUOOAs9qNSOYTCfNKLVzuLTuI00tjJFC
	 HpGzLoJgDyEvSuFJKvFsu9zK1KKMcX8UOFQUKimDVyHs4hSNB6ixMNuCE1LHtf8EsMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ilNlbRQq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fI60xl2P;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D419606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D419606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ilNlbRQq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fI60xl2P
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BsfZo3684734
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 12:50:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=X/OG3fmKnftaKuCLymm/v+sXFwwFBK8c7nY
	L7ocK97w=; b=ilNlbRQqtWSc7i81CAcgzBsF3E+tBV/nbnBCVcvFaA9aEagzj/g
	13TpfiHWkudaVDbPYlKhD7VQS7Kmv8iPk2DAOYNstYX1TIeDiVtNARtUfwqKqavZ
	ZiNuhXyVG8C3DlB748MxHtNVE4ml+SQ1u0bHBQw3bkIo1F+MFHLChbBlqEub8CGk
	7DXrmqElA2C6KZJSGWIPEklia5u/+UX3qH6cdCDgvN2bFrYpazZTWMUcF32JKnJy
	GcziSCrhrTiL03/joRx365ahJU4npA/bkL/3cpjwCQI33QVM5D0UtPpDVCGakBK3
	UspBQfGN9BpQoDP4vVaFgZBtqiSXiSHbbAg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1bmn1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:50:36 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso5167411b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796215836; x=1796820636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X/OG3fmKnftaKuCLymm/v+sXFwwFBK8c7nYL7ocK97w=;
        b=fI60xl2PcimZroskasRU8JZ4YZq4daQOf6XKoZGTjLMk3jO5v1TwVDEeGyuTzv9/Uz
         Ft2jC0VWo12SBX0cOF82WZx3MqTKuGlOY4yyCVGiL0dSxTdPvYdmmLyfxqgH611uSvsq
         B8PImyB+KsjkBLhtlKOvv6Fyhqh8QC+xLnsaM1oA5MC+4Lwzw7xIV17elC4QHG5mQ30h
         8BCTYsLaOlms9x0fmYpMi6cNhriQpyKlSWyeDgs816sH7o7i08aZtv/kh8U8BgqZtZDM
         4Nwtt+ug6UvxbIGTGFxqB0Qyszagb5MShq30OhI15h+mq5UJAxXVi5QfF9UGiyjfl4eq
         vf0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215836; x=1796820636;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X/OG3fmKnftaKuCLymm/v+sXFwwFBK8c7nYL7ocK97w=;
        b=Cv9XMaLYKEYfRFWwYU/qTJF0HQGM4BvoLOU29j6fCsQH/xuAtuLL390+SzDA/xuZzf
         Um+SYwz/SCdXvI3XxVIvS4FIL2ya4jL7jFlwX72n0AuG7a/ByyVw+XD3RRC1bdoS7KYb
         aOYnUofpRI7ESOsnUIwsK1OIsghXnLf7AEFb82cBLbAYqcoMHYwdK+pF9/EyZ3UYMR09
         cY07/Rfy0lZgYV7XIkdSu2qfxgTqlp+aP+PE2E3ejDIe7pZ5LS/b9p1JWbkH1ZEYCYCe
         FohcGpWo7rIfUMW4TVqOSEpLPWmN1eccIHOTzTG9HU+2ed2VWSenttZZ5/5NT/e9dqIR
         fMxw==
X-Forwarded-Encrypted: i=1; AL+hErEnqdlfAU2Ds67wWr3GgKzryNCN3V8v59YAp5vDYZLGHaap+69HDZndA7k2i0LHwuRA70/sUlwXCGDk440=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AxAGHTXy4S6S+L7j2sBeh3yzBmllEzasx4iomsylMBdMi30US
	88AiBEP33VQK/Co4l/YNYJaZ2V8pxVyMuiwVUNgQUbu0BDtqrJ2h4+SQRXcxuzEctd/6ua7Lnvq
	WnW4ipvXVaADXpjMbYGXJQ7cjCMK+8jP1ENQ+qd0CuSh5YDBhVxMuIxTNbb/venrLTcY=
X-Gm-Gg: AZFdTZfTkvNttKPyNXG8zT8unK3c2SFApRB8MfZ7s8ksr9d1EUBrurqR0l5QPecx/Y7
	uczqI67P7sorr6UCWAdBZSTs/Wi8QxXUa/XeLPq/Uh66L7yIW7RdbggjvyfR/Iuz30Ida6EJLOE
	E1741kH7XnYtDdteYVZzzGGlhXB7YUX+oNndlOQvOO18TjZHMLyF7YuEnJeVqBGlTo2g0HVOsLu
	HWR7Fk90ctpmCs5ilKbvTSHby2s4NpmheOxCm0xurQht5PPMHB+g3lu1EdKsEKaIlUwEvBt1ET7
	PA/MooVy8ZVb1ODZfzf/vg3aEWblMqMf881gVbgUGxy4hreDOxp869HaV7Q0RyrimeJ/z9bJ+sb
	hEpvg94TzQe3KKb06L0UJYAO68alZzhuS8mfNFra9kSmICNf5d703l6Ov/xwi7wwn0qZgtvmoC9
	4mnnfsAS9ATcgoLDkfk0seweZSBsAIKWvAT42UlQzMfd0eaAJd9oRBg78=
X-Received: by 2002:a05:6a00:a417:b0:892:e080:4ed8 with SMTP id d2e1a72fcca58-8d3c1929d55mr13083882b3a.47.1796215835958;
        Wed, 02 Dec 2026 04:50:35 -0800 (PST)
X-Received: by 2002:a05:6a00:a417:b0:892:e080:4ed8 with SMTP id d2e1a72fcca58-8d3c1929d55mr13083854b3a.47.1796215835466;
        Wed, 02 Dec 2026 04:50:35 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cdfbe269b9sm16048667b3a.20.2026.12.02.04.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:50:35 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2 0/2] dt-bindings: mailbox: Add Seca IPCC and CPUCP mailbox compatibles
Date: Wed,  2 Dec 2026 18:20:28 +0530
Message-ID: <cover.1796215830.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-GUID: imzdSrNoNZ8GkGOMvVFx0LR3pnM8fbEj
X-Proofpoint-ORIG-GUID: imzdSrNoNZ8GkGOMvVFx0LR3pnM8fbEj
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b10141d cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfXxJatC6x/l9gI
 liaUZroYaPeuiQXMmbmJ1LXLSe3CE+zWtsq6eBG13foysMw+LAkafg5B+pi6x8YImI1YshNhk1R
 qfdAo56juXqAaUV2oe5RFt7qZiJsxpxL1C+M1A0OsyY5++DEVhvMydoZsarTtnc0OmGxYxawUZn
 6Nob/2do9zIjEg90/FYnzXyw2ddJA+dkHfZF+EswWT67jfg7KlTQUwHLljmnIhgygAts9BPB3i/
 oLo1iZ4KG1wysxOKvwPw5EqHNQsxlCLKx9QwemSeI2EWpyJ1+3CKXStri1+sfhNjLN1h60PIB5O
 dcEBrgj3jMBkSVtWqlCsrdMZbP45II1w3IevidSVEm3SB8InVnycSEbxlZmqVfCJBJfYKXp2013
 6atlb2132fAhcSkyZXy9P3Epfn5XUiKawO0+jaepyXG0w05zkTKeuNf714e5wKNhSx6HksK54LF
 AX/ViOuFy9YhZlvORzw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfXxDKYP+0Cw52Y
 wqiFaeuqlMe2HX5Mpq2yn+op58wsW+drcmwBMTvWr+n9zd4wOns6wOGtVWajEwbSKBlPLMQ/5Eu
 wIABgqMtV+F8Ss9o3Q9wCWmLZ6W4szo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020050

Seca is a Qualcomm automotive SoC. On its SecaAU variant, resources of
several peripherals (clocks, regulators, PHYs, resets) are managed by
firmware and exposed to Linux over SCMI. Those firmware-managed
controllers use qcom,secaau-* compatibles, while blocks managed by
Linux use qcom,seca-*.

Document the IPCC and the CPUCP mailbox on Seca.

The Seca SoC device tree using these compatibles will be posted
separately, once the bindings are in place.

Changes in v2:
- Send the IPCC and CPUCP patches together (Krzysztof)
- Use the qcom-ipcc and qcom,cpucp-mbox subject prefixes

v1: https://lore.kernel.org/r/1a2010d7c4f4ae5d4629d2709157d7d47c20b3ea.1795517600.git.yadu.mg@oss.qualcomm.com
v1: https://lore.kernel.org/r/5bfd311f596ea5945b7c2251199d2d0ccff41133.1795517617.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.

Yadu M G (2):
  dt-bindings: mailbox: qcom-ipcc: Document Seca IPCC
  dt-bindings: mailbox: qcom,cpucp-mbox: Document Seca CPUCP mailbox

 Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml | 3 +++
 Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml       | 1 +
 2 files changed, 4 insertions(+)


base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

