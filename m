Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331034;
	b=ZtJ3cmiADxCw262CfgFcoO0CpstE+has1l/c9rtQwrgvJX0Nc1xUcut6AUbhUlDg+n1u
	 aD5LzlrXgUb5DqSNVvH8QQ3qNSjkLOtepRdFyrGGbAQF8u0K12Ef4hn9QtvgoOScoSITI
	 L6e7Rbaakb1aAA0UaWdeewQWBG0eireL3FRpqlMPzZmC5sJMZAG2MrCgOnDTbkvBQYNgR
	 ZTBN9d8BOKsBj06wD6Lo020hHqiloZ0KvCzgnmCeZWtOFYlow3y2+DMDzR/5O4UAIpM/T
	 Y41vdOdsfHlN3E8n9kqR70ieJylQ4OaGYkCRtNFPDdRYemP5TkWTGqUjilAC8HOHTjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331034;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=quT+F+mXCXCrehoV+q6Que+4Ob5efFHzNWMtkokhnwk=;
	b=I4i96FD25dZL9hDlu9yS1DryxDTeJx5hmhDMzsET7/aUM2hRlmQmX1GVPgEm8o4wkUgO
	 pCoP3/zNGR10tbOt8IU0X5nTsveNsLhFpI2l4xzdLYwgtJuC5gcsu1sfTPn7oxXZ+wamT
	 KEb2PpR8Sms9KZOA+u0fLD9It6UbSuU4Per0fwC4EaWYCdEW+RQhTd8pIOr5xA1jPYr9L
	 fVMGIBdBdLbs3/vA0z7wtZIBSOcSKWJCm8DCT048+X+1Qy+gMsVRJic8Lj0VWe2iGe9XH
	 iQPJqfZ8huJT83AP5iuq3aWGJI0hnhK8UlPugH0/bLk7N6xkqUeLrSJ+s8KSyHL+vlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJeE5VJF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKmufYOn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13283606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13283606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJeE5VJF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKmufYOn
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9HXXZ726340
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:37:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	quT+F+mXCXCrehoV+q6Que+4Ob5efFHzNWMtkokhnwk=; b=WJeE5VJF2HhpegzD
	66dllz5zth8asQz0Sab/oiZ9TuiwZrXs4NtiIvlaDOmY9X4wY3blSbazpcka7o4d
	BdqhtM0/OK8l382Dc8bKgxLpcDHo99B69q6lLZKvOEaIUpaHef6zBEEiTUsDNvwu
	9wbYu0cZDxeI9GBlnyXif2VaJ+S2HCqCegqo71d+W7IIJG1hd1zWcRInnmiMp/qV
	htE9wcu4coRC74CYMPiG94ncJ9Rd8EejPVB6i4MPZirnTYCFlJ5mIobgOh6pMlpB
	WAi20903DUiqCErsuhPt4uU4mxEr+RhOX3Ad2RExLIfNUMciBFU0/Rf1/Sok4Hx/
	UaF9MQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuht83f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:37:12 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5383d650f2dso9228681cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331032; x=1797935832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=quT+F+mXCXCrehoV+q6Que+4Ob5efFHzNWMtkokhnwk=;
        b=WKmufYOndyWz4zhLe+IC4+22Z3Si+/itYU5IS6nKqQkA6/LtjT1Fx/M/KsQxYRePQV
         69VKRmBQ3WDGgmgjOM/Ys5CtcGvZNGTMZ2bvsHJRLyptLd6ZeYt1Sw1uYPkM8WqkaMCX
         RBAGxy34IlnnmdTXN30amIeeOWDL4NYaMqOQuyucsYhodaE8I61RSA5cMyEjPMluhVLN
         /ULp/pcQhbIr4hpoUR0CX+NUdwMVbQPcQTJ+xdrlouwAANOoShd0v1P3qhSs1pXitf9B
         9xIVvVOGWBpSiVovynSoE3skGBxwXfDSWMOc082GC74Z20eYbREytReByrrKLq7bLnSs
         LBNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331032; x=1797935832;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quT+F+mXCXCrehoV+q6Que+4Ob5efFHzNWMtkokhnwk=;
        b=E+Eo8BOtkjygJvd1oWnZ1T3neGMMvTKtr6aPphi7QG1mh4NT6NBWENtYv7m93K9utm
         W7aKFHd/6M2z3zta0V2w1burPiyfSYomH+3SSjnaPkAeOjgZc5PjCbLPC3NRlOMQrjI6
         Q8obyCjTlSkIl6wQD5vkgD0OiAN//3lM7PaoIIYtjxWtHszPtiS0XC+jNPwsQUI0iKE9
         fdJmcrhuzgULOAOyxaqWZcxaiwLF9L+vB1c6WxyRYrbXY4Q9hVsJkX2J5pr4DpqzBui+
         139encF1DBVWtCRjW+024dlmFqpYCpomd5WjMiEvaPP6QdHP8ifP7O+Ru8XV8vnDqrce
         sxsA==
X-Gm-Message-State: APuU4Z/qaJ/nNySCodD7XZAa5D83hunZa7WKTs6sRgT7wfMHxwGKY6OZ
	QYSMjWP7EG0BPwrBN9ZajE6/q5Rx/KUr+G2yXKtdWNOaxRD5532K8mi6dU+ak89YsasG12tD4G8
	AYgS6kyTfcrv7Bh3K96ZHzj8XAFW/YM1+pZIe5soCw28pQ68id38R/w4b+xlM3USfVMk+1rvLdr
	YfDQ==
