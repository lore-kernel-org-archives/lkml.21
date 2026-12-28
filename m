Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436337;
	b=xNX0fGOcpVUtTxz7WLQ15CaaxG0PP1mJpZbXhLcOGhtt3WtmJNmA3mih8QphteyDxY3y
	 7p0FJxb/pvslsNpt6nhU/vrz+5WRFivJkdjlM/ycU9WIrXiMGyR1Q/ujTWxLitcxNY1eL
	 LDbYRtJaq3+Br0sXtrgnx2WkXwrYpKqM/EgCs6zumdWAfgNdk1dQlHj+DNY2UpdmP4L8e
	 ii9LXGricO4i2q6fCtxAF7rKOBRq+8nIvkDRoSQxKWamHOGmqHi//JAU/Tj40CxqwXsJi
	 UvH6dyuxrUXINurUAvh2lno3eLylwBCOLhwSg/CqAPPO3+aBix4LUkKP52Z9GiYRIYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436337;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=avptwctAV7o/W3aJmojb5a8HWSr2wFWKWsgVtWE6hY8=;
	b=C/csBI3NMMWQ9T+ZTkR+makrGG8361eO2U/6UNjbq9YC0iib6LSPRnc0NRuslGiWuFk4
	 CjG/80DsiXc7B7UFnz/i2W4Z/IXIMi7pUAjls28ndm3aEAg8Q4RvSyowCvAgloyKYZr17
	 6O3xdGFFrFQI9s7Hp2fxo6rKLsKAaP0MGev+IUNeKxcWJ7xcrp+SdbiPHsg59+s9gEbUb
	 HWcrEzWb2i2YbgJXpM1yNPj0iYJ8bSD5yBhK8K1BOMbhrnPyprgtB0WyEfQXGYWVhtZwC
	 nwSGJdW5+D14D+XRLRNxVfxm9KCLH/8Pavovj7tbfsQzgghY5u3fEvNObyxbRRB2bcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LXps5r67;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=adN8SE6E;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D51606A684
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D51606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LXps5r67;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=adN8SE6E
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3pFef106500
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:38:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	avptwctAV7o/W3aJmojb5a8HWSr2wFWKWsgVtWE6hY8=; b=LXps5r67n4Ae6q/i
	MWaMXFS/VUk6fbs8swRb/hHfBI4ze0lrnMlZgmmb0x8IqCp143UKzogTGhQOSFRP
	XYCr3Ksy9r38q+23M0E1p1f9Zwx0F+TdsXlRtgYLNzZS/rapH4Bbj6/0j4sxYWx1
	NN82UEK2SYF19mjNl87VPJZ0JI/2SMTY1M4H5m/L8PcGuk7eNzTIDyP1j71zrlGD
	PYvnp53Eb8pDueuhrSlZ1pBuO3shozF+6Gv9+HoRyL/whCKS65qUlRZWm4DAPJpL
	Bagp07ACNIP/EOO3eEL0SFBAuozrFWQi+H0BmGeqF1gf69F/JuqyNArvZ5IsTlhk
	l049QA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp49dw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:38:55 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb9ad93808so4909245a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 21:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798436334; x=1799041134; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=avptwctAV7o/W3aJmojb5a8HWSr2wFWKWsgVtWE6hY8=;
        b=adN8SE6EhYOjCO22HJDDL0RAHBaXebqU5qI+Cvoh3vRwI00Nom55TzbrrJ4SAch1yF
         3TTEuxkveJeLJDcHLxMqnYDXWa3HQPanielv0XJf1B/lcPIUcT1F5BXOTvGVnEnTT56Y
         3stu0y+GS8RJIZkJoRi+YY34htJpBrnUrY1a/0eidN3nO0iVyKV46wZGEA9uf6v1eiaK
         HQb5px0l133wxOXX08q8i1E45GM6RwEluSXZ4QyqDhwMice8YsH7uwbTDa4m/xRIbUBB
         tIYH4ZRsv8p8PnU0XDIFaQvFl3tBP+9eqVCvZDJIw//lWs3CCqWEhxlN8BrTpIj4cPtL
         QccA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436334; x=1799041134;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=avptwctAV7o/W3aJmojb5a8HWSr2wFWKWsgVtWE6hY8=;
        b=sgkb5DJQauNVeQ2Jg7A028lz+MRgpM1+lo1rYq6QqcXaI/z7/JqjMA4p2WNRqjL5XS
         dA5xh8+56AIAhsNMIHTV5iWe3nLqEDT1U2ZU/MAOAS+C/eh+Qbr8SENg0bu5uNcILB51
         1RMeP/Dq9wjxxL2CKCip19xEReFpLhLB6urw5m3EgTOfSoy60VSOKKoVZpD0oHIe1GQZ
         KDGKWp+xwyDxJ2/FF/UPH/9gn0MEMgEOytBlBz5Q7CFR9ApyM47Xtj6ClwB8IX2nZDFK
         hD31vqxmafgsxzt5uwz03tVV/bvaI9zGZFbcRbb1vfN0vxGbHkrMtNPwU5WJ2b7WXFd4
         4Rmg==
