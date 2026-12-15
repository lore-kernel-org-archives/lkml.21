Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374275;
	b=RoZbUJ0VXdLKcBq35HwnhdyKySuCTUdo2PeUUtl4V56KQE+QT+C/H3/8gF3Y8rkj2uG4
	 4MnqtDB/8rLnHX+ER4LP9hRRay+yx3nEDIe/lU8EGtxNBAFuY8cOJ8lobKEPsw1r5tfxY
	 NdDEz9slH9m6ww0VFbY1IKkG8VjwsbEa5a9wjSkD1oejPZxmMnInqyZDKxZfBkM5G2gEm
	 YEOxZRP7GHVylzNY/TcRi00Xq2qIlNULg5Wn1NHqbLrhENwPPFHagBfRS4k/0Gb0PDWOX
	 +wxn5XCPfu9UIAR9zvaRdefNk0s9ojVN4qtfJOuk7wMntG73WE/uxM+emy5uSeOaF0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uERK016HrBY4lwCaM6ePxDkSKWq9Nte+kb4J5LjRfwc=;
	b=zN35HK6QWxatJYbNhicrJifpbixv3rQQOGKSKuGQ47+ytM/g6i83qap9ciDxL7OAQXPa
	 RuRKIhqpqIVCCdQ/gALRgzKmLumh2WK0g9JPjD5WhVgxf9GqFHOCYGWLUAOxrt9xthTaK
	 VXPwQNSajUDL7ZRcB5sEfe4Boca2gdym6xg8bV9Qf9wuF8eh5U9h89qO0KQ6/SJA8q3Vx
	 xNZpsqRgflw1lwKue9GMX75k2Uv/7NlbZq6Lr8F0TNFtfcaXXSUK4c9RnPzVDfhwhqGuG
	 6gWvUJeWMIleEwb152cp0Pg5H3RYqtZXklAPMqVdAwV+xlyDQFaSh6wmJGFPSq6+m6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iBWehR3g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BriGjwAr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA54606A33E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECA54606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iBWehR3g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BriGjwAr
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGKEo3717234
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:37:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=uERK016HrBY
	4lwCaM6ePxDkSKWq9Nte+kb4J5LjRfwc=; b=iBWehR3g2yIgkJM1czvG2G/UA8g
	g4LLNHTkM/OT5ymnA4lXFrVnE6Bi2OvLcq7Sv0LzWHbMrjw0EG/PDNkGu+D4ozS9
	tHKsk4BVDp+PkW7bcNS3sP/VjW3OyTcD0037g9y7iqdG1f15TMAaMYHN+X4LlwKT
	utGDoQbyKJIVWVX5k2Q+R1yWcFnALYSyxnYrkrywGRRzKkDrqT7idMAS7VaSKd7R
	54fj/bKA6pAxDLcHij18ABCcBNTlNwZBgDBkSdjEqmtRyYHIHmUkW8k/a5lfVbRR
	uES8U7QHZK5jA9vYD0s7A1RpaVgOF/ysP/w4nQBABWyDrMW7XVCHK/BRKsA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvgk91-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:37:53 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2edd25534afso14803655ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797374273; x=1797979073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uERK016HrBY4lwCaM6ePxDkSKWq9Nte+kb4J5LjRfwc=;
        b=BriGjwArdtFkKFiT4curkoUhv4ixcI6+lMxfU8EvG22BU1jLl0uCLIeYRdneo09gDe
         mm9JM1Ubu4u9OkWAySeWsuC1NQCX21YmX/9gY7eAjzGJ7LiILPQT/THgDamcOlaq3JLE
         J6BihE6cuFYJ+hgq5osoiEzbuCBUbdgaxdB4LObbQvNwy0BQgVhpVMqLIQ8Dz8BBXMin
         h3FCvbCjmt8cdeNfwSD8LEtPN3/D/UhOb+StNdgnaMXIKSA2SD/SsNOvxzDUMnXtZ4vl
         uLq/r/X8Y86Hcb9m592q7XwcQ3OIImh+uCJQWVY0gz1nCBzJ9uWGZCqHTwGaE5lG7iid
         zVvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374273; x=1797979073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uERK016HrBY4lwCaM6ePxDkSKWq9Nte+kb4J5LjRfwc=;
        b=aKAA28kuCoZ55d72lZkFZ5uK5x8YW+3+iITPZIO7RT0/uAjqLTd6BxeUqN39f05aVO
         PHyJePu09r072k6KNbtDCacgAyMHlfb7waC9Vd5QAad9EbCyybV1sHNCTP/uOSGEHFJ1
         5LohKZGcfuBq3Nu+9eWnUKjYIDPeKorgf7bXS+vOMDL0GQUWStnnQPg8f7FpMI+LR8br
         iOtj/c6N35ATfZN2+1uuLdit9jJ6A6x9jFE5svl0owgfuvRSLtFoum6Rm6VO1vdQGrXM
         b2DzybN1WlG1OJW+goaamCXr6kv7vfQlnLffqZpjvMT86W8SzKUciV41DcRQdNQaoUvw
         9fUQ==
