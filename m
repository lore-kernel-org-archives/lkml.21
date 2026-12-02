Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207317;
	b=cbaOpgWXxuD/w5QwwJvIc6Lmur4k/lkp39nGZ2x2hwh3ElrQOo8niZFHGXF5Tlrod359
	 u/AVzILyF/pDr778f/lYaue+Wbgc5rciGiakIzXqGtD/0lu4eHoDbLLFwm2rMo4aHarag
	 nOnGib0lSHXaX6Z5Fly8bu/D6N8n4EUgaKEkD5VNIk+qiJIdpvzQXiEbGd/mjxtyAt6gH
	 c2cIKCPTD8Z0GzHhEHuDciRgcYONvSUeQgla+DrzpPmYhIJIESqCe+z7I5zNqwQiqsusa
	 7bH+ZJ+gOr6IrbPRCVU8EXULkdNOR0B/ZiWemT+UqrbL13jUcUVfrPRXwIeAmp9tIQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=W6XATkrmlbYySb4w40G5/CkwNnnviSBpSmTnSvhyGew=;
	b=VJrtOKTWcH20HtEwTzU/eH39fm3IHDBC5xXpI0R21js1bKkjYsQ0yoQRg9iujZAMDCFV
	 Y+emOxdseUT38LhbbW4LPW1+U57AAjyMcUYyCaWWpeoIB9bsxuU6i7s1QufLxcg8hufNk
	 ZF4hA6VHMQGc6LvL7nSpElwbnCryy9r6DVZ4Qgr6OqSa09JVocWx1DBQlaTajRDl5ubqU
	 DnNXzt3nQZ6Ulw8JNr2DNhmLbY1V8TRSDQxXrQlNZ0wXkiCYuUfeMEul6X+70hilon/Uw
	 ybt9W6mydiQsXIiT8scSZus8xrsUS6errD9o0YOHSH9TbaGlWBuq4fhsGVNcv5BfGFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="l/TqQhWg";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3eto9t9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77332606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77332606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l/TqQhWg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3eto9t9
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26q31B4112031
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:28:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W6XATkrmlbYySb4w40G5/CkwNnnviSBpSmTnSvhyGew=; b=l/TqQhWg1PTc+WLC
	O2cQB745qRostqHaTU4p2Cnoupce0zW8AJS8eeLkGcRdr2170dHdJwqv0PrNG9jC
	4ZNGvADo+nJ3Tn9AEJmLCJWRKBX6XJgJXZ0EcITabzzqT92INvFlz0g/epKko7Fg
	WuqI88h00Wtsh7lOd8k9JhC0l99Ssdr1e2/jxhGM+RxP9kNmLe0TA3yesOjHJui1
	v+/3SaML8CaN+RuKOxE1J8l5TYe2Og7Fi9L6SZGkHJ+YkM2ar3zLQGjwySvYr09b
	aYocJLPeIyHFT1+idmm/n2kh5F13vIbwiBPahxqfMgQV+yVUIuqEc1aVRDsU9JUZ
	NGpZuQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vku34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:28:35 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cddc4bde4adso7600192a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207315; x=1796812115; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W6XATkrmlbYySb4w40G5/CkwNnnviSBpSmTnSvhyGew=;
        b=N3eto9t9WwHsye7PlbKNPgBTxbnqVuTP9ev+bivtn0p9bbJ8IkXemOPRi5NuqVyh/D
         l4nILUKan+LGIPU78Zp4SzVpMsleiLm5zBd+47AsJwxXgYjFrqSSOAXBfMbTbR3k42zE
         zaOPlxNy93kR2u2/chSRji1Hjm5OwJJiL6SF/gAMRDDysdpVuDVnTLJlwbJgX3LPrJbl
         ABpxsAKQ5K/m1kdK6xt6KWDVxe8GPejQnwlSATOI0z+FIXGD7SHhMifU1lgNTKJXN+bO
         dIzx1hm7sFWSzvPrMCqw2JSLoCTHFRqTykKOkJWXZe7Ho/hQau+LUJIeDaDAO037Ajlc
         BTJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207315; x=1796812115;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W6XATkrmlbYySb4w40G5/CkwNnnviSBpSmTnSvhyGew=;
        b=0AoLU6fnonwbDrjd4+N4aM6fyGz25V3zZqTaljOg8f0U5aej/V8KeL/9UmRVvs8C4u
         sN0Vgtvj6g+ndPc3iBbShzJhCGx/7Azmazzp2qrqQrE/lUNkU55cOy6GfpIicHisOnus
         1KzuY4ZEZE5qY89EOCn2RA/71xJShruKeoT8d9i0onN7sCPPV48/FimfO92E+iyjn/zW
         wBi75lVs5nm8YEobRahtDCfVJF+n3NZuwvNQj8Y3f0bo7RTh8JAndZhH07Ms0oSbBJe9
         n6KB1vGMNNoyWxnlli50qPNrX4ypO7uxE56bbe8OYMFGzKDz8lXYwGw6GtCCeYW5ffb0
         FYpw==
