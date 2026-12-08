Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728044;
	b=t1A7wjtBXbUUBRARWAsNl3kQykdFdR6lEXGCXn5l4hSmZB5StJBYD0e0jZkY8m+ycY2k
	 jMMhuwAEWI7hWvrpyDK9xODzuJkjJRcHqTVKk4IFRI2Z87kBDS8u1svtPot+cRu0lia2A
	 o563f8FAIrTtF0KN5ThSr26w6VozMFLR0gg7+HqPX1bgNevAI0Otpc3q25a/POyYsORWr
	 aegHYBuppsS7FDymNUm6OzwsXi2YOnCHJnL0PR5JMhhLN5pM8cg1AE8kmK1Z3U2JwZcGo
	 IjGEWu66LX0w79Bo26upU7M/N09532lJokY9bMUDYhlhTfho7SsM42CCVanRHzwrOxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728044;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qJc9Znn4G8x+Zoi7aNRKBndnFMBRWJ1aN9587mIEFoM=;
	b=bw6P/LY6rYhZOcEXbfnidrLkmqLjz1L15Vy0P4+OxB3Pd35yW5sVXMXueejtJo0QyPKP
	 QyI9LBGHIvgx5AzjW5+pgjxgJQtKa+ltWzuhw7xLe1VgvDHFTf37wpua1dv4xZrk/Laym
	 pwPJEzRxs1/RPxgKItVQjJeoh9LGqy7fS+rhtlV1F9LEefmb5WzeKbA+tox00cMjsoNZg
	 R+CRQeOVq98vABeMZsBl0kjFl73rKXydby8/TdzyT520TlwSrfnsaSBtSDFWiZCjJF98f
	 2QMtmsS5ggr3PKS7lq6CaVBZDxSZxonHyQHBqFW4ymgRqO3bWvvrS97KLtU0ZY6mxHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIPF88Oj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ylfi9Zc0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39937606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39937606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIPF88Oj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ylfi9Zc0
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B85wKYx4098532
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:07:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qJc9Znn4G8x+Zoi7aNRKBndnFMBRWJ1aN9587mIEFoM=; b=PIPF88OjnwUNGqNF
	Blu7gfBehpdO5QIRXWYPQNQPWh1IYP3xXpX73aVrcWQuzCUhmgkxW7+oAwOem8qe
	zm+VO+LhsrdKMQe6wPS4WZGKLkKnDrsD5h1SEGHiyTuobhG8CxnHTPS6v1u1xEfh
	3O4xhtFyRsamovt9pJbT+ZNYG9lDFboBZUXQeLufIRKgRlM1tIOSnnTHkh1xygeR
	8uzgMechPG2XRNNhifK0G1wTUZ8hR8HTz68AbUUm4J3dJ2TzFLu4O1r/9fXxBqV5
	Qt2yDCtYHz3Gn6cGXihewmiCzhAPldfpNOjMd1priQbJ8Y0YxYGJI1RXPCwONSse
	WbVfyg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fjm60-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:23 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495af07676so655924985a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:07:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728043; x=1797332843; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qJc9Znn4G8x+Zoi7aNRKBndnFMBRWJ1aN9587mIEFoM=;
        b=Ylfi9Zc047QsFki0tOvwQGg1oE4AGnJ58KzjB7xnX4lOzoBRL+Zlh796S4WfJmw43q
         pZKY0NckdmzMSiM9uh56tdgCPNnJak5rJ06tynn3ETNzIjfRwF2Uicf5tV4f0T+wz8vR
         9XyGl/GuX26ow4jNpNBjTwxsQ3Vt6zmn9vCRGGQfasI33RXK63EGcY/EKpCi5wJFWEsV
         vsFMnhZiynDftkiwnKbaMu2yQkQ+VKd9/rLCo6rMvRFH8yHR376ROBi/bW5Io+XpuYp4
         DiTme+6LsP5+mzHViY6X43p9osdzHGGKit5xjv5QSAOcGfKIEn53lMecrv0Qp7xtzbm+
         ujWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728043; x=1797332843;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qJc9Znn4G8x+Zoi7aNRKBndnFMBRWJ1aN9587mIEFoM=;
        b=zP2y7wxr/M8/O062L8tJdpV+v4QvNCxo8QI6GucdRxTpre/5O6PVYAeiiW027OqEZe
         buNzJ0DcPhU5F8xzEL/v2jnTYg7ucfHREP1xAVL53MWGxrdynVDYNuMMWNO77klJnuZq
         i1Q9igeeInYQj7JqWpKCjFqOsb36T1QKrFeWxxTVFUrouR+kDmzFmjy0DrdlebfUGSiu
         9ILdMqCux2Jg/chp521IcFXY30Z1iEYTL5c1sVWwvzR4Ywx0Q0uz+j7XADCtNQgxryrJ
         oVNTJh0N5mMBzidHvepdh57SQSQmQ4IlbmPv4w+OTHRiV0lxDPbWA4U7NSDcBDm/WPhD
         epcg==
