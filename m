Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861836;
	b=05nIAlK56RoFVIzfuKzmZABEqOz0NW+zwWPm2Vg/TDQfGj5M2hU3jV0Ld1qfsFBU42mD
	 ClczxEDiQsmyGYaC1dRmDIbgO0bhBNLedk6srCJ3zzXN0uZmsI94Gv2vrZ2CGI1/SBkhF
	 rTkduILJVrZbsKx+E4ZBsp+pRegdbE3flPbmuCCCeaxnNWqq+V8YlcrV4Mlqe6qO1jGzX
	 z/JFfDt+RQGgMaamhVAJn32wlnUqnlhDVTFAkTRc/a8L9uUOQ1mrALi0SmXjNnW25A0om
	 /lBv9JIxrcV0k/++EratXNH8bntUzRK2sfEK8I85QTKJowtxziZ8z0R3KzvbexQA//A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861836;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xHNZmv481Xh3ballqJ0ajyMiwSFBpXQnur2olfNnzas=;
	b=YQ1WDozIQ1OCef9oMp2dq1zsoDnzZ4ETTzOHjc2vt5JVITKncQdgvRrCVr8d9Q7ncFFZ
	 Qf25qzUU4G3NFOcJx3fNOFTxs7qIr5sbzzcV0JTeB/4gwnB/V/TSki0+xgNeCFQSEchit
	 fhQrL184ViQyFu18pvmCjz7bZOYlNtvFCwHQlInCOmYJHTPXfrY3QfDwd+qUEQ8olazZa
	 TemLWaeqXKfYa9OpCDRBgoYJdnRjWfe8bma0UY6W/3g+m3c6EAOLmFrXgqYwmW3QE7FDP
	 SoXqJKX8/3riUmBSTUw8nxJ6Ry+viILrGVJbff8Pds8b0lLsP6rs2ntUueH4V9BgAtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="o3p2jMo/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xm8gPDuu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F23606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F23606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o3p2jMo/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xm8gPDuu
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUwQ7345442
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:03:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xHNZmv481Xh3ballqJ0ajyMiwSFBpXQnur2olfNnzas=; b=o3p2jMo/iVELPyzG
	ELxLc9lxrd9ehD5NGdbwrbXvRpHKwYvPWFytO84zMKJBXQHXwJvSOAems4V862vA
	KCoHQP0guWfs8s3AG2sckU4yMU5H6ThysM2/VVfJayJ3BitMj9nV+iYAri8zLg+O
	tRoDKVkQZosEC8tO8hmEM0i1EKKBhiC8BN8a6OAMF4CbpVEY9HKFOf3Z5e9vzka1
	bAnsrvQvDi//ZU4Z1FnFRdIOm5MbOtdruVaClFiGAhbeafv6P6Z1nPSia7NMvVur
	ph2IIRYT38opvrg4LwkiALBLWz23vSTYbgdi1M1zyIgBhiOAXW/+MnvhZ6wADPEm
	LMO8Gw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu0kk6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:03:54 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f1470fce41so3998809e0c.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861833; x=1798466633; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xHNZmv481Xh3ballqJ0ajyMiwSFBpXQnur2olfNnzas=;
        b=Xm8gPDuuDtPtJavy0l14Oux7bZ+j5BQrJ2fcsPRb9u9izi6Icj3k/bbRoOuhlWaEJd
         36Qe0VHrw90xiofBfoiTqVby6KcStpZ3UIypJCQN5vyNuYV0EoAx7BmckTA1zV3LPvOv
         tNOHhELAp616TUfyJY/Ifsa8+IDm/YP30q/4ZCldOxWhNHGgd5KfCAzZlSmFZ5JVr5R+
         zUj9i1UV+dp6wQTBv3utntoQnIijxL8ukKvjiVoftdQ1fFGmoWvJaQC4f2L/RTiPxKWy
         T2JbrQdc/7Vp4d/SY4xfaYlg7qfreQ4oKIWDwmn/gjHCYKpMG1HQOrmL1XISxg6j8MYy
         6+SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861833; x=1798466633;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xHNZmv481Xh3ballqJ0ajyMiwSFBpXQnur2olfNnzas=;
        b=Cq1WzvI3LpZW/O/CssW+9IdhJmsiomYTJ/OfnflR56XBGHuJKNX4gXgM0BzgRItRta
         LErvxtJkAomRm33K7ZWzX/g6HwbdOZIuf9G1Q0TjHkmg93attbf/XT2U+xe6NH/YV0f1
         Yppz2bJ7z8j9vFNjfEGs49ezyNmgmS9r7hsDCkGgUVbu1U2Rap+rbHI1VqpcXB6b+Cjf
         RT69jpk7F4Mh6qZmrHgNLdOWm+5xXi8OEp0cqw4TFVaqUsrv2199xeKwrYtGLxwVvhnD
         wVh0yGcverQ19bC5oU8dtCG0+uN+B1EG7Zq6dOynimpOYhQtJ7ZV7YbN/WxlWKlD7wQF
         zLYQ==
