Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861836;
	b=F+8cn8KuBHLzDXNBWLXn8XN3t1jEOJQQGsRMuGCgPNnmAxeNTtTWftTXCajqVDyPz7ow
	 dA0c9RB+VtfsDT6lwv4wTaajdAHF17GmbYy2sa1rteeWFaHUHL9DaFMi+GWam4Sxwx+2l
	 54rVtsQXv94vhmGGdJuipyLGzwU2fD+KVJpD5vvKKZjwDpwPDj0YHPciqKPSSQMn5i301
	 BvEip8TKNyH24Fw3PUH1kXG7N2F7UbuX0bkQ8fzaGGQj1GIc5m9gkSGuTy/dEUC4cz+0D
	 SuUWZ0r20TQqYV7NAFO+cMwD/jjFcqrsizlCuBMr9oU5w+c6QkqFyC78e1rJM8ay4qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861836;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/ZZk8BqadcVRAzetqjUKFWDH2Ne/syEJ7SW/bUz2gq0=;
	b=IkxpnWg+1iw3TjiyFaiSdxJeDaSBWkdTpDDfWKjvpfR4al1oGpmwZf/6jzVO/PWpn2+x
	 6v358ny4hxZEwzX7252hIOjmqT9rmpXk080W05fgqgl7RgwqhUAMxB2FVkhrHQgPchPr8
	 lybA7P34feQuc6mgg2ksHniRXMGBpkkH9dj6jaKCNWBcXXioM+XaXHjf3tlEyX8yj0ww+
	 i6tdwc3FT0wlSFH9xs+Nmc9MFfinP4QGxFXSRaVSWmZXeND5G01kWHmmq+4Q6vGr2Efhj
	 o+CfpG3IOaYXz/sXwN384+tI3lBfPxWqQxYoDboiTUir36ZcZch31nCqQWIu780H7aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jMT9XF1R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gXjcc3Zu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88509606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88509606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jMT9XF1R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gXjcc3Zu
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUvOP1289108
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:03:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/ZZk8BqadcVRAzetqjUKFWDH2Ne/syEJ7SW/bUz2gq0=; b=jMT9XF1R5egcbibR
	2KXkBSwwBTPsnm8e27tA8NKwn4ku4Y9NLgXR58gXhJsFpcFTJyn2iOBlvD1JRoiD
	H81peotQZk50SyakCRlYSso10K53r79t4GsiKfjGCtOWzXrea6pErT61FM3vhMqj
	GHhqRiok5P8mYmpJWpvJZH5KDP3Bfll5RfWX0u/GnX2wUM6Ac4pjLaZ6LsCxtPrn
	JoTe9jcdA9Nkr2t/klPMzwrLGrfToZG7tbvfu3AEOdJJIXWD8sgTdU2iH2qOQtUa
	+SsEdZ2GxKS6Sa5HeUToJSKno00aRoEAEmJDalvL/lkKQKIjgPPb8b3EeZ8Qkgik
	fkezIg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx91pk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:03:54 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f03d2856b3so1057206e0c.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861834; x=1798466634; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ZZk8BqadcVRAzetqjUKFWDH2Ne/syEJ7SW/bUz2gq0=;
        b=gXjcc3Zu5pmF3r2n90mOKqMDUG3a1w3V1FUwjUzjPpy5EDIcFipwu7GxH8u8WdKzRp
         35XCDjkrKFcpiPAlcW29yfu2fYOqrR/q3wFg0o1DaWg8SjMD+PqjycqxMn9SKECagLLt
         af08fk/ejVTUM0rB9SaLF0GeX7LX39RKjJceUKM5mreAhH0E7NY1Z6GzF98l5Yi1gRm7
         NEyLOiPYvvfL5DZwjFL6F/k/O5UZWHoWouCj1CuNMRPxPGvqkhjTvDo5nA9a4YcO20sz
         oxcZMAqAJcn/E58eCFM48wCuVJ2doAZb7ko0/ZVQRAbMa+AIeKnmkY04nCShqQHR4Nv1
         hgOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861834; x=1798466634;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ZZk8BqadcVRAzetqjUKFWDH2Ne/syEJ7SW/bUz2gq0=;
        b=VoPkTdmlLuOhCJkm+T+LIyWICrPKt7Bw3IZClpPa4tqYBnjWXVZ50bvE/BbfHQITbD
         gSZ6v4YGTN8WMyww1mhL2q0VrvZxoscHD6VQQ+IpCNyGLBk9+CbzAzovDUBFzX3K5SpU
         r+VDz1NMzUwGnFf0kxr385YVTtKuG95hHIOatjYOQoozat0TONHV8q/g/6NI8mQ5uGlN
         PXLZ26yWVSvO23HOSOlrgRvGTGcy3jpo4C5MV8erkhltA++ZsSywWh5GsaY00tGK8NbF
         j0iO/0kNNCL94j7Rxjc+GdI1fvGW9t2PoUKNnakLZePTAoGNcBjwLIBMTKANHfW9K32J
         igIQ==
