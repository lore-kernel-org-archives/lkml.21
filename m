Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728095;
	b=gSMPFqEx7A89LuYNclHgk0xdWJJbgvqYwJgcH5wAnsQUSBaDUEkgQIKoFS4c9knloZXr
	 TvgDPRg54l/KYk4RbnWBSD2gugbORNDDyoJJHn2wblRbwst0cGNWKc0sKrlXi5Qf8o/R4
	 rmDJTDj9wpsdxTaYcerRKkW143gFTpc3aRjzaMTKz6CmrYEDiURWI713eLjROxjDa6Kv5
	 O0RQtd+aEaXZxwS88/IcWUHLUKvGMq31gTwRU1Grp1nxCxfYcqsq8vWqgIxuZOZOJBl9J
	 066yRQwQbkm19XTAfu6k9z0FWE123xvCEkVYE0in4ApNCtzcAfOKTuI1JxLxsP7Sy2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728095;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5m8ywZuq++NXUEEf0kolWjXiDJWcUnFbxRXs0CasbDQ=;
	b=1F/K1wmg7aoJm5LDO/TbDyydXy50GybPwfkEZi8hhkwdy89DbIfagsAPEh4TMJQ4zvDn
	 VmW2/Giiq3pWzBFtvC7s6AxAU1V3OSFT8V77Bl1tYSXNBsov9DPmhbEnzrzG2tZsDB4Zd
	 M151Jf9qAty/+upD7rwJPIg1kc26hAeUtMdiYIxk6Ii1giIKkzXmZM0UJgjG7F9Cyysi/
	 S2x/9NckUF3iwJq9/qgYrW2IEosxXe7kUZp/32DIfOmxx0X5xOFC2nP+RCAmFYO2kzimr
	 pulLBWEE6Rp6JktmNppDbcnpOXeT6+J669WQySighrpuQdDNCW/U6wYBu3mXw4Ei7Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nHSghE+d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d2RKK78V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5DE606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C5DE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nHSghE+d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d2RKK78V
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88Qxql2100377
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:08:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5m8ywZuq++NXUEEf0kolWjXiDJWcUnFbxRXs0CasbDQ=; b=nHSghE+dJ1eXtn9x
	6OW9Wa6lwgZbdX9AfJ6X0FzMRgSczqTG7dzuBIY9oh45Iv9TfKuXwxvhFZ+ck7xR
	sHwQFpqkSuVftOGHLV0fRPYSZfFiNfOdIKq5RmFErNAjoM2jBANxA9bYP/lv6iFD
	CuUZWcKhwzzOpbsI3GHBtKKVTY/CffmD0yWSOhg7/yRUYI1/1jba43yUYkDLIVzA
	cdsGH1/KmLhy/8RnP5xvPjGZfdgTEZcksyrzGjXCJjoDdHCtEcqAMKOJJbZ/4rOz
	3NCByyg0qqNgnIph4HXO0GEGyugpUCrq5n8nW0hs6K5rLB6hoILnt8F6YwKIIxMH
	9PBB+Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4gj91-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:08:14 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d3232fso630053785a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728093; x=1797332893; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5m8ywZuq++NXUEEf0kolWjXiDJWcUnFbxRXs0CasbDQ=;
        b=d2RKK78V4XRr4GzhU1evAzwkRuUOOSPbmXCYVucTSxWpeaAqHi3oxhtLNaiI7AonNM
         2wxaOpbkC7kJU6cRMuceZtwJeBm6jq2qYgY4cstgpxhJtWxEM2964TEQpR2+NPHgKYal
         vfTewIQMI9sPVso0W2WxISnjJhWhwWq4pG3D7dR9mwRH2ejJOirtCPwag8FJcejBhv4x
         4Wx+/whemTfvIcrWs45FH1k3PMh/ETQT50KtiIOhY6/TS9d3jfFPkcZr+emALcvZqCHS
         aqaCydjlA1sDeHZV55ZF0YQ3e3pyfvhTH6TLfh8Q/ptVsWfW9WQatPCBpwnaWUnTWGPm
         gS1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728093; x=1797332893;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5m8ywZuq++NXUEEf0kolWjXiDJWcUnFbxRXs0CasbDQ=;
        b=LQdiWzy8+qIp/z8x7ZQUlZWWPfeO8gk1UBOP6WGoB7vz8XW1ttcA7RKwme3POiZnjz
         W6uDwd1HA4EtUEj0DSO3bF7+EuR7nFycYhlJXXisSMq12Fc2Awi2+V0bPA8x5bvPZF0g
         XkTsABEEVsRVGkqyFOs8N6hS/glbcp2y+G6ZA28kvezNwiwpptJdUCJTnVHJaMEtq6kW
         IE+pvhh8QHXHfzK3P/AotNIkjn4LH5O112Bz0tNzgniPBW9GrmdWKUfiEsQJ4X2mmhwy
         Ivl+lZkp13RIyV9dNc7vQvCv9ISXSmT98bj6yJxqOTF10ekIAxK5TQPIX/HdMP4S7qKa
         eG0g==
