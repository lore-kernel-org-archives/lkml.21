Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518293;
	b=pxHgv7SiBxxTx3VJlAGnRcUsvEIkKVJcvtq8OzWJ4rEsw3U/YWCwAVWvoAUIcx0SUodi
	 EggeNuAHdUq8Sxqd8hQkd0xMgGg923R/0Xy8bKEy4Xhc10vryd5TWAOKP9Yaiakaa5VY6
	 nhG7tt7FvwDVzfGv4ermE5QIpFwXSc9mBN0wXUyX2DCm99UwRcwmrK2zFwWrugrzlY9fi
	 tI5EX0zRX6wzY2YQW4xI87h0n73haNCoHizVMwECyQeJc02IPJQbaMR7ojta4zyrc9a29
	 D+QSHu1VjIUNBA2N7PUSXLpeNQ+C9394/3zCWnu4yc0ik3E15AkqxBLiRc9PzKiYaIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518293;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8KLnFjASOT4m8pRefdpc1S7mpwM55iILK1PaKDtIbxk=;
	b=YsdXIwgjNdUDUt/CwsuCM9QugrEANP6U6gyrILzGbKeDWSDGE1vMNEGXZRlLafHUAu6M
	 N4zQtPapVoNSRHkYFq+nYQyXbrKb2xwqjzXXws5BI+0h8fUX2Hp9RSRmKlE8Ds+6Gjj/w
	 D3TpiTIzjPVUEUKrw2dtoIlX9A5Dw+BcR6+YV3tFaS9xcn2dq8HNIw4EoaH5tNKv9f38m
	 yF/q9C0m0z5bTu5CbxrPOf+Os5ivODDBDsYFnuRmw1L39psAREoPkXjseBymFsUIJQCGd
	 rrO6PsXfgvQv6LSYICQuc8Qo41GvuA0JSQRvOgVg/3WSPn+6YjiCxpKu+4DY1yhWenA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FTwJn+rp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GaLALoSK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E89606A687
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48E89606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FTwJn+rp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GaLALoSK
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQwqv3290003
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:38:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=8KLnFjASOT4
	m8pRefdpc1S7mpwM55iILK1PaKDtIbxk=; b=FTwJn+rpu3cOoD73Jy0zyK4uYa2
	W3fZotlyF+cx/81dvbCBAGh+hrGn6mqZbZj6JiYzEhyNM6rqzTsxz8yTj6lrIpPG
	Osuapn/oJuFKIQSJdNT7qKkG/cTY0D7JgH7G+e/l6hx56Y9uOwkkD8OZiQFm5yC3
	CSyFsnvhFtEcxnBbeBM9dN0di6JEt6nus2kmz7xW6FL6uMKs8l6yi0yGXCi47IsW
	roaVmwUoHNXubuGhRYL+xspXo7lJCtbKV9s81i7cxV4h1t4KC39hhOnyjcWKDVUI
	Wf/ZO5nvuNyvkAS2/bDUTbNvDTfn9VZEGEtxm7mOpyuH78154wwphYgQoqQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhphj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:38:12 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5e0a8cdso578158c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797518292; x=1798123092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8KLnFjASOT4m8pRefdpc1S7mpwM55iILK1PaKDtIbxk=;
        b=GaLALoSKe5qXHLrxQ0brzeTDJ/afTSNukS6lFYMuJ39H1JlCD7r8dYhtWjit+Kl+7S
         7Y5Begcb2na8ZsuF4Msai3Bo90JBnbjn/Ko367+4YPYfwO20N0xeI4obhK6XG2SGCKUI
         F1mY3EAUbBYVn0zyPgPbxeQKI+dW+PKcRoSWYw0irFejyTcbGBL7dYDiL0L5whnHAt6s
         h1h89OcGJPRrmOn5SfpwSZuNcYdMMfMWkqygq9SroPsJt/bufBGoPwAI1pYR3IpQNISE
         Vb6jGs8DlOZwRJM3dnDzzvunt9NrvNQya5+wzMgtnsoOssRVgLxJMrZNB3h3uVaI5jrR
         z4iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518292; x=1798123092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8KLnFjASOT4m8pRefdpc1S7mpwM55iILK1PaKDtIbxk=;
        b=Qrm5yAUWwn4M+kxMJnULlhFkHJq6BIpt7igPmWN7l/AAgbVC1p68x8AAtRO6GnutkF
         SMBEs4XFUe3Kr19rU9f+B+Hos+kmf00T2pcI7h5Rw3EWkriFBGu+PCrIvyiN8sayRIOh
         zRBVqBkzdjWX08y7AqWB1IxviaPyb8kr1jDc03YA9DN4TIeZHnIsrJS5UZGGbSuUzUr6
         szCDTonAWe8xNb813R3253lALiXpFT8+18vzyBxlLN5RdLvwM9d1+Vulv8gvFAW043EF
         50GCTlWq6AvLYQh/xsU8z0LVrZZu135Y+pvcGcUIadq0+qvXJytyT+uHnGZMQp+o+wii
         PKMQ==
