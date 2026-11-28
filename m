Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909245;
	b=RXoUfoEpFCYgozOdGMohkztDNYcJMuotgQnkM/u+JvigqidvQzBOe3Rqofj8qtPi6+cr
	 ehzfB0yK+hzwEq7polRYzV3MHmg5nc+fKLkFRMsKXqPGGAi2w0/y/knBJ6wXMm832TD4E
	 UAMKCP4a7ilHSm+jyoLkFS2EVOLZhFVCAqlkloU1tfvBEvxlpI0JGHJQtN4ChXvNQ5w1k
	 NZJqizoFOFZIHUI+tg1B+nbXMe9ihiAJBGysjUSzS+v0+bWxpe6FGl2qKwmIru/SsmNxr
	 9S0QjHrBI8elwI1iKvlD7E0siyFrGV8rbAxS315wv8XP8gH0EUDFSLYvjkUV/5sWKwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wWWQrrNuqIrmabbLqYTGtf+Qdwk9IM5mg4rRAxVYbMA=;
	b=pC8IuxEQEX+scwbgrom58+zwitqoBOxwqdyo4HwN5P0zJdW7wxTmF8RdNXBzv5heENXE
	 JcskMZV7zJ5pkiBTlEIPO3Y1KYIo2WZY90wH0ARHCSxqbTrJRcIqw1Jgz0js5QOnsn3he
	 WNMVqj5ixFmHBG5PCbXkHlcXkMlGv+8v1XAGPjVux48Eaze5U2bCPUraOlHtqs+vLO0uV
	 KQinPUvBrXNSrs8okrGtULcldg6hdZTDvSVNFKvsbgKk13CfU5bw5ZiX7BtroOAotqBC8
	 IncVt+fg7AGQxBcTEVb2OIHPrunHbPdWE5TlJfDponcdeGEEaxwXjqNUoCTR4ozJOfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pwSjt7wa;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A21606A336
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 23:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A21606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pwSjt7wa
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5188e4980fso623620566b.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 15:40:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909243; x=1796514043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wWWQrrNuqIrmabbLqYTGtf+Qdwk9IM5mg4rRAxVYbMA=;
        b=pwSjt7wa4qctBEoz3n6hNfKj4C1jiizrUGLqmaM0WyuVdw14K0qvqyil0ORIhCBfO8
         zBEt+7QcjmQnJmHzJMQGR+yID1YICJr6UsujYwruzHRgJF0SgyWUpF+t4X0vINhfkVWq
         Pd4Eips+Y3oFZfptOvzTdU1/fLtwSez3uDtOYbOVbbyVtsUCIu5vHAT+znWQ+qVM+i+l
         rTGeTEfp+prK53M1McPV9wb91GwwjdNBYp7Inl+vs9RD6Xzc1CImxU69H3so6IY6/KqN
         MyHWj8ZlgPeBDIe0yRgoKNSI9UcRfnHiUo7S1Fqwt8W7bRl0Z3VicdedXEZwmxHLwGPc
         jWnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909243; x=1796514043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wWWQrrNuqIrmabbLqYTGtf+Qdwk9IM5mg4rRAxVYbMA=;
        b=VBeR+aEOZyy4/sV/20CY7F8+2uEpJeNzL8IT0jey5RVVaiqFN2laPyBelzJhYxYxhz
         jgBjcdpWUlDijfSarV0HgepK8BwiBQHJ2J+uAghHLt9yV4bVMNd5bzSLcehhG+2RFNiF
         u82i40UTYvd7+m29ESN4h0UXSKo1UHdONZKZZL8bUajnW8CDWfkLp2lyEU9gyx3hSIwj
         Bohdmj77v9cb8ihjEvU6lbqlD/98cVje89rddIPqL2olvuz8GqqKi+9CZSuTDDRB3OaU
         ccWlM1wFoRm9bVsoJAUyo76q717ULnvjb5/Sa6uQ6UcqPSe3uXSOHA6VjhwcRhMd5l9r
         8f5w==
X-Forwarded-Encrypted: i=1; AL+hErGbmMovvTmjdBTVCi1bybpl61H1lMcAKx83uYUEop3YuQekFf6INpJbwrjo2pkTfdNNDM9savnqh5LNd8Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z90YzcJaBLKb7GgrGSoPMQ9b+CALBB1GI14Gv930wIwYf0rg6Ym
	jUNqwmxR27X9zUsK4/iWNz+7aT1lrM84AlfeKAy8/djXhr49YwkYpGESlYFCncrnVQ==
