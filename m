Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727966;
	b=zNhyDDWe1FccwRLuKVxniRZz6ISpwvK6042tNuM+qGP4HESCeGgMG5nYP0I5JtFSTa42
	 o2QfBijqRsuVwWhsblRA0u/WdMfNaKOuNG7EnpFzgv52JvOLOAg5O0SMa8JPAs3eXDf48
	 pvbNex1wPIoQUs7kzUmgqqswh7CCwQgzesiB9irOanIQbp7tRZm7qBG8JQ0cTeDrTqDKW
	 naX2dEI0wQaoP9cfhNzgUe4MOpfLP5aTC2y3yWNOVZFceY9AIVBjc3viPbaf0KJ0NCSc9
	 rqH3ZSazZblKbntWyu0S45Eo/pvDbvXlukMoav2wMy8he1+238yMcR4l4kSzOvKD9gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727966;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5yN7JlKEM9cnFaeKO/jhkuPdxcnNYYBSIyvZ0mGK0Tg=;
	b=z2+8y7Gpx+mVjLStYhQXhvraxcJCa4VE/SEFWnxt0/LXWhdvbBsRJliZbvpr+OLSep9f
	 n6o3NnioTy9OQOQHI39XCK1ab9CygSzuJyHJGeo0Lb9aZQ4+M3T7Eiscpntw9P39wfS4J
	 9i67Hn9SAYzjm0fCza5eHXhUClUWP10RVD4bRi3PkkB7QbUvHjMaNTdei8NTEqNdS8AY9
	 fn1p8+p1Pnzu1+TUJD4Mo0AthTH21AqPogus8v+Pwck7OW3pGBbRpnYBPFjKq3FKsvSzu
	 OXRqvRTtYhWQ7orfavKyHvYn0I8Y9jvnwxt0c5pgCYC7F7TbyRhfCmFNSKgYdV8LTxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KiRJq734;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LbgUBE4l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1435606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1435606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KiRJq734;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LbgUBE4l
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88R7VA2100562
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:06:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5yN7JlKEM9cnFaeKO/jhkuPdxcnNYYBSIyvZ0mGK0Tg=; b=KiRJq734tJPJzYzA
	ERV29vgZXxFFnv4rgazIWf3awexyFE6DrWF1iOK2iI0qH7p8FccVW0lEO/vI/iie
	WtUznULlM46obHZn9/HM3I2LW+KB2ZDT3nF7DCQONO0prCYfYi+UGMjYagak4scV
	/PxeGcNKb7Zwg8Xs3DH40ZW9RFAWgxgFfWZ9lw3G1ykbmwgAkFqZGbn2t8N3Q8WM
	Ii5yvNTL9wP4choxd5kLCNaPLDYpMcSF7DrPI0FdTgoLRuIPY4wzpkWzlll1elql
	c/3HS2M/+Xikc9rAILAe3Rm7e3ojBDGYWTE7IAKufTDUxy/QEA9ZvpG/NVjg7Cc0
	PTeSEA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4ghvj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:06:04 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495dd0f07eso894123085a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727964; x=1797332764; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5yN7JlKEM9cnFaeKO/jhkuPdxcnNYYBSIyvZ0mGK0Tg=;
        b=LbgUBE4l7a8B6/uYcnowQB8sGN9K5gja/u0X2oQLtj7H4MOXayo39F/QMKzJU27Tsk
         o2fm0l3K0GNfGrUC9YSqNgDp+EKInjngKfV/kM3Ulmz/GTUG1P5Y6Pm8u3dXr9uwfqKn
         f4kE8LCOcfnV9moicwQPKo7SNm9J9kVwz1vQqYbCX65w+Tl8UQ+61hGAfYoOY0YlBJAS
         azkkpA/PnXsm/fdRRG2yDTEVWc7STsr931T4sWd4C5Fznfkan3n0WyDF3pQIsGcWlDXg
         PoILrh4ai6cHcT82kjr/tDO+IouwVOj93u2o0Cluqv5pIRENdsF0ayTRjHK5fkFr1NvP
         /7aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727964; x=1797332764;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5yN7JlKEM9cnFaeKO/jhkuPdxcnNYYBSIyvZ0mGK0Tg=;
        b=Mi3Y5q/V43sgqh6DRsR0UxcnfwqnRa5DOvpVHVx7zLzrt2peBObxtCleCOz05CXijO
         6p0lZy4RzglTZtYKV1CVAwvznuxBCAjh105/YwyJ0lCqhv1nN2YaPzHMQzYpbb8KUN1F
         S2g5WDR8nL0X3abMtHnwcPFZByRT+ytuURNV/C6eTgX0sgCvBKS+sbkeVkJOXlwaMTDM
         rDnGydgQmfDhe2JgdwVhp5u2MXbNIaH6DOz8873JSYIvPoyFab530J39m/GBi02kd91S
         Em/vVcRn3NTAoJwoNiv17SvIBh+tynn/Oi0LjCgM7IDjdmK1Q1qS9wEkmQpA2Zt1CDa2
         6qUg==
