Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032401;
	b=kcNOEo86qZTnXCWqiSSNdOUEE+oX5NV3pAgzhri+WYBF/sre7y+vlmKU4XFdgbIf+Bmb
	 y6GVeYXM6dwEDrUOmv3ki5Yc8BrTQzVXjckjqpqj1GsADr5wo7J89cYs3WXww5iSStOlp
	 4I2n6MOpB7dT5iSJoeKdvQOgo6lOoBmvpgYmKDsCUn8LPU5r7edAy6bO8udhXgKBP4/Ox
	 kV3wRzc6FaAh9ppBAPYfcKgvHbb0oKr4grwd3DO9SPd0X9RxaB4WEf/JKhk6Q1qLbk7Ua
	 /zHLjeZWh2ea3g+TJzcQhkmjpte7v5S0DQIsk2UMach04A+Wo+hz6tYkJjHNJ/iCbGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+gxSss22x+fzGKKPAlN+nSbl+LN58B4fINnfZ2eO+sM=;
	b=luFuWfu+i5orMElgdoUsqd53hdOqKkWGnRuGCxGB2vIRDW67cD6/UuhhP4icsch4UJEy
	 xRzBuWN6CPDlLlmx7iS4Fk273+4r5xWeE61sycNdDFYbJGh0fogfBVBd2nbrtXx78DNzs
	 ks8WAt/Mj0NkbtDmv35oWr4xcvBtpaUn6bsTtb8fwD3fmUNbsQTgI7EDb8+0rqRfafdvu
	 EYOiAFonr1YX0i0P7dYwON6WKf6vysF9UxGfEo3tPSDZesgMhcjSo/TXV09Si3XSzjqXK
	 b22iJ4KPmI3xQddTV2ULEzKIrdcOTuKUFbzkGPU/HvS2HY0qNYmapiMNxUSSg/tySRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pxjs9jWj;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D8F5606A6A0
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D8F5606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pxjs9jWj
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso275609666b.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032399; x=1798637199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+gxSss22x+fzGKKPAlN+nSbl+LN58B4fINnfZ2eO+sM=;
        b=pxjs9jWj4fc5J5Ix8Ftng7ayvdufHPT+wznJdGYaoCTqJss3O1RekRXTwTB8teD0J4
         C+z1eYXtIVbSRxTZCRv1FX1t9ifHNMrz1PfCQjcfWn53S2suyYLKWFwXs/UM116RJR/q
         8596BRlk09MxkIAVXW/5Q7RvBLOx01zPS0kvTWoDasEXmejrjXS6O/30GlJgH1eKdoZh
         1vSbSnYlGcEH3oPc2rL4R43eogk80iDBLTwKMTPQcJK93fcO5zHN14dFuIWNAE5fWfHp
         n0wD+69Z5+XIn6iHZEwhngzxdsbjnJHVX9sP0SEQIvz4ahmak5tH3Cz5FtA6FefT89by
         2LqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032399; x=1798637199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+gxSss22x+fzGKKPAlN+nSbl+LN58B4fINnfZ2eO+sM=;
        b=ivjSO/IPA9QSWvhdHtW+RUYUOpbrUuD2nh7WFNYEBfwqC+z3B5KrLBjNaqYhKv6kr+
         Zm5TefSApR6mxKBhdl9qkmFDpfC/iDhLZvzWYyLHHvbuYhm3rStBnUBjFVh/RTlkPJTp
         HGWhof2v+Sj8Oqe+FaTp+IA+mjVIRgkVpVT3euhzsu0LVIWNFprPw1fAZ8kCKTZiaHkt
         nAKSHa/1QqBYbNxAekaHtA8W1DMy57XB5PJs41kaMCktWCPNGGuX8cTN15eZ75axfLTE
         qGcDx0qQ3oSSTIAUMsmFAkZLJ3Cu7jK7I1Fp15bLfxiN2Ch2N+PDzGIP/wwBM+DgJLAG
         mDhA==
X-Forwarded-Encrypted: i=1; AL+hErGuUw/vWcZkNFYIPeo1rx6A8WJTJLVY+UZJptqiGE4AqNySvXcPBvrwlPnnGJKOyPZUqCBJSi8dDSBpFcY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnhnvC4xK6j1QT3wBw9DPes8J5pYItIuAn9eA8lIH+F1UtBUqk
	lWZ42BCv+bOiGK2uylEfTcz8UE3S0BaiLvDYeQZptLTUiN3YS8qYNyesw0MUVuDzG8aYfis8TOi
	1VMIvqr0v
