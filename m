Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796517663;
	b=3HbXtBAuGjpCzwuo9wQRXhfdboTS42602guFr26/fsir1ZjKW05uN9UTypWvyByXQV9J
	 meKXJqdF5HAcW/7dmeU+UB4aTk2GUhlfDB1KuG2kuEy6ZaDAJk525wrU9FDDq6BQo3//G
	 bUt0zMZIGgXOsJsqXrI1OdkBF0Yij6vflOvtEGGkrf+bmOkOuSOHHYJEVnB14JilnifjI
	 O4LdAKFcfhzlL8w1U/vM19tzv0sPbRwdjBzJEXNP661ElPx55J8uNYX7pEw1IiIDr2VXM
	 B8Jle6mxcoOsUaSZYNrbryQMfGs+2zRFiXKbmqEC6UeHplwAM8EoOdveML8ALYke0SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FvdimukNYHSxh03IvYj4DZGP+Npu1xDum+AE7tB1/HE=;
	b=KF3gew/gZohUE14TjJbK0DSqNNoBADXKRyfaF+7qnshiSXDUg92IZ8gglRAdg81TonR0
	 l5X6wLUxD5qR3ryBnFpIgTwycpcC/Eikmo1Rkjxy8sDy/wtsww7KEsPVt0EhtCTycw8mE
	 QovjvOMlkDs2juet2SF40u8QLG4Jpew3rL/JdXjv3s3kih0qae66PKsFP/qnFhN/FFUuY
	 18NzEFWhgxgLawExz9FLjJqIoWY5+gLbPtaZDZtghogz1xbiil1qTsoukRkbfSil+z0IF
	 mekSTDIBDiRGeYecfKAy5ERZAZhqbWmasYaipGimirqCfJkuojJKQKmB1xr2PiHYlng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fwBVdF0R;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D4C606A336
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 00:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D4C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fwBVdF0R
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5272b99fabso103150966b.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 16:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796517662; x=1797122462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FvdimukNYHSxh03IvYj4DZGP+Npu1xDum+AE7tB1/HE=;
        b=fwBVdF0RRmmRHa1uAnM110Wzg7UihFjkqT/QKCCivuxG+YDe2NE3xW8+RNXbUUgm5U
         TuaBjmyzl7aMbf/i33u7rZZ2CWHqlnBt74Rdyt1FK2AMBqB+KkZ+FbT38ZS7okIYBOo9
         Y2MMQCNmke22LyURMCM44/yicIKoUNS9BGXHFJrD0xaxeqIQZ/1VSB0kLfHLVakSScyg
         wX1Ay86mPuXDH4oi4b3vcQfpvT5n91d7v7qQWZ2vQu5puOj+YzB4nnDUNJ8yCGW0scTZ
         vWzq7iPqX7Sqd7bNByPt0NZ+J9hTCgj5CRMXDWECzVLN3fzdwbK3VDNOewpgr4hk4wPA
         8H/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796517662; x=1797122462;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FvdimukNYHSxh03IvYj4DZGP+Npu1xDum+AE7tB1/HE=;
        b=p06v4xzyL328fKLMQj6prb1VgUjWNVEY+1yt5Zd4O+9U8kbzX3lXBMv/sdhfQOyM/X
         3EYfI8OeJcjTilvFQcMptEV4/motEbuBxFECIvfiH/iGAvkWHddCdKh8OmZ6zPPFYLOa
         iTU2zZtiXKc9NJEkm7pi373B5x5V3+3wqJu4IyWBzIf13Wyey6+/2wQyUz4kYoe0c0se
         LLs5n4PqyY0K2LBTiVFLc6Z/WHUn/AyuKfZdH3+x7E6LEjS3pD3W87patYNcWhc77PPC
         /epChu+iCsS8KXRfkXbUJHSGgUeaXs6vazTLXSZB7TPr2PybVeulRBn+1QILhxRNYNRq
         qz+Q==
X-Forwarded-Encrypted: i=1; AL+hErE/HJW3/9qB+TyKJ9/6wVVdHV3Tj6KAgLxTdYg4C6gNNAuqeUGtD/Mew/F5LqQpDbBNZUvyvA6vyQdyA+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTAWGTkPeEXVSbgMRYe3rnPTYrCY4Suk9EvQiOgGmu4UDcYSiv
	rybCY8P9+Zfp9LiDoaYBhcOJ2u9rIMbua4/oylVSHCPNpWNYjm271VJEU3Xf4j8KBQ==
