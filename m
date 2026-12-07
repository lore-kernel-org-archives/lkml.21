Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796626509;
	b=ss1zjS/mS6kUbKO49lRTg+bFCLK+pEylFuOFJ6Rrltd+xJtXJJjcn2X8rp3Lh7P43OE3
	 rYBb9/MXDGJBfomtZ73RhLkdJckf4ABiDJ7Kk4L6WU/Hb8mZDOA6QeNMXLhZbvs5KDDWP
	 lqKpHO1/wgvdEp/ZZnnTlN+f5bHjPLqIBWQ1YpjMpydqByQnI3jphqkOscGfvyEc9pClg
	 B5m9LmfRy5YtMb8oNbD8A8ikOg1rlLPxXzMbIpCdxcRAsynFwfBNQjn1nNGh1sJImix7g
	 UuD68lJXGL3iiNTSBq11fOLoCQg1s/mjCWaQPf8P8shMSrJSrnN3JcCfBhWT+9Bg+8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AjdJS3XHb5tatFyuXKSBls4B2iTP31LjxXzqEx4KYWE=;
	b=2WHqiBPvRNEvl3T+lqZaEWugya9Js6rRL0yc0uIMVlpe5CXdBZa0N2Eqhnw0lApIrFyU
	 pAXDos2JMXoSCMrhhH7W47/cOW1ImOeoLAF1NHSRqhyAvMa+5YD/FK4cw4CHuZnhvytcD
	 IodHjrDNdgSYu0lv2B7FFIXikvTh557emO2ut74MuNYjFK4+2UU3FsO9BrGVbmwIBJCQc
	 xUUs+Hy/T0XGFH5VYCg9hvAcaevdPmnatYuIog1GSePo9asNASQd3FZQMDfkp+LQkry/s
	 IxRC6GI9hOhGcy+OegJvqSh8b0enPuS1HqOrrGuOsYC3cyMe0Jx60yj6KpD12enktyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hnMCihrE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iqvcXPhU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B078606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B078606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hnMCihrE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iqvcXPhU
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jsHt3756983
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 06:55:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AjdJS3XHb5tatFyuXKSBls4B2iTP31LjxXzqEx4KYWE=; b=hnMCihrEH1aMMifi
	N02RuoV8UAnE1ukljywfikgq9V1xk8Bxz4BSNfl6/2HoBd2yg2M8kMAe+LY+4Ppy
	rfFcOJPLx5Df2qFZbWpU3A9MnR4MDMx7d517HZZGcj7vyrb5tp1X+EjGjqX1EAjj
	3Tv5xkmYsWs9mQHbFUyI4umaLwzALQae+HqvBSPWu55CrDdswtjJi0J7MLrGx8Bn
	pTDi4p7tHrG2SsuPFzCmps7qjD/qOn48FiX3azNT/h2bWT0j3m71nTry9ZvAu5YI
	ws+bhWpiIxHX/+O0FYmm4elERpjANOS+Ilh7l1dxkWUtVdWtzbP1sg9DDCNONMEv
	exaucw==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh64ua-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:55:08 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67bdee091feso3377572d50.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 22:55:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796626507; cv=none;
        d=google.com; s=arc-20260327;
        b=qs+fniP3W1jf6H/ktdztqzg2fYatJNkq3nOJnRBbrnWjkfIgS9T9FmnczAcsSl73GP
         9vAIbkpY+G357dVYfLjREVqAf9KEBzQt4L+qbngODvhwue6Ykc0UmsB7uaoAqhNnwvv3
         BCQMmUYvO0foDM1W/dJOlkYqEeB2Of5dI2Oh8e2lazLHtQ2LSrNmh6Vd2FGF8X4pCfoQ
         k8tLVusjZQYdmeKf2xH+1RpLGGIMUnENTsua1eGlwTTdlfvPHPUjMJADXoE7E8xjFa2d
         QMTKDnVQcVzgRS/E2Fw5L0TfoM3Kfwd7K12ZwLBQTJGr8reQX5ckS/XPhDF5/kVsB9R3
         Shmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AjdJS3XHb5tatFyuXKSBls4B2iTP31LjxXzqEx4KYWE=;
        fh=IXa9yNI60PcZEEHQZhsUNZEtOR9dgqxE5q0zT2ni6Tk=;
        b=jNdc7Ho/tzzlo+v/xZp/7UBdT+IBW7tqTNTU2iP9KwGj6KGXzPCVb5KciAMIgjRu8J
         nIonB6KcgLVfhHgtMQQoNlthrK0H0gb5gIShG4yn+Km09LdIu26uhJITxPaLkv7niMES
         7WqhuMtfyYqf/6PfPgqUGZniB7nA/xhDYdts0/VYrU39rcTQqYomTfbum6ziZHNzfQYw
         ivhA9ckvgr5OUwylTh7iekP0I6dd51/AG7SkczXhqXc8/vZIvBjchOhv0bKWevMTUw+9
         UqbmUk6Ikpllinv5B80oLk9CCzMVrMjvlGtAd1NGlHyNmqw82JSYGz/3ltkOr6ksleyF
         cYOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796626507; x=1797231307; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AjdJS3XHb5tatFyuXKSBls4B2iTP31LjxXzqEx4KYWE=;
        b=iqvcXPhUQ4879izDICHuUwjyhWNpvyNC9ANHhfBAzbkOPoa3d5+RTC7Lltrje19cqI
         NELOpHD8/I5+3+ygNKejEagkHehRAWDo4DCE/X/lWi4ybT2Z1GZ91QK/qa68Jv/1sCwR
         h1kV//mgWl9uAGkB+w5MEycOddwO3A1tD/EZ+3JKpAYRMgVc474nkAfN8sRhs/JiNM8v
         5KlwKO4VPSXvTdI1hX+9Z3rH6EewrCB0f9vbcikazhCxhBaEtPInMRBGhXqQqEJ57rTY
         UhLQSOTS2iJt7CoyTvz9bS8goDCSQGFq0Q77QGAw+sf5sAh/3UqFd6B+bQADIf/stpgO
         eEvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626507; x=1797231307;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AjdJS3XHb5tatFyuXKSBls4B2iTP31LjxXzqEx4KYWE=;
        b=RrbJQhDXHjHEc5CdGWg6kxQdF2IF868JZO9QCfAGpO6kBlnXowv2mbrHzj2O4m4OYk
         BMMiHb5pHABUIEnSS2onBlMlRzORMCdqedQAC9w5Lj6fdl1VM5r1wqlcpBkQIqf3Bh4u
         dsasFUtx6RoXyAIf7QoHY+3kNOHzOD/ujVwIzZCIg+2wv8RXdSQpBom55zMnBB8S+FGl
         L28x11yB2Ulh5aQgbleWw8eSnw+rhBXpRUzAOLAiGgIFLKb3Xx8PeAsb205FxUMMPnMk
         LV3c+YUuAI3PmmUqc9QYxx0gyNTnh+eaZ5VAe+6xYSgDJP41E1CNTGdmplmu11NPknqM
         Q7OQ==
