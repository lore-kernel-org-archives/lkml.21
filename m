Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665739;
	b=2ro0yivRaajiVXzh6qQpxNy9WtLlLAi0OyXxxM9rDTnfb4FSQrq4ze8124Abt6gUiuEz
	 8JmAF9ancd3Lw338P8HeKANUTZ9O7bQfvouWBwY4QOZRj9ZXlvsZyIWrJr2Qn3ZGMhFKK
	 3Tex23UlfdMa5yyQaWhxrvfxiut/avJhmxg1QOJd0qcM5Zlw2lJI0aveMaxCwoO5y4mYK
	 O8cLcdQSoXWqe5PG7/B1XQevohYM2Hwi+/xe3RVIFc1uudcVcwQJjkWGKaJ3yMhKB3TFe
	 ZdUI5FzDGOvCBBCpqQ7B5/S9xztaINCzfBjUlmVJyBFwmzUOK+a2XYIc2eQnXFSF2Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8vkKxS8/Z/m6RWwc6XRBmOi4flkG8sHiFxl02EG2+VM=;
	b=y/tylnVigD2W8OBk5Pt17nvB32us5RbW3C6hqkRRYGm/oe74++LFWIEfzQqcV+9PXsud
	 FZ+i58cOuuOvQex+1e+xZ5DTuWtbRddZ7QWIfZaGmGjZ3e8J8RjnLaK7Jv8l6fhQQ/YI+
	 UFA5JVUh+ZC6itj9UdBCcFq7zmfUr7GG2NiPhZ9q+vrrkqx5F0NP2HaajAbFRsLsURilq
	 KZqvACGGWG3J3ZNEKOvQghBU1kTLEfhtQ96U9q06PYvxodmwu8AKY3kmpON0oV0toFEIb
	 Xiqfogh3HiN2L0mHpEHIiTQ0kmcy+/SZ3ANYuugip0nbp3Q59r204QCRklfvXBDtgKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E3zHSQPw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="W3nEz/FH";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1F1606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E1F1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E3zHSQPw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W3nEz/FH
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVLFu3865022
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 17:48:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8vkKxS8/Z/m6RWwc6XRBmOi4flkG8sHiFxl02EG2+VM=; b=E3zHSQPw7R27L1VG
	x+++mTvNuONo012TCIMsH0OvTkh+MjSTQmFjn9qbYKcNRmDNkiSBMIHPv+qfZn6n
	dyl+krukd7yHCaXGguWyULCzVhrOqhqKH2J6nBZM3HX7p2YjU4ocfIgIAHUBeqbu
	0/gvAKaXgQj50Y9wpiwa2GpmiZ4O9kZO7qAaN3Gk0Jn3yMJJfD979EOwEZ8bpdV7
	W1gbbo89FltX0OOdnqE0JChBZoG2WZqO9ICcELiQVzm/z7/SZZTJSZyv308HkxIG
	hzBxM3NNW3TldX2bfdgB37vfRgv2wuJ8Aj57r4GwBynDwn/De5Vz9tZbInfgy0sv
	0unScg==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayhva6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:48:58 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8633b750a18so3588a34.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796665737; x=1797270537; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8vkKxS8/Z/m6RWwc6XRBmOi4flkG8sHiFxl02EG2+VM=;
        b=W3nEz/FH57Nw7JzRB1qZvzlxG8NMNCa6JpUzwa/ngx5d9pVVYi7KiASnGNbQW6KAul
         MZmnHJe4p9T7ZSpwDnPA5ctdNcIK6qKP74WBNmqLoyB7c+tDFN7vaPIl4C6YO8LPZW5U
         rOStz2gxsyGGhU9xjEltwBegVdAIM2oCsoZyGnFxzcpwpnpcgIX+8j1h4XidR/0EnfG8
         GlSIin2O8soiBxe6YMy9R7FT+rYuvgo6xjvSeIa7Q8elw2pbLE8F3A06L4yzXWjs6TWr
         J4am9NNKtgL/iGacw70dFGTCEROahKQDZO+LiTA93m4JHKjXbyb2Ac+9lj/GOA9jJFlP
         HZmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665737; x=1797270537;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8vkKxS8/Z/m6RWwc6XRBmOi4flkG8sHiFxl02EG2+VM=;
        b=WENcIH1kXsEbTvatWK4E3H6j1fknEKPq2hhVdkYNXiSo8KJfonUihaeEZ52ovMIbK+
         kquDQTnKW2KmBcvypGnvnM6/WzPO39y3YIwvyfpn8fpC3GT1yp1l1tFMEc6pJiMvj5e6
         Xh5q4b5MlXRojbHSeTEMMrvcVVR/tvjRcqh/IO1ozBTqpmDxUxtHA+aqLPQCKcBJnTuS
         GOEnHvciK80uHKBvDYJce3fwo3H/UoCUNUzWyCQkfAxIaYghv8Ox+WcWFkIvcYfKY4vR
         IiRnqmxktEETSgHn490JvO2sb0x8Cti468mfjphAXh0wKAeV3for3b3j2d9B0TkbNnZZ
         pSpg==
