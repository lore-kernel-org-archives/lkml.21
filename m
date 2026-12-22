Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971614;
	b=SiNcMJDtYedVX6QGXlENYBcb6IBin5wwrLkuNNYib92PyO6ljiDqHl6QAubg/IqVMiyw
	 9EmrayyXaLurwOHmShrPwoB01SClMUODTA55BrABfaJt77zHhJGqKZsPMqPmpUa9OTaSp
	 LZ49hQytly2HdGsi8+leyr89VQg/wYB8lm9wG7/RUqeKbNfB9HDv3hm5E4cQ1ljvzgFr4
	 vuERGhq99YQM13Z2+4ez8ZH3AhnyW0sDlZgB5mTtU7wwFHTjSQHbvPI/Pndu98s70zRhQ
	 75ypd+XL4s8Ohu3mThS34Em1DBDqwB26kvtOnvoE/bryYQvFvDSB/4OZlnyYYfRMapw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O/TxM5zQRUBnw8SHtXNYpoI7raU7A5tYv7a7KU6Bh6s=;
	b=VG+Q40tNgwzU8igLyrtwek6PWkhitbf9BfhQlRizp2LvgThgueG16VjRcfFSbWDvSBlG
	 gQkWRs2u8jtrhNdbXcxBmU2AAuo32eux1GSe7MNaX7+ziOkiOFKFr7BUM9/RCQpXocZxL
	 catAj/88hk+O6Wr/AAl38pSUrMh7WGok5lCWTJSH5l81UG+joUVcj1ELTvnisK8EgxSam
	 mlbxJGqBBEVXSO41+2Ml0aHw3AahM6kTGHTJc8zvsnqQ8X6AmjBsesISNc2by9WXcG21I
	 biddwo7rVVirSQxIqDjpydDUYxitr7mfIU1jd1pnQ8ZiQhBCocTRmTmY7dkCwtZMk8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lny7EBDu;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF96606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF96606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lny7EBDu
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6cf7fdc7806so1193123a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797971612; x=1798576412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/TxM5zQRUBnw8SHtXNYpoI7raU7A5tYv7a7KU6Bh6s=;
        b=lny7EBDuQi6HRrp3aKyfx2o0BOMjSys9dR3IcsbC9YGK6CkQnE6iX5vZTKfXDPFU4P
         3YlfUO4init8aso47JgMS/lBLLMKbJkXiekJIWVHJblBGOpRIl878u/Gb5zf9CeeLDXt
         qURN2lI+ial6YZ/fUMMTtUwJrQGgambsPF+5ZVNTikAq7Mcni3z8CopW8Rs39WfMYsUW
         H0vx70bv5/dt37S2QSovaCi9btR3MVokc4ysifcTMc6PDoq2Idpe9yo+eiVr7DmyqeEp
         PCYzXwaeZltlcCrFi6Y2DcRMvs4jHSmfyh1BGr9lwSGaD300h/CmmHBXA3FpSkLhWkko
         +jPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971612; x=1798576412;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O/TxM5zQRUBnw8SHtXNYpoI7raU7A5tYv7a7KU6Bh6s=;
        b=qf0IBRF0peY9o6sXPN5WPRPu+cYN7Zi6w+4koNHFI+bmE5n8HmXNTjlcC7fNwzOHpx
         UM4V5cKH/dtDlCrVxetUayTxtOlqTBa+ZJcbUQnwIxlCmSbMFmRC4TQg1ay9uYiofnCl
         2zCMyWroJgg6l7bc5v+JrhOHiYzZ4OpYfn+Mkcka6sd7klDHTS7u2DoVd5v4TEBMYFqD
         mp6kBTyRocDUHwFaJbL3ZJU+vK9CpXhSUND7fGM2eFvXijWactWCmHcth3hSc0ahMPyB
         hXJCkTwzK+iCD5TM1W8rUHSpXumUxbed7st553nQo6NS9bX1sXQEdSWz96ieUKAxzyEb
         kUng==
X-Forwarded-Encrypted: i=1; AL+hErEK8VjH8OBd5nIwFL/JMowqcgqrAFX9QRvN40HargS3rGL1MjAnN0N7inh0NGShaE82+Fw3btRRUNp8s/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uG307Ogfp704owVM9yX9CS+ewiQOUQ5Wq5ewMKASzYKFroMugqg
	m1E3H4Osj9A79vCgBJGEsMm6gxuki/yKK00zUR5ykDD0IbgUAMc9QZTVGt9XWMWAKQ==
