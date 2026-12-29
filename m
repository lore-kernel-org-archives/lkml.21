Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529877;
	b=ApX73XrUYN/IoGoXA7eJzbCkpdfS+eFk/vbSQRmAZczlNhhNa6Yf2yv138jUu6vCVuo7
	 6o04+wk3dxU9JauNzh8eM9LRTyWES3ekOc4zYdwU2sZmoE9MOE3jDL8eonLISqG143ZBv
	 Q+3Yc1gn3Jc8/1c6SFRspU3E5M3Ua0ufw31p+qWS3lptk6wTKQ/3urqlSop37hbTEALZz
	 etGAhZ5Xz2CnNg4eRWIvmHDwCj+4G59gC7rJ9KXfEjpY0Xuw+67kHR6dZCPq0LSFe9Zhu
	 Yho1ueTuL2sPavBoKqXii8D9xCkR3qDld8b78Ln7OcqoW5cy+Uernx5qUWXxN/F2/jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529877;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CEGZECpDLsqYWm4rW3NQBtCiZNtLa/pohNE5CpNJ+VA=;
	b=XHG5rC8lqzzi93jt+1yx1uI84arVaqmh1/SdsJxPygX4wp/EfBuFGgH7CPqjIxtJpqMh
	 IuW/Wm0bGgXxh+Opj3NsXgIUQMv13l8ScSOUysnynAoQtSEZYrzFBGfVt31w5I6QjDL5J
	 O4LkM3GeWohL7/bVDqBUHGyFZDq5YSll6sC3F6UG6pdCqzhLoJGEAtM6tSP8VNgTgYF0g
	 gADKzohUGltBqobOSFIfroFotibciA+AoUk3BZQBBa+Ytv4qiUkLZLpaDGrgdrhDJhgy1
	 qAtgxyTm6z2ETIbqy+L4OZU22+zOccDHbvCqbWC0ePtj7OrJMlZXi8G1VeBuomD2l8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=esJLCedU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PYEqRfZ6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A784606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A784606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=esJLCedU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PYEqRfZ6
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3m8qK1884963
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:37:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=CEGZECpDLsqYWm4rW3NQBtCiZNtLa/pohNE
	5CpNJ+VA=; b=esJLCedUYpSToet9Y468Z3C33RYDtxmgzAoOkqMtcalYoRbAQdk
	qp8z21PJfW9HaHNxfS1PKiPe26Bc8ln4xkjzPS9E+anx2ZcGav/KdJkBDiM/kf5i
	C7w3Be9ujMydSEGCC2tOVDGHz7L1u40DZEe7YQcGSDrSC842FQyFHe3fkKc69xg5
	+I0XBjO+sywXbFn5hzpECoiFlIdHLkN81ZR5WqkgV0tRA+3xwW+rD0CgdekX2Qe0
	7JtmvSVz6bjM5J3wIYg7AlawTurqqWjmfZWReMyYEImgohjyeBaCgjvPW1zN+u/w
	bxbII3QjlUNUbyOWgalaYTagfR+6CIF1iNw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qhhpa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:37:56 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so7351361eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798529876; x=1799134676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CEGZECpDLsqYWm4rW3NQBtCiZNtLa/pohNE5CpNJ+VA=;
        b=PYEqRfZ6R9Q+tXhKqIsaWUWnzxBLrZ9Lb9BUjtNyLDX7zJMPP/D+hlHKYsMhlmy8nU
         MtGfp2EivaysEJoPP2uwI9jlCztZej/jgV2FjJgvEyHy3oSpGcCrJGpJI1mdTL0//Zaf
         +ch3Wa2xxqr88CBDWdmwQOsmc3wPd61y/s0RS2+YnHkZ4NgCL1DlDDZKuACoA8agppUB
         AiHdFbONfeH9EEtEVUHERcRVlmT0JewRLfIk285rHWP48cNlMmV50gvVlgiDF5FvEJg9
         CXBhisrf6MG2o2mr7cdZhTi4vOVUcrP8Jm7EbG2AdRftGXRBTG8lQ4NjXZbLl2C/x4Kx
         +Qvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798529876; x=1799134676;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CEGZECpDLsqYWm4rW3NQBtCiZNtLa/pohNE5CpNJ+VA=;
        b=p+ezLPENb6rChWAjuOqzUu9/tblDyWvRfP/8ZiHNAnd+VC1vrUppv/fLBgzgE68O/M
         EuDcnOcytTqLKZN118KKUntE05RsV9e75Hyv/GqY5JdRz3IovXvl/ftXVNKN8ZfpfaDE
         YY6BADwfcx2PQPilE6x9JD4Yn85GB/dhIHLUoPT/xZLedMBAp8wEHpjG1TYqb72cvdo2
         ma7RrcvxaGMmoDmy43yCIWr8vNnnc2mx6tcmw3ThJLQn543a1ClKpDyM69+GU3/v9HV+
         3PAG3dyl1dh9OYIRvfYxeIhN1AAacEMUFIdnJVsDFWYZE90JdyyxQ/L3Hpd1riSsGOY4
         BdfQ==
X-Forwarded-Encrypted: i=1; AL+hErGEXPpPbNPN7G9FXkLTMxlYzBJIWudQDKkT3CH2Xaly0eLXUZduhv360cuQp3eH9ayLsJ9zxAnlLL+tYY8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb1lxhgVN8x6jbDLva5onzEHenKn/5va23QuNqMovkTLKq8g2P
	P9dJujxJjm1s0VC8zT/kXMx5Xex6uWUKZiyF6U2YUx+FfC9tzZzMSJX2owai3KlSQLoYfq2uRwW
	+fwaWIWvqsVQ/SfVYzsCa2h4l2CysEFJr4xZ/8co6OzgszVqAAQH5TG+WKOyzg/34v14=
