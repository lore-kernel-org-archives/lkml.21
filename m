Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823571;
	b=W2JEkwE+HXiAhlm/KOfTK+aeEFc7+iiZ7kRSytVty2+o7OwK9vUbG/UO/LboaTu9jxXt
	 Ph/z8ZAJc5FU9BFXbsJakzn1jfJhNrNdEN66SMJI3nKKPi/SZzwQu9ItooM9Q3yUff1gy
	 PXtDJH7PvuypqivPrD1DaNp64E4g4pEMNFCCD6OCLbXnmAHmgZ7k72OeCJqkNIJ4osOBU
	 oG4LVVfSwcUWhcznQsGCs7CLu4zaYB59z6XKGBwweSEk4p7wwaM01hSYgZdTZexh00L/O
	 jGso6el3R/uRIyt2yEkko4HOdv0jRiHkljLYBGneZ77lU2foJAqzrlGJSJkl21zxM4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823571;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=20eqfaJveLJQrqcqQH9HjFJwnaVERWiPCzfHwvYiOb0=;
	b=EVRD7kQTHF7u7S47nrE5jNFVMls0B+e5gH1z0XtJOBOP3PheT/XPMcGkm7Bu1voQLylA
	 WlwhLznNWclWsC6cnqIBrexAwpnVVQKtV3sKMZalrLrey/28PoPHtdt9DFZkefEK6Mekh
	 /72LKe7XUF6la9xTex/KvYirp2ved9Fs5uJ3ClYoskUUHiL/kt29S5ExaY8PSJ/3aps7q
	 qqzEqzOtIHR72OeoxhgaTAAF3FFcV1wc1xPVitnfmDBVeFXnresjLm7a/7KPDIeDsb6KC
	 FcYqfTr1D0r9k8BACrqodZGB3S/fHUAjsJXLDcewhqJPVFvhZsQTOUGV9mSAGXwWNqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pja1qGec;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JUzf0qsd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D4D606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12D4D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pja1qGec;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JUzf0qsd
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkXB3088312
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 13:39:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=20eqfaJveLJQrqcqQH9HjF
	JwnaVERWiPCzfHwvYiOb0=; b=pja1qGeckJ921ggJIbzOgMO/P5w1V/AvK3hrx7
	vc9F9EeIUm6WcnNJrB8ctK2vaZ/WjLU2RK+ZLHG2vDwjseM2gFCklCLplkrib5ML
	E/2s8J8TtxlS31V9g7dZlMTURk+BIoZex/3M9K6SFSfS3iPKMPhq/eeRNnWTv1EX
	BD6cQhTOovM8fGQXTlvTQMICh24yDjs8mT+U+qkEmC1cle+ki2sNeF204LFZHFht
	S3OBIj3VOdjks3TT4G5VF0wXR96+ZXtdarjYipnStfrA1xeiRA4jZiFrOBo65T0+
	MQ6+Aq8Soxm6Iud2jOV6UREC8zUwTw8dOpi5owjlo341x2vw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173srq8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:39:29 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d414ff1e9so22716021cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:39:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796823569; x=1797428369; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=20eqfaJveLJQrqcqQH9HjFJwnaVERWiPCzfHwvYiOb0=;
        b=JUzf0qsd516TzNDwofvyJeEURVXaiefnJZNtFdb/ogGJ2g0KcmEGPXbGSseXOtgCpG
         faNsENYpBO32U1yVBYwnJy0HIfNG8AiBaJQNrDNhiKku2L9l8gWDEubu8TjgFKcPW0hE
         ndbxF+UOz6Zigg4dk0hnQ2A7iFpI9n4Z/Pr76nsZrW/ZqPj3N28C2KPdlKg58U5yyVxV
         PCIS9y9SDeMQDY32EZlL5Ah8hECt6vzDOskifkR+Veu7cPkldi1fIxyzVap3x6XBLftV
         6uhsCNdtZfHzKE+/yD+dIrtnWq7bMkE25N7gvwh+6tLHaum+qrsFkix1xN0JSO5Kfff0
         btSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823569; x=1797428369;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=20eqfaJveLJQrqcqQH9HjFJwnaVERWiPCzfHwvYiOb0=;
        b=xQimKbVAxSoggDrlJuzUfvyQ3p3UvFYp3QftxkDGkbjCDLeZYdDFyWg2k4gwlUrxWO
         fz3Y6sn2tHZQS6si663GUHFHmlGgF5/LJn6k4Ru5y9xFD6Aph88syk7oIVpExUhtZKG8
         EyfHurNjRs+ONlM400agYhXraXaZEcx33XZ1HcPLlywk/cHrB/XW/gFNkCT1zLkL3eb6
         0sMcr2tJDg0Lc6Pm5n+lKdOnLTgIqNl84e9SDu9Onv7tMBLZg8AsSX6UXAUOeL3Hd30/
         k4hY3C4sPNX5m1WZlVX/Ia6LNtmtivGSwWN3gblcul24dP0457jD0mqP1Fj/R/PNJh2m
         vb0w==
