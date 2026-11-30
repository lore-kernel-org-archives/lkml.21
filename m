Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050096;
	b=pKjbVV+TmJM+Il3+aQ75cyHB3CrnMBK9kOTj6vRjwjPvvckQw68qxRhUvFlx3opDryhf
	 h6XRTPaR7Bqxl/GSsyUA3EQLURgeTTyJqOw+D/mxpITn6llyWoJty6PNCDWt4ePlFCpYS
	 S/+APfxuQCV6k3xt6Y99veqxLrHwdZQpq30aq7UdZtfiNftFM9rCW/7EKc7g/lK39bJl4
	 aCoL0W6OnMvmO9IOpwD1Vb7BpMI5/fq3uxETOh96WsChbfXoYWJUizOdSVSUVEAtOh338
	 IikLc7qU8cb2+F/0daCsebDHGtLlc5pes1ixZZVakd7Ys4fgEmvTm/ww/qDN9dqvk3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050096;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tCACd/OnxUAmSxwTT9PSa+fSlnUAIqbQT4pmivwvUjg=;
	b=OrMY02qkGhLXiNmyJt4bbbQEY5LIB5riI585JRseK0iGp7C+Azwq+jvDcU52mDmHfadW
	 v+X8K5FfqGM1D9FBBvZzC52P/Zsx7eCWHQlt7VNH0DtROfQ+HF02lh8m3k0RfO3w3WU/H
	 dRjYLkQoxIdujCjmJItTXEag/mpGEky7ZB8Ex15c4KmKvQnwEsIlszgvNtn6MB+FPCkmm
	 F93ACK9hGNDa3Tmpww0uRr2TxsRpWEsB6ckBNq2B1FlzSNWG2Mlo0xswvxYksRjwcWsyY
	 26nJKYeIuJ1yF/n4UvxGonvs0HNph+h0acPgd47Qw5dTymbGKmj704jgIsm62AP1q6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aD2sv2Ga;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kG22P2HE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26432606A6B7
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26432606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aD2sv2Ga;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kG22P2HE
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD85ip1841585
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tCACd/OnxUAmSxwTT9PSa+fSlnUAIqbQT4pmivwvUjg=; b=aD2sv2Ga4qym0sn0
	pnUMEGHlmGZuvasEgTIGPIFbXmq84bNyjVf2bamglAwMIpp4pf2rw8NuYrGaAIQU
	6LSKvRgVchNYnGOA1LItHjNrBUON3KbGajo7uOyg+n96ipSKI0CJPqrFX0JIqyRL
	RYueAIl8jPZsGzpJe0n0yLojzSHsQMmh4fGNLWnjgAiI1O1igCtz9y0m5bF/s1z4
	BHwXjVVqvqA97OsblOKiEU4ttF7zYDstJLThuekfgheybizzSlUGJ7Gteb7Ceusd
	Dlj/9AWFdPvEnGXCsf0eYuSl7LH+sqPkwyVyOm9n/oReU45n05AO8FB01dXRFhKi
	L58OKg==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972ds3r4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:15 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b51464f007so127179827b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050095; x=1796654895; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tCACd/OnxUAmSxwTT9PSa+fSlnUAIqbQT4pmivwvUjg=;
        b=kG22P2HEjo1EdPjbkMGjl8peLu0V+jfSJs2AdKV5o2oIrgiO8Il5vsDIf7abb+Jl0p
         J2NH2hWONZ8D+svwEntsUdr7mp0qBZMPuMCV8anOAJiGXehXqLzMXqqWoze8MRa/UcMt
         rdcnfJPOjcau7qyVsnfPs1kOSFFg8uX4AP+TqxOo4KL5b4F1I8siCK/mUoffbptXcoI3
         evWz+mWhSalcGPPT4cDgVwPp+NrAO5ZNxUakXsYfsiGs9WLx5o4huzSb8V65Ad0xaR1d
         bgvV0Pe+QvUQC4dKEjMNYUIQVoHf9PfnJCST0NSSHmou4m7NJbw3ynMj0PYJBHBW94vS
         Olkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050095; x=1796654895;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tCACd/OnxUAmSxwTT9PSa+fSlnUAIqbQT4pmivwvUjg=;
        b=wHDepYOf3dXkq9DQebChdEx0symLAz2WkvP97CTMfu6mchT3M6g2CJ+cr3RTFqsCgv
         mbYzSTmXL+vmMaMiAys9zHQshT0HV2ypk55TSlnaR7h/d3dRw1eQ9DjVWVRMLuGr6lR+
         7Ogv/5IJbqNs9bUNKKpc6AfL7HvQHMw3Lh2ixAWef413WT4B6/5qPokNoAOa9RY2rStz
         1y90to3MAELnQiEKLqLmPzavnvDJsPe5yjMlyGq9wAWTFuXzAW0DrLHJJKVPyRfVTQpS
         inj82xWNpQyK8N8mQx1/bfhPTtq05Hc1EoIuXQ43IdfvnOgMdZK/SQBJohxP1EWqi0bb
         pyoA==
