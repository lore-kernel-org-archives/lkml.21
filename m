Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533427;
	b=5DC2YpWfdloQUlrqEjyjCmGHjehJAg6/9zHIClgpCB/QEAkyampmqeijhToVQ+nw81Gz
	 uKPYQ1s6Y6wDTavjG6BoZmBoXrGwEWojwJ5oIkJyYvslLmNh3o/gUAyBZuqD7+2zmWKXp
	 oLWa7GFgI5FjdaJJPvwCA2f3b7J46ErmW28R/yyb7XSiWyK2P4ZQ1rMP8zlfP6HIwPnL0
	 FgyN9MCNUFf3auCnc1CwrPJPZ+N+9KqBJ5d9zQZCowthbwgZXyXPoypcDKx8E82ldeqXj
	 l5F2VQkSogXvslWEUgxlC8NEd4TFE/7Xf7NRTVLuZ85JzDo0EouQQ3O3BjaOTAi9e5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533427;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KTCB78vctVz8KoGTundCaPrWtQcq7pjRyZQbYb5e/Mc=;
	b=uksfZqy/2CmMW2qgeKYSwNJ+PIk5s8Wa8oXekIAGkvyF1bXwKvnWIiNqKR12kfpQlNgo
	 tW9rDGDBI4nPW9lk2Fmrh2f79hI2nl/4uyUCA4lWWbnG2QANgMLC6vIkNvd5UQJYI5wiF
	 QaMi7TrTgvH97SMuRsgv78/g+4SVZ7Mvp5nnDyKdkd7vGQoaYnHCAWemJUUh/QMD6njyl
	 dnl/kJNUOh2co4NegqllSCa0nv5WXnohHxVqj4v4H+9VTDgep7kYpEkRsFP2Nxan6d/Ny
	 8EbTJ1UuGHt4HeO1DN8LVH8HR72pArHSc8f/CuPGplOcZgti1R7CQCf+BnlWOhHCbmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F4RJVTNh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="iaE4CV/h";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BBE606C944
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10BBE606C944
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F4RJVTNh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iaE4CV/h
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8Uqs2713749
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:50:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KTCB78vctVz
	8KoGTundCaPrWtQcq7pjRyZQbYb5e/Mc=; b=F4RJVTNhJQhzfJQtMVvzPo+xKit
	Wkndaml9q5svCG1vfECQw5KV385hUtedBfKe+A9pWbD/aIeFIbK5XkIB0zBX81oQ
	D1GW0eUV4CXSxVB6BSLAl5OXacJILWVX4ORDv+GFGTIHKPKaBh6I47JKS7UqzQmK
	Ji+5yGnQphiH0jg5Na7SSPC4zOVV+lFKIR3JTOhcqB6lEuzmDtuwYHaYyhyAW3l/
	Cez8hDXavExvpXjOHYxwFzYkQ1lv5grTAgKNSlilVIdRAiWCK0KoD7+0ru7ZIwvr
	cLIsVMCOFImx07OcfiXHrUHAoPeMXwGyzeL/Gt6KUvEGzejt+z/M4GBI+GA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxu6pa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:50:25 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd652c0385bso772005a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:50:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533425; x=1798138225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KTCB78vctVz8KoGTundCaPrWtQcq7pjRyZQbYb5e/Mc=;
        b=iaE4CV/hQ4xishORh/8aLXxSpIpehSi+kS7V3d1GqJRZi1k8C3RHPmONtdWO2SzOvq
         CpOfYKlrBWdoQGXfaweuwYeBiFpiCmV/Y5wWbkEt8YS2JwdmtA/4Y9sk0tXQO6TciNAO
         sBehUcnHZ6vbT4Wkfwon6Xwvej7G2EejDhtFnRxqO0v1rSRzkiWLERKtFiJmkBnL/CpH
         2Er16nfdrjofNoCrbRhO/Csh5bEaysOA2SQAnLEPuRvsrOJPFUjdziAUyen5bL1I9L5M
         cHPVj5W4dJ+g6iOBYv7tDKAL3EO8sMEPs3/ZGTUjo6cHbFeoSNsjVHaMJKzY6wXrcs5r
         kpWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533425; x=1798138225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KTCB78vctVz8KoGTundCaPrWtQcq7pjRyZQbYb5e/Mc=;
        b=dbANOrVWBHJb5XtGZxqtu+5Q9uxlDjWIl935Qx+olzEmL+eS0bNmo9WtihymEf4rqI
         shGYFISN5ctbySPR+hX4RQKHP/IL30AziSWCDt1V2tnef9PIZ3rciA9LVfDD5Ed3FELk
         uXInYb26hbb+B1097pnHMoWX45oLuO+K5JQupsmpFJRkIAiYYXh1N/gq1x4kolpW92tm
         WqsRptEpsxlkTXB3gsbnq9vVADFnTowfRWhBUbK1y6A9MkPfrlh7YBIpOT63r0gONGZY
         EvILvOd7WMIXCtiPfLhzZaF1ve5SN9oepUg12TK4a41abtkRdPRg9eqKmoIQQYS3G1oj
         xBcg==
