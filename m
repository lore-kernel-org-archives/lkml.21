Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635161;
	b=iLlXwu8FnxK437D9nBCuB+6FCKDOLinvUgt/OuQf8TnPs6qVaOWwhA8Rlf0XD+vFnHzT
	 2gpOaZ/ELM+yUiNt2/ebuB2ZAkpHCKzHChR1dD3cioFFMv2fssj2Ibpb//avPBgRcrBPc
	 zvi7ae41Dsl5qYv8NcREaDiCF5rn/Sdn4V2kUDIyVShkSeaMQam21t27s63ne6HlC7bJd
	 aNmtP0/LqTTGYReyOOQr3u57xycOAm/6PGacbk5vyzStPJYTSXcOdbU2slP5EX3MNUHus
	 9Lh5brZPTWHrO+aDwHgWGp78UNJWVTpYjURADtyhtj1VMHYNSy0ecW2+EhnlQUMO1aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=;
	b=y9MHfrAlpolOJdmzCRzSsDlt7QLufORkahH6FCCxORVTPz9/tS9zlGrjJUQd9Ip/1LxV
	 b1BN2iFL2CEwgn9p6quV/Pd8A1yB2hrIhe1j+V23028aKmPF5IPHx6j1Yx2shpe2Q3D//
	 y+wZe4TAngAp8DDyW8w/S2IDx9WXrDpiGf3LvhyYiin2PG2ZERuJkAjc/hEabw7nRr5om
	 rpUIOF4BjtfLekk0UA6MSoK66ZBx117CYRqSMcbGisiOzEczP5eqNRXdix4lbGdmUWPGI
	 j+fQWd7GC7LTkgBEwS434ICCvVemMhDJ1AUgqP/pIN0xqBDzfxspDZ4zUSh6HDHeL7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EweZ7rk4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cZRrPyAj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA9A606A6A4
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BA9A606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EweZ7rk4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cZRrPyAj
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJR8f8106645
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:05:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=; b=EweZ7rk48iwvltPT
	/SQrHKc28I8W3GeBjFcZwvcB6F+SS32GOUNJtWX0GTvq1DWHXUAyttFlNtz8SA7j
	J0PYgIlfcXkduI8z4kAk6Sj3woEUlar8YxU2P1P9kYxoRgFZK6eOYs4oK3opqGYe
	kYvdr6EvmXE8YuBqb6QrCbpdPn5jZV3ZkChqFKF7SKZhq4tPfsvqV4CPWmXE6Toe
	hPzdB5b2xuC+u5r3PeZ09N3oLL8uPg/ARdNkLUUjflijiIywyg8NO+B1K3CRG84p
	szmoGjmJMmigUZYOXZwYdEJwMmxLVptXRvJjzcD6P+fD/aB56ICSV3HnW7PhCKod
	bQnM2w==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryjukc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:05:59 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a186e39401so345891241.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635158; x=1798239958; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=;
        b=cZRrPyAj9UrTigaHAw+sJzDydRcY/ezy/CUkbq4OCGYsWUT/h0985tT7bcoT1kdhBK
         vSlD4tVZcSMq06jqU6WKfYwIkoC4Rb8PTiBQztc/JZoWO//D0zOsnqstyGcDWfimizlg
         lKHKjxhwgMlId5suIyirGCT4zxc4MwUcRpuxM617YQevG9dVvvy9ZlwmdOaIBEJKxaZE
         uHbxWuKYvpzi96YL5egsoRrTWYNtSX6d6tyZ5XxWgmuVeTU+VT8xXPPZ09o200Rso8N6
         HH6FFRpPrkxgsPRhVrKBaULyPeyg4rZUa52G4oIrhiSeTk68wnBCmcoeJkKVWVVa32N+
         JwNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635158; x=1798239958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=;
        b=fzv+Oalb0aMztwe9zrPpaqKh2oLekXfYPQc/51tvYKoBgnsR1fSZYYnoZyMINuhDd+
         oiSiE4e/j2cUdbA6pcbd+/F9iA07mTHyXgfqbXlK7gzON/pBS2wP0CJ4l+G35xTWugjS
         swqDS5FgR2VWZ23XG+oY58qMpmqQkcc+X/vlhatWys1OPQkmBHPFKy0HzR58jKcbt+8j
         bx/33QhGyPVoyH8+vNx4eeW7m5FxLnQ8hiGCrOud8Nu1HyQI5VtbEt6jrhQK4YrAceCQ
         nakSqbljzko4BfR0iNnKS3fJH4P0shla28jKwGyzpaqE+UOR/kXATgvRWN4jFp4ChQnj
         6X1Q==
X-Forwarded-Encrypted: i=1; AL+hErFTHWWONFJK2E+2nbfhO/4YyWIgHPUhbk19iIB+Wz/E1QoKvbPs9k2YGZcmzz2eSOc9+WbOJLg4mGaj/OI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYloUdC1PWraC6+B05sOHTLugs7GLPKXVYz91cPSlUwldf8+3Z
	NfvHsr3wI5UOdDFChDTc8vrXB77+hEpKA4KlxIjJjnnNNbIR/noQzTQq01QvoptU53itaIap7zB
	Z5idxR6Teoq0pqaSPuLjw8d7xo3ZAWlRhYGgNLAULhEvH82jI+kNHCFEthPLzzfrXaT4=
