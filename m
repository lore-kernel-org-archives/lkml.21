Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028840;
	b=FcijYqT3nI2BZGEP2ggu1xJc4/u76hIDBH5Vv6eABuk9hhQlI0dLcudNfrncDGbhY9u5
	 eaoglZMrxzbQNPN8RK9O34M2Kq1nAMiNE57mLceD309uUl3b2Y5+aONpiKJOopgnYeTgQ
	 HpfARWUon5SrJwl0gloY50UssKqlQYlPYfzq9TfPhum5UL5I2f5wh6OkuVAX4rJpiF2b7
	 NdE9tVGAUKlkFPWSgbWQ9TGPRkiO6NRh/NWd8HNmkhNdFx7f/foXk1LyxtISJg9o05/Sv
	 Y6MJAgu9IFGWeULoi1KcaRxqN3dtqLC4UFt8x9r/PZ3iRpYL7HRnfON2kLMLXNxhuFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=;
	b=OrLVwSyqoGe1bYQqpMH/VI5CB7m0q5JHSBwYawhoF+QWRCe9tIWHdMOzqv/H56FKeq8C
	 F23yjJenEdu5xU8N6HaC41KkKJBM+3OHpK5LHXxNDdHut1vJ0RVX/UhPU7WNXw/FeLazA
	 6ufX0kBjxwl6vCiEjkYAPTDXg3WC+UIbt4arkdu0UWC2J0ccArY67zH4R4CAsiiNBAEFn
	 iNIkpUPeSSY09ePtzrSXvDHJnyccWtqCSMn+3G56wO0hsbI3JGmMwcMkxu+e6ULdvAVeE
	 Hs2IibUlKvK4GPBq7XvCom38kGpBamhRZT47CZg0vVMcPzRn000zLj2gOi1qn5feBoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=p1NXppsa;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA21060A3824
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA21060A3824
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=p1NXppsa
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c59f95a796eso133267266b.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028838; x=1798633638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=;
        b=p1NXppsalcBisFFsoRi/6zKCXF5/BKR3yXz3Pg1MnrTrk9vaPCjm3P51IclTKkcTw+
         3V0bXhfwh1SvBbIbkIyewS3K4Hdx76OxrtlJBaL+u747y+CQwPAJ19W5J+pn2E0aS9Rp
         GXq+EG/pnE6P4+nXkTsvoczDYwUIxi5mWrnBdLaQbBXCm1WekPRvW73U2y9bv7wZhrMy
         Q2SNhXY0KvcWmbvnJxB5Hb40F+Ckd7Ijzk00I8STBWJyN8NSb4YZSa1g60ccKd8RSRKY
         1DgcnYO8wWVGJdQuIq1/9r4EeVsltbvlaIyeRFwJQWx2qUI9JFtJdEgvWIQIgZah3QDS
         vLkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028838; x=1798633638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=;
        b=IHRRPGVXF/bw9hyydYvDGOizTbPrL0GvAWjjJ41IGuF02KmdY3IAPBjOVsF889AX/K
         DmSUqkI6lqD3fO/oJYtsg3S0HPvkgyVvprjmgTFN1tWoKxo0MFPtbpKzW52ECxnrXUWD
         qKZ2L+h89x85MNyhtx6MgIlCHYnMsSgJq7Gms/yJBqFzrStQYVarLaItoD1JqzK6McJL
         loynWf+XD+rBHUpf/VCCwgFKY2e7hb5V8ijGJRXTsuX8Wu0cJygVZej7XOmCn4XeLpvn
         HNXTaO87qGnowTGguvUTvXCVjgHbsUfSA+A1zK7Qpugv9ACQiPe8FHTbBqV6XHiG1Hb9
         kcXw==