X-Forwarded-Encrypted: i=1; AL+hErE4OxwxKZHEsE6UTT5i9+wTH48jNvnDwAVE4WEIpalj+lEx90BLM+P3DyzOjgnxxRNP0SaOkN6hObBysKw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDwP7WpF88G/x/c7L8GgsHMsZJODmKbtjRhXTG1wKLMtiSewoK
	XVMnOI2l7jBytXpJrUyJaxhBtQZ08ea4p/5yh57gAvWuWGcucubb3s+2Bsve68bgueZUHNEIfH2
	OpGth1kXBWqr8OdFDazuRM5KV2Eop79iPV01bBSTIvs7I5F4SO7OTtG8dIxKVXI2M1yNoIvUCZD
	ThUvX5nrefsIxo8+QPXCN3vdZmXWwB8vSN1G9YtJxNIA==
X-Gm-Gg: AZFdTZfTRueR5QmPSyXIwLrMMGCbr0ZDUPtPUJNJbsmYeych0xTW43ZWN5p3jX2jDpO
	zy+Ho4FgcbNCfUJHlSOQJXIQNuSibEDEvFzELV/6iHppYeC+cDOBU6pX4ehlRug04quuun2F8z6
	1FzIQSrNcYpINcpRT63kgvilpS4ZrXwP4hK09uTe2o/O9YjfFvpLFWTGau+g==