X-Forwarded-Encrypted: i=1; AL+hErGVQrKnjiNy2q4AkAfH76Je6zmputQ7Oq/jRGowlL1ryFt2U/5rpzVFjY22FVK5Gegxp477Cmi4/lXX23M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHSbSL5TYNSzCnPRiW3M6OCUOV5+fgg8+4y4OgUPoxnIPZslgR
	qv43b1S+tjq6ICeosQNQVyREH3WUq5fRFeLHuA2bqLEICoCuoaEHsJH5pxEnJXoeXd6c0xRAcpY
	pa6s8t4p9X/Mi1po1HxCJCw6vnrykQUaXZhiZQCAmnglpG2QNPoil3qcCph3bFMK1Qj8=
X-Gm-Gg: AZFdTZdWEN/B2fZOv5T476+OPDAHEt6HucBhaQ0Om70RihJbZ/KnfsDEh4DnrY/XRy2
	dIpqgo7caAycw4h42PpBJu6/JjkEHKX5LEEcOCYpaJvTuigRqxuFqmyxHy8EByirL9+w/H03rPT
	EBiiLiibNrKLlR1nAGTCJ6jWkl/CN681sAZkDfl0HxRCShcDvFVsV3wz5xrtY4K+H+9bt5Nesvs
	SkAS+ry7GbHttEtPeenWVke5QYoZrGwszHLvy+lJ+tWYNPYRv9E7E9loQfNE1Od4xF1hBXqZQh3
	BgfYk7bbCv2qv3XZ9CMiKuVIL09VUWhkY9A3cvl0PEky4G4AYqf/EkvfMlscvo6NSek3JGCuRNs
	QgjSPcy8Ihm4jpy5BNMUycPA+eBB1teE5c2HLjGoeRPJlizyxW3idcASswtxlw0k90D7a3VYp2K
	AlFAUHxDDUl7DNldk=
X-Received: by 2002:a17:90b:164c:b0:3b0:9310:b255 with SMTP id 98e67ed59e1d1-3bbbb7d39d3mr10167801a91.36.1798436333676;
        Sun, 27 Dec 2026 21:38:53 -0800 (PST)
X-Received: by 2002:a17:90b:164c:b0:3b0:9310:b255 with SMTP id 98e67ed59e1d1-3bbbb7d39d3mr10167775a91.36.1798436333097;
        Sun, 27 Dec 2026 21:38:53 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.38.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:38:52 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:51 +0530
Subject: [PATCH v5 20/26] accel/qda: Add remote attach to root and sensors
 protection domains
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
Message-Id: <20261228-qda-v2-v5-20-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
In-Reply-To: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
To: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>
Cc: Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        krzk@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        andersson@kernel.org, rob.clark@oss.qualcomm.com,
        lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com,
        sandheep@qti.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Daniel Pereira <danielmaraboo@gmail.com>,
        Tomeu Vizoso <tomeu@tomeuvizoso.net>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava Raju <quic_chennak@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=14857;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=Uo52w+V901geiWnrybbH6GahL1Ve1y8PRgNM8qqz7wE=;
 b=IJMtireITwlRUPbdEfXzIXPe7uk3QfDfQ4RDdG0KpsW85q+q1iMKcl7U11U7VzwEI6m1MFw1L
 FWaxmBQseJRDKuFYB3h5+Noxnt+MAzHr+HzLZlRybxDU8xsN9bn8Ojz
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-ORIG-GUID: 7M6Awlztzplu-OGcb3PNnvxzPqRd0nAt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX2vmrpOO1EHCQ
 FOWQZlJ9hKH7B5Pa2QArDamK9+qXk9eMn5nRTP3YRYYPpGc1xwPegkY8wz8Xs57I93qtXnBnaPa
 O4mw6TvHdY7rzQQZoi1txDyI6sUeokm9YG94/KkMBCbMpiIsQNQ/eIyZlv5B5AfYN/3GnOSJXmk
 Sxd9tMGhhgp5KHytL3+0MY/1Xc8SXKabV1D/UbTkMXA9BJYtkApimlCFIuBTc/rmsZEXIXoGBEO
 L+SNtAQ3JWFu2g0l7+TtOliiEWRhME2+wi3S/OcsuIEHxdQQaz2KePlOaEJ4tKQMo9FsYHuon/M
 QsoQzHQoEzXORDv28qCq4Ofj49hASYhn6rnbszXiLwbKz3WNsrPnNzr1ihTrNmYHmxJR5raS3JN
 r/SLS/VhaqPexdX56XE/dx/+3Z7oohx4Wa5ifvm3ARqOYbxZivnLqCtT/h2XW0y5aza/enFnTbN
 nKB7Dal3D55npW/ySmg==
