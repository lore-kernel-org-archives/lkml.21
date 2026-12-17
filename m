Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530404;
	b=N3HziuMZsO8eNoOz6as+0qPdL2rj6e2LAqG1/iGVSlAH2T2KIZ69VjVR5Gi3jbvu8znw
	 quLa6Iw5zONFKDc9IP68fBgEDuJ+857bqYp9BehtihmYe9yklOJpFwAm07WSlxIxkDU2r
	 aXHchWpdVVFdK78zjI7w74/E6k10w+4CE7Uu5Q4NG7um5aJcEQTLfBvnGyxUOEhEunm2G
	 qE31IK6MacC3HAiq98VFsMvM+QebveFlav8o00rYH6oRtNgmcCw3NHmNaXk8YM9iybnFw
	 cVKfogfo1ty4ERg/Amr9utScOF2hMC6yoT8TbB22U0fOow5FIY+YN7vYVUITv4nSx/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530404;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R6Hzbh47l403TriOuVCLdA4lWu8hso8eToruy7agJ5U=;
	b=Pz5XWaNuGNrznSXUYLIxio+nAhXWVL/tNMpio9OVRVfgVaMZdIlb59BcU2uFaSw1wiiP
	 arFJwZNZb8VA4glNFr4zlzyROB2kxbTpYFUrXjmXoSBd0voNXPBVXeBGvs4WPigv5ca8e
	 AVi0P56iR+rAeCV/WakR+rhM2A4MvKz+NPP0AVW1fPqAM/DuI87vaiH0trRCBeJ2ErGyc
	 hPktY48pJbaKaaGAMdKy5q49ZZQr1a7xCjeIO/IbAHWbokF8/1rm6OLYf76JCXEqE+kGF
	 o520UOf2UndgV9JouJftO4gSclF/VAZvYBXCKKwzgRYTrWAbqgBgjBU6E3euDK2RdLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iF+KeGNb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRhSNehh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92666606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92666606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iF+KeGNb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRhSNehh
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8bgG045698
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=R6Hzbh47l403TriOuVCLdA
	4lWu8hso8eToruy7agJ5U=; b=iF+KeGNbTRIi/6z5kf6fdFGtt+f2oIAZE5QRKK
	ZYmcvWDRKRUd15s4HaFIlg27Ykdjw3tNc578YanS+gRmKh7+qLEaG7AGDDR0Husf
	InADtjt0ttb5Zu/qEwFBr9/MgJ5MbAlPV6XtNENjiCAHt6rz2UEwOnw6eCwVrbNs
	n3td1sKL6BzdhXyTbo3fUAy6/+K4YLSum5h0mykUwos8R4V1X/lH1tTChm3dDyDk
	lbArnQbVDyyW+63J6MA2duImEEI5MaXq0qBJtS+cZ5c198GF2We28MqoWCnurkER
	wepd2kTcDBKB5CLvxtSLAsxzoxcnqiLdjq8iG87Yw9wuI2ng==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgke3v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:02 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f540ba08b3so9447005ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:00:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797530401; x=1798135201; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R6Hzbh47l403TriOuVCLdA4lWu8hso8eToruy7agJ5U=;
        b=KRhSNehh0EcXOxNELCe3fNMZ0uh6miO76dak3C4g29hWVeP/MhS0dgb1CquH0SkJ/p
         8cpPQWFXC0SLHQPG36oF6RbNJfBquGKSa9f3EYnrF68ktc8lgnfGGC2fwKa8mp4+HdGJ
         0SD0LcQPmapByr1I4vcQdBVr5ElxlBXKLjHPlBGM5R2h3+HYjIJUAbTpicdgTjNyV3mp
         gMPQp0Shknv89+1A2HYqr19rRaLgtXJ2ktMmj2GXj7CZWS5+KyMOTTK8UBK3l+njUUdO
         cBpNYrhDk4ATFAfU/PVzzjKj2F1qW+keUrp5s6ITfF+ZPDuIKR1tFodES4Nis9nUMJ4c
         rrrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530401; x=1798135201;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R6Hzbh47l403TriOuVCLdA4lWu8hso8eToruy7agJ5U=;
        b=s8ObkQaVXg5BD+URGkYRZUppwtiVca+SV/X+ZVoRtQarTHZ7PL9F4ElfHjiV+r9hhB
         nokxtwH2RQAV8A2AZQ8HwX/AdqJApe4d+bzoYMHTIFUBv3E2j5vFIqf2VRroqYwbr1ox
         rZvRyeumeQqfvd0tZYuR2RF/FkEcSx2xwxgXB/8kjdHJPWCNf//AENckD7yAONebhL4p
         i7R5NrjJlF/bfCaGoBR+ZqI/gGJmXZZZz19ULcHg0E0Q6hRBaiYyZ5cPoKayU+IL2wzx
         guKOGbsM98ut1bUn++g3Ek93I2hxK6KYR8DcYDr8u8L2gbHVwykZFiv+PK7Uon+qiqTA
         nURA==
