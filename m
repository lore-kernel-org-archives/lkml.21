Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655640;
	b=ezeDCb2y8BQZ+I9inH/QexCVWLopwX3CPuwnKi5gSlglIJTrsUi3vJt0fNruc81iawud
	 /t6ZpKDEgjowWo8GPDAqaJ8epWPeMeyFGrPMzfI6X9vkZScxBUOpHqWEqXrZXTOaRhB/i
	 ReeJz4b65nITOCRDb6xxSBfv+ztnyG/Ig0IThx9woe6vf4Mtun74NAhNnvaTtt6MtN2dy
	 KXXh5USih40pbjKvF4wr7276IOCpG4w3VfcIzUUAJ5Wt2/6GpsofDhk65E1H/nZHjEnJk
	 RLAPec6DLjtt4eef9tZbQjjEws5ewYU1301v9hkrpGgiVDkg+j/03SnmaQQE8ChJDuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655640;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=;
	b=SB6alCF5jKnIArGeeIRTqGPQ3Sa4cH8j3bbB1BK/9NEEpuiKMXhZfhBPCQuiAqgIdx2H
	 TvQqWmFzYVpfd2SDylRJNxbET48czV1GLuuOD5NXA5riW41Kz82whdhlpQ0xFtWUTJ2fz
	 +cfvwIXUiJ+lFd3WqSUoleOM0cpfrbzNYsUKq5q4teeBF8Jv87pXcgUCs/3Gj3M7LWd1A
	 1HGksTKGRxe3cnJhw0ZZdpXUNvm9Zh/2c3fVWCW3xDrFZTEdxA3IrcJ/4QaQB7ZsrmsH0
	 e4+7GnnC0MVDec5t9pAISNgeI5q5JUQzjh8zcjYgmSRuOCzfUl8bxYTVmj0OAGOnXDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cg1/9W2t";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OKhMxznG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E34E4606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E34E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cg1/9W2t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OKhMxznG
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIR16W4101166
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:33:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=; b=cg1/9W2tOJHxzCbh
	T3UZb+vUaw8PhmqZJq5bESfkKQ0ogQPFt64c+a/ph37ia5vQZmXRpa3s51TNeNdv
	6LpaU0/zeRx+H70BvfO3FKehfOb7QJ8S6CVXpJ+HyzU1maNXwWIZlLTU7ZxpRVvR
	BD7pjWMldeT9GbZf5HdYvNeFkFMkBPDRb3BU6j1bcdT3NluvSPh/pigYrlKH7FHu
	+Bma2nIAbxHW+tbvIgKxF0+5aFRWtZbcxZC/B5sil0uOTAcegfCZDSd9my3e5+6s
	SQv7oK/jaA4NyPgfa04nVebgRc3RU2GSt+IH8ekqWLPQN8CdMCGDnszvC0haWJca
	l5CCow==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1rmvu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:33:58 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7a4f1caddso39489795ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798655638; x=1799260438; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=;
        b=OKhMxznGWOiE7vXim8lQ54kLNsxyz0SjBUAKWa/9MFgC33/EO6RfTm4hkIaoVcfC2t
         dOhpPoIz/g/0IdtkZo8c9gchRT7kcuTVKXmE6RDWoze8Spm87WINyb7XSorb4sa7dWU1
         jCCKoqHwetLHmVByskTvISfDdSotdyThywbgGze4wLHQtdjpIFeEH5TfGX25oiiW6h6X
         WNrMbiM1j6fHUTK6Q6lu2jLpZpd4OtEPRPfXeiKJFoB+r2gWfkn2N0sL1oKw6x/OCwEm
         YDJzeKMR/UqTIsghU5Oe6pkLus3g8FEnaKL71tfI6de75ldx/4yw4AoLs5TP87GnrfBs
         VBPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655638; x=1799260438;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=;
        b=h3jBp5HHs8hlRIG5mfbSV+zJvFsjh2B4CnrgGtGcQpiHnM4vut8PLKZTrWqWzgSCrO
         oeE1/dkfWOB0lnxBuWRdIGrzYeliKfsGkFvKs2lZjGXJKyoJDChMsLmb8nAcj89uYjU3
         9N3iu1V2OyGwWXdPqliYHhyW4MtZ7UY5h4vLOmj5AFLtSlgFiR4DgP91JHyyWnRvFzxj
         i2BMrDIjgp4lBP6O3IM54m8xa4B+NRiagVMm42xTnilDKN32vvDx+AjW4q2yA09D5gza
         2szxywpAi7I5wQEEtxNREci18TmUUZ5V8lj/H0dAgos0yv3ZRvM7zC8l3rfoNvhuLbRE
         0UcQ==
X-Forwarded-Encrypted: i=1; AL+hErGAesQi5CKwHq2MYKYkhz019jzH9no9y1AJkKFvVe0kg6HpPoMmAz7Snf5KQrrV4/IfLR7YZLXO7d9HwFw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbTtBK47/deAP7KOjr0L60sRh3vRivWR0rFs7fbU/Ni6kyOaMy
	sk7xU62A2VV1okBUri6cbUxxFa6RPUZv190xxT7diw+BVNsJ2ETl7MJqlZgfZ5u6mTJFGIlv9fo
	eGkrg1WsFjz9J9b1WFhHOf9TzzD5DJJpf3PM13h8k+NhanFdi8Kqmy7U+hj+4NnWAe1Y=
