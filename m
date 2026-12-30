Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634686;
	b=tZ4j0jnvWcELnbn8uChG6lObNzKme68bYsl2kAlqSW9Q2svbUlzYLu1JHku5V8ojOyBV
	 X3mzLP8t9agvuFVfi9fFa3Kmwkuf96a71OwJourLm2Sg/CMqP2UOXbSIK5M3Bzj2SvuyN
	 WJPpb2BINm2ya+AkixPJJjD9jiG5nRz4gzxD3GrFcokw8UzxgV2NhlmOpimdOGrSBAaOQ
	 DpCRw2tqnhf2XGDBOqzCjflVd5SH9sMI8Kn+28Z9T2nFxrPVtyE4aD+EDejAO/D7xN3d1
	 5H3sOXnLMooLoiiTusnVINtcVccNC/5/SAxbLGMNp5QtDVBnPtW9/YZLzkBpk9e4FAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QzKUFpJyvp6XvObojNjb9YNgeOYm9QIfI9G1HZezGa4=;
	b=KNPjn5nKQuPemn59Yt4c83GiR2LKioUCgkKmfcMEXm0hFbJwYb+sngdzXrZen5nrK5qL
	 iXeT/3QeMTaaA2gAv7xGcmP6eLGsB+w/S9FgbDTFpZS3l5Ea12x6Rw0+Vt9IkT3l/h/eo
	 RV+rEWm88AVx1shQ64zzbjT+ELQnuOtZQPxesc5sLzjyt15bYPp1gYD6mkyd+n2nR7rQ/
	 uRTb61FMgTjftFqto4EVVSrevkGls4fsaS6+Ocxux21jFtVU9REHxoCvs8ERcg6NwAhkW
	 gSCMy/a5oZIoS84QG1UPqnX9Qvbt0j8VwirIT9vPhGgRYOPoBZWteFmcBmYUuueIw7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--miguelquintero.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OMyuqZth;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7155A606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7155A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--miguelquintero.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OMyuqZth
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so6061626a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798634685; x=1799239485; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QzKUFpJyvp6XvObojNjb9YNgeOYm9QIfI9G1HZezGa4=;
        b=OMyuqZthCnvQjDWm4kBLJKE2LxdbMTaNuYGX73evRv3mbJB0PkvJB9/wc+DY1vdIAM
         afbxVQDhWrJbhkCW+lYtvU1xYNcIZMnt+ZVvoiANIpJJ2ya2G7yMtvlttcd2NVahe/yj
         UN6vtyoH44HL/LtIlQeBHgX4D81GGTMzIhuwcH+BYubaHegZsvebcqG7rf1YXk16Akwl
         IIGyH5H6kX+gjXsPqyv7XS6Di2tXF4ZnFYY4LOZcLoORC8T9/kQA68gvgnjipyo9CjsP
         2AsR7oscobT5qVVKy5K6/Qa8DvQOM4jJCBehbqhBKaQARlZux64VB5Vvt1wc5Y+otSuL
         xIBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634685; x=1799239485;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QzKUFpJyvp6XvObojNjb9YNgeOYm9QIfI9G1HZezGa4=;
        b=PfGCuhgsevqKCNyuQUpgRpKJrUXEB8mtxUjrdcz9oWmlU5vJPnIgEFags8IAB/qL91
         nxxzeIqhIC42PIA5ESFs/4CxuMdZ0Ph3ta3zzMST4ZbGL0I1osM0hK7ktJQzlZAzLlJj
         NEmkzfY1uKa4c+bxA2l2S+2Gmst4cUKcQ3FV2NwsqNhkNjAN//ncj+5dqikJvGDnaOu2
         rrEDBJp8Gbsh2XCvDLGSvCBkU+KO9uuPbQh/Jol5//nPiFiAnTD8NuScBSDnLSZyj4GM
         tF8CpbH3k28lDP6bwVz+BfOINOV6EQ1Wklcp/fLzAkHEfKKMKxOH57xAKTkspk9wEzPJ
         sYhg==
