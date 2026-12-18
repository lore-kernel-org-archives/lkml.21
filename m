Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582358;
	b=XO2ZeNfL++hXxtAPtjwnPc96RU97cuCKzaJpwamIE0hEDMipz08QqzPlA5HcXRNnQ2QF
	 ESi/uv67NaWum+/EDbtK/W8U16R7Jt5sKpwCMb2GcDcB2VZ1tj3og1xUZe+rbV/D0yHla
	 11RUhxG28r5dxVf3QXORajUusl1tqjCaWyTnwHX5wMbk9uYkYEOgGBpOOyZQld8L4FHmu
	 tQHZ0xqlASBM3gU+CRhRoO+opuDUZrAiRp25adyEtdsq9P3FnlGa/oSdokodB5ZZUWE7+
	 XLUzg7Pwrhc9ixalTNWE7AeyPf78655m4e7slt5bZgNvfx6jgqHT8TkFRkd918AvPGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582358;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
	b=wYZbqKwe4DoYMdqmMS77HEsZ1p8KSzGTUIpNPw6UGxUjLBv9rCyl0IS1bgERihn9GhQC
	 qMDsKBgnAzPP+kg/lUFQBXIJf//+qYObkxiT6/PqMfUg2uzHC6CGMohChS80QTmID1sPs
	 1PM2EVZ4J9mQdWvLS3BLTZ1d2sKyRtoG/2DvDi0g4kBADq406kU807ytWnGjjIljhNtiA
	 BxnFmlQz/2dW3cW5BAu35bLNMlHkjHH70+Asn5lIIOIOLz3xIqbAeY1DpNw//cIP5MscL
	 ShV1rUIgnv7DYkuWUBNb/qj4tSOQzo/e3RbrR7g/VZ+6OfSIvOfVbovETTE/MpI2gdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UNRmXiI5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GxTXwwL4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A510A606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A510A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UNRmXiI5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GxTXwwL4
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q9mq2015425
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:25:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=k6VnyTbD/yi
	L2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=; b=UNRmXiI5MJ8JIPudVzZMpkJInqL
	a9HeqjIK18MVpthynd6c/840NgQkWzKwjVoWqaCR7ZqnkYF9D1yG+NJAZ492lfyq
	xzmVNN6dp7TYIfMlHtjYfukNQeAPyqRib5nehtCYnHGxKd2KyvWKa7+RNBeF/SCQ
	i8lpJNhanjtaKMHGiHFjhyQ6dWUd/9g29mg1KutpDJ/yPbi1XR1QPSVVz/gwVkYy
	TS8+PYD3oV+KaJp6MefVnx/7jt5TPuF/hK7qq4R+SQDIhaL+uA08m8XXe2ZN/2mZ
	B2XS2AD306vGeBZnUiBZw9CrvvdZdZspunKTreYLFkeCF71Lr2L3VcSdZsA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aaqa0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:25:56 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a486ff73aso5231276eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:25:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582356; x=1798187156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=GxTXwwL47ffbN7jAobejzGCwl7AIovEZXCIVRvKiAx3n7VV/fL27B5ZDCUEtU4gLil
         ykC6miDgzKlYi809IDmwBepfoi93qsMPo4h8DVwJVWWyFqxR6QJnRUwpXeduyAzaaSaU
         cYBOaKYBgVFnfX3KQfy6IbdiBhr2CxGAVGTp/qxOCD9wb0J5CrhMvZlcQelEARG1MeLk
         4o1JK5s85JL9j8rDoASuGzokVreM1WBinD2a8Wi8ti9r84TL+6tC/q1PcaY5icMMxtpR
         31GvyDN8eTVPncOFtTUsq8R4EbuPtFygCjLAXqn5xLywBcclPv7CIigrdzBdSliaMoA5
         jkGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582356; x=1798187156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=yPjswxB6WTAZcIqAg+sDjWuQCZdNcEoUUM928G7AcmqaBJ9H76xDLmBKqCKEtYTWvL
         MLj7eT8DsM3dcLx6WfXyIdEyQWTCiHUzX8rt2sg3Nvfskgp1UoooXBAr8VZkGQFGdLwq
         JgU+adT7kmt2I7LKivkVsZBHe7mLFbufWznBjmkq7LGxGGx0tusfI+BlpTYiA5K9HpBw
         C/lCobu299dQ4+Q3bEYnc1af3DRsjNkKS8DiM6KeOO23LUlP9je7FNok0ltjpmc4xxGq
         +F1uLLWPa0oh98Jl9t36yWFLk2DgiToWwoMYuM1kiqINoVDkHV+F1qVWVjcEp86FP+vX
         ALJw==