X-Gm-Gg: AZFdTZckp4EQTaP6vmrPhf6dDn6WiJIkLI//pWs3r0nF9Lf0P17vibnvFyasz+mYQ6T
	0CiVkRxYZ8GBhM5Lw0M6/KcmMpMBP98ytyzUxI4p4BYjfbiwKfH5tHv7oGRn1oU+xHSyxBdLtSD
	L8IXlsjQhBR11Qf4+5R0Guaqb+v+gMayWbi/tRqQjFE8jJq3dhze48ishp1UcBxwbXviEmWk0ev
	IJM0ZX0O9vOtSTN7LqoOGlgcJbkRm/J7B5ROv6PaBdThCFvAhAWiga55xR2AvD5sjZLNGYdtXF+
	LW4nE1iCKybCXTsV/lv/nzhod5i+5CkMA5igjMe3tCebqBizLC/QFLwWWNexINtANZl0lkRy9AT
	JMVE9rVp04Ibbbm5d1sDO7Kc3l4kf7s/pe/XpLMeLxWex4TSAGTn3u7tRiQ62yNqVo3PqhoB50d
	mkuWsP1DogZ16heYBlAhCFiRYFbnhn+R10ctWgyi1hYuwLUJm2+V82m/7rVZzIrMXkCVEEfi3fq
	R6PerlaJP+EHHCQeUEEgTh6DXzre2Z9+ySL6pCDeIU91OZSxYwDTFV/SFDbEFSIYKuENOHV1v8a
	5vGzEs3CJXkw/GRIrfJk/nkZ32sWT0DQZHeOIbvBIGlddFNEXwkXglTyBW/zllKsX8pLzDCeepv
	dhrKxm74C/IlRk5iZQp62eu5uFykooQ10npcOeLBoxOH8D31o1wwEFxymQ/HNZt/ZWS3ZXRHk6+
	/hta8eH48JAdx8kpO7061a2v0r/W7VQPmqckReIjwc/D4F39jaaCkFhB+Zvfi/RuQ7FjqT/PGXL
	hqJZIPtiN/NKn/S6QAfCkNOFjwW7wPNmczvn4F39+CfTsvbNFMlsPmb3HGW+eYprzgFPbAMKGv5
	t5jREqDSBQ==
X-Received: by 2002:a17:906:4789:b0:c51:4ffa:d934 with SMTP id a640c23a62f3a-c5261b3b04bmr377997766b.2.1796517661871;
        Sat, 05 Dec 2026 16:41:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.60.78])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b825csm290229066b.43.2026.12.05.16.40.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:41:00 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	fmaurer@disroot.org,
	baochen.qiang@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	praneesh.p@oss.qualcomm.com,
	kvalo@kernel.org,
	usama.anjum@arm.com,
	john@phrozen.org,
	sriram.ramachandran@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	karthikeyan.periyasamy@oss.qualcomm.com,
	rosenp@gmail.com,
	yaojiale02@163.com,
	quic_mpubbise@quicinc.com,
	quic_pradeepc@quicinc.com,
	quic_murugana@quicinc.com,
	quic_msinada@quicinc.com
Subject: Re: [PATCH ath-next v3 00/13] wifi: ath11k: firmware crash recovery fixes
Date: Sun,  6 Dec 2026 01:40:57 +0100
Message-ID: <20261206004057.427994-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121230731.1206043-1-julius@bairaktaris.de>
References: <20261121230731.1206043-1-julius@bairaktaris.de>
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

On Sat, Nov 21, 2026, Julius Bairaktaris wrote:
> Firmware crash recovery on IPQ8074 resets a waitqueue under a sleeping
> WMI sender (1/13), frees radios and ring memory still in use when it
> fails (2/13, 3/13), sends on rings it has not rebuilt yet (4/13), and
> lets cfg80211 commands crash the restarting firmware again (5/13).

Jeff, the series still applies to ath-next 68963d5cbe90. Is anything
missing before it can be taken?

Julius
