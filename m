Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035043;
	b=chaFgerTflhEWyqEgZyhpI1QULORghkz0fCfa45WHL5Pf+TN7YY8N7iFlEGZDzONQ2lT
	 IlH4vED605eEBIhbXx4QyxlIADhcpnwFF+/5Hy9Xm31bEgUkl85frtWn+pfMhfKiJ7mln
	 3AXuWhhA9B48P4hGSJZZqdlBzdSEK4Mh7HkbfQf83FcJAPTdAsp1+RjTbOd/0Yav99R/k
	 zeSnC3U+lvSqo6Mge9vSl66ZYEDlaj/W27L3S0hjwiq6HuOYiSlgFabOofNiEciDXaQVY
	 KUrMxXzm0+qLiO0xyaHbDHU3BRGcSnPR+fFuNtrP/ClMwAgauX8WWqI55LPCixM0NwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035043;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zIAwCxt7MbLQ0OShnaMC/+FYwaOfw3/hRITBRgP+/p0=;
	b=fLCLR38Csiy5tzBe7By93PQUnWXnIu1odmXMvbEQxuDfKoDNgB3zdqsUWUvqdiOyDiwb
	 Z8XFtvvdr3CHK5iEkzRYH4xGwr9tgN8z9eemonqVZMYbnTuXtl9MVwk+0Dvjzu39Lj2bo
	 5hwBCjRwRMgF5Wbxk8gkAjHGCIwwPElQWRw/Vydr/5oxvEvcdXss0ezdpaE6+levYteiI
	 Usi4LVMJ+71jfk7PImV0f6/4tqOsGiZmyK2pWrpJ/6iSJrpKWUufrI2Ad4kQIcnpJ6ciT
	 Qv6qdanUN4RZLYyD+TkXK4CFVfqiBr3+v6k/22z1F5RJFZrkNxpIuByAoKYTzDaPVwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+2wX97p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=epVGBxyU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92444606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92444606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+2wX97p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=epVGBxyU
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UqeE2375747
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:37:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zIAwCxt7MbLQ0OShnaMC/+FYwaOfw3/hRITBRgP+/p0=; b=Y+2wX97pz4WNlHO9
	3LN176iLjvhZ/6X9lsDra5UsmiOWMbHFEPpBrnqorJQzA/HZGlmWaDWdipwCh8IV
	YgsleUIiwhX1n8gORuZZQnKppcrJ00e/PGb38AmkyxUfSyQdS8YgSVPENxewQZ1J
	zv6z59LpMxcdqcg8z87uJJwlr158Hs9gV0t4aaT2pXEDALqCI8w6DKMSBSlPg1rA
	K/GneuiwxGT+rif6W9zI6vdA5mhuQKVZxg9Aaqz4qOHAlpXIPtQWUUQxu0PSoJ8D
	ozgLj5oJYP6KQ3k3QJw65ghK8h4oSi/gvM39ko587pSjdtYL2P48xhkPbxHBQKRd
	Irp5/g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0ramp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:37:21 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a37bdbae0so187480185a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035041; x=1796639841; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zIAwCxt7MbLQ0OShnaMC/+FYwaOfw3/hRITBRgP+/p0=;
        b=epVGBxyU7o/uoxSTcJyrCuE179wYTVeHrCdgR6FhCCk6l6jXH9GVovw20+SgATOZEm
         +UFOdLeVMStToZ2rPyD5wB2jB053q8chIA4aargU37niYZPp1OVvEGCqSmXpR0qVRkck
         uHlFgnKu1amznP+3TSZ0C6aMDU0+8gyG7oVQZGPqyptuVbQAMXx++0GwvJavM3lvAxZz
         etEcaTnRs9RkLhGFFFrRDWk1clDUZeoQCKMh8ttvFcMeZtbmB1y5kjUZDo5saIU9cVZX
         EqdAlrjb8hpXm8bXE4Ze95TWOMqFSZweCNvltbjZ3Jzb7WDc7t9Q1sgDFRMGgETi3/cB
         075A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035041; x=1796639841;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zIAwCxt7MbLQ0OShnaMC/+FYwaOfw3/hRITBRgP+/p0=;
        b=wUWyk5iHVWLcE2F83Ap/Pi0tu+WEknyI6SCMlzJcujnhA++FkdlhcJVVX+/SC/ZuiC
         N4qiv3bDsGiA0KmH5amBK3C4FdC6vYKQoj2NWgcH0qzJra3yXqVjJxLleSzPnheSRP+R
         PlSwftBANvQb63GOLpMRqld46jtUMPOcQEcE3Yvk0+zKl4sB/tkmZlHoGWp0zrb4lZYJ
         yeqmCl+4+ahMUlxBEdbiHh52rQulDdbGxYOFmNrbMrYPYKA7s7jdY6oF+whipPljQAwG
         94QPU3vIIPZ/23tgGjoo+nn7cE8JaBZi+32LN24+pTmpBqXKGxIf3zjuksCS/rHmBZMU
         kTPA==
