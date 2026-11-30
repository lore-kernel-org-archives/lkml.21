Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079225;
	b=B6TOCsbNEtMoMLnwQgZ9GHRuIhdEWEcGA+/Md3wW3Lu3DVHYXJzhnCJsrsAXsL7EO/QV
	 rhsTKYwOJpTJOLpFIpSOTeVbXwBU8JwJW+dZss2KHHZN79C1JKkbg6fs6z8Z4XRavxtxh
	 fXeT6whylQ6lO8Aocl8Ao401O6omM/XghvmYF5f2Vobd/sSLLonbXaipaSn2UHU3rNReT
	 9XqaJspg7VII3BrFnBlQlMk9q6pJ976rhTTIWIDfnJD43vIpBWtMnoN9zguiyZf/AiNP3
	 5ouANHDQrOMm2/s/qY3zUWSp5GI2S1zFpPgvoKXpEJ8iYXp5vKYQWQGGZwCg82/C4Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dEye92UdeKyLkwfQiTootz09mETST5QXTH2nzUpK8rM=;
	b=Y0zaq51xAcW0wCVfkbqHfUzwCcDuA5iQ3sZ2RfpDfRA41cOz3y/qEYzbm+9qLX1C8/Zm
	 Te0R+Blctww8O5jx04SJvaGn3rKsyDmmbGrUiRPNqDKS7O22N9wn5X89I+IoCVxG0Mo/F
	 UgCDJrnUbsMIfW4SkylwcYZ43nAScywz5eZywFyvpJR1osx49YDlyBkCyhjb7M3hb820l
	 bxUhadGQ5H9RZYxXMcNsEogL3CTeRyrp+oyygiuIB9guTrbZuppKHiCVTwVm0g7IS3nfV
	 cMbwSjqb8dW92nyR55rDbGn40qXNnLf8R/KH+kuyBmmEfkaxaifJLBC38Qoj/tbwjmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOdQVO6E;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77005606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:53:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77005606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOdQVO6E
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so114085635e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796079224; x=1796684024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dEye92UdeKyLkwfQiTootz09mETST5QXTH2nzUpK8rM=;
        b=XOdQVO6Eg8MBp+aaUgL4JvCEnTYJ+U/xzpml+Pv22MLWBpcLubBjGJcjNfhigO7SAZ
         gZ2KxnhQXhrzGoe82xE4wk5pXx8H8jxEBsgU/2cq1I7/cf2773R1jLcs8yvW1wriI/8V
         3uRb1roGawQ3yaHsEEM0W4QhAo4R6ZDs7ngJOC2hFd5ZLBvb+wILCDZ9X9ESjszX1KWU
         jOaHu8AtP9rx8SxzqWukpdwWkGunQK+Tipg/Un23HcmFnG9a9JEPCz/9CMW1d66iVzi8
         EgdOWc7my6HitEj41BoblhUD6d8TMO4wkvnlNNiGOYYp58YN9/V3OcIckK6qDOii1qhl
         FbSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079224; x=1796684024;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dEye92UdeKyLkwfQiTootz09mETST5QXTH2nzUpK8rM=;
        b=qiFIbhwpkuYOCN3XlS06c6j4IR4wgNyZa/QzMIL6ILdjUjNRj4ANbbKdJwB1cE+sLA
         cf9Mskc/ka9Xgv6q0fxNz+VWw+0b7GoM7w63YZC3+cenDWC9doFVdO0GCGjFS1i3S1MY
         gaRQQBZh6bKWNUTQva11wp9p1z0aJeqX2OJcAR4sImhtX1/YIU/q746BQVlf8a/K5VsU
         Nt1dgkpPwuU/liUT0p8t6NmPjOLu/Htx4VjSduB6vpbyPOy0hgJRhJSVGntrUNnE2dnt
         2uEf6MEFeOwTYY4a3JFHcBmZGE/ePXhpkXfhl6quJ8D51BtRZdMpoF1An2P6k/R3sIdH
         KYVA==
X-Forwarded-Encrypted: i=1; AL+hErHoXZB/RU3k8kPTXcRvrb0ReIqQQ2wG7zQafPmoZuPSEgXhez0Bna38xGMpDStZVi7GuDF1nZgYYC2cH6U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8t1INXvSyGsyh+pfTiQMfKpkuoHW+6j3tMYKZw7MzB6KPD0d6O
	eO7TAhJZBhMQArGJwr838r9/hQKGe7VBMm65JNcJABHwyuZWTRretNpa