X-Forwarded-Encrypted: i=1; AL+hErHIsRIQZHlCBxHln0FE404hrfCBzQp2oyP1J4yVr4OHPq1V/chIWS73jB8Dx0LwWMnX4KiwX1fbvjHyPf8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiAqOUucWjP7PTZp11I8d9EjeLZAPX5avS/TekHGYqsGP51WIy
	HSYtQwv8lNoA0oFka9cVGT0asm/rGC7RjarWhc1d796fT9mj6Y9XfOQhCCLZi53yj6KTvGVFBkm
	8TTTxS3gIC62i/+rGFIZTV1hkXtYLL+H78rP+oVX4zS8SnaK7hQ5v96K46+aDI73l6ZBpx5AeSM
	8=
X-Gm-Gg: AZFdTZcW7vADSMjETBZwTujTPV/RWk1PIjjTAVOi/3+KHtWGQkIvnpm0hbfMUi0ROjT
	YmGepZPWQOOd5HxZKx+tdQQ8w9p52T3nHg5Oyh/cmfrU5UYjiUQbiKt55KGvvLLV8DEOWzCks1q
	qBZI/dqHDLK8ePswCYP02ducu8e0QsWYTJesUkJloPZt+7lSLRnLaIgcqHfqtr453XWCRTAZNp3
	a9Q0PQt0La+tqfnY94NDOkZSpTf96BRG4GZ9RU6ijc3MjoSfnhBIgOyyOs4gGctJYQJZMQF3bEb
	7pS+xh8VUo/crZOPKtKA1Ts1UIH3PuvHgk1QADvXku9zO/NHRlqwWmpWaxlbgba6qDvqBXgU5xo
	7oAEFTC55UmstU2IllKTQlk+BewcXBY3ssR53vHjNMbVdL4XbNg0thpecEWxfwvghjj6xf7q870
	ERRGk1pQ==
X-Received: by 2002:a05:6122:490d:b0:5f1:c90c:6d08 with SMTP id 71dfb90a1353d-5f1d8879808mr1866504e0c.2.1797861833690;
        Mon, 21 Dec 2026 06:03:53 -0800 (PST)
X-Received: by 2002:a05:6122:490d:b0:5f1:c90c:6d08 with SMTP id 71dfb90a1353d-5f1d8879808mr1866463e0c.2.1797861833067;
        Mon, 21 Dec 2026 06:03:53 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb184sm171842066b.29.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:51 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:29 +0100
