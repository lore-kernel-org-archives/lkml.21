Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117900;
	b=NYiAp2ETPGI7zDrvD8L+OQXIXJpSeCcTm3o7X5EhU0qf2pR9CzTDJn+9Q37b1gv4/Vw2
	 g5SVa/GqrRtZ1SABln3A63D/aWxIFuY+pEIFiQG1XwJ55ACsuO9oJhCbqIX4e1lEXOLPw
	 qF5OcMagIO9sz+iF4XnCHnnnX6Izv5hNXSeyrZMQyDwlWap2VMD5ZlE1vBCeywr585FUK
	 FRjz28laklndyzvbyQ4yAHMqLgg3NHjqQ4pZW8dwQU2BQ2r3yFRLOrqML6+M3EK5SFQsw
	 sCGeTmcwhvnefpRs/6LjUuVrhnDFWnIeF0QlLwpv1wCQTE59mp7+dFsw1mTuXx6cffg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kxbgaat70hPuqDFMx7YXYMOCjpoTMBga+BNhgoo86iE=;
	b=yBNAfiNv/HB/rn0LmEktOViTelT/NyOs07gbK0zKHLXykzpe+QnEoRheWnv4fc2pTpIE
	 qH8w5E3LtDNR0aHmvcjw6e9x30hJ4uwz0c4BEpduG2xSWsHrgbGU2l32qn8rFrEDwQKcc
	 6tb+JpRCacnvhZ3o2vqSWcqsaNjWM8lnrfPxt/FpfzphSb9zQI6XYXsSSvsP1+HM8IgCe
	 hxahn6Y69qyWrNaoGf23RjXQMABZpZpQxLCAbAd9gY6RkKqZFl0wLhKEP0/zrGOe3Nvyb
	 w9U5JFmc/8wlI3wFaMmCU4MDv+pPhJXDhmTK5+zQlR0JDfxbdB6Co1iKT3WXeQXVaeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CkwVKZz4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EENbMMF9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C46606A331
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30C46606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CkwVKZz4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EENbMMF9
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1896Zr2580257
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 09:38:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kxbgaat70hPuqDFMx7YXYMOCjpoTMBga+BNhgoo86iE=; b=CkwVKZz4+iSLr1jP
	t77zjiHEjlQwIw09U+2UG/PQTw2PSZSDG5IOlep2hgxBjWzT8+EGKS0JlRhz4i2U
	/7nTGMUwhae+ni68kqF7OVEytcbHs3xZNg8jTiIkBAQ/TpCo9VJifKxFjWdJYKD6
	1b1DpOzwK+G9CxTYQR2HvzKSfkbFuDg6XeCUwLnExqkm8BhCGBnNqgt68QqezOPM
	g8gVrwUUD4fajQSMg2DrXIUWmdaCjoL3K0L0YZ0VhOO3V5SZfh2yKBwOCI7VDiL/
	ecg2ZGeh0CM5CkDJZf5VApavsPwUbABRQXMU+Z0bWis7+aU0Nb05rQyNuW99ubTG
	CGCzCw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3krdt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:38:19 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso9805569a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:38:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117898; x=1796722698; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kxbgaat70hPuqDFMx7YXYMOCjpoTMBga+BNhgoo86iE=;
        b=EENbMMF9RGw3Oks9JXw6C7iCyt8hi4mKt10vVgpGtv5CW/oXI0zFuWub395LFbsdWd
         w7kedZdmn5jEkBZMFh4eWTShgAaoihKSnpgjzu9ve3TcOPiVKUoQNS8kImSZpED0inWi
         1BzET3Ntlp56rOsv4GdX5GE7CzlMIdPW16u3qmt/SwkIYIvO8DAUQ9zvKxZ0zcoL00ow
         +JwsUdNDq4RWsSuS8fc7rMJiDBqE/mx6TeJ2CW1sPmJAdV7zJaUZrYb+qID6Xi0n8uxA
         1snr58tQ98E4UGhkTHro9Af/el/078Tkj0ixOkvTfv6lSSfhAYK6Gp+zQo6G2u8CBIuj
         Kwaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117898; x=1796722698;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kxbgaat70hPuqDFMx7YXYMOCjpoTMBga+BNhgoo86iE=;
        b=ZLnH+/pnp2DM0lbgEP8vggeB9hcGTcwM/LisTDkjgA1F1sgUpeA+lvfnI9IGIvcJw+
         mNm41zfIeUD5ovK7WlBwNBmnAvtI0sK4D/X9EoDAG2VmzC4RG525sd/Zus48lkGgEC9l
         iQPSBb565tSMyBexPT0VCbP31e3Z8U+sRxJlVCg6dCHbNM0rThRTQInQ82jSW8hyeIVN
         tjUJqdDMyLs+Ymk6qbmXddaSP8lDoC7fv35NPFEv70SZL4kJ/Sjg/JmtmLN2feRodLvU
         R81PyCLC2D8OrnPfGzF6VOWQP9pYZMc4UU16uMnYyE4C2mz55yiIHlP/9Slefyrq4Bhd
         A8sQ==
X-Forwarded-Encrypted: i=1; AL+hErGh+zdtScSKgSMFmq8H7+lZEaEprem7ltKtEpWC3ihN7JMjyI4qAvNDK7mKISRPpB2yqPJ9ZQkLwnWQKwU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pbYIVCVrjrvR88/96Rg3QcKIqIeIaVAeJgr5Uu59EOUszWUAM
	cSs0pevwwEeDW1D3CqwFd0zyVRP17qycQ2pSMNMxz0U/jaX1VfNeHRhOPCI36LRwnYWn6Z24/Uw
	HC7sft9f3OXDabOXj3+PFgY6kPzPxraT9yY4eOLBEE0STkr/dCDBUa8LYiYZswUju3Qg=
