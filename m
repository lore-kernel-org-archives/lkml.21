Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184901;
	b=XHOwivn76fVjrufYyjTfHR9rPHSw4d5lRQaDVlTekijbAhdBL7F0Qy1WeJPJVYQo1OOD
	 ng3eO+8x/S19KBR9F+51d3UGFVzJq0RouWNT6e5O6HOYDTEU9h094+TTcjSUg4YK8FQnY
	 kWpnjtbpcBb0MfnzWPztVwQq9Pg/nnzPSwTeNg7Prp/WagM7zXLTQccTTWmHXFQ1qhmiQ
	 PptG1vsgOvnj3F6UjMK1SVGORVmzwjkLNNaV8yL+4tZfAfeaJXNaBTTrf9g7UJB8Av3z2
	 8WikOQDBdigCokxVwp6Cfog82Q0JcWqsbgp3H05CMqB9JIcajeZiNhAlQaDZs0kJRrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3qpSOiQ8B8HhYsKg0+2bFgSgUQHY9PUTXyHZVVnmYZM=;
	b=zl22zOJrT8naw98tVLcOyuvsVyeB5qvF+Q/BvqVySQOsXf8f+iXgiZpCS2H45OtqZseE
	 R6wY/YN1mU5KFiJ69KVU9aLbRR+p4Q/joHjmb8tDPtBF4/2WAxipTP5OA8Him1Yo2vbEV
	 AflzOqxY7oq5SnJxtUBKnv4G5HZCceOjBYHnr/eBWmr/iBad44jsfDPi6B9jxH5hnVEJb
	 rFuvxiGWQ6RiKBo7zZLMV1hpaMbx1HELHWZh1FId2d1zwLGO4YzxRDjVqiMhLnmENHQfD
	 P9L/3YLwPoUk0m4GbUUsYFz5P+LpLLFXJUNQztstom+xZJhqeLbOb/QH7MKsjL6/mQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mfWx35YJ;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AD0606A32A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7AD0606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mfWx35YJ
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1c00498b978so1942506c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:48:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184900; x=1798789700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3qpSOiQ8B8HhYsKg0+2bFgSgUQHY9PUTXyHZVVnmYZM=;
        b=mfWx35YJB9n36HzL25zbnOtUEPB+5+E/jw14Aw/Eq6wlSN/s76Gdjap6N2A03yUBwu
         6k3Pt9z3OCDR7COYVI6og1L5mUL/X6qIcBlOO3lpQtlkIrX0Cr85uSVA7zFpljd/O9cX
         /dbwRb9VlwX7WYG42cnCrZu9vXUYe1YpZonbo+BJNOjzYclaLBu1dGklu6jxR6PILSrm
         cYEZ1OnSh55Zjqch2jKq9Jh4MMRZyKsWco6LAg0kewLb5LZcYH30vu6cKHtCvu8muDWW
         VDuwH8qZ2MrSVt1Te1pYabGARUD3Sf70DiY3WVWOHqDrZfUzsItm/jIIP9ft4GRh5Y2u
         /JEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184900; x=1798789700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3qpSOiQ8B8HhYsKg0+2bFgSgUQHY9PUTXyHZVVnmYZM=;
        b=EWmbidJW6HfpKMyBVqy/mRmpn0fq/F421O4fLhzsCWvsQoumz1jaiSQyGlEzAiIrDu
         GS8h/11l60IVKXxslrti1xDPkYIXuCCQNqZde0gnctoC4udwL+8R/ee8YvBFvijF5O6j
         8Px+0rHg6k9bUXjOMe4GTiODLM3Gz+U4MJt47oIAprv8jXrsEFdv8BXsbc+IiEwDfyig
         2046im01ab9/vat+6nv7gKxEgiZ1FkHdfqDEkaggyDOPi3epEyEWyPeQ4w2d0xDuTKCR
         T4M/eddG+HrL5yCfthXhORM5V86w/F76yxfgqeF2FC5wg9fDZeeFOywvb6t6/yOZ6LcR
         EH+Q==
X-Forwarded-Encrypted: i=1; AL+hErGxKXAVbuqs4bRDaMqEuJ0Ridj/3OtXxkJV8xYJHSNpGY9NB/DxSv6exIRnxJRvLt+PBFEMkrHOEIcdVUE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTYl1fJfrVL63QHVdOe6HU+zPI4oYQMI8oxqRjORrLk5OcvVw5
	HYk1AkuLgJ8Rbk2TkPWR5PW4z5w/0bCWwhqOSFoR9uY9NF/Y0HrS38ZK
