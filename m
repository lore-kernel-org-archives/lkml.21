Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278886;
	b=25GyFiUuyIxFcKwMhJgT5LHV5Vrp1/iEidRgI5vt7CQRbUTAPBy3nZeul1FRcFFOUVRM
	 nli2oBxf3A4YoduExYwzBOI73LFPAif1qJAoCQzvdHJCus78w7gp9lZhEJTe8vv5PIlzQ
	 dzBHZXMFbdvAT1s/relvH3JM6iPu3cSgoVBH2yfHxaUyXLfG6YIeFDWl2XBqDIS+AzetK
	 HTkzTjP9E4v/+0XnT5CurUUHISvALt6OxMs7/Nc35jZvNKaubhzj1Vk8agI1FqvQPRlzr
	 HReBNp1jsjh5EKBC6hbKtr5OQsN9PVTcWYl+DCk0Oxj4LRv7Q7XNUeW/QFtT/qn5IqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278886;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HiUje4aGbz15P0OJacOh4owbzYODiaBWM69HN+jDO+E=;
	b=OXXocJAofsRYBj9B5ckmsKVLpUyTI0J9AZiRPC7yg3JrAnSOdXlck8Xw4CbJ3UivlQ49
	 kxXlNKI+846w6iyqAqYHyTVMQc7oTpuj1WlP8ocI8ausEa6nTQzA5lNKvPTpuw/Hetuii
	 zk4FNak+ByCAh2zcZhc5EEAGY1pw+PBauS6z1by0MZS6KgxJ0e2Pcv46DEUSKONBFAYj8
	 UAG9TaUkiwrL/z+XCLMIW4B//PrccXKYxMaXJvfljJQZy6RMFzt4CxE6d+K7eaVfIAZiv
	 6DP7/Cg/XD4i8FbVrkJK/ZfNTQUme+btP9eQrz64fOq0ks1y2tcgL0RH5nPcsPiX+fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ce8i/sCt";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="bWYT/e6q";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC990606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC990606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ce8i/sCt;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bWYT/e6q
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3617O73956530
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 06:21:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=HiUje4aGbz15P0OJacOh4owbzYODiaBWM69
	HN+jDO+E=; b=ce8i/sCtEnbX3u8bCuXtDf4d8nU+t01IKSxHx0BH8qYmzwxPWVk
	VtNHAIxtLgnBU11aDCZ8X8yBNFlUfnHQne+ixAtoU3/SjBA3lKg2498Hr0cjinPK
	BZMJnn3xAAGPhjrWy3HjJrI1vtIs4JjggyHPwiT0RvDyrbbQKtktr83xLxnHT5+L
	nS6fZOMzI28Cna1Q1E+olH/B+NkQ+PQbEXAwMQo+zgPmKvJCdWYsWrCoZjpWGrbq
	78J2AvxkhNF+WJ3lnXObHnVRwOI1reL6FUsEXzoCnwMPYDi8LiI6ZIUh/WDg5ve1
	aYNEAkcOl8Zl8gxqL7CEvTG/NQfa1U5iPbg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqg2fe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:21:24 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5bbedcdafso8876251c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 22:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796278884; x=1796883684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HiUje4aGbz15P0OJacOh4owbzYODiaBWM69HN+jDO+E=;
        b=bWYT/e6qnQnsJWvPZ9w8Q+jd1YIhTwRIyq8Zb5qkqHr6lchrvN5lSKLV1a66oI3QSu
         369QZjA9T7JXocVGVRSX5IaX/wR/KxGaXSmvAqSEZbdFILc9Fxmzehz6btiYaYbXAPHj
         Nvfqt3swuSfXROstjg9anWjbrKiowaq4uAoktrvuiH3p5/gY2PWZRlVQee2I48zw5qTB
         ylS9HPL+rIc5XByf3+VC/ZJc3QtmyCaEWlWwK+mohJQVysXJVVD9osAlrWsaXNZiW/UD
         8PqnqQy2u3F87/SRtcCHtTg21JfW48SC0VeOBjuK9ZxGe3eMDPuPAZmLIDMbEjWxZgV5
         2IPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796278884; x=1796883684;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HiUje4aGbz15P0OJacOh4owbzYODiaBWM69HN+jDO+E=;
        b=JLVUdGBdW6eFYMk3SR2VloGcjTvy6ei53pyUMhxdjEnZmS4+DvyV5Ca97Rf94myACt
         og7odSGC2zMQxS2EHkUMKCuXzPrR9Eq8nKZgEi9BoQbMS3Xzmi7E8hQP75GuswHNC4M9
         pfQJM4jSzV30BahE8NNS60yd54u9pzwET91H0delIrbk6zBJ5PovPXdpp5b09oeQp+U9
         yl+iMAtMRC819JIAgE0fuJoFoCLcgy9UkaxAb3nWtUv7VlzMjOadazLrMhC9IudN54NW
         JBNaoX6zDVo1I3iYADJyJNyFH3OQQXvdZOQUGbJG10EKmQiGKUL9+sBv9BdCvZLz3PWN
         rJ/Q==
X-Gm-Message-State: APuU4Z9JYyYPmoXdGcsRjYhtOo7N9Gh+Ams6sO6hiOUs4ud02wJahBBc
	PkVE5KtC2a7+gX4auFFE6I8vuAfZaCRcoh7cLHltxHxwpO4/rLLRDqB3FJfMSrXhT6UUBfNggXw
	NzIIOBS3crLtVIqdTOvEOQ+Q0qA4baGdwBcL/B9jhYU2lclTWjiYXYC2ENykGIa1+ChbuPpW9Nx
	g=