X-Forwarded-Encrypted: i=1; AL+hErHtiF6371GtxzvzjVf/T4hUew2rO0Jqr/ruJQgB+4Sj81Z9pqr8qlz3njPuysCsH0njDw3hPy2LnfH0ARQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xaRA3E42eWVlZPzh/cwNtd0LmJjvzT+EnvVfdyrnfaJQ7cwa1
	S/ahpi9QAqKir2fiOgNT19q1bWEP1DydmcJqCH6DgavBUR1WVU062xeRkl8krR4AhlgHEpIcLGy
	ZhEMV7mnXz2JmbpY53G7rTk8ffmWuXZfjSzYxOervjqrUaSBxRm+h0TC6wqkWv/K9fekF42rjbs
	c=
X-Gm-Gg: AZFdTZdurxe22zfHo4vsVE63CStPW/gKpF7CHh9jUMzDx+ZZWZKsIwcG0XaUn404UFw
	Vvjlm25w/8HGnXiOrz+pW4lis/WDqGbJicE9dBlGoxkBOE4hQLnl6aZcYb17n4BBM/qLPxSUqBU
	TU5BI4+oRz/ahBxRUCIW7xUJiTD89IJ3gVd0ke073gmFoF2O7TiEweofYuuXr5W6tQ7y703PkDO
	pi6+/EcAzN+cZKZNkqj8i1Yn3hDIOfsr3fgc44qkIvGVoaiPaKhle12Pq20Rj8Q1gbLLu30hlKI
	vxjBGNK4rhQ4o2BnLq9CZTT7n/on2ZLpcqZPAJlJVW5AukZ+p+e1uzw5/bZplF44LDIewLWqd8J
	HHkDabkSJF3itU7BzdfYpEl8Z00+s9Rlsu0evgqp08o5jVkWDFXhZX8SLQhB1eMX+sajJuSSx59
	Ic8IpLzR1lffzAQyZmDwZsb8UC87Upl1KAy9ZMNlzkfnu1a3XKcuDYh8JGnFPH0A==
X-Received: by 2002:a05:622a:654:b0:55d:31e1:fe1c with SMTP id d75a77b69052e-55e7da18d6bmr38608461cf.63.1796823568682;
        Wed, 09 Dec 2026 05:39:28 -0800 (PST)
X-Received: by 2002:a05:622a:654:b0:55d:31e1:fe1c with SMTP id d75a77b69052e-55e7da18d6bmr38607851cf.63.1796823568026;
        Wed, 09 Dec 2026 05:39:28 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045865132sm5030781fa.27.2026.12.09.05.39.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:39:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 15:39:23 +0200
Subject: [PATCH] regulator: qcom-rpmh: don't read back XOB resources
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
Message-Id: <20261209-fix-sm8150-rpmh-v1-1-181f292c1ce4@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAApaGWsC/yXM3QpAQBCG4VvRHJva3dByK3LAGozy0w5Scu8Wh
 09933uBkGcSKKILPB0svMwBOo7ADfXcE3IbDEaZTBuVY8cnymR1qtCv04CmdolNSHW6sRBeq6c
 w+Ypl9Vv2ZiS3vRm47wf60wE7cwAAAA==
