Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184897;
	b=mzpiETcGIZ03Vg3UZwIyAhT0FWTTUHV0Bgn2j43Hxlv3WNGulr2sZ2fDSdlNREtcoTbz
	 w/cEL3jN03Sm5swuMfU60wjMjD/Llpf4x9WSJULDVcUPvPeMVomq3sE4stFB+r3S4G39v
	 NkN5DtkJTKlO9Jg/6BSHgtI+64ldZSs+BN0GYU3+hxmFJNmJA+nSr6Khg0CBL1tfyxAC2
	 slNXwwa01dSiA5jsVyyZayjCfMnzIQYjAuPrHtGaWB2MXKHDeWN6oo+5tv4QxaUNgkA7w
	 hdiEKHXtQ1xrThjLPZAE0J/o0u7XbjbaTLH3y5A9piBmJoWgF77Az3t3f38uYw10TOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mx2F3IbRs1oY5vDZATRtfVplzQlXWyGgwxMxTKx8fFw=;
	b=olZ5HbD6UPqIm8msrKPSXRYdZk/8KwezvFctymQiLaoBpVK3wT7Gte73sRCmfiO+S1y8
	 jDnNvLuWKWAgtmDUtQWc93ORphdAA0bGpifk/0cuKcDYc1BtS0Uu3rhQ7yZcay4crLTcJ
	 UZ1pH9f1P3qGY2gK8nnGjfqPwz9+AXi7qLzcNDJ7MUU3JJ3Gp1ccMQ6fqV6qB6HDbYFmQ
	 y/QBqkgurwGw6kofTdFKUcXq6MeoTwazkhZMOTBAC0oMR/03+43rtdT/JwvlEc4IopqrS
	 ufnVRNuJkoWNobP4ZUVWvmeOebqK+uJpR4LuV95M1Mq4NjnEA7vA//3+BXzGNL2hCKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yVevKx6;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91475606A32A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91475606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yVevKx6
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a456f1491so399101eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184897; x=1798789697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mx2F3IbRs1oY5vDZATRtfVplzQlXWyGgwxMxTKx8fFw=;
        b=0yVevKx6Kt5XudtD5ug4lRL0YJ+hmjeMsVSnEoD1M+Ipm1VL/y1xsqOG/df4VxSJcT
         o4MwajpRxU5Mkj1iiddYbFJKGq0hHEy30jxtSvYJ4QZgiKyyj+fK4J840y5SvGs6SFgH
         0MtIYBORKJF6SHdUqgpwS3ztpj4yywkv9plRfflUfkvRlTVg9ukKlT4Une/Kof9B1V4o
         yLGWvrS/9JytT6GTMWb2y4KUdta61jl7oRSZsRcCP3SnvuleFuDVJgI9oxWqwn6XfXzH
         cjHaBCrs00XDGOQPFX0DhPCNkgrI8rXpR18z7AVTDqkvrkUENUKYm5ZIqSxGrC/BKys8
         MNng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184897; x=1798789697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mx2F3IbRs1oY5vDZATRtfVplzQlXWyGgwxMxTKx8fFw=;
        b=KCWjKktdSBWxlUkrS6a5jtU6gtw6neNUjs/qjTYn6ZV+Vcc6CErHHLxamAnFnzR/l7
         n+D+EpK5G2VRKlMgYMmyHQl4G0d7T2hheu/ju3xagNlpdbj5SRDA0JGakvG9dydwqrAz
         EnAQK+/qdcxoNqv3uRFO7RfZZfwvlybSAo01/0vK2guV5JuDcGmTskStLBuA5EnYetSc
         ZdY6BiJQOowGQAaOZR44TotOgN8GF3s0DeVHhFgu/XCGVZoVge1plyfqTycRR3Nz/cCU
         M8iiua4aWatVhxMDBQZodkgYpAVde2g9MACYGbbfQkYRJEFiDqY6Oh7v9K7oua1bz1JX
         tPvA==
