Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028483;
	b=0fLhrx+cT76RRUgh0vJU7zU46N8bmVqUJ7I6p5XnTwcYiVw3EkZaRbX/e9NXgEg5AwBE
	 1vzMY04wPrc04eGxTH/D2Fqaz2kaZ7ZzHQupVsIwJiUAMG2NVp+imdOXxdQnX/Q/IxSga
	 rjJcxyaHbVJqnqcy793jb936eQkIjdHPtWkTz7iBsWxCuF5hAoFIJ/mjC0fSLhUO59qgu
	 Gs2txuOku6A6e89oRRvr9vdUsDnAEDNGUqJwp5E0+rPezsg1ygFOvg0TEqBa2WmD82P+Y
	 F84J85kbNBqKU9f2o5fFW179YyKAgVzNDNu/8F/wqHt/ZwjHeZq583kOo7E/ganMw6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w4zJAKRBydDEX5KVGg2BT59TeRWZc/kNZOWCxbfce7I=;
	b=wnWYktH3Vqs5UXqZ9vqcwNDAG1wOmOSUhgazlAeG1cHuPlBQeoXo/11yzHK3Ns/Y0sVz
	 LcEL0bnkbizRpjUXkah3ucg7TpbubdDu4y94oxtCpUPPPz+MiXqqwowEPClHgCcaSzXZ1
	 PVKSq4/pPE2EUL3DwAkfzUaKYSjVzqTITCQumZhx71l3aC/l58M2q3GLFVKwiGa/wu7YU
	 2iVojoizb3ihFDmPd7RgHN3SBc/RUqu8SBa1Xp1gZxAz+QBG3qDwA/Sqxp7TvdT7REKqI
	 zN/upNWfz3okfk3q7ZZFc2a0Q/5aYR9o2SmW1JY6gGyPl/K67pBrsYhYGHdLzTVp3jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Qympcsgx;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998FD606A681
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 998FD606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Qympcsgx
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c566cf8359cso297008766b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028481; x=1798633281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w4zJAKRBydDEX5KVGg2BT59TeRWZc/kNZOWCxbfce7I=;
        b=Qympcsgxhzjfn9hWngVZTSol77eEdrg7G+C6Gj+zLEDQA/74AmvdJ/eTsWBw4gS42R
         Qlc1P0gCw0aNWcnbLItKHf7f2O47FaQQEb0qky5HqzGa2RH8lxxFz1dc+OMQuXPXPyds
         637Jt+g3P0eyNT1tas5sytXU9FzkuPDBOmeQxWCcNQmtTA6Wl+5BE+FCDib3RptHx7vG
         RLnAV1BgCTfel9fbHcewr6bMTv7l0mKZnmrERy95GGgb712HuCMko4Q+8EhUbtMP7QNq
         sORiNCIiNjIEknxApPo/HCt5w1c58tEFLTZyojRi48jlDA2dNI3fP7WaVHu1eJYDQDGb
         2n6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028481; x=1798633281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w4zJAKRBydDEX5KVGg2BT59TeRWZc/kNZOWCxbfce7I=;
        b=QyfTD3SV5906SFyOEl5OOwl6Z++FWuFLPqxIA2WaJP+18Wk75ml/ASKB8SRcWZcvwz
         Uer1Dm3yNhY7TrDPIK7wTjunQLj7tr8/XHJiN04ABZ0OSu12PaHauqzvALdHWHRHKuUY
         qw25SqgQ6xh1htAmjbw5I8UExl1BQAlYjye9q2Fuhg9E9LxYUohzzN7I3wHaYAXDNTAG
         jsuZp9QIYAoOfwq4Xffo3urkMISh6DDC8hm7vCC/aWCXB8QdpmlF0KWwr/pLrEiIT9Kt
         NZqETt82JQ9ApgkpnhdsEVPRpZIsWVE+8FOcnqbm1h+HLUYI0i15K3amqgpy365/s7ki
         danA==