X-Change-ID: 20261209-fix-sm8150-rpmh-2ac484e0f1b8
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4193;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Uqs1FzgxIar2PRUB3eKW6cvYVZZcQfFbULrdHO8mt4A=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGsZWguikv7qeBv/2n7lbA9MO1Q43PSUEM4U+EnTbNOkyI88h
 4kBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrGVoLAAoJEIs8ij4CKSjVem4IAJvV
 RPhvbSVMc3Zd5EgNzBuWAzQDVM1iOCv/tAquub0mdznkSE68eH3RMN5cNY/AFrC62hNBmnU94T5
 oAg1XAC2ydEZl0UIDO6lLOh0A+hS+Cx9y9SQbWohPNWXsqzLtRxVdZe4f2UcHmkof5T3XknyzhG
 iy1FsWiqD5E+5XDGJ6m3//3mp0v/I/CNP7YvidXfH7Z3c2m/ZmSXe6C+XzpTo2R5u8hvVThAY54
 2d6sDyGI1BSQKwAzlPglqMNFmkEc/AsxXclH+GCCflt1GXvOjf1CFdzR077GgaC0RnCn7ayBGwS
 qReO8RLM8Ncfe8chotQgX1XaaPHmncy5LKjYbPw=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: pBtxmwR50pQpDUZ6QDIiLw-NVUDGgtQ-
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b195a11 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=TJbx083ZwHr6ZzpsTvcA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MSBTYWx0ZWRfX3F5FKEtEE94/
 knuJ/qv1t+rET0F1SErBfAnAy2Y33pS5XjZG58Ud0ZzNZP16alo+A7DuMq/c8UNmj1Yn7n4zEtu
 z8Hhsz7yN1q9KesDeH744iJHESTG8ZM=
X-Proofpoint-ORIG-GUID: pBtxmwR50pQpDUZ6QDIiLw-NVUDGgtQ-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MSBTYWx0ZWRfX9vTvu4biGCZC
 4oAWD+E6DWppL5cHCWg+mNQjQvhya+DDSsfKLbuby6qesGqc4wZST1WHAtFgGU+wh1ZT0bO9z77
 hI+vKr/ea5OEtGcoPPIP236ktEKFa7jDGJdFFl0MCbOLUVcHlIHv4Wr8y5506URkpxu7JPnv7C9
 kHwhlc8qtir4KJe83VVh+kLNEPMOGJypY96+5FvR11AIVitAllykuIjfwsrwo0hksBgnY64q6rh
 fJfJ/5rx0GDC1Bw7m6Q6sAxfjDpAj9wyMJW1pevclgbCvX/Wcd+JZIFLrTVVgvWDX1QntZgy2Hr
 L4nXXC57YZvFkDFFTJJh6swhJoWgV0dK/KMiKGydZBi0Wcmv01NMq9ilqt9iGEZpVowBVR7j0Eu
 dVpyDnWzbGOyO1EbL0G03sU/jIAB+kIskc+iVI637j+aSMjKlp3CYDprWMQ9kpCqrF12X91U10u
 0OUg2ywSnv8F4vhvCyw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090051

On Qualcomm SM8150 and SC8180X the firmware lists some LDOs as XOB
resources in command DB, while the driver handles them as VRM
regulators (which includes reading back the initial voltage). It seems
that RPMh firmware doesn't respond to the voltage and mode queries for
XOB resources on those platforms, so the regulators hang the boot.

Check the command DB resource type and skip the read-back for regulators
the firmware exposes as XOB.