X-Forwarded-Encrypted: i=1; AL+hErGu/yw3KSMMamZj6b3msSS+dKzjmIIkovesFooS6tNcS5TlkXTt0/T+5xIUPqXyFi8Qln0PclZ9qQzJEyY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvFkfAl91YS/vSk6MeHnvGVqK2yMhPoEpfTdqnQT9zA3LZr1cB
	PT0sQJ6gbo7MLnsA3aDrI6HgMcQN+Z0/GTzqHZCN417EA8zO6YfhFcguSfRgftSJo8KlOJ0jjdp
	BQLUXX9yI4GU5mG0M+8n4Oc6jbleyffzvdzDhZO6BQAHpNDyjXJVPMerzRjqX4XjBweQ=
X-Gm-Gg: AZFdTZcmzquT9towS+6K7+RdwhMq2/JVFAaV6p8AZiq06rvU2rRfYeBPTwZoMMkjDTt
	U53x1EGMRIfDfMMxI/MCmZ2GRhWCdgXSa9Tyh34YtONDcX/dgKPCZBORH0jc8Xzo0LoHyXpJglS
	rqx/AYaoiBvEw4YkGwKH+r6cPhgEoqTKLY9g4WDqVEIzNlRvjkpcD6SaI1dc4nT9cOStpednZ64
	zDtVf9Es2w1323ML41BqYaPQzohfuCXrJsm7OjC3Hw2I+Njq799pKi6LoXl3IsZoDyoXLfoSX/+
	qtqLp6Q6r1vRKMB+h9p2MDawDzalrHKiPTsXzRzegi7zc4V8grOO4z0Mpg3qjnXZlR5D16WpgnK
	dqP93m/rBpFxmgc4GQVQh/uDVANMjG1EUmIPJUV2/y/MLm6zHO1v9vleqYam0VJPCf+HRiEhsqA
	+f7DHETO66434KV4mhImGhqWmEZrlWp049tS2r0oqad7A89zzugldeSr84aJ1z
X-Received: by 2002:a17:902:da85:b0:2df:35f1:8771 with SMTP id d9443c01a7336-2f51ff03619mr6426605ad.54.1797374272873;
        Tue, 15 Dec 2026 14:37:52 -0800 (PST)
X-Received: by 2002:a17:902:da85:b0:2df:35f1:8771 with SMTP id d9443c01a7336-2f51ff03619mr6426425ad.54.1797374272381;
        Tue, 15 Dec 2026 14:37:52 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm29602775ad.13.2026.12.15.14.37.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:37:51 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 1/7] dma-buf/dma-fence: Add cleanup helper
Date: Tue, 15 Dec 2026 14:37:32 -0800
Message-ID: <20261215223743.233144-2-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX6tcyE6wsISah
 rtiI2K8U9qD6aCVtAHjRE0yb24mDZjA7DbMD1pvbqvCeJV740+mT+0xLT8Snw8lOtazyHIaEOZf
 DK+pYbtJgETyRmcoPYg2yc8VhqQUWos=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b21c141 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=nmAfNrW_VNmcky8pOgQA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: FKJcViOXr9YXM7TJA4GVNtR0-3t4sCJi
X-Proofpoint-GUID: FKJcViOXr9YXM7TJA4GVNtR0-3t4sCJi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXzqzkqY5ug5t4
 FJt42JcbzxmNG0wvDOAN5uyxB0okmIn9EOIC9R4DTmOpUmEPVFqdTFPWQqpeag97nzu72+MOPBJ
 LebL6y4TYmJZz9C6ud6NyN/N2gqk1EAseU8/7SxIy25QoPseRRgNAzB9HKht6EJJ2DmBsll+e2T
 TwlChb4TMk0EeV/PGxnxdON9Dsx/Zi7T+4eiGntSAVydwYbxSyEMCoXEvQ/aJIBblbBEqgt8w7q
 dYi1r51E6IvyXbVvB8He5P4IDjVgiOl1voyYkOTKdGfwVd/dHUtDJ7X1xJeDS9S0EFFfuu37JXd
 cxE/Jj/UNUvbnrLPSBv81egyzBxbJ9QtVZ/l4yPkc9p6VS9e6ZDDNYYcN91UxsXsML1oruyZHEW
 PMVhgYUVZDwsyHfZdlK5ncL2gRaV+dWjL7hzo4rbsZTxm/LIx2HLWkDTGXypzlf6AfdNTEnFvQz
 4GfgWSawP2X8FafXYbw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150090

Make error handling vs refcnting paths easier by allowing a dma_fence to
be annotated with __free(dma_fence).

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 include/linux/dma-fence.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/dma-fence.h b/include/linux/dma-fence.h
index dd07d128adc3..93c04555495c 100644
--- a/include/linux/dma-fence.h
+++ b/include/linux/dma-fence.h
@@ -311,6 +311,8 @@ static inline void dma_fence_put(struct dma_fence *fence)
 		kref_put(&fence->refcount, dma_fence_release);
 }
 
+DEFINE_FREE(dma_fence, struct dma_fence *, if (!IS_ERR_OR_NULL(_T)) dma_fence_put(_T))
+
 /**
  * dma_fence_get - increases refcount of the fence
  * @fence: fence to increase refcount of
-- 
2.56.1