X-Forwarded-Encrypted: i=1; AL+hErGkMP43YRSXM5qGjiohXEs6PH7nkMH+x3mpQvCW/udH6zeF0KbfQRN0gl5mdQUmO7XggQshubbbn5IJMac=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OqWqAQAJpF2tT5MOpOTPgBTCsAZy3YGDsuPmdyqj4xz5ST9pd
	RWlFnxFknfpuEOs0VWHYuaqPVe+C2Nh/DRP4H5D042uXlbatzxv5oyRUvqrGmbeS7Hk/IIx9aW+
	jNpps/dCQsK9x/4AiZIen03BMm5sgPTR0mh4pGKR/Y1l49pxt20QuOqREicF8f1GzDxZqCIvuOh
	Q=
X-Gm-Gg: AZFdTZfAC0d8x6u1rk0GgyZ/WwL9nW05wMHorR88C2n03WV4u160J1pzktUL0t+Mjg/
	BL6m9BKe6mjPlZrZGW0ZYDChux+9WkywHvsVgkmoP26K2RyWfy0wMlf9KupVzLNg0CyZQqpj1Tc
	EQtwLaaY8yda4dt2eK/SErGNZAgBk84l8W4DPFy9d0wZt9UAPfA3BpH3aOYYN9Jrlb03wbAVgA1
	KpMh+RWUUBOnBpPv5+AYSysqXisX16PYIKjOhfQxl5ZR8QYfX/+Ny7Xfu1Pbsn0CxdSUDPwhjT8
	3ivSKO0pWgqso5XV2JbOX29EGLRRoLJ/OrkO6ySGX74jYtUjT21ycs/slEc563om7u4PpnR58lt
	ZS3lFFjOXF1RiSokn/+Zlxm1aleq04cnMIR9yfSGv4OqQ4L9seMryePXOkFU5h5ygEJQHO6NoC+
	M6qXqD0SbXgSEnx/Pd4A9Kp2Cwz33ivmMIAnim
X-Received: by 2002:a05:620a:46a0:b0:94a:8bf:19b7 with SMTP id af79cd13be357-94a827e2baemr1976218885a.18.1796728093489;
        Tue, 08 Dec 2026 03:08:13 -0800 (PST)
X-Received: by 2002:a05:620a:46a0:b0:94a:8bf:19b7 with SMTP id af79cd13be357-94a827e2baemr1976215185a.18.1796728092996;
        Tue, 08 Dec 2026 03:08:12 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.08.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:08:12 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:53 +0800
Subject: [PATCH v10 29/31] soc: qcom: pmic-glink-altmode: skip retimer
 reset on DP IRQ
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
Message-Id: <20261208-msm-dp-mst-v10-29-22c4606f51ac@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=4168;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=p9+WRhbFHw/v0eEcytejM8N3gm8n+YzQpDU8OGtAz+c=;
 b=YqFWCaDq4ZvwBYWHWigK4Lg87UwM7VvTDIn7C8/lkOkfqgEkrRa3SC7IZfrQm5EoSBodMXqMT
 DUXYAB+VjyFAOYhHSLV9wtXAogqu3LxUxhGONvBR1BD/2P2xcuP9cR0
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXxKGJV5dnnary
 78xv4lniHTrA/JTHiGZtnL/Hol8YOXck8/Vk0v0pXaFDOtEruHNLGLtB3hqNDtBCoDZnxd2hDDQ
 PmeMtUw+DbeaK1rIuK4a9iXMwTmoGCg=
X-Proofpoint-ORIG-GUID: uBjfWC_1F-HseHxHkeVaLSEEx6JJyGMF
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17e51e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=rzLW7fUJNTnmvIt_Je4A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: uBjfWC_1F-HseHxHkeVaLSEEx6JJyGMF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX7hF7vdBLL9op
 Tl3FIBFaO9KgZHd5wFHk7NvLf6v2WC5PCy4CcBJQpDDO7tr4PG9vuEC/yxXhCG4f7+g4gJO8Ry6
 L9nj5e546cirOOw7AIKyhb3YH5tXhSBW8Y0mX6fi7wPUCJciaQzAVJNdJrPKsTRYGz5C9VKXXBZ
 1FotYj1sKm9FWPQv9oCqJuBXa1Ter0i/lIVZ3sloq/1csLD/QXJhrgMhdgEpRl/daXqScejR8mk
 jqY0uSkWl3iLTB7yUfsTawZNKkFBnphXKZlzk5ZK3cXF86VjUyYfHaNfnrwpKGOLbds3z19dyVM
 zmECK9wm7ifu7C3K1i+BKs9XMxsIpvzeSST6Q/zojhqbGMwtAe0AgoiT6BgngQYh/Oz8EGSPQNo
 deVXXBwxlia06DphYCpDhA5+tgzKXmj1jdF+t97r9dUfZDjvPU+WZa/72GpB/77GMorV5eZU0o4
 hA1m0VI9qmUL53YJ0nw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

