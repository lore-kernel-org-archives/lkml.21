Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050090;
	b=LY4tTpcDAqxfRbQWXrLxfOdoTe4VSvMfPnlxoUn6CWM86kji/jZDqiSRWLctIsfEXGgt
	 TViBenbxSnJOGm+qGUvKjhRYJt2lTG447UD9fB1FlrpdXnajKlaF9OnvY8mpySoFv5cZM
	 tZel1z0R7/5WZBbE7d5GZth69umIu5kgpQXZt5vHP9ROkuoPthhssSrLTjxdBZSf5To4h
	 TQ5eoJbWBFdolgP61MTG88AYpQ3+liYUgguxeJAvDG4VpXfGKoNNi3hUhDbxtyK9t+9nu
	 GbrvaEHQk3VRgAohH2OWM62aqZypwyNXJS4db0TZJSGtBaM6pKkJa6aBpVPRQDn9dQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050090;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=atdlMJC718oiXxOA3shV+YAISfMbUz1k1EO95SNFhwM=;
	b=mPMnKa1qA5/w/Z9gnqCP10+eidjQOS3S/oaUVRMSyrb1W9ei+Dx7M0U1rnsv6CA7C7qb
	 MQPrDdSsF8i4D+G4v1DC+N7saye3t19g45NcxOOAuyw5g3qgV3vVhxXtU/nnl1TYBIDnL
	 H7T46Y5SOLeoXuJFr3MGFSQMJdBa2fD51hJnQ1KYbj2jiUNQykFONbDAUUqEibpa5TaYC
	 3meaz0qqr4od5fUxKBdC9CojHkD1WFCL9RmE3F8PJVd/6L7JZOzD5PR8P7AncAQHjje+6
	 jarw8NEP9tiijWMhHr1lIXwjPXjzqCv11l2Y8zOMy+YhdxTPw8qrgWsSmh/fUvdMihQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K0TD0OFS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NI1cpyWg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34AAE606A6B4
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34AAE606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K0TD0OFS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NI1cpyWg
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8K1f2205610
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	atdlMJC718oiXxOA3shV+YAISfMbUz1k1EO95SNFhwM=; b=K0TD0OFSZIPzL0RQ
	CiSbRjAl3XuQiA75fWYNwtrDXJVt7Z9FKhViDtcs+q1GRws4Tz71vgcIERtZ6lp5
	b4taORMk5hRtloe+1f8Pe/NKIL/9OZ+mMVRi8MmKRRf60SS+b3d/eifj+cdfnT1Y
	gIK6I5T/BXeb2MceCOgL1DR+kLEwrA7XU8lio/jc79IM/myMUZu0EGtTk9BIpUfD
	XnyfNgpLkZEZrFar+mPEu4tuV+wvBjgHwZlKDErsxPchC1j7SMKwT8cfs5EbIY4x
	XxT937EBDyWJf+JL0XKrC4s9pgP+idwD9cShoVU1jI4iw8dvg3CxJuCPDflOk3rP
	1Fo6Qg==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfsqp7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:09 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b50256700cso148698747b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:48:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050089; x=1796654889; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=atdlMJC718oiXxOA3shV+YAISfMbUz1k1EO95SNFhwM=;
        b=NI1cpyWgMhCNnMf7jafATGp9xsI9Oi/f4KS8I7se12JTXaZBADqdQMjg2HUI8Sajec
         zQpl+FiIj8Lgane3UHSYTwPvPRqbnu8hFztF/OW45DtQTNZ2lRNmUHmES4JTE25K7Fmi
         lacw/JEMSNiIRWXCpcAr5apB7YQO/n5bia1n22chaLKPu6dQCODlE+B7QuoyKH1DC8GV
         Mc2plGHVQiDtYzEoaymL7pwArdf55u3iu+LL+VuYM9uj72NfnoI2+9DtFI+nMQYr19fA
         HPPzmTnfcGalw2WLYf/lt28kDf6KwWaRJsYqDpDytncTajNq/jf4XuwdlWJhwUfxUNgT
         TiBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050089; x=1796654889;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=atdlMJC718oiXxOA3shV+YAISfMbUz1k1EO95SNFhwM=;
        b=QM189bqWcusqa+mTMC8KAKNHoDGgVkR4S8sYrzBxZchupri7UVw/fSx7M6h8umMbFj
         6bzVQmnv2zVTyP3JWto5PHzWMmCKbLgE85xp7KWqc43l6O6frChOk5isWyWzoviciLv/
         A8qEUJ8dXFssFLk+ldfu5vhWSS3CA7A1VQIHI2DtZNolD2+eemsYTpU/uuAe6NWiEdj+
         1JItHNqbXyP3GowGrwjoo/XwsGeO6Ul757j9tVRRUvF/Q0ph//Wk5aUKLG6u+OkjMmck
         RWbn86zR/AvvhyL6gT/+QPdG7kZSY6Cg5fTfwQlUwezQXVBNvYCc3KHR/pph1HsJGMMK
         6VCw==
