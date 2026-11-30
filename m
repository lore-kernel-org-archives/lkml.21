Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050095;
	b=vQMQOjpFH1E571Rz1AmOz1bfegNIXvZN7fHlHHyA7sXj1khC31wxBhWoUQxxMhFsMTzU
	 KRgzBRcErT3Lx/3N+oQmsM06Xz1O2SUF24EXauyYjizFE4aJszRJtE63gEFTl6WhFgdzw
	 wN8drI9vM8WAc/rvhtDOUnh8itvCNApiJmI4cmZr9lc/OM6svKeqUujTjdhvKy6JOBUbC
	 XT+6UlNQ6ZBfwc6HVkCjrlidpkHVs9bRYuKuoE14IpFfwmWojAlmPGb0X63vwlo81kXkv
	 88gzOHE+tK/oHjakwir4832UO7yDKpUR7tnTtrVUoGMjB7ySC2JZSIJmCetU0DRK2yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050095;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jtFIzlgOEebx23419ORbkGaVKdw/QUmNIZXOZQ5aYjM=;
	b=2a3+olu+dHDTxjNvLdblgC+lvDj9aFVUh8+Y/5oj4KWwfs97ADSRCEpL52G/AHU8tvPh
	 9y55Bj08evBwRCbI8MTu7A+rgcSzrEEV73mhsndOOrEUxwK18uz/bB/uJh/DrSKcSm7td
	 FJeW13m+Ub9hE1W6o8bTFDmqD/NmOBdzcQAiwIjVq2UNI4jLCmO4yiyyG1z+v0S5doe90
	 Xs6k5WfXukygRb39GX2gGR8yeFMJcwo+YDh5ucx8yaY3Z1HoL0RZUG+HRDoz4pMC1Rgt5
	 nie3AGCEZswJbPccUz5pMqO8aMNOo21xAHNZsExyoHJUFs3PU2VItWXpO7rHvqj5g2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PBjKzlE0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PRvINhnk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B34360A2614
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B34360A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PBjKzlE0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PRvINhnk
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD86fV1841603
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jtFIzlgOEebx23419ORbkGaVKdw/QUmNIZXOZQ5aYjM=; b=PBjKzlE0yDMzhFr/
	PmghpUgbNf48skbk6Mlk+jy8eKSpo8EJI+AZHzkGy+ZbP7bkMqwadYAxw3p57O5p
	6axPR5D+S3O/I7uqfYWdBcBGEGg59jAUpjks+iQqqmdBfpTObJ/L9K3NKRDys+iS
	gCT69ZOrzmshi8JvSF96HJ2KDFXqaFiifHaVYbbD7RXD37T/SI5KyoO+BSKKJuxA
	AYYgVoBh4I+UrkL4DcmSxG2NK1pyLwJx8gOFc/Tt5JHeNQRC/5FNkJfMA6qQ99hp
	xZDTF2Y9SyQOlQbb6noGxg0d+JrhDmH9VremH3IA7eMH2M1mhUgq7hR6j3E8Hhb9
	xc8B5g==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972ds3r0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:13 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b0e878f574so156285217b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050092; x=1796654892; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jtFIzlgOEebx23419ORbkGaVKdw/QUmNIZXOZQ5aYjM=;
        b=PRvINhnkVg6rxb+yhBbTTH65cb6m0u2T4xyTGIdeshiTu52tIdkq07zghX+VFo8h18
         ZsDoN9+nyLE7gqAkN/P87zkD1Laa85qJhu92f/h9hnlRpemfT3YGiKpRL1nyxWp9t/x/
         xzEA2PxqVMMrBSewPVzXzSYpTQToc3Ia7l+9910bx3jRzQruAAL5axLTSOKb5ZX3tqxM
         XP/QG3ozb1J/6CA0u9N4LubTpn3YM3msTjEDOO+/1htcewGubebJoFFf6WcbICyfpZz2
         lf2txI0NdWe1ZzYuNf/TYzN38TND6vDT26Sz6NuZ8GtU2AUojti38fXdr0J74pjSPphf
         uLeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050092; x=1796654892;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jtFIzlgOEebx23419ORbkGaVKdw/QUmNIZXOZQ5aYjM=;
        b=f2dK0HcvdhUoP0qVCcXKtb6w1rO9dURO+h4Z0Xm1DBwaEcp+42FW6Rck/d0QiKYa+z
         JPt5Bc5YjBKU1sVbhc+kTOTZ/mfrQPV7h8xApfFPx8bVyLeZy8FAfZVfoMZAQxdwK1wz
         x0qIbOiA1RobE/UYZB9u7licAD3powTNeCHJ7Xd9YveHrVyHvf81iFaWl1CTxI0XyQFz
         95y7XQy/f/CI4CuQqWAhOvAH0ND+h+QXVXZ7WKtPfDJwCjitgCKJ0piZNlxVqR+mVhQL
         vUCkI7zlafKCbidPWjmKQ/ENciCrqpnmXrSe8oS6s5Sc0LaaG5OoooCGkNybUcsQM3qg
         F4HA==
