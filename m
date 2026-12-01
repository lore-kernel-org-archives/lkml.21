Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108529;
	b=Vn721V9qoxooGalqelMJsrERx0kZT1RrQ0f8rThGCHoRiKbkjnWnUhYkE+tfsJAe0w0x
	 86U6FRILi+jDtUyS3dzhGBHCvTeJE0Tsc7XAUizQYQ1eV80meRGIYIO6+RbYA6F57RJHR
	 o1oL/D2Ngp2KgXQOBpdOvZQbemlW7mQFCJdURvqlPwMRD+xiIpCy9ZU4gSn5Ybo06t9UZ
	 S9XyGawceWcKuFc+5VojKPyWZC9HybQrxaXQOAm5nHtiswe/u3dQF/152LaOFEbi3E+zF
	 10nBeLAeJ4w5KAHH7J7GzYb9rrT1PWf7P6caKm72SFWadiZObEN94qDqcoAziW7NIog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108529;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E5Dq0m8vUJjsEAfqs3bdZQAq+HtSD1tqhYPT6kAEwZc=;
	b=NH4PCkKpLQEKBxunr8Zq8mj4H0/vefpLtY1h99QVS1NAlB628wu7xZvorqpVJmnxT6hk
	 49fb+GbCK5KEGUxDDMianLIOTMU1Q1XhRQDY87hTBO9glJpWDNbyfngYtMy9evptffjld
	 PMFff1onQP5EqZN8RgeQZGvOpSqR77jprkBFvCUb7Xz0zof7MF+qR67MW3L9wcf5CgfpW
	 BdP/M4PZcQF5pjMNO62fUTZQuB058YxDYGON8uEjmMQgY4p2urCv2H2iNa7AmMQqkOHIP
	 jX5JE7vEGFEHdn9f2kg7K7jrS8hfJByQ5/d9KS3l1VLxGUMU9iFr3y51kr3U34jq+dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiJDfrUj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="h7/1P48l";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A72606A335
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A72606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiJDfrUj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h7/1P48l
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L8VX024645
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 07:02:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=E5Dq0m8vUJj
	sEAfqs3bdZQAq+HtSD1tqhYPT6kAEwZc=; b=BiJDfrUjQOXsr6iuguZU0tr3fMq
	KaNI7qMpE7le4ogsdleN3P5M47oEJv5cMZ9zJyiIGyoFMWIxc9n5q7foDqS4T00/
	jbXKrygjW2LtJOVsN5FaqAsbbdHN8JYIIZ3E+GLT/4BwIoy7t9u6CVmyP87M4XOB
	PVBBfmG5RuV62JryOkDhVoxBsvuu6Kq0MOGaaFrF/9sWoLqVLYU7m6Lg1F3ZPpbv
	dk5zNx755S1SLSAccMRqYMJXMgz/zujpm4FeGUaVOpcVNSaBX2MW3VXnHExk1bkG
	p8czL/sURWzeFndJTS4rvWskiNEXsfcIWI/WbrERh488EjpUUy0UFX58b6A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgt6e7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:02:07 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f05c68629cso82307015ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108527; x=1796713327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5Dq0m8vUJjsEAfqs3bdZQAq+HtSD1tqhYPT6kAEwZc=;
        b=h7/1P48lqoVXsEhg/yvgyfriM4vUbSKYblT7M7EGNtgfxew3maWjuUw0f3syed90m3
         /VgFy7aWzA/sU6ogcjYOPuTyoygsj98bm/RmZJ1ngUH4aDsv4ryO51f8RgVq/32zfJlT
         gIAY1GdRfrd2kcxMMvZKyT0HoiWUgcFZ4g4MHVpIazNYjCC3TwcvGM/uzlrX2yWfOS+R
         pRp4MxALu3ltVTQwxubjml+10ByCl+WFGjytJoYxlua4DgcLeqP3r2tqwqF0MQDcIVDd
         wIYcTLUQX+dsYzGZLCDL9e/Dz3fqC9VYnefJiorls74WRstyBssL+M64X1U4rvaIVK2F
         32ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108527; x=1796713327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5Dq0m8vUJjsEAfqs3bdZQAq+HtSD1tqhYPT6kAEwZc=;
        b=QlEgaxVlAVAKU1neBaDetrZsRwr47DJoq/52Fb4JP23bwNe/AbSlf0uQrKeMyJj9gk
         GneD/zfur1yHhGbqokPwg1gOB9drAzD/FEqQUve4xLaYTm49alKC9rd+mb29NqK4bzO0
         UfN8+TmZ5UmXOIWxNWZptyi9miczM+x6rMl/Juc/rdqerqylNdNtefvYoYM6m2Jx7yUi
         v2obQqeedW/J2wbgqFDyAKm/VGYMOv8GOclHWdKLDgUlUYZJoKBAXz0RhLvAU/jvcip1
         AF5OtmVMoSGdSAGsRifJx0r0t6E0rH9+igceTE0VSw/XNRYAKTzKOuoR9I4VmBlGGXhU
         PlYA==
