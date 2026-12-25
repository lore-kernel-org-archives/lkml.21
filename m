Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241782;
	b=1HgYEtfpxAfSg2c8r5cSYWfkW8US9o1//c8hFl8t1IRZr/M8b0NmuljZs8v4rOnM/SJW
	 A8/61WVNEPSLLKgAHHKJUmSEl/y59njVaI2lZOVFxBds/uG7bfVqMFIZ9E+eyzREz3zmY
	 g4dSe1D9ENTMXHR55upXPtepqINEcTGt7+ZbxdATOzRrOtvNglpkGuq3m9wxLomxmgJmn
	 77H2I2S4ZiWZgpP7LDgEGncqZWk5Glqx0rPjH0R7uX8XyMei622zuMddxVMNuKVGesk2P
	 tIHuDStPghK53WWnhKl04vvEaS9CmgNkFtAZYYIMYJP5SJNajFKwnLEOhH8J9Sudjng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cAAEPWYGmoZK2kB3XFh19e3PomkeKxjAyUV5iu+BIY8=;
	b=MBCqPvcReZ+rJKeCdenBFUro6GlfpFkPoNrV6gP6vPXXL7znvu/YPElLObLSOhe522yH
	 240shYPMdE8LLSF+lTHuzHX4HHJ5vsK1GHrlXZxjL+at57RtbeNjZVtUh+zgjwyJ3ycEc
	 A72iynA+Q3jbkJfUL1dVW0JMLHYYBmSB3qwIq5l3yZ3CMETy9CaVWvow1DJT47qXeuLg9
	 2yrgpRnj4nUZheeRtDZUCYPYVuWwU3erCPIDsruTVn53mFmwTwiAZZxcBnv/FQhCK4Ok+
	 3xEVPBF6M4boU0wQWYv2UHhczDRMsHEzGMvyynJWtdsmfQ9UzcGG/2jq+05rI2YONgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJr4eePx;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18992606A684
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18992606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJr4eePx
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eff4679153so3040706f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241780; x=1798846580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cAAEPWYGmoZK2kB3XFh19e3PomkeKxjAyUV5iu+BIY8=;
        b=OJr4eePxdNCxaBD+iZCAduKaSav0ALAZjU5ukfN93rxCPLJDqRD/g+R825ud3aINVS
         8id7hgGYe3GsHxP2geNfYlJlhlrcll1K2J4smcZSzdnHe3JNi9rjUgYoTOuXBWJzIli6
         9hsoBmU9QgsyaZZ5QATRWbkMYJ96zowMeWgewOiNPUHj6duYCDmjm6IyQiKPpTHYG6xG
         DQWL5yFsusxZ57a7dTMkM++VLJN1eL0/5zX4v7AyAzFgLB4Ku1JLB25nqmbErRxlW8Kj
         KtMJQ6VJw4Tud7uNcW5bV4p++FnDo5YTHhTM1dE88TrhOFAI3otm8Oq6BkDwHdXHyeJx
         MuSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241780; x=1798846580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cAAEPWYGmoZK2kB3XFh19e3PomkeKxjAyUV5iu+BIY8=;
        b=rpPXsTPa99uktO9/Ve7BHMjxks6pR31wBPildDFTxeI9Q64qq8D6DoH7qudkrSkS85
         7fWc61CKxbLhtSEkdqT6cccZ/ZBlLWB0D7AGKV9qcH2VLrjC0f2NWqqYRpJhI31727F+
         vNiqcv/4EW77fnAZw6qxtgvLYuMvFT1GeI0Nx9I6+UZe8DeIkEIZzkQ6wJKVDcpu9/fv
         RfV8/VdVSwHaL+bifJ93BMmhlhGoMHxnRxirZDhvB//v2HGYt0c0PLxEY0QDQetklVvE
         zuPUKJm2ml+jHpxnhfGhaz6eaiCa/t2cB1SUTWXgDY85MbMFqLxPa0NewJ+X1T3TYeID
         UgxA==
X-Forwarded-Encrypted: i=1; AL+hErHJMDXqMeH2yhwZJ+XzIXmmR9bamqtpw8u5ZozWbwSRZpoAD1y84OTEu9pm3pz4cN5TEn1w/PShRZ3OIxo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/pHmMZ6lEqS4tqLMjb9ue2Bz4ai2z7m/ADBtlhDwB05aA46Hq
	JSUwDXabu1QH3L3XtBn7P+zZktpfvbUSZ6Wzc5vV3VHMNOCS8VQ1g74=
