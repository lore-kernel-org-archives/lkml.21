Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816673;
	b=ZNQZR559KY1potpGlXvonFCdvSkERXU+K75puOSeKpf4R6cEXHEDqNgYf00CGmMeFvJG
	 z1H79PK4+LWV295ujSmt8mgYHrJfnYpREyWSeWK1BtOEpC6I5nuBpcsQlH71Tn+EJNtTZ
	 4vpBTEAE5bSUVQTDfMy62huw4qokhJjTTNRYGhmhBIgxuPKkJ8DolIhq5dkAJaJfXOvEb
	 OnsubcLMUdJhVvxRx7bO/qmzWUfw+L0qVZ2DdVBkgdKti9SWGPVNlC/eEKu/4P5Yrtcoo
	 ICGixjWO0j0ncOPYDjqQno3AWLc/cEu+0mjBh5D3Pyw/jAdsR5LS84SWcXkqQgXQVQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816673;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5Cf4lHaWNntX360hNAs6KZSSYgQOabBor98NVGgUBpg=;
	b=q2yX/2MqQeSgwY5/+SEqpNrv0dxbIMdjkbJDAbtKrxVSjncdJUpmrCx90lsxFaaY+xHz
	 M26ZgBPbD01fAGGn9Hr0bhPmUGZqE7GavU8/6A0XqXyTTU6hfHTVuqwETFN2Ob2OsHxcW
	 o7YODWj0i00w2NenbgMVvMsONGVGqLoC2Zkf1BGIc9N8u7+TW63XJ8VUzzlf06mCuv8Wj
	 r4Jmg4UgzPDi8X2ZfqDNCE5on73JFQC8hwEx6Z72i6924cSSNEP5AVgwZdAJpHHbpKiE7
	 3+rtwg0gumVxZtosolcPHOOHVVqIfdRuqbCqvytLsfqsVkVnqZPJnkB/HQXJi4++/2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSOU2S3d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I1W96EqF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D658606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D658606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSOU2S3d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I1W96EqF
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEhPo1062890
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 11:44:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=5Cf4lHaWNntX360hNAs6KZ
	SSYgQOabBor98NVGgUBpg=; b=MSOU2S3dcu0plHzPSrJ8v1S/5WwxGvFOAmnZtJ
	hQdfYk3e+nPUn4Yy5p+37R9GmY5SlZYv93Hem+TH77jDC8Qs7mdTSGHWMIv3IrW2
	LH8CroSXMHdfFl7nyYNXTGgw9qRSxs4cj1r+L6UyIIuNM90aTh4C8zg7BuvSazVL
	AID266H6+7hMOLZNyftr9aJNdIxq6PEOOR75KD9WJMSm6dSXKrmo3jjtENCJ+0dk
	WGDw0yop6howcbAgP2a1cXciWQiiBVa8DhSVKgEMXCAHQ6yKIp1foKQ/BhURCQF0
	yXG7PwNrlEQfv0vBsoVu3wcdFs8Eg6GlWq1/WStJwQ2wMMXw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqr3ab-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:44:31 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9907de400a6so168161241.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796816671; x=1797421471; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5Cf4lHaWNntX360hNAs6KZSSYgQOabBor98NVGgUBpg=;
        b=I1W96EqFOAASlZQfwBwEd4ywxO2HHxAmMmi8nwf9BbT+fZ1V0VCyEqlGz0ZmM7TwMq
         /U4e/ufoc3mC0FTGiGnffSZYPQ51gLLqVzG9RlkhNC+VDRW/gupxtkQY6rp1wu67Vf3o
         vtWXv7adxq0wnlSLa7vIrZDGKE0DNDQL28cDUiTLGZwpRbT1o3OKAsqWn8yorTpzN1bm
         cSja1qVeQytHSL7IeANYvAhDoPJCDBDk7n/SvBscFZaDcSwT6U1qQyWpOw12gwYhdH9/
         /vYC5MpPiDtWzOy4HXqeM9Oi3djcuR1foiG7Uzqth20AmWMfIpwygf6txkwK5UAVDFBx
         nFeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816671; x=1797421471;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5Cf4lHaWNntX360hNAs6KZSSYgQOabBor98NVGgUBpg=;
        b=fqOzfplfMjQXcOV8hZHr0k4R7MKtEXp9z255MspoLyzHE1Vefb6Npl5BW7gAXv0PGB
         BFdkhlvNztRgeTKbglArLQU8BUXYfjzO5XLo5o20ecY2h5Krfa99hEjHqo4d3J8050wS
         +GQyvW2nSH+sMRmsbBUz1kDLftCuoqi/nzbtFJJnIN3PqNtSfDg/BPlwAKK99sGblIU8
         z0Wpbq45lqp8c5QKeIeVQWHbtqyM+ke+ETQxENzxtZ6ZehL+c/95aUZgNQJbYKjqJ2s2
         3UH2chDqPmQAYEjd8RJu/zwLTqHa8TRvPPjqO4dHH8RlvRtM8hRZGsoqMnoGbzokeaKO
         anfA==
