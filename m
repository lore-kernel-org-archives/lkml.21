Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050093;
	b=jZ3175PTkjBFqIA39YS22bxba1BVA5i2tGnLoJFZQBrQRw/T6eEVOEjFIS2j1mflNzr6
	 DzHtaxoSHbFSQB0K+DgDwgZM7yQrVriNes5FNSpkdqSC81KWCJASjpOc9BXgpQqHp8VF1
	 6sao+mNVTNGTKoBNmfHnlCiHrMWPb0CmCNMt8u32/0iKjVzdZ/PmDKAcjNiAIBWtiXspE
	 +g6RNRW8oY1NlrbIK6oNZmmLJ/3Hb0VU6EZN7pUU8bA93qfTEVCQqb3KYfyY9lxl7wGZ4
	 KCOCKvLMYO9jwy6Y/IG492XEYlEcJiMfoYqdi8NAfA/qwjeduNqYCVWjX8B8FxCjjLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=itd8Y+uchN2HJrYq4RSPlfZt/iDxc9zWsOFSO8a/jcY=;
	b=Mr8dUCHEojootS3o5mgGfo2wyKuSm0e3CjeD4SsuGNtGYQVcVmPFy6+gv3WiSCnza9sj
	 z1cncgrcKN0aTTd4MWBEfabJ2OjUjJrnQwocC7J9/FNGy3MV5zqknRq3zsU0K2vvYwTjl
	 DzPnFNpxQ6Cr0eWFRzKJuH4d9Jg//Q2ea0r6WNA8aXIsZclAjZ4TcW8p1zDaw90OycRKv
	 IjzUdXEfpcBxx17BCwzIcsrPKuubf6czDyKMzkCHXu2b1qKdI/Em5LRdTcfd0Bp7Vt9g/
	 8tdpkm0rbVkFYiN4eIx6kQ6wPlJMLGEhxaQpkceO6EekIz89tCXZ9Tl+Fsi4PNEvO3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="LBjvOAh/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=du2IZNtM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C797606A6A6
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C797606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LBjvOAh/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=du2IZNtM
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD86fT1841603
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	itd8Y+uchN2HJrYq4RSPlfZt/iDxc9zWsOFSO8a/jcY=; b=LBjvOAh/dcOtPpnh
	1ACx31FzuqU4BRHuQBtnTTY5pvZDJq00B3Yt6ywjMOhS+pFVx/S+q4klLIy1B7S+
	ZCO3KsV0jJjgY/H79qFH19i9WO1KItFbqGew/tKUuJcILo65VezzPnFtEqAaYZy4
	QKj1z7LsEH1Up3LZRYtQq33/3nrLoRiGueV9ZDh9P33FT9f03Pxq8PbInJjrfrXn
	SmLxOPZza88hW/7q7IUgf9Ak9QCjiUB8oiWuqDwDmk5PLk1tXfyV84DTuLJrMvCO
	ZU2fen8BhyMbWd3h51ZOMzeCaM1AnehzqorVIlor4njR0LvABk2YRl2O6p8p2wfz
	ovLbxQ==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972ds3qs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:11 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4fc2d32caso144867667b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050091; x=1796654891; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=itd8Y+uchN2HJrYq4RSPlfZt/iDxc9zWsOFSO8a/jcY=;
        b=du2IZNtMJAX82lCbzkBbjEno9JuepPB1vzEFTLcN14tVNV2+Ksa5032jDa8Ki/UUCg
         V4kK2NC2itAOJMSw9HF6cnqHZQz5RpitrXu/XUhpVPuPQFl3opUkcWed0kUB3uNP5LiN
         0+ib4+/Mf+rdc4HLZWKeu0M4xEsg8AQ4bxO2g1G+KESONSGRpTfXV8okDjTC1uve8hsA
         5jGKgOpNsQ6SiFDveG4v/93D1QQBOUA/c3O6Bdc4ri69cdWVGxMC00wP2wPJMltMtpOB
         WbwdVmFsSgG62+lsS6QdvXNM/uE+eW2Sl6nepCU2MUsZlDuvOMN0z/avsK1gS+KlVky0
         YpZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050091; x=1796654891;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=itd8Y+uchN2HJrYq4RSPlfZt/iDxc9zWsOFSO8a/jcY=;
        b=cBRSSg7hM0+gfsK9KgXYb7DxKx925MDThDPbHCUKYizc4+0Co3YjvEJ5Q072/C8KJg
         qD7lYbyRlFSVIGNOd7bv7ztANym/RVxrEXWm9QsSm6RPw3uBdQRpY/GmOsZqRvBK1Lzd
         Wv1fiCncd93whB6HZ3pI2TctS8pIrFIi47DHD6HXl/COedxz851aUl063K6WDJPANs1F
         r/T1m3kf1omXmU5m/tFnOXj4W6XmFF/d05mD8o5Kx6jw+oAEa8b6vsPC9loSohmniqb6
         Db0tomqM3qCUd55baoApJC4cJUJgd/992xuBp4sBKDgmG3I0F60FHf9/6lRUdV3SUaKV
         +L1A==