Subject: [PATCH v3 4/9] drm/msm/hdmi: Split PHY init from power up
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
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-4-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5774;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=h/Qzod2oISo3eMFyUEVjUWuSk5Bal2UK1RQct++sfC0=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTHApWehI2pxIowDLcM6wYHqBTqMLWOeCUAlJ
 cl1J62aPxiJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxwAAKCRDBN2bmhouD
 1xp3EACEDAcWQP9PlpUemeF7XZdniRx2srT2AuOi4qY/Ij6cKGH3FdPbbvZPTgT7rzau8iG7TBf
 GF/07YIsDTsGyuckdv/Tt55PypmsTUqJFPUHAGZ1Ll632xZM0nX+UhlctqMIjTPEstCDiu6DPgh
 SqdHmNyQEgUQK8yH6a25r4cli+U0ocMtUD43NnuBFlGHRyHNNGdFHC3NPN//api+MBWLUs1OWCt
 7nlXMF6Ub/mmW8ETxr+kp2OSEBWmWKqkCZMs/LzWOEanfVvQgkmA9Szg/wZ2a9JqKnVnrTQ9+FB
 JEa8xu8NRYz4jdEKKCDlERt72igDBQLVsv2rdkhAKhBYx1Mwf3MLlRF2/OVunIq5lHMkxuDX4A5
 9KnhGKMerTGY90oy+HquhooPEIL3vwWzKEwdFEnrOxFnUfHgq5LE2oJLBZhkx5wRpxuvoEyJHEI
 8l/vlgW2Ju8OJUj31jhyIg7aBFaInW0CTkm2j3sWCB9BVJIwAU9spUJO7jUQBtEpDhPfU1TNEvt
 rew297HUk+alp0KMvUrkTeAlWmZGbKwDLcHOo9gjQRRqm5nnsc6Nvn2tRhupzQ8OxDeeSJ9DE8p
 G3zTxiBJzOKJ8F1t/uCDsBqyxVW5OJq3BWAci444WYCQusY4uCAXlQGjj17x9XGkUO94fgtCxss
 ASBARMD3waTgJ1w==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXxlhJTlz01Odj
 /Ti2/ox2Sp4h9f/ATgVT0TdYAchJeUmaIiLihcxk87ICYY0ExjtO3dpD4/xIIW/908cZnwrzoHY
 FzYKY8wPvoK5ab2CjMaMdjy5wTmHlf8=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b2931ca cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=05d6VaHTnKNHruZ_zX4A:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-GUID: CzOi6kFkhtdwraU-aiHbz3o-sgzRJEVJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX76A70xS+OsKQ
 ycgnHB/HnmKeiuIKvdLQpU4YSCVya3XHDbqhaW1UIIpx9wWeSM+RmvEa/3h/++/FhTc7p/DTOiL
 mPYlBq95bAnQ4f9dte0A5k7Ye5/pVpu56Y4sQghoPRmF4iWxt5VNQLIuALqjrNbAOSLA2LNHPpR
 JQCG1auu5YRsDGHQ76AEE/cKVTMt3PgFwGs1EuOSeBa1tVq2jqahjA3n4FhPNK2zsofbhK0JtZE
 7+KiQ53zSrNvbTu25Bn1pq42JEQzZ/iq4BYL4W7kkkv90PFuS6c/i30hO5cnvCTVjw3A0A6Iyor
 OCtBV6z5pRGoQL5J/1Tf260af+i0ia8vc9SytzpucFem9mFfVDciT3kWCo8Y7iLm949MiSGYnBs
 k6Y/YgGllydgOeW2kFo8GUHhxZA7goLdd0130p9MaaULJzK0o5GJbEXQihDMGCvaHkdFHNIioy+
 cyVi0ki49MK4ffHC35Q==
X-Proofpoint-ORIG-GUID: CzOi6kFkhtdwraU-aiHbz3o-sgzRJEVJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033

Future Eliza SoC HDMI PHY and HDMI block require certain clock
operations, like reparenting pixclok to HDMI PHY PLL, once PHY is
initialized.  Similarly to what is happening on Qualcomm MSM DSI blocks
since SM8750.

Rework and split the HDMI msm_hdmi_power_on() into smaller steps:

1. Leave untouched logic related to runtime PM (power on the domain).
   This is done only once, guarded by "if (hdmi->power_on) {" condition,

2. During every msm_hdmi_bridge_atomic_pre_enable(), initialize the HDMI
   PHY with new msm_hdmi_phy_init() as it was previously powered down.
   Currently no-op for all the PHYs,

3. Similarly, for every enable prepare and set rate of HDMI pixclock
   (extp_clk).  This will also reparent the pixclock to HDMI PHY PLL
   later and should happen after the HDMI PHY is initialized (point 2
   above).

Commit should have no practical impact on existing devices.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/hdmi/hdmi.h        |  4 ++++
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c | 43 +++++++++++++++++++++++++++-------
 drivers/gpu/drm/msm/hdmi/hdmi_phy.c    | 16 +++++++++++++
 3 files changed, 54 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.h b/drivers/gpu/drm/msm/hdmi/hdmi.h
