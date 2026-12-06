Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551578;
	b=sFMWkK23YKa0o3TfN4OSf78CLdHPr66Oqo/qxbJL5q0xHwV65phQiN2b0lIgVE9uuq/d
	 W0UjRPQRhy4Ri745l6NeKWLiPOHGLgB1wEk/P6GG55aUHz68VKzvbWl9ft2d7zDVgWzPJ
	 cPmuqwo1QKq2zgj39tGlGC07z/NhG/maBvrlZc3OqIaM6cKwifzOlQ5jMBlzuDDnb8+8J
	 HMchr1LlyVzVTGy4eGrHEYcGAp2wLIQNDgWIkj3v3EtsGB05B1gvFtGjTxNCXm1jhSJmv
	 6zotxZ8Z8REGmMBAP4vKYxooJ4fd31raCmZ/9/YpCD3f5elpIFnGPsd53OagCnfEPhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551578;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=i1pKtxYqK1Dal0/90roV5iSRY8arBpg9746/AaPA2Ew=;
	b=X7l5a209awnBkxxdHDscBZD67FRy2M0iU2iLieKSWVv3E02aGQes9KBZ/MQqkFQL95Mo
	 1BeZ9dOi1jOo3bgE/53xgDRfff4Pya7xON14TJkZ2jAnHjClh4u9KHI4XwtqLbLKRyDDE
	 jJGY8bIq+sKOFgNnaTdtGBybu2Dn+DI1e7cajVzuqsnMNmrEM7j+3uYn3ubV6HcZslcmx
	 my0KQ55nRc2jLmftVIAnxrQXqMOk+K8t8pjYsFKSHZGuyH49kGx5Md7ZvvGZUDPwkoxEV
	 2KMfBd/Tq+pOXOljI3Hs176kHMPlURQP3nHIkVmKa1P/2O4MA9ocHY8Sricu8Ih59vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ovnHOdiE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V4z3mTHP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A68606A33A
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A68606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ovnHOdiE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V4z3mTHP
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66aWhM2052765
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 10:06:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i1pKtxYqK1Dal0/90roV5iSRY8arBpg9746/AaPA2Ew=; b=ovnHOdiEL7K/iuYv
	gz+skRRf00dFLnYtRtZAZ5Xe+/ywa0Im+jLfBu043WsCRh7i1mMKea8S8hRKWI4M
	fxPqHuChw6W6WBtNCl8SDHP9z8aO9KcpLjcrfGomg2PtWoUuosbu/3b3UZGTVxWI
	ONYKfdMdRTIJfu71LtuGIUznp2lwZ8Y7ZRVCrH+Iw66hmzVJ0OjpFNMpi9NBZ7Py
	n/i42zXmQFaNaqeapY/REEUPAsEfIm8xzv3Hn4iBHtRq4H/Zy1duO6bBzQZU0d5V
	IVvPEse/8X39ApRe7Mq64DOnd3suivCLKSGaOV+Ux47zxw2pnExiPqnuA6pcQcoL
	++uXtQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvua16-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:06:16 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so5171443eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551576; x=1797156376; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1pKtxYqK1Dal0/90roV5iSRY8arBpg9746/AaPA2Ew=;
        b=V4z3mTHPIKZONL7PipDHmA9QynQEi952y3KKf0Z/hH4K73NF5YFi8mIby7ZnWXK4hD
         CxTAxpuCNmorhJ4OhOxjqsECfH5zEqP6E5RNen/RXh611luPSfu3+jeGEzlIY34TxXgs
         6k3t4sjcGacMMpgaOoVDUs2UxoMnuCJTvOayuL9er7WFQa2+7I571H3MP/v056P+O70K
         MD4VKDKG4bR26+kNq77P/AhbrRy5b766bXMH0B92GB9ucvFOxf58SlDTXMw4u8uvagEl
         s2UEq67Zg6Kew3uHqPUhk6bDP7XGJO5qWy2719m9UnXKw27AdYqr6EESNXfYuf2aQgTg
         xHDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551576; x=1797156376;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i1pKtxYqK1Dal0/90roV5iSRY8arBpg9746/AaPA2Ew=;
        b=vfKmvGRyqaWyizyAX7601UGmi5pQUYchUm7So93pHjRb2a/hPwBbDz0RWYY0D6EVk2
         y0kfJyI5mdm8IFcknGnjRgdcK5yCvUBoXNgSJAYlyA7woSXMBRxQjhEvHnbeahxUvR6t
         /U8Ch/JO6NH9T7MDX4jev2TDE/EHCwJFqqaucj6xQtNF3skRM10JhMrlTvTAvF/1hwHR
         j49daQGy3R5CXe13LcFv/YXI+U/Zv/TgZizZVhzRiOz/XqfXk0xbFesO7S3FT0KGFuoC
         3laXf/CcCdGR3DpS7XRuHGyJs/sbi8liZTvfE/tT4pSOTUv7bXshu5yDXlx0spNldF77
         fb7A==
