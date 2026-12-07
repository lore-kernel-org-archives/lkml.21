Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619651;
	b=qN9OEd0SQbr8LnVc1zZNhXGTDQSpU1rYXiQfnyiYU716VASM5f4Fa66xUMQOLplNzeFq
	 0Y5wCZOOdNsEa47Zl0pznlOP8iPVJzwL7ubBd5CZf4t2zmAXT2++9R2Mi+awE6/okS5cl
	 tZZgKOMBs8hQgc0ns8AUEenEtYKHqKPah/yN2wvpp2bgg4AqpBqGzqA3yfuRyAxHkSziO
	 y6IEGPyscH1K6f4oVdl0Dp6FTAYxAZAvrou+GBKpPDyD1Jzw9QuCiHqPUeHpeXQ7+upSy
	 sZ/t1yFXt5920APK9/3l6Qwu6lBzhWSZ0W3x+ycHAnMfM6UIRZO6xPZnn+1qK9NqiaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619651;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2xamIuegJ/oOulIs97YshXYARi7V2vf2QyDXGAOx4xM=;
	b=r2AFi8xc0SJenP1nfrfr9NCcLYSoSy8d1SKQprbdOIWpmjDxKnVP1RUGMSxLoX5k2nC1
	 InxvxkurIbebdp7DfttZQ6fkW7SkzkbgcmeItFhouTmbGwGEOoqGvK+kA4l+XrS4+KDnC
	 6rckndOaAW8fHwUTnZboYC4VxMxna8RJ7CtE3ZuHLu0ekrJCEPWS9Sxm32p2aqf0YmPFS
	 q6qgIDEDbozsfrrYigtcW+O7bbyqusyvAY4bwWbrlEqb1DZjjjwFclKvHk3nz7wNdnk3u
	 2QDGt3UCJfsVAMkg9X2W9KWvU/+P7NDBP1ntX5UeMcsLjgtaFDOZscBgdivdKR+OJLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hOJZGv8g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YZN+pV+X;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C8F606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C8F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hOJZGv8g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YZN+pV+X
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7473nI2481585
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 05:00:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=2xamIuegJ/oOulIs97YshX
	YARi7V2vf2QyDXGAOx4xM=; b=hOJZGv8g8xK3oli+y7uUx4H8DuQf/MVZtCFkNQ
	Gijiisyt3Of0I/R3nDE29CD/T5vWIcoK9x3iszI6g/Szpsb1wmDCQphElhCg0ZRS
	ATwdj28nTFp6+oZUic7ayVWsZdkLA5JWvvZdk/AIc8StoMbFPsxHxf+x3Hc7Oksk
	HzPkQufgOa2m2eztmWywx0XxfVjee03dq0QaGNpaQXAZDlknNrn3tQ+Liq7pZAeE
	aJZ7t18II0PNZUSbTPoMT96GmML+Cyahh7l9nx6U17ljjA8aLyMLbCELtVeBk0qp
	+D1XkRA/63dxt9nHEzH5cudi27JmK4gbd6eilhaztpqGKvhA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk55jgq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:00:49 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f05c68629cso28091805ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619649; x=1797224449; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2xamIuegJ/oOulIs97YshXYARi7V2vf2QyDXGAOx4xM=;
        b=YZN+pV+XJcuIrS08QKw8QPk/yfjs3aB5iccKNtSIT6QfHsaJwTI8ZOmCGdAUS4pE+q
         VHhxVkLJRb0+lUumdqGXazsSKXeTfB56swoW06f4aDe/tdEbdNWXOE+c9FiQHFwmtcdH
         H696jd+58/jP423gKJ6gqz4M7xGA2GCb2aJ0qJOCkF3M6AnSSHOm/z9ZJ3suJQOI5eAL
         mNeeAWgXqNQfJT8Aq7o4emcioCqzCr6uiLeaeGdhlZvcevTLXgoxXmvwyM7HbXLPmo3U
         ofIM1BMr3o2NMcLf1RkoFGmmmmTOENbu8eGFrDYfBBJ/PDQ65/GC3LbPeabEfooXu3+7
         r9cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619649; x=1797224449;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2xamIuegJ/oOulIs97YshXYARi7V2vf2QyDXGAOx4xM=;
        b=rNq3rdzDsz6jk9gYj0g8pnn+dFztidYchxCSQFIHM6xBzatq7ZMfnGmvhOib88NIae
         m2yu0t8MAJ3uqRTLrRj49KV3wTe3LE/vYN1ssJeCb3vCNgCynpQkmMW9vT/g/dRynWu8
         WHYq7xKLetpsVv1vxNmPXwmaIHOsTPFKI4y7s8Dvqk0eNpAwX0h1DgfqlMhD3HftIMb9
         7U6JDNpYy332HHO1YhxK19X2Z+Wh4hwX0GkxB4O3YDCvBChpt8hrSnm3j4hIIv8SJdon
         +H/ZHZQNB8rQeB6BGDWk8emxNhKrlcfGK38nwDlpztKFxAPXNF/mx2qLlkuUyHJ1LnS5
         d1Hg==