X-Forwarded-Encrypted: i=1; AL+hErGPXqhjstd4j59t/7F/KKk8kwu02xzJ+eKqSaEIG90F/9hBTdg+R6H2jPnJVrBBSfdtslSc1fdskuV7CGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbjAcq4Bw2OWO1DbVoAtx8COoUj/shn86/W9Ho+QSLEdZ3Xw9J
	M8MOW1hWcYI+mZ/fxmtmo9rSlLbS67Rk4h2QaPaPHot+IskPWwquVruc9srKWRarOrFU8AfK57K
	cvungJVrE92PKPo2DWWUP3m8HO4NHSxae4QUjnr3hvFv5sX6lFxAa9Z5/KHR7X0hbeg4=
X-Gm-Gg: AZFdTZf87aXVTHTacOYeDr+PTaFaHfiE9lyNoNMJllG8sT6DDulbjYwqMCp2OWpGrr2
	nnMoh24DwToO+3SzgUffqcyqxtcOJlWGqH+E57xUwbkGhbIsULYdg0pvBzPJlNnPXaGpPIDaii6
	RfLUckhVjSDWAwQea2T4N60qXLnpZrvvC3+36ujH0m9tbIue/tTJhU/r1YYGREbckjO4aY64sxB
	1fv+TKa3a9y8I+zPDyk+V6IzkVLuFxI+hvhSQhRcSGuwOt9zCqzXHVzX536CXHPkr6IpE0cJPB3
	hE9Izbo69UIHp/I8A0twm7BNEhWap/SjkESLIlf1RjzcUn5S6Fos/WV3uQ1xJQ1MCeHBIRWXyZi
	xdcYyAIjC3dt8f2M+ERiFnuVvPVy8KlajSpnXyvA9wwPQNnwJ7HCvGJk8aNUjWrdgaNHH98F4SF
	gAAS9bqg==
X-Received: by 2002:a05:6122:e22a:b0:5f0:464f:32dd with SMTP id 71dfb90a1353d-5f1d9f308ffmr2350525e0c.15.1797861833208;
        Mon, 21 Dec 2026 06:03:53 -0800 (PST)
X-Received: by 2002:a05:6122:e22a:b0:5f0:464f:32dd with SMTP id 71dfb90a1353d-5f1d9f308ffmr2350469e0c.15.1797861832761;
        Mon, 21 Dec 2026 06:03:52 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb184sm171842166b.29.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:51 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:30 +0100
Subject: [PATCH v3 5/9] drm/msm/hdmi: Add support for PM OPP table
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
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-5-cc003c7f5175@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2697;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=bGsGKP+7o5v6vleMy0ZzTbvDvoe9zJgpJdLOZfzhNz0=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTHBfCJqM7OecOLp5tyA+pi9GWUDxFZHNK5Jk
 M5HbHD1LtyJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxwQAKCRDBN2bmhouD
 1yb8D/4ymaX6woIyngQx+TFzr+v+HbAqENpzKkL3+DQts1r0sj7VVXwPPVCCNYgUkFdd/YLnopO
 2WfbtJSNdRFbW6pNZYvZilawSMTvwnwAfhTV7vDXarAr0woeQNrcsXolEWHgi+6uLz/liz4oyd5
 hlmgZc/ljOd1LjR/GisAvswSrEL9jHwEi6Bn0kGSdbKixVZh9p3MJPkf2zMvu+GwGPaZzzP/eNj
 EXFkgRrKv3pOmFKCUrxV6i08vno9LS5BJ7MXKgO7UNzzx/XfIalksUV32814UjLc0FmgaG40aS9
 Qb11vCR7jAEHg/WKecltSgbBhYlGuobwS1zL/A8OVLkT43Xz9hvy3GWUnKHCSPrBjT1DlVK9HZe
 dhW0U02xCYxw/I7YCcmJQe40E44hjEemtrdpTzUDM9eHZk9QteNrwmvKGTRCX9GeNHFKzyEu6A8
 BjA37dVcmE0M9qjUlOeJ1smgqPDEX2twf8LbYt4Waq4gLBdo8DuF/iu1YQ7ao0zT/2djb3Pf50p
 uWmk/cQRsl/lbkgPgwF/1yq3tvFAHVFVng+IRrBYYVu6mf+7p2BagUEldPPQzupORmoCQ+qz8BP
 A7MdBXX86Y3BCP7Bjudg0ALN8HUE8z5MT81lrPYNS2InLCKnK3QUsOyIE0b8qSct1heOTc69+Hr
 qMhN8q92g5Tam3A==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXwkgJ4lJ8Jv/h
 DSmstlitT1YjAF719x0FogwRheZJO+lrQTqfXoF0lt7M/o5MaW4SFGFJ6kebmeN+5PE8Bg7awLt
 pfo5GnnVUFGaUvHRWeVw4qzH5qANDIW8gr+/E74LIOw0Gh/tGtxsEPUqlGjV3J7C4+pawHGiPr4
 NwN8FlXXXsSHtogLFfD7NcAfqA56rRJB0awDIv46fh787elW/8A0baOijKvzphWjtn5yG/lg6Ge
 +6V1QtRe9Gq1Lu4XLsvfD6zYazO8VJQfDYSHrDavfZNIS83oaCo308lW70Pvm36YXNgjWX6BpnG
 X3qvsmXle9JgEF7d+LxMo1+k8aVFs8BmvEnUDDaJGBMoNJxe1wRgiw7gG80l/q04ItNhzwgtH9N
 cYNcqb2QDK1u1tm1D/KxfArPdMYjGrTWjBS8wtmTfV+tzwU88KoY5Mp6aBb5Wx8SiGHDHpZ8X78
 jj8DOH63ySITTxw/TPw==
