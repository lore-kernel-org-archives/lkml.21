Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528659;
	b=vSW2O3ytoD+Yzw3VtgsEKEdVdV8HlwNQ/fk8WdCHr/gr8LEimBnuTEF0kz7MLJIIHXqJ
	 3op3xcj30iNLBd0xX9CsFBcn1wL3/Sk1xqtnt8p191cqECr2+U4cc8OS71XqfMt2ko7KY
	 UExx32ca3zdh/XuRnoVY/k7ntw6v05AmwAYWmcxGTDm205aawwjlsol4HNqxuPXbtcbYq
	 qHul3c0nREVhGVHOAuYzeyaHHuaVvNp8Rq6cWv2DOJaEs/SVfq7x2cQegn5eonwb73nTJ
	 J7LUe0apUhAQyQEYoiK6yBSJVzWwyCii3PSF+dxQxWyfzCafgyuoFfQv50BDf54HXPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528659;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=84wR613KeQipJEUgnTdW+inO+5dISwGqCq1vXZYNs20=;
	b=fd1NGAemWanSXoUDqz09TydOOrT792uN67sgLyK7gldbfn7kKari7PoNiaVml68c0RR1
	 eQVINBuBhn3u77Mq3vwNJNMwOXc2ihF9vpBavGosTti517wTwwjz6ectRYJFS1kBXTc+1
	 t/YOKJoxitEE3pV8WHfP8s5AQGZs0W5WDRexYrtumbJO5o0GPWm4Wcmixt+Q+EyBCWFfa
	 pWp9TR0EO86sepR9WYXbWWcwIA8AKLv/PMmhaGpiZ8SUEhRZc05RNW98YXSH9YyoyeB6e
	 npTtaen2YFWEwKQbSIrm1mNaEj33lnR6DKZceMTLUs3BcjzwujU2uEHwoZumeQOxNkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AjtQW/ry";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=himQJxyD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20FF606A33F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E20FF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AjtQW/ry;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=himQJxyD
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8ZZk1801384
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:30:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=84wR613KeQipJEUgnTdW+i
	nO+5dISwGqCq1vXZYNs20=; b=AjtQW/rySRe5MiL2dsbM2Si2d6VK/6KhjXskHm
	+jZXatOdVed+0CFc6BBlct37jvoeqDUEBJOhEcDobBNUJnmBM2qJ0YDw97VEcoiw
	a0aHDOdHuTuhOfKzNzzuAnYmGY5qoWIaREeuElbh1qh72Mgr2Txh4sb3CInteiiV
	QWfKu0hVu3jqGebsxdrWsWQBJWyIl31xQxThtzqOy0mXu5VpcxzH3VGvUdwsE8ya
	keYq7duDBauFzzRIY3XuZNhzLygTjFHM6fknCbR7U7tkVrWWVrzQDZhqTffio4xY
	uJA94lj4/FtNQdmwnAy5rj56tB/WxhLJ8pJzk0AL7FLOrK4g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90rk68-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:30:52 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-947a607ec40so107923285a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:30:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797528651; x=1798133451; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=84wR613KeQipJEUgnTdW+inO+5dISwGqCq1vXZYNs20=;
        b=himQJxyD9h4iHC072843DPuyJ07dX7fvrohFHQ2OTx3ipufiVm4e6mfSoXB2EjqA+W
         VYXI1Y+kpp359FywHxUoVyL1DP3XnvYDHYtQYBna7ob23upu6Em+g6Y/4YEJ7npJGf68
         46V3TurfbGqVBhDAJQr3d14YXEt/sBSxEIY9ARM6ZcNO8GXa5CUFKEIvukx/f7afDWou
         cuZ1bUIgdvhKs67DB/VuEwBPvxiIfge7nEorSpAL0BNliTbUbzxhWteHxuMWxTJBE75X
         dC8j2ySl51GQ85lRuPySCetNWe8+p+s5iRjXfymX9kGMbHYqIFA7HAHPNSJh1+FZOZ6R
         zGuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528651; x=1798133451;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=84wR613KeQipJEUgnTdW+inO+5dISwGqCq1vXZYNs20=;
        b=oVEKlVqqIugnuglWHqcDe3C23JN6J6liT/R+YtwUn9UmuZuc0t+grwx4yOhDwvA+im
         2Ot2DR0VUFReZdfXj/BINnl4a/VZmf1i+nWnl+MiuvauVTj8FDz+6eGTiX47DPKq8xrA
         ZRmooFMC5+pyBox5bQQ9gMVhKF7C28748puLOcB3lVgMFzkvWfEXJC+Y5CaSd6M+YNA9
         lpEmUY/WEYzoBYQ9RLDf2mAlSA1xYdkN7TgHtIr1hwUfFCwP+5B07VKLu5gn/bSPzSzf
         RVwVXPXlbBVqLKyKPJd98Y00aMpSxASGvKXqb3FVAV6Iv7ap0O4USa2N+879tVT+mk7U
         4UNA==