X-Forwarded-Encrypted: i=1; AL+hErHM37DZaSK1SaU5BrGo6N1GXc6Q2kpsAN6Vhoq8ft6gXH09BL08bdUMmPJEKcYyXmDRflv/Ki66jD0lS4Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS7X4InysxmOHGQGRwMwZDZnUI1vDDeRZ3eDLg5aGxwQfQjDyL
	lceSr7q/IQMAwuMNfe8ekJuK8f92RwjrJv8eZFws3bgXtM2MZWaN+wDNO9tYo8l4l+NOn8jCq2W
	m1t5UT96pi2mMMaq47CE4rYvnsO6KLHr961r9TqTotooF93+fbD/6IypwLEndLyK+jiS54Rdo76
	VLvQ==
X-Gm-Gg: AZFdTZfN3S1fvFLi3+SESSLe0ecLrcPmLsIcg6KfhNv4t1bW+MDoZsqTc8TuJw+rID8
	2lNH/zelaZE9XAlFn5sF9fAOj+zxb1PAJ7iVhs/7IempiAh0cG9ZbzbrcdqWfQ3BacrrBRZB0Kl
	0busbfmfpDoxS3buQZ0qi05agQOYcpYJIetEpnyXziEeyG7eOG51RZHUm6kRWgMkDF1zgzAnAgt
	rexOG8Q2HaFvIV/8Ikgj7746Q3ihM0RVlC0zv4ohgjmSsXa04fxVOo5x9NcmkPrAJTpkUi6zjrQ
	50on1ZLVdy8GQhH1/YnXaiYsj1BtjWsE7pLb8WhpO0TvHyKJ13foDXlcM4d8Cms+LBAsevE1NLI
	WqmTxVRz0J0T/oB539cGjPecd4MY8VzGkMLEzlrUmbN8AFoPiYT90Gb0os1Wg+w==
X-Received: by 2002:a05:693c:881b:10b0:381:6ac8:ef2e with SMTP id 5a478bee46e88-3875219ff2fmr7440371eec.25.1796551575851;
        Sun, 06 Dec 2026 02:06:15 -0800 (PST)
X-Received: by 2002:a05:693c:881b:10b0:381:6ac8:ef2e with SMTP id 5a478bee46e88-3875219ff2fmr7440342eec.25.1796551575085;
        Sun, 06 Dec 2026 02:06:15 -0800 (PST)