X-Forwarded-Encrypted: i=1; AL+hErHav1I7nyYpDmDmou7hNq3ucbEQbxiJlWhuAZSZu5PzykPzApMQYQm84TpWdUiMzrKrZZVvKM6f8yXhIuI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdYOR5ptOpITDHmvieaaPE2l58u1LURyE/lk795qCrCwvRbZ/e
	/EeD6BAdzwSXL2FZs3kfpFzDhb9G8J6NGwSOpt2RpjsY0lOVGogvdTeYmpaeRdrpFDAi1kN0qeb
	CGJD2KBD1+sQkbSzzDqrmbb52LserZY+IeRnrwg==
X-Received: from pfld19.prod.google.com ([2002:a05:6a00:1993:b0:8e3:bdf1:2d91])
 (user=miguelquintero job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2807:b0:3b9:ba79:fcd0 with SMTP id 98e67ed59e1d1-3bbbb0e7eb1mr17766488a91.15.1798634684680;
 Wed, 30 Dec 2026 04:44:44 -0800 (PST)
Date: Wed, 30 Dec 2026 12:44:30 +0000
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
Message-ID: <20261230124433.755319-2-miguelquintero@google.com>
Subject: [PATCH v1 1/4] platform/chrome: cros_ec: Lock ec_dev during init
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

cros_ec_register() invokes cros_ec_rwsig_continue() and
cros_ec_query_all() without holding ec_dev->lock, unlike every other
caller of cros_ec_query_all() (cros_ec_ready_event() and
cros_ec_cmd_xfer()). Both helpers call cros_ec_send_command() directly,
bypassing ec_dev->lock, and cros_ec_query_all() reallocates ec_dev->din
and ec_dev->dout.

When parallel module loading is enabled, a child driver or ACPI notify
handler can concurrently submit a host command via cros_ec_cmd_xfer()
while cros_ec_register() is still probing the EC. The unlocked
initialization commands collide on the shared transport and buffers with
the concurrent command, corrupting the EC_CMD_GET_PROTOCOL_INFO response
and leaving the EC communication state broken.

Hold ec_dev->lock across cros_ec_rwsig_continue() and
cros_ec_query_all() in cros_ec_register() using scoped_guard(),
releasing it before requesting IRQs, registering child devices, or
sending cros_ec_sleep_event().

Fixes: 0dbbf25561b2 ("mfd: cros_ec: Fail early if we cannot identify the EC")
Fixes: 5ffa0dbfdc9f ("platform/chrome: cros_ec: jump to RW before probing")
Signed-off-by: Ivan Chen <yulunchen@google.com>
Signed-off-by: Miguel Quintero <miguelquintero@google.com>
---
 drivers/platform/chrome/cros_ec.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/platform/chrome/cros_ec.c b/drivers/platform/chrome/cros_ec.c
index 5d0f5a9187b1..0540ad72d778 100644
--- a/drivers/platform/chrome/cros_ec.c
+++ b/drivers/platform/chrome/cros_ec.c
@@ -232,12 +232,14 @@ int cros_ec_register(struct cros_ec_device *ec_dev)
 	struct device *dev = ec_dev->dev;
 	int err;
 
-	/* Send RWSIG continue to jump to RW for devices using RWSIG. */
-	err = cros_ec_rwsig_continue(ec_dev);
-	if (err)
-		dev_info(dev, "Failed to continue RWSIG: %d\n", err);
+	scoped_guard(mutex, &ec_dev->lock) {
+		/* Send RWSIG continue to jump to RW for devices using RWSIG. */
+		err = cros_ec_rwsig_continue(ec_dev);
+		if (err)
+			dev_info(dev, "Failed to continue RWSIG: %d\n", err);
 
-	err = cros_ec_query_all(ec_dev);
+		err = cros_ec_query_all(ec_dev);
+	}
 	if (err) {
 		dev_err(dev, "Cannot identify the EC: error %d\n", err);
 		goto exit;
-- 
2.98.0.rc2.307.g244b56dba8-goog