X-Forwarded-Encrypted: i=1; AL+hErGdN1UN9ESWoQMbXozgOM9/H0a1GDaSBOXnW70Xn58WbYsW2qsty59TeYcKrBWR/v3M98gRtxzovlPhCLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3KZJxHLoKpzhI+Uvaj6K4Pg9mcAUyvUnrH1waTcvQCe6oL/TD
	atdXGk2dC1tWiB606I0XY2SG/VIOYi8Y3M9Z+iRNgREn5bYNFsITYBcv/noo/ikBiQ8OPYrvO6U
	RyYOl3YyxSrIBbnkWr8mhklpNZtx8pMgCBk1H1s/yEUvBp/C4aE77zt2HfiV7INetjWI=
X-Gm-Gg: AZFdTZe2xzFlhDu3daJv7XEeT3nfealinv3+9Xqdq2LT2RiefSJ/XFaGUqXH3vYanQw
	50eJgrmsPSNx0P0IOUEtEeJePUkw4xQ/zxpo9iDDJcvhzKt9JtlgAGNstpu60ZOrInO+7Qg0iHN
	t2LfoMKW7k56gMwewicqMdBEzdofkgx2NYZ8aUz+B91BStImZjFfyMurJRlkJg4lIkLphHW8NFK
	ykyNMUzdMR+m1Z15Msnz4IsNSuGkQUXE7q8la8u7dhZf3UmW75Rovpwwi1nEH1i/sKBFAu+rS4t
	zIj+Ytoe5+9Vdtnlu8GvtYN5uU/pfEIOmViy6UzrZNwsiPAEXzNCq/JYdYzqS4RSb7yN20jV+hF
	lKP94ZIKTSJ1iAJn5ffjFeEC6erk9y3Ca2RJqNB+kDVJEttTAJZF4O8Uchf3oM/aT+3/u9WwjI0
	mBZSBH7MbpvSMMBJ4eY3EIF1gK3OWmUVY9khzueb+rC9tGqodLx5t4mHqfrQ==
X-Received: by 2002:a05:620a:a813:b0:94c:a370:37e6 with SMTP id af79cd13be357-94f11d05073mr372513785a.45.1797528648634;
        Thu, 17 Dec 2026 09:30:48 -0800 (PST)
X-Received: by 2002:a05:620a:a813:b0:94c:a370:37e6 with SMTP id af79cd13be357-94f11d05073mr372460885a.45.1797528644438;
        Thu, 17 Dec 2026 09:30:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc247a5a84sm2717321fa.7.2026.12.17.09.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:30:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/4] serial/pinctrl: qcom: Fix UART RX pin being stolen
 by the wakeup IRQ
Date: Thu, 17 Dec 2026 19:30:09 +0200
Message-Id: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACEcJGsC/23PQW7DIBAF0KtYrEvkGRuMs+o9qiwAzzRUTZwAt
 lJFuXsh3rRSNkgffR4zd5EoBkpi39xFpDWkMJ9L6N4a4Y/2/EkyTCULbFEDQiejQ+my5HCTpje
 jtp6xNZ0oDy6RyvUT+zhsOS3ui3yuQm0cQ8pz/Hn+tkLtvYRXkK3EEcEzG4Ua3+eUdtfFfvv5d
 NqVQ1R/xb+C+idgEfoRBtLMvVXTC+GxjRjpupS18za3cDaRrKWQ982gzUjKWTMAjayM9tyC5n5
 QYAbubAese+Wmgj1+AeA9JYVLAQAA
X-Change-ID: 20261213-rb2-bt-fix-84896acf2083
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3034;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=x3XEWNWztXw8c7JW9CaNjk9z39p2EuaPehF7+h/fOAY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJBw4JaQTAM+L9SFrHI4rGHgIKDl2y44K0ustV
 hZxWLmflaSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQcOAAKCRCLPIo+Aiko
 1aR4B/0RFRDCWuENMlwqqtto79nilbKCVBsmDklrlba+kag/hAYpXJPpLq4vvK/80yYQRBdbTJb
 31m11lK+Uz+Iz14J4ax44Tk2+NBAkcdyNntdTtrFPe/qP8mneG54Rzeg5IHkejSO0Jg4RLK8LR/
 kCoodRkDOcv3MKbRzTbglkyXN0DkR7mfxAHGlkZRKYsgwn73bMeRVm/NyVmvXKBEO210bFmbsNp
 pyPZ+UQbLviXXoMRTLYnKtXpHEN7D1tSmjYevHq254MqZz6dgFxTavkVlo+8ZIt2oJVrvnNCgP/
 wAUde+0+1958lGPa/oOf8C4Zm17vN8xFM6pzT8u8uNIqsbq4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: oX01Yq2AvINh_G5f_haPuTz2PoyJdvsN
