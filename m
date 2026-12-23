Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026358;
	b=XtPzsLTjihydp0XUONnF00ivF2zYSC7sZaUk6Q9KRBXTtNEIksdamw6eDlxHeMWNyc2F
	 7inTC3o4DcEk5gvliZIPNP6gNVitaz9FbVDe0ZO+0kaCdWOSHsCC/JNmBaolk8J5TArhD
	 XPrnmbikPfrjaTihg53D5S0W24XFM9zHSno4Tmn283hSHuSv7KkfnpiLp72cLBfmOqB7l
	 bURzYQbakldi39sb0y2wvb+nvDYv1+EVwPMmrFyoNCGlpAizKYzUAseM4AwPgp4FzmDp3
	 XTwvQDth8YAjIg+Nq2ixTDyUxUQKx/wsP2vhgSOMKwgn1z7ZmOfmof04dcqcTa6fSLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8kCtt88lFaq9aUm2g+nlll0JwNrrdf0si+x29IC7hyg=;
	b=felSiYvzIEbA+Td1GZb6waVwRrJhEA2ZacBlSETh4BxKPUe6LG9pSZm3YnXqHHtaKdOm
	 XXumYk1QFTC7foGnsF/hfQqk4yKN9Y/jXVAhzdR/5oaKlAoFILvke6j88SkGrmQJa7dkF
	 AwNj/RSurHvQ/ZrH1XkZbTXvAC2T+DB1SQTjl9if8APkbeHHcbHVofZmMVsjZgQYQ7ND/
	 WHs2QReYHEY5/r+SHE0X/eSP2zu90UJ45004hDY+U1jFq5/tpLD8SrD1Gy0L9X2naW4wV
	 uUpDXcJHxHgLEfP7/6AiScIiXH1JaPPlCwZS9h1oPVKM8DODoRMxeN8log4fpA7C6IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCSIQ7IQ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 393E3606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 393E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCSIQ7IQ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so895136f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026357; x=1798631157; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8kCtt88lFaq9aUm2g+nlll0JwNrrdf0si+x29IC7hyg=;
        b=pCSIQ7IQUtPyTazDnzx3fAZj6Nzv4yO0Y49hCWctMScPO1IDA62ueJS/8UK6JQRyVO
         33oTmbFHCzSkltFpSYbRMrsMljx2LlboCqbJcYCIEjuTe5V3rlyzUnBfYY44O3CVf6JL
         Lr3Oxg//TQuiShN8zvgprCZbcThIUmZe7MNzXEasQ0Y0jYXdIRqBks+MrlbLcu+e62iY
         luoCikdGvilo4l3G3GNksmaPGfb4+V/5s7K6mxMKhurwrb+i1fTR93nsFax5iMbDVSF4
         NA28vfNiCNfbIyPfeiBCaWJ7wR7hXqeIagn2bCmHolijm5CoicfR3W2DhTfvHId3o5lI
         DRAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026357; x=1798631157;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8kCtt88lFaq9aUm2g+nlll0JwNrrdf0si+x29IC7hyg=;
        b=cD5OjBwKIL+CGVVPnkTS4tHN0MpfwGnVJ+w+EHQVHSi10K5XSHEPkKX2IqgvnWzQIe
         L6jF0RnNEXP7WEf9JtPTIYdw8P3ApO64p+lE47YBBJofzQol939t7BAiqWC20EKHbkYa
         HPJVNfFQxuj/dud3HNweqEBtWjUXib7e0Hs1ryyPVHag7aZgU4NYnWwPvPo5seAQxMa9
         aXxucZ1V32nNM6qFyjtO3BhAOX4U6byfQuUUSrVu4rVVql7CGfzBpSMt62mEOnjpgbjL
         dDiW9fobckCsumMaicq8b08IeNweA0Pt3AX+XtkdtZG9GP3BN1dMpYugkkheN/q5snWK
         NMSg==