X-Forwarded-Encrypted: i=1; AL+hErEQmoqEnXBlEM73b3glVvoxWrDvJ33h0VPvaBxo6CRdCEpYKT4/4WNLY8eBnwLBoLRcDie0ilzyjgvzqLc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RQN3s9ypH6nH2pAKb1rrerjb304AxFpP+Sj/7O4EquiRNHNTf
	tXW67xNKdv/4CZwQSF30orQAvbjjLL2oxWRSjNHgFOuR9eWO4gHpmgkZvQif/sDywQfWrIREUrM
	oz8n7hZ+v+Z0ZN7bHRe6x+gN/12Wqxzz9ZwIt8nylbJfzFgD8FhTIir3MYUSoLO0cWAY=
X-Gm-Gg: AZFdTZcUCsNnvTH58RNNYYBhIWc8PM88CxqeGOAHSKoHKepODga+gQPIAp+8vt7pigN
	xHmZzFv1t6GFdhLr4oWYLHVa5F2jvqwF8fsaB/VxOLAPGzHJ8X4T0wNC5ykfpTCWvU+KlxtNsYx
	opqXZGz2kRuKx50UzHUVhF2I5dzk3TeWWTiLpRmkj1ARn2PSPr3UvHL1gh4olDMnUVUkEqaUgtX
	BKcAtaGKOMjT5ejtm+kojeHX9WLn8xzmHaDrnNAI837A4x+Om99anyPGGxvvtF9Gyj+MPrZkcAi
	kumzYktAWWuYBSbsu+OGwfVfzgjhJYS+jue/JHBAu7l3lcEr5bZ3O116noPCPzLR7K4wR3jPqz5
	zvB7aozrGh1hQeKZpYtFOqjXtN9W3bHJTQbZwHdoYpXmr1XsnSFBftrZcwfziLtegWAXU1jkFFB
	5hu9HiCsGcX5hVJyf++/0b2UFs8Ijk1KPKrs3oTs5qDO+DAA/0BFVLEjkDw1aeezs=
X-Received: by 2002:a05:690c:6986:b0:8b0:a30a:7f05 with SMTP id 00721157ae682-8b5204ef015mr128620037b3.84.1796050090517;
        Mon, 30 Nov 2026 06:48:10 -0800 (PST)
X-Received: by 2002:a05:690c:6986:b0:8b0:a30a:7f05 with SMTP id 00721157ae682-8b5204ef015mr128619547b3.84.1796050089899;
        Mon, 30 Nov 2026 06:48:09 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:08 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:55 +0100
