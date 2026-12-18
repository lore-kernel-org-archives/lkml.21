Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635281;
	b=WET4VpMpxPNU1VK3f5xxQ9DFYcnEhPIghw7qfBUwJQVqLPrVYZy8i5aCnGTgm5GdC1Ke
	 W6Dhu9OW9peM0xBJL5vEJbjTmyMvAq+Fh9RqZKAKwi5ETwyY6ooQYn9C+2efgswZA2udV
	 0hQER176v8FGjF6SyRltlec206BJ3rGhsezqofycp3zf7Pg2TtJjzMwlJ26tr1ZNY9+bo
	 6lK1y0pD2pIuUFE2KWJkiCHMJ8nfBbxynMXZLEOWWuPhvwAYv4U3EZ9RSCjYD0MakJef6
	 6UlgzVQje47dcf80ax2e1vmVKxQ5Nb8RI9pDCHcYFkb6NSGrufeJPNJc4NtBdiRqPnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635281;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7TRCp+2VmkhRuxqCB7gbUxTT8orfSfk9gEs25F6qoHg=;
	b=3qhlw+021oj/iiEHJmW8UAp/5kFDDxWnslLcbt6NxKKbDhSAcJWDW2DYI1Wz27gy85FD
	 bDk8IzTXhbqmpUscTQTfWewfxwY8FpuvlFJhGbk1aGiV4rtUrq0yiLXUf1Xkweqf+JsAt
	 TOCEumdc6rFPAO/QTfSYJDcrMkzY4J9lbeMv/2aw9gRpjtBi60CBambxHQ8S/yFUBV3LT
	 hUARbk2o4y7IvUkJIMJ+fTE3Elw+urWhLLf4Mc+fwTu+iv7sTl0m2ZR/0aarr1JuRpuVo
	 RWYChUUgIaLJsEaUTT+4C+coUY0o/UK8Nd6RcW0jgEroYEJcMi1GnVfmCEyoB97TRzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mkpFCdIE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gCwx3Izx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A0660A6F7B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A0660A6F7B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mkpFCdIE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gCwx3Izx
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJXEB03158563
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:08:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7TRCp+2VmkhRuxqCB7gbUxTT8orfSfk9gEs25F6qoHg=; b=mkpFCdIE3GaqvYcb
	4jPXzTvLAjU3cyhJmY/9eekVtcYF9+XCIPdQ6Hcu/+UNg8gvPVTK7kxN9P5rgZld
	DcxSBxiz+LjSxmOmWS8TM6ft4hc7zGN9dGXV5wWicyyI9Mad7xJeBPhYn/9ZrZvc
	cqYpsx4ge2/5A2nRcBBH6EQbhbd5qXUy40DAI3Ew2Q0oWOBfKYB90VYbEy68TQj6
	Rao88KVkkEwBGI2EUuWLXqkMV/s2wLXPa8dkz0Yney+7cGxKE/sXy2RxRVwfPb9P
	Isu9gAm/Nv36LU1OaJMdsPnYE4KW8qVPS3e6WKDlrRl86Q0urnNlcD0bSLfaDkZh
	P2YG8w==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb3c8m98-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:08:00 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7dd8e051bcaso56359137.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635279; x=1798240079; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7TRCp+2VmkhRuxqCB7gbUxTT8orfSfk9gEs25F6qoHg=;
        b=gCwx3Izx5tyERzE1XNHBlzXafI3EHd1uxxJ3tjQNlz5Xh3dgwWlJSyrwBM2y4vNzz6
         9LOllvqWRgphpUIZ1CbWXdNKRiYCFy46entR2nLW3ODHFoMhUXk+NeGqxNqxAdoWZSQt
         WWtSRb9A9uJUmEaBfyYQq5p+ninQASluC9Z3k/A5hHhD+Z1FNlsiYaxXdPiCbcKclkaD
         ZsmL3Pks9eYs/XNvCAQk/kwnUhzobLkajJKKM+oOHFaoSQEedWo1MkGeHvNxlNHry67p
         ECrPRXjCDoKzSAS49Oe+/SSxw3+k2RHoV4ly794ZJZryU5MVB9EE23K2r/oh8t+4x65g
         pL5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635279; x=1798240079;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7TRCp+2VmkhRuxqCB7gbUxTT8orfSfk9gEs25F6qoHg=;
        b=gKdDPRA5y8aR9ntwVJExlCG7txLn8RLFAKcMmJwBAaujhtt5czGjPGLKxr9HaWPnFk
         yssDxfBovPvkWbCf6clnFFq7QnK5bIyqSNllGu4pMphyjKfH7pCrH3LgrfiF07jH3dTT
         NjpebHkx6eJtc2J/WMw9k7GIl/pTuhbwUl6wWIawVIDimAhjSDnQcHdt4CbcpjiN1zTe
         KiVarSn8OR0GgbxoKvXkizqmE5gtdgoPLI855/HBVL2lTAUqr0pxKtR4AyE5LPnU2quL
         XclTQfEpwUJR0g7lPyBPpZn3/od88rzfvBmQO9Onx3YoChWcPFZj6+OF0ZungyS+c+tK
         2hQg==