X-Forwarded-Encrypted: i=1; AL+hErGAA18Al0W/Mrud9TOM2HcV7KV39htgeZdrVnSbyzIMWTBuP64KoXC/dXOtE7dm6OyQ81ueqbewIB24kvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuYf5HlPUQIiaEKxfVxfzmns5nAz7FuNKJECCiWU9HYsy3dR8c
	Ld4Kxwq/3rmDWjgR21ZaXMQmdt6yFSx/ONWSQyWqpIdNxvurJeNIEH3F9hctmypjWQ==
X-Gm-Gg: AZFdTZdx7xw3M8tdT+8mcbSJ5MyTU5TKrGTYesgFZtEfXbkRHApX76/L8Q6WpIDl9PY
	1GzKHHFY2fQdO6RmOvTBPKFh6HJvS3E40tFZVgRUXr/phsORHj9JZUUoxVvxxTspqXUqGOxd78Q
	enU/R+gUZa+XCf6t1WoLl+kTSzj6WSJYsZo2exIZqi4Ri4qNtdNKIFBmwvwHLgs2/xPdhxlNcW0
	7a+DTdM7zb+WooZUmh3jaQuP3XDZRAYXW5OJ4geWtvoCaReuUhy58jVcwKOYaeF4LAEZPZRzUNM
	rv3Yjfx/RHXw4YaHKgceIHT0Yxywr0KTEVTHS8XC2z1tPKcRVPLfPrpofBLo2G3sN4KbTerxZBO
	22PsrfDlY3dzkvHkAQhGFse8WmSTttuXmRAzkjVtOvvU8dfQSaUpVZ+psd2h0hnHoqlMVBXYyy9
	RdXmv82y6B47tAGWPhUh1NhK9GB7KOb9YdXyX/NF//hdfOiKHmFOU36jFAcj0wviknNMCjW9nMP
	alswK7AaEot4pqkWnYHohWP7154b+0KjhGdBzY7DFfOdzW/uwSNk48Z0ldR7RQMsgIthnozRwJB
	4Eowa3Pw/28GbHNJ0pdSssHztRfL2LuyryhNRpgy5nzwkcHWJQ0AQbASsjqDijrRGqvPhIr8oWC
	MWJd1qd1ku9x61kFFXlQMfA/ANbrE4ru8WCr1VkovloUq7LlrHx7aM9e23kszqP3iDLRn6syDLj
	AiKCW0WhFOh0uEOqf3I1ptJcRDj055U6Oawu1APDJR3YM7z8gT/OXTIW5yUubSWhB3x7iiofxcl
	XXeM6Q0MRlLW63W1wQ+YAZ+ndmAmrAF4RpoNLRHmhIGG/GZPOGP9W200hu53/+HP6p3FhTh6EVh
	aHux7MucPkyWr/66ciBOOQsSvUtB9kJMZw==
X-Received: by 2002:a17:907:180a:b0:c59:97b3:e37 with SMTP id a640c23a62f3a-c59ea81658bmr375589566b.23.1798028838326;
        Wed, 23 Dec 2026 04:27:18 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:17 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next RESEND 12/12] wifi: ath12k: print vdev and parameter in the right order
Date: Wed, 23 Dec 2026 13:27:02 +0100
Message-ID: <ea8002447a928bb1f7a5ab9b796b5c0497354976.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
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

The debug message of ath12k_set_vdev_param_to_all_vifs() prints the
parameter number as vdev and the vdev as parameter.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..8dd4d05bb6ee8 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -12790,7 +12790,7 @@ ath12k_set_vdev_param_to_all_vifs(struct ath12k *ar, int param, u32 value)
 
 	list_for_each_entry(arvif, &ar->arvifs, list) {
 		ath12k_dbg(ar->ab, ATH12K_DBG_MAC, "setting mac vdev %d param %d value %d\n",
-			   param, arvif->vdev_id, value);
+			   arvif->vdev_id, param, value);
 
 		ret = ath12k_wmi_vdev_set_param_cmd(ar, arvif->vdev_id,
 						    param, value);
-- 
2.53.0