X-Received: by 2002:a05:690e:1408:b0:67c:2674:6992 with SMTP id 956f58d0204a3-67f6a409f7emr3784772d50.2.1796626507098;
        Sun, 06 Dec 2026 22:55:07 -0800 (PST)
X-Received: by 2002:a05:690e:1408:b0:67c:2674:6992 with SMTP id
 956f58d0204a3-67f6a409f7emr3784768d50.2.1796626506699; Sun, 06 Dec 2026
 22:55:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
 <20261204-nvmem-byte-mask-for-split-macaddr-v5-1-13c12a99383f@oss.qualcomm.com>
 <179638952505.2348566.14750622000881517504.robh@kernel.org>
In-Reply-To: <179638952505.2348566.14750622000881517504.robh@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:54:55 +0800
X-Gm-Features: Aa3M54pGwN6kU77ipbFy7Zuj0Cwp1GlJmrjaN78L138sfGPciNpQrsHf5gvhr0Y
Message-ID: <CAPTcHHSx=E0NWnmcxDvG0uK-BfO0j+WnaYj6AMKBKLbXZ5-wuw@mail.gmail.com>
Subject: Re: [PATCH v5 1/5] dt-bindings: nvmem: layouts: add Qualcomm eFuse
 Ethernet MAC layout
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
        Srinivas Kandagatla <srini@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNyBTYWx0ZWRfXw18xwzI+tUi9
 xlXtD+aZdoooVlFzBfdfrTlRD9G0rNXl4lhs4TYP9tqChEsIQZ4fMipHSQjxRPl0mr+2+xVOu7g
 ZLPdSs/dV+y+Zaz2eHTHQKfxfG6otJOpQp1C6u8shwh9uzcHozIDbsKvwYtZulsKGawDpBv07Og
 Vq0A7FctZqLuJQo18NxFahBaDXcb+1sQp8HO8kKeB6M2iv4cLVGl3tWYGArf2vbnBKLw4WlWM7z
 oI1B/Y2fZYjvOn7yHcgAnroo7lfpwals2q6slwwJlhF/ky39WHpaPV18T5eY7RaDpcSUE+b9D3t
 kSlHEXI5l7FXVyvyrfZEKiasJwfGX+nxNgM4OAZAe8JIL3trBgbRskL+qZDQ3NkoZ8anwApTA9k
 uvo3zhLkO6twadvJV55ON12VuMeGPBcRtttyIRBeJ2P6E05qBEgwxVKr6x+zStWY7Ceg0A3iNkR
 oyraevWAqm5egFzJOvQ==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b16584c cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=gEfo2CItAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=WDKAYucIsvLUd7uitsUA:9 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: neG1uLWoy8m-ZUFqS-RpFqZbtl8_uqR4
X-Proofpoint-GUID: neG1uLWoy8m-ZUFqS-RpFqZbtl8_uqR4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNyBTYWx0ZWRfX8Z+bdYNUOw9u
 l2mhVDMZ5htclr29qlgenvqyqnhTeeRvKSiczlrPG3uHDnhaaXsJNbyGIs0OSIxB01HjCHOQS3K
 Wj39dVfov22U7elUOCmnJM1qt+HjxDw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070017

