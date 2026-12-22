Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921504;
	b=u1I5LRjfi7KJJIY8RDVLWYY1WTnDXJEM6eVFJXGAzATri3/CQxpovculKjsCKVWvQGU2
	 N4X7T+I0ilZGofFNqo5YELR1toh9+PyDEXDF2q6dwydDwBcdhfmd5j+0xGZ7CtYJXq8jP
	 qbsPmGFVstZ+DBQz5G0/BWnGE0wEDaLSDkhr7JGJNhTT6WwyDaqWiWGpnGk17BtQ3CF1U
	 csfxmnYmH+ebezLZxP6uaWeq1G9qhUaEDRaX0faa86xc5vUgSqqmrZ6GecY/ASQYShbJv
	 lAFDFfGoAOixJQgHtm44pz+eAhtOJeWQdaDnRfOfvHTcWgAqvS3VLP9U0YFZQN1kCtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921504;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dgbf1jWxtTzAEV2HaPLnbfFJ48PCYIsnXlrcEcl6yJQ=;
	b=FZmb3fjkTByK7EHU22enZuaFGlfizBNJtw/1VpNPj6Yg78cc1ZDiiAFsRzLeMFNgVlZC
	 +YnknW++MgdVdYf3MkodkXDQn4SM+8G/SF094bQoSre89eLZYxroK11IrMDyvu57y2mUq
	 +qxCQ2FTTQV07LqLQhv3Z7BAElctakmMzQr0cfYFRTrZLirfIl6OdPUlRy3P5xRjNE/tc
	 TmGIJUSftD7bTlTcgPQb0HSCv8sfFUJVQSYQW55wdvQmzEGXioL4rRLzNpXmGa211iTBC
	 F5nU96CYPlIelxegYX2L6xRUjfn9yLEByNMb6blsLooNi+Z3IFIJisBw0kuvcAm57vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mpyGaqHp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hUD7bMB0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E5C606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04E5C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mpyGaqHp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hUD7bMB0
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM6XH2T3599245
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:38:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dgbf1jWxtTzAEV2HaPLnbfFJ48PCYIsnXlrcEcl6yJQ=; b=mpyGaqHpXdf6pzFQ
	P4o6lvty07LZcyIGGEObvHdtwS9bVqWz5FDEaitAp8N+T61J1VHpWqhTKxtT3buo
	dERVt5qIO0AdvfiIR4UQ14/i4KrKit+11Bl2r/ZpGoXLgKkQ1t4/TfvlSBx7VtVu
	BBi+FxvWsB6CTQjUswiuOfFGEqz8WzXgKw2yUAF1Me5sRqtO9GT15Ele5+o+EpJK
	MnwFRix3gEiCaqg8hV29KxLsyTaDATEBpcdZBVn/o3x1uE8CBjJA37FmGcXJg5NJ
	4TH7WZFIzbg1C1Z3By3ZMlUMnEv2V7MqUImlIe1KGGt5vgt9n24XSCb//oeSgqqd
	+xnhWw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1tg0s5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:38:23 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f72c98ec39so5673275ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797921502; x=1798526302; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dgbf1jWxtTzAEV2HaPLnbfFJ48PCYIsnXlrcEcl6yJQ=;
        b=hUD7bMB0/Vh6fHKGZ5wlss1qtQ3ZKvY9sp8XoMON4lA9Yjr33M2KijOU4bSJ2rneSM
         Ji8piaPq/zQZOzsl3/M/C3otubobTQHHKVUyCitFhxwi7OQvm9msdTMkTY1fHVn7mE+L
         bwH9RcrX5lTjhO23hZs3rSFfn/2lUSgDOMH2jGBut7/oJJsZvpFo1ZG0qPi10zuOLHxi
         ERBYN2Hb9TyVNj9FUMxBdUuA3YaAR4vEQrON96jn3VtTph4JVKdW7IEtVA0C6UrMqYUu
         B6TtSPNv3/C0Td3Oadrk4OvLLozXiCEIwYHN0WkCLIYdFZu3b5q7mmlO2jvPz0h3hT5u
         Ocbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921503; x=1798526303;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dgbf1jWxtTzAEV2HaPLnbfFJ48PCYIsnXlrcEcl6yJQ=;
        b=aQdr5y5gBD+eTOgTf87YCgyHBCGvRFbTFfa9HnXGBF+QpVMAdK/U9vwDp0UHcMPy9y
         nu3zMe3IcP2j5uCTV90vZq2bqw/H1mu+v/w0SNI7ivUQd4tw6SATdfwLtnXQvhgsl6Rc
         N7pQG3uhP8REowuIcQUnmxFDbLxM9TKwxHhhFlDyvszf/grDujKoXurDQrZS+wyQZvip
         7R/9aujN4o/oUxPxzTFU7WSuxf3X8el3m6otM3XM3b7CsiYUiY+jGm6GW1Mo40W6VOir
         oGa8OhJb5desFXPdaaOopd6/DNqm8wPum44H/i297qLdrI5LTuPIzqFCXxeR2ZLP6FAB
         7KGA==