X-Forwarded-Encrypted: i=1; AL+hErEjAa+h8MqCSiCh7F8bdwgiAXBeR8yMTKNEOkCLD2o+5Vj93Hmwty1dbGupEg5Hs98kfvkxssVBhVm+4s4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlVbutSsu9BWgVEjHXRlG+GlcULXrMdtRzkjyToejHtiVKBkWZ
	zbWVMCDSzag01EpULQHeuqwW9PTgDp1IvbQ/lI8+PRHCZ8YG1akEWi9hT0BQqH4nUPXZfPWXSvU
	F1QQJetyQPIyutm6PIXgEtAWqUjUsaaxzFJ2uakXucnDIW5rmQSoKIYk8YHeSh3sdFsY=
X-Gm-Gg: AZFdTZfuWxAfxRUboMCxpy1cYZATQyiyPTompbtzU7TJ/0geJOea/oPnXjvSlTP1ShW
	bQ+R7oqswd1uWin/AHbY/WYWYI4D9lxVUTjZ8vZAIJ6+67zsRB4nOsG9IN96dm9W3D3ypQsUvFd
	UVajqlNtR/nGYydYydf8nHAHqpzeqllqcOYh2wj3KF7g9vd1MlX05Miiqj+eG2/wGIjAfow6pWj
	iYrLa5A5814uDrYFZ91IAfjjom9i8hh4Xa901aNeH7VR9vhML80FpgND9zpBY0LY7tPhL4ZeTbM
	2gXyShY/SP77weNyH6F99EZo9KsakLmKMAF97a3cAtkay9YZJmk9uaUZWe8hbgJ3zkBXw5KCGwl
	dV3jETL1evUODvja/eOqAQrBWG+t101tcLVbfSIWKsW+6ujy3DdLqm58SJJQSxVBKn4sMQlLYmv
	MXs5c0j/Hf5vMzNiBRAnR9EobqXnjd5GIanKFSmpwFYPub7t3v2/qqi1I7KFRFcAOfWIdN7Lg=
X-Received: by 2002:a17:903:22ce:b0:2f5:33b1:95d7 with SMTP id d9443c01a7336-2f5490220e8mr24628135ad.41.1797530401302;
        Thu, 17 Dec 2026 10:00:01 -0800 (PST)
X-Received: by 2002:a17:903:22ce:b0:2f5:33b1:95d7 with SMTP id d9443c01a7336-2f5490220e8mr24627885ad.41.1797530400686;
        Thu, 17 Dec 2026 10:00:00 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b20sm83750415ad.20.2026.12.17.10.00.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:00 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        David Airlie <airlied@gmail.com>,
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Philipp Stanner <phasta@kernel.org>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH v6 0/7] drm/gem: Add some cleanup
Date: Thu, 17 Dec 2026 09:59:46 -0800
Message-ID: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 2rSo9DOIrPYV1slDaDJux8gUOt0IPs4N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfXxuUYcer3SFdI
 tEOvQEzFQdCr04+LBpgkBh6UUS1uudqrQBr62diFsgq53GMbNTMdBwMcsZ5Q5E4d+bzlGf0R61Z
 P/8FEsEMimqLhsG44sMQwucRgJTOK1rA+AWAks4kdYz+fB3p7/jnCqcNf/1tHyD9cC+3PRqqLLc
 3KFG/qKiJz30rYe5HMH4y9qiBnzpY2R6KOe2lyIyfGMuOpXBa7sbJLQ+waNi4Yz/glYQYkEDQZM
 2ZgKHCwObTYR7L9nVTfWdrlVEytlZPLOyXqEvwRn0hdiZDijpxMWurMMlBG09I3/OepaBvxnCQM
 QVfw5k506CLMtslN3ToNzXGBj+E54vLxRAd1vFERcCkY4JjUUVAUmHGcvtFlpxelXecewvWYfMP
 yZD/MN62z337DZLfgTywUohqaQLvc9jWQHlQRFkc8yWGppluUphrvWYRuVytzlh7/Ehkv3tcQEb
 CrrF6058oBS5TcYAOuw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfXwL/HuhfWfkPF
 EuZ922V81UVN83W8VK63nxbEqjfGV/yrcNM9/x3+d0Owvm25XvAT0e9JaZSakuxBi6/khRYY52b
 2p8ohlbUcNjdOqWxuxAUj5Fawp0+6U4=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b242322 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VK4QIWsOcLTfjITZmJwA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: 2rSo9DOIrPYV1slDaDJux8gUOt0IPs4N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170071

I've converted some parts of core GEM related bits to use the cleanup
helpers.  I also added __free(dma_buf) which was useful in some of
the prime code.

(only change in v6 is commit msg on the last patch)

Rob Clark (7):
  drm/gem: Add some cleanup
  dma-buf: Add some cleanup
  drm/gem: Use cleanup helpers
  drm/client: Use cleanup helpers
  drm/prime: drm_gem_prime_mmap() cleanup
  drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
  drm/prime: drm_gem_prime_fd_to_handle() cleanup

 drivers/gpu/drm/drm_client.c |  31 +++----
 drivers/gpu/drm/drm_gem.c    | 122 +++++++++-----------------
 drivers/gpu/drm/drm_prime.c  | 160 +++++++++++++----------------------
 include/drm/drm_gem.h        |   3 +
 include/linux/dma-buf.h      |   2 +
 5 files changed, 116 insertions(+), 202 deletions(-)

-- 
2.56.1