X-Proofpoint-GUID: 7M6Awlztzplu-OGcb3PNnvxzPqRd0nAt
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b31f5ef cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=lY3YRLPO6LNncdeIIKUA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX8713NE352u3N
 icO/10aObatw2SWt7Pmgo4t9UZ3QM3npLgR8xV4ketILcOWd+cROpAtwC3U86R94Eoaw8cWyllS
 VPd95siQBfcG6pHXt3Z2213Nz2F63QU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021

Some daemons need to reach a protection domain that already exists on
the DSP, rather than create a new user process with
DRM_IOCTL_QDA_REMOTE_SESSION_CREATE. Add an ioctl that attaches the
calling session to one, directing every later request on that session
at the attached domain.

Root and Sensors PD attach send the same message to the DSP, which
tells them apart by the domain the request is directed at. The session
only switches domain once the DSP has accepted the attach, and attaching
is refused once a process has been created on the session.

Attaching requires CAP_SYS_ADMIN.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_drv.c        | 17 ++++----
 drivers/accel/qda/qda_drv.h        |  7 ++++
 drivers/accel/qda/qda_fastrpc.c    | 13 ++++--
 drivers/accel/qda/qda_fastrpc.h    |  2 +
 drivers/accel/qda/qda_ioctl.c      | 83 +++++++++++++++++++++++++++++++++++++-
 drivers/accel/qda/qda_ioctl.h      |  1 +
 drivers/accel/qda/qda_legacy_ops.c |  4 +-
 include/uapi/drm/qda_accel.h       | 34 ++++++++++++++++
 8 files changed, 145 insertions(+), 16 deletions(-)

diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index eb8cca523284..a26a63bcbf12 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -216,15 +216,15 @@ static void qda_postclose(struct drm_device *dev, struct drm_file *file)
 	 * memory that has been freed. What the session still holds is released
 	 * with it, by qda_session_mappings_destroy().
 	 *
-	 * Only a session that created a process has one to release. The
-	 * release is attempted whether or not the device is still plugged:
-	 * the init memory is the process heap, which the DSP uses for as long
-	 * as the process exists, so it must not be dropped while the DSP may
-	 * still be writing into it. If the transport is gone the request
-	 * fails, which is the one case where the DSP is known not to be using
-	 * it any more.
+	 * Only a session that created a process or attached to a DSP-resident
+	 * domain has something to release. The release is attempted whether or
+	 * not the device is still plugged: the init memory is the process
+	 * heap, which the DSP uses for as long as the process exists, so it
+	 * must not be dropped while the DSP may still be writing into it. If
+	 * the transport is gone the request fails, which is the one case where
+	 * the DSP is known not to be using it any more.
 	 */
-	if (READ_ONCE(session->init_mem_gem_obj))
+	if (qda_session_needs_release(session))
 		qda_release_dsp_process(session);
 
 	qda_session_put(session);