X-Forwarded-Encrypted: i=1; AL+hErEf8pa+NdbdDinKC/q+QfJYhwDz5mHDzX1KFi+Zsl9r7prM5Vy4wDEDN6WWZmfOMe46B2eMi6mgnjn3Mrs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGTi2htuHCTVaErVs9BGfWq8xbYcFin3ivQEJ8yEc2UHa1aVYc
	+LlXQw/lmgdJqJZNFVWIthH4Y3+SXN4Ae3x2aklGL+8272+a67cwlJYZXO08Lz73HIz2wo4A6wD
	X5wBDpVelXyqKP2UsutfzBzGaxztm3tDdAwZveNYhIcDVJgYh4smPL48GRiegBG+MPSk=
X-Gm-Gg: AZFdTZcgqhTtMAJwEcsiYnQaLyrSEsCQ4x6IN7HTqKMpZun4CxUGnjK6r3qtcoWy1yu
	RAofcdG8bTZRltznik5rwnA29BuG6gJIJbmKSYmJZrkYLor+boeTKQUKBHcrW7c26k/xaRP6F2t
	1o9tDs+cv8cUlHWy5CiDOy23igUppCU1p7SWOMv7DXnaIJ710ONy6xXPNyA/8mc7ElExG+h79Ek
	Efiukuxyr5+UTVGFPG/MPladI36Ya9zqYDo2WW3S0Gk52UAQNKqrQfrU0BQqXecWIuwQJS5Cudy
	Ugl7ulR16dVBrP9z+6tBUctn30rl0strOFkjG0ZfL1MImxX7Wo3gdrG3ffLk+ZgBA8qQ89Yah7Z
	6V9+nYQv9ycXNwmbYD7D/MDBc5lGnLYlYIza/Z/V91fJ++4TylUSPbIcicN/9k5+8FqfgqDq0pl
	WgUIil2BX1lllZDZ8I+QWT5lxo+hgS
X-Received: by 2002:a17:90b:5624:b0:3ad:d29c:5e64 with SMTP id 98e67ed59e1d1-3b5e0651439mr8820423a91.65.1796619648174;
        Sun, 06 Dec 2026 21:00:48 -0800 (PST)
X-Received: by 2002:a17:90b:5624:b0:3ad:d29c:5e64 with SMTP id 98e67ed59e1d1-3b5e0651439mr8820400a91.65.1796619647673;
        Sun, 06 Dec 2026 21:00:47 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm5306576a91.0.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:35 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 0/8] drm/msm/hdmi: Add Eliza HDMI and HDMI PHY
Date: Mon, 07 Dec 2026 06:00:17 +0100
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Pyw6CMBBFf4V07RBaxRJX/odxUeggYyxIpxAf8
 d9tIe7cTHKSe+/JvAWjJ2RxyN7C40xMQx9BbTLRdKa/IJCNLFSh9kWldmC9A8cOOusI8EYvA/X
 WmrJtS12VUsTi3WNLj2X0dF6Zp/qKTUhLKdERh8E/F+ssU+4nqP4JZgkF7HW12yqtLUp9HJjzc
 TK3ZnAuj0ecP6vI4zjFJ8JqF7VhhBSicMh6fARIHqkKGRufLywwqCb+AAAA
X-Change-ID: 20260824-drm-msm-hdmi-eliza-b3da5ff57851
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2922;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=8ublTxAyuzLXrbLWX31Jfvm2kjhlCfDdkGvKuGfi6w8=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1ojlWPztgYdz+lSumZBr8gChC7KUqHAdLxv
 qj7IHn66+yJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9aAAKCRDBN2bmhouD
 1xOLD/4hjcJIIb9W+UgdRkgrRMSQ16OCmEJXP5TJYMnEXYjZN6xhZOiv3fX5gL2K5ztzLaxm5Gb
 OAxw9Bp9V6Uu76oK06CMpxUUwg0QRvPkPTx4ORoI94s/rLWl1U5vFJjlug8mzth5t5BDwAHtbof
 tcx5MLZ9m8RZ859tlC0862yaIdBLzH+jWsVY3jIBZy1WLLh1vDEbVv4bX3QOVDemFrmdHEMOHFy
 WR4saWJ4Q2iuZ41JpYInxndk1JtVDJPpZKJWrdSMXbzZta3c+FvzrSQ97yBNILznJYp43f64URN
 gpfMT4aMGaYGyvWjkWy2tGhDh6Zm9GEgpUv4QFqSLyUy7uRuRdmucnOD7jp759yTZtW45BDWCdJ
 GC7477I17dn7FhXYR5fd79ZnJQsOmrmjm+ZVoT02IVJykQzNU/A9TRZO6IBVjppOsnqDJZnhgGZ
 uX+qED7z7KL4jI/6QdDB9AgDmZQBznrjfMB/bjAV5YHHKHen3p+eFKcoOEW4hDibGzftK+lAxvK
 ZUj6bNJai/fp9TCS1vkT/bkHJy5gVqIyYS+Z8cRlLzqjwGNh07gE819qDIhO7mqfuknNHau2AeY
 TEXTMHyBGazqIXGY+Z54gRWXQ2Z2vCWBsSHgURx4u1XKeMFIS1AJV9RtlM5xBCueMXTdJ9NzOpT
 shtFHB6v13/OxjQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXyyjyZXXLKT9e
 l+CW0lizGL2/nKYKh3MKt1CVPoTTTWu9BdyCaesqUWyR9ltZ7H9TAFd4sCDIU+Irjw/83W5alak
 NqGvGsQDyT4NDhMg6pZBw8rhMKY+Nfo=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b163d81 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=2F9TvbxiLr9xKynHWmIA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: aIBFp9uI7lGYWZTZCH1lLJsdned02wPL
