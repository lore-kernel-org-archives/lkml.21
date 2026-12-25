Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192300;
	b=HMhp284ymJomIqBrBBlUU+MQpiiky7c9YkCfy/Q7YPLySmyaH0wAjZhszp6w6JVGxB8E
	 w1WjI4udz3R66eoXi+lDFWy3AbAV00liob7y90VOhFuoVf+VbGauGN35kmMXWZKNvEg8V
	 Hu+UyyxR1gb7i7X1Ki8NqAYQwlqeGS3vu3WnyMM8FOfz4RJVKQZkxZzeURBTUCcBMDDXJ
	 LIV4ASUujMi9S0FhPW5td5ShJu0oqj2jb23fXXuphEnjb6ax3dXdUWWy22/CVMa73GOZF
	 JA/cOrXqV/LGZXyfZcGHS0XDlE+GWcz45AAKRVEJTeB6/Ep7KFz/gbo/tWjl8vKir0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192300;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+O68hRsUbKvaKqaGE5NaIzsnBT+JUQy0bGbpTl0BwI4=;
	b=yVfMO5191pTffa+Mke1jaFbK8EY9+7tDtnf3pZAUR/3b2PmNexgsptmR7qJEwOY9fF5y
	 xEm53aYq+LG6vI+c8Cez21XgFkDcAdUjx0icAtieDNrnlKY+FSBA2eWbNLpenNru2PmU1
	 v6r1+zPGTv+OeSjl81Pyi3kdFdecd1GTBdTFKfOhD7BSpxGqVqtTQGTjx+jLHXz/sioiV
	 tBOjmhqcV2MWXSazNvAyrASl5yZTGBAmAX0n9pmDTlPl8/bYuLsJOB6erEikwBuJnlmAQ
	 eoJNyGmn72qmDcimJSr5bJ8VL+f69eUu+kgwyPwh4F9rqPZis0d6ly5hvh2Hyhd0aeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=agQz7Gzj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XLhXz2Bz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CFE606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68CFE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=agQz7Gzj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XLhXz2Bz
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP87DjW3112815
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:51:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=+O68hRsUbKv
	aKqaGE5NaIzsnBT+JUQy0bGbpTl0BwI4=; b=agQz7Gzj87NfV3hAo6SZtu1oc7j
	b+Vws4reFMULa+bhlTOO+w8l4v1EFa+7V3DuiM9PHdaN2JMkbF6iOaS3zQzWzgx8
	eAJNVylse1yS/G75PQG16kxUCInOlaczoi7vrIPl9xSNkHZaF6lycVU9hdGT4vcB
	ptucbMc9nk5c5QVGLqoNkgZz1yCK7pSh1kke5Lk5ldNTI7crxcBuO6PoSl6Y3TMx
	iOgMbGTegZPwxEpjKfVG9f9vHX6RhMZQCFXClYwE7Jyd4TWdY6E8sZXFAGUEtbJc
	j0y+HLIXETbt+kaaFKmHVBbsmyRb6hOqBa8saR1p4aEIjsjB2/UIy05YPSQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsbug98va-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:51:39 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso3212283a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 01:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798192298; x=1798797098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+O68hRsUbKvaKqaGE5NaIzsnBT+JUQy0bGbpTl0BwI4=;
        b=XLhXz2BzbJQEFEX8gaOu1l7TCD/aOCBZYobZdg6agz85RcCqMP6bguOFIviMy2Ph96
         I1m/BL+dOuT6/z+r3XiUrm6EkTKzjxcrubA+tkGX83jQWSiQuV92zW+cXY+wZsF9ep/r
         Zi2LYO2objZlVglNlWPVsLZlFikls3meITjnAjnSLjVMI3GBhpLbYE9PrXSUr8hmMauW
         zgal3rnSou7ffs+E55PC0Ul/9vl43LoDg6v1Tc1vK5yrO+tdsJ0Z0WKrPWd8H/dEtks5
         jgN2FTAoLmqg1MyyAx/33SzhJgnoTZNGVFvVWVVPigZ4psKIcuqT1nDadKkAeLRhxxkO
         HLww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798192298; x=1798797098;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+O68hRsUbKvaKqaGE5NaIzsnBT+JUQy0bGbpTl0BwI4=;
        b=0Yho8bdWvz9btJzZxcHcWbBHRLV1fWq538AC9g4UxBZT58FprF61pBKJYNefZ+nLOO
         J3wbpH1NPI4nbGuitkUWAEVKm1uGuXcQtlWFrF/Z71E4bLVuS9Zg2ZhWp+zFPh8fUSEw
         Ksgct846i6lo5vZBiOX0IHcSw3ldYEpxJtwnCSsyWQ6banKEN9Z/KIqTJaTOSah19h5s
         xlYs91jIXgPCYqT5JC7B3VagZqC9m3s7F9BzA5U+WcQaGhVot81GAqEB7x0EVEMyb7FS
         R03971Xu5gM7X8wKazBWKbeEcR02KSz4ODICRvmFjYf/g33lNaB6S4M/Hu71j9scxM8e
         AEcA==