X-Forwarded-Encrypted: i=1; AL+hErEhwwsi2Ajxlbv9yxFcCXqvgJ5S7kcUEheONlmX2Nr5WqPZ6SizIy/T1B/qu9Un5OZTU6Dyy03XmTK0bws=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EVTMWWJiO/eTBRZIZGR53PrUhydZOeOR5oXVigrI/UU0x3OiP
	htlX5xQIVn7oeXMpdgKRp1kIJyjYnG35yd019QQeG6a6ZtjJK30dtyUinxfuO9OC9bWro+eWZeP
	wIt8Y1Kte/2/5nc+s7otaW3mCEcQdcRwd2D6EHNnjNIAS8LLAM8Zu9NjzCQNXA/B3DAc=
X-Gm-Gg: AZFdTZdYtUEu3u2lwH61wpCiJndJdwz9pW0k5WnJpsU1++wtlfdi4VwYTrfAdtnEi8p
	f4zSpT+/pGnGJAIJn4CiFiYYwXP4olxeLQK9KWRx+I0ESycE6e3rQ7csaZgNljqEtY2tVrb/bUT
	iUWQ1aJ58+zRf83SD9nNXovoEAxJbsjsyW8MLM4ceGej3riaDM0BVZR9/77aH+wP/aaxLoJ6Xxz
	an9f+QhVkEjlc3iC6DwtLw94LEzglZtawTYQyGahQlJ/GWzZVKcMYZ07YuUS0J8MCdTZAd/abPn
	BNDzGi4YYNFYVj6pfu62YUt8ddXVLDRdxfdYWWVSJZt8LO3pDHAQKUiGq2L79eyRZXcXPWXWXHm
	c1kUvb1nBvEG1dNuJ0WdX4j8ZYwPpkNxFG01AvmX0Ay5mY9N803+eucz4WUZQXcla2MjFDrz0gL
	KZQB3pgRcQNtWq0Wi2ZvTfoeUD4CKtac3182qdAtzCmjijm5o3+Ze1xmVtbgt2igs=
X-Received: by 2002:a05:690c:c04:b0:8b3:2d65:2c80 with SMTP id 00721157ae682-8b5204f088cmr129364747b3.54.1796050088427;
        Mon, 30 Nov 2026 06:48:08 -0800 (PST)
X-Received: by 2002:a05:690c:c04:b0:8b3:2d65:2c80 with SMTP id 00721157ae682-8b5204f088cmr129364507b3.54.1796050087973;
        Mon, 30 Nov 2026 06:48:07 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:07 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:54 +0100
Subject: [PATCH v5 05/10] of: property: implement the .property_get_names()
 fwnode operation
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
Message-Id: <20261130-fwnode-for-each-prop-v5-5-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2356;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ibw5HEOCbadsSXgAKtwPHfm2q7CZNZDKyndC4A+/hUE=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybzNnr4q8ioWZu7ynS0eaRe3IWpaQFBagy7
 Phe3L/ICimJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 w1n3EACmwryXX69eo/nDUiXkj/18xo1s0EBSo4vEIZXNuMIxhjI4UumKkf9aeVY9Td8aur3QSev
 /QNNo7iQ9iazAQeFbyCe8+G+SU8hzI3EqKUhEceb8vbpoTm1ALH3hRq93xTs9ukG1+TPBhRiMfl
 W+hpI5rXkddmx6JBK2Vo7qGOnuaO2riTN3Un1RbaO8+VMgsPQkcH4iiBIVs0r3VPxIPkNU3xwif
 3reXLNBWbCHPOfdWg6NPwVUra5/D+1fVGFpPtEpRxClBr03oGcaUzGTaFM4mdgrPEeV7SGjvBGB
 wuaoGZmcW3O6PJs8Ro34pKYxs2NVe2JCDxONTOaXqCOWJcljrbi6OJoBA8JVeyFdSFrQXwOnzUO
 Qnw4vlBkzE3bFofJL/I3WQ+SNxwrJf7VnMxhMdAg4XOb/AmA2fxfKtZja+mgZZGvWusNbJXs10z
 Uw4OYBy+/dlIecCEulNCQFmXh5lan3kRnQ3tW1r4zYBPUYU04ZtDjYYc2LdEzpslOM5zJLCtuTN
 KXxepnawrkadja8X9sTVXPtLyL3RYkiUC2wukCAtJQiej7800Ie5JFMGxpx7HBc3EIxrhArESNJ
 pJpOIVhsYx1TV0nSb/ojCc4KClrNI/Pdy4O2E/rhIIqRpIoA9jRUlnbwVaNC0jMV0XrxLPJPkUt
 cmdu8niZujtcTbw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX5PNCbFm3Clc4
 j7maDXl5QKJTDsqsszKHcsJLyEYa4xrEd2H/7R2/5UaRsZQwgf7boIKSqkzwoYelrU/ToVWhDeu
 U0t06VbiHAzn36Suu5D59MIn4w4kQlM=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d8ca9 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=8UjnoXlOBITzfPZmpVgA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-ORIG-GUID: 5ba0UaR3ij6ih78Xar64lbsx4Ie_kN-6