X-Forwarded-Encrypted: i=1; AL+hErEc/PNCQnbXhZJJKwCf+xy05l+mqeDdUqQaxedy9XetJUdTaS4Cyc1a1PAwaBqXkdr6fxIeASIoG7dSavY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8VAELsMJmHkR9ibJUN5ZnXhBjgzLDi7lHJTxEPa+vaskEatZM
	kT3T8yGR6mPcpECLAcsPxSoDR1/4bE4gDmPE6RSNungyX15uFe15lmbuVsu2kzmICdBa1QrGsGN
	9OoV+jHgIUsrHAmj27wlyrNoME7G3Qc3Q8+6ythW/KYwHUUhUdg1r/ON7a18zmsZdKCA=
X-Gm-Gg: AZFdTZdQJJkX2MM4DDBbu2zZyaoV7qqWHGFT7deZWCoEEO5qYjyQBFJQ4FFGoGitapE
	HYg0GrNwtGJHJf+NclwQgnYz5FKC6q3W7jQNbp+poqjDto0bQ7YMFrokJvbPaigqkT9PQ273GuL
	qBcTJwT+yKmNs5czbz4YrqWTrNOEeeSz8+CNauHWUYijIutcrPfqu/oq9aE+8roG8eFIfhjvqGq
	YZsEPzolLkB0IhRQBXIGOR3v2CBmDWt4iXU0FsxHSaz76Kd2wD1XVleIAS6WV+WIut/PDIMWIGQ
	zoqSskQB6ciufElukaoEXR39dFrNRPw1g7Blt82HYYhobM6r5Hs7CaIbyF79+XfvKI0i+mEW23V
	GWITUaKNCy6gPzxx81fb4NyMcRlzWCzuf2iV9BaEcz8EhEvb+Wp68Bt1jBJDuS+xHg9tyds45dG
	uyqZip2tqmMg==
X-Received: by 2002:a17:903:22c1:b0:2f0:3b78:29fa with SMTP id d9443c01a7336-2f772385ad3mr10730515ad.50.1797921502322;
        Mon, 21 Dec 2026 22:38:22 -0800 (PST)
X-Received: by 2002:a17:903:22c1:b0:2f0:3b78:29fa with SMTP id d9443c01a7336-2f772385ad3mr10730335ad.50.1797921501712;
        Mon, 21 Dec 2026 22:38:21 -0800 (PST)
