Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157513;
	b=jzmZSOGdIz2+i3xGNcNVl+OzI0kvWFLP1tIobXUC+LWV9ev8qw1Kog15sarGqPrWFPi2
	 5CeQEAjUSSmvwUfc6TsAVX2FpJQ93iiihAnTADKtCxAmzS6iyaFCEOKZDK8oTWDHKtrGx
	 Zz822NPEYkTmYZbeMyW4lP2XbGqRRJ2C1QfHC3/2in9mTukELRzX5JzbwWzJmBl6Lv23U
	 Do0lo6/kqXdRrNPYtGbJMxfsFsQH7CqW9uhreRULC2pyX/O75GmajFAoq9v+5y5558vf6
	 WEd/SNEG19QuzB8j8Sn6rtv6Qr3k1j6miwYWkwNw7bfgfgB+6yoGoJHCNZTe4SzYgzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=z3FN2Xgt45P4CU+bLcT07wKIx0CxR/pBkEa6Obn4fhk=;
	b=14lFCbvfcvhA95lnjxZF7g3x4FPWnaDB1pC7NvlKBXfNjjqkEZVajZlsd5rpkeBTFIww
	 ON1E2noWf8GjPAt25A5xrp8jBlBcLuNDT5FbjdOPf339QETQoNQqtwMs2ASYZ7rOuPwqo
	 Gte23LCAupe7YQdbbNm4h6PQGk6iRGgSHHQYOje2nFRKBxHn5YUEmgW29VH4lvel9Pho/
	 K5oDixw8O6Gjx0GNxGRVHB/hp4+Y9roFy8e7XZfC0fLxZzoghWfqsCx3Lk/ct6N340pyo
	 +52MSa9bEVe0RjIQCzYp4sAluCRRkxUke0bEw5wquWd0OT5nO3GDc5met7UO/TR2INg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cngAhkgN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jrL9UZLp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEF4606A334
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAEF4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cngAhkgN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jrL9UZLp
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOKlJ1R2277465
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:11:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	z3FN2Xgt45P4CU+bLcT07wKIx0CxR/pBkEa6Obn4fhk=; b=cngAhkgNemnWzp8J
	5niJXRQvh+veHJuNBjBSlTkMxhff8Jr0+zXwZw7840JZixfpdQHTRHp7zSHlJF6f
	KwagI95mqwto8UG9Q8mg6bUtgktLz7tcPE6VFhVVvu20WIPc+v/ZBCSjXip6u2dI
	fLViCaA2jdsXrsAhkvPW3VWKq8wQbx7p1EfjlC8V3wToaFs4TbmfcH31US2VM1Aj
	/Oj0yoStryCzgI3bFE7kKi+cF0c9WyiQ5ANEGFCOL8rp1IqB2q7gZtX0MksTnnb2
	8QOyBSocP2/aCizOOsfEEwOLrBxSCcfvA9+hwZsXh8wnqY0SI8f0uAmYMHNwQNPH
	M+OiWg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26w9rqe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:11:51 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92665ff6e26so85106d6.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798157511; x=1798762311; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z3FN2Xgt45P4CU+bLcT07wKIx0CxR/pBkEa6Obn4fhk=;
        b=jrL9UZLpMjTHfsJIJvOQKeLbuXyGViZ2Gppdg/LoUlKfqzZpLdDtG51EwYKK5d0S5r
         KBH+kfCVx/3JxcjbFODmpYz5p3KkecEZsfCaOI6cCWIQRJL8+FaE9kV9BE06ly0V4iwo
         DWnTB+jtMVshuXDQTlsp1HdB2U56B+9SKYHMzkhdTS9nCcOCjN23RY6aZxHujx1BxFvr
         OC5AxF7l19FZci0+O7EERXE9a7InQbamYLAvo+JSnt+d9w3BFiI4d/jj3iW6tj6lBqQV
         CSi0Yw1rV5JTiP4aiB1lmwZA3RONCZorOm4nKLvJ8+Fc/Gw+groODbdNaMhEst4Sao4J
         egMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798157511; x=1798762311;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z3FN2Xgt45P4CU+bLcT07wKIx0CxR/pBkEa6Obn4fhk=;
        b=RtllYAgLCaORwFA4sTQQbBdjAePLVxEU3XepTloUSul3lbI8mCymspkuAH+NPrT2GD
         oTHb35vDcuPKiTjLb/8rYgmboLY2MNNAIHrAyBfWQ0sBUJnJl9tQa5m+FnLONupltO+v
         B7TXzHFTO1KqapTBcCi2i7hwyXPEbX3NjEtUh2KEPmNP8b+ogIi5mvkPJejKHOD+TVh9
         cMDUpn4TdJ7GtWPWTwywpaAqZvkWNheIf048mQcpYhlo7q4fBW2sjiyD/cxprkl5XtR3
         pKFJUynEK7ifTkxhONfBjG3T6/xQRu3Y7jJmoist1U0y382LBS3l35bKTBDwanEwuMKi
         F1uQ==