X-Forwarded-Encrypted: i=1; AL+hErFt/uuVNekZBxjMhMPgklN5kNs1/lKL/pLDRwZ8HPJ829h/ikaIizli8u/bN75Yfa6bwyEb1jYI7l8Jb30=@vger.kernel.org
X-Gm-Message-State: APuU4Z80fyxri/LOqHSzavjsR00/zEPF3XKXVjE3+fn+I8MUDnNoj9j6
	liFDhY3OpnEs7FmrqMgn/jiK/NMNi5sQ6nY/Cq0R1KB3qG31fOhUVoPR18TVTqzHw1dskmNu4Ez
	iJgQByOb/cTU4wU/IvuajukB1yow3YUOhdziYpz6dYg2Nx2lfzQ0LhR28VHzbs3QsPHM=
X-Gm-Gg: AZFdTZclo7lE7Mtke/DkhQW7bLrhYI1JFyGxrxRuiRvcvXcPi/+PPGTQOr1Tao/HceW
	DxEjQxSb48nY6t48bCgxetOzrZasHLrZ209MowV4N+DPKi/kqlNx2iAKM1OZQ0mHSs8IqiRcGs4
	GvnYlr8b2YDBml9GVBHC1X/fmHp0ePYZgeOG3zDerVDp8oLlNDH0bwkkbuqv+FmmRwM4OGXEG7u
	M7w66G35Z69cKKna0viRm+iSnGpiyMWDFGnfc7YySU3KrsSS1X9pR4Iy8cAD/0oSvXFLEDslqMh
	+LuKS5Xzs2RgThtnIjScjd+yqPLpsZF5SXAC5qahwpuFSlmn1OvRFwrnPUiHQAQ8ycIwH4o0mm5
	yJOQJuVasUGqJm1/05LCBjDdGWL1IXLbOZQbuVa2ukh2n86RgdZ3yn9AQQdFqZbDg/46o36TRx9
	FD1+7ulRJNbAVDmyeq4a73mG2etE4lKMOWRfKpIm42Bv1poFYZhEZG63SP6mSsljYFswl3XsqDK
	RbmppSmd68SJJJEind0j4GyVsXD
X-Received: by 2002:a05:620a:6910:b0:949:ac4e:fad2 with SMTP id af79cd13be357-949bab38112mr5732837585a.51.1796035040769;
        Mon, 30 Nov 2026 02:37:20 -0800 (PST)
X-Received: by 2002:a05:620a:6910:b0:949:ac4e:fad2 with SMTP id af79cd13be357-949bab38112mr5732834985a.51.1796035040292;
        Mon, 30 Nov 2026 02:37:20 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:6046:9c83:ea4b:ae9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm486441005e9.7.2026.11.30.02.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:19 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:37:00 +0100
