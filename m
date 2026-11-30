Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050087;
	b=kE9DWJvjI5CbZmtbH8226czDkgWeXYnyFJ6hbVPstSU9kDiAR1OwFf7iMnmHVX3GzQ0t
	 dW3Z6Jv20hSYIziUG7DcYkkYmyL+2ahRT8ls13T7jlKFzagVg//GltZjpBSdECP6YTfFy
	 zlXCHNeoQvxDy03YCmej1nzDsky6zdNtxYt3NL+eX9PGvtRGeR3gTrI8dQJLIkCeAqovs
	 KUImAoggitIvqwc9GFyiUFm39fL5if4DFUk1Pt/ergH8t+TfOjrzMqVH1TL6bWFtgM4fn
	 hnpr++v69q3TxBht6WCyP9A2dxfayYJrrydvdAOWNAoYhAeSUfDUJL9bQe65jxl+ZOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050087;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pxZg8c2Cz//qVnbPlOJ1FgV+cIcIhYnMUtcgwkzh4NI=;
	b=BVqD6kTxbLy9KoR7CoiY7Isc0D4yVB8cANlHcyQ04o5o0HGNbehzM3NTWPNDZEMOg/ei
	 PH8hf6xqnS5HbwFDmyMKhxxSWEpIHHzTO52nSYlBhrhyiyAVJNWFk2JufZ7qyIRZARK+E
	 RBY4yZF7JKc2Nh1UTyRNsPaqle9DLSz4b293UxOTWDoiYhKU+anQeOcrJBWFep0lE475m
	 /nT3I+ASWMI1m0DgnrZidHaw9x7GeMQ6otmSSughNoCRjvQC0AOkaB17ISRazeHnkxQk3
	 6wku+vUMhq/P10DNJG9Nb17riADPO/Tmc3EUXBbnVSpJWnElAoImkDhajvaQO53z/kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WUK5P5y3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cL/Y4MMA";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E6D606A6A4
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9E6D606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WUK5P5y3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cL/Y4MMA
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8IPf2205605
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pxZg8c2Cz//qVnbPlOJ1FgV+cIcIhYnMUtcgwkzh4NI=; b=WUK5P5y3RR+hjCfb
	4vxMjJx54gw9PjvWh1yNPZYzs+0D6n4FmdVxIpXSOPHT1zhhXtE8QEgm/ZENAAKa
	+euoYrB0PMyWPtvAlB83Xv3DNiPKCpxw2gDrYe6+DKys3qAqGiWZ7CR/xVSpxUcV
	+w8vgVRtPbT7UsgOxLITyloefapM/DF8cl+ZkjRzLmkOcR+kcGmVweWapP7YpfLP
	GNCtck8+jN4aGfsRRNqHJ07+4g1p2GCj1LshjzgUep8+jai7vrpoJci2q2jONJWO
	wf+UwwbzqIOD337NmY9/SI+MKVlWwkvda6dqSOhmZJXy1S3m9NqBv1TVhYjlEvxM
	TP2fag==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfsqnk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:06 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b50256700cso148697557b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050085; x=1796654885; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pxZg8c2Cz//qVnbPlOJ1FgV+cIcIhYnMUtcgwkzh4NI=;
        b=cL/Y4MMAYBOJ5cREmLunBHN7Xh2eu/NgP70P66Vzi6metmZVXKSicRi7NhOC7GqH9J
         WDmz3k4MMhCP5C/vlYz6TLFTqyuO8dnsHOrywc4Al42dQAOgRh2g3R9TmkV9MImJZkm3
         F5JNZAbDrydP4y4ZwLg2gJF9y8f/VittTI2Tpkrw36jmJacECobuTla8p8Z1Jxy3vqsY
         oWskMYTH4HzOSkBmat5lQVIKrQDMwVyO8Fyashn9PPwGx1Xjfx/J8Si6brSfdkv662a3
         xILrvB/587pkmnIHq9z3U24nvMbbod4LCJJslK5pZFv/dl9Lccmgrzlpt0aHYpBwisnR
         tRcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050085; x=1796654885;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pxZg8c2Cz//qVnbPlOJ1FgV+cIcIhYnMUtcgwkzh4NI=;
        b=Q3EuV8sRl2qzJELVWcMY7jzbmzdmlJmyQdIfYHBA7AD6ICJMOTxUH8OF6KJb3DQ0n2
         ZxxasTZYib7MpFDKZANqn+iQbZ9H60E+5JfZ45amvunO4fhV0xvMcX3vVR0rxswqMoCO
         sBrZO8qAe3ouNokUi7SXhsZ37YvB2qe9XxiE6ubu/OMOwjflwfx4SdaQpKUF+sC5N1n6
         wwIjnN3lXr4utNo39EpS/4CMEQcLhPG88HiS/VksFElUbpXNO3X6os5kIXC3JRP3qf9P
         3bi4PCDsR6wfCQYithC9HEDcnHZFmtJIh9FkRpmSZdgcSvuE7ysiUl3WrFmQadxUdhvj
         SsoQ==