On Fri, Dec 4, 2026 at 9:07=E2=80=AFPM Rob Herring (Arm) <robh@kernel.org> =
wrote:
>
>
> On Fri, 04 Dec 2026 14:22:25 +0800, Hongmei Xu wrote:
> > Add a device tree binding for the Qualcomm eFuse Ethernet MAC address
> > NVMEM layout driver. The layout handles cells whose bytes in the QFPROM
> > may not be contiguous.
> >
> > Each cell node specifies the physical eFuse offset and size via reg.
> > An optional byte-mask property selects which physical bytes contribute
> > to the 6-byte output MAC address; selected bytes are compacted in
> > ascending bit-index order. Without byte-mask the cell is read as a
> > plain contiguous 6-byte block.
> >
> > Also add qcom,nord-qfprom to the QFPROM compatible list; this SoC uses
> > the layout and its compatible is referenced in the binding example.
> >
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
> >  .../bindings/nvmem/layouts/qcom,efuse-eth-mac.yaml | 87 ++++++++++++++=
++++++++
> >  .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |  1 +
> >  2 files changed, 88 insertions(+)
> >
>
> My bot found errors running 'make dt_binding_check' on your patch:
>
> yamllint warnings/errors:
>
> dtschema/dtc warnings/errors:
> Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.exampl=
e.dts:27.38-29.19: Warning (unique_unit_address_if_enabled): /example-0/efu=
se@360d4320/nvmem-layout/eth0-mac@0: duplicate unit-address (also used in n=
ode /example-0/efuse@360d4320/nvmem-layout/eth1-mac@0)
> Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.exampl=
e.dtb: efuse@360d4320 (qcom,nord-qfprom): reg: [[0,906838816],[0,8]] is not=
 valid under any of the schemas listed in the 'oneOf' keyword
>         from schema $id: http://devicetree.org/schemas/nvmem/qcom,qfprom.=
yaml
> Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.exampl=
e.dtb: efuse@360d4320 (qcom,nord-qfprom): nvmem-layout: {"#address-cells":1=
,"#size-cells":1,"compatible":["qcom,efuse-eth-mac"],"eth0-mac@0":{"reg":[[=
0,6]]},"eth1-mac@0":{"byte-mask":95,"reg":[[0,7]]}} is not valid under any =
of the schemas listed in the 'oneOf' keyword
>         from schema $id: http://devicetree.org/schemas/nvmem/qcom,qfprom.=
yaml
> Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.exampl=
e.dtb: efuse@360d4320 (qcom,nord-qfprom): nvmem-layout: Unevaluated propert=
ies are not allowed ('#address-cells', '#size-cells', 'eth0-mac@0', 'eth1-m=
ac@0' were unexpected)
>         from schema $id: http://devicetree.org/schemas/nvmem/qcom,qfprom.=
yaml
> Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.exampl=
e.dtb: efuse@360d4320 (qcom,nord-qfprom): Unevaluated properties are not al=
lowed ('nvmem-layout' was unexpected)
>         from schema $id: http://devicetree.org/schemas/nvmem/qcom,qfprom.=
yaml
>
> doc reference errors (make refcheckdocs):
>
> See https://patchwork.kernel.org/project/devicetree/patch/20261204-nvmem-=
byte-mask-for-split-macaddr-v5-1-13c12a99383f@oss.qualcomm.com
>
> The base for the series is generally the latest rc1. A different dependen=
cy
> should be noted in *this* patch.
>
> If you already ran 'make dt_binding_check' and didn't see the above
> error(s), then make sure 'yamllint' is installed and dt-schema is up to
> date:
>
> pip3 install dtschema --upgrade
>
> Please check and re-submit after running the above command yourself. Note
> that DT_SCHEMA_FILES can be set to your schema file to speed up checking
> your schema. However, it must be unset to test all examples with your sch=
ema.
>
Sure, will fix those issues and resubmit.

Best Regards,
Hongmei Xu