X-Forwarded-Encrypted: i=1; AL+hErFJR+STJ1yl67R0nCN1/EvKVripIX8EGL+t1R6BqsW4dgaSSt9/U1mSjOLVdjMYkRn6KQrNR2bSgE+YUJU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsk8JUmdg+1XLeSIzyJ9R73qG3f5CUUM/hJUKAovBe25m5f4S+
	F0+9YHJF4mjwdUckOtT3k8OBAGw8SQyRDRqKegbPgC2/eIfJh4Fh+PaK
X-Gm-Gg: AZFdTZdYCXUCQoqRfORQG7n75ygL7WqD9b42uxZ5Xc1iNFtsXIpOsy7O9BJzIqRX0Lw
	jlHmWFmirDzcKA52HidWPcoMTsddTt8LWJYRgAx5aRYGrwgad4xhYpbnEV91QSQofJr2NIYsmtF
	QEcPFyi+mh7xWU2SmMmlfQgT/QScbbTLudpuKGn7kQx5ydSzOpQRTAkoSfLbFxlvB5KmX+iMg/0
	zDSRUJuSaEPTPoOeErNaAwvpvJ0tEpdJvOcaFKIw7lEUWEsOykxNQns5Y/c+mkzy4Pw+FAXccHI
	7rAR3j+UheXmw82U5H/uldoF5l2fKobxwzcBiamBplSwjW4oTZkIvugt6txbx7dVHxxAPAyQLud
	Kf4DSfKXMV+6VSaAHnvM7FrpWH9QiyMQdh9qadbQE7pmES6h1GyXe9TFKciTiLT1a0w8febUoAY
	pf0QOOdyJhd3ZNPQS8giRcBDEKY1dCzyh8hOywjS9ko3qzieFWq0Mqaqin07rFgfUpl1Eunufx9
	FRf28UUY6llRsirDdN+kC/4XAm7jg6sLemy1oV4/+atiudf99JOK5Q3L9gTE/u0sRuLBDlwSVhy
	zkMd0TtczMkBWVY8QhR4bykBygEQW5/Vf0s4BZCqmwBtbg==
X-Received: by 2002:a05:7300:72c8:b0:386:688:7f25 with SMTP id 5a478bee46e88-38b182df476mr15173811eec.18.1798184896395;
        Thu, 24 Dec 2026 23:48:16 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.48.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:16 -0800 (PST)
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
Subject: [PATCH 5/7] media: sun6i-csi: power off on remove
Date: Fri, 25 Dec 2026 14:47:47 +0700
Message-Id: <20261225074749.299670-6-congnt264@gmail.com>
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

sun6i_csi_resources_cleanup(), used by remove(), disables runtime PM
without powering the controller off if it is still runtime active.
pm_runtime_disable() does not invoke the runtime suspend callback, so
the module and ram clocks enabled and the reset deasserted in
sun6i_csi_resume() can stay that way after the driver is removed.

If the device is not already runtime suspended, call
sun6i_csi_suspend() and mark the runtime PM state as suspended.

Fixes: 69b80659a728 ("media: sun6i-csi: Use runtime pm for clocks and reset")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/media/platform/sunxi/sun6i-csi/sun6i_csi.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi.c b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi.c
index af2a32c226a5..de01a59bff24 100644
--- a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi.c
+++ b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi.c
@@ -313,6 +313,12 @@ static int sun6i_csi_resources_setup(struct sun6i_csi_device *csi_dev,
 static void sun6i_csi_resources_cleanup(struct sun6i_csi_device *csi_dev)
 {
 	pm_runtime_disable(csi_dev->dev);
+
+	if (!pm_runtime_status_suspended(csi_dev->dev)) {
+		sun6i_csi_suspend(csi_dev->dev);
+		pm_runtime_set_suspended(csi_dev->dev);
+	}
+
 	clk_rate_exclusive_put(csi_dev->clock_mod);
 }
 
-- 
2.25.1

