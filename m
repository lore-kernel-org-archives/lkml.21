Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985296;
	b=KePS0ANG6jZz425TUMYIhxOlj7aASyuBvWuJKxhOCcGNkXZ2YIrwvp0QE7h99LOM/DPJ
	 EwfTFj1QDZt395iRDl2CT2GGue1mcjF6gdgtwFn5hARuT4IqTih7orG2CqjV73Mvxhywg
	 mQbudLWgcV0QZ0nAHhD5pWuSIDmndqGFMBJsYppvV3BmtnLj5Ei2w/o9HNnJFnSYedgBr
	 ElSfy5/+pKUKjdnDF2F1IFCSUMUA4vm77VO5UrgCM/AHuKgGeHV3yIpKnza58dwnm/HLl
	 GTKE7ufK6ny3ldY1zE82MX/rQRTkLArYquapWyOFvTur8LcC9eFLDiRK0KhynKHCpYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985296;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HD+VDBRWdVFraQetUl7NxiMAb43b9sfk9IDv+ZPLpRk=;
	b=1coOuDbciLyR/mPEVCJHzDWoa5EIYxIq/OzU+YfLcUjLDi/qwQarYNY3AxExlnmW5Pay
	 jTsoEBfEBFNU38rXsDvaGrhZC6RDz1+57XSjcM/wiI2E2GMmwsDxhqEYwhxvl+TXnG292
	 V9Zqf4ETpGTLYS6jboGrmSDzYmRo+LuDQPfbdl98lonk3k7WCPtQZC4+0qAP6e0T1pEwf
	 eaShcVp2RJbwZQ9m8hdFWdx+mW8azwhCHkgnjWhlCJGyEKyZfmLkGUxaZCinl0BySzI9D
	 akYg+M+4q6bhFiVGVJoZDFfhqe48+oawmhORE6lUDa5+lTnW7KCWtirdUkvKjb2VnLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mJpxUpf6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dllsTKah;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F167606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F167606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mJpxUpf6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dllsTKah
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p4Ta1473624
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:34:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=HD+VDBRWdVFraQetUl7NxiMAb43b9sfk9ID
	v+ZPLpRk=; b=mJpxUpf6CntTApi+Y9KTXJl1DvsfNsV2lf0oEzIhq5Cu7FdMWY7
	nASJ3MO8pQpnA4+qqFfshSRaoBAQ7D+DH0CWgpLtysMDnomVzj3FipzeiPfF8aZ3
	Rpl1SUJw0JndW1tB6Q9rnSpobhtzsFZlzx7RS/NgurpctwnRGvYPi6XlZYDIl6fm
	3muSvSeiC9Etj3VHRs6VmJqgxbzbBbhhnEnDJZ//Lm6N8zqltVEXhbEU6lMWhmLN
	3LpDcEcaZwevJGVrR74oxMm1bBgLJnJlYhjJwF1sOc1DIiRuMmMN8cu5lFnrQmeW
	4kvad6RmOrC1YB3OlHkmGZvRcLCYgHi55Bw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf0w2r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:34:54 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536720195ebso9798731cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:34:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985293; x=1797590093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HD+VDBRWdVFraQetUl7NxiMAb43b9sfk9IDv+ZPLpRk=;
        b=dllsTKahkuk3YYIozy2YoO5m4GpaEVfi2UzLTjVfPgKaBwIYgX5T/t0zF6vIqtEY4s
         pwiBHN2/DGe4ROnnfJIYEgBDkvK2gRh3z55k+Sp6+zuveLx3hzgWI2cEtMLypnhayPj0
         CD7rRbyEV0Sn5n/F/j0Um+0VeNSkFEWfgKN8h1WPSBWz4mpNUfcl7QnyASQ5YMv9nimO
         c0hdSM4B1dWN9MnyA7VsLHzh5pLC+ifV3K1Eo7WHVz8HT26ba6muQju8BBNPiVwA9TsS
         SVClpF1bvC7o0fWcW1WWeJu8+7IW0zHs051LjgeVAfbt5hav3LyhTM2z5NTDIybsmyyu
         fTXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985293; x=1797590093;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HD+VDBRWdVFraQetUl7NxiMAb43b9sfk9IDv+ZPLpRk=;
        b=MZRoMwWIwnb4wN3sbHYFuwDNnCmHxWo52UJFst+jnffmq+h4kM30mZnMkJB413xo26
         c6h7ARlNU3AddHeA1ONXKrp4w6mRSJilp1Gv+9PGXtPO16pcTmSQwCbwf4PfHOHPKRBn
         2xA0tPluYkd9hQTxq2kFDo0MAF93qTyjNklx2QhoXw4tiTS9J3jC4gWFNL3KZy6RbtYc
         aoCVZmM1feZtNQihrK/JTLApDdHAsbKXP8WhjWv9hZg1x44qh0pDOuo5UPMbxtieMBmI
         1j+MHOkzu8hejbTUldhI97H9gt93MFQmdL9lnlhhn+tY7UW+kNhI61RI9vdEToUaG3g9
         cAdw==