X-Forwarded-Encrypted: i=1; AL+hErH1hVNw0b4rBvNU9qdVVQrhlo1jdo/48rfJomQtsRm+P+0JqvCz1JNLCj669zVASIaPgvyGeuxMSwmtAfM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tPhNFzhEXay6FLVzVZDYMiXXLo+LhClDA1pT9/hnVhmEB/hTL
	yw9lFGyKDpF4/h0dik3BaFUg0hJ1CUw2Dm4iZWlB4tWjejK2vARwEX0VpABjVC+QUcBfWS9CHq7
	JPvJvrOodAfHW45A69A9HBZRYXn3vfD7ZGffeT5DH4wW6olPOFu2rcEBzuxQ+CR2SXFE=
X-Gm-Gg: AZFdTZfxTnw76gG+Xi5CmVyep9/cryM9x38p0Wh9spwWWIZO2q13gz/hEDYT5p8YCMJ
	mAS1yQacWOiEoWCr5wYXOXtWgFfQqzsS4uJDWzxZb3jKb6Cyqz3LKOMdcEhgfv+zPS2D3U6/Dgb
	h5JuRRR+AOLq1KXll/EoRSeW/n4iytHvSa8CkLMParI04zj7X3C1ZoksuubyKMlOdl96hCxEQEP
	X506jsW9RVF7Bl6mAZsawZ9dkIBEevY9o/JRJhs9dF6mHN2W26gMCtxNvrGlU7GplWn6hzTAPen
	cig/z0h/3SnwEI2dVSDHZnWSAKHGbsyv4NNH44WNYS3k0TjpiNWwNVbg4cjavY3srPgWEdTxn4K
	V+sJ4Mij7wL9PLDlFWkOGI953RoqJjjHUJ9Ftsx85rZfbZemoxDYhSPZzXD+b+fxvW5tuZg7Q2L
	LY8VA5XYVbedfBn+9/RJbrF/ykvkjdovMl5ShgXEsYz2yGfMGOWsp4B86aTSGS1UQ=
X-Received: by 2002:a05:690c:442:b0:8b3:47ec:b206 with SMTP id 00721157ae682-8b520475ec7mr114225477b3.32.1796050094691;
        Mon, 30 Nov 2026 06:48:14 -0800 (PST)
X-Received: by 2002:a05:690c:442:b0:8b3:47ec:b206 with SMTP id 00721157ae682-8b520475ec7mr114225167b3.32.1796050094102;
        Mon, 30 Nov 2026 06:48:14 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:13 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:57 +0100
