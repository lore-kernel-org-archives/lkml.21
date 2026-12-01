Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114398;
	b=kDyU56B8wf4VCB1+ThEL+ooV8YbiP1N/6UwFAYYxDm2T0XnHetxz6ymDQZfQI6kdfT7e
	 6JTmtBg/wYZ9BkcjhscigizqgkRE6eAc4DUq9iRNRRJlGyRUBLaPDCagmxZCWDdQ/U6PX
	 4YRgKDC97FI7kJgUJ9xj8xykO8J/uk77umMGpQ1ep5q6/TWRbeqGFzwf2fXCBzRNoRK1r
	 gCgpwhq3M7O2FW5EaPeyc3fK7Pz9Qj2TNzSL2KqGtDcg9tgfGgjNNMv8tU7NBPIciGlUE
	 aoCiBrbYfdyP8t0XplPOumToYqzLtsIKF31M41cWr3dPYsfW3vuHNwDHJLQbfvmQe+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bo47jb/XoENKcIsK2ZJKvgpH6zLndnsQtaSB+3qD99A=;
	b=AqD7aWyaykW9kCBc5diEf9ujNbGuR7kOeESBQcAFoWhiCe50Tmw84jYZRfUl9dfNVsho
	 OvvNYvjA/pV2bL/F/qVKsJ6eqmDbFENJPB609TD06QFCpHdxnppweJ4zjeEckZZI4kJk6
	 yzCE/LAVJ4HiNavMKpZkjhwAoiCOxvf7jymmEe4U9DQTh7/EyfUKb5R1ZLgzwRuBsKXH6
	 KLIAeulooFI9ckgh418t0E/dZHDAXVkijpHx6RNIax9lI9ufEC4Rb6xTVu5eioAu5z++V
	 ZlMys7rNzvPFFmud2ub/sqp2IMe9wM19621u2cWB8v4xYd7WBvaEu/5GfGiqzXRWctw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="G1t/NHtP";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 706FF60A3822
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 706FF60A3822
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G1t/NHtP
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4b467581b98so106500425e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114397; x=1796719197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bo47jb/XoENKcIsK2ZJKvgpH6zLndnsQtaSB+3qD99A=;
        b=G1t/NHtPmisOFJG8FMWcsLdc76By/pqEO5N5bZ/oYkzC630WOC9jurFnNNZxdVrbuG
         Ok9PmlOzX+mtoUqKvXgoy1jY72Z566hiAH96gP0MyoYPfJAi/ehr8xnRrwrdVCYELrE4
         CGjf/4+keTg/iOlh74FUBN2IQWqIQDNO6zUg6Ps6T1BAKGMmef3Y1uVjZ204FzXredO1
         gYmcYWyE6OqjUl2xkEQ9i5rxw7lXHHGdHSWQLVtiU5B4+cNNC2GAwoGXdb69IKtdIom6
         lG1xq8arrtZEgsypXCt4Gj45u+1Y8MA6xOFuogUikMzidnT08mIZU1fMHnr+6GTXIYGF
         C/oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114397; x=1796719197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bo47jb/XoENKcIsK2ZJKvgpH6zLndnsQtaSB+3qD99A=;
        b=f9nmvCBRhwyvhK10tfd3Jj27MqeYpMRPnEA8mq6Dff//AmnFyVT5pQ+MgcYNe55GP0
         IIl+g6c3Jj4dV/tNxUvNSRzNXB3Lzq56v0OGQ74Wb8joepZhsDjSEde/2TW3/nSoGSxi
         Nx7XpjAKltVhasIQ9Owj7kN4qilL8YoZXS7CNqdRgndYHDGyx8Tbx9L1uJcqYYAe91aF
         H/RrJ9d79E9cgxCSrJMBP1iT3FKmeOORwBOLoCrjlgbIfF5nFvlXKE4PMf6GxFtDFUW9
         vtmLifwMb6g29L6EFjdVNtdrh8kFDwANKHw8MyN1e5ENY88RiElKP7US5DRc7Vu6FGDX
         b30w==
