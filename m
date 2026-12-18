Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594782;
	b=cXZbk0eowB07hpdDByorx5WIL4Gk8Om1TNjg45LkOSJnLQ4B/AD7haDk8woYN5GTjPg8
	 cHVR+kDnLMn+BBN6aaxJb1rmlmDt4If7shxuZLKCxfEH6DbSWbQMNtbhB37MxU+rYQR2o
	 p0g2GfB3bF1fx+z7OEw4712QJrv2XVCkyL2CBMhePm0pfLgBqf2qjMqzExp6KJhZH0BKp
	 vfydrCp7fkjqiT5ogYzVBugNkuMLWCGmQpMMZF4c3huNPztYC43Z3zmG0EtXk86f3IDd2
	 Xod1yZkdfxqwrOPy6Ip8Ui7D0xOExDiHVTLpHTgQPPpfAIMafGJJ0NKndRra/2oVU8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GVvJvl4tV4/ND0O1VrGNkXCGOML4yvWsDWqbNsx6Ve4=;
	b=epIF5VuY0zVyxVrPCgekTraoFiFCR4rzs4/SPtEpG/c4QaVMsMYtztwbE5w9fJqf8R1o
	 1Fdz2B7tXQsRwgDa1eFVLzLkYGwxmQb8gHxs6GdfsfFO2r2MOd92y4oZZ/1PRJYW/B0MJ
	 PQbwoEGuG0OPIgFwv74QAfmlwciNAhCB+i75ChPN6kt1Pl9rwaAgJcuzjvrZAIcMR/t1K
	 LktszZBVxWdKuUEklv/+pKxOEDZeOReVK5bVmzdWL9mhYGnfh3qboEVMbML6d9XqjH/8O
	 9JGfNEYrByfJE5NBeM+dRbjPFqCT5ON3+f+PdFoFPZs/gPW+j/aiY0J5W2NSKCEvXfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=dF1AZm64;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8114D60A2626
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8114D60A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=dF1AZm64
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55e785b41fso272875366b.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594781; x=1798199581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GVvJvl4tV4/ND0O1VrGNkXCGOML4yvWsDWqbNsx6Ve4=;
        b=dF1AZm64s36C/ttjIHzTwt1VezqANFAp4uCcHXAT2HzdegZyl6cwOuDqhNxA/zha4p
         lg9xM18Ep7TCLJYv/120E1n/DyrHcJk6PsyqQ+zAIqpNrLdz1ELJG0w3mW1ThUBQSz2h
         LjwFpZGI5/nJPKq7Bqiufcavv3jec/s6q4ehK5q4kAze8qm4RYPe+zLlfdioUKxDnBhL
         ZTOpihNhADT0dbXv2DsBzQjYPtQh8nm6vwd7ZkCJ08uxhycg+rHcdq49bTy+fUh5RTaa
         sNjvYPi5wDEhIDK6gYL+PzhLSawYrbqU6GXYtlRd2Gi0s+6nFX1Mlm1EbgEwk0i5DZw9
         HqAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594781; x=1798199581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GVvJvl4tV4/ND0O1VrGNkXCGOML4yvWsDWqbNsx6Ve4=;
        b=CCJPDjaz6En0pajHPVftjSJUjbzUFrrDPyChUaerIFSMuA2zIC3tbrQ9kjQmkuzz0I
         s9f6ZmxDmHJdMT5AzbZzjCnhLR8Z419n1EK9jLL4Dn1MxKEzbZtG/xcJg5q/fxMplzl9
         FPsqsWTPNnWbS+jp4nm2ZZ6r8duUHyua1dVkkkO3mFAGraceDE980jXip61nS5fjhtC2
         Dh+uywALoW3QMRYvilOdJYaGkrkel0x2yF2soRUF02EfpO1hmsHeF8ka01rB/jEK30Uz
         MwaL7lWD1b1yY7mwSQbhjb0DxAjQt6wUJBKr0umEHCWdwEFQ3bW8JOkHqC6tFzXNTXlX
         7kLQ==
