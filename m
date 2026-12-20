Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761671;
	b=k+bw5uVGeVmAKTgk3P3dlzRRoDUt5tTPm48bizN6CGfR9FDRFocOPq95gACgm+D9zJ3v
	 aeIp6rvVFZc3KMmcL+gFMdQsOGQ4xZFUoDYSBRg8J7Qe4TE5XKr+P8/FaXhjA6DqMbDQW
	 HZL7YZyaJnugcjWhkFe2k6hgieJbvtzh5m2xG7a8Y9eV0XYyg++o3V+3rz/FHSiyBDMrB
	 h7t1Dhd87xl5L3MDvkrYaq/6SOwJpL223j7HY58gcel0Kk79mUr+5B7Fo2zO10RGo5T0f
	 NK67gD7X8CL7+xbTpaT9R9oMBGqo2H0eMx69YVK7L+O5uVtyT5Wtte4/TBMWSDK6L4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mr3SkIpWP/jEvOxouk39XKsIoZByM9onGAT+lGGT8ug=;
	b=d2rLK7ycl2QWb4MojHJfEZTio2q9PQu6JnZXxGcW0CWhuQy6+SMy5wQApR5mRVx8aCpt
	 GjdSUl5RbsjZ5pF8qWut6mdNrC+hQSzU+BG1ilkIBhwebfrUPWF8pky8jpreFrbNs/fUq
	 PVxZtjGg1OMEVn3rTiP1Fcor5aL931mZvA2TRI3c/0PQiQz+e+j7GDfQU/iKLhKdon4Ls
	 Y9Df2b5EoiwQvdsVmQZRSG2/8SVAD4XiiZG1JwBwQX3smWQpcToVtdqe4W1G0RbsWVrXU
	 jvj/P2RAZ5izPAOo7LWD6pZxPd2ZrgxoP/8Zs1FS3yxk8rk3PwIjlpSjdgs2zzihQ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mOvbPB3t;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A607606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A607606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mOvbPB3t
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2f547eb30e1so8520325ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 02:14:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761670; x=1798366470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mr3SkIpWP/jEvOxouk39XKsIoZByM9onGAT+lGGT8ug=;
        b=mOvbPB3t1Ib0echoEPmRz0GiaNJ6ZU/6zHiNXz0eOU60ZT/1qwHJKgNq6FIzO07Zag
         NrU5fJpzUcsDqOfctMVej/yMXw5ZZOJze2PWMmlIM/vwTlMm69DJCzf/4oz6FWQ7eagc
         xnm2bSl/3+od9z2H4i+++u9CsMRWeTXXod6xUSw7Wwu1ddF6tVMA+emUOrwdgvQIYE/2
         ZuXDpvC0M8FhfVBPqp9rygfZo4gmUCwoTGpjvhSaVfp107SKXa5DEgLKRmQ9bNC4oiIk
         f1YGhD/Xlq74DlH/lTkX4haPRuP8Cjjhfs6F2gcSdnt6ageZXLCesaTFqx3ojGe2c/+p
         8nVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761670; x=1798366470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mr3SkIpWP/jEvOxouk39XKsIoZByM9onGAT+lGGT8ug=;
        b=V4DUgZDl1biIRfZWVRTTOoZOy4gI5/SvQWNB3m7Kl/uW6F4fuGPNUBhxEW5utMelBl
         bE4+qdFw/n3iC4vSTrAS+J1VcSV3KvZWWgWvoOKnpfikSRCDZIlDB58NoNDA7upnKE4Y
         XxyLucwPB4yfToxQJ8U8UNAzsLod0hf8iNijU3cWIDj+DrIzISC/Lxxrawchi57ZM37i
         qoZbSs4M7HEnTZflHQWKZbuSgjFxnoodnGL4GtOjVJUPdRcgpGSLP3+E7D8Re7h8qiAq
         aXQgvDpGMFyuIvar+w7mRCPpfbW0tzB/+1REQfCww4SiD+U8tcP7eVJko+8Duroks/AT
         oOrw==
X-Forwarded-Encrypted: i=1; AL+hErHcTYV/RIbAe46ZhRDWBAOzrWDfCeVQiwqpMgsF+aDNS7xxl9kfw3uiZPpiqObbbolI2stWYduKvXGapaI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjg8SIcG7XL//WlETKUM03Pt/aG1FLuYT8KVR/doCH4cK+H9/p
	mX8ckzvq7ENDLqFRg4+ZL9YTeTCr18lcd+Cc4ZZk42GmURgdTG8d4ayS
