Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728100;
	b=DfXjZylPvO7Rmsnn06GtZOk4Nrirgijjycdc0VEbfjdnpixmNM1eEHsNefcbZ5+DT9pB
	 Ue238ZOUsOCbZCzCqljtV10KQ6Jlpl4rUU9oNjbbVj8H68LBad+zravEIsNmymmR2Zz8J
	 UIW5gUeL0d6LDuLbISEpAUnHNWdmV6ZXUkz5iMDsoZCaZOZ7EXemQHWuNRFKokQp/8yTa
	 sx2A7ubBTHVWrTlasySi7Z9Uo61p5I5wARNhzB1HQtpl2wixHo+P6qG2z1Houq4+YBp34
	 qjp0is+aPIMHoe0zJGCYd+xqOa8AXTauHBTdDWK5RVDgGvSWvItFcU5e9fsYhLL54jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BAi2HcCoZPfm9u5f0TkEdIqemPvU82GyDy76tqb1lBI=;
	b=tM8qN5jqOv76DqqNlqAcqDxtXtO7Pt/I1eX2hlCy8tl8xUOGymbZJLYOBkKCETZF0MhG
	 yV8rrCtJe+d2DcsvaKfEy8+HltQ3tXWA1A3M9rQcYvq4RRRRrIz4IfmyznVrgqayvGHPM
	 MPYT0NhG5PHM8okXnmpj0hoA7aj5dttWaKmhPQfeIBtGrPhXSID7WuLLCOXDUx1TP3wog
	 SrNjU2k46V8STTg7G1RSzTQT207/Pvy0csYwoN9b9KBGpW68GjAH4w91sHYS3NB3b95OU
	 3Qsav18k8RtOi4NDgzoXLy5iFV9R+BAhSBGbi1EoXTEx+NQldEMcXc53OZA5gQCNTAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NjE61n+Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N1mg0XGq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E4CD606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E4CD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NjE61n+Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N1mg0XGq
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88R0Bs2100393
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:08:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BAi2HcCoZPfm9u5f0TkEdIqemPvU82GyDy76tqb1lBI=; b=NjE61n+Y9NPJ41O6
	3WzGmbBmUKx7V39H4zI0yYZqPMKnDEKfVcmzWETmGX+BkO9Amz2ciUnIW4a7c1JQ
	9sXzXafHD/1W6H0j1aaipORDKxg1Rd/r3mw4iEPVOnUwNozOMSufUJ32R8uL0PS6
	Q9saY10hy4t42MmjK71CjSE10Kc+EtmDhhm0qCBceal0Za9ouomiAI56Npz4Rwhw
	MN403G4E8g7HaqHnJg+Z9TQhCTuAbj/FxkK3Soq5XnyFvxOJUWZgLX9MhJtjJowQ
	LxhSJFp5an+bkPL2XkyvT4F/vjTp+NXr4mxPdAL/y2XX/d82mfGhBW3+GIxWosDb
	slhiig==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4gj9q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:08:19 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94961511b61so734478385a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:08:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728099; x=1797332899; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BAi2HcCoZPfm9u5f0TkEdIqemPvU82GyDy76tqb1lBI=;
        b=N1mg0XGqqOy2wQ7g10Vb3nvY04wGT2yP7etDjwzZDA6rX/cExx1nJ78d4g+vWccuoa
         GcnymqULn7Y4E7LGRalsx9CHBOSVwtvC7LhX0WyKDzBTIwVpiFOaH1Cwgy3Zbm4G866k
         PHpGqXiiVXNNL66cZ2SJfoqLxsoKQKt61p/In+lMWhf7blwzVhZdLf443LA8EX1YR05G
         4NvW02ecdN6ytgPhsUIPB3iNrKWD2JsN4iKoX3q6LvLQir/EJrH1NZ8ekwyX27cORnww
         5nT3yFk+ogKE9sMDvk7F2DBdcsgWWx6D5DJ1fivFH9BtuN8iaKuFRhWcHwnkbEwA7dr1
         32AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728099; x=1797332899;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BAi2HcCoZPfm9u5f0TkEdIqemPvU82GyDy76tqb1lBI=;
        b=0XCM6xDHWLcHgJuwXM5ITp19RwC4IWaGFyz+0g5HnY4EhWrLOvyeVRABhOu/KY0z/t
         EIa0xkx+MAJe5r301mFrwYT8hC2LMHWg+gy8YXMJRsFwXCkPNJ66Y2mc+axcfnYSLwFu
         mnb2pfhoPvnQgXnHeYDSO9WxYpVyPr+GG8InspEMJKvhidCnmji4cT70GqcYtIOdcBzw
         PMqD6oohURw0Ub5NgAdgLrIaXjAlsFhcGyAA3rgr6Puls9CKnX4ibBOo5VY6Ev28qIv4
         rF0faVkU5hQR8MRCzfMDIP6+NiyVPGVrGE94HAzX8o2VNBh2AAmCXSMIW0/2TVWgBkVb
         A6+g==