X-Gm-Gg: AZFdTZcY4Y7fB3C+k6/O/6CbQyV5M7d6RHsTm6x6lUE7mtT66BxwqZEJBWTfouLqlfh
	UUupdzr0beKCGZrj+zCfaaUzXdlvppc4DCruqWtPFO076y7YnXGkQ8C3QdjZ/ZT71Bm3GGKk0oX
	9vwKScEKGru8l87WWY7BFLtGwUBI2Z8lzDV4avxvLIyQgTyoBiu+PJ6CTQzicLmCsxFsHP4cB2h
	x5KU1jAc8LiiUDcy+gfoQQQSy1yxAY3diqdhram9BavSk1qJZ6dCGP7Hu+NAeKLIBILvggn/JZU
	JA1ylszMCIzccGfnShteg7LAphpFv1/znln9rX6E0cIj+uOYEfSWbJq9SrZDdhNuzXfhbZmErlG
	nKf1DwjO9zig0vJOjiXB9PpDqSDdm0vRJlcakpyH69XBTT5zRL5oZLCh6eaxG6TmtlAOyuhPUIY
	ihZvUTuuVF3PuI8JK6K2+i0H4c+E7LYHtzT3Xl1zm92AzkUNd8w6y9NQPzd69j5WNGI8RcJ/oGI
	Te/dRNAXGGYB5ecCnTNa8fQkYiB57zVASIBIYxmEZAtH9prxLjDnyddSn0hNCoDLyBBMaBhhDP8
	h2nUwu69EpBi6NI6jMrQKyoYPgcjn5roFsG9o9jVXNYIoYBSCsUy5lgE1GC0jhONdIsRNSlSHKg
	DavlaKMp0GE5+j/lV34AHL2iqKyqu1yJCdcd0ksO5Stef/bWaBhXjRog5QL6UtF4F43fWa34DOx
	NbRAy/NQ3OIMNpObX1ve0Mb+UHEuEmxJO1eHIh3Qy7WNp8LAN06P0EZ/ML3FpveE10ccyeump2v
	fszB4iiSX0cH0vwI+5gJ1s38ZNXSEj7EJBIwmt51qEznLSn1rtQ1Yygw6AQnRlV5f4r1zj6luCV
	mA4dtzk5S5XJLeczEEiQnbpl9uJlqBkThiw4VbrevrJ1G693Y0O2
X-Received: by 2002:a17:907:728b:b0:c55:dc4a:c2c8 with SMTP id a640c23a62f3a-c59ea8258b6mr220371566b.38.1797971612295;
        Tue, 22 Dec 2026 12:33:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm272450066b.52.2026.12.22.12.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:33:31 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Semih Baskan <strst.gs@gmail.com>,
	John Crispin <john@phrozen.org>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>
Subject: [PATCH ath-next v2 1/3] wifi: ath11k: skip unknown hardware modes
Date: Tue, 22 Dec 2026 21:33:25 +0100
Message-ID: <20261222203328.2715260-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222203328.2715260-1-julius@bairaktaris.de>
References: <20261222203328.2715260-1-julius@bairaktaris.de>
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

ath11k_wmi_tlv_hw_mode_caps() indexes ath11k_hw_mode_pri_map[] with the
hw_mode_id the firmware reports, without a range check. A firmware or
board data file that reports a mode above WMI_HOST_HW_MODE_MAX reads
past the end of the array, and the result decides whether that mode
becomes the preferred one. Skip every mode from WMI_HOST_HW_MODE_MAX up,
as ath12k does since commit 1e9b1363e2de ("wifi: ath12k: avoid array
overflow of hw mode for preferred_hw_mode").

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cbf..8dddba877aff1 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -4776,17 +4776,19 @@ static int ath11k_wmi_tlv_hw_mode_caps(struct ath11k_base *soc,
 		return ret;
 	}
 
-	i = 0;
-	while (i < svc_rdy_ext->n_hw_mode_caps) {
+	for (i = 0; i < svc_rdy_ext->n_hw_mode_caps; i++) {
 		hw_mode_caps = &svc_rdy_ext->hw_mode_caps[i];
 		mode = hw_mode_caps->hw_mode_id;
+
+		if (mode >= WMI_HOST_HW_MODE_MAX)
+			continue;
+
 		pref = soc->wmi_ab.preferred_hw_mode;
 
 		if (ath11k_hw_mode_pri_map[mode] < ath11k_hw_mode_pri_map[pref]) {
 			svc_rdy_ext->pref_hw_mode_caps = *hw_mode_caps;
 			soc->wmi_ab.preferred_hw_mode = mode;
 		}
-		i++;
 	}
 
 	ath11k_dbg(soc, ATH11K_DBG_WMI, "preferred_hw_mode:%d\n",
-- 
2.53.0