X-Forwarded-Encrypted: i=1; AL+hErFVp94PTwoLBfk7pk2TwL5M6l9HHoqeHPPOF29mfMgYW/ClNx/VMxNJGk/5oAviR/2zxnYYElg/QefXbpg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CENvCBS6rAu0EqYrMWA+DIsYfc55tcSUmzpuzUdlI/2B/4DAy
	b3kTy2tVXDaftHOLB5+7jWSCzz9Navxt/JwDmqC7I6p0EK2Q/208YChKpIgChDybURnOE+L6XUg
	q8UrXz31IVEqLT8Bm79rkMgzeeIZu5J9ZVzD1fKzylIAIhOOKZFRhFTJ5gn1bJMwawtI=
X-Gm-Gg: AZFdTZfPXZZSKnIoG1zakzOcuPwP6NxxGLxkSS2/Ocx/D04N4H5fKBUmaSw2erEGYZk
	IfTweHqS8obWwambBowgSyE9sTB/pNVh8F5C7cPeDxytJ7H5ra4XK7IBMQv3BhGUkpK67RtLOhb
	csyifNCqkN3lInUosJuwhwBBlAeoqcKFMsTCWaKvhRxZ5Dyo/GoJltkIrkRGeQlq2FJHio5leWc
	1E6SVlUQcze8IEjUK7jzg/exTWk7q2jHmBm5q+BW2GcCW+lKzR8EDCGnj3/rznBb9ibS64Bk6KB
	mt2PDePu9E18oMt36MXgK0l0iu0de1WPXG0rK9waYz0bSWCojuBvqAptf7g+2f/n0JhW+6dX+Qz
	Lzsd4/QtgG19QpNt4zOYT0uClV1oghM42hX03lwTlggZAmZ+theX5zr8CRjVMDPsj8cDsN97SvT
	XtBYknoErf4982XqsCpi5NqMMXQpM0jU2S
X-Received: by 2002:a17:902:eccf:b0:2f0:25ea:8fa8 with SMTP id d9443c01a7336-2f03f176abamr392535375ad.19.1796108526519;
        Mon, 30 Nov 2026 23:02:06 -0800 (PST)
X-Received: by 2002:a17:902:eccf:b0:2f0:25ea:8fa8 with SMTP id d9443c01a7336-2f03f176abamr392534945ad.19.1796108526040;
        Mon, 30 Nov 2026 23:02:06 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm141371245ad.69.2026.11.30.23.02.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:05 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 1/8] dt-bindings: remoteproc: qcom,nord-pas: Add ADSP1/2 compatibles
Date: Tue,  1 Dec 2026 15:01:30 +0800
Message-ID: <20261201070137.360878-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
References: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX6VCOItYgC+HK
 +zfyMCIF8hgrG+WSdI3pe890GjJ/RV//urB4RaU2Ibr6ShRg5wkvrFP7cnMNbcwHNiGRm718byr
 sE637QVSpFniYXZB/w3i64ndSd04pSY4/ixtD5L0eLiwqoGD6EhG3kHZFhWVzHSVkJCM6C4P5CV
 MH2tfxXkCr7YhkknOAcRciGQAUIkArBN+rJq6h8Q71HSoClfrH8oQqJRC7VZStALIAG18aNZZgT
 98PgkAFDbb6CLnMSvntB+85H1w3xRNBwBoaW/2GdPx64k9ewbPejxiNnoCCozdaY5pXDJoouM6D
 RABHYyrnrSUiT2VrmXerVa25ZT40R339q0v8q3gmF1I+2NcRx2kZLatfZpH66mSQqS+HHuTS7Eo
 hn55iMqaBMPfkaDRC2GJ98UrEwshGRxcl4Sba0CUB1S9AVF3QI4f9uzfIW4Js9KeemPr3Acl2lK
 KNvtctKImfUfgUdxYbQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX8Ssvb9hfqNzm
 +HWcPOEu2PUpraZF78o6K5OaVDL9vdUC1oUDyvW5rrK4Q0lBFsxMefZowKJOOsh2wowf2YwBTDR
 NrFsJVPAF+62rP+SWG8AIU6kEdI3jJE=
X-Proofpoint-GUID: aanOKhY6ZesGyg0ZwNxrfhC3wGhws7Hs
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e70ef cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=e4ycz99Eomn38hpfaZIA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: aanOKhY6ZesGyg0ZwNxrfhC3wGhws7Hs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010027

Nord's HPASS audio subsystem has three QDSP6 instances, ADSP0/1/2, each
with its own independent QDSP6SS block and its own Peripheral
Authentication Service image. Add the compatible strings for the two
that are not yet described.

The instances are not interchangeable: the shared HPASS resources
(CRM_COMMON clock/reset and the AG_NOC bridge) are owned by ADSP0, which
initializes them before ADSP1/ADSP2 can boot. That asymmetry is inherent
to each instance rather than to the board, so it is expressed by the
compatible alone and needs no additional property.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 .../devicetree/bindings/remoteproc/qcom,nord-pas.yaml         | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
index e90d2953ba69..ca473e68a3ab 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
@@ -17,6 +17,8 @@ properties:
   compatible:
     enum:
       - qcom,nord-adsp-pas
+      - qcom,nord-adsp1-pas
+      - qcom,nord-adsp2-pas
       - qcom,nord-cdsp0-pas
       - qcom,nord-cdsp1-pas
       - qcom,nord-cdsp2-pas
@@ -101,6 +103,8 @@ allOf:
         compatible:
           enum:
             - qcom,nord-adsp-pas
+            - qcom,nord-adsp1-pas
+            - qcom,nord-adsp2-pas
     then:
       properties:
         power-domains:
-- 
2.43.0

