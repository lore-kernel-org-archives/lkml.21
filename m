Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026392;
	b=LTTOSgT4KCVsNxpwfXVNFLAVsURmAH5yUpzOiTWoON5AV0fJB5wPI44ISTLQdkEcGFRI
	 +KQ+FS1cYGp0Ys1fbv/TH3h4l8HAcifRBp3mnukAgxX5eXbKz3xn06yHpXa/N4oc3mjZg
	 0jNOX0BO9ELGKKXbO8wiWyIyrizpGbp28e2Jp+kYpwxIJsQXeJphx91MVSDkVNx/GdZ8d
	 i7hwNU7hpSIN0bFRrAshD0Hay7tRhdr1iAa7mpnEdsfRS3e8kw2e3T9/MyVLR/SJqVH68
	 6FxycikCJhXHDArk9mFt802cHbF8drYol/tAe7T8fSz3dKp/ctxS/HT4Ci1GDeJ9+Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bYg0k3VDC0fvogruTZzpq0+2yKRovsyxTaZu6vJAdIQ=;
	b=XB8HB+4uNSkAwlfLASRzmoz4VSmaAg+CiUwxOVSx/VPUy3Bog5L1vk9FB0yd5uQdM7H3
	 no6Le+86GY9tbdgDecGis8rBkVqDH2bz3wUKxz9ypLUbJnjn2twlGI/I3nTET1xLXhQcu
	 eajHEwos+ljLdsiG+7j4OOxQvSH9XCYKRs/Vn+0wE7Zd3Eii1n+OIesOgMJZHUqgv5805
	 9/Mui2uEOG70hsY52R4pP/m/DG6w3Wmg0V/evqxIqBc++lJhyb3J5nB13qq4ikK+7vF00
	 nh/nWyBMOS9JRvaNnEvkRcHRUQv43+HcDwH4faAC1l/PDC1dVL9pPCSaYl3AyDh8ofg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tb5dywVf;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EB5606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0EB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tb5dywVf
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso1268294f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026390; x=1798631190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bYg0k3VDC0fvogruTZzpq0+2yKRovsyxTaZu6vJAdIQ=;
        b=tb5dywVfDDKBvMcQlNJAYKKc0wSiMniQ2jWmkn5rBdWCJ5SQEv4SpI5CD1EhBobXkC
         Uv6fdD1tg70ESaIKeHH/jZIV7fP6NJ8ooPHj2ixupIqdsj1HKrBE91vZicWI5QUYOYkY
         jsfE9CR4A6Ssys0qqijJ7EkAFG8lmzPkBInVN1Bt7jat37604u1mrsToP7vtRZIBhwHM
         jUsPuTJ+T7W8wG3hFododrZWZjsbjTo2npR1eWIy8FV16sfN+c1Z/HZX+jEJu+r6i54n
         Qi9HYLnT6Oitq2RwD8hhZUWEVgOK3YZkBkYbR58sraImWRGEOtfRa2VZQo3YzZyp/fvz
         4QEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026390; x=1798631190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bYg0k3VDC0fvogruTZzpq0+2yKRovsyxTaZu6vJAdIQ=;
        b=TYUc0vJX/aiAFnzzc2dud7eVD1c/QQNhj2Ymbd7oAvENOukOxR9BoJWRLGhp3h9ej8
         9okkusn7NjxqSKP5pkJfb6CYORxmL2RSn0IZ3+XLme0fN81b5WVJM6wDq1c3rTRQ+E3A
         Da8qb3JMKN9yelVMh64xsOnUXD5vs3AkZeEKCoQilKf7BunJz+jn1K93kfUVkrUZlpmX
         szMVQ+2yTIcRVtk0JDZassAkRgiI4dpku3JZvt8L74lvzCYFXrNRVPwKxbJKejHe8UCs
         BHtVbnBANMIAN0z3QLIhVp7bjFBBhnF6U1lPE9miGH/eo0EfhFJ+r1m18tFn+gw0dZUE
         FZxQ==
X-Forwarded-Encrypted: i=1; AL+hErH98ae5joDbFr/tyI6G8MlYwpji/a1y1N83uu1k6uc/8C0vk4na3hPfwAFdjsrOYfywTFWi2TykMJ6WQhA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWHCS/+lFfF+kwwyG677xr6Fch3fgh6wg3JxjibiCffdyU/wj3
	35q+7cKzD33AOx3GUs9X/okZTSRgE8qQ+O0IBYUT1DqiTW4eGnLIgEvH