X-Gm-Gg: AZFdTZcPuf8jcu6NSSbJkoEnNPDty4JRjekPFcHWOwlfhf+P6f5A7OfUrkuRNr7+rJE
	HLdvuqcLPIDqlP1f3fKFgBE6CTIa797rDTuNEabJEASvSGX2LcauKYtC4hFtrvZlPq4uexLOk83
	4VBjClnpI4QVYqHOMQq0XkmKzhv6cLT/kRAK9ARXmOjI0BBF829brNQoFWAfMUNd/2DAg37VV9W
	/WJxxXWAsoWp/X2y0v+rE5TKogsqcHMuQAw5GWLw5DSp2CfFCUT7tpvX2pMJ5EoTtabQEluPljb
	CwV8UBnjfLFvEU2WieEYe4dN11a3XK/X6yjsfn0hPimmJ100uiqnz09mlYzai7BpLIV6oljApbb
	8tooJnpRwsG2iE35GbzfIeD2gtb0kZ3tkUl1EISkemNhQxZzzTmE2JsExXqsS8T/K5WQjxg0kts
	kjGn30iZzCbhiixQUQCbtGHns0DgOqgKI9afGwk990hoTLhRNpDchq+XNDPOHlYlZE7SMaflZGA
	9XMZVazoEC6CvAKFf4ZWtZNSwsIpICEmbmM7U40Fdl89MkTC90X8sGnbBhoACUTA1GuZ70d1B7d
	NcnJ/tgOjgAdE5URRCmxcHypDL6RYacXLNSwk4pwP2fdaMPu9WRT8WZaHqN6knKFatcF+RWi8c/
	41uy3rgFWhN3jhXbnnFrZtpkephdg2cFzDANojkZif8bKfudS/xhIgG/FVZ8bzA9f4yVaWYdc1v
	ZMF2+TH9vuLWR3XDtB8551hyHaOPBuUUqYmKhM+zU92PWOIkBODoxcQkha8KwKObZtwT3u9Ufmt
	HmHUJM11PII4l6Sem1L27pT1vxCL/JroUan4dctwMS6r+H3I5OwgQYdIl3YNwAvYhSttsieJmGK
	Wl6zUikNd2zKB4WKEl4Cry6Tc83zLZjJRw==
X-Received: by 2002:a17:907:3d15:b0:c59:890d:92bb with SMTP id a640c23a62f3a-c59ea811a9cmr376416766b.27.1798032398944;
        Wed, 23 Dec 2026 05:26:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:38 -0800 (PST)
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
Subject: [PATCH ath-next v2 03/14] wifi: ath11k: skip a TX completion entry the TQM or firmware did not release
Date: Wed, 23 Dec 2026 14:26:22 +0100
Message-ID: <63567bba4ffec7c83378dbac82abf8572093e271.1798032364.git.julius@bairaktaris.de>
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

ath11k_dp_tx_completion_handler() takes the software cookie of every
entry on a TX completion ring and removes the frame it names from the
TX IDR. Only the TQM and the firmware release TX frames, and
ath11k_dp_tx_status_parse() fills the status for these two only; for an
entry from any other module ath11k_dp_tx_complete_msdu() warns and
returns.

The WBM also reports its internal errors, such as a NULL buffer address
on one of its input rings, on a fixed WBM2SW ring that is also used as a
TX completion ring. It marks such an entry with its internal error bit,
while the release source still names the module that asked for the
release, which can be the TQM or the firmware.

The cookie of either kind of entry was not written by ath11k_dp_tx().
When it matches a frame that is still queued to the hardware, ath11k
takes that frame out of the IDR, unmaps and frees it or leaves it
mapped, and the real completion of the frame then finds no frame.
Qualcomm's open source host driver for this hardware generation (the
WLAN host common tree on CodeLinaro, dp_tx_comp_handler()) skips such
entries before it looks up a descriptor.

Skip them before the cookie is used.

No firmware is known to put such an entry on an ath11k TX completion
ring.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 5d21d57015916..52154939cb056 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -726,6 +726,15 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 		tx_status = &tx_ring->tx_status[tx_ring->tx_status_tail];
 		ath11k_dp_tx_status_parse(ab, tx_status, &ts);
 
+		if (unlikely((ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_FW &&
+			      ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_TQM) ||
+			     (tx_status->info0 &
+			      HAL_WBM_RELEASE_INFO0_WBM_INTERNAL_ERROR))) {
+			ath11k_warn(ab, "unexpected tx completion ring entry, info0 0x%x\n",
+				    tx_status->info0);
+			continue;
+		}
+
 		desc_id = FIELD_GET(BUFFER_ADDR_INFO1_SW_COOKIE,
 				    tx_status->buf_addr_info.info1);
 		msdu_id = FIELD_GET(DP_TX_DESC_ID_MSDU_ID, desc_id);
-- 
2.53.0

