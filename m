Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022841;
	b=k9P5uYkOVPzqEMNT39cpd2fBPkkghq9k6GFbPpwgPgjrUgUagMD0gyTUW2s7OpDk9Lek
	 4WLEyiF0GaQ746TI9CMXi5eLdPb6GegZmC51Smvft7JKHgTmth7tCaAy44wsbHZLEgjhx
	 CkgQf/urRPA/0CPgZizH4XqSsZXsPBMtnmAc6SJO58MRZKclmN67sZOqPmgFNiyheymHV
	 96HZDqu2Ue+qPVh4FTSQhsjQ2Hi0l1vkM4iZcxPuVbJN4G9vM40YuFGYPDNL1vvHtZzDB
	 ffF+iJnD03YGyIS5YXAqcmbZqMZoIAe/2aocgabt6Ixgy8A90DfeuFkJz4OpPuWrUgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022841;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ub3F3GPSkz/1mwPMKquMEE2rUk4RA1Hv/4507A9U0js=;
	b=Xvo3D6yhO1uA23CVrZeBID8xdkrYRrC1bsOTqI92zxnrmsi6uOaDZ2BpUazB2GKoq6qU
	 zxrkWtGzs6qj3y/VmQEgmfptA1LklRcqAbGpGP+p3eNTmpElMiEEM2NJRRSHVlIsvGqsz
	 fc2EoCQqZnHyY+2lu88MeHLBcJMnaQbnRf+baLgfWD0C/U5Nj2Ee4DFC8LkW9ekulltDG
	 o9VwV353TR6qqRoClaRYFdbje2YuhFqCzkYt3467zkxo5/cs3wI+kb4UHIE1dvm8ewIG1
	 YjJgmKkrrL03NS+Hbzu2WjxVJJ5DQZU2n4JQMHhs5ST8U/I+gMv/Qw/Ja2G2TRHuGXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cy4joX51;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V64jxQue;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB12606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB12606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cy4joX51;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V64jxQue
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HJbD3367568
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:13:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ub3F3GPSkz/1mwPMKquMEE
	2rUk4RA1Hv/4507A9U0js=; b=Cy4joX51dQhPmiHQCvAWysNvksNZ+b+Tdvv2fy
	wRzpyl8pJsMmZeNp8K+I2zy6P6UESXXxi9O9hMZZkcqhtqcR0ppRzyk/4V8K1Hrs
	+3mdP5LvTAi+WmMlRkwK6Vjx/5/P7C1Wz9PT8WvMtW2AIplaw16jMlR6oQw6YzIm
	fkjL2AtdBhU23a2CYfiqDBwzOl0pyGjD2qwTTWpKMy0P6IcadzTnQQ0BfcEGDnAz
	Mma/irbmcTZvxSnzLcutfGLGeJjjoxAK7I0msRRHp5BncGKbNVkENIgYHfQ83Btc
	9iDe6uPtJtGJ56AgqY/62I/bKHuf4d2+iTnrwL5B//HMVjZQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyhj2q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:13:58 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b7cc3f8a4aso7168729b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:13:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022838; x=1796627638; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ub3F3GPSkz/1mwPMKquMEE2rUk4RA1Hv/4507A9U0js=;
        b=V64jxQueuKZVbnFVatpFsSUPal1T2zUJpGnFo9enGowmw/PrdO/rJxIKlM4O2FkK9I
         7/pqQoqGanjo91R0lTmmQttTuFQNjiplZqEj+VJP0ax2UCpWj1lBlW0Kw2Sii6u1HUzR
         ZjatTN5UPpj0H5J/nS8rRaw/G957TabR84Od1wPrxGzXqoA7NvLoBKJlq96z+iksZNn7
         m38lwGqYXFyU9yftGrgPTTXeAF0So5/JZuAB7EH8Z9s2yxnZmKTw/jlO+3pPS8TWnace
         Ou+Q2+Sf3SfO4BNZHL2ZeBDif6TvRzGgiwoEBy0+txJzzuZu6pGY+7LSASXY3zZCjEO4
         mJYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022838; x=1796627638;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ub3F3GPSkz/1mwPMKquMEE2rUk4RA1Hv/4507A9U0js=;
        b=VX5W3eccIApc7u1Ir9J2EJC/0MDXj+gKmQ3sAt8OVXasui7SUBZErLeS5a+uXXY7aF
         /mDSjant4Q2zdpnICk2ZKTES4QLYqMnkVHT8pXaDdG7Uim51iJO0Y/T2PvAc1ATL+QQp
         QL3ZsdZny0oAmjqF0iZ9EmS+OiGy58pjNDgsokDZmfPexawL+GnbGfBtYeheBsaz5EKm
         +6a3oGAmmS4pNligBVZvL2r6zQBtpZQ6mix6Sje7XCLRCFIAc1j6Q3K1JqA2vrKBHMvb
         yGSC26r/tlbdjTLqqeflwcTJ6T2wGqa7uCrOXRWm0kCt398+CgZv6Slkl/5gT+Er1hj5
         pFEg==