X-Forwarded-Encrypted: i=1; AL+hErFGhDvtem7nYtUCdMe2vAUEwAOZcshWrxW1QUiXVaniFkmqQbp+NrAgNFB2oFNiqvP6dtXSOz0a7EvE5kY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6KU4y4/IdE7BF3D35Tw8wglYdhU2ExlHJ9Knnz2kg3LAkBvOo
	FwQNlKv7ix1zuf6OOlrs0SjUYiaq/8fWAUVYGGF3f849+UuDHWEE6akYrHEzWa3VxgZsVbwsLZ1
	ZTrVpg2eTFfEEFRwEsRkipIgTQd65bjXj6STOkPgF7KvQ9I1Pf0sBz/mGHP0IGvjCqDu1CkGsT5
	4=
X-Gm-Gg: AZFdTZflYbOseJSYV3LVoUUyjDwac7hz22G9fUI5ME4eozgoedoEdByPQtTP4F4BH+1
	/0qqSbeIIGXwXbEnfjYPh1p/4DsSFyIAJk8aL1GRgeEmBrtvflJG2sCvZYL1XKzW1pugMIbJAbk
	e2IuGt3wgPHv428XQJVnKGZcyHuJhAxDQljqUWLYPsG0c+q3uUeMUkXuQEGqc/HT3I8S11CtVHz
	chg1Z+on6MMwjKLG4oxJw8NR0M2ptEfsjygdDO1m0LxTp830CuGf1i2I4Zu+XJJPff2Yw1FjDQt
	XmOVCxAePvRlR2cZ5QrVzQmuK5aCn6psYVe8ADbzE9zdP+dgtYzQDuBsVvou3Pm/rDdRTRMQGwW
	cQ5ulC+sGPrAU4mAgfI0vJIe0IVMoSX4d6nE/EdrzmtQfTYhdXk2XonjOKD4uumXUkF/jiF23K0
	uMN3CwuR5Du8p3J9JH46/6BjIViWDyoM6rC5cQhh6gjdw1QAc8hnLy7XZMlGqYN9aB4DxALrYp
X-Received: by 2002:a05:620a:4593:b0:93b:fde4:4923 with SMTP id af79cd13be357-9562ba34428mr1889045885a.63.1798157510902;
        Thu, 24 Dec 2026 16:11:50 -0800 (PST)
X-Received: by 2002:a05:620a:4593:b0:93b:fde4:4923 with SMTP id af79cd13be357-9562ba34428mr1889042585a.63.1798157510432;
        Thu, 24 Dec 2026 16:11:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bfc3b6cfaasm31691671fa.3.2026.12.24.16.11.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 16:11:49 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 02:11:40 +0200
