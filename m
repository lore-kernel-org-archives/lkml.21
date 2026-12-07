Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662348;
	b=0RabCsLoJr4vE3cnQUToegDoF1SxqZbnN7PkLfL9bcgQu7+QMc3J8YQBUJSrWuRjXijD
	 gzpKzGY5nB2UwLcH0dD4JwAZfT+YcvxiJgkDuzgi3qwwZJ84CWEd1iPlm+bIBmW1w1+9E
	 uOzeVN2UX+uI5KUbNQMblnoqRv1fFiWfwLL2U1llJa35BDwE05QBmCLgh2xH6pWEGG3Ly
	 qGX0ze2HAjG3+2VZlAcPCCQEc3GH/m5kL+x/X/zQJxzlxvd+MS/fcIitwM8VWfP6AFqrd
	 ucgXAk+uFrNJk/ksw3GM0ddNjhGIZK6kbXyWWUch3sjCWturkoTIk12yP59Awlbkr0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662348;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=qbJQhk7SD8pj1PGIMD2CII3WcRLbRvHlRpCGmsharYk=;
	b=lbMcIRmIVuOPckwNo0YHe6XWr7zQl3H9kclFt838R6UgWaj5LGqX1qf3Qa4l1PbsViOt
	 A+UNKbK1HnQbr9gkFOVa5Xjq6ZlRkTJMqzWYp27revFPo37+EuZo13PYZciSk43oebpeO
	 XwtJvb4t0b9/gcgHr7cpO33toYEtS2U1g06siueC0qUKQnh7vUGMc9lsP6vxHVvSLUWwx
	 YN0qcwWn54v/VCxdeHU/F7oqeEZNspJlHCc3vK+0JQPKK4T1IWnDM+vnR4uDQ+R5uSjgY
	 Gf65gWmldD+y1nabGMPR69UUUhXEbeANOuPkHjNmhF5sD10JUgxMvN4yFhceY6qzg3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kYmZtef0;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14341606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14341606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kYmZtef0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 552764E418F4;
	Mon,  7 Dec 2026 16:52:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2A7A260435;
	Mon,  7 Dec 2026 16:52:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C337911EA15EC;
	Mon, 07 Dec 2026 17:52:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796662344; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=qbJQhk7SD8pj1PGIMD2CII3WcRLbRvHlRpCGmsharYk=;
	b=kYmZtef0zI+f8NYvuLQ2ZmMAxgMsWXrJMiZcBpz5sFKo69bcbCKVfKqK9Egq5rz0Y/6vNl
	78Sgaln2GdQ1o478EgEdzqFHa0lBSAnp52MO0a7hutiBSwrgKClYFYkTxliIafPiix3ix4
	wmTbRMwdZMmdq7uzl9OMdwiNfJjhcdfUvzgdf3q+dConvLF38ldIg0c6Nxj/I+xqVrSvJH
	Yt7nROY34tsTnXhed5DPKREiv+lQEcEO7zAAzEwnGkszl8ONsGGBRXZ9poC6JD1Gf9+y2A
	we7NCY/SulG8e+bPx8EydpR0l0PyjAlssAbgEGtdmSP5zAByz1RPJRVRi9c45Q==
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Date: Mon, 07 Dec 2026 17:51:58 +0100
Subject: [PATCH v9 01/11] mfd: cgbc: Fix use of negative error code as
 valid session handle
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-cgbc-i2c-storage-devices-support-v9-1-4fa27a0815d3@bootlin.com>
References: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
In-Reply-To: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
To: Lee Jones <lee@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org, 
 "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>, 
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The cgbc_session_command() return value was directly cast to u8 and used
as session handle without error checking. Casting a negative error to u8
produces a valid-looking session handle. So check if return value is
positive before to cast and use it.

Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260713-cgbc-core-fix-cgbc-remove-v1-1-79274ad62b3a%40bootlin.com?part=1
Fixes: 6f1067cfbee7 ("mfd: Add Congatec Board Controller driver")
Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
---
 drivers/mfd/cgbc-core.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/cgbc-core.c b/drivers/mfd/cgbc-core.c
index d1dee7b411fd..837f2eb3aa9f 100644
--- a/drivers/mfd/cgbc-core.c
+++ b/drivers/mfd/cgbc-core.c
@@ -103,7 +103,12 @@ static int cgbc_session_request(struct cgbc_device_data *cgbc)
 	if (ret)
 		return dev_err_probe(cgbc->dev, ret, "device not found or not ready\n");
 
-	cgbc->session = cgbc_session_command(cgbc, CGBC_SESSION_CMD_REQUEST);
+	ret = cgbc_session_command(cgbc, CGBC_SESSION_CMD_REQUEST);
+	if (ret < 0)
+		return dev_err_probe(cgbc->dev, ret,
+				     "failed to start a session with the Board Controller\n");
+
+	cgbc->session = ret;
 
 	/* The Board Controller sent us a wrong session handle, we cannot communicate with it */
 	if (cgbc->session < CGBC_SESSION_VALID_MIN || cgbc->session > CGBC_SESSION_VALID_MAX)

-- 
2.53.0