X-Forwarded-Encrypted: i=1; AL+hErEUvMU7ejVjeWBPxlPxITWrirNirmkmOqHdLf8X9zV9yN/sTaMm7tfVkpkp9Gr09Je6X2jMgPiBMT+0sBs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8t+F+8Bxk7mPG+0t09hSxGpn4953FcLoDpDYG6eWwrNKmQ2Y4e
	AzNrxNZSBYwtWMJewjKXx4s7eysCSwsofdZj8StjteGAJV+zh88eWo5TlWXxpJy34rDvZY4ARxQ
	K00vvvL6cZpTo33NkVntzyS7TiitXiFXRzGtpajrtXW2ID2W4+1GldTpRn4K0j1ogUHE=
X-Gm-Gg: AZFdTZelzBErW4sW5rbRIteAbR+sLgA5ZFttKwkooSbFKKcX/cqXMk9e/u3CjJrMKE5
	MlxLjN/SdhHnjF3qB2nXdWLk7zdCZbFFIxOfqYLEtqIIMsANKBswVQ5Nqn6bpqInxJu7TTVC4gO
	593ehA8qRCpiDDz0yc6lJAWhnxkq3U5WvaTAKiUoSr9gKgRguhL24c97ox7GR3jg/2PYrbuO6tN
	d2QHg+zUmduR86WW2LezjlymAezqeS5dRN9XhCR8Sd3dyDPkTI/4oA/bdiuSCPCRmkCURZV11vn
	V68QLBFwN6eU8/Y4fO7nPZ8b+l0NkmasAYg+OgzaRmGEVhmzjqZvfkmmrlmVzOJGcRtfvm/6Xhm
	7unoN9v9cbOwPo4Y59G4V+YqF40uckCn93MgQZLp74Eh57VJrwR+8fAYjf6LM5r9rpJdvoPs3rk
	ZySA==
X-Received: by 2002:a05:6a00:1301:b0:881:be70:4490 with SMTP id d2e1a72fcca58-8c87c38b63emr32577275b3a.28.1796022837563;
        Sun, 29 Nov 2026 23:13:57 -0800 (PST)
X-Received: by 2002:a05:6a00:1301:b0:881:be70:4490 with SMTP id d2e1a72fcca58-8c87c38b63emr32577260b3a.28.1796022837038;
        Sun, 29 Nov 2026 23:13:57 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm17660310b3a.4.2026.11.29.23.13.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:13:56 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Subject: [PATCH v2 0/2] soundwire: qcom: force runtime suspend across
 system sleep