X-Gm-Gg: AZFdTZfx89nt52UMJB2cltvu7biXGhNmAZjnEjAL0gtL9H5ClddcPcv08oKsjj9owyv
	YaVljhpEst8mHPMhbz0o0H7Rij7h2XAlIyD34C+okmaFe/EhB8D4VeXDSYzH/EzCaCW+ZCdk5nc
	MXLdZGkQh8RUOyFdt26WYXC6ByqECPAiktXJIEudlVfQNEjENwfvnNqO6LjQYOPEM+lbfbHg/mQ
	jXA4ppfVpsID0x767fEmxfZ0C1XfJ2VrIvD43eSY8YawBlpPuGASM3XnCfp/PdOvztjvYQu+1af
	geOub4gHgj+IoOq+0LJBd4y50Dg3k2w77pr2sYAzmrRJc1JYzv9TmOqvcEzoOzWtlvO+BFcVv0W
	1MOKn17WzHRPaXNZikOeLKx9Z9M5WnLaf5v74zGivcOpSD/D/v3uveYtp3WX+8zrPYBuXaf7ueN
	Bo/9Ddk+AUdD+OZx9/n4pmK2TkwTdk5ZEV4WEObtFn3HCO6p0RjAb0A9LIlIze6tuMqxF1zJXy
X-Received: by 2002:a05:6102:512c:b0:7d2:d45e:5c9d with SMTP id ada2fe7eead31-7dd90868d36mr56415137.13.1797635158435;
        Fri, 18 Dec 2026 15:05:58 -0800 (PST)
X-Received: by 2002:a05:6102:512c:b0:7d2:d45e:5c9d with SMTP id ada2fe7eead31-7dd90868d36mr56367137.13.1797635158051;
        Fri, 18 Dec 2026 15:05:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:05:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:49 +0200
Subject: [PATCH v16 05/70] regulator: core: drop the supply event
 forwarding when registration fails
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
Message-Id: <20261219-cpr3-gfx-v16-5-1c47a84870e3@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1476;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uWyssFfwPyE4ZNyjTAcmA/vwmbpaafpkMM3D2c5JCvI=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bqHvnGR9z3da6sUzO92HL7wvFTrsE8evvncj5a8XDNf
 GU+Vc2VnYzGLAyMXAyyYoosPgUtU2M2JYd92DG1HmYQKxPIFAYuTgGYyGUz9v9Z2XEKnBast6cs
 +uAf5vfeZcKKtbc9Hhx/o+36TdZ5weKumL2cn4yj55gJS66cKrSpeIP3uqVxSd2p7OxqxbKCPxL
 /mMdUu/j8CMjOuNgsF60d1Pt0GYvza4dGWa51svkT6kyTi9PrrzCb+glkc9ocLK6+yJCXkef0/n
 toYujs/1ZLz7TNktrG6/vtUu7N2sXT2h7MOlNR5JyfX/HVmWvBpw9H/FfwLC4InJylGmaq3ffHb
 e+rkL/qDNxhL82nBTkcOfTg5IvjnxNLGVjmVzXbCLXOzZv/lU3trP1vrXPieefiS6pT2x/OeqP0
 8CZjbNKio46SCo6zZKVuPeGt3Fcavst2QfyC5QzXW9iTAQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: OkgnIove8anlgCPZkXv3eXCN03b8dif9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX/h+D2cwu+QY9
 6m4SxjyGlofBlVLb5T02ehhZF1ZZZ4GIVIThzJlsTwal138vrH/hzW6/OpSokMRv+j9H90Ox5Bn
 fLfym0MsfuvadAD8I9Q0b6PQExbaIskLIgD7x6m8tmJn9684+YauFeW++9SYMFx3iN2PhKnNAH3
 GdOH+1tsjQmGZ7Vo5a2TecPwZw2OFV0b24f7L5Jj2G0G3fuf5oCA8adVmij/vwAR8ooWmWmfSlU
 klF7rXM0h3Ls1W61k52fPpzdVKlz5wSvUkXCwXsfAcsj/8SJ3LIL3cpCQnci/KHP0wFcLu8F6UP
 ULhtkkmeNHosXaWQajUPGd5V01I20BXadiwrsxMSHdilJAcUWeh7anjwi2LO9Hzf0Df3tOovApl
 26NbOvzTm7jOY8rtYWuwlYwdKyUj1R9iHZAPx9R719fwn1iUPXW1nBfbJCrDVGMk9GpuSNN0fvA
 SzorXJfHCASvWF2pm6w==
X-Proofpoint-ORIG-GUID: OkgnIove8anlgCPZkXv3eXCN03b8dif9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX57t1ajGaC+yg
 9P2G+336Rtj9GIIM1PGfG06L7MQlaMKxIIpCeKI9tNwrD5jMxy1VXr8TeIcHEY78dmlGbCBvnER
 DIXUNHGdFfMjYARJ4q5F7Zh2AaqIFas=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25bc57 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=y_Mdrpg5IuBuByT15vYA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

A regulator that needs its supply to set its constraints, such as one
in bypass, resolves the supply early in regulator_register(), which
also registers its event forwarding notifier on the supply. If setting
the constraints then fails, the error path puts the supply but leaves
the notifier on the supply's chain, and frees the regulator with it.

The chain then points into freed memory. The next regulator allocated
at the same address and supplied by the same regulator - typically the
dummy one - finds its notifier "already registered" and fails with
-EEXIST, along with a warning from notifier_chain_register(); any
forwarded event would touch the freed regulator.

Unregister the event forwarding before putting the supply.

Fixes: 433e294c3c5b ("regulator: core: forward undervoltage events downstream by default")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index 8b734c2d9c84..d65b75c48006 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -6392,6 +6392,7 @@ regulator_register(struct device *dev,
 	regulator_remove_coupling(rdev);
 	mutex_unlock(&regulator_list_mutex);
 wash:
+	unregister_regulator_event_forwarding(rdev);
 	regulator_put(rdev->supply);
 	kfree(rdev->coupling_desc.coupled_rdevs);
 	mutex_lock(&regulator_list_mutex);

-- 
2.47.3