X-Forwarded-Encrypted: i=1; AL+hErHka2Tiy3sKFZWKfQhzY/e2Z/qKf/3dzvpMmA0RP8UXgUKB6F+hw5alPVHl18smH6jzaVFcKXOyoYVC4kk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEl3xo1R5w4plxCNjZGM83R+Tp3AHqW78E9uQ3Rvcd7YnkCFA66
	u1WBiwQ/wq/7aK4UboNr9KN4e2iALSTAsjvMfbWiTYx71Z88PKDxm0eMyoI6gcH3oeqiPzEXXQZ
	ouHZJaPZls7jUVZzUbycUoKFt8SoLiMwNracqkCUvZ8ckNq6dPqJMVpp5SDPOwoq53Ag=
X-Gm-Gg: AZFdTZeZM0ES000dvVt1p5wh5PK1YwvW4r7eFbidNLvbFJ0yf8eDJ5TPx+Otr7IGueA
	Fe9VVzBH41BTXIpnrxd8qaNzhIF7/tKUn70ZrkEKQ1KO/st2HuZqqB/WM7fgYKrFA3wE4tZBBem
	UhJzz73NzFrlvcHljRpCn3/XQ2AUUrFHpm6n7Jh5W1miuk9qjeC4MhNjEqDBbL7opHi7hs3MiEE
	XbHpHw4ciDUan6xGdScw2wO55XXG4bMtda4jVQYxLO9qmyIGyLNpxFpt7v/kMj2Xj/lV3TXjYmD
	nvWX+bo7gMBvC7i4A/siuY9i85uxbQ1CpRb2R567nWFcv6MmlFKVNwj9wgnPPeI8Q+SEzgWZEo0
	3VcN8tmlTeZk83dEfNwxJKDOlGKW9pP2WzaDFou/bzSMvnDqtVHp7hr7OryGd0TsMxWkt5knQVn
	uKuoe3zLBDW1hrkr7DJ/fPuxJ7VJjHGSdMlASYUWkJ4KomPcBgNgEV6+aQ1COiCk2HfJX3XYZu
X-Received: by 2002:a05:6102:688e:b0:7db:2005:4c14 with SMTP id ada2fe7eead31-7dd90909887mr62614137.33.1797635279301;
        Fri, 18 Dec 2026 15:07:59 -0800 (PST)
X-Received: by 2002:a05:6102:688e:b0:7db:2005:4c14 with SMTP id ada2fe7eead31-7dd90909887mr62586137.33.1797635278815;
        Fri, 18 Dec 2026 15:07:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:30 +0200
