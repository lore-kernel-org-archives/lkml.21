Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230199;
	b=CS2wxVh9zirPIEWwCiy0lww8I5IxUs7c2t0EmA4Wr8WavIEp/5ywk4h2sZx1AfLGRnG3
	 b/iq5wZVZaasKTN4kWViLwCPWyVn+7HSGx1pOUY+hR1yKioyhEAF4ZtISNc1ckPQzsFNy
	 QVNDHoFSk3WQM4cIfUwZp8VoUKz7DuSmVsevafb7k45MGsZNkSWXSk8JBblWV+8jwzaP3
	 CCIN6WTfUiw0IXAFmOfTtdXF9T0lUjmWZ1VjuvgQOKTs/BFnzQTbt+A/XglVrvUJZMoJl
	 OTWKf44cY/7t4zi6tT835EFstZOQGcHrdxw1aELUKkRRFI7QgtSqmen0Q42pupDa2HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iJVwsFZWs/BUEy23OWUPJCNbnR/unUSCZXmv3qS7a+E=;
	b=5i96JhJniRt2yDdn8LbapT33vPNyhUD4//+tT8SVILBXdC1pel8KYPaA26MGHR2vCIl9
	 o251+8/dOAtt3xrmH/U1vP0WOaRJgBiHSLwqdqAS2tehHfk5lhV186K2f42rSOdzKJuGr
	 6YUpjouIoKLuQWDt/EHPentOEgSKvsQxikY3IdlcoHhXUN1408QpXmDCjAfzyrqeQCZIs
	 UBabA6WQ6EgezDj1m9He9RuhyBPa4x2wPqAwABr9nNU3mTG+BliXB8quSy5fILq+GoQlS
	 XLxHqEZ9FYYtQdgwgYX6A6Sv3RUN0fw2PxXTGTOSsVfMH1WTTPbh1N/5uDeVUa8LWqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cxrSZdX8;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03835606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03835606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cxrSZdX8
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-537548b811aso106002501cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:49:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796230198; x=1796834998; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iJVwsFZWs/BUEy23OWUPJCNbnR/unUSCZXmv3qS7a+E=;
        b=cxrSZdX8iy/1kI8cLjZ4KXWXhLx8bs1d8gKaufjM+UDz76NFIfMMcwj8PBWKjyn2IT
         DcJTRSucfsRwi5Cvj4e9OlY0aHofSLR3rkQBLtkHdXhCEoDxNNCaoPL6HS4KiywH2TeH
         cqIm/uWCefU7xpbAB1/TotFvXNYcRE3xRCA+nfFP0elGbHnaE/pWL1tBqkTmnbm82iDJ
         ULA/LugxAAn0dTnXY2Om3arRS0bLy81orp5S+e3/h4VZSUY925vTLdc158fXFXzQnV9N
         k7stUh2ZPDGXl/UXCRnj5By7yYKCwbTcOKLr0g74X+r6lgnsPMRIPR0EoUtlpYWwx1Z8
         Pxzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230198; x=1796834998;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iJVwsFZWs/BUEy23OWUPJCNbnR/unUSCZXmv3qS7a+E=;
        b=u2RDyH2c36xj/kicxIou8P/evE4AjD2EdgjA+pJMdPlzfWoy+g5P8h4TOkwqSM7OhM
         mgEm3sfbMJtsdQkWNfy7OareMhCpbMeOP0FtI+L+WRQN+fnjGouRWCbb0zOLZO58McKZ
         s1ggSUZaX47gt8PZywi7pbQ6YuRItdSTRcF5ieMdfpXO7i2QnMsI+fAjq30GDcICwWdp
         lrQ3Teu/pP30ljAGjoEhpxVz4IEGNO/2xd/fTAzKIWwI5aN1R8wkz8pW7If7Yf+ZeOW3
         C1ZK33KUGCOxemsIW+ShyVEydlbtBi12sF/7lpyqR/9hcq3YJMwoq8Dcehj3f93/AxMc
         XrzA==
X-Forwarded-Encrypted: i=1; AL+hErHMRBW170adBEwPXsBYqwv56jkePrdlJTHTdbVtSseWBkZrUME4KHINV52Wf7U/E3JiXGECjnbQ2tXtxl8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8x9jXGU88R/QGU3yUmGaobQM5erqZ8a3Yj9tn50Ke2S6w0yMxV
	6Gps/y/eQpck2GAF/E/XOIX/WoY/3Z+01gZ7rYDbo0H3K6gcwThjZ3qenpKuE0cHZn0=