X-Forwarded-Encrypted: i=1; AL+hErEEWgD/uIvOk20Ae8P0TJJ9e0ovTbgx41EADkTci56tZboNUUHY78r5vOdaYbqOvAOOqpwzxCgZp02Q4d0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGk95LVT09vN3dNSubue8b116IY2coviENEFKQPO/DkuIH3oBt4
	3rQ/oBk0lem43lfarE2jrCOHZwv4jxoADDw4f9h4nYrT0blaTQgkiHIq77hERDI3FmO1cyRynPB
	fJ6qfbU112tbv6C37S8qgP3fZRTLDNfltw2tHlqBHLzGxlDg+qCtuV4OJHew2pvAgqvs=
X-Gm-Gg: AZFdTZd7W3nDtrc7iSwttDlyGdWQbuYF2+ymARg+jpv4ue2xNwgG4qsbfHb51y0ddIZ
	5SsbVWxorXDRv8JuySJothr7iFa++Vpb22ZCNAVjLupBeMhlhEGTm40URXJU8az7EUxmIT/ITJ+
	CeQ7YeUugddYrzczjeYlckU11KTQLXU9CxLHoQsIGRLJJ35f05QusSKHpClaoQ/14kGJw4E8FWJ
	xLZZK9m8TZBUCbl6woQGMLnNJ9RAZh84pxJJhWV7mvVZCK3qIFXXBFGV89TpoaO+XF6Jp48I51x
	e6dczwba7NWt5o+vLH8YzsIDx7fPyoKvCG7TfCvjH1TDGny33Uv0z2eTMs4i/9VOevKf8qMrfjY
	sap16ddeWFYYqzQz9LlPaFlmvzEkUf5LO6eObPyhRPPwy2BpD6ch5FzqmytPxhf/O0MjRpD1gN1
	1yJeQ=
X-Received: by 2002:a17:90a:928b:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3bbbb4961a3mr7770250a91.41.1798192298076;
        Fri, 25 Dec 2026 01:51:38 -0800 (PST)
X-Received: by 2002:a17:90a:928b:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3bbbb4961a3mr7770235a91.41.1798192297561;
        Fri, 25 Dec 2026 01:51:37 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb79f00fd9sm27132166a91.14.2026.12.25.01.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:51:37 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: MyungJoo Ham <myungjoo.ham@samsung.com>,
        Kyungmin Park <kyungmin.park@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>
Cc: Pragnesh Papaniya <pragnesh.papaniya@oss.qualcomm.com>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        arm-scmi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH RFC] PM / devfreq: Do not clamp the frequency tracked from a remote agent
Date: Fri, 25 Dec 2026 17:51:28 +0800
Message-ID: <20261225095128.1699028-1-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260724-rfc_v8_scmi_memlat-v1-5-cb732bcff1f4@oss.qualcomm.com>
References: <20260724-rfc_v8_scmi_memlat-v1-5-cb732bcff1f4@oss.qualcomm.com>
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
X-Proofpoint-GUID: 1O1jBMHngiMWzt9iFxl5dlWFvNLE99Ny
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzOSBTYWx0ZWRfXwe/Y0SUQzExk
 qIh3OzZbDFZPkWCb46tKY7IqrLwdZY9ndMr2NVQRPsfGGDj5U4ans3q51sBfAfQgJkhoyUJ/kYa
 +11ThbGiSt5KqQgU27mBUEmsNe13pKNMidFX8qG/tp5WQiCpGNMYj0S2sJ5WHG1WSp5ODcHxlzz
 gMSMi5GT18M5K7ONvMi3az19ljPsMgXfTsxKjk8RKlgkm0IJM8Uka6FXad6ExVLWZu9ENDSruf2
 5bOnHMWAkhposE21w2j0O5FvE+Ua93OVZTMfeGpwQgabkm9Fx+qCHimr88YDizycbtC5eMYkSI8
 7pdNNwG+LNOG2EyWPUwvl0A1m+dOqdvB0DmtY6viTisi4rv6hyvmAUkLy86tqqUXD5rHgCLXEKt
 ZT4geEvYriIT2O9iTlFc6+YM/28kfG093z5FaDQPd20e5+vHVbVM2sfSK9FUpJ+LkXGvPGZr1nN
 R6aVtKj5vJVO5fhpxww==
