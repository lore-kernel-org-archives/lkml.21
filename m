Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618513;
	b=EzjuXnjZ44qlzIh+aVlu+BUepaHw2029CG+GYBCu9Z9J3y9+LRyC/tHxEQQqTdOeiwxG
	 y41oseFGZhB89ODbSxhZd2yRY+UHdTocNVeh3j7spzxSj9tVuLkdTPY0jlcRBWRjrYfi6
	 LJmiG5uRHiLS0U5pROlaW3utVa5dhH/+5KcSWLcTeP2Tvbz/fttniVQrmdBL0w5k9eNSH
	 UtWXMMUdI68zEqFNHKC8gOApTFzwgCWX9bromNg+itVkyN4Viz6AvCp7AxZGa0E4yhJWf
	 H6X4ECTZlk+JRiDqhakOR6Fl0w20RoToI1YxdqhwyWX69gRzTQe5JNDuDs0wU7wZFDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kP+gI64LcG4NeNIlax1xyZdMxk9hZdSdggJZ0wvfEwo=;
	b=J3PpvKSoScocKw8kNj3N/St0ln2BTpMxGGG8K3Sphk5Ks5KfmwzNGt9liwlDMTN+Av3A
	 q0A3BCd1j3buyF8MrOxYdhnxYK/26TAgYD9vKzhlXgcg3Y9zF5sGz/X51Qyr5q49kiHVu
	 I8UUMvWtKdrlWrEXypuvNI/1ldniK44ugbtAxQ39hK1aYPDN8LGVOXldbtryPDSCAZfS8
	 Q8gMBaH+sOzD4R5xArb5Rm6rou7CrIco+8I4tdbxgjjgzOPU1LxtCGSZv2IRgmUlQjWJg
	 sK9xcD03v90dAv+TMG+fFJa2jEpd3Z9cU6Xqz633vCn/PuEfwe9eTPvT1oOQHSHjlAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WGyXJ3XD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EMLInr88;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5EC360A6F7E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5EC360A6F7E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WGyXJ3XD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EMLInr88
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746MWF2575145
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 04:41:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kP+gI64LcG4
	NeNIlax1xyZdMxk9hZdSdggJZ0wvfEwo=; b=WGyXJ3XDNlasrElWWebHuqga6dm
	QpZYMPekZveXyakMVF6/NTNlAVN1NmZimdlGHhS3opPCNyh0GVWfOOPwGDvPbUyd
	SBTb1scZEJkVPjwINxpJ0uROrUINFDyWoAyvpiR5zNY0CjLN9A59xhBxIaG0uheE
	HjUq17nQaOYJktRkxOODqDojk5HRN8mPO7KwJQ0NRMkfXqCMP4fCm6V03nIK3XDK
	pKQZNJ//SjQ6o1B+elQowRXoBwvHjT5xdTPWAMZfw8JadeNA02coDVuOg9dH8Ig9
	jiN0329tWHQOMOan8YYk72l3ExesiEt1ZEcqa/4wH+pO0Cd3/YWWrseqLew==
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc5hms-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:41:50 +0000 (GMT)
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71b793871dcso3484376eaf.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796618510; x=1797223310; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kP+gI64LcG4NeNIlax1xyZdMxk9hZdSdggJZ0wvfEwo=;
        b=EMLInr88QOUY1a+a4wHvw6E5bR5M4LTR7xggrG0jxznhcaF3sG+kOBAIjMAWe5lJ6g
         UgNNNAd1HJb9Pf7qL2lFnya6CljWSlX0YaCW4RZngrYXrwwr9iOHnzoJMRr7JHzQ6zkB
         RW4hrqTLmkZ6T10q6IK5EIFpBpqF8oNehUDDD39PcMQvN48L8ym2S4fuaiK9agvoo682
         JpSqq2jybVFP24TG178qioSRVQAYbUIJPL6k3BAySfy0XY9Hb6TQ4hp4xkFPI0m7SWGA
         JsA5U6rYt6Dq1jl9kgMJEiGKZmOVNcKdQNAMmsacUxM+LMUAYIQN9f2w+yGAFwGR/R0u
         3X5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618510; x=1797223310;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kP+gI64LcG4NeNIlax1xyZdMxk9hZdSdggJZ0wvfEwo=;
        b=vF/N/4BC45c26MDNYIX6UGUElbqsj2lqg+zkHKXKe2+u94OaFcCIYvhM4BkOrxBwMV
         /iC0t8TWqM3fYBPNeGt/tUUwEWtXmMvyq9g++fQlny4ysvN028BZqit9LEyNBka1d0Si
         QHA+J0Op75q645ZXzOJ5bJmsWfY8qUo64ikX9V+rwVerVVSKmoWJ18tM/n9F/e0y1Kp7
         a59uoi5CGHQYyU2ia7Xy8VWJa4RzMSGS4h7gy1Z7pbQxQ2U+d6+TonVT3uRFDSIkdRae
         +J6U/v/M2Om0pex4bCRKU7hO2PT+K+ivtZDeBnOvt5+1MO72LXQhE4StBXL8j7ol3/6t
         DAlQ==