X-Forwarded-Encrypted: i=1; AL+hErEGipSGP8l35ELBD1t0Ry6BanPrKgGl/Hwf+ithI76Zsqj6W+m7yMWcFi81alTSoG/5vFvMJp4TdnGUwTY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kO+8xuJ23s0W2JM8mkaWGMSmG3nePra5d2s6V+Mg27Txe0zN4
	c9y43+a/QbiYe0Q4rbCixBfWFUj/rCy8ro4CK+oom3X2oQh255JdRfR9ReUoM+wdpQKbT68TRRt
	gmXDTvjcB5MyctjTk9fOHHgLFC6fb6qt1G3MGmV8vUQkUtEPO10u/EXXX7tvqodiMkY3bSQT71A
	==
X-Gm-Gg: AZFdTZek1P0DZdVeZOGhERmvbQXovT2Ie7F7O2SPeIkjXbLqK6vjwS4BZ7m/B1A6rXk
	oyBYoxRv+NOMB5bLFRBoxy6CtsXLbBWGEu2oNxvPy0xPy3TNM4ZFB8fZmDL4yKTFBPcuxIn3zp/
	htuHMGh3fSQ2pT1hltWcCMzdwiI65MaCK3APkWxbVSzr8Jsts9d4mqS2zqkNLuZbu9W5EKFkyo9
	W+fMRLfVv/Ggika7wbtNVjEBSF0DE5Uw2sZvEjZb9qBTxClN/thRtUSYwEKLabqXpKqbYuIqadu
	p+iR9zdiB0RxeixuS3/oL/G22ASSM8udiT4CBZWIDLy6RZD9NpfnrdlERzlwqchDnNOzbG/oCJf
	RH7tLVh1T1h3ERiPzQiFMq35RWhjAxOXAxi83Fr1SlQXnsKgJlURxByIEgDfh+7EC8062th+G1l
	phME1gu/r7nBmqc97jHpdA8JyKT8sqA7moKR17dRmEL93vgXjZ3hMNPIR12ipPmdN+J46ujx0=
X-Received: by 2002:a05:6a21:38e:b0:3e2:9025:5c50 with SMTP id adf61e73a8af0-4014d25486bmr49333838637.24.1796207314895;
        Wed, 02 Dec 2026 02:28:34 -0800 (PST)
X-Received: by 2002:a05:6a21:38e:b0:3e2:9025:5c50 with SMTP id adf61e73a8af0-4014d25486bmr49333822637.24.1796207314471;
        Wed, 02 Dec 2026 02:28:34 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.28.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:28:34 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:57:56 +0530
Subject: [PATCH wireless-next v5 01/19] wifi: nl80211: define Seamless
 Mobility Domain (SMD) device capability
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
Message-Id: <20261202-smd-v5-1-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfXybKMTsnB5/N9
 ff7Dyk9O36y9x0MkX/pxDrRYZCLIWIOJHECso92h8u041OfBVCou4B/xF6JSd1f9PZmhqVWT+l6
 pve0eQK0/TCXs6TuMmodMBRRYQZeJMZEevJ+UCCE1GCvy/W045qSAO217TPddATwMkiNe89Hqee
 q2BAEMF+lfxUJ8jBe+Ts7GoFdLWClB1KNw3YnIBQ3OTR2Sb3PnnT6/eiBYMjrWb1SqmmVeL+Hyn
 NF6LipPoKnEkXcXy2PjLulM9/qpnNdGqXYRdRN3aiQ0NRZDDjx3GaYoSyE+Smq4cZ07BIsgn2oD
 B59PlVpv6D7VN5eYtCvFGo0agTZvb1kIenvoC1mCSQIaShL7F2zdLpipYMF1uB6xKhjm3i3Gxgf
 2CFV1ESWw7xXoDK1+blsd1hNJet9hVpMWrYyVrxTSNmmm7uTVH9GbqByBw+Z1B29Z4Oz9pwVR7D
 /NG/oEsR4MxIc5SItKg==
