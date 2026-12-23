Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034684;
	b=KXDz3oLTCKrjhVqRO2ggcTLG/SDsPtRw1v6Jx4iKGSDg36jVH1yw/uflolULpvXJj0cR
	 uR+m58VcRj8I0FBQd1rCw2cY+F3WtYEp171PW97zgrvsTqTsK6bLjjuVSwZjTxO1B7DOW
	 OLeR0OUP5+4mjaQ9aR9VhrIbSYPNccOFZOOMFg53Hs113EMs0AuP5WdZqZONCD4VP9sV5
	 5XWuxupQHa1m3D/to+jjRZyjtP/w0EwJ+f3RqD85Vf7mDQFylgQNcHA+0aKPFDfftfqut
	 0ezBzawGJStwwKg3H2nSUUZ4iKEbvf1j19U/EMuWEPwj4m+meBokHytDCxk29FjcQlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034684;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FHP07Iw2BtwtB1Lb2Gxa7wDJGvDlqrrAPoLxdFQujVk=;
	b=dl1fgyc8WOOY0+jtaRlKCjU3K3RNAhApp/pC+ghj6r6c35RY6Ni7j9SFIppRQ5jxTsh8
	 /VuedEwgZdmzp7geLLeBH0ezkfjpBnzVN+L+UIwzNt86q6UblXZh4oEtEBRVrOsaW3goM
	 RkgCTJxVem0MMnBy3jAmW4C7sahMZy6Vuk3+XoTT6sE6c8Y7fbXe+cBHAzTnbbtmJfsW/
	 ozFJOOT9i81oi7MQQIF+V/THbfc1L6XQPUCty1h9PbzgM8PnsLe6rgaWSTfdgb84Rk6cj
	 5JxyKfM2mdLkBn5L17PqxXjs21zLHKVjzPafN+l55IFlmTh/gO+UqcJuJVubi90sSJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hnS66L9W;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MPf9YMp+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A12D606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A12D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hnS66L9W;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MPf9YMp+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCbBSQ2273771
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:04:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=FHP07Iw2BtwtB1Lb2Gxa7wDJGvDlqrrAPoL
	xdFQujVk=; b=hnS66L9WAbsoPB74PNxoB0iUaRd0DBkeQu/fYlZgDEERwD1/GGu
	8AzGEqSeLidc/32Rj/JsHKJQFD2iI7LsEB80knDjkFW/KoUOx5SZS7rpKOWDItRN
	qxyBUbQ1gISCkvuR+Whd4JP3kkIMyGmjV40AkyWnetRCdcx8c/cKQGLh/+sbjwFx
	NeorZwExce+a0Xc0ncefsFphhFTXrVHiy2OX/0lNXuid+6h53TYqsSFkh6iZF7ql
	XtljQa+vZeqN+deoQtbD8mYM61v5EhLsrEFbktTKYH2tiSdDhsBuTEuJSh3d1YeI
	IIEIa+fKrfFRnW3vNT2J5bIbBewSwv+e6Dw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbax8y2k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:04:42 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f20dc236b7so20726145ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:04:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798034682; x=1798639482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FHP07Iw2BtwtB1Lb2Gxa7wDJGvDlqrrAPoLxdFQujVk=;
        b=MPf9YMp+SQM+tAA4OSFy1KUOnMJ11FrP1O19A5BaaiYHK05TPcEO7spDG9Flm4DW8e
         N8x1OFu2Ekxn8FaUNh9KDcrFS3eD23lRwEh0lPjSFCQKCkC/xownQIFcztGOX0r1fisp
         pLRbUTMBDCXlE2oZtoBS0TV4h8fHInZ4+13TFiy1Hw6zLOTpYWsp/a+wfM3Y4CAzKXz7
         vJZKCeSD8Tmk03+1fOusZMAHxlo6oh+1QSmU0kMo81t2UPYbJls7s5tqRn+0dFur2vSg
         W+BOGUInIafk2SrF6R7QPZ0r2QkQSPbDGcHUAZ1ClM3j3SYLdDFKcYvxqUm7regZtokE
         mDTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034682; x=1798639482;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FHP07Iw2BtwtB1Lb2Gxa7wDJGvDlqrrAPoLxdFQujVk=;
        b=KilvyMz/SL/d2AGb4GkURDUlZXOvL5VwJZ3GFd5iyJ1aw2FUoWtzE4CZ2pWhBoW1Tn
         ssdzU2aIimqa1xgTVi1N6iu++qyNQbcnPTTiUC7Z7hizut02DStR/AitWQm4KzoE+enS
         KBugHteqHlMbj9eXQPH9BZi6mTu5iJ+3MMRlWlewcvo+U+dKYpchm2KhR2PPn8mzdslY
         SPbLK8u2Hbot49Kf+s9zk2qEtnxa8NOhZxrJ/SB9QfdeYFczNTK3LnwOMitdiUxvuBL/
         Ior93daMQGrqxCmbQ5OQnpFeiTej1DtSySJaDWNoefk1UU7A8Hc3S0PT0qkqAz7raB0G
         K4VA==
X-Gm-Message-State: AB4q+uH/CLpns25TmSaW5fdyfL5UdZcR/EPFJ9gY9elg2XLgaFur4v+Q
	IWBlugAVu2Mq7cHGY9gnp4ZAp2S/wlV9hCUQ9ebfVOqjdK+M+GvEZwwAYFtcHpJ87PGOhQjfH4E
	UmqlItVXgvCcksaQ/w2U/esf9umTSRi3cQH7TuWWFbZs1SKrtDRpbEX5m5zCsYz5nAkB8t0bb0g
	g=