Subject: [PATCH v16 46/70] MAINTAINERS: Include new Qualcomm CPR drivers in
 the file list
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
Message-Id: <20261219-cpr3-gfx-v16-46-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1268;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2Dr1j3PoD14ai6BVn1IbGo6xj2IvutukedjdfoHOKgk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbw39n81t2XhNaaLr0ccQcyQHS4COrDBKkWg4
 Evi9pFSKIKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8NwAKCRCLPIo+Aiko
 1UkuB/9PZNDyVtlHx8XUdBll3RMNY/2syVqu6dvlusDdZSk5AFJzd+5EI+4lNvswrA1ewsvRu8s
 0CtI50Q/VgYcE1Of/ZZqAldSDiVZvAQXv7WNJqxIl92MAljhyoyEVUVGaimO+buluPBhYJpUssZ
 zE2B98OZWo1tQH5nfHVTKRa+MXs8BQwtpTzVRewMjrV2mn1ThE8Yf5c2GVoxRwHEJy8hTYJfp2L
 sBybEDjhGEv4TcUItcK+Z1cTSHdYQwvfHGJ9qYsR7vezcHmKVd23XByDZwglQAc11regNW24GKS
 bmBFKZEePVohVLW6oQ2AqmR6YDepGWhIw2wFQ2MRI6Tg2Nu5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: NZpv7gyTJuumTWoq5pcYiI7S7aeL3ZGw
X-Authority-Analysis: v=2.4 cv=Sa9i5fRu c=1 sm=1 tr=0 ts=6b25bcd0 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=9JzLZ8vFzxP9H69fwZ8A:9
 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: NZpv7gyTJuumTWoq5pcYiI7S7aeL3ZGw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX7dcG6ZAZNQio
 UkE9hjsVZ3O1c+Pllnn7vhyzK/fIzg+HSkFUDgIUVIBj7H8B6jY2AxtNIqxlT6BrWSjuXAvABAX
 eQxUvd76ONK06ZL71ZUWZPlAd3RiR3E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX41ZNN+y4G/8E
 5NxWntm41Ozs1Fp/HMjzcIPsBCkyz0NpOACj394CNZhAoto8Ax5jj3NkwIfrK+vt9oDyasSr657
 Td12v1H0T+R0beYJsS6zgkqhNw3OOEP84n70Nvm2LabLE2/8L0GRRNxQGu540PEYjBYeyDluYhr
 a1scvmmdyp3tlxjBJ2kgNU1fVaOJQnukx6CCPhS6pzUjhWxfcBA32VjZxgGHKnSdn+rmdJDmz6y
 IHDu2BReR/YSA6dEEnj10kr6TyRz5OYoj/yH+tTw/dxsIIk+0eTNt/+VjgUfdenktQod4S/71aY
 r3KwtkLHr4G09uleH5j+W/Q+9lyHOZaojWibHbHisdPDeb+jck2gnmBKibLlzkqa9VHMpjP6u3z
 di/GxxoR3sB6m5lHXRwH4Is/qjVZB+d9jlOVYj8Cw0tq2zkA7QTj/5rIDcK46ZZIR5cItjxIK/Z
 YlI5WRzwr7SemHEXijw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 malwarescore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

From: Konrad Dybcio <konrad.dybcio@linaro.org>

Expand the Qualcomm Core Power Reduction section to include the files
concerning CPR3+ support.

Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 MAINTAINERS | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index fa56305fd424..42255b0ee9c0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23444,7 +23444,7 @@ F:	Documentation/accel/qaic/
 F:	drivers/accel/qaic/
 F:	include/uapi/drm/qaic_accel.h
 
-QUALCOMM CORE POWER REDUCTION (CPR) AVS DRIVER
+QUALCOMM CORE POWER REDUCTION (CPR) AVS DRIVERS
 M:	Bjorn Andersson <andersson@kernel.org>
 M:	Konrad Dybcio <konradybcio@kernel.org>
 L:	linux-pm@vger.kernel.org
@@ -23452,8 +23452,10 @@ L:	linux-arm-msm@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/power/avs/qcom,cpr.yaml
 F:	Documentation/devicetree/bindings/regulator/qcom,msm8996-kryo-ldo.yaml
-F:	drivers/pmdomain/qcom/cpr.c
+F:	Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
+F:	drivers/pmdomain/qcom/cpr*
 F:	drivers/regulator/qcom-kryo-ldo.c
+F:	include/soc/qcom/cpr.h
 
 QUALCOMM CPUCP MAILBOX DRIVER
 M:	Sibi Sankar <sibi.sankar@oss.qualcomm.com>

-- 
2.47.3

