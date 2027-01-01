Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813574;
	b=1IBRjULYR8o1npgPEVwKM6P3SAv0EJDQW1QvIWf7+9DWeHjG16Vdc612m2YQJXTr/zMY
	 2xou1FP8td2CQ+6YE3R0pokbJBpP3AwZQ9kHHhAyv4h06+hUNq61kGkKGWZl8Qy91La7y
	 RDAmV8aVqMA//eEiq6AIknKhaZnoSqy2stoS7SVl79v5Kg5hNOTaj0UI5CUYOEQo5uL00
	 dU3ADRnug74hjQmvFvMTAx4rYHD1rwnQaPj9xlrcNKeB87J1fgolR3WYE9otYuWTK0+ss
	 mj9pgQXfjNTE3ZykhdOKhTS12qzlucbcl8amXGL0ogvfLb6sU6WNPyfv0w+GfvdpcdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813574;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=aK8yEzYlR7O6qq/OaGAT/elz9lG9e3rsWLq+B6OPbdA=;
	b=hgPMp5QANKrZ4Y2Rp+PY9BBSn+gz2lOifg/38So0iifinj+F8lnAUQDI++RNtgeQYG63
	 pd4y01iqjaKkAbk9Ld7Ft+j0z19dBA+18Q5EcUMoi8q3072ltwt2Y3Y2bvKBdahQ+WpkN
	 OJNQO/ZviMceAw/ax4pSsKX7quZGwxZsaDxJkolDsgcXaiCHbeMhXBF4sNg+6N/McZ9yr
	 MJTV9wyfQALwQTLE54pDg27/S0yf9dxJniuFXeWnF3+2kfHaEtzaAZWyDXYKDh/z/E0Gn
	 w25faOZoS+oJyeuXOMVORzG9sN53w9w+huiqTSMq7SsuGxquXkWgOGFjDZY4Lo1A5mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A0m7MwVZ;
	arc=none smtp.remote-ip=95.215.58.198
Received: from out-198.mta1.migadu.com (out-198.mta1.migadu.com [95.215.58.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AF0606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 14:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4AF0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A0m7MwVZ
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=bISE9OHC/lQZQ8IlWThOa2MyvF8EeuqOpUa2JO4fREw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798813571; v=1; x=1799418371;
 b=A0m7MwVZJ3908uLJFgWdj+4ERpZRKNo7hDsa8PDcLsaxxMlDFT2MjOphgULB1ocOt2FM8NBV
 RRaca2BPKxOqBrbxSPKlv1kNaa1A5IQ2pXIT4FgZcaNhpfy+8MP160iTsgBw1HwKAQiu35Rd/D+
 PD5GOphrRTbprSJ86i5xzo7w=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fd42f959a1fc589f;
	Fri, 01 Jan 2027 14:26:10 +0000
X-Mizu-Trace-ID: fd42f959a1fc589f
X-Migadu-Flow: FLOW_OUT
From: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
To: hare@kernel.org,
	hch@lst.de,
	kbusch@kernel.org,
	kch@nvidia.com,
	sagi@grimberg.me
Cc: sreeraj.kurup@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-nvme@lists.infradead.org
Subject: [PATCH] nvmet: trace the Set Features Save bit correctly
Date: Fri,  1 Jan 2027 14:25:07 +0000
Message-ID: <20270101142508.3237-1-sreeraj.kurup@linux.dev>
X-Mailer: git-send-email 2.55.0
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

The Save (SV) bit of the Set Features command is bit 31 of
CDW10. However, nvmet_trace_admin_set_features() currently
masks byte 3 with 0x8, which checks reserved bit 27 instead.

Use 0x80 to extract the correct SV bit.

Fixes: 8d84f9de69ca ("nvmet: add set feature tracing support")
Signed-off-by: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
---
 drivers/nvme/target/trace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/target/trace.c b/drivers/nvme/target/trace.c
index 6dbc7036f2e4..5f83825be51f 100644
--- a/drivers/nvme/target/trace.c
+++ b/drivers/nvme/target/trace.c
@@ -54,7 +54,7 @@ static const char *nvmet_trace_admin_set_features(struct trace_seq *p,
 {
 	const char *ret = trace_seq_buffer_ptr(p);
 	u8 fid = cdw10[0];
-	u8 sv = cdw10[3] & 0x8;
+	u8 sv = cdw10[3] & 0x80;
 	u32 cdw11 = get_unaligned_le32(cdw10 + 4);
 
 	trace_seq_printf(p, "fid=0x%x, sv=0x%x, cdw11=0x%x", fid, sv, cdw11);
-- 
2.55.0