index 436d4f9fe346..306b988bca72 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.h
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.h
@@ -151,6 +151,8 @@ enum hdmi_phy_type {
 
 struct hdmi_phy_cfg {
 	enum hdmi_phy_type type;
+	void (*init)(struct hdmi_phy *phy, unsigned long pixclock);
+	void (*deinit)(struct hdmi_phy *phy);
 	void (*powerup)(struct hdmi_phy *phy, unsigned long pixclock);
 	void (*powerdown)(struct hdmi_phy *phy);
 	const char * const *reg_names;
@@ -186,6 +188,8 @@ static inline u32 hdmi_phy_read(struct hdmi_phy *phy, u32 reg)
 
 int msm_hdmi_phy_resource_enable(struct hdmi_phy *phy);
 void msm_hdmi_phy_resource_disable(struct hdmi_phy *phy);
+void msm_hdmi_phy_init(struct hdmi_phy *phy, unsigned long pixclock);
+void msm_hdmi_phy_deinit(struct hdmi_phy *phy);
 void msm_hdmi_phy_powerup(struct hdmi_phy *phy, unsigned long pixclock);
 void msm_hdmi_phy_powerdown(struct hdmi_phy *phy);
 void __init msm_hdmi_phy_driver_register(void);
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
index 49587927e8a5..b5f31c9744c2 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
@@ -14,16 +14,20 @@
 #include "hdmi.h"
 
 static int msm_hdmi_power_on(struct drm_bridge *bridge)
+{
+	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
+	struct hdmi *hdmi = hdmi_bridge->hdmi;
+
+	return pm_runtime_resume_and_get(&hdmi->pdev->dev);
+}
+
+static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
 {
 	struct drm_device *dev = bridge->dev;
 	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
 	struct hdmi *hdmi = hdmi_bridge->hdmi;
 	int ret;
 
-	ret = pm_runtime_resume_and_get(&hdmi->pdev->dev);
-	if (ret)
-		return ret;
-
 	if (hdmi->extp_clk) {
 		DBG("pixclock: %lu", hdmi->pixclock);
 		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
@@ -33,7 +37,6 @@ static int msm_hdmi_power_on(struct drm_bridge *bridge)
 		ret = clk_prepare_enable(hdmi->extp_clk);
 		if (ret) {
 			DRM_DEV_ERROR(dev->dev, "failed to enable extp clk: %d\n", ret);
-			pm_runtime_put(&hdmi->pdev->dev);
 			return ret;
 		}
 	}
@@ -51,10 +54,16 @@ static void power_off(struct drm_bridge *bridge)
 	 */
 	mdelay(16 + 4);
 
+	pm_runtime_put(&hdmi->pdev->dev);
+}
+
+static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
+{
+	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
+	struct hdmi *hdmi = hdmi_bridge->hdmi;
+
 	if (hdmi->extp_clk)
 		clk_disable_unprepare(hdmi->extp_clk);
-
-	pm_runtime_put(&hdmi->pdev->dev);
 }
 
 #define AVI_IFRAME_LINE_NUMBER 1
@@ -303,6 +312,20 @@ static void msm_hdmi_bridge_atomic_pre_enable(struct drm_bridge *bridge,
 				msm_hdmi_phy_resource_disable(phy);
 				return;
 			}
+
+			msm_hdmi_phy_init(phy, hdmi->pixclock);
+			/*
+			 * Re-parent clocks and set rates once phy is properly
+			 * initialized.  OTOH, TX DATA on the phy should not be
+			 * enabled before clocks are configured.
+			 */
+			if (msm_hdmi_clk_prepare(bridge)) {
+				msm_hdmi_phy_deinit(phy);
+				pm_runtime_put(&hdmi->pdev->dev);
+				msm_hdmi_phy_resource_disable(phy);
+				return;
+			}
+
 			hdmi->power_on = true;
 		}
 	}
@@ -336,9 +359,11 @@ static void msm_hdmi_bridge_atomic_post_disable(struct drm_bridge *bridge,
 	mutex_lock(&hdmi->state_mutex);
 	msm_hdmi_set_mode(hdmi, hdmi->hpd_enabled);
 
-	msm_hdmi_phy_powerdown(phy);
-
 	if (hdmi->power_on) {
+		msm_hdmi_phy_powerdown(phy);
+		msm_hdmi_clk_unprepare(bridge);
+		msm_hdmi_phy_deinit(phy);
+
 		hdmi->power_on = false;
 		if (hdmi->connector->display_info.is_hdmi)
 			msm_hdmi_audio_update(hdmi);
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c b/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
index c805724dfda7..9a91151d7e4e 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
@@ -104,6 +104,22 @@ void msm_hdmi_phy_resource_disable(struct hdmi_phy *phy)
 	pm_runtime_put_sync(dev);
 }
 
+void msm_hdmi_phy_init(struct hdmi_phy *phy, unsigned long pixclock)
+{
+	if (!phy || !phy->cfg->init)
+		return;
+
+	phy->cfg->init(phy, pixclock);
+}
+
+void msm_hdmi_phy_deinit(struct hdmi_phy *phy)
+{
+	if (!phy || !phy->cfg->deinit)
+		return;
+
+	phy->cfg->deinit(phy);
+}
+
 void msm_hdmi_phy_powerup(struct hdmi_phy *phy, unsigned long pixclock)
 {
 	if (!phy || !phy->cfg->powerup)

-- 
2.53.0