X-Forwarded-Encrypted: i=1; AL+hErF0a2q318EEX58Z9RvQM+ikQ0aPlLFW26eOQibIYetjkr1lRvSIMEMvX57zq6dAHcwF4K/Fdy23FTKmLj0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/59JseCvPInL8At89NABj4X6DGrFVeD5Igu4OphwKfZsqR9G8r
	qH58cPhq5J/cKHZLSkiGM35NgEzAAeg99GfpY/UMLcYoEhbLVx3oN/v+2DUtcZEyH12+4IMPpBy
	XA0x0pVIH4pHFvpdkAIXIBHWZh8bDrWLF25Cjat2VIrUWx6Rv+ibinNIoJMAXbjmQunrW29S8Ua
	g=
X-Gm-Gg: AZFdTZeDP+eZxnoxX7opVzBt+Tl86tCntik9PC4/bE4y65BGXGunFU1qMhTT6mIBGM1
	4lf1b0x2VH1YDlSusdpewMgIrgPwoXVqN+wgNApTO4uW35//knE5KqQj3rsDuvwnUwqkT5PMHuZ
	BEI75UzPLYwQ8aRkQAZ4bIDau2ZDwYNqh9fAL1HNi6Lup2OZKPIR9WBRGxjRl0IyYt+nOiTjO6J
	VD6PJD3i0PMC8lsqh7z1gaaXFDXMWrnXQ26pT8opDwcoAOqEgdbLVzzsw1e2lCP+2P6sfFnkQGd
	lpABAixm0L6f2WoVPs/TwkB+JYaX6ZD8THTfXHXYKIJSViU4z60W06FUoS3Ak3W1qPFDGHnXfqu
	YeCHTEBQspFDgmfHr98kCTP2vu9F2Z30N1bemDz3VmTibh40KFI5vqPh1jywS+/yJ05QHc06s7x
	MUepddhEp5okA8nQvCRGTyB11snl4JUT09sDWz
X-Received: by 2002:a05:620a:4621:b0:949:648c:a5f2 with SMTP id af79cd13be357-94a82e068a4mr2035732185a.74.1796728042559;
        Tue, 08 Dec 2026 03:07:22 -0800 (PST)
X-Received: by 2002:a05:620a:4621:b0:949:648c:a5f2 with SMTP id af79cd13be357-94a82e068a4mr2035728185a.74.1796728042026;
        Tue, 08 Dec 2026 03:07:22 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:21 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:43 +0800