X-Forwarded-Encrypted: i=1; AL+hErFh4pwkMwK+Kx1SrfGE8ci1Toeklj2S/4r83Z1vZ49tijObTlFmbKsjV9wltyvBALQlasi4SbjIP8xBKI4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FiwSLQ2/HrU9LUANhPqUv2bEX1teE37gbmrx7XBeyGnXwRujV
	qz9azR+Pb8o5L83hUoRb7bZ1t1siK6mhPfkcve7Jw5yICRwU5WOVo09RCO+xr0o7tEcjk7dajo4
	DNG05H4Pqoqy8Qy8Tux2mDk5aU5Ezm7gAMEZA3qQk4y8+rcxgkvdX75olP7DvfMgvCEdnHdIToK
	c=
X-Gm-Gg: AZFdTZdJ1UVzPfx2CmVcy0J4wedLriaBMJ1Y3By+ZcaDHqceF82Bdqy88tFpEzY3PWO
	RX6jFb4QscncHWJ66NnfI+QJ5wDPWfDMdf2/YC6gtaBInNAGPya+u68TQ4wgA/wJg0bmbYv4DIt
	Mbu3FyDttSnThf1/npYBizTHy8xDw8a3XCFDa27VNtEt7/M/DTg7EtnSCbbgsw/ZqVmzJTptKiv
	g4GrTNr0RUVQiCKmThFQ1AFJWwFWo3eCKtEOu/COXI8b0KcvbYmcuzHfF3KMrSHdHl4uASjFASw
	50gOiHB8g0yiZCruWAIRrGmTIWWBGQcwlFJCp9V/ai+ZY3gk9xM1eNX076hBofNrak9eu4j9oXo
	COiJUPTwrSyk54eKOF8OXFZRcqCr+++kBvG2qBCEo97WW2gZeMXS6gowzkVr7QgnYeemVGn/PFN
	+z8hftq8jeOaNQQSAoxROYzQL8G/8=
X-Received: by 2002:a05:6820:5208:b0:71b:e2fe:5af2 with SMTP id 006d021491bc7-71bf21c49d4mr6479481eaf.78.1796618510121;
        Sun, 06 Dec 2026 20:41:50 -0800 (PST)
X-Received: by 2002:a05:6820:5208:b0:71b:e2fe:5af2 with SMTP id 006d021491bc7-71bf21c49d4mr6479472eaf.78.1796618509630;
        Sun, 06 Dec 2026 20:41:49 -0800 (PST)
Received: from hu-eserrao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm9673591a34.16.2026.12.06.20.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:41:48 -0800 (PST)
From: Elson Serrao <elson.serrao@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Peter Chen <peter.chen@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v11 4/5] usb: misc: qcom_eud: add role-based EUD control
Date: Sun,  6 Dec 2026 20:41:28 -0800
Message-Id: <20261207044129.1730979-5-elson.serrao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
References: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX0alObuRHuwI2
 7u20nIN0Ex+X9D1D42VapJkrHiAzy8OQ54zARJ2VMeeHFk5CE5LRepz0sW2VLIrEP9c7Z3j3hjQ
 2qCJhpzy7m3y1RNSHj9MwifBtZM0XOs=