X-Forwarded-Encrypted: i=1; AL+hErHRDq+lAOvGK1lIGHz8yNLOb9Gq7XFIE8i8hvFNJaU1N55gN8A1MBisjLoNTLDifPFSvL3i2dZwplzLwU8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sZpo/qRg7gKIDeCJJQH+mRrKNq/AQ5sUR701Q219uJkOQyAyw
	Y9DolOYZIjoK/wMuKXHcVuADXrfpNum8T+mOPPS3l0E0G9WtRMQd7vfFdxCC+rwoPKcXZtrznoE
	bchsq3LGdpQlEAxjfdPbc6Jfy6Pkpg4gWt+wK74Yw//8U+k768kDqFdIVo1qhlh0WUrc=
X-Gm-Gg: AZFdTZehXDGJl1zrCsNo2nIr8+7oLWI2AFBCANysKyY2+jfR5eOD4JWxShXzoj5mZDt
	Pkul8evFw98QTn+0tsBrCY67A68ycJOiy4k2p88aWX+StLuKPTFrKFNGx5GGPomATtr9ey9bxfJ
	hH43Yc/+wEFdiPwl188Z4Wkv80/0TgWruuRnJKT0XWPmWl9OEZbPZ5kKbZ0JSOgWIpvwMWDCWB8
	AogPMxgS8EJspXuQfrmzPIAa0ePksYhdTth5aBP3lhMpc+5l+5OsSDvSTx+4+mkkGwFLkJ/TIbQ
	j1JXDh1uPajXFaw+C7+Lmi2Dg+CIh/SW67L9dEFC3hjtV0d+ESjKiWYu6QiSywvuYJrTcAN2+TL
	RSD8dSRyfZI2acaOiLlM6y9Fg45LBwLOSxPCy/ZkTtdAUAPhc1Ky4I5MqAaMDmH9/giLgXTHQG6
	MSojVlo1F2pRk3QYZHN374tuBacs2C8Wr5I8TFGqSHHoS5pJ7o0LfAdIzTEaY80eE=
X-Received: by 2002:a05:690c:45c2:b0:8b0:a252:77c6 with SMTP id 00721157ae682-8b52042b76fmr97408827b3.19.1796050084789;
        Mon, 30 Nov 2026 06:48:04 -0800 (PST)
X-Received: by 2002:a05:690c:45c2:b0:8b0:a252:77c6 with SMTP id 00721157ae682-8b52042b76fmr97408427b3.19.1796050084335;
        Mon, 30 Nov 2026 06:48:04 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:03 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:52 +0100
