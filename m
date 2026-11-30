Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050083;
	b=PVjSv4V5KA+qfJeiB3mVnVXa+Kfp1x8rJc+1dt/1dnCK4zRglQKKgwTcGDaOnVfFq/UU
	 suZ2Yc8/KglU1d9QeNLs8M5QdUr/anbT5sQ6onweTOra4rN7cQSQWMEpWoiDIfLoB70x9
	 nK3s6wwmH4i1GsHSNlBgiG5qumrZ+J/dJLxXIstnpjdqNhBM0An4s3GHY9JhgjHIOz7Ap
	 dM3jRyc519fDcTf0qlSDbFnYL2MPM2CXUaJBFaNeix9Y5zLB7XTtmcK22hrFUlu31Z6p0
	 S/c4dVqQ49nPMUk2EKhkNgcNtR6gBvcMnS2T6oSrCcARbPXMz36ywwSMPRwkpHa+HHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050083;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=05HkMf4ygIqtlQzRN7ZbpqVF0GJOazAPdTl6j41Coks=;
	b=ZLbZGmD5MbInuaSHKqOhvSxrcpxEvgqWmh0x3o/LZI4f+jPRAQoLgQF6aR/lF/xc699A
	 wHNZQWrg9g7J5bF7g+kABn9EStuEeFubk+v9wuY2UiVe5A31BSkuS5ED/vL8l4OTEVbLi
	 k3MYW3iGIC22b/z0ZlfUl2s3T64UN86fdH7Hp9CbQm20ZmNIMoPGAEsQin/tPhaNvGX9x
	 nUqRld9A/qVMmd0uLnNDCz7TvRq3WvHRV6U7DgtG+fHHS0RkLp/b4g1n+ZyWpu57qVNZn
	 jqY3+QEFaQRuLJBfz+HUxMad559ZZbPVIelyvzVOjgbnb1BN/MyB+cYRuW3PumNjUjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mdVjA1mV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KkW6Y0aA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A881C606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A881C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mdVjA1mV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KkW6Y0aA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8C7f3703682
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	05HkMf4ygIqtlQzRN7ZbpqVF0GJOazAPdTl6j41Coks=; b=mdVjA1mVWz5gSYZ7
	14ZpNjMuQ7c2tFJk1mrT/HRrPnryt1PLaXcqX513hh/emT0s6RedjJEpdQ7bc+Qb
	WtgjmZSq1MiY7OwGC+TedIBitCgvXs+gBAAPS3mXSCv2nEd/BaHYWyYW9sv8+I23
	OpTV1zxwkxX865iiI52cZw16DwaXr+DXc5dG3LtUoI/SSaIqjdsOEWYhp8sp6vHC
	Hfiwizot5qcBacgA9qchvcPn4ZrAFC9DmZjcNl+ypMPzjXzOkGCvAs6FQfo6k0/K
	0bKAUtm9vXDq6R5RVf11oOMVC4RbhTDzn/QsPv8YvBsgbvBI6CT82X+zJJPENSfb
	7QXPNg==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyguq3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:02 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b4d9d2e261so155263937b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050081; x=1796654881; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=05HkMf4ygIqtlQzRN7ZbpqVF0GJOazAPdTl6j41Coks=;
        b=KkW6Y0aAPl/yJGHgAd0rPx6D8Knk4FNt0yMAhaC7iVb+E5qe6rI594k2BrYluNjA2d
         P9NyDS05wBvau6AcjqmL6mAmV17QW36Qx/q2HylVZTiSShEVBncFj5N43VjU24uFf/UX
         VZV4zl0LyRyP4lCOvUK7su2VyizhS+ZkFnzvf6BC0CSo9wfKLdA91LpDm309hCgwpucw
         Frw9BYXJtxH1AEN13hm9UAr6eGPYx3ngKIIIOyVVra8LSnew8cLffz7tryJfnO7mmXi3
         57XBGPyBP/L+cE6XrZMd8cHDgnDfukRXDtV59El2KJgqwQmyO+Aq0HtU2omfdkvEEwGu
         ljGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050081; x=1796654881;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=05HkMf4ygIqtlQzRN7ZbpqVF0GJOazAPdTl6j41Coks=;
        b=MS3QmvWc5X5ogwfe0whposzq/AGCwWQFS3oyMkxmyg1gbr1ZPWflmR9KIEX2jBTh6Y
         soOj0QkxHn06vFifvvhnlzsNUlfJW+YO4RtDG/QHsqnEBhyKfv0k65qwkRdkax1mtXyz
         EnI3y0nGkMAee+JrgAg/cuOLgOMwkvIoUSWhqtAqQxuckwzDdG9Ly5HHZuJ0nK8kzTH8
         EIDrgyT1YCadNfeca2kd7Rx/QHkd1q/faqLAIn+bIcYw2sqbpfqsnv8FcqWWRBgbqGKU
         cLkfEijrvNiZ+vtq5jcDPaJC54FLzlrbBYwr0xdC/B0lF5oGUMefsiskbWDpueCXODQC
         u5AA==