X-Gm-Gg: AZFdTZdBaF1ovYa9bxM6xgcSUmWz826lY7Y/ec7xyotN+VapmAt+0mc/fSkR3AQvJAM
	HexzTl0EcBqyW/uC8e/1EVL60t55EJJd0PT7dDluKy1bATw3ZDYdNKe+EEL2R8IXdOPkY+TjSqe
	Ruji4hkE3Rf5sT76O/K29NLXEmU9jMF2V+2Xcvapdxed3tI0Z+hJ5UJCfZZBgkU0N6kCuujHzdE
	MXoSWjCi0IUbB1qFGLwgVYE35Cf7iGXTnRoGEYgEilZ+v/wOmmEBeD1wCBf8rVHcYw2mG0QpqOT
	sWXMh4d1Dsuht7AMFwVbn08bm+YmyHlvEI+XbwGtD6ybrvKYfE7l4Rv3kEXqSiASLhu3dCOx2MH
	yyMvrfmDZXhK8tWW/RkjwqmnmkBhhEYDR4p4awvud1FfND8EDsCLmJY3HSiM2HVFa3ZhQPrmVp8
	OBbmWUZA==
X-Received: by 2002:a05:7022:7f12:b0:1b5:b713:5e09 with SMTP id a92af1059eb24-1b5b7135fccmr10245694c88.26.1796278884319;
        Wed, 02 Dec 2026 22:21:24 -0800 (PST)
X-Received: by 2002:a05:7022:7f12:b0:1b5:b713:5e09 with SMTP id a92af1059eb24-1b5b7135fccmr10245676c88.26.1796278883829;
        Wed, 02 Dec 2026 22:21:23 -0800 (PST)
Received: from hu-kkavita-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38747a7067asm1274780eec.12.2026.12.02.22.21.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:21:23 -0800 (PST)
From: Kavita Kavita <kavita.kavita@oss.qualcomm.com>
To: akpm@linux-foundation.org
Cc: linux-kernel@vger.kernel.org, kavita.kavita@oss.qualcomm.com,
        veerendranath.jakkam@oss.qualcomm.com
Subject: [PATCH] .mailmap: add entry for Kavita Kavita
Date: Thu,  3 Dec 2026 11:47:21 +0530
Message-Id: <20261203061721.2486193-1-kavita.kavita@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNSBTYWx0ZWRfX7hd33ycEXY58
 86Mg0JRgaW7bjTPa3ermC9C5J69sh9/wBAWk+gu/3xkPeZCKKxG98IcjxvdV0MYwqswsDDldNvD
 tCSWla6hv8nG156aQoTi2PXxrBFl9jVV5vNFHYDIplfCrREsIaVlHsDUiJDhPimsN0yM7pT7zjZ
 QwD+/A9PPC87Gs3pGluyGfurVt7F3QQI15hM17M4sHV/lajYMH/pvPgHIXSM1owCAAJFLmzsHyR
 leRFwSIaCS00kCdhBrnIAtNsUXbs78FIkHaMFSBQJcBUFmf3RZH/RFZ615DdciSsuGtqri+PxMf
 at4XmuyoM+uSnuXemA17kZemO+7mgMRKZIwYZn8c8x7whgLpamyuucIvpyGlctihY/REPz1uECk
 BC1m+x/YBV/TbtyFDxxnykgu2HV/xM+KACBoiUGSCQI5Wq6Az3sk7zBk/sxuv3CC39TnjQNKBrg
 ExxuTc/JOTR91cJd5sg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNSBTYWx0ZWRfXySuEGA9wpXXJ
 afGuVJE4yjH8bP0Q8JE2CAho05uDe4bZOO9HWqSfT1w3fp9MyEKmNLvVct/KiMktpkdTobMf9GV
 84wr+mL1V73YoyS+YNP7lbz2cyXdLtQ=
X-Proofpoint-GUID: fafSpQiNOaX8pJ1uF-Dvk6Fy-VNLqFI6
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b110a64 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=COk6AnOGAAAA:8 a=LpQP-O61AAAA:8 a=82irRftXAAAA:8
 a=DfNHnWVPAAAA:8 a=cm27Pg_UAAAA:8 a=tz1kC0FkxuHVo7_7glgA:9
 a=vr4QvYf-bLy2KjpDp97w:22 a=TjNXssC_j7lpFel5tvFf:22 a=pioyyrs4ZptJ924tMmac:22
 a=h8PzVwtbvIW0j_qOr95F:22 a=rjTVMONInIDnV1a_A2c_:22
X-Proofpoint-ORIG-GUID: fafSpQiNOaX8pJ1uF-Dvk6Fy-VNLqFI6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030025

Map past iterations of my e-mail address to the current one.

Signed-off-by: Kavita Kavita <kavita.kavita@oss.qualcomm.com>
---
 .mailmap | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.mailmap b/.mailmap
index 21af99838271..55cf2c28cd67 100644
--- a/.mailmap
+++ b/.mailmap
@@ -519,6 +519,7 @@ Kalle Valo <kvalo@kernel.org> <quic_kvalo@quicinc.com>
 Kalyan Thota <quic_kalyant@quicinc.com> <kalyan_t@codeaurora.org>
 Karthikeyan Periyasamy <quic_periyasa@quicinc.com> <periyasa@codeaurora.org>
 Kathiravan T <quic_kathirav@quicinc.com> <kathirav@codeaurora.org>
+Kavita Kavita <kavita.kavita@oss.qualcomm.com> <quic_kkavita@quicinc.com>
 Kay Sievers <kay.sievers@vrfy.org>
 Kees Cook <kees@kernel.org> <kees.cook@canonical.com>
 Kees Cook <kees@kernel.org> <keescook@chromium.org>

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.34.1