@@ -240,6 +240,7 @@ static const struct drm_ioctl_desc qda_ioctls[] = {
 	DRM_IOCTL_DEF_DRV(QDA_REMOTE_SESSION_CREATE, qda_ioctl_init_create, 0),
 	DRM_IOCTL_DEF_DRV(QDA_REMOTE_MMAP, qda_ioctl_mmap, 0),
 	DRM_IOCTL_DEF_DRV(QDA_REMOTE_MUNMAP, qda_ioctl_munmap, 0),
+	DRM_IOCTL_DEF_DRV(QDA_REMOTE_SESSION_ATTACH, qda_ioctl_attach, 0),
 };
 
 static const struct drm_driver qda_drm_driver = {
diff --git a/drivers/accel/qda/qda_drv.h b/drivers/accel/qda/qda_drv.h
index 9bf8affc3081..46e21780e098 100644
--- a/drivers/accel/qda/qda_drv.h
+++ b/drivers/accel/qda/qda_drv.h
@@ -101,6 +101,12 @@ struct qda_session {
 	int remote_session_id;
 	/** @pd: Protection domain this session's requests are directed at */
 	int pd;
+	/**
+	 * @attached: Set once the DSP has accepted an attach to one of its
+	 * own domains. Such a session has no init memory, so this is what
+	 * tells the close path it still has something to release.
+	 */
+	bool attached;
 	/**
 	 * @init_mem_gem_obj: Memory the DSP loaded this session's process
 	 * into, held for as long as the process runs. Swapped with xchg(), as
@@ -207,6 +213,7 @@ void qda_session_put(struct qda_session *session);
 
 /* DSP process management */
 int qda_release_dsp_process(struct qda_session *session);
+bool qda_session_needs_release(struct qda_session *session);
 
 /* DSP address space mappings */
 int qda_session_mapping_add(struct qda_session *session, struct drm_gem_object *obj,
diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
index 2c83904ed29a..239f2b978dfc 100644
--- a/drivers/accel/qda/qda_fastrpc.c
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -995,15 +995,15 @@ static int qda_fastrpc_use_elf_obj(struct qda_fastrpc_invoke_ctx *ctx,
 }
 
 /*
- * INIT_RELEASE packed layout:
+ * INIT_RELEASE and INIT_ATTACH packed layout:
  *   [0] remote_session_id	sizeof(int)	IN
  */
-static int qda_fastrpc_prepare_args_release_process(struct qda_fastrpc_invoke_ctx *ctx)
+static int qda_fastrpc_prepare_args_session(struct qda_fastrpc_invoke_ctx *ctx, u32 rmid)
 {
 	struct qda_gem_obj *kernel_gem;
 	int err;
 
-	ctx->sc = QDA_FASTRPC_SCALARS(QDA_FASTRPC_RMID_INIT_RELEASE, 1, 0);
+	ctx->sc = QDA_FASTRPC_SCALARS(rmid, 1, 0);
 	ctx->handle = QDA_FASTRPC_INIT_HANDLE;
 
 	err = alloc_kernel_args(ctx, 1);
@@ -1428,7 +1428,12 @@ int qda_fastrpc_prepare_args(struct qda_fastrpc_invoke_ctx *ctx,
 	switch (ctx->type) {
 	case QDA_FASTRPC_RMID_INIT_RELEASE:
 		ctx->is_teardown = true;
-		err = qda_fastrpc_prepare_args_release_process(ctx);
+		err = qda_fastrpc_prepare_args_session(ctx, QDA_FASTRPC_RMID_INIT_RELEASE);
+		break;
+	case QDA_FASTRPC_RMID_INIT_ATTACH:
+		/* The DSP tells the domains apart by the one the request is directed at */
+		ctx->pd = *(int *)argp;
+		err = qda_fastrpc_prepare_args_session(ctx, QDA_FASTRPC_RMID_INIT_ATTACH);
 		break;
 	case QDA_FASTRPC_RMID_INIT_CREATE:
 		/* The new process is in the user PD, and so is the request creating it */
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
index bf7e52b67f41..d404d0b182a3 100644
--- a/drivers/accel/qda/qda_fastrpc.h
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -44,6 +44,7 @@ struct qda_session;
 #define QDA_FASTRPC_MAX_CRCLIST		64	/* CRC list entries */
 
 /* Methods of the initialisation handle */
+#define QDA_FASTRPC_RMID_INIT_ATTACH		0
 #define QDA_FASTRPC_RMID_INIT_RELEASE		1
 #define QDA_FASTRPC_RMID_INIT_MMAP		4
 #define QDA_FASTRPC_RMID_INIT_MUNMAP		5
@@ -63,6 +64,7 @@ struct qda_session;
 /* Protection domains a request can be directed at */
 #define QDA_ROOT_PD			0
 #define QDA_USER_PD			1
+#define QDA_SENSORS_PD			2
 
 /*
  * How long a teardown request waits for the DSP. Such a request cannot give
diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
index 4dbc05fbe980..84af8ae0e7be 100644
--- a/drivers/accel/qda/qda_ioctl.c
+++ b/drivers/accel/qda/qda_ioctl.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 // Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+#include <linux/capability.h>
 #include <linux/string.h>
 #include <drm/drm_device.h>
 #include <drm/drm_file.h>
@@ -135,6 +136,15 @@ static int qda_fastrpc_invoke_obj(u32 type, void *data, struct qda_session *sess
 		qda_session_set_init_mem(session, ctx->init_mem_gem_obj);
 		if (!err)
 			WRITE_ONCE(session->pd, QDA_USER_PD);
+	} else if (!err && type == QDA_FASTRPC_RMID_INIT_ATTACH) {
+		/*
+		 * The session only moves to the attached domain once the DSP
+		 * has accepted it; a failed attach leaves it where it was.
+		 * @attached is published after @pd so that anything seeing the
+		 * flag also sees the domain it belongs to.
+		 */
+		WRITE_ONCE(session->pd, ctx->pd);
+		smp_store_release(&session->attached, true);
 	}
 
 	if (!err && map_obj && ctx->map_obj) {
@@ -180,7 +190,7 @@ int qda_ioctl_init_create(struct drm_device *dev, void *data, struct drm_file *f
 		.init = *(struct drm_qda_init_create *)data,
 	};
 
-	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_CREATE, &create, file_priv->driver_priv);
+	return qda_session_init_create(file_priv->driver_priv, &create);
 }
 
 /**
@@ -192,10 +202,19 @@ int qda_ioctl_init_create(struct drm_device *dev, void *data, struct drm_file *f
  * For sessions with no handle table to name the ELF buffer by, such as those
  * of the legacy shim.
  *
- * Return: 0 on success, negative error code on failure
+ * Return: 0 on success, -EBUSY if the session has attached to a DSP-resident
+ * domain, negative error code on failure
  */
 int qda_session_init_create(struct qda_session *session, struct qda_init_create_args *create)
 {
+	/*
+	 * A session reaches exactly one protection domain, so an attached one
+	 * cannot also own a process; the attach would be left in place on the
+	 * DSP with nothing on this side tracking it.
+	 */
+	if (smp_load_acquire(&session->attached))
+		return -EBUSY;
+
 	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_CREATE, create, session);
 }
 
@@ -210,6 +229,66 @@ int qda_release_dsp_process(struct qda_session *session)
 	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_RELEASE, NULL, session);
 }
 
+/**
+ * qda_session_needs_release() - Does this session still hold DSP-side state?
+ * @session: Session being closed
+ *
+ * True for a session that created a process, and for one that attached to a
+ * DSP-resident domain: an attach has no init memory of its own, so the two
+ * cases have to be asked about separately.
+ *
+ * Return: true if qda_release_dsp_process() must be issued
+ */
+bool qda_session_needs_release(struct qda_session *session)
+{
+	return READ_ONCE(session->init_mem_gem_obj) || smp_load_acquire(&session->attached);
+}
+
+/**
+ * qda_ioctl_attach() - Attach to a DSP-resident protection domain
+ * @dev: DRM device structure
+ * @data: User-space data (struct drm_qda_remote_attach)
+ * @file_priv: DRM file private data
+ *
+ * The domains this attaches to are shared by every client of the DSP rather
+ * than created for the caller, so attaching requires CAP_SYS_ADMIN.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_ioctl_attach(struct drm_device *dev, void *data, struct drm_file *file_priv)
+{
+	struct drm_qda_remote_attach *args = data;
+	struct qda_session *session = file_priv->driver_priv;
+	int pd;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	switch (args->pd_type) {
+	case QDA_ATTACH_ROOT_PD:
+		pd = QDA_ROOT_PD;
+		break;
+	case QDA_ATTACH_SENSORS_PD:
+		pd = QDA_SENSORS_PD;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	/*
+	 * Root and Sensors are unnamed domains, so a caller that supplied a
+	 * name asked for something this attach does not do.
+	 */
+	if (args->namelen || !mem_is_zero(args->name, sizeof(args->name)))
+		return -EINVAL;
+
+	/* A session reaches one domain, so it may neither own a process nor attach twice */
+	if (qda_session_needs_release(session))
+		return -EBUSY;
+
+	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_ATTACH, &pd, session);
+}
+
 /**
  * qda_ioctl_mmap() - Map a buffer into the DSP's address space
  * @dev: DRM device structure
diff --git a/drivers/accel/qda/qda_ioctl.h b/drivers/accel/qda/qda_ioctl.h
index 6773d79e33eb..a723243c6f6e 100644
--- a/drivers/accel/qda/qda_ioctl.h
+++ b/drivers/accel/qda/qda_ioctl.h
@@ -18,6 +18,7 @@ int qda_ioctl_invoke(struct drm_device *dev, void *data, struct drm_file *file_p
 int qda_ioctl_init_create(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_mmap(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_munmap(struct drm_device *dev, void *data, struct drm_file *file_priv);
+int qda_ioctl_attach(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_session_init_create(struct qda_session *session, struct qda_init_create_args *create);
 int qda_session_mem_map(struct qda_session *session, struct qda_mem_map_args *args);
 int qda_session_mem_unmap(struct qda_session *session, u32 map_handle);
diff --git a/drivers/accel/qda/qda_legacy_ops.c b/drivers/accel/qda/qda_legacy_ops.c
index 94348d0c7abf..1727d7df4dcd 100644
--- a/drivers/accel/qda/qda_legacy_ops.c
+++ b/drivers/accel/qda/qda_legacy_ops.c
@@ -72,8 +72,8 @@ static int legacy_init_create(struct qda_session *session, struct drm_gem_object
  */
 static int legacy_release(struct qda_session *session)
 {
-	/* Only a session that created a process has one to release */
-	if (!READ_ONCE(session->init_mem_gem_obj))
+	/* Only a created process or an accepted attach leaves anything to release */
+	if (!qda_session_needs_release(session))
 		return 0;
 
 	return qda_release_dsp_process(session);
diff --git a/include/uapi/drm/qda_accel.h b/include/uapi/drm/qda_accel.h
index 8b48bf9a3ea2..31a642689852 100644
--- a/include/uapi/drm/qda_accel.h
+++ b/include/uapi/drm/qda_accel.h
@@ -19,6 +19,7 @@ extern "C" {
 #define DRM_QDA_REMOTE_SESSION_CREATE	0x04
 #define DRM_QDA_REMOTE_MMAP		0x05
 #define DRM_QDA_REMOTE_MUNMAP		0x06
+#define DRM_QDA_REMOTE_SESSION_ATTACH	0x07
 
 #define DRM_IOCTL_QDA_QUERY		DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_QUERY, \
 					 struct drm_qda_query)
@@ -35,6 +36,9 @@ extern "C" {
 					 struct drm_qda_mem_map)
 #define DRM_IOCTL_QDA_REMOTE_MUNMAP	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_REMOTE_MUNMAP, \
 					 struct drm_qda_mem_unmap)