Subject: [PATCH v5 06/10] fwnode: define the count_references() fwnode
 operation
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
Message-Id: <20261130-fwnode-for-each-prop-v5-6-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1638;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=uLLErtVyyBCCkNg/MASZUF+mZGiOHH8LUrLC/RKjXs4=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybO+jNymqH48z4XQYfUmMrJKVLriU9ZfZ9z
 6sC9UXVcWyJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 w+v+D/9224gn5P42CAWURgLdRxFkMPxN+iRuD+QwfsxJpd9nQy0HNJm7lG2klzDV5Tc8xUCFNLR
 uJry/GCbsJ46IAv/c3Jnp3RvR4t+MhiC/wEo+jmUGTfhbSKH9KDtZWYcQjuqN3nJ/svhQ/W8YLZ
 4dv3j7HzENbC9gM9lVH+iSriIkRNBa/BmRUsXloGj7aNoB6VCJFGpUBOTlKsipmbd2emgE94+Io
 0SL6dXousODGJIeNmli7ClNiVke1N7/GO6EvQoVYGwhgr9klWa87uv1sA4Hj7QxfRV8MGVKEGuB
 4Qo/zzJL1yWN9NSrfAXfKlLHN5G5PcDlw71s1/YLpcjcVZt6IhYiu9MxpKyBjNCYa3qPkthPx/2
 RxSwHE4uMPcFfoqpZvxh5rM0mg4Zx4S4vD5xO7j+lhvP0a2yyMBic592hM9Skr8nESZW23PQd9S
 haZ2eldAnl+aYqNX4qDA5nwPhogqGxdsZDxipMJeU691EhovsxxvqPn+Sx+Euh+3D+qiBPIiEjS
 bsTWJ9VOwKFh0IcVJCMD9wVB++qONdNm2BHss10iA4HQVIUC7iPF4S47s/o++l9/iVzZCz1+Hgg
 NkhRg1BYptJVGotBKFb8lRp1TmP7JPFrN4my27C04t2R9WEKHXJUu7Mxz9MCylSQP9x+JATZFay
 +I7Et08DbtWtLJw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: 1bP_vYvoxSoLUt0r82JDyd2mCsx85Tov
X-Proofpoint-GUID: 1bP_vYvoxSoLUt0r82JDyd2mCsx85Tov
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX7mrmhPiBWcAC
 WzFOcayyYhIJSunHJpahAyZlOtfQebKR+vrpFJSKbzn2Rb79w2noYS3blNCRjPiaC54cNysxH7P
 sXUfz1+nj8eAe9t5NXPkCljw0/jfG0QWriKQlUQt0HLNmwPYaQKiJIB3SB3QwXIR3WJLuZtEaes
 i84dbZVukFbapQb1zVArQGm65RK1VKSwx3qamRtOdPAewpiJkSontUckMXdOhViUXYVvyySHZ8O
 ppQ5fuqHqdPWwrA+97QSl3x0dWNx0t8Nck9VSlJKTjQ1Hremtcu3hFwt9ukANxzTNMvpn7MmsD5
 8JdSrTmfGQTlQq/LVH3ABZab4yaHNKpcP25gM/uPRmaemotEdfElItv5V8eJUkzr5YEZ9iQUPoR
 3p9cfGUkDMKKUtrDgmVIaVGr5ZP6wjICUKyV0kshv9mVlX8RDZQZCCeToPfhHATpNjBxYRzG3Jo
 kqDog3ppsx1C89CxlyA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX2PcoQXCLP506
 D06B3TwEZgBAwHhskGwWInFZyTZpieXJzZM14IaZZ7FKeXkxNvcBeqtMrDlZxO9Fo4kKBdVmXXx
 d7WIPZejBEamKQO4ti+ortSfbHUx/vo=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d8cab cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=pu8Hlg4PHyDR7New1bsA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300058

Add a new fwnode callback allowing to count all references of given
firmware node.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 include/linux/fwnode.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/include/linux/fwnode.h b/include/linux/fwnode.h
index 2d7e0b9245d445d473c7317bd27058abe5750b40..15acade60564ddb5f5a48f2235b626466d77dbdf 100644
--- a/include/linux/fwnode.h
+++ b/include/linux/fwnode.h
@@ -137,6 +137,10 @@ struct fwnode_reference_args {
  * @get_parent: Return the parent of an fwnode.
  * @get_next_child_node: Return the next child node in an iteration.
  * @get_named_child_node: Return a child node with a given name.
+ * @count_references: Return the number of references in a property, including
+ *		      empty ones. @nargs_prop names the property in the
+ *		      referenced node holding the number of arguments, if NULL
+ *		      the references have no arguments.
  * @get_reference_args: Return a reference pointed to by a property, with args
  * @graph_get_next_endpoint: Return an endpoint node in an iteration.
  * @graph_get_remote_endpoint: Return the remote endpoint node of a local
@@ -180,6 +184,8 @@ struct fwnode_operations {
 	struct fwnode_handle *
 	(*get_named_child_node)(const struct fwnode_handle *fwnode,
 				const char *name);
+	int (*count_references)(const struct fwnode_handle *fwnode,
+				const char *prop, const char *nargs_prop);
 	int (*get_reference_args)(const struct fwnode_handle *fwnode,
 				  const char *prop, const char *nargs_prop,
 				  unsigned int nargs, unsigned int index,

-- 
2.47.3