X-Gm-Gg: AZFdTZdv8B0aTQHulvFaZsDcaHUZNskBpEdLIyaF0ifWWzrFTkVDIqwDpRJmoKIGKE4
	IgJHZ0Mqi49AZecGGclrkuLE/LpaFFEq6fe2BtinkFa3cV8eZN3rOiFbmGCiCBHV491gqeXNwWl
	oFW7C23/eQOVsBP/QXnvK3V+5OWR1kqBJ1TXjxELSd5vHAvSIghSysIwYlgU0AB0Y882yZP90rY
	nLKdMEhRdWUJ0P20hzpw3DjNSsw/O18wzBd5r3NVFbp5/KUUyu0g9Dzxc+ZX+hfpp4+MrqKGvIW
	w5X6yGQJvuCpmK2OrBojLestCvWGETUqJrlpPM+b9TafLy25SZ/t16Za0I0TlPQ7vgetBVo6I05
	P8fklIHvg5Gfkp+4zfvzIvNFpNQYtPO96LkKva+9XRZe/I2iRAQpdEw2i2YHpYvrsDodnFyW202
	mbEQGfHYV9xIlFMXjVxrTYn0Wr
X-Received: by 2002:a05:622a:1386:b0:55f:62f7:6260 with SMTP id d75a77b69052e-55f62f76539mr117165101cf.66.1797331032105;
        Tue, 15 Dec 2026 02:37:12 -0800 (PST)
X-Received: by 2002:a05:622a:1386:b0:55f:62f7:6260 with SMTP id d75a77b69052e-55f62f76539mr117164881cf.66.1797331031669;
        Tue, 15 Dec 2026 02:37:11 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd80c025c0sm68346275e9.3.2026.12.15.02.37.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 02:37:10 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: linux-kernel@vger.kernel.org
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>,
        devicetree@vger.kernel.org, linux-mips@vger.kernel.org,
        Paul Burton <paulburton@kernel.org>,
        =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 1/2] MIPS: malta: Fix LCD register offset
Date: Tue, 15 Dec 2026 11:35:42 +0100
Message-ID: <20261215103543.26650-2-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215103543.26650-1-philmd@oss.qualcomm.com>
References: <20261215103543.26650-1-philmd@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfXwwxFVmMIPdOx
 V9J0NTRwxr/fVi9AJREk6cDP0q0G+sMx3pzLFriVIWqhNLhNm9dUXlHM8mpyKyFBpXr6xgbtU2+
 k+2DLcRWhVGrgEU1U6mpEtjOozSLKQjwAiPhK4bzJfwSlosBwo7SslCxiHCxr4OX3WTJg3nGWbf
 hrTr3Nidmc4nMHA+wLS0J02hPIelL1CSDQPsCwRRpVMGDYcoOCCvXs6MUQfGddgL0ZcbNMg3ly8
 kMZhjFi60N4D+aHzxkgLp+BYJlXWppZCJk7ElYHuQrDksLZJ0hs21vY0c7bBtv3E5u0My7UO9hA
 CzvFV4zsf+2e4IHpCcMG0d+psrdQdhHcQR9uF87p+1eO6Mw5QwZrn/UsskpbsSvQdfuvR9sEyH2
 kmrg4OH3zqJ/E3TNRI+5WLEzuQykKNjD/1d+ecHJ31tD0+xVbG/IjkWPPK1D1BoxPn6LdCByFfx
 ErF+O6ajR1eYr5NUV7g==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b211858 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=XsslUqYzxfv69ktq5JYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 6fbOOZ32Xt9XPj1fA-psz0UQUR_EuJJv
X-Proofpoint-GUID: 6fbOOZ32Xt9XPj1fA-psz0UQUR_EuJJv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX3+CgCVsp57pX
 x2VtMWB4QAkyKzTK89dC0MQcNWZv2e/wQj9ocP/bR/K41iy79vAx0x3jaNKKll4/GA2p3IlGMel
 vMrv+jLVm/MmUmjW6F4zZReLPLmUugo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150042

img-ascii-lcd writes character i at offset + i * 8.
The DTS offset 0x410 is the ASCIIWORD register, which
displays the written word in hex. The first character
went there and characters 1-7 to ASCIIPOS0-6, shifted
one position left. ASCIIPOS7 was never written.

Use 0x418 (ASCIIPOS0), as the display code removed by
commit 0b0037490f37 did. See section 4.1.5 "Displays"
of the Malta User's Manual (MD00048, revision 01.05).

Fixes: 0b0037490f37 ("MIPS: malta: Use img-ascii-lcd driver for LCD display")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 arch/mips/boot/dts/mti/malta.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/boot/dts/mti/malta.dts b/arch/mips/boot/dts/mti/malta.dts
index f03279b1cde7..23aa531da465 100644
--- a/arch/mips/boot/dts/mti/malta.dts
+++ b/arch/mips/boot/dts/mti/malta.dts
@@ -89,7 +89,7 @@ fpga_regs: system-controller@1f000000 {
 
 		lcd@410 {
 			compatible = "mti,malta-lcd";
-			offset = <0x410>;
+			offset = <0x418>;
 		};
 
 		reboot {
-- 
2.55.0