A DP HPD IRQ reports a sink-side event and does not imply a Type-C
routing change. Reprogramming the retimer for every IRQ can reset or
disturb its datapath while link training or video transmission is in
progress, causing intermittent DisplayPort link failures.

Cache the successfully programmed DP retimer mode, HPD level, and
orientation. When an IRQ arrives with the same state, leave the retimer
untouched while continuing to notify DRM so MST sink IRQ handling is
preserved. Invalidate the cache on non-DP modes and after a failed retimer
update so later DP transitions are always configured.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/soc/qcom/pmic_glink_altmode.c | 38 ++++++++++++++++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/pmic_glink_altmode.c b/drivers/soc/qcom/pmic_glink_altmode.c
index fa7ff8b929e3..383fa4d49371 100644
--- a/drivers/soc/qcom/pmic_glink_altmode.c
+++ b/drivers/soc/qcom/pmic_glink_altmode.c
@@ -121,6 +121,12 @@ struct pmic_glink_altmode_port {
 	u8 hpd_state;
 	u8 hpd_irq;
 	u8 mux_ctrl;
+
+	/* Last DP state successfully programmed into the retimer. */
+	bool retimer_dp_valid;
+	u8 retimer_dp_mode;
+	bool retimer_dp_hpd_state;
+	enum typec_orientation retimer_dp_orientation;
 };
 
 #define work_to_altmode(w) container_of((w), struct pmic_glink_altmode, enable_work)
@@ -180,6 +186,7 @@ static void pmic_glink_altmode_enable_dp(struct pmic_glink_altmode *altmode,
 					 bool hpd_irq)
 {
 	struct typec_displayport_data dp_data = {};
+	bool retimer_state_unchanged;
 	int ret;
 
 	dp_data.status = DP_STATUS_ENABLED;
@@ -200,10 +207,31 @@ static void pmic_glink_altmode_enable_dp(struct pmic_glink_altmode *altmode,
 	port->retimer_state.alt = &port->dp_alt;
 	port->retimer_state.data = &dp_data;
 	port->retimer_state.mode = TYPEC_MODAL_STATE(mode);
+	retimer_state_unchanged = port->retimer_dp_valid &&
+		port->retimer_dp_mode == mode &&
+		port->retimer_dp_hpd_state == hpd_state &&
+		port->retimer_dp_orientation == port->orientation;
+
+	/*
+	 * An HPD IRQ is a sink-side DP interrupt, not a Type-C routing change.
+	 * Avoid rewriting an already configured retimer while DP link training or
+	 * video transmission is in progress. The DRM HPD IRQ notification below
+	 * is deliberately still delivered.
+	 */
+	if (hpd_irq && retimer_state_unchanged)
+		return;
 
 	ret = typec_retimer_set(port->typec_retimer, &port->retimer_state);
-	if (ret)
+	if (ret) {
+		/* A failed write may have left the retimer only partly configured. */
+		port->retimer_dp_valid = false;
 		dev_err(altmode->dev, "failed to setup retimer to DP: %d\n", ret);
+	} else {
+		port->retimer_dp_valid = true;
+		port->retimer_dp_mode = mode;
+		port->retimer_dp_hpd_state = hpd_state;
+		port->retimer_dp_orientation = port->orientation;
+	}
 }
 
 static void pmic_glink_altmode_enable_tbt(struct pmic_glink_altmode *altmode,
@@ -214,6 +242,8 @@ static void pmic_glink_altmode_enable_tbt(struct pmic_glink_altmode *altmode,
 	u32 cable_speed;
 	int ret;
 
+	port->retimer_dp_valid = false;
+
 	/* Device Discover Mode VDO */
 	tbt_data.device_mode = TBT_MODE;
 	tbt_data.device_mode |= TBT_SET_ADAPTER(TBT_ADAPTER_TBT3);
@@ -271,6 +301,8 @@ static void pmic_glink_altmode_enable_usb4(struct pmic_glink_altmode *altmode,
 	struct enter_usb_data data = {};
 	int ret;
 
+	port->retimer_dp_valid = false;
+
 	data.eudo = FIELD_PREP(EUDO_USB_MODE_MASK, EUDO_USB_MODE_USB4);
 
 	if (tbt->usb_speed == 0) {
@@ -307,6 +339,8 @@ static void pmic_glink_altmode_enable_usb(struct pmic_glink_altmode *altmode,
 {
 	int ret;
 
+	port->retimer_dp_valid = false;
+
 	port->state.alt = NULL;
 	port->state.data = NULL;
 	port->state.mode = TYPEC_STATE_USB;
@@ -329,6 +363,8 @@ static void pmic_glink_altmode_safe(struct pmic_glink_altmode *altmode,
 {
 	int ret;
 
+	port->retimer_dp_valid = false;
+
 	port->state.alt = NULL;
 	port->state.data = NULL;
 	port->state.mode = TYPEC_STATE_SAFE;

-- 
2.43.0