Subject: [PATCH v5 08/10] of: property: implement the count_references()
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
Message-Id: <20261130-fwnode-for-each-prop-v5-8-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1493;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=QGBZOXATPzvogQv8bRz5+cU8OtQXrKU5O2GztNywlBY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybC7QPgCL4ypZjcru2Zp1HicWYAymxhQVlo
 ryMdO3Zc+CJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 w+GvEACmqBibZJ4wWzbGz4YmShn6SyD7sGuC7vXXA3w9rAxmmp4ljgRQFzOLF/405YRmhGhNg2U
 P1GImMeUZBaG4ZjHHR+IQhrRNQhtVuKKTuOEeUpvRPGUsChs641MXXhaTuwAIAgL5uKZPln266C
 WdI6djmlaHsrQCjtgLCClhmTCu3ZYm82GORKZ1i4YCdlOFlTNdbCMM2nVy7ZSlGbBZz1OBAi8gC
 coVjIQ3F0sG0f/CMVWstB5oxbRdCQGFCIWdzxKhcHxucAuuV6Eit9DCRtUZzNm/oOHSq1wnYc2M
 BiA17tlOfnYAUCkFCM5mBr2FhoPKVo5gsyKDTNfD+9bFl/6hAthnTHF6fUtv3LDyrLWyWNITfgi
 fNAvYqK03+DDvw+WJlNPkW23d/LSp/kYpENIHeFAPDsaI6FOzK8sJLOcAB1epyqFxdb2iiJswB5
 SJWXQps9GDlFAGUXPXKWcCqEc4eniWjXexUYRoLOAZnORvdT5k13cmQaxIMbnUWX2nDXair7XKr
 OXP3QvdcJc4hvtdhApHKy4W/+2w+3TCVO4wX4HrvyidABV8KyiG1NBFCFYxi/7jy4lUTKjXp8+z
 UM4yARaEKpWM2AF7U2y+uxbOPwPfwkvQhtepNaXdBAAX0NsrbGg0GpsTdXx39zzE3Mk8+Br/JSQ
 lSoaP9z1X8a6aEw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: ezmH38WjbzwBnou-OWBAgwOKA3ojzJ6j
X-Proofpoint-GUID: ezmH38WjbzwBnou-OWBAgwOKA3ojzJ6j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX+KyuUUHM0ZVo
 hP7eSuxS6Arj/lsO0RmeduDAcAFFFPqPCzZLeVKqnPoJ/SLKhZK+YNrtoJexhOOONXhvWn6pkSJ
 jr3RfIM+5tuzOLR3kkbn7ZnKa+oMazQIWLq5fHu2yiH1GitviAnpb0e/XsE3IPQq+q0yxI1nDGf
 LPqXcAIavLbn4s8wV8pjFOQIMz0KENUBoXYMwnVRMx6Zq+rnyHRp/5Bn2a8tGxGwtaxKrzBumY2
 xlELHlPX+LvPZdh/zeX7kW7YCILCpoAVvLC5gYuKjaSvJMmN/Gj2IjSRE4t8ogj8LDS/PnAC2vF
 e+WFPOX7FFlcgVimOCX4C6eRmBezvjCwaePFlAJ/fbkW9dbhKZwuU6MjmznVBcekot/wBW0aKDj
 FD5YKoJQD/Nrqt5vkH0zyQvUidnucl498wtVx3UkXdPybp1hk8QHBVgfeIlLLw7fdNJyIGy93Ra
 HA48VSaEUnIRSaVhCOA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX6RsPZycOG3RY
 x1Fv5ZUXsf37or5OsBDBAB9HvKpK4F4Mk/4vJKlVFX9qmIZBS94vvwqsp95wzERa2z+1dC4shLJ
 QumIg28IgzEmqD/3EXDdhim4dHuSiB8=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d8caf cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=zSBz9IY8uK3Zdpgw7pcA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300058

Implement the property_count_references() fwnode operation for OF nodes
by wrapping the existing of_count_phandle_with_args().

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/of/property.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index f8f78b26a4fff30be9a76537161b7ca3792b37c8..2ac978fa92d19c6768c6cfc846122af4d80b685a 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1236,6 +1236,12 @@ of_fwnode_get_reference_args(const struct fwnode_handle *fwnode,
 	return 0;
 }
 
+static int of_fwnode_count_references(const struct fwnode_handle *fwnode,
+				      const char *prop, const char *nargs_prop)
+{
+	return of_count_phandle_with_args(to_of_node(fwnode), prop, nargs_prop);
+}
+
 static struct fwnode_handle *
 of_fwnode_graph_get_next_endpoint(const struct fwnode_handle *fwnode,
 				  struct fwnode_handle *prev)
@@ -1777,6 +1783,7 @@ const struct fwnode_operations of_fwnode_ops = {
 	.get_parent = of_fwnode_get_parent,
 	.get_next_child_node = of_fwnode_get_next_child_node,
 	.get_named_child_node = of_fwnode_get_named_child_node,
+	.count_references = of_fwnode_count_references,
 	.get_reference_args = of_fwnode_get_reference_args,
 	.graph_get_next_endpoint = of_fwnode_graph_get_next_endpoint,
 	.graph_get_remote_endpoint = of_fwnode_graph_get_remote_endpoint,

-- 
2.47.3