Subject: [PATCH 1/2] regulator: qcom_spmi: program the SAW from the calling
 CPU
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
Message-Id: <20261225-spmi-saw-speedup-v1-1-8941a399a12c@oss.qualcomm.com>
References: <20261225-spmi-saw-speedup-v1-0-8941a399a12c@oss.qualcomm.com>
In-Reply-To: <20261225-spmi-saw-speedup-v1-0-8941a399a12c@oss.qualcomm.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3914;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=DrYt6U+8bZ6JWVKHczRNVmhDkjUnw3BB3Nxl4LToBcg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLbTA7ogw70o7mhXxXueaP+Q/moSdp8JYTDW1J
 4D7ZC9ZJk+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay20wAAKCRCLPIo+Aiko
 1XdZB/9x+1hG0erv79FZtXgyUOGgKvcpMFCi36rkTswBuSgeMRcZoJWI9TUjQIH+JGrYAkN7+H1
 HisRY/OsxT0QUni7AOXRj2DoYpw+lDshyM3exl9Q/+8NaNDiKijKs4pmUoTWc7DibSTa/O/cGzU
 0wW1aL1eJ8VnCMxC/XVB+N1jVrr8uhbNC4EPbdYA31T2sJJ6AnknoP32LDC1H02IhdR9HRCyk8P
 BYagpf1yFr9Wn04yQ8h6xiEiqJIUs71sS+XhtZQLLJUIewKQxmBPUzXUGYkciALRihp6l7DJo6o
 iIInXB7TUYGEQqq+7d9pWtT7dqToXyqnL754rNMp5x6duZzU
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: KxtiWmOvmj7eJAIZElXH4A0jxJlRAJcJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwMCBTYWx0ZWRfX0JBY94XwVfMe
 GhxCEyHCGS3gHhvNh46F2K1Nwn8IVPoVWO6Qod3P6zJnsFBYOCV+4ltBjn1hqlF7dK1lDHFpDZ8
 oiet8NqXzMj2XY9+BndG277HygKFdMg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwMCBTYWx0ZWRfX+Ds+vyUKI1JC
 /eKwT/+9sSahPnbtmepK2PpgrHm7D/TLMxBClTBWDPzBNtsL6g4BXeBDYxRrg4SAjOtY7s9ADnw
 NUvyTwTZcfHX5L9gRLS4VpMVZi5d/i6beYIyIySrWJCq+xIHDCTpM87RNqir3LEoRg2hcjW2ySY
 xM/mZsoxSnoQby7ihcZGbmiiAkNt779EfOweGIEDpsD8Z12vVDYfMPTSE5siiyb3/Q/1+2Wrjc5
 TsViARalQ5A6P1hCqCCzUI8hPnhde6Qa+f+Qaqjvh/mtIacDxtlw350uzIhYwL8RdEuXnHdaXvf
 dGW+2eYZlA86B3tQfBovOZLD93s5C4jup154/1SjH1ySuQaQA0I5AtEhHN8WxU5iO9SlgyC1ZIL
 GEOHvmKHdAKJoklhTkd0EnVer/aUFKtuLvI/3+XHPHks8aXfSQ8RedjWRv11ZSrA+GByHBsBcFv
 HBoA1VIxCS1xlLEYD1g==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2db4c7 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=kGGaT0pIh8eVD1BRzGgA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: KxtiWmOvmj7eJAIZElXH4A0jxJlRAJcJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250000

Every voltage change of a SAW controlled regulator interrupts CPU0, which
is often idle, to do the SAW register writes. On MSM8996 that IPI costs
about 110 us of the ~180 us the SAW part of a VDD_APCC change takes, most
of it CPU0 leaving idle, for no reason: the SAW controls the rail shared
by all the CPUs and any of them can program it, which is what the vendor
kernel does (its cpu-vctl-list covers all the CPUs).

Write the SAW from the calling CPU instead, with interrupts disabled like
in the IPI handler: with interrupts enabled the register sequence and the
PMIC_STS poll get stretched to about 150 us. With this a VDD_APCC change
spends about 105 us in the SAW part on db820c.