X-Forwarded-Encrypted: i=1; AL+hErG3Dz3CDT6Io7KeSwMV2dt3USLPHebHMrvIzHWUfEKKAvZ9kbvnDUDMXHqnt9xMQbIYRN0LG+CnIEuilzE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4hbRDRp6RdaXMUKTfLKEVnPKR/Mg/LjeAVDgfSFMW0XJ8sSA0
	z2VWB2b7z2ibgJwb2Yn7cnkw2nkTzXfitdSdRurIIXUKlN+XG8rN/CLnyQkzxcHY6t6fJcozEG7
	A3unNQHOGRjsY66Bov714mE78UNOd7NHmpqMIQCMBLgXng2WHQVSTpesXsr6hWmyOQVI/n06Gfk
	U=
X-Gm-Gg: AZFdTZf05isGGgJ2ro93FDoXXMUSTby9nreMaNt3Xd1Rp016NZ5w3xxmWXQsjURL3rK
	RkL+cnjbwhgwvtFJfil9rmCbUnkyEl92J7UQIBD+pLfMmw5q5Ihkg08CBp4y9cbW9lQeXzL8v5S
	di38fGH2CfPKK00StGXnH654fJ1Q+acNZJm6fNM6jHf/l6JyiwoXPengr9BfSuGibi5p+6Or3In
	F4u/HG8GKWw5U7rEKivXPQ6Qn6mGcatvB8f+vdo9BWEamIJfJC5EUYb6mA0yKQ8bAgMtP/An6bG
	m3ufHfyAxJXFbOgA+SDsc5DuwuD1VpnVi/6uXHxqZ9eHhH+Q/TpszZbM3GqKnMd21PgKfmpC3V6
	+fS/IDxIzdp5wN1PltRUIZKbj+bL0R1HilI4Ro1Oye5XDY7nMBUz2QN8cwHJXv4NyDyOIqAgXjj
	krM6CFd1cvHaOSw3FQnAvZVQbPVEOx5OlL+tny
X-Received: by 2002:a05:620a:27cd:b0:945:d148:657a with SMTP id af79cd13be357-94a827b94a8mr1808254085a.24.1796727963628;
        Tue, 08 Dec 2026 03:06:03 -0800 (PST)
X-Received: by 2002:a05:620a:27cd:b0:945:d148:657a with SMTP id af79cd13be357-94a827b94a8mr1808248585a.24.1796727962990;
        Tue, 08 Dec 2026 03:06:02 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:06:02 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:28 +0800
Subject: [PATCH v10 04/31] drm/msm/dp: no need to update tu calculation for
 mst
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
Message-Id: <20261208-msm-dp-mst-v10-4-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Abhinav Kumar <quic_abhinavk@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=1017;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=zeYqraYz1Mqiupm5jgKbh3++i3O+2GWKkid5Y8MuO6s=;
 b=QUUM6mpHu2eESKXvaLhIxC1MRbZrd0KVhhB9oU+Mf7mfJNY9qRd7t42cDO/xXRpIcOhR5oSH3
 ISbk+VevH5PBslDepUSVhyc3q2l5MdJmjy+eVXGQi5MXgxUjkwc56rx
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX/+9yyuy+i4Xo
 mijCS1S9f5nR0m9TXMrQJJaE/sEhxGiAYpr4Pb0uq6D7kFc1e6z9JXG/nC5RymuzRTS7dp5G3J9
 jdF6vdddSoSLF1xRiTB1iFpQNF2pYSo=
X-Proofpoint-ORIG-GUID: HS-BodgO7zjRnMWjwlTHFi-iuVScYHS7
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17e49c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=Hn_uEZNTG89lqFF_qI8A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: HS-BodgO7zjRnMWjwlTHFi-iuVScYHS7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX59wb5YJ+6j+w
 Y9Ia3re50Jj6ZiyF2Ogn6X3CEVyLjbeBp+BI/klJFDOX/d1QeCvGc+A2zU3RkYTMsO/kjHEWXcY
 8NYnKJW86zRChUwcxDurtWbT9305HQN0mpJSNhZ5jCdGYq2M4bFKVXJqVB3VGauw2Tz0aYuziTq
 pvkxN5Qx2OBdp3UK/h+MVl2Tphr6L168Vq8fp4ntY1U8EQ17LJ9i2/LtUtBknC2Qu9XYY3TRH8j
 QB73RvCQncLBCA/VzT9/cnjzrIqP4K7Po5utMoSrBtW03qMGOfcg82ir0qXhthvSpn6pRdjW4hm
 cfwblJlhA9iYGx9qmuS5q2KVyK6f7E4Wa12o5UMK8TsCiZ6ZqIuvoo+2gCeYcBQ3dV1KBdOrMUF
 CrRQsaTWvmSd93ClPrYrr5D7/QxL2wlKgECaIb/22ZqHj++FRAH396LiABuP4BC47nadCi6KJmS
 lmzLaSzAAMZGhdiax3Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

DP stream is transmitted in transfer units only for SST
case, there is no need to calculate and program TU parameters
for MST case. Skip the TU programming for MST cases.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 9b8332c16f3f..9946d48b0ddf 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2712,7 +2712,8 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	msm_dp_panel_clear_dsc_dto(panel);
 
-	msm_dp_ctrl_setup_tr_unit(ctrl, panel);
+	if (!ctrl->mst_mode)
+		msm_dp_ctrl_setup_tr_unit(ctrl, panel);
 
 	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
 

-- 
2.43.0

