Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411617;
	b=O8uYvMxVY91ADQoxTH8GbD4H1V7bjIxsJ9OVPN6Cct/o+MzUaJ7m4e8h7dMU80zJxziW
	 O+kaakrm6poIgoV/KvgijQ2XXH1lDkU8tCWygFHTA8cviLWQq4Ky1cOBvxXPwfKXosrGE
	 O+YEFmdqiySAxL5+wQE3BneK/+E0fKWRfU9US83pWb0/OQyamB94k7ZGDVA4kW2USp4wM
	 xwrWMeLy0b1Wo4NXD55S71XoSSwSgDzL/rIHGuvauahopX/GFYAPX0GPeGUSDgEpn4CG2
	 5vEpjO8//4DmV079v17KKdQMMsRKfz/+FbcnKJv7MCWTzSeMAI0vIjLXVRB4lduKmVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411617;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j/5quhdNAIxas9DLfFa2J7l8KxIln/48YGQPX/GWIyU=;
	b=dDPJpBqPC/WFl325kmz5YCCHls5ZJxTpp9uMI4MBkgRJR2NSyiOBPvUB0lLfeKBpA49R
	 QKdtqzJzye50mi00Kg82011hCXEmWQuC1E4zHwO6GWDYX21dhzfF06qZxunDZ9HlkjYds
	 VZcwuAut5cfB3TlPV9vMj1EFLbXRpkWN2osJqVIT3URxdPe3w/cRfbEY997yqNinUr9Ia
	 UIQKhZnmBp73Y/iJfGipK6oxF5Ct6K4wI40DX+QEOw3FHHUA6UAVI0KkJMcq03Zr3fHBX
	 n/poD/Mc5uVx62fqDXrGqTMrSNat+okZ6CYfm9lWgm2Lxruj5j8BF5SDi6S/oUPRaxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AnvDhBhJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kwUZQ1h5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE400606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE400606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AnvDhBhJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kwUZQ1h5
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I6fGL1889031
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 19:13:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=j/5quhdNAIxas9DLfFa2J7l8KxIln/48YGQ
	PX/GWIyU=; b=AnvDhBhJCzzgQL8HTja0/QQDjzRHkCd6A+klvmvTrzDNpFLHHsK
	vzOY6ZtEuKjjFwI1WiokI2YxyJlpqEVTRThF07XQgwrQugGHk05wf1q/9qalnmBI
	EOIpRBitL22nMqZ9x92ME7/tRhMo/Jh5fiFQ4SF2I1Y9K3wD5xND8vgsTJWQqCfu
	NP6QtcATd8zZjDY9XGskssYLfZJFejWHMk6rJLOxpE6Q4QpnEqEzsPNeaEE35RyQ
	8YJFZ8Z07ITP6csNYSBEyjnYjqXfdsW8XWpud3FfAfC9Nt0EN06By71Ok0hlYqOy
	esagoLKT9SqjjORc3+CaXJHasL2abfeURdg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r2kye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 19:13:36 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so1314394a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796411615; x=1797016415; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j/5quhdNAIxas9DLfFa2J7l8KxIln/48YGQPX/GWIyU=;
        b=kwUZQ1h5iyh9AB0NAhBfNOaFb+aeokLVkPh1wJbQurYmq+DIphQIyVhM5nHTqU2BJq
         qCVwz2AqhKFzKZZfUIlo5j5o9nasRxPSCJMpxLhdLvoPca6XnJcS4xbnZQEHgr3usC8j
         OLuDuyb1bkFvhdSlgNvLe6gx9Kwm7qKck1Qav+3zLhyjPM406sWSqL/WVYctwGVxDJLP
         +NObAZcHem6RCAeCNdV4DpLDV9Fw78o5QCqHiD/c/P8oh0Dya/4isS+5AHA1aT2xtMoI
         lXDrxopXjHSqjyk+KhlsLsmHZHWOxQ9JAUvuC5o6DHi1Oeb4JC09hLjB+gEjmkbKKbfn
         VgGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411615; x=1797016415;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j/5quhdNAIxas9DLfFa2J7l8KxIln/48YGQPX/GWIyU=;
        b=dsp1cTR6TInHTrMv6RcUuzNkEeHqROj8fW+c6ovf+c9uAgrMv0tk83MAUL7WiSa/+w
         3ppNZXGSuzu329PGd56zl4XuvRxJqKfVWHHG7v+diWxW1/2h6UMFFefHsQBeE1cepLCy
         UmcpSmUpcte+rBnYx/XVmT0GJmcQqQv8GcfitzxubpspOF9ze5Nneuxt+th50dMHLiit
         9YEG6vKEjy+hJBDAFnYRAOdEzFyhv+tb/Q6VX4JGvqGx3gNKGVQjDt88qHyp4YYfzMX5
         MvFMKTiLvAJ3DPtfo2ziK7ZdawZ0RupEvG8i1HtnhyE/cpXkI+Y0yJBGn8rgnHkj4gSM
         Qfqw==
X-Forwarded-Encrypted: i=1; AL+hErFDwZSAKXGfQLYkDEC+hbMDX5SIe5UuvNjCg3Jan/AjifmhxJgPH5/u7VQGeBImwKFlnhmVsr4CyUjW2oo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOMyGCqHRBlrM6Ja3iSd6sJRGkEUK4ubk0pWEzH9b1JG/8gEtI
	8G3MTnrr+9kMtNQyz70lBfAqakvE5kw6Getu/hsWnROxe4gMeeGJVlArblwopwe4A4WHpIVAbNo
	ktKpu+rh6vjodlWMEOh7pzb9RmV38kmA6nfpjj5oFLNe+/i8pKRWdvnQ/STo9tHI0K9A=