X-Proofpoint-ORIG-GUID: wWz7sxIvBrf1a5eclhdq0_x_aFu7kGxI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX46zSIghfWJ7Q
 fynbOWLrVuk14xFu9sNYjbDYEATNLPTlWiz+IMt+K80px6uQ78xRKeuWqCMq44rbbBrlvcK2UGU
 ibv+q9MIqPS4RO7L1luI/53kGd9a5hxYBPJbgE+DM9Roy0fpXt688Vs5c7omnWjMQ5tZ9VvewUK
 OXPxZ/wDJhKK5S2OTgwrs4en/eHMCtXRlNAwnkDcBd3XGYtB2pkZisDJOC1iTEkQsmuhtjMs8w0
 ubJUvm2UZK0Pqrxf9qZfykeD8/ZbEC/lMYyWf0ZmkfddQZlLhH+e3LWg+iqFbzPgUhp7fF43Oc7
 7LbKDIQyDeRbN75JA7PVb2xMw4M0nKXCb2yncT2ZRyrVLnqRQ5OWjoA+ucGTFwdBzqadgK3bemL
 +0ge9l+SCGvG47fSejOC3jcLAn/+yo0ZrsBD5ts4R+cktqPUL9hLRpSDQmOFqTdGW6P00Ak132D
 YnuhMTQ411YkAdRflIA==
X-Proofpoint-GUID: wWz7sxIvBrf1a5eclhdq0_x_aFu7kGxI
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b16390e cx=c_pps
 a=lVi5GcDxkcJcfCmEjVJoaw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=YKK-c5bBAu3nLoGgrlsA:9 a=rBiNkAWo9uy_4UTK5NWh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070010

EUD functions by presenting itself as a USB device to the host PC and is
therefore only applicable when the port operates in device role. Keeping
EUD enabled in other roles provides no benefit and unnecessarily keeps
the associated PHY resources enabled. Furthermore, enabling EUD in host
role can cause the USB controller to misbehave because the EUD hub
supports only a single upstream-facing port.

Address this by treating EUD as usable only in device role. The
role-switch callback enables or disables EUD as the port enters or
leaves device role. A sysfs enable request made outside device role is
recorded and honored when the port subsequently switches to device role.
Additionally, synchronize EUD state management across different paths to
avoid races and maintain consistent hardware state.

Reviewed-by: Peter Chen <peter.chen@kernel.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>
---
 drivers/usb/misc/qcom_eud.c | 70 ++++++++++++++++++++++++++++++++-----
 1 file changed, 62 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/misc/qcom_eud.c b/drivers/usb/misc/qcom_eud.c
index 9566e5373b9b..2e2cf8b48464 100644
--- a/drivers/usb/misc/qcom_eud.c
+++ b/drivers/usb/misc/qcom_eud.c
@@ -16,6 +16,7 @@
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/slab.h>
+#include <linux/string_choices.h>
 #include <linux/sysfs.h>
 #include <linux/usb/role.h>
 #include <linux/firmware/qcom/qcom_scm.h>