X-Authority-Analysis: v=2.4 cv=Yq+a1IYX c=1 sm=1 tr=0 ts=6b2e3cab cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=rEzo1wGqDONahLXpTZsA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzOSBTYWx0ZWRfX0o+ABz09H+H7
 VDzj9ya6zjR4Tc5agm1v4koWz2j5L3yXp0k4ROB0MSP+v6f1DUcF60OTR77MvuXkfNf39ujATDj
 FNJBB3BXQxPjSjjlHdxmNUgLiw1Ww/Y=
X-Proofpoint-ORIG-GUID: 1O1jBMHngiMWzt9iFxl5dlWFvNLE99Ny
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 clxscore=1015 priorityscore=1501 impostorscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250039

For a TRACK_REMOTE governor, ->get_target_freq() returns the frequency
the remote agent (e.g. firmware) runs the device at.
devfreq_update_target() still clamps it to the PM QoS min_freq/max_freq,
and devfreq_set_target() then records the result without any ->target()
to round it to an OPP.

As soon as a user limit is not an OPP, or the remote agent does not
honour the limits, the recorded value is a frequency the device never ran
at, often one that is not in freq_table: trans_stat cannot account it and
"Couldn't update frequency transition information" is logged over and
over, and the transition notifiers and the trace event see it too.

On Hamoa (x1e80100) with the QCOM SCMI memlat driver, a min_freq of
2414000000 on ddr (between the 2092 and 2736 MHz OPPs) logs this 22
times in about 2 s.

Record what the remote agent reports, unclamped. Enforcing the limits is
up to the remote agent, i.e. up to the driver to forward them. A limit
that the driver does not forward now shows up as not applied in cur_freq
and trans_stat, instead of being reported as applied.

Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---

Notes:
    On top of v8, patch 05/10. This is the issue sashiko-bot raised as
    "Severity: High" on 05/10 and 06/10 (the clamped, unrounded frequency
    reaching devfreq_update_status()).
    
    It complements "PM / devfreq: qcom-memlat: Forward the min/max frequency
    limits to CPUCP", sent as a reply to 07/10: that one makes CPUCP enforce
    the limits, on OPPs, so the tracked frequency stays within them; this
    one keeps devfreq from recording a frequency the device never ran at,
    in the window before CPUCP applies a new limit or when a driver does not
    forward limits at all.
    
    Tested on a Hamoa IoT EVK (x1e80100), next-20260723 with v8 01-10: the
    ddr case above logs 22 times in about 2 s with v8 alone, 0 times on ddr
    and llcc with this patch and the memlat one, and trans_stat then marks
    the frequency cur_freq reads (20 of 20 reads with a 4224 MHz floor).

 drivers/devfreq/devfreq.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/devfreq/devfreq.c b/drivers/devfreq/devfreq.c
index 71c6ced9e4e1..a8fecc31707f 100644
--- a/drivers/devfreq/devfreq.c
+++ b/drivers/devfreq/devfreq.c
@@ -433,6 +433,17 @@ int devfreq_update_target(struct devfreq *devfreq, unsigned long freq)
 	err = devfreq->governor->get_target_freq(devfreq, &freq);
 	if (err)
 		return err;
+
+	/*
+	 * A TRACK_REMOTE governor reports the frequency the remote agent runs
+	 * at: a measurement, not a request, and no ->target() rounds it to an
+	 * OPP afterwards. Clamping it to min_freq/max_freq would record a
+	 * frequency the device never ran at, and one that may not be in
+	 * freq_table. Enforcing the limits is up to the remote agent.
+	 */
+	if (IS_SUPPORTED_FLAG(devfreq->governor->flags, TRACK_REMOTE))
+		return devfreq_set_target(devfreq, freq, flags);
+
 	devfreq_get_freq_range(devfreq, &min_freq, &max_freq);
 
 	if (freq < min_freq) {
-- 
2.43.0