X-Proofpoint-GUID: oX01Yq2AvINh_G5f_haPuTz2PoyJdvsN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfXweK1/4eSOPGB
 JWlAWxAlLrSS6eIAksal7rFTDS/E/8nsdE0nG4X202uCCt3HKXKHcamNU5RpqPQ1GMz+fw1U6iB
 63qwXRlksVl9IXAvUTuAVPErK2x48VzYRfJXc9+QBzs3pfFd3UqAQI5XF4LcNphI3Jw04NzsanF
 tRwtuIl6i8aJCoVAwMVE5WIJliOLnh+3Z/+Zh5kdSkSosD7vFRB69G8IAExbEt3GY1D7qG3P8b9
 xVMVJtPe9+WshEZz+WtW3h3ymz58pJBF+o/TNz88Tz92yc+GZ7RPSe4YYvoi/6ZvruXZ1UJQfLd
 ScN/prIq3E33cldbauP0sm1l6eXAxRDg0z3B+rrAXqMjgqtCaZ23m5N5rKS4I7CYZHHOY4NJPOx
 bPh9QXM+X5logkBzmPPspKHvMYK4RrmqUOFV1FLtwNaiioXYL4G+Epg9RdLV21zYbM5zthxT5j7
 RopKrWp7XaCFAsBGFIw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfXw6iQLfMPzWJH
 zaUKQK2VCDm+S7iSz2zsJkXuzzV6cUFVnOv8k+zQfCQ3s+/FxWkDePQ5uWAyBxk7i0IZAk4ghQI
 SahnBkmpuvn+XfWFKxpK8tJff7nSpvU=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b241c4c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=ag1SF4gXAAAA:8 a=VwQbUJbxAAAA:8 a=87GbnC0rgiEDriOnYxkA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170069

Bluetooth fails to initialize during boot on Qualcomm RB2. Qualcomm RB1
and RB3 Gen2 are also affected, but recover on the first retry. Requesting
the UART wakeup IRQ silently muxes the RX pin to GPIO, leaving the UART
deaf until the next runtime suspend.

This is the second time RB2 has been broken by this, so in addition to
fixing the GENI driver, make pinctrl-msm warn about such requests. In a
few releases, once the remaining users are fixed, it should be possible to
reject them.

Shikra is the only platform which has the wakeup IRQ without a sleep
state. Its uart2 isn't enabled on any board yet, but fix it too, along
with the wakeup IRQ trigger type.

The patches can go in through their respective trees, but without the
first one the second one triggers warnings on all platforms which use the
GENI UART wakeup IRQ.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Skip the wakeup IRQ if there is no sleep pinctrl state (Sashiko)
- Count pinctrl claims instead of clearing the flag in .free (Sashiko)
- Don't drop the claim when a GPIO is released (Sashiko)
- Add the shikra uart2 sleep state and fix its wakeup IRQ type
- Rebased on next-20261216
- Link to v2: https://patch.msgid.link/20261215-rb2-bt-fix-v2-0-4917e6ff4a5d@oss.qualcomm.com

Changes in v2:
- Track function-muxed pins in the driver, fixing the race with pinctrl
  (Sashiko)
- Link to v1: https://patch.msgid.link/20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com

To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jiri Slaby <jirislaby@kernel.org>
To: Praveen Talari <praveen.talari@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Linus Walleij <linusw@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Komal Bajaj <komal.bajaj@oss.qualcomm.com>
To: Xueyao An <xueyao.an@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-serial@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Dmitry Baryshkov (4):
      serial: qcom-geni: Select the sleep state before requesting the wakeup IRQ
      pinctrl: qcom: Warn if requesting an IRQ remuxes the pin
      arm64: dts: qcom: shikra: Add the uart2 sleep state
      arm64: dts: qcom: shikra: Trigger the uart2 wakeup IRQ on a falling edge

 arch/arm64/boot/dts/qcom/shikra.dtsi  | 35 +++++++++++++-
 drivers/pinctrl/qcom/pinctrl-msm.c    | 87 ++++++++++++++++++++++++++++-------
 drivers/tty/serial/qcom_geni_serial.c | 13 ++++++
 3 files changed, 116 insertions(+), 19 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261213-rb2-bt-fix-84896acf2083

Best regards,
--  
With best wishes
Dmitry