X-Gm-Gg: AZFdTZcGG91QE40ppOKSMDY+YhEPV9M0HlXAJrd05v70Y5HHXEzcMgg/sNlliHitdGs
	1qEjkRkPwfOtkGOEAaLnOwMEvndUyDSOXCiu86ATjKTmcRVbEo7iZFBMov2n+eSKfPz3Gt2zvJ8
	YY/BmTvnoEbClETzWxKzaSekbqtosWDdY3jGMNE6J7+aIYRUAUePATXKFeFQOE+mk2JkUQpTWVi
	t+s8T3fqZo/yD3Eam0ALBzSEQiVXmJjIwRBBNj4Ust90ReusT1mo6j/rgsnkQnyCE4/nOEfCTEs
	lJs4sa+AM4wV3Own9qYWkwwPrJGRuNsAkMwNnaXHvkl+qm2MuxzJI5KMqfQpZRrXJCCxC/qZ5yT
	RMl+eA/mq6u6q1q2l0iu4wr1XxY0dPhnlHSQNN1QsshJXlJPnMNnst9pnBy6+WDKq+jOm7/tIXj
	Tfz4b6/R/L4SJ3T2De/aLgUqQ2mUCH9nZTy+Mh6LS4gpzOjKLIwgJ/2EDhZb3cCbbRSnTMltWPA
	PCs0sXrm2XWLgaKpz1W38Qm6XRCwSkq8K9iQOyJ7hH8XcEeBzXTSZ30wNkraNN1GFKNn7pcrPKN
	524p1T8hSYXYd1tEGHnuWAVs/q3I1kPAXwO0ijjWlNqU1HppsmjqWHDogN1hd8WVo+iSQ3y2Gvv
	q
X-Received: by 2002:a05:622a:4891:b0:55d:25a1:72ae with SMTP id d75a77b69052e-55de6f3c3e9mr233453001cf.13.1796230197891;
        Wed, 02 Dec 2026 08:49:57 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921cf3d306esm3160926d6.11.2026.12.02.08.49.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 08:49:57 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>
Cc: Jens Axboe <axboe@kernel.dk>,
	Sagi Grimberg <sagi@grimberg.me>,
	Akinobu Mita <akinobu.mita@gmail.com>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvme-hwmon: clamp threshold input before Kelvin conversion
Date: Wed,  2 Dec 2026 11:49:56 -0500
Message-ID: <20261202164956.49925-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

nvme_set_temp_thresh() calls millicelsius_to_kelvin() before clamping
the value. From reading the code, an input close to LONG_MAX
overflows in that conversion, so the clamp then programs 0 K instead
of the maximum.

Clamp the millidegree input before converting it.

Fixes: 52deba0f02a9 ("nvme: hwmon: provide temperature min and max values for each sensor")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 19cc08c1a6a6 (7.4.0-rc5) in arm64 QEMU with KASAN:
writing 9223372036854775807 to temp1_max set 0 K without the patch and
65535 K with it.
Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude Opus
5.5; the fix was drafted with OpenAI GPT-6 (Codex).
A reproducer is available on request.

 drivers/nvme/host/hwmon.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/hwmon.c b/drivers/nvme/host/hwmon.c
index 406203d8b9ad..fd5aea5c5d9a 100644
--- a/drivers/nvme/host/hwmon.c
+++ b/drivers/nvme/host/hwmon.c
@@ -43,6 +43,8 @@ static int nvme_set_temp_thresh(struct nvme_ctrl *ctrl, int sensor, bool under,
 	unsigned int threshold = sensor << NVME_TEMP_THRESH_SELECT_SHIFT;
 	int ret;
 
+	temp = clamp_val(temp, ABSOLUTE_ZERO_MILLICELSIUS,
+			 kelvin_to_millicelsius(NVME_TEMP_THRESH_MASK));
 	temp = millicelsius_to_kelvin(temp);
 	threshold |= clamp_val(temp, 0, NVME_TEMP_THRESH_MASK);
 
-- 
2.53.0

