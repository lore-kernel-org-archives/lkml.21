Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587895;
	b=UVyiAvZ4eKET48YKowlkMCzam3lN3OYsZqQ+ix+xvCL9o8Mrujr5MJi5PX23XGDJaCiB
	 hZE+Uhcgd8MHGpNHnWaNp45sb5W8H0YJTGEfw0jPVpfPszkuXPS6QAt2lnNFrPeoVFJ+P
	 Jwplj4xWkzcP2LtvuFXe4HvAWHuUdREngP+Oo7b1X9ghfOxJNgeuhD3S66KPcvysTrR8I
	 fmMMKwUQfNOOyCVgzJS+Zb8v4it3JXYIhbxgBFalQq5ybIC3pWTIQHGb65HXa0XLKJnev
	 v43OC7Ds4fv+UcOIg+BRFVmcqiZx66hXad4liz7LALuDPCqNiJ8CtzKIhjyn+1qS+wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587895;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LJuEcqKJMz6lK1OMeDgkv7reSmE7oU7meJs0D0AUnHA=;
	b=AlR1APHtvSmXqgQxSqCk3pmvPUmVZ8t7LoPkqeSS1oQohDBKl0ka3OjBYrW/IJsQ8nIf
	 NMKeji1/lQm0mzn1/WyrCYytbamu+95daeWZm51KZqypOnBlu3DD5mwf+DpwkjEqoZnlv
	 K7eazEfrdJy/NKlcwHJvgaGrambTaPtJ3LQljSUIWaE7ZsxlOJCjCcK/bsIa8zAYu6KfF
	 J0dSNZg1MKiYkuoc5jP2EE0IYL92R4TyrbzAYdZOUqp4YZONMNI7Kgg5oTvjo+6pbUUJ4
	 8ndn1nYnsbgl+nvVqLgRW2FsiM1Lr+9tNP5phNf7AIvqTd8FKfqwYvzM3Z8G/JucPtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="MI8+/4wi";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kq0sSIhX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDACF606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDACF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MI8+/4wi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kq0sSIhX
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QXX52638261
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:58:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LJuEcqKJMz6lK1OMeDgkv7reSmE7oU7meJs0D0AUnHA=; b=MI8+/4wiQ+Cq2UGO
	Ox+Wjo7SwxQDIYmTytCPdXlr8eB8uQu96GcuCT7BIxeHjlgvTDt/dkz9sxQsnPwh
	TALS3+Ai8pnHYarAn9TU2TCLZp3LbCpUwBDu+ffgQy2yaU+VdZ9/OJQqvzs0gr0C
	n3bC3AKLUi528wYhuR4AVnMVvLeH5+KCp9z+8iFYdfqkTLIjzkQkPajgb31AjWjG
	gmPUgWxuY6a1+63C6PtSnhGlvDXe/9Pw/kn1YqwqS2J/xwzIaf6eo2JsI6K5PFsd
	E5P/RtW4T9y97X9do0G6+wU9i6/Cq6NzZ2d9aufQsv6UxlVlovZUxoDhx1bIE9v4
	UKf90g==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp8830t2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:58:13 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2edd25534afso19846445ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587892; x=1798192692; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LJuEcqKJMz6lK1OMeDgkv7reSmE7oU7meJs0D0AUnHA=;
        b=Kq0sSIhX1G8+L/X8kUodkRQVYzQZnUNIa3+WudQe80GQVJxD72DxPvRhLgD6686bHq
         D6TATB2dTz/rLA+3mE6F3YddgqcMHWtXRo1RTVrVnNAE7PcypBbN5YFUOT6WJbJZRjs5
         INGXfJx0ZAWM//tyfvAkxoZaKm0Z/b/X7SxcoUSGagiDC7qpvdK1ceSSTLSOMB9paT5a
         35eJSaaR/o8hmJc/4mhc+MYjZIMxfDiPxj4p7kMQ6mcs0d1iLtTMGLTd4cDrDHZkBXwI
         xoEjVHL4xR4AXtPltC0tZlwT9Y7s7j0fRb9DpD01RTDHOgHRczR/XW54r7allM5b+jo7
         cQkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587892; x=1798192692;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LJuEcqKJMz6lK1OMeDgkv7reSmE7oU7meJs0D0AUnHA=;
        b=KPb1M0Rj9neTHyBRjRQRSjpoLpVbZaLTUFAiTtS6yDtl0/5W1UrZ9tF6+3fT1HHBq0
         eVu24CimQu94z7KNy8xjIsmYWBfCLidnE5mU0cfejp3AnuGZXwkVS24Mbe1L/QlvFo1z
         pPvcvp7ONrnDPvzFcAn8P4PC7u7D1ocojNg98m3YvsTF8L2wjF2aNvz4TIi5mRZ7+Lp9
         sT99RNUqlO+eV0Oj8seotbcEwt6jfEw9mP/xgpCFlXjKi1LngBvW/FNnbBFW5iHEOaqC
         wQ+f9IbIZV9n2gtHRjLXja3hGVkVucpv39wuOxxSccfOxdqzU2zsX7G2jeAS/wHPfgmA
         WcdA==
