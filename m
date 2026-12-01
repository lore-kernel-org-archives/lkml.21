Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108533;
	b=G8kQHIvEW9UYAMhpGY+o9LLJXBk0fB+vFo77VTSLMmENb69Jf4gWgXfffyCkT40+UTsl
	 CCOgg/xPULRbCKas8mrvbOt59KrlYt0f4YW6GVua0yB6vd/Sw6l+9xEhhbOFRTu3wfdYl
	 U0RGIBxf65ZrwoQ5dgrTFFv3pBMxZEITL/76ptpRTb7WjlDZDFmFLsye0/titnhgDWcxG
	 Iq6Ui9C7KsD1kmGolod8hEDhLcgQ8Ht6ZIanKBCi9wEQmCclYoRJo4H3QjNl8jkejkGtp
	 usxFM67D1Hz3j4OKq3RqnndPfYfON2Uni1pUZYzCRJT9EY6xfqrZdQTfkvIhI3Zejag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eXV5hQzho7vSTHrwnFPeKM/ZEfgjhn/he+uH1IoZ6vI=;
	b=yKk9zbVSy73tgEm5HlAn2GaBTXUuZfQxOmw+3ix7Mi3NmohOuqaQWAkoy1vWuQwXHbVV
	 2oKvnYYqCUgHQEzXadWHEkAfQOhv9NHqeS5DSNC0qTJ0T9yeHdyJ8khmmtIeS66f8IKRw
	 xhtDsQj3/YYDnIKpo4u+90XbzISij0NyEixgdh//PBVzVuTJFGf/oy+ji4MlzGcGYTa6C
	 iyEQnz8MoeQ8W1/rzTXJ/4bOMEr3CzHz21GGvgDAV2uwp2K0kT3z3P/HEkV9OoxH04Wt8
	 /IQtxaeVCju/fXgu/ausVjeIO8r7zBcyNw3PJSqOCAQvwbCJgDJ1U4yWceczis3kDxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RIWksqwx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPFkR8f4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E787606A333
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E787606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RIWksqwx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPFkR8f4
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12KtuL2580260
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 07:02:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=eXV5hQzho7v
	STHrwnFPeKM/ZEfgjhn/he+uH1IoZ6vI=; b=RIWksqwx9U5NrdBzb27MD6BK3Ui
	FBe2wY+PS6a2pPNOVlMlOXKH1enk8C4eKs/fDg/bMDTN17bWuAtypvf54s2i338W
	c62JvIHG0nCHNDeQV22aJ4/RydlsLtqky6u/fg7cN7aP9kd+gC3W6wWt0sXmbccy
	3BAsOYDdLEKe/7h6XoZSJ6THjrY41A+jmtRLNe1PZ909z2gP3mqktaIokXVq+GsM
	YECpyJOt9wmZUXNUtSDin6kz5eatNkrB0j15DAhWjACTC0ARP41CBGmPF2YI5PcQ
	Wyxl9c+9aDv9K79rgOtnIEaRagw3m75KsWMSbCyzkAngFOr7o7SCZQKi12w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3k37c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:02:12 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f02c63901aso103987985ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108531; x=1796713331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eXV5hQzho7vSTHrwnFPeKM/ZEfgjhn/he+uH1IoZ6vI=;
        b=QPFkR8f4KtaGrBjD+OcqJQ9qHH9xLcfeKK8p6SDIfEYOD4GFgtAIRfEZRJG1idS82Z
         MYAGKqoN6khlYc8/BguCZjxjjZAdIo+ADuhs+Rw8f+9f3drcHTp08oRbG0JC+HE+Nq5R
         Vz5MbpGHo+PwG4UtAOrJUU/9xxpQfNlhj/0rHF8LF/sR3Lg6h2mv6e2SEScnYC6ZsAW3
         3ZZvCsFk0msI1DAABmucf9bnzHgNTAuQGa7tDajlclTlvZZ19swHbfxIjNnGOyMriWxD
         4cbUDsvIkuqU70/mBpPHSa4q29PTj+P0CKDU8g1Emrla1S+O+EohMUQ0th/qN7tO/p5c
         XdIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108531; x=1796713331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eXV5hQzho7vSTHrwnFPeKM/ZEfgjhn/he+uH1IoZ6vI=;
        b=sTRBj2vn0tSN3vSKtyNVQVSWDhFwAblCrD92ig1pQ1JIBGLPS+zNYGy014dBlBo9IQ
         sP8PN2P2FhyeSxdeXwMbk+C1S0AVyer7Sf/JXCEhCvcp4xz8SaLiYQtaixrWMOhXZ14T
         Ybkz2XEb+iazMrtmaBPtEg1NnFSNxt3m5T4Q9keYIGQ5sUPUO8gvxiVUmuIasMo4jKvE
         KEh6YpwU9AD2tdSBy6Fhhsqr+XrS9NgTVNtj9WFwKrYNGeujJfWkztT4lq4fBBncbxL2
         dQcUloxH9irqvdelbOHYHVrjEUZI7uTpx+Uw9ByrnBl8m4XUO+VN9Tz1sCUG8wlTNyVa
         1qtg==
X-Forwarded-Encrypted: i=1; AL+hErFgOFp7voDV7aR+JvXTK+74ooBAgFtYlTV/21R3lQtU1+6smnWhqbvExjeYvCsTMphV3Y5Mp1zl4zl7+qw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LMLLErV0UW+/EVt6dGVr/H20OEnvdckB0n2q75f1QgrxiLN/4
	80NyPw6CgYxnm7C3S5cR952HGhVPFZvb+BiM3SrcTb6lMd7Ax5gtLESu/ek8Gynx/j7sZnke4NZ
	l4xShS0wCaKTYTo3ZNNYWefUbWdBSa+2mxE5R2jby5T7BkWR5E+lNJhqNUfeAHaXV8eg=