X-Forwarded-Encrypted: i=1; AL+hErHYaLoxLjt6tAGpMYJtYzfwRGYomPqyVWCTpQs3YExxU0WCwWJH+hNZTGj0fN8jyK8B03DJJjIjQhsOBLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3R6YU2ZgYwDnW/IuGcCpYqK4Wn7VUMKmmgYczI0HAMh0WN1HT
	Fu5/aAyQ7i1QfjX9hgLn0d2LQMvCZ6zzFpc5qOJoEAu2Ov4jTUIi5ZlToyoiyB1e+Twk0DA2C2o
	zq0g1Adr3nOfOOZklO7diFOSp44aDXH3XGs7T0qXIKn6V413LfoteKl54SqZbYcgEtc8=
X-Gm-Gg: AZFdTZc8KXjYS4I6Rdqk+h1LYJ9S/sWgmHgFSRD5K+mnG2mLtLS9sbLFQu/URx4QTRS
	3nA9hUTRZUSqETbdRp0x6a7NOukXH5gyVbHinejyhBt8H7vj80XxkLTcwBWG9jDgCoV+sZVB5DS
	KgkwuifhEwDRKp1aWbJyty7r1zZ7aqrbp72AK8Pm5mK4fiQ4Dd7lAafgJx3l+NCbOY40UiYTwPS
	04WbXUG9vCkF/nwpwbLLiP7qyuodHN+i7i6UJpSKGgOWgf9XteNB/IqJ/f7z6ZQmdj/QKXMDNbG
	ah13EVRJqvMuTR/Dky1jzEHEi6eZF2v9c67150KM1lST/szALBdnoleZzT52P6SRSZ6icxoGLVa
	FSGJh6YJX0UfO/9MFMNGRtFcU7AYQQJE+p7varhZYbkVxpRAL8mp+kh0/9blB2D1gzIjyyW9BJY
	oaiiAwEMouyUPR
X-Received: by 2002:a17:902:e5c2:b0:2f0:30ad:b9e4 with SMTP id d9443c01a7336-2f548fe8ec4mr26554545ad.53.1797533424984;
        Thu, 17 Dec 2026 10:50:24 -0800 (PST)
X-Received: by 2002:a17:902:e5c2:b0:2f0:30ad:b9e4 with SMTP id d9443c01a7336-2f548fe8ec4mr26554225ad.53.1797533424512;
        Thu, 17 Dec 2026 10:50:24 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.50.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:50:24 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 33/36] MAINTAINERS: Add an entry for the Qualcomm AV1E video encoder
Date: Fri, 18 Dec 2026 00:16:21 +0530
Message-ID: <20261217184700.2460913-34-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b242ef1 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=j8Cu_9a8AAAA:8 a=1fOjjRI6dswQx0cew7MA:9
 a=bFCP_H2QrGi7Okbo017w:22 a=A2jcf3dkIZPIRbEE90CI:22
X-Proofpoint-ORIG-GUID: EBCGskiF0tzEjKteEm9LbSeLXYp6dAbl
X-Proofpoint-GUID: EBCGskiF0tzEjKteEm9LbSeLXYp6dAbl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXw0ClLwE+3YlN
 isSuhD56jaPCHgN948ixfnxGBHK7H5qShZumB8kEvQsKFUYeELAtpbnqs772Ze/Q+uiSCt/9Yy0
 8lfkJYiLrnteoHLfHs/Puc5Vd+IaPza1Mj0qKjpc/LYDTP647DVhHzligqDrjg9JrF8SJjM33Jq
 lo6KBuCny74L3LvRmZOLPTJC+MxFLOdMjry9AHEI6wSoMpjmPzhSMz7vQJawtXlDXRB+pYihNSJ
 QzFdnI/nwS1Pl5geRxcLkvPgWfGpOaMJyP+vOWV/4bN9eQxUoL23Nlo7n9jnEyxNbJ6oJ+qtIYT
 CX8tWneIeoujEEypiGVvW5Q0cL5ESQgYcQx6mgF3yHDyvJ3L+fbQXGSQU4Us2u7UzVOB7vWdPKr
 Y+UmD5lNTNp8Sscyei5yH4eSEW0UzJ1JYydIX6pHV289m+pP2/f+SkKShQJtwopE09Z/bwlfLk3
 0gJjRAggN5lmkIXUI1Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXwcrw1YRvug7N
 9T05eCEG0OpG6O9Y+50LzgMN9KZBogXXITty8RKaryu6BivUs8VnIhi1NOp6P2MxZDxnNjvkRhz
 C6zEJZN213bZnHwlnbkPki0rYAhjXPs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170074

Add a MAINTAINERS entry for the Qualcomm Glymur AV1E video encoder
driver and its DT binding.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ba4249428e52..ff1891ba33b6 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -22878,6 +22878,15 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/net/qca,qca7000.yaml
 F:	drivers/net/ethernet/qualcomm/qca*
 
+QUALCOMM AV1E VIDEO ENCODER DRIVER
+M:	Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
+M:	Vikash Garodia <vikash.garodia@oss.qualcomm.com>
+L:	linux-media@vger.kernel.org
+L:	linux-arm-msm@vger.kernel.org
+S:	Supported
+F:	Documentation/devicetree/bindings/media/qcom,glymur-av1e.yaml
+F:	drivers/media/platform/qcom/av1e/
+
 QUALCOMM BAM-DMUX WWAN NETWORK DRIVER
 M:	Stephan Gerhold <stephan@gerhold.net>
 L:	netdev@vger.kernel.org
-- 
2.43.0