X-Proofpoint-ORIG-GUID: aIBFp9uI7lGYWZTZCH1lLJsdned02wPL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXwSBrGhUb3SZg
 XNADQqm/uJSfc6WkWsSAJFYRlNiJTgpoMmqe1CpulSmc6765fFkai6xrZnu3jD+auJLVMjZew2o
 mDqltE5DSutlcOuEjCVZs3KVjo3wth8MbsleGZ/R4pDjoOmUGJ0x215UABx+hEaIOGDY5LP5O6h
 /TZaDQeOa1IhMFIGxlZoeHQ8UXnWxuDjjKsQIj7arDLmE3jV6iTukECth0g5PMdvqHFQWBN9OsI
 PpAN+GyD3diyvFkfU58MaVX4GchopDzbto5qONafaebAWRQxe1U2FPNmXWO0Mis4yhPnH8c15z4
 1pUdszVe0tz72YzeASpjA+pIzFPmLQTGWLLn6Yy+Fo/vmdOLXQeBUOiTmT86C1Ym9Hr5nLeFHPu
 gwCo56QtDH2i2S1Fpin31zlEfip13J+/iYPcUalFo0cZcD7MqXJVmttutB0fzxRfrFrM/qab6fg
 ES9cfMkvePFL+30z0AQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011

Changes in v2:
- Drop applied patches
- DT bindings: correct compatible in allOf (doubled vendor prefix)
- DT bindings: re-order properties, use generic node name for phy
- Implement review:
  - Handle runtime PM resume and enable failures, as well clock prepare failures
  - dev_pm_opp_set_opp(NULL) when unpreparing the display
  - Implement Sashiko review (see:
    https://lore.kernel.org/all/20260828141923.8E5F81F00A3A@smtp.kernel.org/)
- Handle different TMDS clock rates, including not-perfectly rounded
  174499999 Hz
- Several Snps phy driver changes after more debugging, including
  implementing proper recalc_rate() callback for PLL

- Link to v1: https://patch.msgid.link/20260828-drm-msm-hdmi-eliza-v1-0-67843277de17@oss.qualcomm.com

Best regards,
Krzysztof

---
Krzysztof Kozlowski (8):
      dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
      dt-bindings: display/msm: eliza-hdmi-phy: Add Eliza HDMI PHY
      drm/msm/hdmi: Split PHY init from power up
      drm/msm/hdmi: Add support for PM OPP table
      drm/msm/hdmi: Add HDMI for Eliza SoC
      drm/msm/hdmi_phy_eliza: Add support for Synopsys-based HDMI phy on Eliza
      arm64: dts: qcom: eliza: Add HDMI display with HDMI PHY
      arm64: dts: qcom: eliza-evk: Add native HDMI

 .../devicetree/bindings/display/msm/hdmi.yaml      |  67 +-
 .../bindings/display/msm/qcom,eliza-mdss.yaml      |  96 ++-
 .../bindings/phy/qcom,eliza-hdmi-phy.yaml          |  71 ++
 arch/arm64/boot/dts/qcom/eliza-evk.dtsi            | 103 +++
 arch/arm64/boot/dts/qcom/eliza.dtsi                |  94 ++-
 drivers/gpu/drm/msm/Makefile                       |   1 +
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h |   8 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c  |  15 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h  |   3 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h        |   3 +
 drivers/gpu/drm/msm/hdmi/hdmi.c                    |  44 ++
 drivers/gpu/drm/msm/hdmi/hdmi.h                    |  27 +
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c             | 149 ++++-
 drivers/gpu/drm/msm/hdmi/hdmi_phy.c                |  28 +-
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8960.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8996.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8998.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8x60.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8x74.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c          | 740 +++++++++++++++++++++
 drivers/gpu/drm/msm/msm_drv.h                      |   5 +
 drivers/gpu/drm/msm/registers/display/hdmi.xml     | 140 ++++
 22 files changed, 1570 insertions(+), 29 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20260824-drm-msm-hdmi-eliza-b3da5ff57851

Best regards,
--  
Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