X-Forwarded-Encrypted: i=1; AL+hErGNC+5l4cyTBVND3jhLqBhGLvOJaVNfIXxwUsJzVnb/kZ8IstSZuXvno8DrKDwrNUs7MC1Q4i0wZy6IA9k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LQhj0Rj7Jj1a1ELPLfEI6U8pZp7sJ6QxhTf2aaLEOo23r/EUq
	WOpKUJ9SOTLjz3Gsv1OMGqtdyw34abiWuLqpXkTLBHjxqZEeHGwaAB8iLL3+Y7myIoP9BKpZIuC
	eubEAeS0MOCeIBJVZCM6XZkavu3e608tSa2dq9KEDB4bcpmjw8y1DwNgcvmBNw5+mT0I=
X-Gm-Gg: AZFdTZeMhBGzSJVTOnFkvbFwYctdZj8QSBw54i4EIiV+Xj0qcMQF7A4CC+3FIbXHOky
	y4zpaZPXFGzO/QkvTbMUQJgmvIuhhqyPq4j+rZi3JyhzM/x3H1kDRsVrOhukQtzaCqr+qJ5k8Po
	ECF2pg+FNaeNl4630akH4lRe5KlThSkLznZ94KMm3dxUpR4Xg6Dv1WU48thgz87arp+Sb7ylC8v
	s9jcXr6yj8Pq6VxW4YzesN2/T7OI2UwRIfGiS2k8TbzyM4AtvRC7vkyaJ7uCWtJRJQa4Y6dkAcr
	KQHpNJnjfDDTJrkAdHLvvhxkGf2sAxVH3P3yMbzIt1OW/QDZMWQ2/SYF8qyXrUYOl/yL4EyRwMI
	trrdkRg9xnO8nNROyRmwb8B1edffCiqD5+0/OCqlMp5GR7mOs7GMGFdEj5OuPBsutEguRA5iX6K
	9sCPyWixUSRjMcGioB/YvtFToKO3Z1+uW17xRuQxnmZw0f3qpjmRbgbby8JiBPmfPF1vf3sX95
X-Received: by 2002:a05:622a:454:b0:536:69d:9cd3 with SMTP id d75a77b69052e-55e99218d61mr37522101cf.77.1796985293355;
        Fri, 11 Dec 2026 02:34:53 -0800 (PST)
X-Received: by 2002:a05:622a:454:b0:536:69d:9cd3 with SMTP id d75a77b69052e-55e99218d61mr37521661cf.77.1796985292712;
        Fri, 11 Dec 2026 02:34:52 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm4922357f8f.12.2026.12.11.02.34.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:34:51 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [GIT PULL] gpio fixes for v7.4-rc7
Date: Fri, 11 Dec 2026 11:34:46 +0100
Message-ID: <20261211103446.40016-1-bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX0y7b9UrGcNM6
 0BNjXTk8A8VsXOui0Y6Rqk7d0+TM3aEt8aWalz9fiNuWAeNBPW2PKFzHJmk4ULA9/Z1q/F/VOHk
 zCQdBweOtHt3uZSeNnFa0H8FPYXh5ig=
X-Proofpoint-ORIG-GUID: EBipYYO9BVc2795u8BUhZK80-j7OmP_L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX40mWqEkTrxjN
 ep2sOJuzeWW4DYa+MXr8jTiubMez5wAyqzXjjYx/PD0j48hQfaGNmf943bR70zEs8SioKyBar6g
 OM2XfyMzfUerlG452Y7eJukl34u6V97OR2h5A5X7wq+dR9fitOcr8BLvzcNvn4Y8BDXAW+HmM/Y
 MRswQ6k4IfOXQeKR9ju5VibMCu7XDBOa+jAKLKEFUKSj1rNsc1F4iwnirkIBdpYizbZT+m+IOic
 Y1vRDVuHUcmdjfT7fB0qBCSfzrkRaNNi2tk7buYfp1BwuuSMBXsBpym9sLc1upcnGTZVwT3O+O3
 7w15eo+oBxRXA6cX0N8z1Ss00aZNTvI+GObD5RI2LRC9CaxBtYId4aN5uds5w69kOJbOnCk0Ypn
 zwOv+QnzxfH+4z/Wh2QSRg8n+jbq4bMqgfeduMePNW11fDZDPg8XRce7kcm+gzMa6jdmSAd33ps
 MF8GxrW9nzRAkH1rBqg==