X-Forwarded-Encrypted: i=1; AL+hErFLE3g4eb4M0vnE/Jd+gaU8iY1TetfdQytxxFId0nfrcr5K8kxw7pL4YnhSE+7mZT7i+wBafH4SuOC0Xvs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OFCfQUNLYQ9nXpo7WRUNUDgRW9NXCgWdQ3QvmCR+GEDpQRIjE
	5o3LsqxGqKX8HqKPUfvJ69ctTLjDywOruWw9ZAvuqWi7miT/VeY/GVWMTAdWpHxESkCLoRZZpgy
	8ahBdNEOVwUPnDV5eLEuQtEksyxnWOiQs3hg+uxzsZ//u06ftE9MiPqgSyVQmt3UTeRU=
X-Gm-Gg: AZFdTZdYLXx9ImiYEI6W4L9E/aJdmwhY2Ml4Fq3qw4sOYVOV9y54mRkhjGGo3esT/Jm
	kkolEX1Zmj2Duh3KIroAC8Mm1aZKrbzfXnJG4OzPck86BWVOOmctZlHWm/w9va2pjzkfy2pq8yW
	mkDk5IlFAv5u2jqqh36DfuSPP7nz0SJxs9A8ZcXdLgX96LjCs+w9vp/pXqshOdOA0A1qiag8Qag
	TvflEbsYidDLe7dAChmBr7S5bKPGVa7QKIVEDmOROrdN9/cB1fYkcuhdpzeqYWOdJKwDwvgcWWa
	QY1z64SH61Hb4remt7AqP6eHwJ/3PWUjE3UglzZ++LXcaYWHxhg9Efd+WMEC4JC7sW04TnH1Ox8
	/0MebcpxaIMfMgqsBKbgOhXkvm52HTGToRRa17Dih3pjtFrSxH0ykZVTWFyMoXagL972R0rh0
X-Received: by 2002:a05:6820:a297:10b0:71b:e304:1cd5 with SMTP id 006d021491bc7-71bf22e9beamr5661975eaf.88.1796665737447;
        Mon, 07 Dec 2026 09:48:57 -0800 (PST)
X-Received: by 2002:a05:6820:a297:10b0:71b:e304:1cd5 with SMTP id 006d021491bc7-71bf22e9beamr5661926eaf.88.1796665736869;
        Mon, 07 Dec 2026 09:48:56 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0ccbd5sm10580814eaf.5.2026.12.07.09.48.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:48:56 -0800 (PST)
Date: Mon, 7 Dec 2026 09:48:52 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Marc Zyngier <maz@kernel.org>, Will Deacon
 <will@kernel.org>,
        James Morse <james.morse@arm.com>,
        Oliver Upton
 <oliver.upton@linux.dev>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey Gouly <joey.gouly@arm.com>,
        Alexandru
 Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall
 <christoffer.dall@arm.com>,
        Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
        Ganapatrao Kulkarni
 <gankulkarni@os.amperecomputing.com>,
        Gavin Shan <gshan@redhat.com>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Alper Gun
 <alpergun@google.com>,
        "Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
        Emi
 Kisanuki <fj0570is@fujitsu.com>,
        Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju
 <enju.kohei@fujitsu.com>,
        Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v6 03/11] KVM: arm64: Dispatch stage-2 destruction by VM
 flavor
Message-ID: <20261207094852.00004788@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-4-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-4-steven.price@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfXxQpw8FUuYBS4
 c7tHYB9g8QtKcEfV73NIJ53GDMFDVWrpChdtYSIcHG/EGAy2RIdFzsFokoJ1mktc3wcmPNNIQ8Z
 Gy6MirHisgLxfFwLzhZVGE54dP7dQZfA/HEP334qniq7raXyjSHpWcs9GvySAHCyGiOqZEXtTHg
 sWGNIxOCptSn1d8+MpIiTmmUQ0wWPCbeo4pjfTlimR3RDSgYWjdN0sK5cjVJaurPloc4FCaQc3r
 u1w2F8ebPBXTUetgyA+uiOxwoI17Q3Kb/eTV6IXoCL87uRXbBQ6G//+HfqOz6vqhyppbtZgBo3m
 TxwOnMfxrY5PLHV+6wbZkWWHM6iv4XInMVRG7M6QqT+jlHtta7jY7qLRcN+sdNVrITUqW4RCulq
 ARPhZ52ps32VBEltcRqTvR6aIewdgU0ULp8KJQKnvizuzluRoufXmu0gC6+t0TRMR88Z+qNkgjw
 46NVd36bEPNVn0GMImQ==
X-Proofpoint-GUID: Rh3QMpHD-owiFjDTTOAy_cfu4QQ7Tzc2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfXzFpjwZGeF50G
 2e2lY2gzuXvt9bxPaY14hE7s+X6g5d7/3QvNRQ3XByZ1yY6ONbSZNEMrrXXrI/7qqAWKNZJcQRF
 7Lv+dcMS6FsumqpJgDLTkj4a5Th8VjE=
X-Proofpoint-ORIG-GUID: Rh3QMpHD-owiFjDTTOAy_cfu4QQ7Tzc2
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16f18a cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=6sauSU7HKS4tPATi3bIA:9 a=CjuIK1q_8ugA:10
 a=EXS-LbY8YePsIyqnH6vw:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070060

On Fri,  4 Dec 2026 11:57:10 +0000
Steven Price <steven.price@arm.com> wrote:

> Select the stage-2 destruction functions through the VM's stage-2
> operations. This keeps the native and pKVM paths explicit and lets a
> Realm provide its own destruction callback when Realm stage-2
> operations are registered.
> 
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> Signed-off-by: Steven Price <steven.price@arm.com>
Seems like a reasonable refactor to me.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