X-Forwarded-Encrypted: i=1; AL+hErFYjHiuBOpAvd2rqJjKbVbVbdAVzOu6iJFAZLehSD1WV8+kLKSO2ViSLi6P2Sd88okBAH4YhdJ9h09wJ+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFor7HkFD7e8dC2YR+h6dvsY9GxijhxOpvdInSQik1pNy8ssQi
	BcurmMV8DrZy+UuxMvAs7QGfPEI7hVTk8JT4d/dBPGUHy6lNZ66yVaDs
X-Gm-Gg: AZFdTZeilRoZyy9K66oE5Oy1S+knUjSVMWGyXNLVguCfAgSUd6RSkqXIRR+G53KAWH0
	HAVnxUF/OrdHNKiLUexe5dfuzBcRbBvxKNZuHxfFhxYQg2ScV39AUTPsJBNCif/nnAxErqt7IW2
	IxmfaEjNxJNzXnFwAqDr0fSnBJdMqMCDjJkef4zObjMUoZk540f60kbMZZneUfWZFZxhsQqBehD
	ItWHFFtW1C9hm3+tIQK8HhWv0p6GD1YeGoXVvHnDncad0IJBTx5jsCgzeeevpTpquZ/MqlnZB78
	WPU4GGgt2vO8tFX774YM1sMD1/2h/DleH9WZergwPn9CaciX1GQgD5b0wk3j8fok2kXRaHbgbZi
	k1use4zS7XVRnALuzJ9HU4aCJkbWTxt1Ypaw/86FWeKHQ/Vtg+54PGoEkbGxGuXgfYWIdWaRbxu
	E4VjtSD9wCo6jA3yFYBOH1+4gALGX7HxTJbi6to8A9ynCSDygGIMZPiqFZQuYwl45rk95fIVGrX
	7uXLeq4RbpXum+KXEu422f9hqJMu6gKg7aAYMrYSJoUL04GP/feYET5Rvz6kEtu77n8FcsTQIx4
	CZejGnzYMqLXbrDhjeV5km4keU4Zm/H+/b5dKRRYiKeJtsLbo/Glt59xzoASroi0DD1d84Cub1c
	B7L4499AGKQSstbHl4rI=
X-Received: by 2002:a05:6000:454f:b0:4ce:31be:15d with SMTP id ffacd0b85a97d-4effe7c2ff9mr6949104f8f.11.1798026356609;
        Wed, 23 Dec 2026 03:45:56 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm5342558f8f.45.2026.12.23.03.45.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:45:56 -0800 (PST)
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
Subject: [PATCH v4 2/7] usb: typec: ucsi: Disable notifications after unregistering the connectors
Date: Wed, 23 Dec 2026 13:44:32 +0200
Message-ID: <e3e6175614d3b51ae83f81de942a016692b6fc32.1798025833.git.tvlad744@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ucsi_unregister() disables notifications while connector work or a
partner task may be waiting for its command to complete. The command then
times out, and canceling the work or unregistering the connector waits
for it.

Connector changes are ignored once ucsi->ntfy is cleared, so disable
notifications after tearing down the connectors.

Fixes: 74ce3e412748 ("usb: typec: ucsi: Optimise ucsi_unregister()")
Reviewed-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 0ef695cdecea..b76a528b4a45 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2511,18 +2511,15 @@ void ucsi_unregister(struct ucsi *ucsi)
 
 	ucsi_debugfs_unregister(ucsi);
 
-	/* Disable notifications */
-	ucsi->ops->async_control(ucsi, cmd);
-
-	if (!ucsi->connector)
-		return;
-
-	for (i = 0; i < ucsi->cap.num_connectors; i++) {
+	for (i = 0; ucsi->connector && i < ucsi->cap.num_connectors; i++) {
 		cancel_work_sync(&ucsi->connector[i].work);
 		ucsi_unregister_port(&ucsi->connector[i]);
 		lockdep_unregister_key(&ucsi->connector[i].lock_key);
 	}
 
+	/* Disable notifications, no command waits for one any more */
+	ucsi->ops->async_control(ucsi, cmd);
+
 	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock) {
 		connector = ucsi->connector;
 		ucsi->connector = NULL;
-- 
2.43.0