X-Forwarded-Encrypted: i=1; AL+hErGr/INxCxlERJxHdhTTklF9X1fib6/MTKB19QFnYvkIf3swT3kGctPZccx+YMHCALhewaTZ/YnOhfGO8nE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkZqTd33P6lxtjuAyi81kxj2G2MiLmOZ3ysBioppcBdOK9DdCo
	SETX7FGqWR8r6e8BtoJ+4UoFgMYRBen7ImqMRmO8dOb6RJaCYva+EWhWv96uyoKPgA==
X-Gm-Gg: AZFdTZdWDaoKHyPZKUnjbB/niy/rcAWD88tHAsKlEsL0SwtkCYPKwsnqdCvCcjnJrsG
	VfivgUuxPEkWPZ9cxdvXySmyXI7jhbLnuwwCehx34uyV6QXpHDMPVJg6jCUDBOFcYI7XH/2ocWW
	viV7RwNfOIrxGnnsPvakevModZ9nR9BMCESVW0prBWXfQdr3GM4JhDQUX87ZIS43dMd+Uc/kWw+
	GmZxcDwpetIFeN6PNQqzCIMaDDixNJmlbMVf5R7A2BgeYbDfnPs0VC6U45a2ji1TXYhDfud2gm7
	FWejj8k+vgYQVsp57+vSQ9UfkRjeV/ZTunV9jN2dNnaTgk9niu2L3u+sAvHSA+gFy4wHjshBPVS
	AGORvlPYBlF3lm1WX4Q6HGvh5t9CwSaOPdHl9ZYYa1nAtfXnK4StYChjXvvgpIkNr5RNUYtfyY3
	3bxYPfZ7Q/YbJROtNTX/h7EB0u2SUGATxWorsTatdaV4NnmwrDj1bcNHz+11tZihL5ZgNlqQ87q
	lU8rsgxBhYI+kwHqLds1N6OMQb8bV0CgjKbBPZyC1DXgURFPfDyOVV2eRtezFCZEBMsVaRI4Fvv
	hoOoxMISipfbV5WQq2whAd6bNXRjqVgal13hLuE1EB3nS4ZfHYavfiAF+YR4FYI8KNdh+GmT6vM
	xhkCt3pEgouw7NMA5hw/ecFHfS3R7QcEfMDqZVcu+3+2csCHaO3UeDmK9SMOcy2VuGYFA/Il9aH
	mMAWiWFZ+BWStmQ0iJYcVmT+3/LCUM54ZwEB8JcEWk1fuaqgMvPIDBp1T+bAChtY4+K9vBIOr7/
	SAQr7k3XPgCM8C2cfqHOXqrfpbh4bH2KIQ3r/SvSyafMZ/VDl96IkEWIS7dfU/hYS4mIQzVJhCK
	131QbCXNXlGqAtmflkrp58SQ8MmcKhfPng==
X-Received: by 2002:a17:907:a287:b0:c55:410f:73a1 with SMTP id a640c23a62f3a-c59ea7bfd12mr369532966b.14.1798028480894;
        Wed, 23 Dec 2026 04:21:20 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:20 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 3/7] wifi: ath11k: register the cooling device of every radio without hwmon
Date: Wed, 23 Dec 2026 13:21:11 +0100
Message-ID: <b788164bc31585c072b66ceb17205a37a09c856e.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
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

ath11k_thermal_register() returns from the loop over the radios when the
hwmon core is not reachable, for example with a built-in ath11k and hwmon
as a module. Only the first radio then gets its cooling device. The others
cannot be throttled by the thermal framework.

Skip only the hwmon sensor of the radio and go on with the next one.

Fixes: a41d10348b01 ("ath11k: add thermal sensor device support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/thermal.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/thermal.c b/drivers/net/wireless/ath/ath11k/thermal.c
index 67246b5ca5bf1..ad3b53d992eaf 100644
--- a/drivers/net/wireless/ath/ath11k/thermal.c
+++ b/drivers/net/wireless/ath/ath11k/thermal.c
@@ -192,7 +192,7 @@ int ath11k_thermal_register(struct ath11k_base *ab)
 		}
 
 		if (!IS_REACHABLE(CONFIG_HWMON))
-			return 0;
+			continue;
 
 		hwmon_dev = devm_hwmon_device_register_with_groups(&ar->hw->wiphy->dev,
 								   "ath11k_hwmon", ar,
-- 
2.53.0