X-Forwarded-Encrypted: i=1; AL+hErGjsJJhxabJ9v2jLbKgFGx4oWCCqXz76BVK7x5dymsTpo+tXBpEW53BvukRL5OQeR3rdk4pYctyQHg8F08=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIMjVsxKFKYesWdGCHQyZnzlktbTlmVBPUZHa1Y0H6KRs+/bTR
	w75Z+b6+DapldYHv4C6cSSZkOkZDCEUAuxLXvTXvX/7AGbGFuHjZ8+mXviW1M5P3rs9PjzJWupK
	dJaS55puK9BXWA3caSG++Ai1tspDSL//N77mHBxPvphFfpf8ttocPU1l10OZUAgIeA/4=
X-Gm-Gg: AZFdTZctIzRbnuVzP5Yof7/j/XvEF+afX9bcm8gTbIudLPG/ZXsWdlIUb7Dto3ObVMU
	jok9YmPnxZW1VyueRjKi7ey0zz8YydMsvygWAihVo/tw8SeBjW1M2OqmCdI4WBUgVsN1TlaLoqi
	4NlS0CiaEPLmopRomSNKvlOrU1uDEannsR49IJsFt33YCjWqAV5Usnx5hAWj9ureF/A8IraUSt1
	7XGTsJQ5tcx4Rxzn6IVw92cacqcJhvBJwa2sdCzeikE1Pv4csfXtIdN+ct0j1Gg5Y2Z4oyPenqY
	G5mF3pBVAW3gcz88YXdD1iyWxz8jQscNI5zR6uGQnLBtpLJIIU8IwSW581WailewzI3X5aj0PDc
	e031cCNoO2jpY39tJ1s9ep4i8ISzMl8MYP4Kv9dbA+P+Ag6hdbkdWcSY=
X-Received: by 2002:a05:6102:a255:b0:7d0:57e3:d495 with SMTP id ada2fe7eead31-7db48ada915mr617724137.3.1796816670316;
        Wed, 09 Dec 2026 03:44:30 -0800 (PST)
X-Received: by 2002:a05:6102:a255:b0:7d0:57e3:d495 with SMTP id ada2fe7eead31-7db48ada915mr617715137.3.1796816669666;
        Wed, 09 Dec 2026 03:44:29 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm5721920f8f.45.2026.12.09.03.44.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:44:28 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH 0/3] phy: qcom: qmp-combo: Fix orientation and mode changes
 with DP in use
Date: Wed, 09 Dec 2026 13:44:19 +0200
Message-Id: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-0-b2df06ac46f1@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2NSw7CMAwFr1J5jaXGQKVwFcSiNIZ4kThNIj6qe
 ncsVk+zeDMbNK7CDS7DBpVf0kSzgTsMsMQ5PxklGAONNDkaPZb4xXXRhGsqaHtXVDPkPne7YtL
 A+JYeMRR0Rzr7k/PkJwYzlsoP+fxr19u+/wChIBvNfQAAAA==
X-Change-ID: 20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-13259419296e
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3843;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=hifKQWfK4kozDH1w/FMDJxIJzzARhJ9EfZsTuXKG0l4=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGT8XUP1y0sG5xxYjZ3y26dsKvI2ydEhqp3e13
 E/pgw3J8SGJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxk/FwAKCRAbX0TJAJUV
 VprND/936003wNcltVYvSyF5dw87Hw7+GqbuuDKWE/q8BNtwo8o87qIDBAUUHfFZgj9j4sncW3A
 AcvZRrQw4UJagWffnzsCNrwwCM2a7tCfEheZM14Agq/5jUYbHYv1eTQaTZ4FqjeIiZQv8hw+/PP
 MccFsw1z+8cHpadmIq4r3pQmvjN/Xne3YskZdgufWIUzXa8Q03+a5d3QMaDXHh5li11ODDDdC1F
 aU2sMUvt2YJXvbZEGRWiS+RzvI3tuUtr73jvFvl46xYX/cvYD4fX4VfByYkhxw0aXSVFf79eF0c
 Me/a/KhmBvp+nk7x80uFJQfOcNiHLLJqfjmata3nGlZvp5pax8AB+qpLcM8o/O4Nwf09blkxBfe
 gAToxW6wUM69JgBqLyY260hULbb6OqmIOEBdj+Mfz/ihwfkJA66dv+kvlUuWrCjxm90ksCENkFs
 N2K4uP2OUuin/5ts5iiQzwyJ6i5DYuXBsh3LC611qG/LKjBQsOTNuQDjBcTag3fGbT5lZpYYIA1
 sUf587zZzLpJZXuOpYf6FxzVww/VdHTaP3ZUBi2iIJRuPzsIwoJZvHByG2ljaOANYoEazkVuH2Q
 kAwujTDv2x1FvUsfumb8X2iGVAyifvu6Xr3/u3Kmx8BKpgmQfmDcltEDEmaG+7JWUYPrAi4vD2K
 jF5oQfPOQ6z+pZQ==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b193f1f cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=LHAcOd95Bph-h5_C354A:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX6HQLwTAkVQ10
 7ZV1NWsMSlCtvM9kO8rPw+3vwNIN+oRjbtFzWZ6ba+51BAl1+1B+Ou5gW92upveKTxwfd5+5LSt
 IWXh2HkrabVyHAKQ+xd4Jm/uACSnqPw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX7FpQRIdQ9doR
 tBeXmYztJ8osvgpG1S2Voxn1i1U3baq8fm1X17RF+UnKGTO4HEMP/nTcEq5n/Hfx8MF51e4ZmCj
 PNfWrgL3AGKcfhYn56uKENdf3MynaCL9rtXuGhFhTEW5jQilLvE/gDOy9/Ia+STtvKRV8Rga+c+
 ulxdtdOym/9q1heXr0+kgZ1SMMhL2CQ3Sm7s5fVaf7eWqbzKG99AqqXEA0oUVIeQ/Ya0egfCZii
 G3wIyfxUH4SjJKAuXZs2BEKsPWLJ8qS8LIwsMN07d+lpNSa18ekE4kRlqPOn9IBB4l9MjNzT61J
 UY3QYuEs2F9i7nb2N7DWrV93eWf3DrUFQxeaa3tYVkaxGskFwXtSzZs3xbtpuNzhm+tEzfvnhrO
 HHW+/oaRSCARYLAwXv+FrG9visketSkXzVNdgJTzlSNf7rlbi0mBJKoAaicduk9nO0evxMyYiGS
 XPJiE2uAXI/PwqpCD9g==