The PMIC_STS poll measures its 100 us timeout in jiffies, which do not
advance while the CPU keeping them has its interrupts disabled; on that
CPU a PMIC that never reports the new level would hang the poll forever.
That could already happen when CPU0 kept the jiffies, and now it can
happen on any CPU. Poll with regmap_read_poll_timeout_atomic(), which
counts the time with ktime, and return the timeout to the regulator core
instead of silently reporting success, now that the function is no
longer an IPI callback.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/qcom_spmi-regulator.c | 35 ++++++++++++++++++---------------
 1 file changed, 19 insertions(+), 16 deletions(-)

diff --git a/drivers/regulator/qcom_spmi-regulator.c b/drivers/regulator/qcom_spmi-regulator.c
index 1bc40f3f2415..7df44388750b 100644
--- a/drivers/regulator/qcom_spmi-regulator.c
+++ b/drivers/regulator/qcom_spmi-regulator.c
@@ -1343,12 +1343,11 @@ static const struct regmap_config saw_regmap_config = {
 	.use_raw_spinlock = true,
 };
 
-static void spmi_saw_set_vdd(void *data)
+static int spmi_saw_set_vdd(u8 voltage_sel)
 {
 	u32 vctl, data3, avs_ctl, pmic_sts;
 	bool avs_enabled = false;
-	unsigned long timeout;
-	u8 voltage_sel = *(u8 *)data;
+	int ret;
 
 	regmap_read(saw_regmap, SAW3_AVS_CTL, &avs_ctl);
 	regmap_read(saw_regmap, SAW3_VCTL, &vctl);
@@ -1372,16 +1371,10 @@ static void spmi_saw_set_vdd(void *data)
 	regmap_write(saw_regmap, SAW3_VCTL, vctl);
 	regmap_write(saw_regmap, SAW3_SPM_PMIC_DATA_3, data3);
 
-	timeout = jiffies + usecs_to_jiffies(100);
-	do {
-		regmap_read(saw_regmap, SAW3_PMIC_STS, &pmic_sts);
-		pmic_sts &= SAW3_VCTL_DATA_MASK;
-		if (pmic_sts == (u32)voltage_sel)
-			break;
-
-		cpu_relax();
-
-	} while (time_before(jiffies, timeout));
+	ret = regmap_read_poll_timeout_atomic(saw_regmap, SAW3_PMIC_STS, pmic_sts,
+					      (pmic_sts & SAW3_VCTL_DATA_MASK) ==
+					      voltage_sel, 0, 100);
+	pmic_sts &= SAW3_VCTL_DATA_MASK;
 
 	/* After successful voltage change, switch the AVS back on */
 	if (avs_enabled) {
@@ -1392,12 +1385,15 @@ static void spmi_saw_set_vdd(void *data)
 		avs_ctl |= SAW3_AVS_CTL_TGGL_MASK;
 		regmap_write(saw_regmap, SAW3_AVS_CTL, avs_ctl);
 	}
+
+	return ret;
 }
 
 static int
 spmi_regulator_saw_set_voltage(struct regulator_dev *rdev, unsigned selector)
 {
 	struct spmi_regulator *vreg = rdev_get_drvdata(rdev);
+	unsigned long flags;
 	int ret;
 	u8 range_sel, voltage_sel;
 
@@ -1411,9 +1407,16 @@ spmi_regulator_saw_set_voltage(struct regulator_dev *rdev, unsigned selector)
 		return -EINVAL;
 	}
 
-	/* Always do the SAW register writes on the first CPU */
-	return smp_call_function_single(0, spmi_saw_set_vdd, \
-					&voltage_sel, true);
+	/*
+	 * The SAW controls the rail of all the CPUs and any of them may
+	 * program it. Keep interrupts off so that nothing stretches the
+	 * sequence while the PMIC is waiting for it.
+	 */
+	local_irq_save(flags);
+	ret = spmi_saw_set_vdd(voltage_sel);
+	local_irq_restore(flags);
+
+	return ret;
 }
 
 static struct regulator_ops spmi_saw_ops = {};

-- 
2.47.3