X-Forwarded-Encrypted: i=1; AL+hErF7lwxch+joUFqjj1xKvep91B+UOMlRVNtojvgIqYixPUBhdftqduENfCwncSDVCQcCGOR7zLa2bNzNc8Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8b8PFBEtOheyS0jGiY0xXjUG313It/EwsTSuObvaEW8RuSR3uO
	u33Fwu4f7BA+QrAKkLoMwID22pZCP36oblnIgIb2Q/Qq0Vpn1z6sSzzyWbrSW6m6piTQjkoXg8+
	9ZCdjxdNCvNRd/5RMdBURGPxEOJg551v5M430bmY7QEMf9oe2uALfLa2bPteu8yd+H+XzwWwB/c
	I=
X-Gm-Gg: AZFdTZdWRDBeDx7izob4MV4OUxQHpDHf3CU2DLv814OtPSsal9x1GUb+Cr0slVLfZz4
	nDg6mJnhUkpW0ov1Asq33Hlokbll1HzSshGY11gK7lIr4UPZiRnvtqVkUpOK4l9g+dtUqMDA2Oq
	13cz/RP9ROHk1zjz3E2N2BrJA+wuQ1WucnPIc2YGrrQr39Ah1u96SgUYkbwcPuc7zypq+Ryw+FP
	i2iU+zm5r3PEdjFY1fQO6IP1JeZzk6QgjSvfSdJWIqZrpl/FnIQgRo99o/3yp7cjx6/FbBYYwfn
	f73pcR/1yTB7BsfDo0MZF82IYJ3iUByb+jHLLdAQOiD5OZm38v73lr4yOoL7EHSRTgQOa1e4yxj
	2HRq7xL4TWlLdkAhb5/3lGF9Jj/1YoEzHuGo2FYD0kUd+M7iPR0mg4/0BDId4+RPi9VUNKDsEdn
	iavEj8lHOzQRW1ODBUju2RBw+UldPsPrdNdrHz
X-Received: by 2002:a05:620a:3710:b0:949:6bee:1b4a with SMTP id af79cd13be357-94a82de66e7mr2065131885a.64.1796728098595;
        Tue, 08 Dec 2026 03:08:18 -0800 (PST)
X-Received: by 2002:a05:620a:3710:b0:949:6bee:1b4a with SMTP id af79cd13be357-94a82de66e7mr2065129085a.64.1796728098036;
        Tue, 08 Dec 2026 03:08:18 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:08:17 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:54 +0800
Subject: [PATCH v10 30/31] drm/msm/dp: suspend and resume the MST topology
 across system sleep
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
Message-Id: <20261208-msm-dp-mst-v10-30-22c4606f51ac@oss.qualcomm.com>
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
        Joonhoe Kim <26rote@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=5041;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=m6IBDL1aoJyS4pDknI/xpSIoHu4nNqnlwAYSSB5/h7k=;
 b=r6If1ksuHXXWaCvdvd/7gPjlI+t7lIbAmn85q+nZ45e5JmWdKBY32r+C/hxvM3wAN14ta03Go
 7FBmhQ5ZXDqCD3T66wnLX5kJT4kCrrFqgyUh40QaMt1X2RBNsRG4+RQ
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX986/6Q31ZXP3
 P95Jw9MhV0xuOT4Dfhig6gheUTF/3RBMiqrr/mLvEWvBt9c7AXJCD6SMj2gY0BjtR94VCdvVZh6
 PBhumnBZEcFJlf7yXBSxo80qSmFKwmg=
X-Proofpoint-ORIG-GUID: odmzoW5D2z6PyPDZcJKxuwnJiyfl-0NI
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17e523 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=UlgM9rMqOliUWA4Fwf4A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: odmzoW5D2z6PyPDZcJKxuwnJiyfl-0NI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX1ulHjr/xtYWo
 mhsI3Nvu/Mxnfox3kBscG4kgXZlsBiB45g1pgQrnHQ0f8G+4MsQkM92dFoHcf6GZc/FSdw42YnI
 zZ4mfmaxE2sKZhCVH5sBIMxYc6wnfXxyk8IxTqOaBPPRGKivseTcID7ZOSoaQ0oxABeVLb+uFJf
 fVjSOHcTCkWcGwBywuxPiLswfFwxWDkgjPtZ1EQgPfnsaGRt+ar0UemNMOD73uphMin7eL72R0j
 wnGoQeSP3yj77uOrL2cIR/5/Z8zuBZMHGiRCviPaX9AoGCEM3hixaeNsqBMx+Go7LlLW+jdnphM
 rRAJgsUgQe0Iio7NMGye6RvXIIoctdiCQ0B2IjSzwID22ZHo36xYptlVaLg3b7/wxhgSOawEKJj
 H5UaQa8guqb2hnKJuM3w8ffizhoZBOr00rpaTGFyFvDWMSLCQHSbjJf3Ou1sdOEftatJKH9xFPP
 5cQe/2Iet3PBLF2BdUw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

From: Joonhoe Kim <26rote@gmail.com>

