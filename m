Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634694;
	b=FsWJog6zzQocSi2o7/VpAGcUvJqyR4pslFC48kM3M2xBtnEcXjFXK1h8nXVnjKZIgZLK
	 rfo/oO8PCCU91uflgiUfWZS2oNVpty2gp+aDlzDuvaIM+7LwzRLBsyV9dB15do7QkviD2
	 8gvCUe5E2lEZxAJjIM74/zPFR/M4pB2Ar2yvjhvDRfGCNgjqOC/WHe4whvB0l4KuEd7Ia
	 oxzyt/JbL64djUDzixE20UtrpPUe199Im0vZJc2QSLJtj4afkLB8VfIyfvAgE2vszG6u4
	 0Ncxf+xdahMf94+wx56Yl1Hk8chlGj4wa/BiJ8mFyExnxLCq0vrcat64bK0Gbb6MsBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ynRirkvaA0BWjpGmc39/Ao3zWzMuVyP6MV/Ed8M07zE=;
	b=SgQoSKZtD9Ak6MAs6vDUOQm/9++qkc5U5VEeQiJr2NyQEmC1uQckfsC3b9gzJVG2BK8S
	 cAFkO+E5KrDj69HL90cVrc0Rt/2tnRY4PF2s5yWzC3WoElEov5+hPLKPaSxJoCtx+AYi/
	 SD0eJvV1Nn9rO60th5Czgap9jKt9wWFZbSUZs/I+Fflrr7urHe7y8mw4fcQ2MsUk1Oh+y
	 qKKt/LaZ1ApErrBUIQLWkZkeGAXofsEK6yGnso6phfFjVKiCEvbSW7uXy5WYPFXNSMvaE
	 rIcInHs3yj/3t5kQY4A8JALw/rPJtOCIn91oYDCZZSf3SFNfUl/ST/JsDV8HLiRQ5cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--miguelquintero.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Q/f42lhE";
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F452606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F452606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--miguelquintero.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q/f42lhE
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso5264456b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798634693; x=1799239493; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ynRirkvaA0BWjpGmc39/Ao3zWzMuVyP6MV/Ed8M07zE=;
        b=Q/f42lhEBwyPjy6sArHOoZLyuxaermGuQBJw/lbsVJ5tSgEC/VNFlhjXYusLbWlerB
         lmH2VXZIWli7jbzTj+7QxOEx+qcAh1VYS+l+YrjAnfekn9Kz4OTZg1O9sfEwxSEztOxA
         vU5i6z5AhhFK2UCydekrqGexQp8gF1TQTkBXr0n3t4SUBMa7ZZecrPBOMgoWdKaf8gz6
         5/05goZLL9q97n9IXJWV5A3IzvdADVkikC7j2HPJffwUUaC9O5H8peYY5YaL17qSsbmJ
         GnO0dsU+fKvOU1w9gO/AOd8FwG9TbjgEyBubz3oy4pjPMRmfVaFvaFoun+TWG8VNl/f9
         uBUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634693; x=1799239493;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ynRirkvaA0BWjpGmc39/Ao3zWzMuVyP6MV/Ed8M07zE=;
        b=yxkn8LJZy1ykyiIu9q+9RWYNIaiJeaXuLlcXec/+hlvm4HsNq4zd1/tnh48F64aSE9
         qilVE6NOCApn+pnZY2ME9OZu1DAVBp1MjvUOwJsJbptH2MeOYHgRX9gyZvMF7QMi4q1b
         n17TdvqQH6yyGGsXK2BTfmQnFA2IVzMvr5jq1GmC2ibg5kniXqQT2a9oOFTQkylLQRcW
         MwdvNRh84CoC1KQu4j+XxSGXdzKv1kcM9L8K91GJzWR3pkDK4CPL2oZ7J1V6Jo7jjC+G
         +KYKyp8ELbfm77W5iepfh+yCW0DeidbEclJjd5zE4vv8arHpWQ8PJl4mLuMcstRUfWYH
         ahbg==