X-Gm-Gg: AZFdTZfeZD7C/7lhbgdKjtC2vUvsxq2sOn+Pr30oq6k55crhsMlMChnNiUvDxECJkN2
	xht/bnqxytOyA7jiG6HDiqnhR/YyQxiK5YJ9bVFeHcQZ+xQHhQt1Wwb/3qEMX0xEArnpO4lR3nj
	M1X44kP7+zuuS6Sdk91qRUUF8LQzt/6rKGKlWvVhIOJ+LQG3QtynIeCZXzAtTnOcwQK3UqcZqLz
	upp9VrcknKhNt2v+f48epANnlRh2/V3mioCPTe0CSTIlgBXU68d5ALK5dBCN9UHjrLZYxGVYkNv
	8Xfl0PRsYFspIEnms5dhtjdhr3TSiu8H22vwTaKk+PKZgS9rWOQpUgDIdyjcuHsUq5Bh5jFyswn
	Egatsu6Yy8DZ2LVky02O+CkTjM+6K2TQdLTQIWLRyvqyTImJJgntg2aYlngk18yi+KPBpmmgMIO
	u/PZzlubuf7RoHYO58xQG9cZJm104hz26avCgCMn+q4zuVyiEuwRj0dR6E/QgxC993WPEcN7VUI
	BNVgKTHkkKPtJm3DvRsZFQo4BddXV5ZvKKgGzozwkwOXRpsEv1vlUAEfUEs/+yXoyRcmHLK7fOi
	mahkh19ZGF90shgo9YGvV1RGJfM0p2zsG11VNtDZbI66t9Ye3GlaH/M4UujaBUSYcJMnLPduzIX
	i8rH3zsQ5h6L52acsqhI=
X-Received: by 2002:a05:6000:2381:b0:4a3:d1d0:a38a with SMTP id ffacd0b85a97d-4f00dbfc84fmr9498664f8f.14.1798026390097;
        Wed, 23 Dec 2026 03:46:30 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee0bsm9379339f8f.4.2026.12.23.03.46.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:46:29 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Johan Hovold <johan+linaro@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	Mingxuan Guo <gmx472@qq.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	linux-hardening@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/7] usb: typec: ucsi: glink: Handle a restart of the remote before the work runs
Date: Wed, 23 Dec 2026 13:44:33 +0200
Message-ID: <2bda33da3cbcb4e0a0452027c801bf1cf661b795.1798025833.git.tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <cover.1798025833.git.tvlad744@gmail.com>
References: <cover.1798025833.git.tvlad744@gmail.com>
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

When the remote service goes down and comes back up before
register_work runs, the work sees the service running and UCSI already
registered, and does nothing, leaving the restarted firmware
uninitialized.

Record that the service went down so register_work unregisters and
registers UCSI anew. Re-read the service state and clear pd_restarted
after ucsi_unregister(), and only mark UCSI registered if
ucsi_register() succeeds.

Fixes: 11bb2ffb6793 ("usb: typec: ucsi: Move unregister out of atomic section")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 2696e0b978f6..74b7babe5d73 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -77,6 +77,7 @@ struct pmic_glink_ucsi {
 	spinlock_t state_lock;
 	bool ucsi_registered;
 	bool pd_running;
+	bool pd_restarted;
 
 	u8 read_buf[UCSI_BUF_V2_SIZE];
 };
@@ -313,19 +314,33 @@ static void pmic_glink_ucsi_notify(struct work_struct *work)
 static void pmic_glink_ucsi_register(struct work_struct *work)
 {
 	struct pmic_glink_ucsi *ucsi = container_of(work, struct pmic_glink_ucsi, register_work);
+	bool pd_running, pd_restarted;
 	unsigned long flags;
-	bool pd_running;
+	int ret;
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	pd_running = ucsi->pd_running;
+	pd_restarted = ucsi->pd_restarted;
+	ucsi->pd_restarted = false;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 
-	if (!ucsi->ucsi_registered && pd_running) {
-		ucsi_register(ucsi->ucsi);
-		ucsi->ucsi_registered = true;
-	} else if (ucsi->ucsi_registered && !pd_running) {
+	if (ucsi->ucsi_registered && (pd_restarted || !pd_running)) {
 		ucsi_unregister(ucsi->ucsi);
 		ucsi->ucsi_registered = false;
+
+		/* The service may have changed state in the meantime */
+		spin_lock_irqsave(&ucsi->state_lock, flags);
+		pd_running = ucsi->pd_running;
+		ucsi->pd_restarted = false;
+		spin_unlock_irqrestore(&ucsi->state_lock, flags);
+	}
+
+	if (!ucsi->ucsi_registered && pd_running) {
+		ret = ucsi_register(ucsi->ucsi);
+		if (ret)
+			dev_err(ucsi->dev, "failed to register UCSI: %d\n", ret);
+		else
+			ucsi->ucsi_registered = true;
 	}
 }
 
@@ -354,6 +369,8 @@ static void pmic_glink_ucsi_pdr_notify(void *priv, int state)
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	ucsi->pd_running = (state == SERVREG_SERVICE_STATE_UP);
+	if (!ucsi->pd_running)
+		ucsi->pd_restarted = true;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 	schedule_work(&ucsi->register_work);
 }
-- 
2.43.0

