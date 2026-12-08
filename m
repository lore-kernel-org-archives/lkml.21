Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737557;
	b=VP7tLJ/AHvM/1OocSy+gIHmEFOe1zLjK9lnIJsnrctx4Rf7pTaxS4vOpG2rU0j3IkJEn
	 X9X9OZoqlCnDK0jDCW8E4T/LRrZHH1uc6i+vK/7jfi79y5GYhaYELBg2jd4v5PGQy5vX8
	 TDEVaoMif06YPa1AJJUMfBJ4ayRVYFDggaqYVsyO8WlyFkaXvOtFiJBJile1J0eTDTqOy
	 fU0ZuGw91niTdsqEiKs9uviMR1LHGUH88RF82avE0A6I6fzSC4ZjmfB1udYW03X2936sR
	 dtDnvfymhuZjxE0N2scEOLnUQEB3N+sgQVKoua5SZwAh7dSRpZ62rVYgXGVIz9EI+tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EHGi1jqYcp86K1TkHH+57OMRbzgsQRiWUOOz7U6gCqs=;
	b=nTrZteDU4Ca969vscFUnqJym/Y11tmK6edMQXxDF0lIjZO4jEHjEdm8sP3UMKU601i/z
	 Na6i3acjAS/6Vo1sJXUP0M7f2kT7Dd0199MUnF47FIGwVKNEcruOpo4rk34KICPsZuVOw
	 mjMeixTxcFdcMBxqehl/ZZ0vkJERamQ5udI2wf0WlfHk41mD5dX2m3nBCIebSFze4ohfa
	 GmvoRb50t5H/rr8i+P6yoAUm9eOZLs0QIkAcw6iqa++YyBZjOWPPrK18nU7aRkLoQ/wpi
	 61RhtpxwuRf6iBgFAgeDW2U1qgaxesbyviCdPcps6hN3cucKMvuLAgQO/rVwc1LdgRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ze6r/Ln0";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K9AO0SBM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7060606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7060606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ze6r/Ln0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K9AO0SBM
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBGVo3560031
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 13:45:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=EHGi1jqYcp86K1TkHH+57OMRbzgsQRiWUOO
	z7U6gCqs=; b=Ze6r/Ln0EJYGHR+oCGcc4FRisyOCW1a5auO686grjgEDHNaaUBV
	cHZg34rM2CD2gyzXMSejoNt8FV1i/OXKHi/5Uu+mmizHlDlecxgidI7K7pW7AndL
	l7MomK9mm+NGgfD9Vw9qEKI3pshihcQeY2tXri6IARVA69QQOAxX8HPvBki1yvLL
	c2y54FG1PL0emU6IyCps7mfuq97dS/la2zAWDIkj4uQgi6XMd9IPBfRIVOWV2Z3h
	Pqkr7wopPR/JC5RUEDxm9EomJdWwXi41PF8QeZhgGrbXxTDjWfTJj4XGbMd0FXrL
	g4oSb9QI6VTmLSv1YTW9sz3UspTktWoOJpg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n94sr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:45:55 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94961511b61so762963085a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:45:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796737554; x=1797342354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EHGi1jqYcp86K1TkHH+57OMRbzgsQRiWUOOz7U6gCqs=;
        b=K9AO0SBMWeDhqz99YWmN7tEI1xNjDH73RJfBAg6PpssjlJ8In/XJXwX087x14EMOSM
         vtag0fbnCH8gYXeIlKoK7uvOrmDyngVW9BvYGG/QsXEY1N1TVHmufuuyO40CPh+WImlc
         gSekgMqzqZZzyj4EU8JW42a64NaQEfOxvMvQa2egFsrRRWDA2rYr+htsYPWYIna297rk
         T/f04FZb4L8eTcxxjcnai1SpXZs4HzBNwtbU959eaA6ulOCmpZjFWcKTb2SLCFBPBMmb
         AUOJnwF/3hSXM8TSDHo+X7O1oNlRxUhPk5t3ATvIJPqC1xz1BRd6gnhQkgTfx8O9gePx
         KNzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737554; x=1797342354;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EHGi1jqYcp86K1TkHH+57OMRbzgsQRiWUOOz7U6gCqs=;
        b=jXwPRtAvTBscVrcTCmpFS4pmgRDZ6KbXu3HzBkpzSdGcRCCW6ZvkEWPJxlRl9fwFDU
         szhStT/dGIaE9je+xuPXT4EGuJfYnnxA4OjXYpW5lq1ldVbqhYZ0smSQlREWMow4z6gF
         1nWIjY7TcBcOr8fSlm/V4JXAb8DlXPNLntof/eii15W3JrVq2Omxyaxg8+TgdBeQtV6r
         dAj5HmsxE1z4IfcVx8qkacpGlgWwYqWaHtpn0Ws3HEFQlEmHi/dG2HNzCn/b3u4GWfLa
         PuVgI5NdURTsI275yty4VMPCi/42oMU6h6M1jxu0PYdhWGhigKtXFph2VvmTimuS4/A/
         sbaA==
X-Forwarded-Encrypted: i=1; AL+hErFKI92LYdd1EAfPt3WV0hUyXTWx10kzW3FiJd6JwcgQXx2UN4jCU5yItn+z2WDoHzl9UGOQnLPCef2gvYw=@vger.kernel.org
X-Gm-Message-State: APuU4Z95HIibC8CE/F3KQklzBVBHNgnYkMtdfZQeCwQihMP6RcidwGdE
	5Yb9tqM35vK4vIEV58u5rotfEZSs+0YRjqeBDf0gVfYUJUwJhLFPP0NOnFxAFCsPkLKZb2yyejr
	unCHQ0+IIkGj+2Hv182FjUMCGSnzP0fU81AEn3XnG747X0/J57NfvKf3gm3yYVi3OS14=