X-Gm-Gg: AZFdTZdgb4RMKKGVFOseBOZ1LjM985/PdpLvJB1IsX1eoDJoIo4gFblXy8KZKTakEgh
	zR4nyc8Bsf4sVY79njWunhgLfwpA//bjb2rI5yaB3p6OPKxchWRDOY7Ga3KBqpNNNARV3nkCLdo
	puqQRr+uobx20J9l3rWW4hOiJlZDey1DbnEdn5eCjzyRXP1n6L1u6N9TlH3CHFo2M+UHokNnmmY
	3agSvGyiW0qta/qgwWWVQR0Y3hTBgQOAbg8mvRMwR1IUoxO3uojeBIqOq4r+3cHeEKjD44u8ICO
	I3gp919RMmpc02iCNhp0fgeakoL0itqeXblXPgSbQVy6drtQNYP7K+9ByVNdOGqXevc6TbhLWa1
	grUmDGRSa2d0iruDe740A+A2/tTETBWQX6XPm2zZOMTIBUTO+YJdA8FNVsw/o5ZasMk3v08tovR
	40osGMZsTLPZqGy5wXVbLYB2ZIOse7Z0PLw+n37two6hXrVNVs5V6bez6m6RqkgutZ+ds9sC5/6
	xuk3G4SVgbUj4eIJG+DD1xCbdI+tlescZ4408kkMtw6VKcehO6u9IAD7lJYd+1XL1u7PcF4SfG1
	Sc1WLKFUndAyCkVuTG3GOyGplxSA50xAYEjAWcgcFwbR0pZt5jwfp9h1aunLfk+BMZ1dSkoJW+r
	qxG/CAD3JuMgcZ+Qtt1nhNpWMdMo6mqB1IzoT/NueyrtrHKosmWpnYGH9QBkTr2KSh8rcReA273
	/P4noQiHVXOYGbV3WBMQnZu+DC4wynrzfmVKTuzRfqUuBfSTDbhM9yb+pRUHDdcPuWq31koqIHm
	TMAK5a1qoj2J/tAHGdfc3rZDU0dDgDCxRV27xsKx8ow8oCRmhv3MzvwxcFdnBP0edv08z8OOiYm
	rMTpR/RfKk091Q==
X-Received: by 2002:a17:906:8316:b0:c40:b59:f with SMTP id a640c23a62f3a-c513ab2c7admr1751338866b.47.1795909243405;
        Sat, 28 Nov 2026 15:40:43 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	tamizh.raja@oss.qualcomm.com,
	jtornosm@redhat.com,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	sriram.ramachandran@oss.qualcomm.com,
	yaojiale02@163.com,
	quic_pradeepc@quicinc.com,
	quic_msinada@quicinc.com,
	quic_vnaralas@quicinc.com,
	slakkavalli@datto.com,
	kvalo@kernel.org,
	sven@narfation.org,
	john@phrozen.org,
	toke@toke.dk,
	Christopher Griffin <christophergriffin05@gmail.com>
Subject: [PATCH ath-next v7 04/10] wifi: ath11k: report the pending tx MSDU count in soc_dp_stats
Date: Sun, 29 Nov 2026 00:40:33 +0100
Message-ID: <20261128234039.2255455-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128234039.2255455-1-julius@bairaktaris.de>
References: <20261128234039.2255455-1-julius@bairaktaris.de>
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

Nothing shows ar->dp.num_tx_pending, the MSDUs the hardware has not
completed. Print it per radio in soc_dp_stats. Divided into the pending
airtime in a station's aql file, it gives the airtime AQL charges per
MSDU.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: no change

 drivers/net/wireless/ath/ath11k/debugfs.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs.c b/drivers/net/wireless/ath/ath11k/debugfs.c
index 70922612d3fb9..ffe1f466aefb6 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs.c
@@ -714,6 +714,16 @@ static ssize_t ath11k_debugfs_dump_soc_dp_stats(struct file *file,
 			 "\nMisc Transmit Failures: %d\n",
 			 atomic_read(&soc_stats->tx_err.misc_fail));
 
+	/* Descriptors the hardware has not completed. */
+	len += scnprintf(buf + len, size - len, "\nPending Tx MSDUs:\n");
+	for (i = 0; i < ab->num_radios; i++) {
+		struct ath11k *ar = ab->pdevs[i].ar;
+
+		if (ar)
+			len += scnprintf(buf + len, size - len, "radio%d: %d\n",
+					 i, atomic_read(&ar->dp.num_tx_pending));
+	}
+
 	len += ath11k_debugfs_dump_soc_ring_bp_stats(ab, buf + len, size - len);
 
 	if (len > size)
-- 
2.53.0

