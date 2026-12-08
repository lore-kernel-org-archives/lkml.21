Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710306;
	b=FqUMjc2QPoEpIWyzQKnqwpIxwqfKNT77leV+jrtnyRZSiaFcT8cPLm11SUa2BComMPSz
	 ZlxJbHZ1FQDnZ6Ik1smXk5F5f3kUloDAQdi28fdsvzB2Xz62nnQA0wedVdWDMBP4N5xBt
	 AL3SwhVriRCxRllGILEBKJ79iLX5NHos8Pfv8iwFh8ooNLrEngd6XVe3d+C5blEEGold2
	 vBXnf3JvFgO8KVA0XEhG+EA97ykGC3qVOKt+wlfiGz36+03st1821zGWwtRr30KXMx1x1
	 SqmdR17yhHxVYkmeijMm9hBrWDMLWB7RNY8L3wl4sTFhLiZgBbpuMSEfXrBLxr5xV5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fBYmJPezLjBoCemz9+ntXOokk811xELKhx2HIF1BYd0=;
	b=5mchtttXdjLgIObtON5m4yHAUshuO7sTF3+650mv0CUMFoBhhSejHze/B2W5/zkBde6x
	 TqGLUzKdLfbUM1tabtrAM3MnE8BY0PgJplYMNygbiK0HWYhqA/dgILDv9wkftweNoBTY5
	 nRFKNaFXJeQDmKgsdr4Uy5utU3XFNpzD2PTNTsz6GImgOx/sBrSGJe4tISKzNZbaH8zZr
	 mFvsAUE4wY3Z+S2UN+3FO7aEjKLIrcbrKV7bxC5t6tjY1xN3GmUleiggPhHF8ZQK7Mz37
	 zMvnIHeR7H9g4oUd9tWlV9TZ0UablWjtUjFGp9uYlJO245g8hx4c/a4tKrViokBe/9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fo+vLxsZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R3ycQCK7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287A8606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 287A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fo+vLxsZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R3ycQCK7
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B85kHHm4098323
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 06:11:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=fBYmJPezLjBoCemz9+ntXOokk811xELKhx2
	HIF1BYd0=; b=fo+vLxsZG/u9DTRuXZ2YYE7hI06cs5RjMyN8WiAmJn6ArKG0u8i
	PKsnNmDbvxciw/iUD/f8iAqWy0zvFuBU9aATLPE/ukStCQLCK7QRipqT/uj3FSv4
	UOcV54bdqJUWNLguWGz/GW/r+DPEIe7LllL2XGMpeC7pwYzPZKLnPsW14qXmlQLB
	kfAL9nrL7DyGAbjPplJ7NVfyuI7h7lXD/nqyIudVIxk5oqi/2WnO+I9lPhM7Qt1f
	yD62AxnZaETiF+G8HdNi35U1XaW6C8bo4Hw3ANEyNM35YJyPxx487aTbkrXI4SXK
	me5tRyYiaV0gQCm9SafZBZKL+Qc73ZhP1DA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fhjf2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:11:45 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so6075434a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:11:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796710305; x=1797315105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fBYmJPezLjBoCemz9+ntXOokk811xELKhx2HIF1BYd0=;
        b=R3ycQCK74RWlP3gqQBguNwr8V5U6dD+kvYSJYElnpT9ZkxdNbKeRs99AP7PyH5Kqxk
         SODkdYTBus0W83xd42ivVVG27fUkwLs7ypqAqp08S9ulEsKMmb/X1jNfysHT/e85s50M
         VUoNZnLwnrg8HuOXDDnlKWOLBYLjqZt3KbN0aWtdGchNS7DhNQJGgqvoxPK2bTkrKYcK
         YOff1cP1GkrZED8OtRrpyd6GtaRizDoZN/jYxf6pLoVHX/HlU2toSANVckhVDEk5NVpr
         b3vVxhJKxVCDmfVvstSLmmsUCZ42IzUiMRKOwLSY0xdzwiUOKyI81ILh0c8OIy2dpRpd
         frNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710305; x=1797315105;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fBYmJPezLjBoCemz9+ntXOokk811xELKhx2HIF1BYd0=;
        b=EE5FvSrs3PKkLA8YSv8bia+TuZNM9qQov3VZMsgz5t/r45rbERit4YW5qLJPPhcWdx
         DMputS8FYLGqBMiEg+ByPHSNZbWGaOCDgxku3/I94Dq9phvr/GwvB1mgTclNoF01AFyv
         42Rnd5Xjg7XuNs+0dTyL/zQ7nPQ4v5fI0uedoFcepfumC0CczS6uDeqedeS+pSvT+ZpU
         FZMerjwPt9RhPbV3FRg1JoJ4PFoXjz0cAa7NYoWp0erO3i+iXMsVhLg8Akseqce/Nn6N
         wGMPtNZUDJgW3tHhwXJikrz3ZdZwzMkrcvIG0Iu7SL9fWIR92QxW2bCdGSolf/nxznIA
         +hkQ==