X-Forwarded-Encrypted: i=1; AL+hErFkhRA+n+ov+bVHZcq2eUizHxfjlKTT7wg7n3nZcHPnMShrF1TkD9A/I7wPM7i1+tQ0SLhcNQdSrzxrILQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/X2yCwNN9uaHjFdM5vfg2dSBI0fphlY228ZHAs0jqX2si8Ks0A
	9GY2Na1de+YTguoQNdnjN2Id8VnSuEYgp0+1nEkccx1Zuom3iOf904WsHbvb5tyPIvQzYsRXNbk
	4XFE7tCc=
X-Gm-Gg: AZFdTZeYW8MN74Hzus1Vb9Mf34YUzgNEBK/MWD5HPRsdJ+TO/X1Zyft9xYagg+1Xnxu
	VHIcSXti6bqon/nBOtHm2bTicioDYQkc9rIaFnCDruJ/coRasgi3Sx67p4m7V1jOTDWutoXL+VH
	yvzAoO6gglszhiBLlcd2wfLEAuopYsKRBMm1RDM7AZGAXgMCxWDs8m4BP+NtjQx+CfPqMF3s6e7
	UztwfOT5KHNflSslsev6pu5+KanZu3WAGatGEXSIRBWGFxUmDZWSmeDKFNQfsgOjsfS6JVz+mHt
	SO75VJrjHghCwc4isAtmusD+PlDjimps35C0YB3NCtGRC6rc4OYlq05i8dGFtxq50wxzScVpYlJ
	yX20y2B3gPqxU+efg5xoi8ZHxDQkZ0G0y8nUuTfZiiowFLNCc5v4PPiddHeNsXNjhKssamrugyb
	Scy/6H+HTCbrrzQ87zBQacLpUpeKW5HhSFr4U81AsTi2e8WTtaE89usFvPSMKTiCdt6UdHkTw0V
	twD2LMXNfz8YHo765sLzmwvkzkPXVE3RbPRcwNZGdyqfHzmeY/UMvHQa+mheFpSyL6bJ7rH5hTD
	+RANDAWcESMyVHuMvs9AH/wnkMCYR3LcNYdBrV8OopWxJjrAEmo+AStrEu9TYigAkmWxVxUin50
	eIAj77iItzDjb2EJqQE62GQglO2iaECKHam6J2RAaOt6Y9L8JBMSLKZVR2wYUsW7n9TxE/zODo8
	R/SD05MQbxb/j+5VTx//ZCYJqvjtYLk01chGps7F3D8VC0eQoFNMLjhyub6ydgGnbnK1g=
X-Received: by 2002:a05:600d:82e4:b0:4bb:6847:7927 with SMTP id 5b1f17b1804b1-4bb8882677cmr751763395e9.7.1796114396945;
        Tue, 01 Dec 2026 00:39:56 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1569431875e9.14.2026.12.01.00.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:56 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 09/12] wifi: cw1200: copy platform data into per-device storage
Date: Tue,  1 Dec 2026 09:39:45 +0100
Message-ID: <20261201083948.2283803-10-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

Instead of pointing self->pdata directly at global_plat_data, copy it
into per-device storage in struct hwbus_priv so probe can override
device-specific parameters without mutating global state.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 4f4bd668ebd2..2f25cf0028eb 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -50,6 +50,7 @@ struct hwbus_priv {
 	struct sdio_func	*func;
 	struct cw1200_common	*core;
 	const struct cw1200_platform_data_sdio *pdata;
+	struct cw1200_platform_data_sdio pdata_storage;
 };
 
 static const struct sdio_device_id cw1200_sdio_ids[] = {
@@ -324,7 +325,8 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 
 	func->card->quirks |= MMC_QUIRK_LENIENT_FN0;
 
-	self->pdata = global_plat_data; /* FIXME */
+	self->pdata_storage = *global_plat_data;
+	self->pdata = &self->pdata_storage;
 	self->func = func;
 	sdio_set_drvdata(func, self);
 	sdio_claim_host(func);
-- 
2.56.0