X-Gm-Gg: AZFdTZfz01d4MY2nZyv0oreZoAhhAAxD7pCUthPtaERtEhG921reSi7hqUh3ePkYL93
	FpwuEgawRO8tYpwimWNxMoILH+B3Bug2hnHGVqfDOE4CxlvHnsFkjfkAIB6WEPPAHa8OYPEAfYG
	bkO0euyiQXVbBpwwpbqNR02C9Si3owKBF//N0Mq3haag9/Fgpb75bCRHCazoYrT/oN/RHns8OAy
	dzIBir9J24HnUlW+hJlr7ueazm2ouj7t4OM9Xnf+hQqKUlVe6ijS1IRlg1k1ZvqAZXG1JfShIAa
	T3ybZGQWZs4hLmpweMZyKskalDxFMwUk09Fdjewv3eIz2D+XqFNJE/jqFQScazMGp8UffwPanl1
	wFeO/6ytjfPWEGYRyQvuGB+3M8gKIA8jGzfGnF9AS5luHSdiPlRz2Vr+S4f1WEoFNOUMqdAGFgj
	6FKTrda6hVbpTNAJx5mOA2JDT3fvTtbZNll/+G+f+SeyLVyfHE3R7kZY71dpTgVUlVxTv7pO6u2
	+yUXhAdURDfXEPqE21Zznk57fGlcjvHCxzx3fP3OqVE06QGAsHTCY5MOJvSn580mIader0NpVcw
	tPRuFmA6fGwXer1ptuOmMEMjBnqPRfNn0cCTcF+pds+HYw==
X-Received: by 2002:a05:7300:d51a:b0:385:5ea7:73f with SMTP id 5a478bee46e88-38b278dc714mr17868692eec.7.1798184900136;
        Thu, 24 Dec 2026 23:48:20 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:19 -0800 (PST)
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
Subject: [PATCH 6/7] media: cadence: csi2rx: move remove() after the PM callbacks
Date: Fri, 25 Dec 2026 14:47:48 +0700
Message-Id: <20261225074749.299670-7-congnt264@gmail.com>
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

Move csi2rx_remove() below the runtime PM callbacks so that the next
patch can call csi2rx_runtime_suspend() from it without a forward
declaration.

No functional change intended.

Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/media/platform/cadence/cdns-csi2rx.c | 26 ++++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/media/platform/cadence/cdns-csi2rx.c b/drivers/media/platform/cadence/cdns-csi2rx.c
index de7cce76397a..733ee3da8333 100644
--- a/drivers/media/platform/cadence/cdns-csi2rx.c
+++ b/drivers/media/platform/cadence/cdns-csi2rx.c
@@ -1020,19 +1020,6 @@ static int csi2rx_probe(struct platform_device *pdev)
 	return ret;
 }
 
-static void csi2rx_remove(struct platform_device *pdev)
-{
-	struct csi2rx_priv *csi2rx = platform_get_drvdata(pdev);
-
-	v4l2_async_nf_unregister(&csi2rx->notifier);
-	v4l2_async_nf_cleanup(&csi2rx->notifier);
-	v4l2_async_unregister_subdev(&csi2rx->subdev);
-	v4l2_subdev_cleanup(&csi2rx->subdev);
-	media_entity_cleanup(&csi2rx->subdev.entity);
-	pm_runtime_disable(csi2rx->dev);
-	kfree(csi2rx);
-}
-
 static int csi2rx_runtime_suspend(struct device *dev)
 {
 	struct csi2rx_priv *csi2rx = dev_get_drvdata(dev);
@@ -1095,6 +1082,19 @@ static const struct dev_pm_ops csi2rx_pm_ops = {
 	RUNTIME_PM_OPS(csi2rx_runtime_suspend, csi2rx_runtime_resume, NULL)
 };
 
+static void csi2rx_remove(struct platform_device *pdev)
+{
+	struct csi2rx_priv *csi2rx = platform_get_drvdata(pdev);
+
+	v4l2_async_nf_unregister(&csi2rx->notifier);
+	v4l2_async_nf_cleanup(&csi2rx->notifier);
+	v4l2_async_unregister_subdev(&csi2rx->subdev);
+	v4l2_subdev_cleanup(&csi2rx->subdev);
+	media_entity_cleanup(&csi2rx->subdev.entity);
+	pm_runtime_disable(csi2rx->dev);
+	kfree(csi2rx);
+}
+
 static const struct of_device_id csi2rx_of_table[] = {
 	{ .compatible = "starfive,jh7110-csi2rx" },
 	{ .compatible = "cdns,csi2rx" },
-- 
2.25.1