+#define DRM_IOCTL_QDA_REMOTE_SESSION_ATTACH					\
+	DRM_IOW(DRM_COMMAND_BASE + DRM_QDA_REMOTE_SESSION_ATTACH,		\
+		struct drm_qda_remote_attach)
 
 /* Request types for drm_qda_mem_map.request */
 #define QDA_REQUEST_MMAP	1	/* Map a whole buffer */
@@ -244,6 +248,36 @@ struct drm_qda_mem_unmap {
 	__u32 pad;
 };
 
+/* Protection domains for drm_qda_remote_attach.pd_type */
+#define QDA_ATTACH_ROOT_PD	1
+#define QDA_ATTACH_SENSORS_PD	2
+#define QDA_ATTACH_AUDIO_PD	3
+
+/**
+ * struct drm_qda_remote_attach - Parameters for attaching to a DSP protection domain
+ * @pd_type: QDA_ATTACH_ROOT_PD, QDA_ATTACH_SENSORS_PD or QDA_ATTACH_AUDIO_PD
+ * @namelen: Length of @name including the NUL, or 0 if the domain is unnamed
+ * @name: Name of the domain to attach to (QDA_ATTACH_AUDIO_PD)
+ *
+ * Binds this file to a protection domain that already exists on the DSP,
+ * instead of creating one with DRM_IOCTL_QDA_REMOTE_SESSION_CREATE. Every
+ * later request on the file is directed at it. Fails with EBUSY if a process
+ * has already been created on the file.
+ *
+ * Root and Sensors domains are unnamed, so @namelen must be 0 and @name must
+ * be all zero for those. @name is only read when the domain being attached to
+ * is named, which the driver rejects with -EINVAL otherwise, so that a field
+ * a later kernel gives a meaning to cannot already carry a value an older
+ * caller left in it.
+ *
+ * Requires CAP_SYS_ADMIN.
+ */
+struct drm_qda_remote_attach {
+	__u32 pd_type;
+	__u32 namelen;
+	__u8 name[64];
+};
+
 #if defined(__cplusplus)
 }
 #endif

-- 
2.34.1

