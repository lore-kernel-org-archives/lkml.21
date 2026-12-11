Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005844;
	b=uaZGUZZlqhcp+8290n1PzdTFkDjabOupsSrADG3vZuh0wHXK7D1RvzCV/tnHzBO6kZDk
	 cVkWTRqGHZngqkpE3KUT/a3lQF807PuHQGzTnL5XP0o43WQz+iC0ke8aomn+N6pdsG/kc
	 rJZFc3BtSI5UkbLKCNUjy/2rP+TDVaafpdiKMkGej2nfJPn2kHISA5lxsbExRWgnMIJbQ
	 6jCInO08TJUeF7N26ILIFQXFmGDGl+r2WGXkD7CrgH4D2isTO2Q6gvFds6eWsVL95ppOP
	 peYicljYzqgWPKtugMjdTDHMjZfh4b4Xv+WPiRixgxf4Z/Ip/Pdwqm5xyzvxXiYqwhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b/v3Ro0aOFCqoYrXIisPZghH3NAw5hDSZaxGysCPYck=;
	b=pfjbWq+OPqOjhJNY2xTwEB8CGmXl4yaBSUriS1wRoZoIzweO/fduCcVNGy6volua2A7/
	 Zl8YUfoxKUs+4jR1QbhcOAOTabwxhm1qjjA7nbMsJv6p5bgZT4RdUqmeV2auvPZe0gnfW
	 98YHJVQ//j0TBq++UfQfqKK7EVxL3xGYKtwq1Qwx7ppHHbURcgv31cfDM1gL9fPrql/0m
	 Yyjsb8x1gp7RfrbGDs1fi8f0ZQhtV1/9c/HcqsJQCMCC3MYFffvcz3bSHGF6/jDl0kaXE
	 s68nDtsWLNnXMOjE33wf1sfTxDU0Yp7CbxBGUSpo0PxaJflsBeJenJhZphVsLHe/I/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDhUC52y;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C03606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C03606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDhUC52y
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-49d05d51553so8108495e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005842; x=1797610642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b/v3Ro0aOFCqoYrXIisPZghH3NAw5hDSZaxGysCPYck=;
        b=rDhUC52y6ADuTVCcYz22vVA22wb6xPpwLw6X3zQhQ0N4CqqUVvg0zo7aD8zq9/m+oY
         0JfYD3DBLTF76mrgtazqj4csdDgj58xK6jYphDJFaqhLH+giks4WhSydEA20kmh2AecG
         DWME+3d0ySyo5zl67D3ScsXEflaP/znZplkMjwdTodyvYpueNvLULnHbEqbOLmT72xm3
         YQ1ACIm3x7hG9fFgWoyRkuBoRBxxFUb/3KCWYFhJWl97ubYqiDe1G84eP/GiXwZLAIGf
         kOWg4UnMzet4ISSVrLZw93P2+ohY+YIi7oRDIbfANAgoxXgIzIs6Dm+wFw3kbtlTIRIZ
         fVpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005842; x=1797610642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b/v3Ro0aOFCqoYrXIisPZghH3NAw5hDSZaxGysCPYck=;
        b=cZy2iJ5KVbw/8ZG0pPDYq9JmsIuRx6GZfoqRbdDjuFKi8R2Y08nnN/DFEk61aXvj9/
         xl+9Sm4Av/yeslyIhFO1IDf/BFNW8ZgT/kO1tIuocuV/gIiXeSGcL715XGSZWg3dv9sF
         FICEZToiVBGaB0GbS/1/H6Xjn5YQCN60HQVTg4+fckfDFd5dwXLLd8W0VPx3SPqo5ABv
         sRNuF2YMJWXvhxIukUH1hsWWzv18JcsoRcqzTk9S9G2vfzo5EM+OnG2DA8Li7oaldNJF
         /79lLv43HfdsaAUFCs/fejcmShnLZvcN2kb/AoX2nrexGBcDRC3aGt0XBtIiIP2Z17yE
         fy3A==
X-Forwarded-Encrypted: i=1; AL+hErEEd1P82WoNciuvVmE8w4dhK/pj83GvvCamw4lAcPCBdhQTRVK7kr+xe6TwxRs+DKtGjAJhtZgRc96ja8o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7eO3UzbH8B1n1S5RXT6bCWGQWGcvgKwSPMOYkgoHeTrrF6lZ8
	wVgREGOdpCn8YmD/6W61UXV/6yFsu66Q6zsgWMQYeKEQbFRuDyNf5IH1
X-Gm-Gg: AZFdTZcstCiO95Ghr7wIaMgiIL8LoGNC37T9rg9lfqazzoMnJFtvZeHA4aPflhZKUqa
	Wu18pKCZ6rpa8LnxCbZMM9P6hz6FKxcEQ0y8csef+t01/NmtBQfRgH9y2pmAnYFYzhxR+ofQLNQ
	YjUm8i/zUE1aMtO1EdwLMsFteERNFvyA86f/uaWdhDRqCU+cB/N3jtN5nZeZpDmDlPNK7VmE08c
	1rcWufc3eDjNMz7JCZqyObqhznHdaqVy22EPTko5kMxVVZTj86eoaSrBX8ce6GCbJ/7f9/DzPfA
	JmDYjNmlSMAfkhsEBl78QoALjo2v2tzmzAUDT56piw0XkmMQHUrxqKZb10qpsRrUQi8JEMXI2oB
	h0TNpE5hBPGglkQSA91G+56LASM7XaIowBgD8JO26QtMy4GDRXDuNKKBSxUEwMNU0xJzELsjFGc
	GN9G+aicffFfwhRGahE9maTddE14Lgj0xgOuaseyQBfscelsPPIqq7b5iTo6XxyJ9ms+CcRduz+
	DGd00EM/LzIx6DBrgdYbhc9otzWvthmHvBr9xcbhKgeiYOXXH+cCt9ugf1oH7opAl5ciyOj8/jM
	DnCYxZB83kdlefRPCffO6KtLT4jeM/z610XVilIv2SQCh4lXLIWJOLRslem88jBsua3REJF/Hg=
	=
X-Received: by 2002:a05:600c:4e51:b0:4bb:e63a:eb62 with SMTP id 5b1f17b1804b1-4bc27be15b2mr56793295e9.30.1797005841711;
        Fri, 11 Dec 2026 08:17:21 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79e417sm48067555e9.11.2026.12.11.08.17.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:17:21 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/7] usb: typec: ucsi: Disable notifications after unregistering the connectors
Date: Fri, 11 Dec 2026 18:16:03 +0200
Message-ID: <20261211161608.1773-3-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261211161608.1773-1-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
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

ucsi_unregister() disables notifications while connector work or a
partner task may be waiting for its command to complete. The command then
times out, and canceling the work or unregistering the connector waits
for it.

Connector changes are ignored once ucsi->ntfy is cleared, so disable
notifications after tearing down the connectors.

Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index ea8a8972317d..e1f11f7482f1 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2442,20 +2442,18 @@ void ucsi_unregister(struct ucsi *ucsi)
 
 	ucsi_debugfs_unregister(ucsi);
 
-	/* Disable notifications */
 	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock)
 		ucsi->ntfy = 0;
-	ucsi->ops->async_control(ucsi, cmd);
-
-	if (!ucsi->connector)
-		return;
 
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

