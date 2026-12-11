Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970902;
	b=f+5bPHsqKcv7H3eu9Tnkza3xrAUzHQwAcQT7z6DoqOqRzm64nDG/PuS+xg2VoNnU/wqK
	 gcORinXtbOAH7Xb6gn906dFXj2c/0tSd7j0ykb3bkCsYXPECucxDbeRkXKkW1LSWniR1y
	 w9+8d69drwrOBD6leY0KTB54s+jTRvs2JjXjOxPy/osnGvfVODTD/qElcl0qEi7roQNEt
	 Z+K5TAdNmP0Husn7Zd8mtVO2CvOwep+E3ssFhoc2jPFvVPJV9f0lrtl8f5ySfu2XFtQ4e
	 iA789Zq0mJeJ6O6UYwe2bsmB5zkn1EoxMupneFkWf3fmZkQLEWPFJFqaUmwv7g8QJ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970902;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BK1yJcBG2EvojU0KqDzT7OCBqxhRg4fTDSVaNSVS3f0=;
	b=3xOLrHJ038mSpFzRP6R858+my2J4sF+LvDPmSbnWV52Wh0s4CgJdwzQbGMIAVaiXDXxz
	 sOeDG1WMheoajonYAGiF/AX/IuKVTv5YeIvFdb7Z4BA0LyOdEluScxiVap5A3XoxHChBD
	 5XX68nd4Oz3wU+6PlL5eSuP6F1PzSSyyGkGozVMg+FQ3NBnLgkpEBZaQkMnvEfANinSJK
	 CB8OwLOMRhlZV4Lg5lR0HJ2dPnOvCNTJLPYoHKc3oxbGaD6KZoYr6JE5JE6HcyAdAWUXM
	 1f++fH8eziaRsgMnQfLV2XOrRnCvZ/bXuj83Er8d7C14yxa3NinWGxLGrBGbfWf8b0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMh+gqXr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YA8zwMUE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F193606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F193606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMh+gqXr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YA8zwMUE
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6Ja243981771
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:35:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BK1yJcBG2EvojU0KqDzT7OCBqxhRg4fTDSVaNSVS3f0=; b=lMh+gqXruu/Z5fgf
	Hr97PYfdkL5iOhLmYsnNX154qfJXi2cxOVzZtxAORMUBKP1v0Oyf4cDRtqZyiIn6
	Pb4lxSWmiiFrEEk2bzY4M6qeUYf/wl/9AZ2uyFGH3tFOyHH398gcq7LyObUUvQNu
	qC6ih/PQS3IRJxx2GwUSlXV/31GnQxHIYDADxNVR81eOUjuTXmrnYl6rM2eD70NB
	9y/Kenn//FpG+VdpZJ8h+fvKJo9RiHaBiXHbtXS93f01aP52aWJUximXp5kqZ6HI
	r28LQxlKj4TNBZiVPquJwpE3tjkUlGMezKpklQchNLmIv7lIo0mJLXkh+obOLurx
	QlGPzg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8g1w5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:35:01 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso559955a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796970901; x=1797575701; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BK1yJcBG2EvojU0KqDzT7OCBqxhRg4fTDSVaNSVS3f0=;
        b=YA8zwMUEJMOY+mVubBkZmCkDctvQgE4EdRAH8nHQthwwdPkMxqp+Cw7yMqERNNkzd/
         JjGYDbhFuGYeBoMMm6q0kLxF4H1qoYrGIWg6SlIiRHO8DrLY0IuB79Ma/jlz0UKWZYYV
         hO3gA8bj3EM1UIWhVbOWJb/t0HXwsqlVaKnxd2/nO3p9+pa6M25/b+N9CDJkqiXTo+9D
         rPpaSHlQ4YybKZVQdT/m30Z1PHOEhBw5ox5V5mpphfmi1/wvHheGyRyrncuQEhms1srb
         enXHHZ/NW9HmUIiaUDJe67JH8I0+duqm4GDP04Opboy7fT6wGkd/Z2+xNoUsOa4uEAMw
         bs3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796970901; x=1797575701;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BK1yJcBG2EvojU0KqDzT7OCBqxhRg4fTDSVaNSVS3f0=;
        b=GOUQAjHB3CUsoWYRWp2pq4v70v46Nn5128oXD/pAqSXKrs2Eo/YpDxC/4bM+iKG4j8
         1B0DjCvVhIe6ZWGOoS0BYOL6U0o34Rd7p4mCITb1r9dHDAn8N9Gy2CNDxlScjYHb/vyS
         DUBeKmniNqP95b9i/clGqtR11EHI7ZOHFlS88GWxhwXDAVsWSWlExd9PPkmpJTjOMuBx
         gZpuaveGW4dcZeFOuiynpB/soJBowwYWjHt2H/q7x8h9+2y6uskdP6IEHagHh8TqAERX
         8f1vacby33i5ARakBUNG7KMMifU6Tty43WYO74OXWNN7oHqzOu03Pkavvq+yDJy6momz
         2cDA==
