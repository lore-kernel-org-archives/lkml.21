Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184882;
	b=fbXk6pNjTe8Im3dvaiVBJhPu5+EWZl5TJsXoDg4l4lbWnmoWLKH2SWNMRQNAiY9yXkdU
	 s6nYUvTytCH2aMEm/QMEDdWT1JXAiTe6prOoVGJrTwUglhkdEDgWOo46r2VqoXGYSOC0R
	 AGatMSLG1Zc99sZ59BunldIoDQsDPfDq1zDqR8WtFYEZDHxI7y3YjHcRHCRN/fn6CDkLe
	 PE6zQfoeD+GISEFp8Sv8RYtzFQe/JHoYieu0eMB2CdzFWx8/46RRQiXjzRpAFwSDw48eU
	 BY0DnDveehTKgw09SrHQgzlN2nKRV/nBgPSsSfSKgtL37v5qa1rwCeFZIeFefXxyktg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YOk8pvna7BZnZveG7Zb80CTWF4/aVZ2DwXU0CsPdBk4=;
	b=4JqSj7qxSmfpXa5HD/SrJiLus8ccXc4Hn0kBngqWMkmGLxbCPy7EDGe/8MIqs/QiNLZM
	 hclzsq/iagdDwzQTVCaqGoNNuOz/Z0B9eYMqLxjPh3qSZCNvOqRscHf00hQ0bMkvqjj39
	 uVaqBbX8DTeCR9hsUyWtsE2MEcPMDJRC5gb6OeF2Y/FOJQuLZXZ0YJyIQ6Z9oKjyowvKf
	 LpBJgCVfmE+56jQmrbACB8lRBZMOuNlK3Yf/uPNTfoPqdH32b+Ubx3kTFPIUikHXgv27y
	 QnnWHh09gh1jTuz3Klgwy861jkM5/zNzkg/5pxXtLwn4F0vmoTJJzWECYHXy/fHCT5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+uEOXb0;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F64606A32A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F64606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+uEOXb0
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a456f1491so398734eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184881; x=1798789681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YOk8pvna7BZnZveG7Zb80CTWF4/aVZ2DwXU0CsPdBk4=;
        b=M+uEOXb0Xl8ioMgnr5H8sxolzC/WpvMdt2+231pljv4eZE7TcmIaC1u9cr5iGslZ0m
         ANc+tbAY38n1cPikr6PVOf7/H8UfJclYputniBOcbaJ2EsIIR02b/FBzeGGs1OPIRnq9
         V1DELHBqxfI+bnUF9TZ+kLHT9RAF9uUPyuuGRACnEI1dmJpbW3qwQMLTTd5aWc0GFP9N
         EctHSfkTV5b3jxaakTTmo0k6E9BETN3OVHmm2bYF+kHn/BqKQICO7HFqUHFcNezhot4N
         VcuUImiKNNJbeFqP9YXuqubTM3qBT9Y41xY06tgdmtkFHk2//uZ4ZNZFFgH3B7Ewgexv
         idIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184881; x=1798789681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YOk8pvna7BZnZveG7Zb80CTWF4/aVZ2DwXU0CsPdBk4=;
        b=TFk/l2+dHpWdUvwLezzEIyTJ2NF/zFXp7f22LAp4mPzM9NkwTK9wbWLIHws0akP+fg
         XOAuWuYdp5y8xFhwfk5eN+q4ulaqEWE2zJeBRjKctrVwGldB7spk4hJBo/YEEQMSGQCN
         K+7e/wG/Q/4Q0W1zuq4LyUmpwwAtunyVkueOajnX7eJ8xk8cVf1as4bhoMgKiSdotIAO
         U5ksqIZEdph0qY5GnTpaqBnr/5jvI5ZO9bm3KVwRC//8w+lzLSIOa8iGbKxdlAdiM7Oe
         jcRutpnKQszQEphC8lorYzpJHRdOSjeylBSYmVaXLdi02VUrUzgTxrGqXDNVT0qrIKIF
         8ecQ==
X-Forwarded-Encrypted: i=1; AL+hErETd0XxiELCNxAMeHhUyI2A3FiGw/xDMY5g4ujpnFVZEHSYgj/bLty4tGyevjJ2G/0flf4P4duaAxu2dAI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj1HF9BLEZRzudCamhM/v1RaJ/K7O/h9jp1Bo9o54nn9gWUfRM
	c74OiEUIKv6LlKmNHSFP4cSsK40aMC/k3RwJMZlU9NCeGm+2zEWZ7Qb7