X-Proofpoint-ORIG-GUID: qVGTEG9Ttg4eeQ8CemlTbgAisuT7KSMa
X-Proofpoint-GUID: qVGTEG9Ttg4eeQ8CemlTbgAisuT7KSMa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090043

Unplugging a USB-C DP monitor and plugging it back in the other way
around, before the compositor has disabled the output, goes wrong in the
QMP combo PHY in three ways:

 - an orientation change powers the USB PCS back on even in DP-only
   mode, where it cannot come up (patch 1);
 - an orientation change resets the whole PHY under a DP link that is
   still running (patch 2);
 - a mode switch requested while the DP PHY is powered on is dropped
   instead of being applied later (patch 3).

Patch 2 was seen on the Lenovo ThinkPad T14s Gen 7 (Glymur). When a
USB-C DP monitor is unplugged, the DP link and PHY stay powered on until
the compositor reacts to the hotplug event and commits a modeset that
disables the output. That takes a few seconds with GNOME Shell,
measured at 3.2 to 3.7 seconds there. Plugging the monitor back in the
other way around within that time resets the machine.

With patch 2 alone the machine no longer resets, but a monitor that is
plugged back in flipped within that time stays black until the output is
disabled, as the new orientation is only applied once the DP PHY is
powered off. That part is dealt with on the DP controller side, by a
separate series for drm/msm/dp ("drm/msm/dp: Fix unplugging and
replugging a USB-C DP sink with the output enabled"). The two do not
depend on each other to apply or build.

Patches 1 and 3 come from the Dell XPS 13 9345 (X1E80100), where the
same unplug and flipped replug of a DP monitor ended with

  qcom-qmp-combo-phy fda000.phy: phy initialization timed-out

and no picture. That the PHY was in DP-only mode at that point is
inferred from the monitor having no USB function; it was not read back
from the PHY.

That failing USB power on also ends in "already disabled" and "already
unprepared" warnings for the pipe clock. Those are fixed by a separate
patch ("phy: qcom: qmp-combo: Don't disable the pipe clock on USB power
on failure"). It applies independently of this series.

Testing:

 - XPS 13 9345, an earlier version of the three patches together with
   the DP series, on a v7.4-rc6 based tree: several dozen unplug and
   replug cycles of a DP monitor with alternating orientations. The
   monitor came back every time and the timeout above was not seen
   again.
 - XPS 13 9345, this version together with the DP series and the pipe
   clock fix, on a v7.4-rc6 based tree: 9 unplug and replug cycles of a
   DP monitor, most of them with the orientation changed and one of them
   after the compositor had already disabled the output. The monitor
   came back every time, with no timeout and no clock warnings. Nothing
   USB4 was connected, so dropping the pending changes in USB4 mode has
   not been exercised.
 - T14s Gen 7: patch 2 in its earlier form, with the sequence open-coded
   rather than on top of patch 1, together with the DP series, on a
   v7.4-rc6 based tree carrying the pending Glymur patches: dozens of
   quick unplug and replug cycles with alternating orientations, picture
   every time and no reset. Patches 1 and 3 have not been run there.
 - On top of linux-phy/next the series is build tested only.

Prepared with help from an LLM-based assistant.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Abel Vesa (3):
      phy: qcom: qmp-combo: Keep the PHY mode when changing the orientation
      phy: qcom: qmp-combo: Defer orientation changes while DP is powered on
      phy: qcom: qmp-combo: Defer mode switches while DP is powered on

 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 97 ++++++++++++++++++++++++++-----
 1 file changed, 82 insertions(+), 15 deletions(-)
---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-13259419296e

Best regards,
-- 

Abel