Fixes: 09d99ff7fc3c ("regulator: qcom-rpmh: readback voltage/bypass/mode set during bootup")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/qcom-rpmh-regulator.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/drivers/regulator/qcom-rpmh-regulator.c b/drivers/regulator/qcom-rpmh-regulator.c
index 08e39499be86..0a9c00370578 100644
--- a/drivers/regulator/qcom-rpmh-regulator.c
+++ b/drivers/regulator/qcom-rpmh-regulator.c
@@ -104,6 +104,8 @@ static const struct resource_name_formats vreg_rsc_name_lookup[NUM_REGULATOR_TYP
 #define PMIC530_LDO_MODE_HPM			7
 
 #define PMIC_ID_LEN				4
+
+#define CMD_DB_VRM_TYPE_XOB			2
 /**
  * struct rpmh_vreg_hw_data - RPMh regulator hardware configurations
  * @regulator_type:		RPMh accelerator type used to manage this
@@ -152,6 +154,9 @@ struct rpmh_vreg_hw_data {
  *				wait for an ACK from RPMh before continuing even
  *				if it corresponds to a strictly lower power
  *				state (e.g. enabled --> disabled).
+ * @xob_resource:		Boolean flag indicating that command DB lists
+ *				the resource as an XOB one, even though it is
+ *				handled as a VRM regulator by the driver
  * @enabled:			Flag indicating if the regulator is enabled or
  *				not
  * @bypassed:			Boolean indicating if the regulator is in
@@ -167,6 +172,7 @@ struct rpmh_vreg {
 	struct regulator_desc		rdesc;
 	const struct rpmh_vreg_hw_data	*hw_data;
 	bool				always_wait_for_ack;
+	bool				xob_resource;
 
 	int				enabled;
 	bool				bypassed;
@@ -276,7 +282,7 @@ static int rpmh_regulator_vrm_get_voltage_sel(struct regulator_dev *rdev)
 	struct rpmh_vreg *vreg = rdev_get_drvdata(rdev);
 	int ret, uV = 0;
 
-	if (vreg->voltage_selector < 0) {
+	if (vreg->voltage_selector < 0 && !vreg->xob_resource) {
 		ret = _rpmh_regulator_vrm_get_voltage(rdev, &uV);
 		if (!ret && uV != 0)
 			vreg->voltage_selector = regulator_map_voltage_linear_range(rdev,
@@ -494,6 +500,21 @@ static const struct regulator_ops rpmh_regulator_xob_ops = {
  *
  * Return: 0 on success, or a negative error number on failure
  */
+/*
+ * The firmware can expose a regulator as an XOB resource, having only the
+ * enable register, even if the PMIC regulator itself is a configurable one.
+ * Reading the voltage or the mode of such a resource is never completed.
+ */
+static bool rpmh_regulator_is_xob_resource(const char *rsc_name)
+{
+	const u8 *aux;
+	size_t len;
+
+	aux = cmd_db_read_aux_data(rsc_name, &len);
+
+	return !IS_ERR(aux) && len && aux[0] == CMD_DB_VRM_TYPE_XOB;
+}
+
 static int rpmh_regulator_init_vreg(struct rpmh_vreg *vreg, struct device *dev,
 			struct device_node *node, const char *pmic_id,
 			const struct rpmh_vreg_init_data *pmic_rpmh_data)
@@ -538,6 +559,8 @@ static int rpmh_regulator_init_vreg(struct rpmh_vreg *vreg, struct device *dev,
 	vreg->rdesc.name = rpmh_data->name;
 	vreg->rdesc.supply_name = rpmh_data->supply_name;
 	vreg->hw_data = rpmh_data->hw_data;
+	vreg->xob_resource = vreg->hw_data->regulator_type != XOB &&
+			     rpmh_regulator_is_xob_resource(rpmh_resource_name);
 
 	vreg->enabled = -EINVAL;
 	vreg->voltage_selector = -ENOTRECOVERABLE;
@@ -606,7 +629,7 @@ static int rpmh_regulator_determine_initial_mode(struct rpmh_vreg *vreg)
 	if (!sts)
 		return 0;
 
-	if (vreg->hw_data->regulator_type == XOB)
+	if (vreg->hw_data->regulator_type == XOB || vreg->xob_resource)
 		return 0;
 
 	ret = rpmh_regulator_vrm_get_pmic_mode(vreg, &pmic_mode);

---
base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
change-id: 20261209-fix-sm8150-rpmh-2ac484e0f1b8

Best regards,
--  
With best wishes
Dmitry