Date: Mon, 30 Nov 2026 12:40:43 +0530
Message-Id: <20261130-qcom-swr-system-sleep-v2-0-4f65a868813d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHMhDWsC/4WN3Q6CMAxGX4X02hE75/y58j0MFxOKLAEGK04J4
 d2tvIA3Tc+Xr6cLMEVPDNdsgUjJsw+9gN5lUDauf5LylTDovbaIqNVYhk7xOyqeeSJZW6JBkdF
 oTGUvVD5AbodItf9s3nsh3HieQpy3Nwl/6T9jQoXKWXTnQ23N6VjdAnM+vlwr9S6XAcW6rl/wn
 SPQwQAAAA==
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022834; l=1921;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=FaWlMqAeNgpyM1Q1bQyvXnyDRPTsQ8H/96/eZ0zcBdY=;
 b=R7IKaT6jvgyJpJ7S749Fnb2R+5ieX4QTYIzweSq2uLqFU2MBI+H5NVBzYQbAuWWW00QIEP/of
 cwmzuzvotysDX2nKpmZS7dxfDJ0llRLA1SxuX+InkquFmzHcGabdNW6
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfXyWZkuxK1qjy4
 O1q4thAujvjOEid8NiizyYzq/HqALt++485MsKsJntPmmD7lY9m8lV/J3mWf9zGVAnOG86v17HL
 /HyQSq6BAm7QuP+YbLGlzksvZdVM8BmZPe8zlEVG8xW1l6LvtrvhdpuH3t64OTGgZ3x8mmpQAec
 SQ4HscTjbRr6n5hWqGt9zqfKGQtMTqydHo3jA6Tsbk5CzdsMQasaqNxgvG0eCH/zDTvAgwmoVry
 ypnoE5yAj9xhic7UG5wbyKw7G3WWPLV68gxwvZGi/7brsBC0D42LAPfFOhiGZ98kzQ7fh4KawUG
 aEea7FtCv0qw2GLkcV6krN11R4RCwnEl5jiQuKMj7LOp8DrCweP1zdSApVfTgzdb0ddl4HWoxVC
 0rAHYRLj8a4ic77OxG6jMp+yKug1TPRlEGdy2eM7TfWnfoGaI3d/Qnl1Obn4FAnr/GA5tlyc7X5
 RR/Bqrd/SO57dsVpWRg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX9Sb7K+Pl2qhx
 lVbwbOgC9ZVPZgSqhFbxz2KmUpAWMHRUvvenozCVid6H3VEbJhTAEMkqTyjsf8FeuOECmRQ4l58
 Oz2/dxlFfoeh/gGZiYS0J7OcVXzdYCk=
X-Proofpoint-ORIG-GUID: BBYr_dat8jhueXsFiG82i42NYD0yli1d
X-Proofpoint-GUID: BBYr_dat8jhueXsFiG82i42NYD0yli1d
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d2236 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=lf2SAlmimfXzYKA688AA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300028

The qcom SoundWire controller only has runtime PM callbacks. When
system suspend starts while the controller is runtime active, it stays
active for the whole suspend, so the bus clock and hclk keep running.
On Glymur CRD this keeps CX and DDR from collapsing in s2idle.

Patch 1 moves the PM ops to the current macros. Patch 2 forces the
controller into runtime suspend at system suspend, but only when the
bus supports clock stop and no stream is set up. The no clock stop
path is not changed.

Tested on Glymur CRD (WSA884x speakers on two controllers) with
next-20261123:
- s2idle entered within the autosuspend delay after playback: both
  controllers stop the bus clock and gate hclk, and playback works
  after resume.
- s2idle entered during playback: the controllers are left running,
  and playback works after resume.
- s2idle entered with the controllers runtime suspended: no change.

---
Changes in v2:
- Add a patch moving to the current PM macros (Sashiko)
- Only force runtime suspend when the bus supports clock stop and no
  stream is set up, as the no clock stop resume path and set up
  streams are not re-initialized after a forced suspend (Sashiko)
- Leave a controller that is already runtime suspended alone, instead
  of disabling runtime PM for it early (Sashiko)
- Link to v1: https://lore.kernel.org/r/20261112-qcom-swr-system-sleep-v1-1-a61a83f6475d@oss.qualcomm.com

---
Gopi Chandra Sekhar Reddy Kanala (2):
      soundwire: qcom: use the current PM macros
      soundwire: qcom: force runtime suspend across system sleep

 drivers/soundwire/qcom.c | 46 ++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 42 insertions(+), 4 deletions(-)
---
base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
change-id: 20261112-qcom-swr-system-sleep-e42144d69ecb

Best regards,
-- 
Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>