X-Forwarded-Encrypted: i=1; AL+hErEL6IuHrI4zFp1u79QGGN6d1MixEpiy29E9rAUqIzCBva3SNMtublIlBExMrzLEbQKE1rfLdEoDJd0f/Mc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwOYqOrPBuaJRIsWFFSriUA+77mQW/m+LCe+NkBEh8otBsiSDs
	sd79CsWszITI0wQ8a4t1roH3dK7+PpZYehnYAaA1q5o6GX3Y2FC7D2pWyJmmpmvPTA==
X-Gm-Gg: AZFdTZc4mUkR7u/9b21HGxOm6s/iM8+NuUrLR1qIp8OhyxAGlk2uFXuehAEndm2pYjb
	wzRYJ3IdAefsPjQ4RU3CKckTLmNTeiOTJ8N19XJAZXLpThwA5DKi9w5BWB2Vp91OEFR+G840Ymg
	KCjxJ1kBAAc+N3nYMJK4LtjZvwQUpvVgQoR5BVP2lL/CdnTz9EdJUS9WSiVE00ZmBjpNJ+QsFjl
	t1jqr8E127UM+M6tWnDhBDMSiY7kzz23Dvk/EI5zn3OjJmy59ZFVT3g6Kle6Vhr3pNEGTlhBXOB
	MXAL9MKN+SQdRuhU7APYdUikuhg2Omu9g3rvkD0njIkZkbwKBSE3VC8wo16r94v0PxE84nLQ6+Z
	OJ81DVhh5wyDHscdXhPFC4x8rOop8K3TZDVM5zVowvsRxNWZ27NNs8UnrHG9LPA4my1s2tZkn9x
	Mzt52VGkx/bemazZYuIcp6I9Wl+TheYg7ENCOdNDSC06QMj81YHIq0xul0uJZPG1WaG4tWc1wSc
	hTfkSiT3nRUxkHLdTBSwvq5lhMtNvpj4t4nChyidFRZXj/bRbpw6fnrtfIynZioea64tb088U5/
	3Wiz61ph/DTN6tGOV9z0r/Pg/OQdb5iOcy987FEtK7SPMF6vftzWCu6nY5LHUW2iB3PqIkMzxl8
	TjgL54CvDHULVVFGQr6GpMZYCNoReg4DgfHU1Vir7zaNSaLZVHlOxwUWSL+aiBFmg2ernkw+44z
	SOI14JcltCxc/BoqNGVrN70H3KMZnMQ3Gu63U9NsZLK8UCML67ka8n0o5bmHPcnfMrO2qjoijgh
	PvW1dKXv8rf/PAVU0Wgc9LOhGEOxJcEuohIoS4LOBCRutVzQDR2ldbiQdrNAu6oH3QMLwqZThWJ
	iU+cXJ+d/KjTjo/0sI2oCS96JyHnwT3kBZc=
X-Received: by 2002:a17:907:3d4a:b0:c52:4214:1de with SMTP id a640c23a62f3a-c56a3785b6dmr360614766b.45.1797594780996;
        Fri, 18 Dec 2026 03:53:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:53:00 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next 8/8] wifi: ath12k: free the TX buffer of an unknown HTT completion status
Date: Fri, 18 Dec 2026 12:52:51 +0100
Message-ID: <20261218115251.1475297-9-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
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

ath12k_dp_tx_process_htt_tx_complete() warns about a completion status
it does not know and does nothing else. The completion handler has
already returned the TX descriptor to the free list, so nothing frees
the frame later: it stays DMA mapped, is never freed, and keeps its
count in num_tx_pending, so a flush waits for it until its timeout.

The firmware releases the buffer with such a status as it does with
DROP, TTL, REINJ, INSPECT and VDEVID_MISMATCH. Qualcomm's open source
host driver (the WLAN host common tree on CodeLinaro) frees the
descriptor for every status other than the ones it handles, and treats
MEC_NOTIFY alone as a notification that does not release the buffer.
Free the buffer as for those statuses.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
index d1c9ddcc0d1c1..ed5f9cd0977a2 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
@@ -618,6 +618,7 @@ ath12k_dp_tx_process_htt_tx_complete(struct ath12k_dp *dp, void *desc,
 		break;
 	default:
 		ath12k_warn(dp->ab, "Unknown htt tx status %d\n", htt_status);
+		ath12k_dp_tx_free_txbuf(dp, tx_ring, desc_params);
 		break;
 	}
 }
-- 
2.53.0