Subject: [PATCH v5 4/7] i2c: qcom-cci: Add burst write support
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
Message-Id: <20261130-cci-imp-v5-4-d2ac891f2bc6@oss.qualcomm.com>
References: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
In-Reply-To: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: 61M-_Jou-_ZAtC2QlcTqeM1Kj2S2hML6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX5kdFZk2C3NCO
 FQHtzP4arSy/DwYPcweHA2SChYF/IYbCn12RH/rC44zCypdOyI7gLkWlz++eVI+Ltyq3L8W7B89
 OSzBQUAE0mT+qjH7bI6yE/1jCVqm0fA=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d51e1 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=Yp3SuMTfTe4RQKdpiVsA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX3r6Ry63aeeB6
 vAzD+8BB55KUa4U+CAtZkXdYAWjXYiRYeLrOxI3YJWI0cpI2HYAXZgJt84e1yrvM0U24Xy6FOMM
 MV7RI4i8dPi5GtuQzwmgQ2OJ/F122xubpqhiwb0vfMYHSlUZ1nT4hh0lkerQ1jnuyMU1aYoS+BD
 B8DLM6ZYHVn05e+FDZimKckjsQJb2MzibbkFMwAj8FpX8uM18QUPKG+TPZ1LxfEu6D82e3XjO0j
 Z0QhM5dr3mVm6rwEYF+bsEo56LnizMxdnrefuHA1HHoJYwZoM6UQ1eFrlZzzQsZ3qaGee4Y6Mwa
 oFqX/F0u3hUgXu+t77VqE81u7GnpSrc3NlnWFuu1YStaF4piI1Opc7ThG8j7w+OmYc/lZytF2H6
 aLjf3aD/6svh8//QrQ0QiBmLNiwxFZZPJnywSbJdHhpXZtj9j+VMrHYORuUHst+gouR52Ru7ry3
 x1QmZHnJTwpaOGY0Hsw==
X-Proofpoint-ORIG-GUID: 61M-_Jou-_ZAtC2QlcTqeM1Kj2S2hML6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

A single CCI_I2C_WRITE command can only carry up to 11 bytes,
so every i2c write was capped at that size via i2c max_write
quirk.

CCI v1.2 introduces burst mode support, where consecutive
write commands (marked as burst) run back-to-back as a single
transfer.

Use this in cci_i2c_write() to allow longer writes across the
whole queue instead of a single command's payload, and raise
max_write_len accordingly for every CCI revision that supports
burst mode.

unlock/lock commands are required to ensure the commands for
a given transfer are executed atomically.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 43 +++++++++++++++++++++++++++++++--------
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 02e170182357fba4cb05113c3eb9665cc03ebad5..5bb39534578e8887a7bf54e9fe219a58433c91cc 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -83,18 +83,30 @@
 #define CCI_IRQ_STATUS_0_I2C_M1_ERROR		0x60ee6000
 
 #define CCI_TIMEOUT	(msecs_to_jiffies(100))
+#define CCI_XFER_TIMEOUT (msecs_to_jiffies(500)) /* Sized for the worst case */
+
 #define NUM_MASTERS	2
 #define NUM_QUEUES	2
 
 #define CCI_I2C_SET_PARAM	1
+#define CCI_I2C_LOCK		6
+#define CCI_I2C_UNLOCK		7
 #define CCI_I2C_REPORT		8
 #define CCI_I2C_WRITE		9
 #define CCI_I2C_READ		10
 
+#define CCI_I2C_REPORT_IRQ_EN	BIT(8)
+
 #define CCI_I2C_WRITE_WC	3
+#define CCI_I2C_WRITE_MAX_LEN	(CCI_I2C_WRITE_WC * sizeof(u32) - 1)
 #define CCI_I2C_WRITE_NWORDS(len) DIV_ROUND_UP((len) + 1, sizeof(u32))
+#define CCI_I2C_WRITE_BURST	0xf
+#define CCI_I2C_BURST_OVERHEAD	4 /* LOCK + SET_PARAM + UNLOCK + REPORT */
 