X-Proofpoint-ORIG-GUID: zdwfGcmkBSr1ZXR4d6oefsKFguMc_Qve
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX24cAhVSfg0jO
 HPCsVj2rWnzxAjyZVHOJ7QbFY/rCjrQ3jqL+lOzHv062lJegW9jbbT395DkU/3KwczRnoPPAIPW
 UQ11tyXXjoEDINwFlznECvA1DSsmLRo=
X-Proofpoint-GUID: zdwfGcmkBSr1ZXR4d6oefsKFguMc_Qve
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0ff2d3 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=-9rhnhb8Ej--qkh-m00A:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

From: Sidhanta Sahu <sidhanta.sahu@oss.qualcomm.com>

Per IEEE P802.11bn/D2.0, Aug 2026, subclause 37.16, an AP MLD can be
managed by a Seamless Mobility Domain Management Entity (SMD-ME) along
with partner AP MLDs to enable seamless transition of an associated
non-AP MLD from the current AP MLD to a target AP MLD. A non-AP MLD
advertising SMD supports association to an SMD-ME and SMD Transition
(ST) between AP MLDs within an SMD.

Userspace needs a way to be aware of the driver's SMD capabilities so that
it can enable SMD configuration and operation only on capable devices.
Define nl80211 interfaces to advertise SMD support to userspace.

Signed-off-by: Sidhanta Sahu <sidhanta.sahu@oss.qualcomm.com>
Co-developed-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 include/uapi/linux/nl80211.h | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index 439a08654274..2e4b08c41587 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -401,6 +401,22 @@
  * of them.
  */
 
+/**
+ * DOC: Seamless Mobility Domain (AP)
+ *
+ * Seamless Mobility Domain (SMD) is a mobility domain consisting of multiple
+ * non-colocated AP multi-link devices where a non-AP MLD can perform SMD
+ * Transition (ST) between the AP MLDs without reassociation (hence, seamless).
+ * ST is done in two phases:
+ *	Preparation (where the target AP MLD sets up the links for the non-AP
+ *	MLD but keep in powersave) and
+ *	Execution (actual roaming where the non-AP MLD transitions to the
+ *	target AP MLD and continues traffic).
+ *
+ * Drivers can indicate userspace about the support for SMD (and ST) by setting
+ * %NL80211_EXT_FEATURE_SMD_SUPPORT.
+ */
+
 /**
  * enum nl80211_commands - supported nl80211 commands
  *
@@ -7289,6 +7305,9 @@ enum nl80211_feature_flags {
  * @NL80211_EXT_FEATURE_UPDATE_BEACON: Driver supports
  *	%NL80211_CMD_UPDATE_BEACON.
  *
+ * @NL80211_EXT_FEATURE_SMD_SUPPORT: Driver supports Seamless Mobility Domain
+ *	(SMD) and Transition (ST).
+ *
  * @NUM_NL80211_EXT_FEATURES: number of extended features.
  * @MAX_NL80211_EXT_FEATURES: highest extended feature index.
  */
@@ -7373,6 +7392,7 @@ enum nl80211_ext_feature_index {
 	NL80211_EXT_FEATURE_PROBE_AP,
 	NL80211_EXT_FEATURE_FAST_ROAM_OFFLOAD,
 	NL80211_EXT_FEATURE_UPDATE_BEACON,
+	NL80211_EXT_FEATURE_SMD_SUPPORT,
 
 	/* add new features before the definition below */
 	NUM_NL80211_EXT_FEATURES,

-- 
2.34.1