X-Forwarded-Encrypted: i=1; AL+hErH9OfvuZlg22EfbK6tx55WLv6P3Flh4PSON8tSTP9yXokTLzABEUbzBWjtgUL0/NtbhF9Rx2Go6aaoCM9g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLMgWbsCaY4nilgLGhyfXiY1YMY24hhYdjSaCluAjjBybfjtDp
	4FyMFOj1ukwrHsYMh1vrPb8mbfOVap+WjU+faN4NvdOYGjHKoqG1DaWs+PO77lVIHWd+Y6+tgwV
	rP8bHlWnK9ajJOE+olfvZSxDKQ7NOKie+TWyfmw==
X-Received: from plhb10.prod.google.com ([2002:a17:903:228a:b0:2ef:f09a:f67e])
 (user=miguelquintero job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:46c8:b0:2f5:3f6f:128 with SMTP id d9443c01a7336-2f7722fcdcfmr183864505ad.13.1798634692373;
 Wed, 30 Dec 2026 04:44:52 -0800 (PST)
Date: Wed, 30 Dec 2026 12:44:33 +0000
In-Reply-To: <20261230124433.755319-1-miguelquintero@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261230124433.755319-1-miguelquintero@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230124433.755319-5-miguelquintero@google.com>
Subject: [PATCH v1 4/4] platform/chrome: cros_ec_proto: Validate protocol info
From: Miguel Quintero <miguelquintero@google.com>
To: Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	chrome-platform@lists.linux.dev
Cc: Guenter Roeck <groeck@chromium.org>, 
	"=?UTF-8?q?=C5=81ukasz=20Bartosik?=" <ukaszb@chromium.org>, Andrei Kuchynski <akuchynski@chromium.org>, 
	Jameson Thies <jthies@google.com>, Ivan Chen <yulunchen@google.com>, 
	Matt Davis <mattedavis@google.com>, linux-kernel@vger.kernel.org, 
	Miguel Quintero <miguelquintero@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Ivan Chen <yulunchen@google.com>

cros_ec_get_proto_info() currently accepts any non-zero response length
(ret != 0) and uses the fields of struct ec_response_get_protocol_info
without validation. If a truncated or corrupted payload is received
(for example, a 4-byte response from a colliding host command instead
of the full 12-byte struct ec_response_get_protocol_info), the trailing
zero-initialized bytes leave max_request_packet_size and
max_response_packet_size at 0.

cros_ec_get_proto_info() then shrinks ec_dev->din and ec_dev->dout to
just the bus overhead bytes and underflows ec_dev->max_request,
ec_dev->max_response, ec_dev->max_passthru, and ec_dev->proto_version
(when protocol_versions is 0). Once ec_dev->dout_size shrinks below
sizeof(struct ec_host_request), prepare_tx() permanently fails all
subsequent host commands with -EINVAL.

Reject responses shorter than sizeof(*info) with -EPROTO, and validate
protocol_versions, max_request_packet_size, and
max_response_packet_size before reallocating din/dout or updating
ec_dev limits. Update existing KUnit mocks to provide valid
protocol_versions and add KUnit tests for truncated and invalid
EC/PD protocol info responses.

Fixes: 878c36f6caa4 ("platform/chrome: cros_ec_proto: handle empty payload in getting proto info")
Fixes: 2c7589af3c4d ("mfd: cros_ec: add proto v3 skeleton")
Signed-off-by: Ivan Chen <yulunchen@google.com>
[Rebased onto chrome-platform/for-next; set protocol_versions in two
 additional KUnit mocks]
Signed-off-by: Miguel Quintero <miguelquintero@google.com>
---
 drivers/platform/chrome/cros_ec_proto.c      |  27 +-
 drivers/platform/chrome/cros_ec_proto_test.c | 258 +++++++++++++++++--
 2 files changed, 260 insertions(+), 25 deletions(-)

diff --git a/drivers/platform/chrome/cros_ec_proto.c b/drivers/platform/chrome/cros_ec_proto.c
index 823fa8879d92..0f1beccac68e 100644
--- a/drivers/platform/chrome/cros_ec_proto.c
+++ b/drivers/platform/chrome/cros_ec_proto.c
@@ -385,7 +385,7 @@ static int cros_ec_get_proto_info(struct cros_ec_device *ec_dev, int devidx)
 {
 	struct cros_ec_command *msg;
 	struct ec_response_get_protocol_info *info;
-	int ret, mapped, din_size, dout_size;
+	int ret, mapped, din_size, dout_size, proto_version;
 	u8 *din, *dout;
 
 	ec_dev->proto_version = 3;
@@ -414,7 +414,7 @@ static int cros_ec_get_proto_info(struct cros_ec_device *ec_dev, int devidx)
 		goto exit;
 	}
 
-	if (ret == 0) {
+	if (ret < sizeof(*info)) {
 		ret = -EPROTO;
 		goto exit;
 	}
@@ -423,6 +423,19 @@ static int cros_ec_get_proto_info(struct cros_ec_device *ec_dev, int devidx)
 
 	switch (devidx) {
 	case CROS_EC_DEV_EC_INDEX:
+		proto_version = fls(info->protocol_versions) - 1;
+		if (proto_version < EC_HOST_REQUEST_VERSION ||
+		    info->max_request_packet_size <= sizeof(struct ec_host_request) ||
+		    info->max_response_packet_size <= sizeof(struct ec_host_response)) {
+			dev_err(ec_dev->dev,
+				"invalid protocol info: versions=0x%x max_req=%u max_resp=%u\n",
+				info->protocol_versions,
+				info->max_request_packet_size,
+				info->max_response_packet_size);
+			ret = -EPROTO;
+			goto exit;
+		}
+
 		ret = -ENOMEM;
 		din_size = info->max_response_packet_size + EC_MAX_RESPONSE_OVERHEAD;
 		din = devm_krealloc(ec_dev->dev, ec_dev->din, din_size, GFP_KERNEL);
@@ -443,11 +456,19 @@ static int cros_ec_get_proto_info(struct cros_ec_device *ec_dev, int devidx)
 		ec_dev->max_response = info->max_response_packet_size -
 						sizeof(struct ec_host_response);
 		ec_dev->proto_version = min(EC_HOST_REQUEST_VERSION,
-					    fls(info->protocol_versions) - 1);
+					    proto_version);
 
 		dev_dbg(ec_dev->dev, "using proto v%u\n", ec_dev->proto_version);
 		break;
 	case CROS_EC_DEV_PD_INDEX:
+		if (info->max_request_packet_size <= sizeof(struct ec_host_request)) {
+			dev_err(ec_dev->dev,
+				"invalid PD protocol info: max_req=%u\n",
+				info->max_request_packet_size);
+			ret = -EPROTO;
+			goto exit;
+		}
+
 		ec_dev->max_passthru = info->max_request_packet_size -
 						sizeof(struct ec_host_request);
 
diff --git a/drivers/platform/chrome/cros_ec_proto_test.c b/drivers/platform/chrome/cros_ec_proto_test.c
index b0997ee3f767..dc791a475619 100644
--- a/drivers/platform/chrome/cros_ec_proto_test.c
+++ b/drivers/platform/chrome/cros_ec_proto_test.c
@@ -365,10 +365,11 @@ static void cros_ec_proto_test_query_all_no_pd_return_error(struct kunit *test)
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -430,10 +431,11 @@ static void cros_ec_proto_test_query_all_no_pd_return0(struct kunit *test)
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -477,6 +479,203 @@ static void cros_ec_proto_test_query_all_no_pd_return0(struct kunit *test)
 	}
 }
 