Received: from hu-hdev-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm60286555ad.67.2026.12.21.22.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:38:21 -0800 (PST)
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:07:45 +0530
Subject: [PATCH v3 3/3] soc: qcom: ice: Migrate to the TZ agnostic ICE APIs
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
Message-Id: <20261222-ice-migrate-tee-svc-v3-3-223c4c4d630b@oss.qualcomm.com>
References: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
In-Reply-To: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
To: Eric Biggers <ebiggers@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Selvam Sathappan Periakaruppan <selvam.periakaruppan@oss.qualcomm.com>,
        Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Cc: Basant Kumar <basantk@qti.qualcomm.com>, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        op-tee@lists.trustedfirmware.org,
        Harshal Dev <harshal.dev@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797921479; l=9537;
 i=harshal.dev@oss.qualcomm.com; s=20251124; h=from:subject:message-id;
 bh=EjlceSuqD04/5eSxqqxz+Sub88LKRhu2ei/Qfb8injc=;
 b=cloyv9NCUh4ZE0rWkBRwJCW2P0/BlK5JozLFKfjCsqhNnsvguI9OhX2eeJv49qQwKBRO5UAh4
 IQB/I9csU4MB1h7We71BPsKyp4NZ9PuThtiaZOxknAVVtH3raseoqiu
X-Developer-Key: i=harshal.dev@oss.qualcomm.com; a=ed25519;
 pk=SHJ8K4SglF5t7KmfMKXl6Mby40WczSeLs4Qus7yFO7c=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNiBTYWx0ZWRfX8XAbCFT0ognT
 U6oz/9gmvZNnI0RHOF03nNpLmF8zdWKM4tdbLyZCmGF1h81rBImQSu5TZfPgD3icjqyWwlUcB/u
 KPSl08ojXNGY3ydhLIr6X2ehHOouCwg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNiBTYWx0ZWRfXy0FjkrRJJ42W
 mKr66MwPqwmkzJxbHpGIVXXvYezwmeoGnSAoZgmCbqDKbAkLe5JcNenCkXH0DYDrXxjIc3BDg6y
 cw6EVs172OS4322QvDX1nYVMIShaWrTjDx7j6rrbFXAOdOzoGGQcGvX5AReQ6r6pIFy2nv+im/f
 jUhpuSVjAspXMU2jpCvRxI2c9CSrnPIHjRJxSoFIa1dFm6b4h5WBM1qh2mmbyx8VgyO9wItQJmd
 9UpN5qyRetKVzgj+fH7P5hPYKVTXCOWUWFNTaCAxtgGU+obWtu1F+vrjCTciFWkV09/G52hfs4j
 Je7OD3vilwjf8VDrCZTSp7MC7QIpo3m4OCY7WWocI/UMmGfjvAo/io41/0xs9AzMuK1vniJIgpr
 vwSK23yn949cKG9F5pwPfq5Dw6kYPR6wTFkk+7ETfaHVxQW+ZFmSnirkIc/Ru+5JaoI4NOn7rh2
 4g6vAEibBeqoeTfPIlw==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2a1adf cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=JszxondIUhNLW8R8cdcA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: xQdHny1f39AlSx1LVck-CmL_baBBINzj
X-Proofpoint-ORIG-GUID: xQdHny1f39AlSx1LVck-CmL_baBBINzj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220016

Migrate the Inline Crypto Engine (ICE) driver to the TZ agnostic ICE APIs
which re-directs calls from the driver to either the SCM or the TEE bus
based back-end driver at runtime.

This makes the ICE driver agnostic of the TEE firmware (QTEE or OPTEE)
running on the Qualcomm platform.

Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
---
 drivers/soc/qcom/Kconfig |   1 +
 drivers/soc/qcom/ice.c   | 142 ++++++++++++++++++++++++++++++++++++++++-------
 2 files changed, 122 insertions(+), 21 deletions(-)

diff --git a/drivers/soc/qcom/Kconfig b/drivers/soc/qcom/Kconfig
index 535c8619197b..8dc75c252f52 100644
--- a/drivers/soc/qcom/Kconfig
+++ b/drivers/soc/qcom/Kconfig
@@ -296,6 +296,7 @@ endif
 config QCOM_INLINE_CRYPTO_ENGINE
 	tristate
 	select QCOM_SCM
+	select QCOM_ICE_TEE
 
 config QCOM_KRYO_L2_ACCESSORS
 	bool
diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index e256595b9826..2d6262e7b87c 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -19,6 +19,7 @@
 #include <linux/xarray.h>
 
 #include <linux/firmware/qcom/qcom_scm.h>