X-Forwarded-Encrypted: i=1; AL+hErE07hp/kJW2c9CJKLwYgETtUe+l4OX6SmY0Il8lp23TTff04MLQkZatV2drqVu2Uf0EdE2dxfgehwuLDAE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFa28AcdbX4sHE6GDmqJA2BFWMyfRu7GpFQBputzZ7yZb+UcU2G
	gb4yPRVq9anOn9YV/HiXWZHkr5XDWxJKCg1JEN2RoR9F3HfVptps8yUDL849rKYTH9EEGGZzVbQ
	Bk8lFulmxj25Dwr5Fd6oD9RYP8weHqX9Conw1NHihNdHLLsTm5sRLqgW/wl5RIiOBJ2ZTclYzbh
	vDN9n1
X-Gm-Gg: AZFdTZd0Ml2dXdsWNTv94dHkwQiEx/DAZ3+ajdc99NfIhqRdFR5SuehiiPiAxXISlGJ
	R8oxNCXb5xm9OgxovsVWuohsA+VEvYZAb+lf2mGMWlABk5LmDGmR+0TiwmyXLH+BIRhsYZQ7G/p
	hvpwtgK2Q2Q16kx07v0WcqDAzAPiiVC/01lQkNxgUKxZtQO2EeXWLDcipCK6aAMtuKJDE36Awj/
	DXG4m6TKQ8gwjgoqL1J7NW6IPo9BqqYbYgQ8HAPHfhi2b7OXyE6w1JtVUTVExnJN/08ob4kLRJj
	0b9vfAFBa9GD9fMs7+cuYJVpAUg/nWs/hr76ji/36PB8ktWyKE0ij9vsuQqTdI6o/sPlyn0xhH5
	CuS/qbxYcHdZRiHTiMmaZkmEOxErUqENnfwLKE9ucVluleBdNc7Xp1uMG9C3zOZ+R4mDAt/L0J4
	k1K6HYwkfdaAUf922XyGoWXeuDH+xbgZ1irJ4=
X-Received: by 2002:a05:701a:6987:20b0:1b6:2693:9d1d with SMTP id a92af1059eb24-1bc09e4874emr1676190c88.29.1797518291605;
        Thu, 17 Dec 2026 06:38:11 -0800 (PST)
X-Received: by 2002:a05:701a:6987:20b0:1b6:2693:9d1d with SMTP id a92af1059eb24-1bc09e4874emr1676159c88.29.1797518290926;
        Thu, 17 Dec 2026 06:38:10 -0800 (PST)
Received: from hu-jinlmao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841be541sm18094635c88.10.2026.12.17.06.38.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:38:10 -0800 (PST)
From: Jinlong Mao <jinlong.mao@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Cc: Yingchao Deng <yingchao.deng@oss.qualcomm.com>,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        jinlong.mao@oss.qualcomm.com
Subject: [PATCH v11 4/5] coresight: cti: expose banked sysfs registers for Qualcomm extended CTI
Date: Thu, 17 Dec 2026 06:37:56 -0800
Message-Id: <20261217143757.1367045-5-jinlong.mao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
References: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23f3d4 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=7CQSdrXTAAAA:8 a=yoa6GI8vE20v00mW0vsA:9 a=vBUdepa8ALXHeOFLBtFW:22
 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfX28YlxokXQTNy
 D/sOnD/cMY5QJ/xiCNcBFyptlF1DDFHW4X698zNl8L3SbxEIGE4Oh8g46OTfWu6n44iyGmiei0y
 +EqnR7ePivKio4ew6OZd8OLvjKlJcZM=
