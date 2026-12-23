Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032402;
	b=eqTtMoxBDTZ2p5DkJK9orV8zH74fACBxhm3hV24DSaszUW1qrLmYEsgZnd930XJFMuvo
	 bM2XC1iS55jQJ3YmFSLOEXt5XHmJ/p/W+ZSS1YHreEl+j2D69HNtZR5IHfptm8a00+Gj7
	 tI/vSbLP9c7+XuehrXOSzqm7TgL7JxdMRrpTEWPIK0wm/rw2YhhCR8RSKnPIMXpRdhjfq
	 tAxwqQKCkVz2toa78l0IZkLil3FceuinCU1gP8xjtUTozWA0Eh0MIYRxJuo7xxAhikEmv
	 GnNgIow5280ohyLZzuZzvZmai6p9TP5J7Syd2SjjWKRrTE6rnbdPTdnLZLJg3GOhPZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IJjngRW4fbsS27swGI/przwKAidNPekKcaGmRfDDsOQ=;
	b=xEsbMQgV4BOSvvw1Os3QaZB3Aud4LxVqQ6sY1rQp4tiE1wk+NCdwMuu+vZMEvyciC94c
	 ufyYO2qzcvp+JZZeDeuRrtlnn517Xn0cCfmaZUjlDWdiFnRHJNAhXVs1RNFb3H7OUc7FU
	 pYhiwcKBOdppaA1WsBH2UdduaKC3ZcjPhS0jGPBgGBnzRk1ZwyiKOnLtjZbgUUiMBSh7x
	 TVgySs39esx1JkD5Mtdoh5Vv9Fg5tLsAVbx8LwuMCoL0ag3eMFCBcqwL4vJs1RCs0Fs+f
	 8i/WenRgLbe0ADmOBPMRwWMrioMqGkIQeAyL0tK7EH7NO1IkkCRoXW0dFm7ijsAKzhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=u1BO+tN3;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F4D606A6B1
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4F4D606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=u1BO+tN3
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c599178442fso284287166b.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032400; x=1798637200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJjngRW4fbsS27swGI/przwKAidNPekKcaGmRfDDsOQ=;
        b=u1BO+tN3Cqi973RrZZH5CPWlu9KxNaH3cvfXj5QMKVi/LKWa3DasZZft9FXj2CDE94
         rLma+csvKK/Q4AQFRnf/Dif7kU3nfMSQCEScThwBIlzWkmKIBh5o3N7vgalpCneRAH3h
         Gi44luWpoMehGo/QS5FtWqTuXxPbq/TMYvvcAh2tHO2GI04iDUd5Sde+rClNwBIJ4Wk7
         jRjSR8JL78ALKi18Q3iWvbBJRRzLm0JEmYwzGL6+AikguGLgV6mYwrX0jiasmtBcbhQp
         2exnSXDn7RyK4igKsdjaKJcoDPxY0I6dGAcxjRvVbhiFtqPg++n2k7wA6Q4q0iIKmVR9
         DOSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032400; x=1798637200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IJjngRW4fbsS27swGI/przwKAidNPekKcaGmRfDDsOQ=;
        b=b3d8AHsaRrB8BNYwjCn0Ueu6WZOqnEVW2OfJukefm1coMplBQK5uu+Z2K1IkFs07ah
         qzzo8uFrHh5N+JdGoj/rXz+e3ZX3CGle1bbrgqvienRr8Hc1HufwyrTPR3SdZ+4f7BVl
         Q7nm3ZSSwZllkjH3zDMeR0WYBruCw8fEt9MPAalLOj0jZ3FUgWb7Us3JvfkxXbuXHGdz
         2YESbv669mZ21xXnu881nsCDaPJRobu+XoMLmKHArXLLflsxeYHBStqg7TBjBfX0uQ9L
         cbtVfHHSXqOdArZikpJWtm+tBnq2yoHKhnWNkvfaymr7sAVi8Sfukd0utfG4V8hx0tUn
         vA6g==
X-Forwarded-Encrypted: i=1; AL+hErFa0ILaYXB5TJKjzur4NqZt8JW0t/ZxZMafAk8K4KSVd7KDn5+4hiPzithCU7TfnPTQ/ZULYZSS3F92BIE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmwQD1axsXSC97XJBRIoDE2a/d/02dkYXFuETdgVDN16Ux/8c6
	JZ02uxCWeaaLtnSTSPDFCkMEZ4DzpSv+e+GIwmAUemVr0ZEFyaJZWN3ZjX5abiEH8g==