-#define CCI_I2C_REPORT_IRQ_EN	BIT(8)
+/* Largest write that can be bursted through a queue of @qsize words */
+#define CCI_I2C_BURST_MAX_LEN(qsize)					\
+	(((qsize) - CCI_I2C_BURST_OVERHEAD) / CCI_I2C_WRITE_WC *	\
+	 CCI_I2C_WRITE_MAX_LEN)
 
 enum {
 	I2C_MODE_STANDARD,
@@ -436,7 +448,7 @@ static int cci_run_queue(struct cci *cci, u8 master, u8 queue)
 	writel(val, cci->base + CCI_QUEUE_START);
 
 	if (!wait_for_completion_timeout(&cci->master[master].irq_complete,
-					 CCI_TIMEOUT)) {
+					 CCI_XFER_TIMEOUT)) {
 		dev_err(cci->dev, "master %d queue %d timeout\n",
 			master, queue);
 		cci_reset(cci);
@@ -516,11 +528,11 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	return 0;
 }
 
-static void cci_i2c_load_write(u8 *buf, u16 len, void __iomem *loadq)
+static void cci_i2c_load_write(void __iomem *loadq, u8 *buf, u16 len, bool burst)
 {
 	u32 cmd[CCI_I2C_WRITE_WC] = { };
 
-	cmd[0] = CCI_I2C_WRITE | len << 4;
+	cmd[0] = CCI_I2C_WRITE | (burst ? CCI_I2C_WRITE_BURST : len) << 4;
 	memcpy((u8 *)cmd + 1, buf, len);
 	iowrite32_rep(loadq, cmd, CCI_I2C_WRITE_NWORDS(len));
 }
@@ -529,6 +541,7 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 			 u16 addr, u8 *buf, u16 len)
 {
 	void __iomem *loadq = cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, QUEUE_0);
+	bool burst = len > CCI_I2C_WRITE_MAX_LEN;
 	int ret;
 	u32 val;
 
@@ -546,10 +559,22 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 	if (ret < 0)
 		return ret;
 
+	if (burst)
+		writel(CCI_I2C_LOCK, loadq);
+
 	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
 	writel(val, loadq);
 
-	cci_i2c_load_write(buf, len, loadq);
+	do {
+		u16 to_write = min_t(u16, len, CCI_I2C_WRITE_MAX_LEN);
+
+		len -= to_write;
+		cci_i2c_load_write(loadq, buf, to_write, len > 0);
+		buf += to_write;
+	} while (len);
+
+	if (burst)
+		writel(CCI_I2C_UNLOCK, loadq);
 
 	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
 	writel(val, loadq);
@@ -719,7 +744,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.max_mode = I2C_MODE_FAST_PLUS,
 		.queue_size = { 64, 16 },
 		.quirks = {
-			.max_write_len = 11,
+			.max_write_len = CCI_I2C_BURST_MAX_LEN(64),
 			.max_read_len = 12,
 		},
 	},
@@ -728,7 +753,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.max_mode = I2C_MODE_FAST_PLUS,
 		.queue_size = { 128, 32 },
 		.quirks = {
-			.max_write_len = 11,
+			.max_write_len = CCI_I2C_BURST_MAX_LEN(128),
 			.max_read_len = 12,
 		},
 	},
@@ -737,7 +762,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.max_mode = I2C_MODE_FAST_PLUS,
 		.queue_size = { 128, 32 },
 		.quirks = {
-			.max_write_len = 11,
+			.max_write_len = CCI_I2C_BURST_MAX_LEN(128),
 			.max_read_len = 12,
 		},
 	},
@@ -746,7 +771,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.max_mode = I2C_MODE_FAST_PLUS,
 		.queue_size = { 1024, 32 },
 		.quirks = {
-			.max_write_len = 11,
+			.max_write_len = CCI_I2C_BURST_MAX_LEN(1024),
 			.max_read_len = 12,
 		},
 	},

-- 
2.34.1