+static void cros_ec_proto_test_query_all_short_proto_info(struct kunit *test)
+{
+	struct cros_ec_proto_test_priv *priv = test->priv;
+	struct cros_ec_device *ec_dev = &priv->ec_dev;
+	struct ec_xfer_mock *mock;
+	int ret;
+
+	/* Simulate a 4-byte response (e.g., colliding PD event status). */
+	mock = cros_kunit_ec_xfer_mock_add(test, sizeof(struct ec_response_host_event_status));
+	KUNIT_ASSERT_PTR_NE(test, mock, NULL);
+
+	ec_dev->cmd_xfer = NULL;
+	ec_dev->max_request = 0x42;
+	ec_dev->max_response = 0x43;
+
+	cros_ec_proto_test_query_all_pretest(test);
+	ret = cros_ec_query_all(ec_dev);
+	KUNIT_EXPECT_EQ(test, ret, -EPROTO);
+	KUNIT_EXPECT_EQ(test, ec_dev->proto_version, EC_PROTO_VERSION_UNKNOWN);
+	KUNIT_EXPECT_PTR_EQ(test, ec_dev->din, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, ec_dev->dout, NULL);
+	KUNIT_EXPECT_EQ(test, ec_dev->din_size, BUFSIZE);
+	KUNIT_EXPECT_EQ(test, ec_dev->dout_size, BUFSIZE);
+	KUNIT_EXPECT_EQ(test, ec_dev->max_request, 0x42);
+	KUNIT_EXPECT_EQ(test, ec_dev->max_response, 0x43);
+}
+
+static void cros_ec_proto_test_query_all_invalid_max_request(struct kunit *test)
+{
+	struct cros_ec_proto_test_priv *priv = test->priv;
+	struct cros_ec_device *ec_dev = &priv->ec_dev;
+	struct ec_response_get_protocol_info *data;
+	struct ec_xfer_mock *mock;
+	int ret;
+
+	mock = cros_kunit_ec_xfer_mock_add(test, sizeof(*data));
+	KUNIT_ASSERT_PTR_NE(test, mock, NULL);
+
+	data = (struct ec_response_get_protocol_info *)mock->o_data;
+	data->protocol_versions = BIT(3);
+	data->max_request_packet_size = sizeof(struct ec_host_request);
+	data->max_response_packet_size = 0xef;
+
+	ec_dev->cmd_xfer = NULL;
+	ec_dev->max_request = 0x42;
+	ec_dev->max_response = 0x43;
+
+	cros_ec_proto_test_query_all_pretest(test);
+	ret = cros_ec_query_all(ec_dev);
+	KUNIT_EXPECT_EQ(test, ret, -EPROTO);
+	KUNIT_EXPECT_EQ(test, ec_dev->proto_version, EC_PROTO_VERSION_UNKNOWN);
+	KUNIT_EXPECT_PTR_EQ(test, ec_dev->din, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, ec_dev->dout, NULL);
+	KUNIT_EXPECT_EQ(test, ec_dev->din_size, BUFSIZE);
+	KUNIT_EXPECT_EQ(test, ec_dev->dout_size, BUFSIZE);
+	KUNIT_EXPECT_EQ(test, ec_dev->max_request, 0x42);
+	KUNIT_EXPECT_EQ(test, ec_dev->max_response, 0x43);
+}
+
+static void cros_ec_proto_test_query_all_invalid_max_response(struct kunit *test)
+{
+	struct cros_ec_proto_test_priv *priv = test->priv;
+	struct cros_ec_device *ec_dev = &priv->ec_dev;
+	struct ec_response_get_protocol_info *data;
+	struct ec_xfer_mock *mock;
+	int ret;
+
+	mock = cros_kunit_ec_xfer_mock_add(test, sizeof(*data));
+	KUNIT_ASSERT_PTR_NE(test, mock, NULL);
+
+	data = (struct ec_response_get_protocol_info *)mock->o_data;
+	data->protocol_versions = BIT(3);
+	data->max_request_packet_size = 0xbe;
+	data->max_response_packet_size = sizeof(struct ec_host_response);
+
+	ec_dev->cmd_xfer = NULL;
+	ec_dev->max_request = 0x42;
+	ec_dev->max_response = 0x43;
+
+	cros_ec_proto_test_query_all_pretest(test);
+	ret = cros_ec_query_all(ec_dev);
+	KUNIT_EXPECT_EQ(test, ret, -EPROTO);
+	KUNIT_EXPECT_EQ(test, ec_dev->proto_version, EC_PROTO_VERSION_UNKNOWN);
+	KUNIT_EXPECT_PTR_EQ(test, ec_dev->din, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, ec_dev->dout, NULL);
+	KUNIT_EXPECT_EQ(test, ec_dev->din_size, BUFSIZE);
+	KUNIT_EXPECT_EQ(test, ec_dev->dout_size, BUFSIZE);
+	KUNIT_EXPECT_EQ(test, ec_dev->max_request, 0x42);
+	KUNIT_EXPECT_EQ(test, ec_dev->max_response, 0x43);
+}
+
+static void cros_ec_proto_test_query_all_invalid_proto_versions(struct kunit *test)
+{
+	struct cros_ec_proto_test_priv *priv = test->priv;
+	struct cros_ec_device *ec_dev = &priv->ec_dev;
+	struct ec_response_get_protocol_info *data;
+	struct ec_xfer_mock *mock;
+	int ret;
+
+	mock = cros_kunit_ec_xfer_mock_add(test, sizeof(*data));
+	KUNIT_ASSERT_PTR_NE(test, mock, NULL);
+
+	data = (struct ec_response_get_protocol_info *)mock->o_data;
+	data->protocol_versions = 0;
+	data->max_request_packet_size = 0xbe;
+	data->max_response_packet_size = 0xef;
+
+	ec_dev->cmd_xfer = NULL;
+	ec_dev->max_request = 0x42;
+	ec_dev->max_response = 0x43;
+
+	cros_ec_proto_test_query_all_pretest(test);
+	ret = cros_ec_query_all(ec_dev);
+	KUNIT_EXPECT_EQ(test, ret, -EPROTO);
+	KUNIT_EXPECT_EQ(test, ec_dev->proto_version, EC_PROTO_VERSION_UNKNOWN);
+	KUNIT_EXPECT_PTR_EQ(test, ec_dev->din, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, ec_dev->dout, NULL);
+	KUNIT_EXPECT_EQ(test, ec_dev->din_size, BUFSIZE);
+	KUNIT_EXPECT_EQ(test, ec_dev->dout_size, BUFSIZE);
+	KUNIT_EXPECT_EQ(test, ec_dev->max_request, 0x42);
+	KUNIT_EXPECT_EQ(test, ec_dev->max_response, 0x43);
+}
+
+static void cros_ec_proto_test_query_all_short_pd_proto_info(struct kunit *test)
+{
+	struct cros_ec_proto_test_priv *priv = test->priv;
+	struct cros_ec_device *ec_dev = &priv->ec_dev;
+	struct ec_xfer_mock *mock;
+	int ret;
+
+	ec_dev->max_passthru = 0xbf;
+
+	/* For cros_ec_get_proto_info() without passthru. */
+	{
+		struct ec_response_get_protocol_info *data;
+
+		mock = cros_kunit_ec_xfer_mock_add(test, sizeof(*data));
+		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
+
+		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
+		data->max_request_packet_size = 0xbe;
+		data->max_response_packet_size = 0xef;
+	}
+
+	/* For cros_ec_get_proto_info() with passthru: truncated response. */
+	{
+		mock = cros_kunit_ec_xfer_mock_add(test,
+						   sizeof(struct ec_response_host_event_status));
+		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
+	}
+
+	cros_ec_proto_test_query_all_pretest(test);
+	ret = cros_ec_query_all(ec_dev);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, ec_dev->max_passthru, 0);
+}
+
+static void cros_ec_proto_test_query_all_invalid_pd_proto_info(struct kunit *test)
+{
+	struct cros_ec_proto_test_priv *priv = test->priv;
+	struct cros_ec_device *ec_dev = &priv->ec_dev;
+	struct ec_xfer_mock *mock;
+	int ret;
+
+	ec_dev->max_passthru = 0xbf;
+
+	/* For cros_ec_get_proto_info() without passthru. */
+	{
+		struct ec_response_get_protocol_info *data;
+
+		mock = cros_kunit_ec_xfer_mock_add(test, sizeof(*data));
+		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
+
+		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
+		data->max_request_packet_size = 0xbe;
+		data->max_response_packet_size = 0xef;
+	}
+
+	/* For cros_ec_get_proto_info() with passthru: too-small max_request_packet_size. */
+	{
+		struct ec_response_get_protocol_info *data;
+
+		mock = cros_kunit_ec_xfer_mock_add(test, sizeof(*data));
+		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
+
+		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->max_request_packet_size = sizeof(struct ec_host_request);
+	}
+
+	cros_ec_proto_test_query_all_pretest(test);
+	ret = cros_ec_query_all(ec_dev);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, ec_dev->max_passthru, 0);
+}
+
 static void cros_ec_proto_test_query_all_fallback_v3_return_error(struct kunit *test)
 {
 	struct cros_ec_proto_test_priv *priv = test->priv;
@@ -869,10 +1068,11 @@ static void cros_ec_proto_test_query_all_no_mkbp(struct kunit *test)
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -962,10 +1162,11 @@ static void cros_ec_proto_test_query_all_no_mkbp_return_error(struct kunit *test
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -1050,10 +1251,11 @@ static void cros_ec_proto_test_query_all_no_mkbp_return0(struct kunit *test)
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -1139,10 +1341,11 @@ static void cros_ec_proto_test_query_all_no_mkbp_invalid_param(struct kunit *tes
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -1227,10 +1430,11 @@ static void cros_ec_proto_test_query_all_no_host_sleep(struct kunit *test)
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -1333,10 +1537,11 @@ static void cros_ec_proto_test_query_all_no_host_sleep_return0(struct kunit *tes
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -1441,10 +1646,11 @@ static void cros_ec_proto_test_query_all_no_host_sleep_return_error(struct kunit
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -1542,10 +1748,11 @@ static void cros_ec_proto_test_query_all_default_wake_mask_return_error(struct k
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -1669,10 +1876,11 @@ static void cros_ec_proto_test_query_all_default_wake_mask_return0(struct kunit
 		KUNIT_ASSERT_PTR_NE(test, mock, NULL);
 
 		/*
-		 * Although it doesn't check the value, provides valid sizes so that
-		 * cros_ec_query_all() allocates din and dout correctly.
+		 * Although it doesn't check the value, provides valid protocol info
+		 * so that cros_ec_query_all() accepts it and allocates din and dout.
 		 */
 		data = (struct ec_response_get_protocol_info *)mock->o_data;
+		data->protocol_versions = BIT(3);
 		data->max_request_packet_size = 0xbe;
 		data->max_response_packet_size = 0xef;
 	}
@@ -3105,6 +3313,12 @@ static struct kunit_case cros_ec_proto_test_cases[] = {
 	KUNIT_CASE(cros_ec_proto_test_query_all_normal),
 	KUNIT_CASE(cros_ec_proto_test_query_all_no_pd_return_error),
 	KUNIT_CASE(cros_ec_proto_test_query_all_no_pd_return0),
+	KUNIT_CASE(cros_ec_proto_test_query_all_short_proto_info),
+	KUNIT_CASE(cros_ec_proto_test_query_all_invalid_max_request),
+	KUNIT_CASE(cros_ec_proto_test_query_all_invalid_max_response),
+	KUNIT_CASE(cros_ec_proto_test_query_all_invalid_proto_versions),
+	KUNIT_CASE(cros_ec_proto_test_query_all_short_pd_proto_info),
+	KUNIT_CASE(cros_ec_proto_test_query_all_invalid_pd_proto_info),
 	KUNIT_CASE(cros_ec_proto_test_query_all_fallback_v3_return_error),
 	KUNIT_CASE(cros_ec_proto_test_query_all_fallback_v3_return0),
 	KUNIT_CASE(cros_ec_proto_test_query_all_no_fallback_registered),
-- 
2.98.0.rc2.307.g244b56dba8-goog