X-Proofpoint-ORIG-GUID: mFKdVe4x6FplX6xMaM4v1L7HY3QPfjry
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfX8Ki8BKpyqoKo
 zgFyBEAsKlohKdeDNnpz4TA++rQ8Te9MmxIgLFCN5KxRl4ohCUWdhylrnXgHLziRFXxxxVj2x3J
 DyhmAyZz7tF21kHo08NOHD5uv5BUGpuAAeef9sbMmt4rRDOhzDy3PYAK3CfyVUeHuAsO2zwlKUv
 XgT0toARMK2JbuOvxwQ+P++KEYPzrE7WwQMTUMuSL+cb2xF7/9DO3DYS0PQeL5jemAxgX3m+QHd
 MJN98Afz5n+qpno2mvUuFCNwHH1hkHHJbOOYdnJjX2EY7WF+lDofZiTKLMtPDOyC8ylx3JzaVcg
 r47pZeLNmZdhOij4okNLcmdbjpMJL16b8YAD3fzdDofp+oa19vIvOhqZ/ARps/LapOyxHWey1LU
 uhHX4YA0lVBLV+C8qYW0sWo3HyJEl9wg+2FYWZoEz32gR0uCQrvwEge9du7gIlVl06COhdK5+uM
 Ehv2ey+t1Ej1hFNT15g==
X-Proofpoint-GUID: mFKdVe4x6FplX6xMaM4v1L7HY3QPfjry
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1011 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170058

From: Yingchao Deng <yingchao.deng@oss.qualcomm.com>

Qualcomm extended CTI implements banked trigger status and integration
registers, where each bank covers 32 triggers. Multiple instances of
these registers are required to expose the full trigger space.

Add coresight_cti_reg_index(), coresight_cti_reg_rw_index(), and
coresight_cti_reg_wo_index() macros that carry the bank index in the
cs_off_attribute.index field, keeping the base offset and index
separate rather than encoding them together.

Add static sysfs entries for the banked CTI registers and control
their visibility based on the underlying hardware configuration.
Visibility is determined by comparing the attribute's index against
the number of banks implied by nr_trig_max (32 triggers per bank).
Registers beyond the hardware capacity are hidden, preserving the
existing ABI on standard ARM CTIs while exposing the full register
set on Qualcomm CTIs.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: Yingchao Deng <yingchao.deng@oss.qualcomm.com>
Signed-off-by: Mao Jinlong <jinlong.mao@oss.qualcomm.com>
---
 .../hwtracing/coresight/coresight-cti-sysfs.c | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-cti-sysfs.c b/drivers/hwtracing/coresight/coresight-cti-sysfs.c
index 8616c200dce0..ec171604b07d 100644
--- a/drivers/hwtracing/coresight/coresight-cti-sysfs.c
+++ b/drivers/hwtracing/coresight/coresight-cti-sysfs.c
@@ -207,6 +207,15 @@ static __maybe_unused ssize_t coresight_cti_reg_store(struct device *dev,
 	   }								\
 	})[0].attr.attr)
 