X-Proofpoint-GUID: EBipYYO9BVc2795u8BUhZK80-j7OmP_L
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bd1ce cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=fqCbev0KhgtKaC9-K_wA:9
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

Linus,

Please pull the following set of GPIO fixes for the next RC.

Thanks,
Bartosz

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git gpio-fixes-for-v7.4-rc7

for you to fetch changes up to e78236a3cada1e34587aa9bc6e31130b91827ef5:

  gpio: cadence: Restore irqsave locking for the generic chip lock (2026-12-09 15:23:01 +0100)

----------------------------------------------------------------
gpio fixes for v7.4-rc7

- Fix firmware node reference count underflows in several GPIO drivers
- Fix a memory leak in GPIO character device code
- Fix the list of accepted direction values for gpio-virtuser in docs
- Revert to irqsave locking in gpio-cadence
- Fix a dtbs_check warning by adding a missing Ambaeralla CV75 variant
- Return -ENODEV when the USB interface is gone in gpio-mpsse
- Don't call kfree() on an IS_ERR() pointer in
  for_each_hwgpio_in_range()
- Fix irq state handler setup order in gpio-mxs
- Fix several locking and interrupt handling bugs in gpio-mvebu

----------------------------------------------------------------
Dmitry Torokhov (6):
      gpio: arizona: Fix firmware node reference count underflow
      gpio: tps6586x: Fix firmware node reference count underflow
      gpio: tps65910: Fix firmware node reference count underflow
      gpio: twl6040: Fix firmware node reference count underflow
      gpio: wm831x: Fix firmware node reference count underflow
      gpio: cros-ec: Fix firmware node reference count underflow

Haocheng Yu (1):
      gpio: cdev: fix memory leak in lineinfo_changed_notify

Hiroki Nakajima (1):
      gpio: cadence: Restore irqsave locking for the generic chip lock

Lin Tzu Yang (1):
      Documentation: gpio: virtuser: list the accepted direction values

Long Zhao (1):
      dt-bindings: gpio: pl061: add Ambarella CV75 variant

Maxin B. John (1):
      gpiolib: fix kfree() of an error pointer in for_each_hwgpio_in_range()

Rosen Penev (5):
      gpio: mvebu: use a raw-locked regmap on Armada 7K/8K too
      gpio: mvebu: restore suspend-time irq masks under gc->lock
      gpio: mvebu: don't re-mask irqs unmasked during early resume
      gpio: mvebu: don't request the PWM GPIO under a spinlock
      gpio: mvebu: report the PWM line's own enable bit

Tian Xuechen (1):
      gpio: mxs: Fix potential stale handler on probe failure

YuanZhe Liu (1):
      gpio: mpsse: return -ENODEV when the USB interface is gone

 Documentation/admin-guide/gpio/gpio-virtuser.rst   |   5 +-
 .../devicetree/bindings/gpio/pl061-gpio.yaml       |  25 ++-
 drivers/gpio/gpio-arizona.c                        |   3 +-
 drivers/gpio/gpio-cadence.c                        |   6 +-
 drivers/gpio/gpio-cros-ec.c                        |  26 ++-
 drivers/gpio/gpio-mpsse.c                          |  33 +++-
 drivers/gpio/gpio-mvebu.c                          | 178 +++++++++++++--------
 drivers/gpio/gpio-mxs.c                            |   8 +-
 drivers/gpio/gpio-tps6586x.c                       |   3 +-
 drivers/gpio/gpio-tps65910.c                       |   3 +-
 drivers/gpio/gpio-twl6040.c                        |   3 +-
 drivers/gpio/gpio-wm831x.c                         |   3 +-
 drivers/gpio/gpiolib-cdev.c                        |   1 +
 include/linux/gpio/driver.h                        |   2 +-
 14 files changed, 198 insertions(+), 101 deletions(-)