X-Forwarded-Encrypted: i=1; AL+hErGdU+6MlCvJpkZWqg00nJz0B2hD7+DUvAkPVfah2DIwzcvUhxdnfl5sF/SkM/gEFjgOor+PqjX1C5sY0r4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS+/roGb6lkg+Zsq1h/+QjyMgdvCQBtqy3MffVeHmyiiFjpCAb
	XJYKA1x8HqVQEJwQ3qX8/Jj5RO2UhVeiMKOJIfZUJShswnYmvSxKH2jNWADcRclpVawSQaHdnKH
	TpH/5p0jaJG6ABhVUcQY2B9MfER1+7an2uTYsYM97IeVvvFNOEM2qu4vpEDkN2fT34bY=
X-Gm-Gg: AZFdTZfJSpymp6X1W5zBBtopFS8n5J7eWv10GpS40c32GTDijjhXA1BaLaOe9VgzI5r
	MpqJBtRzNnrAZliXgXBnryN1K8mjHRLUzSnEFSvt6T0nMVUvXyyC6DaT8mOHScefdYdn4JFyXoc
	XDWuAskPKWwj+AQ5tDUatu80eKDS/NxHrKhmBext6bjjF4xzBQ3l071X08wPjiu//qJ7ITNTipd
	T6+v0/pqCtvX/mNZI9oLi0C1aRFmWyHnU6fvLXab8Y5Bos4ON4iOQTJCMnYxQh9e5tGqZjTXbC/
	RGV5Lk4r/OfF1PMXYnFl2JclQP+mIzmW0GOHNT4XM0ijCrxGfjtKjxy5nzntu8owEcbOii4wb94
	wjjBRcWqqbq3PMqiCqvREB4IQcr1tHE7O95ZIW32lGMy1sqgXRXCkYgxIcg5bD63GJj6zQYcCyD
	q2RG2pHqVsGwHl4RjuTA==
X-Received: by 2002:a17:90b:180c:b0:3b9:5ed3:f549 with SMTP id 98e67ed59e1d1-3b96fad3d25mr3775301a91.5.1797587892290;
        Fri, 18 Dec 2026 01:58:12 -0800 (PST)
X-Received: by 2002:a17:90b:180c:b0:3b9:5ed3:f549 with SMTP id 98e67ed59e1d1-3b96fad3d25mr3775274a91.5.1797587891771;
        Fri, 18 Dec 2026 01:58:11 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4ccbsm20569323a91.8.2026.12.18.01.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:58:11 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:27:32 +0530