X-Proofpoint-GUID: 5ba0UaR3ij6ih78Xar64lbsx4Ie_kN-6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX+MHBhfBsQceB
 Eui1RdwZNDZEgtqA8usLIp6IWUErgLtzpnIGrjSgPDuNs0aiQgKm6JvHxEHxXQoo6lf+fME4hwA
 rNOf+veE0kcKWlYCwBClQZN8WcNwpLgkfan6Gm19sFx3HqrZ+Ry+k3mhTBedmDGLHlXLXlwDHHI
 R+LUlj3WrNt7rTy+/KbsuVgYO79GJCGEzr462Ky26NQWHC2z3QULwDCMSjc9WT2kIDbti4a7L6V
 mMjtERsdby03yTos9UNBkAV4xeytXB9LYT9E5tZSU9xZ7RixRxCVNvY9NGQyq85hv8LteEBd0Xo
 R+XbAzQnj8GeJ7VsupeRySBgpsDIJcMEvdv3cMXCxw8v1PszP7v6aV3/H/TKIhHAgvemIXjyqTP
 tjYIy893U1VP7xT+pl2CvgkPKHJTq1TTDFSy2mtpe4z2ARNAhNzEO8FpTOf63yRhW4KDRrGR4C1
 Qf7P//he25RMLugZTSA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300058

Implement the property_get_names() callback from the fwnode interface
for OF nodes.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/of/property.c | 37 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index 51db25cbcd4e8bb8c7066ce6223dee8a85e027f6..f8f78b26a4fff30be9a76537161b7ca3792b37c8 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -21,13 +21,14 @@
 
 #define pr_fmt(fmt)	"OF: " fmt
 
+#include <linux/cleanup.h>
 #include <linux/ctype.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/of_device.h>
 #include <linux/of_graph.h>
 #include <linux/of_irq.h>
-#include <linux/string.h>
+#include <linux/string_helpers.h>
 #include <linux/moduleparam.h>
 
 #include "of_private.h"
@@ -1120,6 +1121,39 @@ of_fwnode_property_read_string_array(const struct fwnode_handle *fwnode,
 		of_property_count_strings(node, propname);
 }
 
+static int of_fwnode_property_get_names(const struct fwnode_handle *fwnode,
+					char ***props)
+{
+	const struct device_node *node = to_of_node(fwnode);
+	struct property *prop;
+	int count = 0, i = 0;
+	char **names;
+
+	guard(mutex)(&of_mutex);
+
+	for_each_property_of_node(node, prop)
+		count++;
+
+	if (count == 0)
+		return 0;
+
+	names = kcalloc(count, sizeof(*names), GFP_KERNEL);
+	if (!names)
+		return -ENOMEM;
+
+	for_each_property_of_node(node, prop) {
+		names[i] = kstrdup(prop->name, GFP_KERNEL);
+		if (!names[i]) {
+			kfree_strarray(names, i);
+			return -ENOMEM;
+		}
+		i++;
+	}
+
+	*props = names;
+	return count;
+}
+
 static const char *of_fwnode_get_name(const struct fwnode_handle *fwnode)
 {
 	return kbasename(to_of_node(fwnode)->full_name);
@@ -1737,6 +1771,7 @@ const struct fwnode_operations of_fwnode_ops = {
 	.property_read_bool = of_fwnode_property_read_bool,
 	.property_read_int_array = of_fwnode_property_read_int_array,
 	.property_read_string_array = of_fwnode_property_read_string_array,
+	.property_get_names = of_fwnode_property_get_names,
 	.get_name = of_fwnode_get_name,
 	.get_name_prefix = of_fwnode_get_name_prefix,
 	.get_parent = of_fwnode_get_parent,

-- 
2.47.3