Subject: [PATCH v10 19/31] drm/bridge_connector: suppress hotplug for
 IRQ_HPD without status changes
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
Message-Id: <20261208-msm-dp-mst-v10-19-22c4606f51ac@oss.qualcomm.com>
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
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=2989;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=eDLJtH1w6hz1gmXRkIP7n099kzuAoscS45FTpGZN+yE=;
 b=P1Xv9yfhKuUifq/MAJTQH0/MLatDLrvJ41daqFIPfj3OK64iqfYFZvQ238iHANTWfYVhxG3+T
 3RDwvo56yl0A/4ufIAcgLD8L5myboLoEAkCHajQePaO3VrwxjttMyy4
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-GUID: PTeyt2MmyvbS_rxdyXiqRJ7du91_YS9D
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17e4eb cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=XU51oE-CMt0mn-qX91oA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXzG21eZCSrhDT
 W15Z90MhwBhQXAbrJGhnIZL0s2mHbxTdBP7BeLvckNlqfP/FH1erbcoWtKvfnbPKeLbn4zaiy6j
 FQjGPmJOGLi+UuyICkBhLuwXne80eVU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX423LHOGdczkD
 cVlfLdcVz8EEzIOg6s4pxZpuO+b75P8VCm5HNbA5HlUGhxCQXN9zYfW2dcWXpOEsKYcETD9yHrk
 mM+5PXgiCXmzmoboAfmFSCe3UlIzhs1bUyAYvUuzvZFxtYZL36a5nxET80E9jMliQw869ZoGtqw
 SORmx8Z2GMLeozjsRasysWYjsMYSozH1gU+HA54t2ap+Vkh+F2E8GAQKCoU/OOSinT+3GqMRsUM
 Qy+FgmlsTrhgGQ55z+YTwWROgdoiVTJNRUMkeMmpG00HUaddr7GUWUmMrbS+8IvA+sacA8QI4t9
 BE1U2G+Nz4QQB5GnNyVHUG2SWeu7hRocv7C91wTfYl4RQNZVXxNzBuaoNMd6JCzI+qOPq2+MzK6
 wVH0z41vzNYR9s1HxWZIl+/5woMXmt0fW9456kLzKquN5Qgm8HzCR6VaVl7BdCRomXYO3H53/4p
 kOg7AlDvtLyjKgtaa1A==
X-Proofpoint-ORIG-GUID: PTeyt2MmyvbS_rxdyXiqRJ7du91_YS9D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

DP IRQ_HPD does not necessarily indicate a display connection change.
It can also signal link status changes or pending MST messages, which
need bridge-side handling but do not necessarily require userspace to
reprobe the connector.

Currently, the HPD handler sends a hotplug event for every notification,
without distinguishing ordinary HPD from IRQ_HPD. This causes IRQ_HPD
notifications with no connection change to trigger unnecessary connector
reprobes.

However, filtering out all IRQ_HPD notifications would also discard
hotplug events for downstream display connection changes on a DP branch,
where upstream HPD can remain asserted. The decision therefore needs to
use the actual connector status after handling the notification, rather
than the raw HPD status reported by the event.

Pass the event to the bridge chain first, then call the bridge .detect()
callback to update connector->status. Fall back to the reported status
when no .detect() callback is available. For IRQ_HPD, send a hotplug event
only when the connector status changes, suppressing IRQ-only notifications
while preserving notifications for downstream connection changes.

Keep hotplug events unconditional for ordinary HPD notifications. An
earlier detect may already have updated the connection status before
subsequent plug handling reads the EDID, so a reprobe is still needed.

Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/display/drm_bridge_connector.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_bridge_connector.c b/drivers/gpu/drm/display/drm_bridge_connector.c
index c3db2fcc829a..ae76cc17f407 100644
--- a/drivers/gpu/drm/display/drm_bridge_connector.c
+++ b/drivers/gpu/drm/display/drm_bridge_connector.c
@@ -160,15 +160,25 @@ static void drm_bridge_connector_handle_hpd(struct drm_bridge_connector *drm_bri
 					    enum drm_connector_dp_event event)
 {
 	struct drm_connector *connector = &drm_bridge_connector->base;
+	struct drm_bridge *detect = drm_bridge_connector->bridge_detect;
 	struct drm_device *dev = connector->dev;
+	enum drm_connector_status old_status, new_status;
+	bool level_hpd;
+	bool changed;
 
-	mutex_lock(&dev->mode_config.mutex);
-	connector->status = status;
-	mutex_unlock(&dev->mode_config.mutex);
+	level_hpd = event == DRM_CONNECTOR_NO_EXTRA_STATUS;
 
 	drm_bridge_connector_hpd_notify(connector, status, event);
 
-	drm_kms_helper_connector_hotplug_event(connector);
+	mutex_lock(&dev->mode_config.mutex);
+	old_status = connector->status;
+	new_status = detect ? detect->funcs->detect(detect, connector) : status;
+	connector->status = new_status;
+	changed = new_status != old_status;
+	mutex_unlock(&dev->mode_config.mutex);
+
+	if (changed || level_hpd)
+		drm_kms_helper_connector_hotplug_event(connector);
 }
 
 static void drm_bridge_connector_hpd_cb(void *cb_data,

-- 
2.43.0