X-Gm-Gg: AZFdTZe3dDjUn6eZWvF7UxJ3JHJkkvMI4C2oon3W+TdTHQFYjM/Ufy0IUFdhpdWKDfI
	lM+2lJGe3lslmQzBqamsjGg+bzFdMFIeRJjbqsnFmhsA5qP0Fx59fPmeA8Y2upCIkBasI2qvLdN
	fp0tDnkNAT1cnR6PtCPWOkQtNWAjqXhHk8M34G+Cj+xdRWEuBunoCwOD3XJGnJFnL5VwpzNlw9H
	kf7+iPxaFBuezjrFbmouvGGtLWJDrPbO0LIt6QxP4xVz6E0DeaEASpc3Xysqo/M6VfLhjPSHjSW
	0OCREsKvzO2hY86isgVz/oz8HKmIqxmEuW+9dCfq0INa5k05w2VSaLLmkwC2hpjus3Xr9XlB28G
	9rs70guUQ8obpq2aVhg21waSdCsthX1N8PLcIufSwQiFTjTdF5QmiS/PKyndaf2ZM
X-Received: by 2002:a05:620a:2586:b0:949:7759:7faa with SMTP id af79cd13be357-94a82de1073mr1984215385a.60.1796737553850;
        Tue, 08 Dec 2026 05:45:53 -0800 (PST)
X-Received: by 2002:a05:620a:2586:b0:949:7759:7faa with SMTP id af79cd13be357-94a82de1073mr1984212485a.60.1796737553470;
        Tue, 08 Dec 2026 05:45:53 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bff5cesm75134285e9.14.2026.12.08.05.45.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:45:52 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>,
        Charles Keepax <ckeepax@opensource.cirrus.com>,
        Vinod Koul <vkoul@kernel.org>
Cc: Bard Liao <yung-chuan.liao@linux.intel.com>,
        Jaroslav Kysela <perex@perex.cz>, Liam Girdwood <lgirdwood@gmail.com>,
        Maciej Strozek <mstrozek@opensource.cirrus.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Sanyog Kale <sanyog.r.kale@intel.com>, Takashi Iwai <tiwai@suse.com>,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v2 0/2] ASoC: SDCA: PDM data-port terminal support
Date: Tue,  8 Dec 2026 13:45:41 +0000
Message-ID: <20261208134543.76920-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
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
X-Proofpoint-ORIG-GUID: 8owx5revXRabhJzvTEW1uxcdttljfHTh
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b180a13 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=t2ckbnmCz5D0wuAdOzQA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX4jGor+lZKMaC
 ftyl/La3hQC3kqOiUv8QGx5B3OSO70voIZJW3rvsDWuxxeB80bNeRJKXxgDyBf7Sgp5tTMZAOB0
 HSxlT0LHdRfGb5BovQ/zr2ru/LPMv+M=
X-Proofpoint-GUID: 8owx5revXRabhJzvTEW1uxcdttljfHTh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX2GweU73YDKTj
 RNsMdx9fi+KZdEWKNtk/8Wy0GDV8KLVIj55g03+aoeOEV3tSFFN5HDMO7zNMM+uh9UURI2+wire
 rKR5nppIvRcOq7gSyAJrnUJIsB9TX205MX74r9zsoMZNcUsSjq4DQSBs4wFgeaUV9RWXCtBKxC7
 xf59MxLnrufn3jnsCjIs7J1lpy/HnZMOdXQH7criL5HaNL1s5lSP2IU2TH3Ps0UQawoJsYJDit3
 8oXQs1qSUpfEdW62NhG6b3yL95f9J8hD09wxHu2jOYdkkMexPm2kinL4ahmXs4Y3eQDZtPs+Nwn
 ZaKeEyLyBzo3n9zIRc0HTGXGZb4TkY/nz+nRDEmnexzfVL1POl+bqmCRhJuZGiJA9ONkkI4IMUp
 BuEnWjH0LgSRmfHK/rDcEeLFgULjIT12sNHl1S0Fj9upORM69hj/BuHFflgQEb8wXOP7hMhkZXH
 psD+FKTiEx+EzHr2ExQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080047

Leftovers from the v1 series [1]. Patches 1-3 landed via
sound-fix-7.4-rc1 and patch 5 ("soundwire: stream: skip bps mismatch
check for PDM streams") landed via soundwire-next as afd88e7ad781.
What remains is patch 4 (the sdca_asoc_dai_is_pdm() helper) and
patch 6 (the SDCA class_function tag that uses it); reposting the
pair so the branch can pick them up.

No functional changes vs v1; Charles' Reviewed-by trailers preserved.

[1] https://lore.kernel.org/all/20261020073856.1177749-1-srinivas.kandagatla@oss.qualcomm.com/

Changes in v2:
 - Rebased onto next-20261207; no code changes.

Srinivas Kandagatla (2):
  ASoC: SDCA: add sdca_asoc_dai_is_pdm() helper
  ASoC: SDCA: class_function: mark PDM data-port terminals

 include/sound/sdca_asoc.h            |  2 ++
 sound/soc/sdca/sdca_asoc.c           | 23 +++++++++++++++++++++++
 sound/soc/sdca/sdca_class_function.c |  3 +++
 3 files changed, 28 insertions(+)

-- 
2.53.0