Received: from [192.168.19.100] ([38.129.139.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm31929807eec.19.2026.12.06.02.06.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:06:14 -0800 (PST)
From: Ze Huang <ze.huang@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 18:05:46 +0800
Subject: [PATCH 2/3] selftests: riscv: Check inactive vector SETREGSET
 returns ENODATA
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-wip-riscv-v-ptrace-expansion-v1-2-51d0c099d4ac@oss.qualcomm.com>
References: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
In-Reply-To: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
To: Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Sergey Matyukevich <geomatsi@gmail.com>
Cc: linux-kselftest@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-kernel@vger.kernel.org, Ze Huang <ze.huang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796551560; l=1030;
 i=ze.huang@oss.qualcomm.com; s=20260704; h=from:subject:message-id;
 bh=LbwlFtbfEzoLiD77mRFpRrCdc8hVlFEPAMXuCPylP94=;
 b=QJuvRzf/IEHMy59HHD/h1um1r0tXbYBp3ksQsV0YawWdZo+tTvFkvnKXBSHQNrwUgSYgAZxWQ
 mz24Y9CqHXMAcsw5pVCup/mxicDYe8/XLf7zROyt3UVhmm2on+3qRp8
X-Developer-Key: i=ze.huang@oss.qualcomm.com; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-Proofpoint-GUID: gjXdDKcCSIVfIO6BWAtIgPXgQaKvJb-U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX8sPGf8kACiSH
 0qDpIHPsSLMjR3GvxMVbwMj2pbcfXiXdLG+dRkWEH6OWEnpqhDdDOe85cmYzJr0m/OKTrv41Eww
 lDaZIQANM4enwRYimEKB5mcPvK+bnjRRTR02Zp127F5sAVaXgAo9e/aNLf2wbTniQsqly9Mzeod
 u894VBLFRqOge/hXYZIXjzdWD8qJ4P3VXdnjWxboQmQZY8u/Xdu+6R8bTC60yYQuQGZaeyzjLdW
 6IkkYupBBfH3klJj87c4MTMcPvOywv0L+NcdoCcEJrqSI5zresBQ4A4nQkeL1RD4y1re2hPn6Id
 2Vta5xzN9aF4LwOpCtTqRrMQ0yOGU2vosvO1CyeHkrIbVqdjmWI2EG2Xv+0olBRDBBx1ZchQgve
 WjkqnbaS1sQfK2EfIG/mcO3zeM0Z31xpsyztC0MZgUW/nFGvwzJQxMcaaHiY4KUJ8TOoOE3PiKk
 Aoq9mNjSg5beOGr18bg==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b153399 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=dv2lm53mTTgya1ymT83kTg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=XF-lnnt9HBft7IcWizcA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: gjXdDKcCSIVfIO6BWAtIgPXgQaKvJb-U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXzJy0ZSuDSG1+
 5O0VEQSysjr0ql8togMdhqmeiM/wGNeSYD1B9+wcGZ0e4zjG0J7L5GJ2TlOxcK8KxgNALgKjes5
 amUmtNfWtMASDf5ZaDSF25TFbbsezks=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060033

The inactive vector test checks only PTRACE_GETREGSET. Add check for
PTRACE_SETREGSET when the tracee has not activated vector context.

Signed-off-by: Ze Huang <ze.huang@oss.qualcomm.com>
---
 tools/testing/selftests/riscv/vector/validate_v_ptrace.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/testing/selftests/riscv/vector/validate_v_ptrace.c b/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
index 101c84143213..b1703094ff78 100644
--- a/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
+++ b/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
@@ -74,6 +74,13 @@ TEST(ptrace_v_not_enabled)
 		ASSERT_EQ(ENODATA, errno);
 		ASSERT_EQ(-1, ret);
 
+		/* V extension is not yet enabled; PTRACE_SETREGSET must also fail with ENODATA */
+
+		errno = 0;
+		ret = ptrace(PTRACE_SETREGSET, pid, NT_RISCV_VECTOR, &iov);
+		ASSERT_EQ(ENODATA, errno);
+		ASSERT_EQ(-1, ret);
+
 		/* cleanup */
 		free(regset_data);
 		ASSERT_EQ(0, kill(pid, SIGKILL));

-- 
2.56.1