+#include <linux/firmware/qcom/qcom_ice_tee.h>
 
 #include <soc/qcom/ice.h>
 
@@ -104,6 +105,11 @@ module_param_named(use_wrapped_keys, qcom_ice_use_wrapped_keys, bool, 0660);
 MODULE_PARM_DESC(use_wrapped_keys,
 		 "Support wrapped keys instead of raw keys, if available on the platform");
 
+enum qcom_ice_tz_intf {
+	ICE_TZ_SCM_INTERFACE = 0,
+	ICE_TZ_TEE_INTERFACE = 1,
+};
+
 struct qcom_ice {
 	struct device *dev;
 	void __iomem *base;
@@ -113,11 +119,104 @@ struct qcom_ice {
 	bool use_hwkm;
 	bool hwkm_init_complete;
 	u8 hwkm_version;
+	enum qcom_ice_tz_intf tz_intf;
 };
 
 static DEFINE_XARRAY(ice_handles);
 static DEFINE_MUTEX(ice_mutex);
 
+static bool qcom_ice_tz_is_available(void)
+{
+	return (qcom_scm_is_available() || qcom_ice_tee_is_available());
+}
+
+static bool qcom_ice_tz_svc_is_available(void)
+{
+	return (qcom_scm_ice_available() || qcom_ice_tee_svc_available());
+}
+
+static enum qcom_ice_tz_intf qcom_ice_get_tz_intf(void)
+{
+	if (qcom_ice_tee_is_available())
+		return ICE_TZ_TEE_INTERFACE;
+	else
+		return ICE_TZ_SCM_INTERFACE;
+}
+
+static int qcom_ice_tz_invalidate_key(struct qcom_ice *ice, u32 index)
+{
+	if (ice->tz_intf == ICE_TZ_SCM_INTERFACE)
+		return qcom_scm_ice_invalidate_key(index);
+
+	return qcom_ice_tee_invalidate_key(index);
+}
+
+static int qcom_ice_tz_set_key(struct qcom_ice *ice, u32 index, const u8 *key,
+			       u32 key_size, enum qcom_ice_cipher cipher,
+			       u32 data_unit_size)
+{
+	if (ice->tz_intf == ICE_TZ_SCM_INTERFACE)
+		return qcom_scm_ice_set_key(index, key, key_size,
+					    (enum qcom_scm_ice_cipher)cipher,
+					     data_unit_size);
+
+	return qcom_ice_tee_set_key(index, key, key_size, cipher,
+				    data_unit_size);
+}
+
+static bool qcom_ice_tz_has_wrapped_key_support(struct qcom_ice *ice)
+{
+	if (ice->tz_intf == ICE_TZ_SCM_INTERFACE)
+		return qcom_scm_has_wrapped_key_support();
+
+	return qcom_ice_tee_has_wrapped_key_support();
+}
+
+static int qcom_ice_tz_derive_sw_secret(struct qcom_ice *ice, const u8 *eph_key,
+					size_t eph_key_size, u8 *sw_secret,
+					size_t sw_secret_size)
+{
+	if (ice->tz_intf == ICE_TZ_SCM_INTERFACE)
+		return qcom_scm_derive_sw_secret(eph_key, eph_key_size,
+						 sw_secret, sw_secret_size);
+
+	return qcom_ice_tee_derive_sw_secret(eph_key, eph_key_size, sw_secret,
+					     sw_secret_size);
+}
+
+static int qcom_ice_tz_generate_key(struct qcom_ice *ice, u8 *lt_key,
+				    size_t lt_key_size)
+{
+	if (ice->tz_intf == ICE_TZ_SCM_INTERFACE)
+		return qcom_scm_generate_ice_key(lt_key, lt_key_size);
+
+	return qcom_ice_tee_generate_key(lt_key, lt_key_size);
+}
+
+static int qcom_ice_tz_prepare_key(struct qcom_ice *ice, const u8 *lt_key,
+				   size_t lt_key_size, u8 *eph_key,
+				   size_t eph_key_size)
+{
+	if (ice->tz_intf == ICE_TZ_SCM_INTERFACE)
+		return qcom_scm_prepare_ice_key(lt_key, lt_key_size,
+						eph_key, eph_key_size);
+
+	return qcom_ice_tee_prepare_key(lt_key, lt_key_size,
+					eph_key, eph_key_size);
+}
+
+static int qcom_ice_tz_import_key(struct qcom_ice *ice, const u8 *raw_key,
+				  size_t raw_key_size, u8 *lt_key,
+				  size_t lt_key_size)
+{
+	if (ice->tz_intf == ICE_TZ_SCM_INTERFACE)
+		return qcom_scm_import_ice_key(raw_key, raw_key_size,
+					       lt_key, lt_key_size);
+
+	return qcom_ice_tee_import_key(raw_key, raw_key_size,
+				       lt_key, lt_key_size);
+}
+
 static bool qcom_ice_check_supported(struct qcom_ice *ice)
 {
 	u32 regval = qcom_ice_readl(ice, QCOM_ICE_REG_VERSION);
@@ -176,7 +275,7 @@ static bool qcom_ice_check_supported(struct qcom_ice *ice)
 	 * advertise support for raw keys or wrapped keys, HWKM cannot be used
 	 * unconditionally.  A module parameter is used to opt into using it.
 	 */
-	if (ice->hwkm_version && qcom_scm_has_wrapped_key_support()) {
+	if (ice->hwkm_version && qcom_ice_tz_has_wrapped_key_support(ice)) {
 		if (qcom_ice_use_wrapped_keys) {
 			dev_info(dev, "Using HWKM. Supporting wrapped keys only.\n");
 			ice->use_hwkm = true;
@@ -352,7 +451,7 @@ static int qcom_ice_program_wrapped_key(struct qcom_ice *ice, unsigned int slot,
 	struct device *dev = ice->dev;
 	union crypto_cfg cfg = {
 		.dusize = bkey->crypto_cfg.data_unit_size / 512,
-		.capidx = QCOM_SCM_ICE_CIPHER_AES_256_XTS,
+		.capidx = QCOM_ICE_CIPHER_AES_256_XTS,
 		.cfge = QCOM_ICE_HWKM_CFG_ENABLE_VAL,
 	};
 	int err;
@@ -370,11 +469,11 @@ static int qcom_ice_program_wrapped_key(struct qcom_ice *ice, unsigned int slot,
 	qcom_ice_writel(ice, 0x0, QCOM_ICE_REG_CRYPTOCFG(slot));
 
 	/* Call into TrustZone to program the wrapped key using HWKM. */
-	err = qcom_scm_ice_set_key(translate_hwkm_slot(ice, slot), bkey->bytes,
-				   bkey->size, cfg.capidx, cfg.dusize);
+	err = qcom_ice_tz_set_key(ice, translate_hwkm_slot(ice, slot),
+				  bkey->bytes, bkey->size, cfg.capidx, cfg.dusize);
 	if (err) {
 		dev_err_ratelimited(dev,
-				    "qcom_scm_ice_set_key failed; err=%d, slot=%u\n",
+				    "qcom_ice_tz_set_key failed; err=%d, slot=%u\n",
 				    err, slot);
 		return err;
 	}
@@ -422,9 +521,9 @@ int qcom_ice_program_key(struct qcom_ice *ice, unsigned int slot,
 	for (i = 0; i < ARRAY_SIZE(key.words); i++)
 		__cpu_to_be32s(&key.words[i]);
 
-	err = qcom_scm_ice_set_key(slot, key.bytes, AES_256_XTS_KEY_SIZE,
-				   QCOM_SCM_ICE_CIPHER_AES_256_XTS,
-				   blk_key->crypto_cfg.data_unit_size / 512);
+	err = qcom_ice_tz_set_key(ice, slot, key.bytes, AES_256_XTS_KEY_SIZE,
+				  QCOM_ICE_CIPHER_AES_256_XTS,
+				  blk_key->crypto_cfg.data_unit_size / 512);
 
 	memzero_explicit(&key, sizeof(key));
 
@@ -436,7 +535,7 @@ int qcom_ice_evict_key(struct qcom_ice *ice, int slot)
 {
 	if (ice->hwkm_init_complete)
 		slot = translate_hwkm_slot(ice, slot);
-	return qcom_scm_ice_invalidate_key(slot);
+	return qcom_ice_tz_invalidate_key(ice, slot);
 }
 EXPORT_SYMBOL_GPL(qcom_ice_evict_key);
 
@@ -473,9 +572,9 @@ int qcom_ice_derive_sw_secret(struct qcom_ice *ice,
 			      const u8 *eph_key, size_t eph_key_size,
 			      u8 sw_secret[BLK_CRYPTO_SW_SECRET_SIZE])
 {
-	int err = qcom_scm_derive_sw_secret(eph_key, eph_key_size,
-					    sw_secret,
-					    BLK_CRYPTO_SW_SECRET_SIZE);
+	int err = qcom_ice_tz_derive_sw_secret(ice, eph_key, eph_key_size,
+					       sw_secret,
+					       BLK_CRYPTO_SW_SECRET_SIZE);
 	if (err == -EIO || err == -EINVAL)
 		err = -EBADMSG; /* probably invalid key */
 	return err;
@@ -496,8 +595,8 @@ int qcom_ice_generate_key(struct qcom_ice *ice,
 {
 	int err;
 
-	err = qcom_scm_generate_ice_key(lt_key,
-					QCOM_ICE_HWKM_WRAPPED_KEY_SIZE(ice->hwkm_version));
+	err = qcom_ice_tz_generate_key(ice, lt_key,
+				       QCOM_ICE_HWKM_WRAPPED_KEY_SIZE(ice->hwkm_version));
 	if (err)
 		return err;
 
@@ -523,8 +622,8 @@ int qcom_ice_prepare_key(struct qcom_ice *ice,
 {
 	int err;
 
-	err = qcom_scm_prepare_ice_key(lt_key, lt_key_size,
-				       eph_key, QCOM_ICE_HWKM_WRAPPED_KEY_SIZE(ice->hwkm_version));
+	err = qcom_ice_tz_prepare_key(ice, lt_key, lt_key_size,
+				      eph_key, QCOM_ICE_HWKM_WRAPPED_KEY_SIZE(ice->hwkm_version));
 	if (err == -EIO || err == -EINVAL)
 		err = -EBADMSG; /* probably invalid key */
 	if (err)
@@ -551,8 +650,8 @@ int qcom_ice_import_key(struct qcom_ice *ice,
 {
 	int err;
 
-	err = qcom_scm_import_ice_key(raw_key, raw_key_size,
-				      lt_key, QCOM_ICE_HWKM_WRAPPED_KEY_SIZE(ice->hwkm_version));
+	err = qcom_ice_tz_import_key(ice, raw_key, raw_key_size,
+				     lt_key, QCOM_ICE_HWKM_WRAPPED_KEY_SIZE(ice->hwkm_version));
 	if (err)
 		return err;
 
@@ -565,11 +664,11 @@ static struct qcom_ice *qcom_ice_create(struct device *dev,
 {
 	struct qcom_ice *engine;
 
-	if (!qcom_scm_is_available())
+	if (!qcom_ice_tz_is_available())
 		return ERR_PTR(-EPROBE_DEFER);
 
-	if (!qcom_scm_ice_available()) {
-		dev_warn(dev, "ICE SCM interface not found\n");
+	if (!qcom_ice_tz_svc_is_available()) {
+		dev_warn(dev, "ICE firmware service interface not found\n");
 		return ERR_PTR(-EOPNOTSUPP);
 	}
 
@@ -579,6 +678,7 @@ static struct qcom_ice *qcom_ice_create(struct device *dev,
 
 	engine->dev = dev;
 	engine->base = base;
+	engine->tz_intf = qcom_ice_get_tz_intf();
 
 	/*
 	 * Legacy DT binding uses different clk names for each consumer,

-- 
2.34.1

