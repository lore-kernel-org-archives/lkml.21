Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392438;
	b=d4tX2Rd48EWzasgSNjTeurltoQE//V0o4tysY6Vbf1XZ4+2eQ3T/Ld6FCqORIuQxzAFm
	 QBw8wNDfLjVrYg54DYL02Is+gfu1A9clpSpEHiE11FfjPDs1AevvBq/cjkpKSc14Dc4iQ
	 y+H52HiJij5IlzeQVAYyaH6zZvvcHabBimBARQUZ5x7ncPj1MX3LqkJeoOsFfSA/Fy3Al
	 rjVZMAI9Op7BSdqIWnhygYoYYhZJSpaLX7m+YM+IWoGfTsv4TGUqG16FqH7XVT4VPuRRX
	 7PPJZIxzff8xxJpq82t/zdHXGAYuuw/BiH0eLt3235QX7HWlmwUt3Sz+UvnAk1be1Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TCNmEAlCTFVIVneptUMxo+twyf5bqag7vwK+JiYqtZQ=;
	b=KiSSJtWsSNXQ6xb6z4JyONhjoZnHdOkK7p3oGP6Q99VU4tOBATGwCm/IqUbBusgqlhgg
	 Oauwk+sU/T3+yVvL94uJw2IILPZuwlPixaLG+DVaS4GRUgJUUVcjo1Mb22T74sqUKXlo1
	 OkFaoBrZaUx1TLUPbvvmVde5+zJuS3VkXHtcOoKxuli+jbnEymtVLbllEJS0st7od2BXR
	 yXR0qsSqKeMkBy3u8NSXkcy9+cbLSxsK0zapePGTCPiZ1QLBMyMQQLtZ1l8eajewk5FI+
	 3N7aX6JkECuBn4RI6/wk8ijtdeV9igfd8Xy9+5c/Z2shRzQVmVRcfXAX9OOhRSVuGZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=isslab.korea.ac.kr;
	spf=none smtp.mailfrom=isslab.korea.ac.kr;
	dkim=pass header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fpzNcHfV;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D33606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D33606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fpzNcHfV
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b904d10882so463532b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1796392438; x=1796997238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TCNmEAlCTFVIVneptUMxo+twyf5bqag7vwK+JiYqtZQ=;
        b=fpzNcHfVRykq3ZxSJ/V4ne+hGT1+cymGgtjfRJmV0YAOk8tr7eWkCg19haz9hPLQnG
         Uvq1AFl6BD7ywHiNf5WuQGFwSHNND77QtkU3skJEPgJEebAmAwl8bkoM2XCfwj7+ASRs
         YZTejo6XMEywUSm4ec5KLHsXgtaSJl0gBPA/FYT1r+sF3/RCTJnIV9lC3jFf0ZUpsvOp
         UBOQsfLbLrI8pKykMcnRDZBoeKB6dqOtQSyHTeIEMsg2p+LGcKfqCLshoE4yIWSWprpH
         vDl5H15yKbBVRc7V253ue5P2Et6SgJRGoI5EAguJrk+9jNQXi4gPwkmmL8O+Aysawrtg
         +goA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392438; x=1796997238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TCNmEAlCTFVIVneptUMxo+twyf5bqag7vwK+JiYqtZQ=;
        b=frY5yg8AeG5DUMx6N5hA/oCE0to4cnWUNrR4/n0YBzf+ylhIOYDtWaWSbn1U7zdmrY
         uSsPOA0YCAR0qxPmI9Sfcw6MIA6my2AbGTwz/vUgiM+F3QEvssYfS5EJMKh6thZpnsDR
         1FuJT/lwEbyB3FMcF1isC4ZRv5UyJZD4NcHs/vTc6CvmsOJEGgvyevKJYlAeur5FWNvu
         3WTQHJeODuKx22S8jExUoxivsYvrgDr1RFm/YtuRVIRFRQmZjZdptn0CdCzrTsyHoVHC
         WjV8ELwq8sRatMyPgp8qocc5x7KQZ8Ueq52F3Foy7vUeBMY0uagIpGPWbXP1Lwa90y4E
         d4Iw==
X-Forwarded-Encrypted: i=1; AL+hErHhww63+LlYHxK57iaJK/tnO40rTHh8bCUZfsnSvtb80Uq0Hek5wTEMvSPQEHaexzuzcl4SmW+xNqbvInw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sfz3QtK+XjOyARzEBrxWdqrTdR/OG46TFKFmbHHe3fJ3hU99s
	35qy1MAV7NNLlI8cmMRUsCbrHsFkyI/7uXXdl2AMh84RgP0kkxPqVV9LEmWR9kAadX4=