X-Gm-Gg: AZFdTZfuGCBOzBBAqYATdH/tWt8a0FG0/PF7/tabkeYSzHZL3auiv4ZPm3HhRAbPiiL
	QXECEIM27EnsMhZipvu36S43BsBXk1xcXuA+oeydzuuUaEaTfZyaOGfSDOMU0jWqKpUQBoUiQgF
	/nL8kz12486u02no5UK7/GDdnKCf7EeDZKJqG+7MiTbZLKLuiBeCf3bzziFP9RHSuyeJreVJRGx
	MWo/cph9Kv3vh/CuP6cOt9RikqWrCtI0XbucYZCBcAm9rckFoXTcMH0ZHFhQ5nPkwag8pmhwAmH
	1E6WIvGomGB/MfWzDFaqqAON8HFlSGLkksTOopmjWWSV2FJKjdiXH4kJY8O7LPM6TSj6MDYSgvy
	XxOhRAPYfXZXsUWIwvvZmdBCKTAm01S5XvdaU48POzXZDyvuqLj+JjF2pm7kl7DeNSx54XuOsv5
	p+xHZZpVE8kK90PWFmrAeZ7PglF9+OnnIdKQWfNDgv0Eqc1JQm3HJ9V4xGAcx7bMDjd91VqRqzg
	y38OinKDsmvDI/L/HK8ogY7iwe5k+sOMYITsEOMhFhkftjAOi2lvJwBtTNrS2UAxg5aq9gZ99+L
	3qrCjFkzhfOWdzDp3tnyDY4oMREyQNi8t6cj8q4AO1cleScGHCELKpEJKgSAooJrJuTYXiC+hpD
	ze9Y0QqB0ErsXiG0wm2A=
X-Received: by 2002:a05:6000:4308:b0:4f0:29a4:e36f with SMTP id ffacd0b85a97d-4f029a4e3e4mr23501739f8f.1.1798241780416;
        Fri, 25 Dec 2026 15:36:20 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm37786889f8f.27.2026.12.25.15.36.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:36:19 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pengyu Luo <mitltlatltl@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 1/2] usb: typec: ucsi: notify connector_status on polled changes and port teardown
Date: Sat, 26 Dec 2026 00:36:02 +0100
Message-ID: <20261225233603.23795-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225233603.23795-1-gianfranco.mariotti94@gmail.com>
References: <20261225233603.23795-1-gianfranco.mariotti94@gmail.com>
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

Both ucsi_register_port() and ucsi_handle_connector_change() invoke
ops->connector_status() after refreshing con->status via
ucsi_get_connector_status(), but ucsi_check_connection() (run after
attach and on system resume via ucsi_resume_work()) does not. As a
result, transport drivers relying on .connector_status() miss polled
connection changes (such as a disconnect while suspended).

Likewise, when ucsi_init() fails partway through registering connectors
or when ucsi_unregister() tears down a connected port,
ucsi_unregister_port() clears UCSI_CONSTAT_CONNECTED without invoking
ops->connector_status() to release per-port state.

Invoke ops->connector_status() when ucsi_check_connection() observes a
connection state change and when ucsi_unregister_port() clears
UCSI_CONSTAT_CONNECTED under con->lock, and update
gaokun_ucsi_connector_status() to reset orientation to
TYPEC_ORIENTATION_NONE when !CONNECTED.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi.c               | 8 +++++++-
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 5 +++++
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index ef9b1c9ce73f..e1a50b87018e 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -1415,10 +1415,14 @@ static int ucsi_check_connection(struct ucsi_connector *con)
 	if (UCSI_CONSTAT(con, CONNECTED)) {
 		if (prev_state)
 			return 0;
+		if (con->ucsi->ops->connector_status)
+			con->ucsi->ops->connector_status(con);
 		ucsi_register_partner(con);
 		ucsi_pwr_opmode_change(con);
 		ucsi_partner_change(con);
 	} else {
+		if (con->ucsi->ops->connector_status)
+			con->ucsi->ops->connector_status(con);
 		ucsi_partner_change(con);
 		ucsi_port_psy_changed(con);
 		ucsi_unregister_partner(con);
@@ -2031,7 +2035,9 @@ static void ucsi_unregister_port(struct ucsi_connector *con)
 
 	if (con->wq) {
 		mutex_lock(&con->lock);
-		clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);
+		if (test_and_clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status) &&
+		    con->ucsi->ops->connector_status)
+			con->ucsi->ops->connector_status(con);
 		ucsi_unregister_partner(con);
 		/*
 		 * queue delayed items immediately so they can execute
diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
index 6a9d50c1c11f..23a4f2222fc0 100644
--- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
+++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
@@ -200,6 +200,11 @@ static void gaokun_ucsi_connector_status(struct ucsi_connector *con)
 	struct gaokun_ucsi *uec = ucsi_get_drvdata(con->ucsi);
 	int idx;
 
+	if (!UCSI_CONSTAT(con, CONNECTED)) {
+		typec_set_orientation(con->port, TYPEC_ORIENTATION_NONE);
+		return;
+	}
+
 	idx = con->num - 1;
 	if (con->num > uec->num_ports) {
 		dev_warn(uec->dev, "set orientation out of range: con%d\n", idx);
-- 
2.50.1