Subject: [PATCH v5 03/10] fwnode: define the property_get_names() operation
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
Message-Id: <20261130-fwnode-for-each-prop-v5-3-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1855;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=vlyXEW90tuaHwDARKd4JGB2+R0K81QD4UYSlZBasTXQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybmt24zafbfGBA9cyRmsI/g1eVnCV6d41N6
 Yqd3flNpIGJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 w7OzEACbIoDIsBnEiu+KdJj4FEQyvJjau9b/BnkR/kSJSvTun8enPoADQuYVEeZPlmjQVTQoiog
 H53hujtn/6nrfPcvj1hVJSIhlHOU2pnEp0Tp/wwaS+ZHVMrDaXQ4k57oMwzlhf1MV9ROMjIukjG
 ZdD2+xV8A88edlKjo+acTAXIiypYrFkc67HH/0edo4EqARegpdQLOlmOLgoa3mNqvevm+kNDjts
 GMoCDHMGd/XHI4bXUhz99sAqTO9myHp7gb7Kc+iODtxQEkFQpIVO1+db0N6BhPsGAnuZttgvGFD
 ByWtXHnOrWkKPpnzcZRKUlai37UTSnxNgQPSTFh3Ncl+HPq+++pz7c+SMflyZ4JpoXSL1exuh06
 xvVuohtLub+Nx00hJ7uTdlvz1EQhO/xEeAoMA8KexGKsj4lKeSqXu7YFfSYc2kBWdoJrqvsPbHh
 Mq8NMVCcFA8CBr7rVVW3dCD7FLRMwXQNcWquP1j6g4Q5b4hUVOK1bOZmSbiEmFxjhVO1vFaIfYm
 bpKnLYNQHqndMtdqSg0RUp5jLlJRz/6ANI3E+oiTozniSNaZzkeqoTd87wqIBDMo1V4n5cVS2jL
 zHEPOIl4LyZGXc7eoE/5AdEv1jk2VTXtoS2QNaJw2Bl83rgBMy6wt4V1+WG9iYfBOetDJ24VXdu
 w58+LOeFT9XpwVg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfXwlwcGlBbcNo5
 vfklbJ9DfC1L51+AodDq495LGbJZisQg53Fvi859mF7FVwSy1+TPQVVMLn201xXiq/rtbWOcfg8
 QlCYHfQzH4UzPKVcQBWHI6nsjKA4NVY=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d8ca6 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=jHVjgif8OWDE08c-SeEA:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-ORIG-GUID: OI7kiYG1E-ODyHnpEaw-GYd-9NCI1tB-
X-Proofpoint-GUID: OI7kiYG1E-ODyHnpEaw-GYd-9NCI1tB-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX6Qc4cBFmb5vg
 o8t9jR4Sav7HABendmz8vKxiT3/O2LM2oEK7k1Fn18thiEpAOYLQGIKHTY7V06UR1a2qRQneR7i
 AoNXkcwVzsvWO4bbYrttJG+WzIiUdSwknU+F/4LbLYJvkkI4DZobelvosNyA2dC397rYKhA/IeR
 D6POoXK4dP3VyT32mWf/tBS0ZSJJ8l0adPEpYEz/M9U6kHgXe0X27494qMbjIkkkZ11O9etuyHH
 V7a9PEUGNHwGiFg6zl8qFGSxmgk4N1JlbnvPz0/VAT9ycLSIYZPMG1utVQ4iOPd4Kkd/sdwb5II
 iyfUOVavARmnachfLGf8E95t7H90YQ3n6RKZa5z5jQdhKnbsU5dG/Iveg4rZM9IY3twRsSJkGyp
 ILrDHT8XhGQmb34OlwowO+4d3/8MaTLSGJNId+0rrLQPLKgl6cPeOJN69isDuHSv/Nlk259rbrZ
 wUZjOcO4vjqPZN3twmg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300058

Define a new fwnode operation allowing to retrieve the list of all
properties of given firmware node in a dynamically allocated array of
strings.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 include/linux/fwnode.h | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/include/linux/fwnode.h b/include/linux/fwnode.h
index a9dcaf7e70765637a0c33af2ae0ac541e15752ad..2d7e0b9245d445d473c7317bd27058abe5750b40 100644
--- a/include/linux/fwnode.h
+++ b/include/linux/fwnode.h
@@ -125,6 +125,13 @@ struct fwnode_reference_args {
  *			     success, a negative error code otherwise.
  * @property_read_string_array: Read an array of string properties. Return zero
  *				on success, a negative error code otherwise.
+ * @property_get_names: Retrieve the list of all properties of this firmware
+ *			node. On success: returns the number of properties and
+ *			sets *props to an array of NULL-terminated strings that
+ *			must be freed by the user with kfree_strarray(). If
+ *			there are no properties, 0 is returned and the props
+ *			pointer is not changed. Returns negative error number on
+ *			failure.
  * @get_name: Return the name of an fwnode.
  * @get_name_prefix: Get a prefix for a node (for printing purposes).
  * @get_parent: Return the parent of an fwnode.
@@ -162,6 +169,8 @@ struct fwnode_operations {
 	(*property_read_string_array)(const struct fwnode_handle *fwnode_handle,
 				      const char *propname, const char **val,
 				      size_t nval);
+	int (*property_get_names)(const struct fwnode_handle *fwnode,
+				  char ***props);
 	const char *(*get_name)(const struct fwnode_handle *fwnode);
 	const char *(*get_name_prefix)(const struct fwnode_handle *fwnode);
 	struct fwnode_handle *(*get_parent)(const struct fwnode_handle *fwnode);

-- 
2.47.3