X-Gm-Gg: AZFdTZc05wJRl9phwbkh9LxPg3iqlB1Q6IirrqOIELMTnI+OlOztkcjGjpX6StGGncA
	HeA3dpd+V3OnOSnZXHNz6XnIleWuC/39irlO93Q25WDFTng4qXPFRqpIfegnJcNI67pgIX7QuTu
	hnUqfPkjiBow090wUtFP7rGGblJ3qnR5Nm5/ubvzfwD5hoBUwcsXxZNPgBrEXZWhooUmWJfOgd4
	cJAjuzmDs+TFnVNwPMSLw61db5Z37CVrgW0GyQhckWP8Xzzosaymh2bHrW38Tbz/UP2+7ofeoDi
	vdMxXbk39tTHd2KzTpiZd6IpGqW2cQXOYcmv6hApx3jylEN7PWQbI/lITp6IAAvQRtpX95MULKZ
	Y1fC/8oZcUz9WfMy/E2bLZ40YT8xyPiCiK95CH3MIy2JIZx5dMuLRZnDdpqYfCwmlpy/04QtTut
	m0E7TTj8ddnvNJuuPVJ8p/p9DoqzOY1jyN+hHB5kHVkD5qqcd25HUyonrBWMyYkC3URCpH2RC9x
	os5xBNF9yYF5xjZNU16BF9sm1awvuRq+QCNAct0iqS5jC+ps8MFGYZ9X1Nd4+i9CoiHcSTn0x/v
	DhJuDrniDFYGIApAUxyyPgxm/Q0u50mmP12JqoO3ujYQcQ==
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr16916161eec.9.1798184881104;
        Thu, 24 Dec 2026 23:48:01 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.47.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:00 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil@xs4all.nl>
Cc: Alain Volmat <alain.volmat@foss.st.com>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	linux-media@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/7] media: stm32: csi: move remove() after the PM callbacks
Date: Fri, 25 Dec 2026 14:47:43 +0700
Message-Id: <20261225074749.299670-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225074749.299670-1-congnt264@gmail.com>
References: <20261225074749.299670-1-congnt264@gmail.com>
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

Move stm32_csi_remove() below the runtime PM callbacks and the PM ops
so that the next patch can call stm32_csi_runtime_suspend() from it
without a forward declaration.

No functional change intended.

Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/media/platform/st/stm32/stm32-csi.c | 22 ++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/media/platform/st/stm32/stm32-csi.c b/drivers/media/platform/st/stm32/stm32-csi.c
index e71142634a17..a03de0da306f 100644
--- a/drivers/media/platform/st/stm32/stm32-csi.c
+++ b/drivers/media/platform/st/stm32/stm32-csi.c
@@ -1065,17 +1065,6 @@ static int stm32_csi_probe(struct platform_device *pdev)
 	return ret;
 }
 
-static void stm32_csi_remove(struct platform_device *pdev)
-{
-	struct stm32_csi_dev *csidev = platform_get_drvdata(pdev);
-
-	v4l2_async_nf_unregister(&csidev->notifier);
-	v4l2_async_nf_cleanup(&csidev->notifier);
-	v4l2_async_unregister_subdev(&csidev->sd);
-
-	pm_runtime_disable(&pdev->dev);
-}
-
 static int stm32_csi_runtime_suspend(struct device *dev)
 {
 	struct stm32_csi_dev *csidev = dev_get_drvdata(dev);
@@ -1128,6 +1117,17 @@ static const struct dev_pm_ops stm32_csi_pm_ops = {
 		       stm32_csi_runtime_resume, NULL)
 };
 
+static void stm32_csi_remove(struct platform_device *pdev)
+{
+	struct stm32_csi_dev *csidev = platform_get_drvdata(pdev);
+
+	v4l2_async_nf_unregister(&csidev->notifier);
+	v4l2_async_nf_cleanup(&csidev->notifier);
+	v4l2_async_unregister_subdev(&csidev->sd);
+
+	pm_runtime_disable(&pdev->dev);
+}
+
 static struct platform_driver stm32_csi_driver = {
 	.driver	= {
 		.name = "stm32-csi",
-- 
2.25.1