X-Gm-Gg: AZFdTZffx0whCwcD5i3rx/kZP9Fj9NwZUm7b0iWJvje6vOxYILsDJ8o/WT1pfODL3ev
	RUwjf4cKhoVd39vO6HI6NTfooYxemy87qtFfIjJd+JR99zDRbHhOTT1N1/hAJmOAlGu1qW5fISM
	CThgbjof5omYE0Pzw242yRXemdQnAKVFXtzFw+vTkaJRnE5uwUPq8gWZ8KCwWEwS/DTjRFSY7cz
	1AmpDV4pK7luzbbCmzg8NoL8/oCK2Hr5EXDeSI/2y1tl1L1Thx4H7mXlrA55y1HQMDx7ONdgdBz
	6QDNiC33cytWvYiwbN0baHC82KDOulIsyXRcRNqKMmJf8s0j13K8Bwg4j0CQsgkVojtcFhao7bz
	FsUZbCseZrTl9ojcIQ781Dd7q5wSty9XJmxaeLXyOWVbBagqVMRjXCOBaGjfcXh38h/zcVwbdp7
	5zFQEo38A=
X-Received: by 2002:a17:90b:1d03:b0:3ae:898e:a123 with SMTP id 98e67ed59e1d1-3b41c8ff729mr37621196a91.14.1796117897976;
        Tue, 01 Dec 2026 01:38:17 -0800 (PST)
X-Received: by 2002:a17:90b:1d03:b0:3ae:898e:a123 with SMTP id 98e67ed59e1d1-3b41c8ff729mr37621171a91.14.1796117897499;
        Tue, 01 Dec 2026 01:38:17 -0800 (PST)
Received: from hu-vjitta-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7c6513sm28361475a91.4.2026.12.01.01.38.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:38:17 -0800 (PST)
From: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 15:07:13 +0530
Subject: [PATCH v6 3/3] iommu/arm-smmu-v3: Enable contiguous hints for LPAE
 page tables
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
Message-Id: <20261201-iommu_contig_hint-v6-3-674811c372d5@oss.qualcomm.com>
References: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
In-Reply-To: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796117884; l=1056;
 i=vijayanand.jitta@oss.qualcomm.com; s=20260301; h=from:subject:message-id;
 bh=swQyxh9Z1tLhZzHTiZ70b5IMu0koRMw/89ymn/Kr+10=;
 b=hzpB6uu4vKf8cqnkqE6AbcaWCch1VdduyhC2pKqiEBg0+dQcEK84GzLL3XQp9RZGfPvPWdEqY
 CIA60YByqTIBzOd9ynB4C0MH4sc8LSt06WVCvzqfvvnIrYY6+6GRQUF
X-Developer-Key: i=vijayanand.jitta@oss.qualcomm.com; a=ed25519;
 pk=Lpi7Cs3wHe8KZtqvyci7FTOLzsKpEHKGCaPNZw+1zRI=
X-Proofpoint-ORIG-GUID: FVTyJma3WK5kBiWxOpp7tyYSJCvlvuzN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX6uLqDjrx41nz
 SoBTsG+qDKrRGDJtugHmsroq+BFPoy4mpRXnKYG0kCRIZz4DIEao/3wRz5O+Gu4VISh7ET4Zu1i
 YDHUxEcKxI56HxglEYDr1aoAMU54hJCF5bDnXwH/5u71PSA4Jr0J/lIJN3HAjAnC9IVZyJ5dwkH
 0pSlGktZdkjKif+C4k917pjS4ZATrISuwOXlGVoMeWFixCNx5A9Dda65GnjiL/yOb55CAeyejUJ
 tt6o3CfwEZ3GWrAHhgxzOamaxH0QblZIphhzOh3ujtfsU0EERRW3cGGx+FH9OAMj/mb1wVZRalf
 nE7Vr+tfYKRT6s+VJvQgIzGCc07qCrrEcDPs9Wp8tsziwU9XV7zleB9xaYZUSXHiF+Y6rnQ6H4P
 cvg7fIvejTG6IQM7odLAyhVTUvhq1SwAVlTHTYL/HMWKlDQJ5EJdtPlIEl+/XXndGHjmb/nAI/W
 xxN9SJjKL1rQowDPOww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX3QRDq4XFksLq
 gIJNTaV+sR6SC/khzjnlFJJYniwCm7av/2+kpKovm3hI8Res6PSbzBawHgD4FlHm7icuP8Y9/V6
 UrcscW84O12RtfTkPV7z9dvWadTdJhk=
X-Proofpoint-GUID: FVTyJma3WK5kBiWxOpp7tyYSJCvlvuzN
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e958b cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=683lo2W1wTzxAyp6ci4A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010038

Enable the ARM LPAE contiguous hint for SMMUv3 stage-1 and stage-2
page tables. The LPAE allocator derives the effective CONT mapping sizes
and publishes them in the domain page-size bitmap.

Dirty-tracking stage-1 domains also request the feature, but the LPAE
allocator gives ARM_HD precedence and disables contiguous hints there.

Signed-off-by: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
index 5732f3ba0122d..2126e91244e8b 100644
--- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
+++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
@@ -2928,6 +2928,8 @@ static int arm_smmu_domain_finalise(struct arm_smmu_domain *smmu_domain,
 		return -EINVAL;
 	}
 
+	pgtbl_cfg.quirks |= IO_PGTABLE_QUIRK_ARM_CONT_HINT;
+
 	pgtbl_ops = alloc_io_pgtable_ops(fmt, &pgtbl_cfg, smmu_domain);
 	if (!pgtbl_ops)
 		return -ENOMEM;

-- 
2.34.1