X-Gm-Gg: AZFdTZej7DzGsZA3KCWpnwckuSHRpeU+Ed9y6Ad0/NfGS2ELZmmLLrtlKpp6935noSu
	nus2Xs9dVKzzIeh8vBVSOD264lZqosjSTKdw7KaKPXj4Qsksw/BlNC6jn0v1upqeOl93abL9NfN
	6HduI9J7f2QksGuVk0iyzQ85naVwLafW3rTs4cI6qYuesyTPcq/XYwpHfj6CptEuhhVIoGdNR7Y
	3I+Kjy/RB+fl6tKMn3+5pm+hwc7DJ/AhpYJtlqkmyTn2QvOhQRTcLrwpNFBXnUxa0f1z778J/Xy
	gUw89NvFnxqn2qm9VPJwhapO5GsXIBR4tp/1qwOXyAyYK0pOR1MNgQ9chKQfVgyUAux/fmydBXY
	ly8ptIMlp7Mm2jo89bV8u/GJ/Wdtti1Vgo/QSYNA1cAdlTnt1NNkzXzZhXeOPXR2zyS+ZGpTT04
	QzcmGyxQk5hNL5
X-Received: by 2002:a05:7300:7312:b0:369:1401:c5c2 with SMTP id 5a478bee46e88-38b27835644mr31038849eec.26.1798529875704;
        Mon, 28 Dec 2026 23:37:55 -0800 (PST)
X-Received: by 2002:a05:7300:7312:b0:369:1401:c5c2 with SMTP id 5a478bee46e88-38b27835644mr31038812eec.26.1798529875064;
        Mon, 28 Dec 2026 23:37:55 -0800 (PST)
Received: from hu-akakum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm98839025c88.8.2026.12.28.23.37.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:37:54 -0800 (PST)
From: Akash Kumar <akash.kumar@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH] usb: gadget: uvc: expose frame-based buffer size
Date: Tue, 29 Dec 2026 13:07:35 +0530
Message-ID: <20261229073748.821892-1-akash.kumar@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b336354 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=UBqoR1f4FFtwBOWDHVsA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: GTM7bLXbf6JeoX9B4Kur5FAPVPMQ22nW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAzMCBTYWx0ZWRfX+4oWaQGz1uKs
 CNWLGPwhHu+l5gvbRjyZNKSXqyffvOd9hgGXNfj3aGyPaxbrldra22weOfnanFZgqjFxKoKam/+
 8itBSZZTUOMsKcPnm05QvOWaEBekIb93KP9iv0KDdHXuLcuEmlYF3YP7XlXC5woosUyzQ7WQlXM
 4lFLlsJt22siC2Bb+m5GjHVs67Vh3bH1gA+hEuat7ybwXGHR/KLyTgJAbWzEwtqjeVoAGzSbOU0
 csDQXqxlyDPsJTTKyuZZsknQK/+65yb7H4StYveq6+l1WbY7+k0jls3YnxqvOoBmPJR7VrGqq+o
 AHL9eYdFPqO/AoV0qtx2+dJaCmAGQZCTBp3pFlmTzJMqWY13ZcpRO6Ju7Sl9m4M86ROjiSpcVY8
 oxlPjrckQr+kRxE3rCcT2j/6yLHCBr2Mpzws7v5mGIqZfyp/P/cugPP4PAPW3Is4QuVntojDETT
 OMwZkAqcKYnrkoy2wRA==
X-Proofpoint-GUID: GTM7bLXbf6JeoX9B4Kur5FAPVPMQ22nW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAzMCBTYWx0ZWRfX0Liyl7jX07/a
 /y0M1CzHJATRPEvWQbuwT7X2hVQwkW4o4lyGvK8JUPUKNmn4LhAzVj1XF/QoXTodhA8qiIXf+AX
 6U3eSXObvqSq6qZPv2zzZdwGUssY78k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290030

- Issue: The frame-based configfs group omits the existing
  dwMaxVideoFrameBufferSize attribute. The platform usb scripts cannot
  configure 4K framebased formats(eg. H.264).
  The kernel keeps its 460800-byte default, and userspace applications
  rejects larger encoded frames.
- Solution: Add the existing frame-buffer-size attribute to the
  frame-based attribute list. No new ABI or store handler is
  introduced.

Signed-off-by: Akash Kumar <akash.kumar@oss.qualcomm.com>
---
 drivers/usb/gadget/function/uvc_configfs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gadget/function/uvc_configfs.c
index 8a54a227a770..86eea062a704 100644
--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -2022,6 +2022,7 @@ static const struct configfs_attribute *const uvcg_frame_attrs2[] = {
 	&uvcg_frame_attr_w_height,
 	&uvcg_frame_attr_dw_min_bit_rate,
 	&uvcg_frame_attr_dw_max_bit_rate,
+	&uvcg_frame_attr_dw_max_video_frame_buffer_size,
 	&uvcg_frame_attr_dw_default_frame_interval,
 	&uvcg_frame_attr_dw_frame_interval,
 	&uvcg_frame_attr_dw_bytes_perline,
-- 
2.43.0