X-Proofpoint-ORIG-GUID: G83UaNdAHiAueuVoJwgyUpDzRl3Ch8Kn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX3hQC4Hs/1XnO
 HELS3lXwlSYLjRnheuG4X235T3jiCJXUNQrao9iG3wdfFEDRVRLt9jdjQVfqomwZ6TTe6KWiYKb
 vjodQTrVTfkuBIZl480BZciLkZ7rqug=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b2931ca cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=okbY6iKQDyIq8oE6p24A:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: G83UaNdAHiAueuVoJwgyUpDzRl3Ch8Kn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033

Allow scaling the domain rails with PM OPP, which uses the pixclock
("extp").  This allows proper votes depending on requested HDMI pixel
rate.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/hdmi/hdmi.c        | 12 ++++++++++++
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c | 21 ++++++++++++++++-----
 2 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/hdmi.c
index 6c41d064b440..45815d59189b 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.c
@@ -366,6 +366,18 @@ static int msm_hdmi_dev_probe(struct platform_device *pdev)
 		goto err_put_bridge;
 	}
 
+	if (hdmi->extp_clk) {
+		ret = devm_pm_opp_set_clkname(dev, "extp");
+		if (ret)
+			goto err_put_bridge;
+	}
+
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret && ret != -ENODEV) {
+		ret = dev_err_probe(dev, ret, "invalid OPP table in device tree\n");
+		goto err_put_bridge;
+	}
+
 	if (!hdmi->hpd_gpiod)
 		DBG("failed to get HPD gpio");
 
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
index b5f31c9744c2..ac60afdad2e2 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/delay.h>
+#include <linux/pm_opp.h>
 #include <drm/drm_bridge_connector.h>
 #include <drm/drm_edid.h>
 #include <drm/display/drm_hdmi_helper.h>
@@ -30,18 +31,26 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
 
 	if (hdmi->extp_clk) {
 		DBG("pixclock: %lu", hdmi->pixclock);
-		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
-		if (ret)
-			DRM_DEV_ERROR(dev->dev, "failed to set extp clk rate: %d\n", ret);
+
+		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
+		if (ret) {
+			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);
+			return ret;
+		}
 
 		ret = clk_prepare_enable(hdmi->extp_clk);
 		if (ret) {
 			DRM_DEV_ERROR(dev->dev, "failed to enable extp clk: %d\n", ret);
-			return ret;
+			goto err_pm_opp;
 		}
 	}
 
 	return 0;
+
+err_pm_opp:
+	dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
+
+	return ret;
 }
 
 static void power_off(struct drm_bridge *bridge)
@@ -62,8 +71,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
 	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
 	struct hdmi *hdmi = hdmi_bridge->hdmi;
 
-	if (hdmi->extp_clk)
+	if (hdmi->extp_clk) {
 		clk_disable_unprepare(hdmi->extp_clk);
+		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
+	}
 }
 
 #define AVI_IFRAME_LINE_NUMBER 1

-- 
2.53.0