X-Forwarded-Encrypted: i=1; AL+hErHbVlpKXuWslHyzn5MBQibTfL5jx8KCPU4F1y/MyghahovdjQzXp7ZJpURssQM+gpSDyA5zaC7gCxfifII=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2tsN7YwdzoPS4jMpDuZ58Njv4/IGMn+xBCOxvigyee0XRrzDc
	TUG3nk6ddtcAmPrSASSRrN0d3AEbFz2KJIF1g2DzIzJvCfGBQjsj3IxL0sqqrWy0lyteTx9XkVR
	4c2mDTzJX0VvkdN37B2qU/SBxc6AiP6ZLQGCNeFzE6ekVfKl128ICBhHzHhXogiem1Ic=
X-Gm-Gg: AZFdTZdAS6lAMJfuZsenCPEzupnP5glcWphMzlCPVEf33VHX8lRRLRb6vrNU5wUO6GB
	7o/cAs6x6pdnwU91/30c2x5qOiY8SEnmdWwxUSrb/QUrlbyZ0t3xD8cKBhG/51YF08PjMk2Hasq
	DRzL4OZvw5Gtv39VyDEIJBIyrk6ZggEQ/MAQYJTkUXFJ/Hwb2NS5ighcw5N2MZhZx6WDd+STFws
	bA86MKCDDvL7aXM46AKmsd0EW0W8AtjNNYvgEOGDuCpEfT1Z/lxV571TqK4UzB6WGR61keySA8k
	H4x/1l2+Nf+8H0tKyDIJUgLVHHeCbOCHB5W6p1lpVncBZgQZoxVdelm01jHEMLZDO6WjoGUKHTn
	W4ZG14KstIj0wiLxafATWAuayMkOeqBie6w17nKTg7NlIvBTuJiPVMEt9GIxwkxn5p5FfSpUNv2
	VmKxmBAzJF0gD+mHdjQ/jJCm4QzaZekmDRgjxovU5soGA=
X-Received: by 2002:a05:7300:a484:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38a725c8abamr6160177eec.16.1797582355672;
        Fri, 18 Dec 2026 00:25:55 -0800 (PST)
X-Received: by 2002:a05:7300:a484:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38a725c8abamr6160157eec.16.1797582355080;
        Fri, 18 Dec 2026 00:25:55 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm29267944eec.22.2026.12.18.00.25.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:25:54 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v8 1/2] dt-bindings: arm: qcom,coresight-ctcu: add Nord
Date: Fri, 18 Dec 2026 16:25:26 +0800
Message-ID: <20261218082531.536405-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218082531.536405-1-shengchao.guo@oss.qualcomm.com>
References: <20261218082531.536405-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24ee14 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=Pbp3yVwj6iIoPtAh08QA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX2KIWnp0wWE+e
 spk/iOC4ilPj+Xda0Hyz360rD68ECERMme4pc+T3Nqv08WAbNIMRb+oOB3zILq6Ac9Jetk0L2cj
 RGP0Y5EsLspfNe1g5dQvx5UmY5zOU9Q=
X-Proofpoint-GUID: SZhPfkAUNjTXMkW0cSpiX2RNKE0j1w_k
X-Proofpoint-ORIG-GUID: SZhPfkAUNjTXMkW0cSpiX2RNKE0j1w_k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX0uEeGdcM03iy
 fcfT2eUuuDSsXdCW6C3gUai+LqELOye+60JGHC6b/MGY5DJtNKXa/nJBI79BOVC74ZUBsiLMsds
 L4WoUM7dZjpv7+95UeUIXy06RS3J++ErtTTXWOPgYFIsPiWbuZvFU/M49jpiq303E+ZPkn6KlIW
 E2WrZTDM2ADA7ui+TlRHLpMVW6m0T/d/hJhrezRcOiFKeiPNMFtcmmNHUzxl2jlFq9JxVVB/cEF
 dA/QlvLZyTNSp/sGfPvjB/OEmpxTamQZgGk86tf5iDLwcxXagkdvFzwBPepmuwxjCb+ee7Mt4zC
 wsUCWNuFp4HaJcPHG3L4XikUhArGUwcRhlInY9XAfTQ5iaZGwUqowd/dL0Ezkl3yasvaDqfkOQJ
 EJO0EOoaT83bWRoEJRsr5OURvzelP9rPn9SLtY0UiPXL1myb2Kn8YK8Fcnhq+4lmCIvHH/N0yQf
 8a8H3JAEVH1GCaajlEQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033

From: Jie Gan <jie.gan@oss.qualcomm.com>

The CTCU device for nord shares the same configurations as SA8775p. Add
a fallback to enable the CTCU for nord to utilize the compatible of the
SA8775p.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
index 335a8e1a5a9e..1d5bf79f4984 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
@@ -31,6 +31,7 @@ properties:
           - enum:
               - qcom,glymur-ctcu
               - qcom,kaanapali-ctcu
+              - qcom,nord-ctcu
               - qcom,qcs8300-ctcu
               - qcom,shikra-ctcu
               - qcom,sm8750-ctcu
-- 
2.43.0