The MST topology manager is not suspended or resumed across system
sleep. Its work keeps running while the controller is powered down, and
on resume the streams are restored on a topology that may no longer
match the hardware, e.g. if the branch device lost power or was
unplugged during suspend.

Suspend the topology manager in the DP system suspend path and resume
it before the display state is restored. All streams have already been
disabled by the DRM device's .prepare at that point.

While MST is active the PHY is kept initialized so that AUX can read
sideband messages. Release it while the topology manager is suspended
and initialize it again before the manager is resumed.

If the topology cannot be resumed, handle it as an unplug and send a
hotplug event.

Signed-off-by: Joonhoe Kim <26rote@gmail.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 59 +++++++++++++++++++++++++++++++++++--
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 14 +++++++++
 drivers/gpu/drm/msm/dp/dp_mst_drm.h |  2 ++
 3 files changed, 73 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 1e34345d124a..0993423e2c74 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -732,6 +732,9 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 	if (msm_dp_display->is_edp)
 		msm_dp_hpd_plug_handle(dp);
 
+	if (!msm_dp_display_is_plugged(msm_dp_display))
+		return -ENOTCONN;
+
 	/* Serialized by modeset lock or mst_lock. */
 	if (msm_dp_display->link_ready)
 		return 0;
@@ -1510,10 +1513,62 @@ static int msm_dp_pm_runtime_resume(struct device *dev)
 	return 0;
 }
 
+static int msm_dp_pm_suspend(struct device *dev)
+{
+	struct msm_dp_display_private *dp = dev_get_dp_display_private(dev);
+	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
+	bool mst_active;
+
+	scoped_guard(mutex, &dp->plugged_lock)
+		mst_active = msm_dp_display->mst_active;
+
+	if (mst_active) {
+		msm_dp_mst_suspend(msm_dp_display);
+
+		scoped_guard(mutex, &dp->plugged_lock) {
+			if (!drm_WARN_ON(dp->drm_dev, msm_dp_display->link_ready))
+				msm_dp_display_host_phy_exit(dp);
+		}
+	}
+
+	return pm_runtime_force_suspend(dev);
+}
+
+static int msm_dp_pm_resume(struct device *dev)
+{
+	struct msm_dp_display_private *dp = dev_get_dp_display_private(dev);
+	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
+	bool mst_active;
+	int ret;
+
+	ret = pm_runtime_force_resume(dev);
+	if (ret)
+		return ret;
+
+	scoped_guard(mutex, &dp->plugged_lock) {
+		mst_active = msm_dp_display->mst_active;
+		if (mst_active)
+			msm_dp_display_host_phy_init(dp);
+	}
+
+	if (!mst_active || msm_dp_mst_resume(msm_dp_display) >= 0)
+		return 0;
+
+	drm_dbg_dp(dp->drm_dev, "Failed to resume MST topology\n");
+
+	msm_dp_hpd_unplug_handle(dp);
+
+	scoped_guard(mutex, &dp->plugged_lock)
+		msm_dp_display_host_phy_exit(dp);
+
+	drm_kms_helper_hotplug_event(dp->drm_dev);
+
+	return 0;
+}
+
 static const struct dev_pm_ops msm_dp_pm_ops = {
 	SET_RUNTIME_PM_OPS(msm_dp_pm_runtime_suspend, msm_dp_pm_runtime_resume, NULL)
-	SET_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend,
-				pm_runtime_force_resume)
+	SET_SYSTEM_SLEEP_PM_OPS(msm_dp_pm_suspend, msm_dp_pm_resume)
 };
 
 static struct platform_driver msm_dp_display_driver = {
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index a551602a8b72..99516ae6e645 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -478,6 +478,20 @@ int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
 	return 0;
 }
 
+void msm_dp_mst_suspend(struct msm_dp *dp_display)
+{
+	struct msm_dp_mst *mst = dp_display->msm_dp_mst;
+
+	drm_dp_mst_topology_mgr_suspend(&mst->mst_mgr);
+}
+
+int msm_dp_mst_resume(struct msm_dp *dp_display)
+{
+	struct msm_dp_mst *mst = dp_display->msm_dp_mst;
+
+	return drm_dp_mst_topology_mgr_resume(&mst->mst_mgr, true);
+}
+
 int msm_dp_mst_display_set_mgr_state(struct msm_dp *dp_display, bool state)
 {
 	struct msm_dp_mst *mst = dp_display->msm_dp_mst;
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.h b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
index 4f2848c34fde..4e8c2443f101 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.h
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
@@ -13,6 +13,8 @@ void msm_dp_mst_mgr_destroy(struct msm_dp *dp_display);
 int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
 			      struct drm_encoder *encoder);
 int msm_dp_mst_display_set_mgr_state(struct msm_dp *dp_display, bool state);
+void msm_dp_mst_suspend(struct msm_dp *dp_display);
+int msm_dp_mst_resume(struct msm_dp *dp_display);
 void msm_dp_mst_display_hpd_irq(struct msm_dp *dp_display);
 unsigned int msm_dp_mst_get_max_streams(struct msm_dp *dp_display);
 

-- 
2.43.0