X-Forwarded-Encrypted: i=1; AL+hErGaesI5GFO90VwbTZarF1aDI23k8vU2tNOeGon86tiETPPIlWnSyXEWhTVuvG6s228LM6tqyv4+yXc2f4Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlTdWzfASebSON6uQGHC+eRiMYzD/RR2ZvtjaCBYKgP0TgoWr1
	pp0f9fDUpo4tO2L5iXUpG48ywrgSOyV9PUZKEQ7luwHVga+ggVC9wbyTu/C4Mcubj17ULnx2yU6
	tGrGzO5JeI/AaNZi1yTgQ8RvaoGsYHMjxi6+uuBs6q2NrxvxMniKCEb7U2r7jq9pz2eA=
X-Gm-Gg: AZFdTZcI1Azkzkb/yDN91CPDfmV0l88dN8to6lf2mVzVdskUjgEwqZzY7PjpEF2vGt5
	FVAHa7h79HTHF2j1+0AnVnVKoKbKODyvp1t9oEhxJ91NZHvYCtQ4+xPOec1zxU0aXQvufJOGEZD
	JsGTZVmT8WAt/0fKQZ/aGP0IoS7/Fh8VezuFh8bk4npWkpnqR5T9Wu3i4QP/BS+F+uM5OrGhbXw
	Bh+NWoc3fVzHziHhqCDj6N/ipZR9Qd3ydjwjSEkr1C4CyviClwvJvCBENWxhTWdAdRIHMRXu/dG
	8DvCQEi1jhSqv+rVP/Kd4QUTsfwMu8FmP0t0aoob1kYM8u7lM4WmDtRnWoJaHbsPxGduYNPPNQJ
	RKJHu3WsSgpT/41MzGEaPV/qsbONN2xim5L7dtPSggyvyip9vhZjQbNT8ZXfldpPzmxZ0mZG2BA
	LjeYv4tp9sOnAVhes4Z7YjBOO/
X-Received: by 2002:a17:90b:4a48:b0:3ac:7116:434a with SMTP id 98e67ed59e1d1-3b8ba695659mr1355230a91.15.1796970901032;
        Thu, 10 Dec 2026 22:35:01 -0800 (PST)
X-Received: by 2002:a17:90b:4a48:b0:3ac:7116:434a with SMTP id 98e67ed59e1d1-3b8ba695659mr1355191a91.15.1796970900372;
        Thu, 10 Dec 2026 22:35:00 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm1213606a91.3.2026.12.10.22.34.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:35:00 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 22:34:49 -0800
Subject: [PATCH v4 3/4] leds: rgb: leds-qcom-lpg: Add mutex lock in
 lpg_pwm_get_state()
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
Message-Id: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-3-0c26c69df009@oss.qualcomm.com>
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org, Fenglin Wu <fenglin.wu@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970890; l=812;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=ROITpTafPVHHbnZl/ZU8n8MBbCqvEl2f1M0bY2CJGqk=;
 b=qvIF0XGHgd+pAVfyxI3EjbhbHPX7h16ary87cZbk2MYVHI0CdaeE1Wge1qAWmNxyWcPbWVLfj
 V7UbDlYVY+FAsvZP9nu4ZmQcE/5KHiUQxsAh7b2oqxSyX5/Kx3WIhwT
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX2E/piS9b50sK
 1fA6BucBUUb52PKRASA2tX7Sk1jvsUOGIJpJcIz58sD4lRsb5Tt4x13GhC/uQ3uaNRCOaZdspCW
 BJ/zxQOYLC31cjk7KH5X/yQ6uPkIXzhel+BkAzRCRpDwSTTt4MB/kpQOZXs+S0jW2357RTA8F2R
 OSsQi69/LJ7aGjUYw+lI7g8HLwpKXuvtCBJvalv67RZ46seoXdfntqTXtXfbmY8VP0mZho7egWT
 +PIx4AVKsr6KwJ4dPgJLe+K5GDyfpIxwvBN1Zk7Wq3wztN/NH004NJP8kfmMvklg5rByb+Yi4U2
 Ffsa7A1raSvB+L2Ys3vq5DXaejInQOGAA+eMP0WbTLP0KUn92CftooGfQ2dQo+c9EVBYuZT8Y0F
 vWhneY/Ycmk0lNL9nnfPCtvZsTAODz0xsj/fjTeeGuYJ1HVh7VjvdsOLg31w2AoJ2ThLkce1lMV
 YLdT6E6jDb85UhSCi3g==
X-Proofpoint-ORIG-GUID: 16Gylm-iqzUelytEj0CZeINdh2ZmaIK8
X-Proofpoint-GUID: 16Gylm-iqzUelytEj0CZeINdh2ZmaIK8
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1b9995 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=_SGh9dyU8YcHfL2lJxYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX2KwpDYSQF1JC
 e33p4W54+T3R6pnRaq/zXI7qljGFMnfLPm1yyt99LxuBKsaykB0y+7AWvURKHJ9Low/biAH+jka
 RIuQx7TYQhTw+NDnRh28t2e8cEzOLeU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110024

Guard mutex lock at the top of lpg_pwm_get_state(), to make the
register read atomic against the register write in LED callbacks.

Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 109b32dd4227..8cfc9a304471 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1512,6 +1512,8 @@ static int lpg_pwm_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
 	u16 pwm_value;
 	int ret;
 
+	guard(mutex)(&lpg->lock);
+
 	ret = regmap_read(lpg->map, chan->base + LPG_SIZE_CLK_REG, &val);
 	if (ret)
 		return ret;

-- 
2.43.0