X-Forwarded-Encrypted: i=1; AL+hErEemNa01FQb+cqG1rW8GXeJjfXc49gUYPULUxyZKxJJAzk/lGg/i9eTbHhUrx3rgyR4c7VQXvFXDEG3J8I=@vger.kernel.org
X-Gm-Message-State: APuU4Z/56BR3TfoqmIvtSQhec6Kv+KkLhnodvnbSwmJxQQ15M5QhRLU9
	6O3B+iTPYStwo+Ue4gthrSNha/xBH3jN4WTzAl1s0BxMZkigb0JL6ckORT9yy6vCd3cmBDBX6L5
	BT3RrGxuO72OaG2j8gR0WYC1zLZPhoJqLdDJRLqPgrmeR2Rc3qEiMoP6ebRdluuETa5o=
X-Gm-Gg: AZFdTZeQAzdi2XMr5gCMetG25sq54Wla03Z65X15wMu4AKSmn0Ql+sbLcG/YFQ5YM5C
	psW5f1J5zfWJhCZO041lu1bbz4DXec6pDjxkeBi/fRaiGDGtzZj3FWuIsp92E2lNvNObzzIi8WD
	vexAKs/FYY0/pqd7B9FazvNlHZBLkaF9vaE9TTzQe7SN3Cl7qiPI61ISNMg+nKMgzaVZTXLjDn5
	LIR8kjYFcKLVIFiv4i5tHOWHox6vyuShcN2MGcwl6EFZoU6uJ8HDWrESo+GbLRbXJLldaRT3ClH
	pRa2trm7+d4G5qn4Pcgja1KBUcxohcwzOrK897ltko6eAtxO3eqH0r/nRGkLT5FFDVXu9eQA2zD
	46UFuFYXTQxvRlP7e2G6irojyGs4Psty7j94JcIJLNyv8qXc3qwH/WEnh4N2qXPu1SS/mfuEmpy
	zavoAtq0HcoxPwi9Crg+1Yhk/RrKdg2PqxZeBYjbV9oMUnzr6fUbDrIp7Zorw2vaE=
X-Received: by 2002:a05:690c:9b01:b0:8a7:6a41:12db with SMTP id 00721157ae682-8b52032b320mr127457897b3.7.1796050080961;
        Mon, 30 Nov 2026 06:48:00 -0800 (PST)
X-Received: by 2002:a05:690c:9b01:b0:8a7:6a41:12db with SMTP id 00721157ae682-8b52032b320mr127457657b3.7.1796050080595;
        Mon, 30 Nov 2026 06:48:00 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.47.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:47:59 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:50 +0100