X-Gm-Gg: AZFdTZeariRUNaR4ixy7GHWmZ/R8hGEcqYvi5q/wBtZ4VBtWdGnVGhN94emPqFtLdEi
	7r5ZZap2dai8uF3T+2NdS5+IG6tricM8HINwKMSDADI+z7D6rF0cH6nHVRIR9O1vPd2TnUqIbRd
	T4g8TFSKOWDCm97nmsIPTnf8MVizK239GeTt7G800X+JPCqdBoI4piqJ+3BVos/F10roeRc8Klj
	yJNxvsNXzpJNxX2LbEgrgv2bmBfNgqyZ0D16YipFGr5yc78EuRj9S9iGl5RKVOv6jP+ECnnF2IY
	v/cmPdE4o1j2Iay5OBMVSM0Asj+m5s93bZdme25XpSWj8ZflfQXo/5g2kkTXv570tJKzjNzLwTh
	xPuQ2GIxq70iO0vTo08vYvcA6T/3tHEquRN4Hfson4KKTAzCVq/pmgmZM728VgcoV/Pix5YVS9v
	w6mo451L5Co5P9urOydfdsjpzcpUE5x28R1ix2eSE9urDhMf4O4KSTLtgE/cUVOQuznrhaMC4Xn
	JOek7wk9IlUhgi98hY8uL1v73zFfEuZ8zA8WGLxWSGvWXQIO9of37tjFtp4v4Z2aChU9r94QHVY
	WDXp5oIq+hKl1u6eA+fC31UECIvQF1E6GGGrm8Io/lxdWkKmO4yAo6uNH9p095KJUJxBCDppKXx
	so1Zs74UqtU1SbW5rSFnjI6dVNWl7VCLfOHEeXYKk+5pTIqyri9kP8CdYzknLyp1Qcw7BbR4uPb
	bTlNd/NjHTTSRh3u0HiTPRWvdkLTvYLMkhz5sPmDuZHR3sdiFCuqOS/C2OrKJ7GIDLOUFmGM77b
	/xsB2a778cWAzdZTm3GFQum0D4dTpwjOJmmzdCNgiZpiYOuBho1nFwiLA3dEerpzPePJBHUs2wt
	QC0k3+6nRYc0Km3OMJAILJdqxvO8fJc5Sg==
X-Received: by 2002:a17:907:a089:b0:c59:9709:f357 with SMTP id a640c23a62f3a-c59ea5ff7c6mr400856766b.3.1798032400160;
        Wed, 23 Dec 2026 05:26:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:39 -0800 (PST)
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
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 04/14] wifi: ath11k: free the TX buffer of an unknown HTT completion status
Date: Wed, 23 Dec 2026 14:26:23 +0100
Message-ID: <aa9160a41d9f6d883a60f98e79b7bafe868c7e6f.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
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

ath11k_dp_tx_process_htt_tx_complete() warns about a completion status
it does not know and leaves the frame in the TX IDR. Nothing completes
it later: the frame stays DMA mapped, keeps its IDR slot and its count
in num_tx_pending until the IDR is torn down, so
ath11k_mac_flush_tx_complete() waits for it until its timeout.

The firmware releases the buffer with such a status as it does with
REINJ and INSPECT. Qualcomm's open source host driver for this
hardware generation (the WLAN host common tree on CodeLinaro,
dp_tx_process_htt_completion_li()) frees the descriptor for every
status other than the ones it handles, and treats MEC_NOTIFY alone as a
notification that does not release the buffer.
Free the buffer as for REINJ and INSPECT, and say on MEC_NOTIFY why it
is left alone.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 52154939cb056..e54e2cc199fd2 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -420,11 +420,13 @@ ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_MEC_NOTIFY:
 		/* This event is to be handled only when the driver decides to
-		 * use WDS offload functionality.
+		 * use WDS offload functionality. It does not release the
+		 * buffer; the frame completes through the TQM.
 		 */
 		break;
 	default:
 		ath11k_warn(ab, "Unknown htt tx status %d\n", wbm_status);
+		ath11k_dp_tx_free_txbuf(ab, msdu_id, tx_ring);
 		break;
 	}
 }
-- 
2.53.0