X-Forwarded-Encrypted: i=1; AL+hErFenKC/ORb88R93MX8jQ5e4EkYaE/iwD3DlrY5aF/wYBEDIrBfHmQM2tuShNmZwtBHm9sPGKAiyUi6jAQI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VoTV1cAOvdnb84mMtxO65VNpmuuY1ALiEN9ZAxk74trwCnlOn
	Qg9/qcNeiTP2iCFiieHpPlfbGE/ayfPIDFUTqGSLeBjadzpCJsiMmkCbMQAZPVJA4IhIgR3iBsi
	Ax+udvBm1fBf9u5YfKapoH08zm1rTPFEQ9djBYr1urEJbsNA+1nnQcBcDJS5I2ymnSvA=
X-Gm-Gg: AZFdTZd6xTYfxH4jAm/7zpBbxHyXlbxqua+iCW93PN0QNqNxt0OhNhso26i70KMJXct
	Xw+/1dfZfEq1UKcBivfBJpDJA70tkmczFumlQwKBcWEbP/oM88cXx3XV910hsS+WvU/2WVn0OUu
	uoX/TWcy9pYuJUE99zeb4xoipUi3XM4i2cQYAwdtVqypBqVcM97xWb7oMbVjDQ4dyswzDaRUO0u
	aPVAlusyTmdL4wHVJ8dLPVYnxgQkv3Y4eQj+XNuejlaHO3Gg+LG+jMWqmemlFAj1E2lCnSxaoLN
	VO0uTeCggVdQpyKvx2DJQOSPmW7ZXFrojmuHZlIoRdFfeAbvSgnajp4+Fsjj7/MEO/V99FY3pNJ
	EeRotI2kcxXhjPKqR8Y9XQJ1qaYAJhtvt80J718osKj6mHXyAp7SRdQLxNHSY0GEyjoxNnhrCUz
	Ex/1I5eqyQ1reQiAhKOtOeMCTc/x4RvG/fv2tvgjAxvYyh0M+wYjsJbOaLkLyeiWE=
X-Received: by 2002:a05:690c:113:b0:8b4:d982:9239 with SMTP id 00721157ae682-8b518ee8b03mr132244307b3.20.1796050092265;
        Mon, 30 Nov 2026 06:48:12 -0800 (PST)
X-Received: by 2002:a05:690c:113:b0:8b4:d982:9239 with SMTP id 00721157ae682-8b518ee8b03mr132244217b3.20.1796050091859;
        Mon, 30 Nov 2026 06:48:11 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:10 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:56 +0100
Subject: [PATCH v5 07/10] device property: provide
 fwnode_property_count_references()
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
Message-Id: <20261130-fwnode-for-each-prop-v5-7-2eac6c4937f9@oss.qualcomm.com>
References: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
In-Reply-To: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Daniel Scally <djrscally@gmail.com>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>,
        Len Brown <lenb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-acpi@vger.kernel.org, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org,
        devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2812;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=IWhmsKcvh8BuzZQVsLLZJjEG/Zh55WX8DZJrw0Tnghs=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybcTOi9aewH6s0BrSIjzJEw50nN6NUP39in
 V4Uc8eL6vCJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 w0F0D/wP3RVy3UKUEPSWOdHdnNyUqT35LnKjCWreWPys6c7Vc0F/mqkDvZ6YxzC2wDjGHDVPNWs
 hwL3JwLOMvZxLpDBolkkhl3cKBcmSzXowVwOfxQWueY6mO8HevPWHtR8tLiccG/TXS1pho0TYor
 EcqDr2JRgoeIt8G21++gsYZ6TsC6zE56sIcvyf5Fh9QfPu18Hp422561OOjZujMma0xnvVAt13P
 CvNUFlXzQs31F21RhZLTtmVPZylL4S5mxjUHccEyEysNWrYnRG6ARZEpoC4aJyGBIJGjYnPu9Im
 BcH3HyxxSsKeI+1K1ADxW3unCoWROlLIpWFD9eunUq3fvf5eEPpD5dV5Cppj8Pf94U7lSd9gAOc
 f35vQsY1UrZkTxIiwJE5uigPABh8aIyNpGHMGoXKbRnMdIuqLCDvxHY4A2dWHIepc9vSi6wp7JC
 ZrLWuTR3DQ0pB/ui8LiagDZKG0hKiOtG69/gr5RBRlZeSRfm1JX8S9eqz1lO55lVzRZxE1REqJ5
 hKhQ9xxXzTivsxuaMhSwDk8C4sH/EofndWJaxc/l7g+0H2rnkSjwvoc44ZjZsU8vq/ADjJQK9Tz
 ynPdgKmJ8y1Zoahi5AvcUXfoSYdJgANEdlZYRMJuXYj51iMP1Z350XRPFiZFIjrdNYF57TulvD2
 QeKFWo80UX7DLGA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: Cst0Df5n63GU-9FRfq7lCRD8wNu03mfF