X-Gm-Gg: AZFdTZcnN2uF0vkm3d906DoOhsjCkM6L7tIVqowXjAX+PKTlzSjuICdfUCOPfO2CpbN
	Szxz2tagdP/fTe8yMkSm11K81a23Y6MF4CYO2Mv6HZSrurFF+D9tHjoKaYJP6Zy20TZL9iX7/GH
	iU9hSnoD2zmM3T3O6ZV3QNZjyPNY3VWn/W2CKZ6TDhR2fmL96YOJiEqVA9IxLnbw0nyl0Q9TDq0
	wniPI3QUxSSM+EC6Z6pyR8pnMGTe8Jnw7Mme9R+XWYizAfdKjL+f69lBsEoXwh7TFUkJVeTrObh
	J1sm0HkikAzJZOG6ttUX/TU2tbpcrNKjhrkv9RZJKbZWBjaQFS6HjCf8NMHBr1dThgyW5enBmyJ
	KWYuCgACGoS9HFru1DFWMtKWw5L1Kaajp+5j3C4REUWTbg1iY88+7MYfHXop9eSuz4itLyJhxF2
	NPfQZTR6mQgsD/ip2h6B1nWcx26BloArMXMwiG4DBAVzuJrhOHSaAu4K7L3mfdeuVxhJRtMm+cD
	qgaQ1VQGrNCmFb36psZWmFb17M+2l8UXkEvVbpLaSp40o0CpzbO4hzaeFJnF85ZOMfMsBSSz4bK
	B/R6i9GF6Mu8tA4R0Sn6BntfV6Uq5ohNDgEbRe3sf3TVfR5V0m3sxIhGpfQol3uiGbMFqhX4fCc
	I5eFBnt6dSfhRteFtDGne
X-Received: by 2002:a05:600c:848a:b0:4a1:fbd2:f689 with SMTP id 5b1f17b1804b1-4bb8880993amr659675645e9.7.1796079223687;
        Mon, 30 Nov 2026 14:53:43 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm65650485e9.7.2026.11.30.14.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:53:43 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Jeff Johnson <jjohnson@kernel.org>,
	wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 1/3] wifi: wcn36xx: set RX decryption flags only on encrypted data frames
Date: Tue,  1 Dec 2026 01:53:41 +0300
Message-ID: <20261130225341.303658-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAFEp6-3t1sj+9ASvTX9pNKTEtao9tUMCZ7aYNZ8S8sG0NG+j-g@mail.gmail.com>
References: <20261128233157.966718-1-vlwwwwww@gmail.com> <20261128233157.966718-2-vlwwwwww@gmail.com> <CAFEp6-3t1sj+9ASvTX9pNKTEtao9tUMCZ7aYNZ8S8sG0NG+j-g@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Loic,

On Mon, Nov 30, 2026 at 09:59:58AM +0100, Loic Poulain wrote:
> Does this cause any user-visible issues, such as connection problems?
> Should we consider it for stable, with a Fixes tag.

Without MFP (patch 3/3), it does not cause visible connection problems
on standard WPA2-PSK/Open networks -- 4-way handshake EAPOL frames still
pass through even when falsely marked RX_FLAG_DECRYPTED.

However, it is a real security issue on current kernels: because
RX_FLAG_DECRYPTED is always set, mac80211 skips the plaintext checks in
ieee80211_drop_unencrypted() and ieee80211_drop_unencrypted_mgmt() even
when a key is installed, so injected unencrypted data (or unprotected
dual-action management) frames would not be dropped. Once MFP is enabled
in patch 3/3, it also breaks software decryption of robust management
frames.

So yes, it seems worth backporting to stable with:
Fixes: 8e84c2582169 ("wcn36xx: mac80211 driver for Qualcomm WCN3660/WCN3680 hardware")
Cc: stable@vger.kernel.org

Would you prefer that I add those tags to patch 1/3 in v2 of this
ath-next series, or send patch 1/3 separately targeting ath-current?

Thanks,
Vladimir