X-Gm-Gg: AZFdTZe5Us/z2WQEWBk2RHHfgQHeqV9iBbBRZiv9iCAyf5F2vIH/AibQgPhuWFzuzQu
	UyMAuqr+EA2HibT6Ibsx5H3OKTsOod+nuenszVE4mFMXN4TjEb9g/eEZNGN5Ykos5i9Wcv2IB1J
	azpv+uVSEK1ALR4w8abrVwEzIpe3RjCdoMbi6L+wP6hHsxBeUdBCLJGbxZ/YwSGg0viK0p+yliC
	mgG1jneA78/tvHtixpNLcxMDFZ5uNfi42kOZCXf217ILF+IbDdmqYkkOt7uIXHbdL6fREQ9Z/4w
	xA7jgQ22HqSdhvj+f+tTdzIXua2slnOVQNIa2eMa5BebXofzPEA3u0PH/4bjq0caIm51FgDSg9o
	bgMkSh56SqGc9BxGtibZJwjdiI3HktYCOgqgLtns8YjX+UU/MBS0XuXOSLSyWaoguuUurb4WX7w
	czgWP3hAF+HTaGa2V0lW5e
X-Received: by 2002:a17:903:ac7:b0:2f5:7bd4:c728 with SMTP id d9443c01a7336-2f772387711mr205812165ad.61.1798655637899;
        Wed, 30 Dec 2026 10:33:57 -0800 (PST)
X-Received: by 2002:a17:903:ac7:b0:2f5:7bd4:c728 with SMTP id d9443c01a7336-2f772387711mr205811965ad.61.1798655637410;
        Wed, 30 Dec 2026 10:33:57 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.33.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:33:57 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:38 +0530
Subject: [PATCH v3 02/15] drm/msm/dp: read the sink FEC capability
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
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-2-3fb43c2cd6d8@oss.qualcomm.com>
References: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
In-Reply-To: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>
Cc: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=1817;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=+rdDPymy6XVa6NZeP6aTym35v+Fy656CwV8rgZnIiYE=;
 b=1PNMUp/4ROfB6lLYOexA9fb8/UsYW+k2W20DnpMkajqaQwxKuuWQXLAKhG8yKMNsZ4xopFfye
 TSvL1LmssczCTX7Yzy7wRk3DU/3GmiP4QY30Ctk7dzn0+wrrY1FCmla
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-GUID: 8YV4RkwDG39BW1aD3zHnPM30yoa_2U6l
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b354e96 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=Eivfrg3jw7WDYLyS7HMA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX3voS057mDHpG
 GFZcSMc90RumCBxH1qpu5C3ejYttCtK5kA4ObLwFD/7GsbHu0DbzZN0ohNBiExXrwIdafivje3/
 PLQZYtSZrjj5DE02NM1ofD7RS5MYpKDbeAud0PMye3I2DeVAwv0qEQGm8hzolzEnBlt8gveAFgC
 38yMMiYKB3a+U8YdjCm4SIXpPeP1CvdI/cKrgWr/D7sNhuuJiMJfPrymIs/HvcT65CKSXDDe6mE
 MK/99sormkl/v2hefCk5zE4OED2ES2Q7NurkFtJONUedMBe6Ej/+1KXdY4RtIpnfJiTJP/tAC+4
 6oRI+1cay8z0nk56FmXwM207At8bV6O8nw/5E8QS81Pi+rHIc/eXUR3mYkXwi9ICKAtDmI1uplI
 JFvDaJ7ilcn4zWk8Wym8qoOpvaNVhqu101JiqB0nrpkLfDwifMeok2QVhr2Qzb8mm36rYCy+xiW
 gRghMMWrhrSCZEsU28A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfXzYhBxPv4uDwx
 vEzxl1yHfkdHqhfGUYi2sGD49k979Wlmc23EPE0vRI3QY436NieZeLmRMhjv79047kMRib78lLL
 7qprbmxH5FupzPv0wlvTfsTVGfWPM7o=
X-Proofpoint-ORIG-GUID: 8YV4RkwDG39BW1aD3zHnPM30yoa_2U6l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300071

From: Kuogee Hsieh <quic_khsieh@quicinc.com>

FEC is pre-requirement of DSC. Therefore FEC has to be enabled
before DSC enabled.

Read the sink's FEC capability DPCD and cache it in the DP panel
state so later DSC/FEC sequencing can check whether the sink supports
FEC.

Signed-off-by: Kuogee Hsieh <quic_khsieh@quicinc.com>
Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_panel.c | 10 ++++++++++
 drivers/gpu/drm/msm/dp/dp_panel.h |  1 +
 2 files changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index 260deb56a3ea..9205a5a59ee9 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -195,6 +195,16 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 
 	link = panel->link;
 	link->vsc_sdp_supported = drm_dp_vsc_sdp_supported(panel->aux, dpcd);
+	msm_dp_panel->fec_capability = 0;
+	if (dpcd[DP_DPCD_REV] >= DP_DPCD_REV_14) {
+		u8 fec_capability;
+
+		if (!drm_dp_dpcd_read_byte(panel->aux, DP_FEC_CAPABILITY,
+					   &fec_capability))
+			msm_dp_panel->fec_capability = fec_capability;
+		else
+			drm_dbg_dp(panel->drm_dev, "Failed to read FEC capability\n");
+	}
 	link_info = &link->link_caps;
 	memset(link_info, 0, sizeof(*link_info));
 	link_info->revision = dpcd[DP_DPCD_REV];
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index 7cb9eaeb34c7..365159feb3af 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -46,6 +46,7 @@ struct msm_dp_panel {
 	/* dpcd raw data */
 	u8 dpcd[DP_RECEIVER_CAP_SIZE];
 	u8 downstream_ports[DP_MAX_DOWNSTREAM_PORTS];
+	u8 fec_capability;
 
 	struct drm_connector *connector;
 	struct msm_dp_display_mode msm_dp_mode;

-- 
2.34.1