X-Gm-Gg: AZFdTZdC04AHeUu9hwTCDZy0e1NdG+D1VbDJjYr68oY5XNwd4B3Nk5r+tpAyCYegoVf
	j3xaKDRSdIRN63/zlmU/S95uCfpB8QAAm2pMNM/xJXPmm/tS8DeSDW9+/712Pnf1+YrwHoTLaYH
	scot4gnF7jW8m0wXNHYGchbfs1vo/XuENgs6wl5vqa3Y/1RYi7xQkuytG/MImYjA6Dwz6Pg1hPn
	LPG/gWut1VA7keVPE6HwArwoEBmx0eHdMRZkrL2l01jnw5AcNWYqnk377g8+BzsJTruH289LVVF
	HyKytEc4hCbZteQYybrg4WH6UWVK02KTWZfKQtIDrmcCmRSG4r6EAt/azOmFLNGFfQcE07fFlrh
	m2jlBAv6kKOAJrIB9F7qd7itXfOeAm2iWOntiUNJq1E5gDjL2chzU3ZjzM7U+vKY5OvyjmoteSJ
	xKNMddO1QfSOKPb1GWN7PS9PaP96R1qLUbz+sZCrU2DDz0SuK1iEs6U62x/sq6HzQzW4kv4as5F
	ETIoHFQGscf44aSJzz2Tkf0nQgu6ZEZsX+GxcjHGyuoJniZ6qW0J/k4seuZ0JSjoCcJX8yuy22W
	ZGDx/iaj8IVVOxvJjs+jVTK7jzfT4VkV5EeBmwMOl+yRCpKS509yJ2o6XwVmC92cP7FRqH8NszL
	9ou151UCS7OYKH+8QRNUJDq+GkuMN6oj8fmR4mDE=
X-Received: by 2002:a05:6a00:a16:b0:874:706d:962a with SMTP id d2e1a72fcca58-8de2d720c3emr2028845b3a.28.1796392437660;
        Fri, 04 Dec 2026 05:53:57 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:d140:cd17:6950:d2f5])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de121f3f95sm1611157b3a.11.2026.12.04.05.53.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:53:57 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/2] nvme-fabrics: do not leave a timed-out command's id resolvable
Date: Fri,  4 Dec 2026 22:53:44 +0900
Message-ID: <20261204135345.2994739-2-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204135345.2994739-1-yhlee@isslab.korea.ac.kr>
References: <20261204135345.2994739-1-yhlee@isslab.korea.ac.kr>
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

nvmf_complete_timed_out_request() ends the request with
blk_mq_complete_request() instead of nvme_try_complete_req(), which is the
only place the host advances the generation counter that nvme_find_rq()
checks a command id against.  The id goes back to the tagset while the
controller may still answer it, so a late response, R2T or C2HData for it
resolves onto a request that is no longer in flight and completes it a
second time.

Stopping the queue first is no barrier: SHUT_RD does not discard what the
socket has already received, and a queue that never reached
NVME_TCP_Q_LIVE - the one carrying a connect or an in-band authentication
command - is not stopped at all, so it keeps a working socket and a
running io_work.

Advance the generation where the host gives up, under the same quirk test
nvme_try_complete_req() uses, and split it out as
nvmf_retire_timed_out_command() for a transport that keeps using the queue
after giving up and has to retire the id earlier than the completion.
Advancing a monotonic counter twice is harmless, and a retry is a new
dispatch through nvme_setup_cmd(), which recomputes the id from the
current generation.

Fixes: 93ba75c90524 ("nvme-fabrics: add a request timeout helper")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
 drivers/nvme/host/fabrics.h | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/nvme/host/fabrics.h b/drivers/nvme/host/fabrics.h
index caf5503d083329..07db19fc85a294 100644
--- a/drivers/nvme/host/fabrics.h
+++ b/drivers/nvme/host/fabrics.h
@@ -202,9 +202,18 @@ static inline char *nvmf_ctrl_subsysnqn(struct nvme_ctrl *ctrl)
 	return ctrl->subsys->subnqn;
 }
 
+static inline void nvmf_retire_timed_out_command(struct request *rq)
+{
+	struct nvme_request *nr = nvme_req(rq);
+
+	if (!(nr->ctrl->quirks & NVME_QUIRK_SKIP_CID_GEN))
+		nr->genctr++;
+}
+
 static inline void nvmf_complete_timed_out_request(struct request *rq)
 {
 	if (blk_mq_request_started(rq) && !blk_mq_request_completed(rq)) {
+		nvmf_retire_timed_out_command(rq);
 		nvme_req(rq)->status = NVME_SC_HOST_ABORTED_CMD;
 		blk_mq_complete_request(rq);
 	}
-- 
2.43.0