X-Gm-Gg: AZFdTZdmhPjkEvFiRBE7E4iAadDrjAgutYcjDhB8jW/nMokyGH5bYM7NhpuSN+GHpcw
	iZb+NUCBeGW3BY366MSDN5aWzCyuiKgudK57nzB1EipgehEFsI/F7RWuiCvErhis8MHt2FfIGX3
	hNzuNK77au6NEhY0EHjm2LBvchU3MlK1DRnahc+3z/g1wz4OEfAZM0/P2hMWEoI7dRGxGEioEM3
	P1BSEILYb6OLV1mql3kqEWcI2EnE9vjgBevXrQUHyNhDWXU8pUo0CHb4ZsdvJ8T/D2jzx9yl/I7
	/m3KYfp5KXPvPzD3+Q7iyyvREUpRgg5L3+spwTpU6QBhPJKRrjXgJ4afKnQGBcg3Wfg1LpIBjY7
	h4En76hwaIIgiXlYBOtl3n8uSOtFZIoQ78/2cde4BO4JRHgCzdefM/MSRGtNLSdrfREH2koITfP
	XPcZmwUFlMDpPz5Us/V+vyC7AG8gd7lJ3w+QiVPCb+an+3PfXC6TBNZNglN0FIcB308Ir5/PGI6
	BUibQgtu8AJ1bJw265r3C2Jxgz11oadbuJTVWpmtFCQBUDUdFIbzKYLwbKcz2PwlWNKdXbg+Sn8
	mXN3aS66jXbZ0q7Ze3evQLzlE7lnEuvy
X-Received: by 2002:a17:902:fc47:b0:2f5:a1ce:67fd with SMTP id d9443c01a7336-2f5a1ce684bmr18314725ad.30.1797761670238;
        Sun, 20 Dec 2026 02:14:30 -0800 (PST)
Received: from AERO17 ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm23808435ad.2.2026.12.20.02.14.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:14:29 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Doug Berger <opendmb@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Yixun Lan <dlan@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-gpio@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/9] software node: return stored argument count when nargs is 0
Date: Sun, 20 Dec 2026 18:14:02 +0800
Message-ID: <20261220101410.70485-2-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220101410.70485-1-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com>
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

struct software_node_ref_args stores the argument count in ref->nargs,
but software_node_get_reference_args() ignores ref->nargs and always
uses the caller-supplied nargs when nargs_prop is NULL.

This prevents callers such as gpiolib-swnode from distinguishing
references with different argument counts, such as 2-cell (offset,
flags) and 3-cell (bank, offset, flags) GPIO references, without
querying a provider property like "#gpio-cells".

When nargs_prop is NULL and nargs is 0, use ref->nargs in
software_node_get_reference_args(). Existing callers passing a non-zero
nargs or referencing zero-argument entries keep their current behavior.
Add a KUnit check in property-entry-test.c.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/base/swnode.c                   | 2 ++
 drivers/base/test/property-entry-test.c | 9 +++++++++
 2 files changed, 11 insertions(+)

diff --git a/drivers/base/swnode.c b/drivers/base/swnode.c
index cf495e67f0..99281e2d34 100644
--- a/drivers/base/swnode.c
+++ b/drivers/base/swnode.c
@@ -571,6 +571,8 @@ software_node_get_reference_args(const struct fwnode_handle *fwnode,
 			return error;
 
 		nargs = nargs_prop_val;
+	} else if (!nargs) {
+		nargs = ref->nargs;
 	}
 
 	if (nargs > NR_FWNODE_REFERENCE_ARGS)
diff --git a/drivers/base/test/property-entry-test.c b/drivers/base/test/property-entry-test.c
index 89cdfc2f84..fcf01a4fb3 100644
--- a/drivers/base/test/property-entry-test.c
+++ b/drivers/base/test/property-entry-test.c
@@ -451,6 +451,15 @@ static void pe_test_reference(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, ref.nargs, 1U);
 	KUNIT_EXPECT_EQ(test, ref.args[0], 1LLU);
 
+	/* passing nargs = 0 returns the stored argument count */
+	error = fwnode_property_get_reference_args(node, "ref-2", NULL,
+						   0, 0, &ref);
+	KUNIT_ASSERT_EQ(test, error, 0);
+	KUNIT_EXPECT_PTR_EQ(test, to_software_node(ref.fwnode), &node2);
+	KUNIT_EXPECT_EQ(test, ref.nargs, 2U);
+	KUNIT_EXPECT_EQ(test, ref.args[0], 1LLU);
+	KUNIT_EXPECT_EQ(test, ref.args[1], 2LLU);
+
 	/* asking for more args, padded with zero data */
 	error = fwnode_property_get_reference_args(node, "ref-2", NULL,
 						   3, 0, &ref);
-- 
2.56.1