X-Proofpoint-GUID: Cst0Df5n63GU-9FRfq7lCRD8wNu03mfF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX5YHRIXYqXxvM
 nf1OzduQBxVbv1ppa1zkTTEYKB2OMlkWwxu0e0HLDHwRRj/P1c1TxYw6SoQx7FFNp7ji8IZB8iQ
 hCoLckMdylFVfTczERD9DSv1yso1xf5zgkdbq2DWl81lIBco/8muPNLXaqf8pXprBhI4kpEagBJ
 9KKp2XsXxH4JI4NEhZcpiHAu9Pz5oLgkHXYGE5I7znNXm2/yjQcpgINkbKT30xWDOu4yIIOjEw6
 inwSv1w8vZiQc2jE4UM4EJjug2n/MbCNLOunN22XFDJSKxIxThFt1gZNJ8HJ70NEqFOGkwZrNSD
 FdaRkWW1YwEEw3J/CAkE1tFKa/Xbo+jMTyNZUx9pcEs8/sgvScY7o6A/Yqf/mNZ1XpDWNV+6xBE
 Hai0zNsY4yt6dkH372hpSCB96y/n7dgJnqnW1mXVHf2LIxVRGraRTxpybGIaEmgRL1mv1jpse1r
 GV7bU2PSSwIFxP9V4fw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX33Wly69gMbAe
 gKZl5yyoQBvxcjbLggDsjMbZfLiWUufThS0qQcVjZPgMspY+X/ay0XRt3cV4SgWbNxFQEXCuhRO
 Qz1AfDCNKazw99NUYa6Fih+0pPXVQsg=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d8cad cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=SSMJkwzw4Xnz0fcc0q0A:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300058

Provide fwnode_property_count_references() - a new fwnode function that
allows callers to retrieve the number of references in given property.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/base/property.c  | 35 +++++++++++++++++++++++++++++++++++
 include/linux/property.h |  3 +++
 2 files changed, 38 insertions(+)

diff --git a/drivers/base/property.c b/drivers/base/property.c
index 0cffe085648f4317ab491db6fc9ae495d597c474..5576663aa2863779fe6b7e3a80157d2e56c24732 100644
--- a/drivers/base/property.c
+++ b/drivers/base/property.c
@@ -655,6 +655,41 @@ int fwnode_property_match_property_string(const struct fwnode_handle *fwnode,
 }
 EXPORT_SYMBOL_GPL(fwnode_property_match_property_string);
 
+/**
+ * fwnode_property_count_references() - Count the references in a property
+ * @fwnode:	Firmware node where to look for the property
+ * @prop:	The name of the property
+ * @nargs_prop:	The name of the property telling the number of arguments in the
+ *		referred node. NULL if the references have no arguments.
+ *
+ * Empty references count too, so every index in the range [0, count) can be
+ * passed to fwnode_property_get_reference_args(), which may still fail for
+ * empty entries.
+ *
+ * Return: Number of references on success,
+ *	   %-ENOENT if the property was not found,
+ *	   %-EINVAL on parse error.
+ */
+int fwnode_property_count_references(const struct fwnode_handle *fwnode,
+				     const char *prop, const char *nargs_prop)
+{
+	int ret;
+
+	if (IS_ERR_OR_NULL(fwnode))
+		return -ENOENT;
+
+	ret = fwnode_call_int_op(fwnode, count_references, prop, nargs_prop);
+	if (ret >= 0)
+		return ret;
+
+	if (IS_ERR_OR_NULL(fwnode->secondary))
+		return ret;
+
+	return fwnode_call_int_op(fwnode->secondary, count_references, prop,
+				  nargs_prop);
+}
+EXPORT_SYMBOL_GPL(fwnode_property_count_references);
+
 /**
  * fwnode_property_get_reference_args() - Find a reference with arguments
  * @fwnode:	Firmware node where to look for the reference
diff --git a/include/linux/property.h b/include/linux/property.h
index a70f3c4c087dd85390951da950c3632f89c6cfd1..9f0b9aab5920513cd468572fa96dbe3371609591 100644
--- a/include/linux/property.h
+++ b/include/linux/property.h
@@ -137,6 +137,9 @@ int device_property_match_property_string(const struct device *dev,
 	return fwnode_property_match_property_string(dev_fwnode(dev), propname, array, n);
 }
 
+int fwnode_property_count_references(const struct fwnode_handle *fwnode,
+				     const char *prop, const char *nargs_prop);
+
 int fwnode_property_get_reference_args(const struct fwnode_handle *fwnode,
 				       const char *prop, const char *nargs_prop,
 				       unsigned int nargs, unsigned int index,

-- 
2.47.3