Subject: [PATCH v5 01/10] lib: string_helpers: export and rename struct
 strarray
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
Message-Id: <20261130-fwnode-for-each-prop-v5-1-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1964;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=hYScHpsRvvGBrMd1w71TLaQh4T+I7gIpjdQzKJBQdf0=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYyasuiURyDM+ZI1JDwOGfRVdbOmdki4oLood
 hW/Ztce5TeJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmgAKCRAFnS7L/zaE
 w3+wEACjWNZtmZ253+H/f+lXCqFwcXwsX2aLWHyDhflcZwJI76A+hyHi/QhPkKvYXqqUrORsFge
 Pc5ORQaXu9GP8KN8i1lpM6630OWft+nv3Nfy3z/9XBMSGGrL5OxrGkp8zft9vrmsS0wuFeutIuM
 stxP4ehQVmL1nhqYDyFI+pjtrEpWtO040g5XyfP3B2uFtAHsxl/S7rTUUH7Up2EyOpp7qa6oxPk
 CM9i5jzsyYK3TyPbRtHOTyTjWMbv133RUkH2kAMJehcs9bHaBLPu3Kk/5RuaP8e3sI/24PB/FOe
 T6rp0UhRb9b+E28KFintCU1/s6hOSIF1XyCRRdBgsc1yVMEwCQXKg45hYhGf9VkoeW9jDOasCLX
 uLgUdnETco5nqVyEulE6kTyYPvdF9yoBVPT7OX2ohmbIMWAoE5iXsuHg9zjNxEmxw6ys/pAcCNg
 slzZ9ge5tP6zJEr2JHYC6dZ6abrwytpZb4ezVZdWaWiiCi/bUtihlMowgXmtznvl53d0VANgPQO
 BnGDD0pwnG7Wjd74xMYSBZt8OcxQ6hSfqhh1kzPM4pnrCQIaBXzXuxUwDbuZsQg9jDQeakm0VF9
 GSH3JTxslRBQuvnlmzr1yAx5j7YQk6zzoUpZ3K9nCql/7FeAO6rsGE12wIUKsfXeNjnb4wwmv2B
 qtL/wLUDGg3DiSg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfXyi9+tmUU+J/S
 vJ1vfbdMifguf7Z95ay936jnmia5cMesAIsACgHmAm6irBio+cM+k+cIfm57hn6pv7zj8bP4CF2
 Nfkeh7MRn+1iREvPmp2jK/FrZmVuZpsIaBgx7EzEOPvaryBCsLyqRM2OzpAPpDJGSNgIn61okRU
 58FGf0pYKaydKOqYiRUqMcinUxhxXDQ68monXdOgGcbDQYLyTwgxEj1P7Wkv749K2a15xO+7yH6
 lFS3NJYPzRV2ybxID0YVt94DeIw2+Trh69FkCPXAq9036ra+YaVQJk5jWi40reA6qvoRLdxPELu
 GiKj+vo3MJsSAIVVsxEJMxvQe9iGNCKzVg0ho92f/kv0JxdIn9UNwCvT6BwXr7c/JIi/J8KyJdT
 R4e1cRnqnvx5ImPyOUFv1gpPdgBxzAlQFBkOv8Sd1FEtZF9NeApe7LhKuFVk8FT5XBUcCmFcDiT
 qwZdv4tyvhPGTeTrb8w==
X-Proofpoint-ORIG-GUID: ZGtLm8eocWNiggimjeti5v31KPzanVeP
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d8ca2 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=QyXUC8HyAAAA:8
 a=EUspDBNiAAAA:8 a=NBg0Ud2t-6tr7aH_vnkA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX3N9vpiPDlptQ
 GxuQaLnmmJd4t+nKOQuCwL49mAxnWheskjBZgyWdKGqNElqx5BtOiv0wNN6G/3SOR89MlgP3Y8r
 xt2ku9mIqp5fSnNdpuQ3eaFp0YnKg8E=
X-Proofpoint-GUID: ZGtLm8eocWNiggimjeti5v31KPzanVeP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300058

Ahead of introducing a CLASS() for string arrays, make the existing
struct strarray public in linux/string_helpers.h. Rename it to kstrarray
to avoid any potential conflicts in the future and make it clear, it's a
kernel type.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 include/linux/string_helpers.h | 5 +++++
 lib/string_helpers.c           | 9 ++-------
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/include/linux/string_helpers.h b/include/linux/string_helpers.h
index 3fb88a1e989833ad5ea1a46858efa16e3971bf08..c9f08066439bdd33cc26e2054dbe1ba2e867aee7 100644
--- a/include/linux/string_helpers.h
+++ b/include/linux/string_helpers.h
@@ -116,6 +116,11 @@ char *kstrdup_quotable_file(struct file *file, gfp_t gfp);
 
 char *kstrdup_and_replace(const char *src, char old, char new, gfp_t gfp);
 
+struct kstrarray {
+	char **array __counted_by_ptr(n);
+	size_t n;
+};
+
 char **kasprintf_strarray(gfp_t gfp, const char *prefix, size_t n);
 void kfree_strarray(char **array, size_t n);
 
diff --git a/lib/string_helpers.c b/lib/string_helpers.c
index 98d6ed0eaab7e9f3d54e420c404629a28b925bf4..8ec7ff6dac1212fe8a1f242654944ba6e5568e20 100644
--- a/lib/string_helpers.c
+++ b/lib/string_helpers.c
@@ -804,21 +804,16 @@ void kfree_strarray(char **array, size_t n)
 }
 EXPORT_SYMBOL_GPL(kfree_strarray);
 
-struct strarray {
-	char **array __counted_by_ptr(n);
-	size_t n;
-};
-
 static void devm_kfree_strarray(struct device *dev, void *res)
 {
-	struct strarray *array = res;
+	struct kstrarray *array = res;
 
 	kfree_strarray(array->array, array->n);
 }
 
 char **devm_kasprintf_strarray(struct device *dev, const char *prefix, size_t n)
 {
-	struct strarray *ptr;
+	struct kstrarray *ptr;
 
 	ptr = devres_alloc(devm_kfree_strarray, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)

-- 
2.47.3