X-Gm-Gg: AZFdTZcBDfsBLkshNjkB36jBEyl9H4SLWr6lB1WdVTTkgmMNnzSv8sk+0yNY0esT0t/
	epw81BpRaviNgNkSn5qx5+eBTSAkHVejwAXkVzI3GDAjllzDephi68NNm7FJ9EpqmmFt22IWouw
	ZSQx6g+hvB59dy3IawLHN1j2jDFXdNcH3W2i9r3skW0and38RC0pM22hVsKaV11Suw5PVkxGvfo
	AEQ8zVIGX2/TZQxijwwqOrZzhAcj4MjL+ntuAhll4Vcvpe84hc8G9u5ANFbk92m0k1emFtGQpKW
	9AqrZOvQHTUEijbXgWKoJylJo1EF4Z9pWxXPI/cymgz56GexZm4ZXDf1pEh4JYKf6Y+SEjG4vgN
	57hsqsWFxz9Bn50SqVP9RGJqnyPDZVz4XRhxUhRWzJ0rPuszp74y+sVdR0LUpctFcu2tCG99Pew
	r1li/9TzCRBgfxbtY/KhiUrPvL/Sr+0p7J
X-Received: by 2002:a17:902:ce82:b0:2ed:69b:9e76 with SMTP id d9443c01a7336-2f03f1a1aaemr384849945ad.28.1796108530733;
        Mon, 30 Nov 2026 23:02:10 -0800 (PST)
X-Received: by 2002:a17:902:ce82:b0:2ed:69b:9e76 with SMTP id d9443c01a7336-2f03f1a1aaemr384849595ad.28.1796108530260;
        Mon, 30 Nov 2026 23:02:10 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm141371245ad.69.2026.11.30.23.02.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:10 -0800 (PST)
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
Subject: [PATCH v2 2/8] remoteproc: Add cluster field to struct rproc
Date: Tue,  1 Dec 2026 15:01:31 +0800
Message-ID: <20261201070137.360878-3-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: -iQJo1eDJDn8kp7A64lga2iTFV9YNCBl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX1wELoDgoEMbq
 /36selh1tKwcITqAGy6FXN/yoSaBASYTcp2hboYBXrdl4HB6sSEiJUoQxgo5WdcMffBQXvgAn2e
 YXa+S7jKOkRQqic05/UxuGHPxHtI0EcMsSIVGWJliLuV390Hud5oTzsvBUt4MBXkh3Vu9v6jx9A
 qQc1VdvCAvXvW802+BMyCDkVO6aKzLOEV8c9En9BUUS4iTlxp2dcUiBRBqDQ8h4R6JoyIZeL0Su
 7nZj8MMP7Tj7kqOyCHM5UPWLSm/MBrVqwWxGpnM/QwjQ4LVqEQ/zMcYC4Wa5/C8YfVz6T334z+0
 7arotRnT+3e6U7PknuW9EHtFi3T07KksVuWIL3hRlmkxF5LUZx6+k3yGPb0DpfQfuaS3bJch5wb
 Uq4cTb/ji/BWOE/rKotw4QPYuxgQqayrRfqdfFgbcZqOQgyxK2FXB8k1tuuFntNaK/SLMvE5+B8
 kNq1jncisWV0UNElRQw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX9nZ5N396Ip79
 8+Xcwlt3SftpG7Ni2N0OnPRnT3GWX5JOcoCIwzhW2HuyqaEvYO2MneuOOmR6s5gtEE08pRLPPy8
 eSTlP0b7VDBZtE+iNadsCItwvaVBaC4=
X-Proofpoint-GUID: -iQJo1eDJDn8kp7A64lga2iTFV9YNCBl
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e70f4 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=wfuvY1oYJVSYwsIiQWQA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010027

Some Qualcomm SoCs group multiple remote processors into a cluster
(e.g. Nord's ADSP0/1/2, which share HPASS-domain PLLs, AG_NOC, RSCp
and other resources owned by ADSP0). Firmware on these clusters cannot
tolerate the peer-shutdown notifications that qcom_sysmon and
qcom_glink_ssr send between independently started/stopped remote
processors.

Add an opaque cluster identifier to struct rproc so that those
notification paths, which live in different subsystems (remoteproc
and rpmsg), can recognize siblings in the same cluster and suppress
notifications between them, without introducing a module dependency
between the two subsystems.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 include/linux/remoteproc.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/linux/remoteproc.h b/include/linux/remoteproc.h
index 165ba8fc1d88..5fbb9f69afa6 100644
--- a/include/linux/remoteproc.h
+++ b/include/linux/remoteproc.h
@@ -263,6 +263,8 @@ enum rproc_features {
  * @cdev: character device of the rproc
  * @cdev_put_on_release: flag to indicate if remoteproc should be shutdown on @char_dev release
  * @features: indicate remoteproc features
+ * @cluster: opaque identifier shared by remoteprocs whose SSR notifications
+ *	     should be coalesced (set by the owning rproc driver), or NULL
  */
 struct rproc {
 	struct list_head node;
@@ -309,6 +311,7 @@ struct rproc {
 	struct cdev cdev;
 	bool cdev_put_on_release;
 	DECLARE_BITMAP(features, RPROC_MAX_FEATURES);
+	void *cluster;
 };
 
 /**
-- 
2.43.0