Subject: [PATCH v4 3/3] media: iris: Use firmware reported count for output
 buffers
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
Message-Id: <20261218-fix_dec_seek-v4-3-e05542fc5440@oss.qualcomm.com>
References: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
In-Reply-To: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, stable@vger.kernel.org,
        Shigeaki Asai <asai.6265@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587870; l=1594;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=VJsHY/r3qlt04oAJxoRVZR+Qq82SmRAqQm7MypxH+/E=;
 b=KwhxPtGRV4o0lXQ27phXzxA9j6OlHYm2PprBN7qFsTjFwv2hnN1bK5cL5MpnVIb9cfSeGZNNR
 Dn4FSYK/X7BCFaexpMZqb3eToik4U+Yr8+UPyFrV278/KshTOFyEHKD
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-ORIG-GUID: s2sWPN2HDeFCu9MI4AwwmLmEjLAG-Owj
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b2503b5 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ngQ_FiyG7nPeVDEeuhEA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX9yBb9Bnm0qal
 ueK4ocn6eVXwcOYEZXycyUk7gN2NJgInl4QkaMFIOPa7L0ygRHSgcIwTP10eGdPaJLg8iUmXRuF
 LKVnEGxO1KRmcWXFNGXzxcstkDhNQE/9dfUJzPWZ/3qfOaNAXT0MjWPRjKMvv1N5BzMfbAdHRfm
 VgLNwe0I0xKn73awE8lsO2WykL5s7dv7UDO+Zf7zflB3XbXbWSYXiT/kt+4J7dFePmtxRjLfXZi
 ON0qDFtdKZaGKNdjgzLxwH0H+MPf2434juxS/qYL+mX4DmynUbJau5foLIdSQYtWlvScBlNS3fj
 Idc+vHYsXbHoe8t7mHj9ZY9QpICMI3GYpm3jvFH0gG5yEEGuP6bD3sNhQlRiybKb39jIldL5yB3
 UTtCpWws9MtrMWHnDJCHTOvJD3yDYZ2yrA+0d7/f0mU2l2MU/xzm1+XGdaY79FSyiHJ0Eh7z1Et
 zDapSD1kisS6c0G3UOQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX4REDfGXD/9VD
 dZptT/ItWwmfG4ZHVp23NzwHLj2bp/glt2HV5XdnAKps6LyUBEa+XRNIye1tzaFwU2hh8kwi4N2
 8Kfj3p4ArFt5HT334bkmbg+4GY64/Rs=
X-Proofpoint-GUID: s2sWPN2HDeFCu9MI4AwwmLmEjLAG-Owj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

Once the firmware reports its minimum output buffer count, the driver
caps it at 4 for VP9 and AV1. The firmware reported count can be
greater than 4 after a seek. The driver then reports a lower minimum
output buffer count than the firmware needs, the firmware reports
insufficient output buffers and the seek fails.

Use the firmware reported minimum count without capping it.

Fixes: e1f5d32608ec ("media: iris: Add internal buffer calculation for HEVC and VP9 decoders")
Cc: stable@vger.kernel.org
Tested-by: Shigeaki Asai <asai.6265@gmail.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
index 574df1b8e62c..9845d18978c4 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
@@ -2374,14 +2374,8 @@ static int output_min_count(struct iris_inst *inst)
 	int output_min_count = 4;
 
 	/* fw_min_count > 0 indicates reconfig event has already arrived */
-	if (inst->fw_min_count) {
-		if (iris_split_mode_enabled(inst) &&
-		    (inst->codec == V4L2_PIX_FMT_VP9 ||
-		     inst->codec == V4L2_PIX_FMT_AV1))
-			return min_t(u32, 4, inst->fw_min_count);
-		else
-			return inst->fw_min_count;
-	}
+	if (inst->fw_min_count)
+		return inst->fw_min_count;
 
 	if (inst->codec == V4L2_PIX_FMT_VP9)
 		output_min_count = 9;

-- 
2.34.1