X-Forwarded-Encrypted: i=1; AL+hErHW0/7ItDuQTiWcOkFl7l8jBv0Y4Q9voKAMHGcA7c+cDJIX8tSq3ihET26Gss5AYuAm4jaoiUcPY5wH+Y0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYR3/RrWGcyz50+ZZdOn7IuyVNw7pIpHU2o+3nov7PcOH3NWAV
	aldWmPrLhWevLfYzJW1pvgtRqPlN4GAJ5woRm02/rxoMa0fH5rAaHWn+t1TQoLH2DpD2LfKZPPu
	S3BTh/U4HPWXyXelna2sqU75pzHRr1JSk08C14pvkYhD34rGl/sirg5fJlmlN0vebppw=
X-Gm-Gg: AZFdTZcaJIjcGQjs0l0r01GlI2vjEzPfrbAqcM84OaeZbhn/rNbv8ta7KDY5a6RS8zF
	Yb4O7oKJFwyMty5SW+7MTdm8pgfnpMj/oycE3+8pfSkHNe+wwXW7qZ32JaG1Okuu96o5MTI1d+D
	m8lM2V5dI1u4z6xl6vDUqgauUCkKH21lR7uaBmj8atZTcp992HvUMqdnwAiRWURXwRKRYN4Oguz
	OuvUDcbGFHm3nm+FzRl/k8Sma362v4HImnK5eAYige+0XErtAM+I5zJxX6WCe9gYzHEvjcwuoRT
	0m76uesW/h+Pu1jMbXHyUmHCMSV3f5sWW5P9Ed6/2tMhuq1JffQgB2nI3ULrQ5DUz0cOmqanhTq
	KmPheNcMVIpXCS8PGgqHvJtNZkIIgdKMQ4aBxC8VAgCvo+gHOAxis2y8OJK/8XPkh6waIPglyw6
	8r1ZdqXl50jRgx4dx4JHvzK4ZZmTreLPBc8aBMGNo=
X-Received: by 2002:a17:90b:250e:b0:3b7:e5d1:a174 with SMTP id 98e67ed59e1d1-3b7e5d1a1cdmr4119706a91.22.1796710304551;
        Mon, 07 Dec 2026 22:11:44 -0800 (PST)
X-Received: by 2002:a17:90b:250e:b0:3b7:e5d1:a174 with SMTP id 98e67ed59e1d1-3b7e5d1a1cdmr4119692a91.22.1796710304048;
        Mon, 07 Dec 2026 22:11:44 -0800 (PST)
Received: from zhonhan-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd54115sm2487944a91.14.2026.12.07.22.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:11:43 -0800 (PST)
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
To: rafael@kernel.org, viresh.kumar@linaro.org
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        zhongqiu.han@oss.qualcomm.com
Subject: [PATCH] MAINTAINERS: Add myself as cpufreq reviewer
Date: Tue,  8 Dec 2026 14:11:40 +0800
Message-ID: <20261208061140.48723-1-zhongqiu.han@oss.qualcomm.com>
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
X-Proofpoint-GUID: g01VoxWuVQ1keB0KcKPXxZAKW4h5AguH
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b179fa1 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=FPuKlgsDu3Cy_VvjK3MA:9
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMyBTYWx0ZWRfX8hVV2RqWIhGz
 6yumEOI9zheZnxrIV5OJiWrtYS4s1a2JEmXkpBafdw7OHrVt03CWO5/V+aMCpBdUB8pjiKyl/wt
 FoaU5bWelAS6yi//VuG3L5BRWHG+fTk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMyBTYWx0ZWRfX+eJbFO3xRprk
 CQzR3eE059s2f3K0BckaoGRYe669toul37USLU2GY8jz5K8lyS8KFjBn8DgKwF5K1godVA4Q4mZ
 pn0tT5hbc58hsIhuABu8XS0OOy99OaJImvEhdpTK2GRsrQcE07MGsKfUVFf/rnDd4tWUo8+nLio
 qcRhN4nMZquuzg18VWPNVmf9tSvDq/LD4xO22MtgQZ4u8EMojFusohg81qRia9EyKRuIIVYuFBT
 F3QJrRh7bJIdrh4gaZfG1xu6i1wnNBMNJFI301SrNK+TTt5scxL3qP1g3/J9DLq2F5ATD1GASNP
 MkHLaaCN7/Cm7iDRTB0DdJvmPve0CNXSJdtKkyr9mu5P+OxqKbXkXV/ipL7AXfIcu1esUT6uOU4
 s5fnyFYGLyk+bkGuKqa7z9OwC/X1gHPsKeFQKbCO9D5woSbWOw32BqrjbLh3Sh7xIRVXuRnk5Xo
 wX6vefsHdETZ0rwxAqA==
X-Proofpoint-ORIG-GUID: g01VoxWuVQ1keB0KcKPXxZAKW4h5AguH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080023

I've been actively reviewing cpufreq changes across the core, governors
and drivers, and will continue to do so.

Signed-off-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0b3804f6b3a5..b9f86c425593 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7085,6 +7085,7 @@ F:	drivers/cpufreq/virtual-cpufreq.c
 CPU FREQUENCY SCALING FRAMEWORK
 M:	"Rafael J. Wysocki" <rafael@kernel.org>
 M:	Viresh Kumar <viresh.kumar@linaro.org>
+R:	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
 L:	linux-pm@vger.kernel.org
 S:	Maintained
 B:	https://bugzilla.kernel.org
-- 
2.43.0