@@ -58,6 +59,8 @@ struct eud_chip {
 	struct device			*dev;
 	void __iomem			*base;
 	struct eud_path			*paths[EUD_MAX_PORTS];
+	/* serializes EUD control operations */
+	struct mutex			state_lock;
 	phys_addr_t			mode_mgr;
 	phys_addr_t			tcsr_check;
 	unsigned int			int_status;
@@ -178,17 +181,33 @@ static ssize_t enable_store(struct device *dev,
 		const char *buf, size_t count)
 {
 	struct eud_chip *chip = dev_get_drvdata(dev);
+	struct eud_path *path;
 	bool enable;
 	int ret;
 
 	if (kstrtobool(buf, &enable))
 		return -EINVAL;
 
+	guard(mutex)(&chip->state_lock);
+
 	/* Skip operation if already in desired state */
 	if (chip->enabled == enable)
 		return count;
 
 	if (enable) {
+		path = chip->paths[chip->port_idx];
+
+		/*
+		 * If not yet in device role, honor the userspace request and defer
+		 * EUD enablement until the port transitions to device role in the
+		 * set_role callback.
+		 */
+		if (path->curr_role != USB_ROLE_DEVICE) {
+			dev_info(chip->dev, "Deferring EUD enable until port enters device mode\n");
+			chip->enabled = enable;
+			return count;
+		}
+
 		ret = enable_eud(chip);
 		if (ret) {
 			dev_err(chip->dev, "failed to enable eud\n");
@@ -226,6 +245,8 @@ static ssize_t port_store(struct device *dev, struct device_attribute *attr,
 	if (port < 0)
 		return port;
 
+	guard(mutex)(&chip->state_lock);
+
 	/* Check if the corresponding path is available */
 	if (!chip->paths[port])
 		return -EOPNOTSUPP;
@@ -307,14 +328,18 @@ static irqreturn_t handle_eud_irq_thread(int irq, void *data)
 	struct eud_path *path;
 	int ret;
 
+	guard(mutex)(&chip->state_lock);
+
 	path = chip->paths[chip->port_idx];
 
-	if (chip->usb_attached)
-		ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_DEVICE);
-	else
-		ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_HOST);
-	if (ret)
-		dev_err(chip->dev, "failed to set role switch\n");
+	if (chip->enabled && path->curr_role == USB_ROLE_DEVICE) {
+		if (chip->usb_attached)
+			ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_DEVICE);
+		else
+			ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_HOST);
+		if (ret)
+			dev_err(chip->dev, "failed to set role switch\n");
+	}
 
 	/* set and clear vbus_int_clr[0] to clear interrupt */
 	writel(BIT(0), chip->base + EUD_REG_VBUS_INT_CLR);
@@ -326,7 +351,30 @@ static irqreturn_t handle_eud_irq_thread(int irq, void *data)
 static int eud_role_switch_set(struct usb_role_switch *sw, enum usb_role role)
 {
 	struct eud_path *path = usb_role_switch_get_drvdata(sw);
-	int ret;
+	struct eud_chip *chip = path->chip;
+	int ret = 0;
+
+	guard(mutex)(&chip->state_lock);
+
+	/*
+	 * EUD is usable only in device role. Power it down for every other
+	 * role to avoid keeping an unusable module 'ON'. chip->enabled
+	 * preserves user's sysfs configuration and is not modified across
+	 * role transitions.
+	 */
+	if (chip->enabled && path->num == chip->port_idx && role != path->curr_role) {
+		if (role == USB_ROLE_DEVICE)
+			ret = enable_eud(chip);
+		else if (path->curr_role == USB_ROLE_DEVICE)
+			ret = disable_eud(chip);
+
+		if (ret) {
+			dev_err(chip->dev, "failed to %s EUD for role %s: %d\n",
+				str_enable_disable(role == USB_ROLE_DEVICE),
+				usb_role_string(role), ret);
+			return ret;
+		}
+	}
 
 	/* curr_role tracks the role from EUD's point of view */
 	path->curr_role = role;
@@ -489,6 +537,8 @@ static int eud_probe(struct platform_device *pdev)
 
 	chip->dev = &pdev->dev;
 
+	mutex_init(&chip->state_lock);
+
 	chip->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(chip->base))
 		return PTR_ERR(chip->base);
@@ -539,8 +589,12 @@ static void eud_remove(struct platform_device *pdev)
 {
 	struct eud_chip *chip = platform_get_drvdata(pdev);
 
-	if (chip->enabled)
+	mutex_lock(&chip->state_lock);
+	if (chip->enabled) {
 		disable_eud(chip);
+		chip->enabled = false;
+	}
+	mutex_unlock(&chip->state_lock);
 
 	device_init_wakeup(&pdev->dev, false);
 	disable_irq_wake(chip->irq);
-- 
2.34.1