X-Gm-Gg: AZFdTZdsL4sUbGBe645lw26Hcgj0fBqYn57jAbrV6ISjXCmdwkuNxIPZYF3JFsomCBi
	EmOHosAiz5pAcryRv0jiwxX5hE00jOz+kitOu8iHlIMy9D7gxvoKVySdBYBzGO5rEboI+5AyY23
	6Vq54t8iZlWbIS0GcJ6pCqh9Ddzmh1WT9ku1wDRzmbrThZmxlqNQiJsEGfN8FiGS/2cqtXBLp4+
	GxzPRipaQU5LUwLC3x7R86nrDUHQDgSEYfn4kSm9KG+6F1VHloZW+tDj+Cip7iIfTD8K0RgpfZZ
	LsStNoqpiCr78kipCxhiJIOAD4YKnS1XR3LfnXQubg9S/lf+RemZt+1643/ZR6tRxvyM/exClJP
	2tgmEg6IzTJiZH1wZRtQ7MVDoPond/Lcmle3KWiDukep+cRCVRs/dRSpxpZTrV3cka4QqGdewv2
	mt8xwCzGaSUSaYV/l2HrerM0C1AJ1H6mool+kymtYzHsFwf9nKClzwt/1KBt8u9g==
X-Received: by 2002:a17:90b:3a4d:b0:3b3:b36e:8c3d with SMTP id 98e67ed59e1d1-3b5e0670b0amr2323022a91.62.1796411615304;
        Fri, 04 Dec 2026 11:13:35 -0800 (PST)
X-Received: by 2002:a17:90b:3a4d:b0:3b3:b36e:8c3d with SMTP id 98e67ed59e1d1-3b5e0670b0amr2322999a91.62.1796411614824;
        Fri, 04 Dec 2026 11:13:34 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm10579195a91.16.2026.12.04.11.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:13:34 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] MAINTAINERS: Tweak Adreno GPU file paths
Date: Fri,  4 Dec 2026 11:13:22 -0800
Message-ID: <20261204191323.96492-1-robin.clark@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3NiBTYWx0ZWRfX5d6KL56m7jwM
 V9CYyJrLftgzgufUBCituXYSuRS/jFQnhZEyft6bBkhPPQhvGLP5BkAmlZbzW9A8+dyh4DmyGUD
 Td9zlLNxUEVkRgl/fX85JoVy0BzdKCA=
X-Authority-Analysis: v=2.4 cv=bIaDs/+Z c=1 sm=1 tr=0 ts=6b1310e0 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=vp4DtHCb_Zr8ewMeamQA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: BeNmKZdfYerH5jQFNDAMz5S_iP9NAxyS
X-Proofpoint-GUID: BeNmKZdfYerH5jQFNDAMz5S_iP9NAxyS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3NiBTYWx0ZWRfX9meo04uiUwde
 Q7RuttZnl4Z9qrHRC0TtElNY3UVhPliR2DWC9Wwo657q0bNZEp0U4JTmtQNfidhEL4cmLxmZKKD
 44XB42tx3IbdekTPFYJmR7Eo88nqGa29uxYQm2Bz6lSLJEpk2HYDFKvN34EnffslOUPE43+r0JQ
 1YmQCr8x+kQu4XY/YYBAYUx6mqsgX37srv33VWiKeNk3qetEqoANGwgkCSsRQOuKyRU2IKk4Kh7
 bJc7/laIa5oy0rUnDpmX/3F47XraHpYQ1VKytED1MAtZT07UrN6h4MPr15Kx5KFv3P2XNQ8bDmH
 ncPIk1D/idhxORthEt5bZV95JJidR3gFWGPkx6aDVa5dvqWQsSTWS3CgS5ZDelcRUGAHYYgcTEK
 +Ex2GHcw2cytFwxMLVCuOyPeTt9nM6oV4kUlwxUTpxObQ//VYYhGfTVjXC539gHE5Qu36PNT3Qr
 lwJXTq3eARBSSnFf0Hw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 impostorscore=0 malwarescore=0 clxscore=1015 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040076

In particular, include msm_gem*, msm_fence*, and a couple others that
are GPU related.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 MAINTAINERS | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 3091a3e37f47..ef2bdda8f44e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8289,9 +8289,14 @@ F:	Documentation/devicetree/bindings/display/msm/gpu.yaml
 F:	Documentation/devicetree/bindings/display/msm/qcom,adreno-rgmu.yaml
 F:	Documentation/devicetree/bindings/opp/opp-v2-qcom-adreno.yaml
 F:	drivers/gpu/drm/msm/adreno/
-F:	drivers/gpu/drm/msm/msm_gpu.*
-F:	drivers/gpu/drm/msm/msm_gpu_devfreq.*
+F:	drivers/gpu/drm/msm/msm_fence.*
+F:	drivers/gpu/drm/msm/msm_gem*
+F:	drivers/gpu/drm/msm/msm_gpu*
+F:	drivers/gpu/drm/msm/msm_perfcntr.*
 F:	drivers/gpu/drm/msm/msm_ringbuffer.*
+F:	drivers/gpu/drm/msm/msm_ringbuffer.*
+F:	drivers/gpu/drm/msm/msm_submitqueue.*
+F:	drivers/gpu/drm/msm/msm_syncobj.*
 F:	drivers/gpu/drm/msm/registers/adreno/
 F:	include/uapi/drm/msm_drm.h
 
-- 
2.56.1