X-Gm-Gg: AZFdTZcCgARZ5TzuyKXac+Ie90+BevIWwulaWyU/A/PfUQbVV+hGwGmWLZm/8+d/HCM
	vXa2HLXE0fBxCU2wPRRQM5rTKoCPyk6307WzOg8CHsNLU4KguHw0wn4qFTD1cSe+j3AEQMaaoCZ
	xrkNbeyDVC9yz4KlGxmwloqGPnoKLdjg8oc1J7gPuBsV2uoNQ2XWZKrtpWQ2YhmMghe80hbXF4r
	RiqJAIojgsyfjajvjSzmuJ9UW6KgNYc0/0pe+VQ7MPjw2VtdsxK5J3OsoPy4FRDpX2LapvU7i0q
	Wwy8nUFDFaLtidLPvHfAJ+dL1EO+ZZ/oVIr6iF45pkjTAvNGqMf2wjch5UCS+ak3br9y6lOBQmY
	y6XsQ/s1XOvPwkHlZ8DYQoA8ocdUrYEWB7J5RiSs6Rzli65w3yqWEnVcZGMdmpOUmUXnKiiRnEt
	GGXv0M+zRYrph7/Q==
X-Received: by 2002:a17:903:1d1:b0:2f7:5c3d:f409 with SMTP id d9443c01a7336-2f772370cdcmr54707705ad.49.1798034681942;
        Wed, 23 Dec 2026 06:04:41 -0800 (PST)
X-Received: by 2002:a17:903:1d1:b0:2f7:5c3d:f409 with SMTP id d9443c01a7336-2f772370cdcmr54707305ad.49.1798034681442;
        Wed, 23 Dec 2026 06:04:41 -0800 (PST)
Received: from hu-rdwivedi-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f793fa385esm17280205ad.71.2026.12.23.06.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:04:40 -0800 (PST)
From: Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
To: linux-kernel@vger.kernel.org
Cc: akpm@linux-foundation.org, jeff.johnson@oss.qualcomm.com
Subject: [PATCH] mailmap: add entry for Ram Kumar Dwivedi
Date: Wed, 23 Dec 2026 19:33:58 +0530
Message-Id: <20261223140358.2717676-1-ram.dwivedi@oss.qualcomm.com>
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
X-Proofpoint-GUID: zfI-X9jKQ2BERZPDVv4vuh7YqI7OgTaT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1MyBTYWx0ZWRfXxn8nIsKxMUt/
 kuFAXkkVzgy1xSKpaAwE6r5Xb1wOiuLztffRFZUNje0pkCZKOgSpWe5VROH+uqY496O/m0JpzXV
 mJBU9ueqJOx44bZ9m7SWSjJm66dyz2Q=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2bd4fb cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=COk6AnOGAAAA:8
 a=EUspDBNiAAAA:8 a=LpQP-O61AAAA:8 a=JfrnYn6hAAAA:8 a=68eEZQRoAAAA:8
 a=yPCof4ZbAAAA:8 a=dlI4R5ZWAAAA:8 a=19mblDgbespefk1Sr6oA:9
 a=1OuFwYUASf3TG4hYMiVC:22 a=TjNXssC_j7lpFel5tvFf:22 a=pioyyrs4ZptJ924tMmac:22
 a=1CNFftbPRP8L7MoqJWF3:22 a=LtnCznAjXzoUKPIqZXsJ:22 a=_Et68LT86lDbNqPJMOLW:22
X-Proofpoint-ORIG-GUID: zfI-X9jKQ2BERZPDVv4vuh7YqI7OgTaT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1MyBTYWx0ZWRfX5xQm5iw/jTXG
 I2DVCZEAZaWS+m1K83dIYV+lTBKDqnx75SNYjkWWzeJr+4bb9uf/wfi3Mx7Y7mco73T1jLlOuMN
 XeMSJwgUdFgPOlFemh+gCRYRzQ8o94Tpcrh5Ih9n4vjW+axqPrGKXZtNimhOGQqhL0hZhvi3UbY
 Hglm8WKn8fv+zTXyMJ597OpFJNeBV8n+NzekDim0sH3jE41DDhnxpadbklUZRyZDFSEmMeKLm+S
 /TpQmx/upX4LwnWug/ZWFZ+9mDyvGiEsby/8ZhjC3gwDM8jIoNWyQAHDNm6J1nwYA5D88leJrhE
 fqEcoictbtCs7pNHNfamWofad+mtHBYwTeCfQwYiaTuiMJp3OYwO/OJyrt2WJhBJ+KupQdgUuzQ
 ScBX1JlTYDMHBM+t6r7ByCkPG9WxvHWW/3guJQzR8KcU5oQERUazymzTkzVN9lp61Q1ByyE0GhZ
 YV8p8+WwN9V1f1r6omg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1011 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230053

Map the old quicinc.com email address to the current oss.qualcomm.com
address.

Signed-off-by: Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
---
 .mailmap | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.mailmap b/.mailmap
index 6d809ed28945..28ecc16ae213 100644
--- a/.mailmap
+++ b/.mailmap
@@ -917,6 +917,7 @@ Ralf Wildenhues <Ralf.Wildenhues@gmx.de>
 Ram Chandra Jangir <quic_rjangir@quicinc.com> <rjangir@codeaurora.org>
 Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com> <quic_ramess@quicinc.com>
 Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com> <ramess@codeaurora.org>
+Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com> <quic_rdwivedi@quicinc.com>
 Randy Dunlap <rdunlap@infradead.org> <rdunlap@xenotime.net>
 Randy Dunlap <rdunlap@infradead.org> <randy.dunlap@oracle.com>
 Randy Dunlap <rdunlap@infradead.org> <rddunlap@osdl.org>
-- 
2.34.1