+#define coresight_cti_reg_index(name, offset, idx)			\
+	(&((struct cs_off_attribute[]) {				\
+	   {								\
+		__ATTR(name, 0444, coresight_cti_reg_show, NULL),	\
+		offset,							\
+		idx							\
+	   }								\
+	})[0].attr.attr)
+
 #define coresight_cti_reg_rw(name, offset)				\
 	(&((struct cs_off_attribute[]) {				\
 	   {								\
@@ -217,6 +226,16 @@ static __maybe_unused ssize_t coresight_cti_reg_store(struct device *dev,
 	   }								\
 	})[0].attr.attr)
 
+#define coresight_cti_reg_rw_index(name, offset, idx)			\
+	(&((struct cs_off_attribute[]) {				\
+	   {								\
+		__ATTR(name, 0644, coresight_cti_reg_show,		\
+		       coresight_cti_reg_store),			\
+		offset,							\
+		idx							\
+	   }								\
+	})[0].attr.attr)
+
 #define coresight_cti_reg_wo(name, offset)				\
 	(&((struct cs_off_attribute[]) {				\
 	   {								\
@@ -226,6 +245,15 @@ static __maybe_unused ssize_t coresight_cti_reg_store(struct device *dev,
 	   }								\
 	})[0].attr.attr)
 
+#define coresight_cti_reg_wo_index(name, offset, idx)			\
+	(&((struct cs_off_attribute[]) {				\
+	   {								\
+		__ATTR(name, 0200, NULL, coresight_cti_reg_store),	\
+		offset,							\
+		idx							\
+	   }								\
+	})[0].attr.attr)
+
 /* coresight management registers */
 static struct attribute *coresight_cti_mgmt_attrs[] = {
 	coresight_cti_reg(devaff0, CTIDEVAFF0),
@@ -515,18 +543,36 @@ static struct attribute *coresight_cti_regs_attrs[] = {
 	&dev_attr_appclear.attr,
 	&dev_attr_apppulse.attr,
 	coresight_cti_reg(triginstatus, CTITRIGINSTATUS),
+	coresight_cti_reg_index(triginstatus1, CTITRIGINSTATUS, 1),
+	coresight_cti_reg_index(triginstatus2, CTITRIGINSTATUS, 2),
+	coresight_cti_reg_index(triginstatus3, CTITRIGINSTATUS, 3),
 	coresight_cti_reg(trigoutstatus, CTITRIGOUTSTATUS),
+	coresight_cti_reg_index(trigoutstatus1, CTITRIGOUTSTATUS, 1),
+	coresight_cti_reg_index(trigoutstatus2, CTITRIGOUTSTATUS, 2),
+	coresight_cti_reg_index(trigoutstatus3, CTITRIGOUTSTATUS, 3),
 	coresight_cti_reg(chinstatus, CTICHINSTATUS),
 	coresight_cti_reg(choutstatus, CTICHOUTSTATUS),
 #ifdef CONFIG_CORESIGHT_CTI_INTEGRATION_REGS
 	coresight_cti_reg_rw(itctrl, CORESIGHT_ITCTRL),
 	coresight_cti_reg(ittrigin, ITTRIGIN),
+	coresight_cti_reg_index(ittrigin1, ITTRIGIN, 1),
+	coresight_cti_reg_index(ittrigin2, ITTRIGIN, 2),
+	coresight_cti_reg_index(ittrigin3, ITTRIGIN, 3),
 	coresight_cti_reg(itchin, ITCHIN),
 	coresight_cti_reg_rw(ittrigout, ITTRIGOUT),
+	coresight_cti_reg_rw_index(ittrigout1, ITTRIGOUT, 1),
+	coresight_cti_reg_rw_index(ittrigout2, ITTRIGOUT, 2),
+	coresight_cti_reg_rw_index(ittrigout3, ITTRIGOUT, 3),
 	coresight_cti_reg_rw(itchout, ITCHOUT),
 	coresight_cti_reg(itchoutack, ITCHOUTACK),
 	coresight_cti_reg(ittrigoutack, ITTRIGOUTACK),
+	coresight_cti_reg_index(ittrigoutack1, ITTRIGOUTACK, 1),
+	coresight_cti_reg_index(ittrigoutack2, ITTRIGOUTACK, 2),
+	coresight_cti_reg_index(ittrigoutack3, ITTRIGOUTACK, 3),
 	coresight_cti_reg_wo(ittriginack, ITTRIGINACK),
+	coresight_cti_reg_wo_index(ittriginack1, ITTRIGINACK, 1),
+	coresight_cti_reg_wo_index(ittriginack2, ITTRIGINACK, 2),
+	coresight_cti_reg_wo_index(ittriginack3, ITTRIGINACK, 3),
 	coresight_cti_reg_wo(itchinack, ITCHINACK),
 #endif
 	NULL,
@@ -537,10 +583,22 @@ static umode_t coresight_cti_regs_is_visible(struct kobject *kobj,
 {
 	struct device *dev = kobj_to_dev(kobj);
 	struct cti_drvdata *drvdata = dev_get_drvdata(dev->parent);
+	struct device_attribute *dev_attr;
+	struct cs_off_attribute *cti_attr;
+	int max_bank;
 
 	if (attr == &dev_attr_asicctl.attr && !drvdata->config.asicctl_impl)
 		return 0;
 
+	dev_attr = container_of(attr, struct device_attribute, attr);
+	if (dev_attr->show == coresight_cti_reg_show ||
+	    dev_attr->store == coresight_cti_reg_store) {
+		cti_attr = container_of(dev_attr, struct cs_off_attribute, attr);
+		max_bank = DIV_ROUND_UP(drvdata->config.nr_trig_max, 32);
+		if (cti_attr->index >= max_bank)
+			return 0;
+	}
+
 	return attr->mode;
 }
 
-- 
2.43.0

