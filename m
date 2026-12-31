Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721191;
	b=jDeW2dFymIEITL+hOshHnoVBIIuXCU0KTZGZZKB+9UKYTjKjrLYZxzUROgYnuQOyz1uF
	 GVD3lKrA/nZy+7nl7H/sqUrmgxtdT71c+cSgZucRU910bO+bwuFFU/wXy14ZAKU9AjsQN
	 a/ukMnvKtFf24CQ1wm6O2xYTsxckzapyX/6yYSFHbRk8TMiXYN7Xx0PXoXXYVU6fKA3QH
	 yLXncLc1EbFSeoAr7ZY5n5sks7uuYEj//wi2CsrZnra+bmJD4Tz/XS+XM7atnr0nXkyW6
	 b0IbopJ/mrWrSXcXlJvkcJNJZ8APQ7pjbrqLuyzYFQo6xbiZL1f0x8VaWx6Ht9eIWgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4onybvXs4hJFcTXGoGKR7SdbazLcQwQ/M4gg3cmETLM=;
	b=ytf+rF1Kl7zu/c7TR8vwpi+wbfiLzYBXrH2d0cyrCVN9ecaBa+tdQXc7z15+bo2J/Tz7
	 He61HDT7BCUF96P0+qBhji96ZV93X1VjUsoxL4wyXp8Twil25aomD2JPtxxV9TUvBNE/J
	 GJ0JnDlRx+l4MO1WAyiOawGFKBzKjclfGKvado+bb8O/QDJBMW8ckjHMPK0WLt4lpO7/r
	 Uemw3/619EbU9bqCtHb23e1RZeHBAHSFeOVxpBWlRMmtugP4x+1m0JR0jQjvFmv03dmD/
	 2FuIdzQt1mPkDvCd1esGvgFpfJQuBvWeAPkVsArDDnc4tjfUKdmfJXj65vlWm52yH0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1D8gUWB;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96780606A6AA
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96780606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1D8gUWB
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c4d28f75d62so1008060766b.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721190; x=1799325990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4onybvXs4hJFcTXGoGKR7SdbazLcQwQ/M4gg3cmETLM=;
        b=j1D8gUWB1lmwG4RAfIPf7Bz5xFjhob1cUt8mpTiK1MA6w5PN7vvkm0dBcfikaTVICk
         AxtVRQMsm4pknNfWdAdWxZJA9XKP3Xhn788xSPFCKxKKe3NcEVCGmagsZZnJtHYG3Vkk
         AjCB1JJgrQTDyD893ARRAr7DozGyrJ2VeDTZqeAyveOd5n+OPa4x1Vs+KYyhT2jDsiGK
         odOCLdC+boWtMFIwDP1i9ISLqcndasH20zTOW/AfmA60XG+8EZgrm3sLXdNC/YOY6g6g
         0QQzxKdyQ7xQDXSzr/EypWBXfETZtamen8niODbMIeUvK5Ij9OoSFRjxgzMIDkl1Fl55
         nrjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721190; x=1799325990;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4onybvXs4hJFcTXGoGKR7SdbazLcQwQ/M4gg3cmETLM=;
        b=cTm/9Pr6pjcJrx9yqxjiGR9SjS7v3SM6Uarh/277R/1iHafwQFSjVZKkMLDoS6jQHo
         wbxgpULIndWBU5h5aZfOCkhrgWqr16MeQu4XWjlimqQDgU7/YQ0+0Thn85LKnQRNThig
         gCffgfZViE5lRLk8KA6LzZ9Jxqmf6sWcYQLXq9pxBsXt5n4snKz4bhTtugRj57bDxI4c
         C2BjORzWE4zA2lPAGGxDMJLiY8zH2LIXf96eBy67DcZP9VQqbcpwtw7RKHh/1kv+lgmR
         Dhk4jCh6iFPwX4LM5MvPQLBrMymzJ9ZgooaJP3OEfsRYQA/Jy5MZMPflZmCFeHJhpL0a
         ufPw==
X-Forwarded-Encrypted: i=1; AL+hErEn1agwU51OmM+DQMFg8nr+qE187bsaFUEmVsk54bTY6n6fYUdRjOvtibESUFF0cOKPZiWPaKFQg59BONE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJV0sQJvXuVDBhhj0nPb6e9Z2sHa/+PPvIduYM5aNZ/N1DkO7j
	nqQq29tcwW4YTwGBzeJjz4kpkxgiB5kyVy57T+LQAALA+wlt4KQzh86h
X-Gm-Gg: AZFdTZdp0bZyDBGLUKsAbDXYdRq1ehsMoI9hRufmzYP4cmv3kqVNglzIfEy4fsNoj50
	GORsp9Z/Z8VgydKOO2NhmDEF3geTf+gxn6zdShOSi5bum7qSovYOp377tHOjBJSWImGdkA3++nl
	UjhEjWZFP/GF56ak8ePLub0sg3u7MEyOM64l3CQmnkiTgxFff712E3GETie+hy+m3UNkbnPreK/
	bc35sWlP++xzDM0B7698gd3+1yTZGTn/WXAfxsLwRYW4LJBs2FdwtKl8B3Z4/G9ca1a776k9WxJ
	PSo0H4ODerY338tFgBbRQn1aQTxvEF3azk/E7qTXjiLi/hbfbu4d0aFONLQqJrFI7wyrRMGq7hd
	HtlyaBWzV87xBDAtYFmT5vH6Ovfv1Qc33qt7fYozaQiNyuGGB0jCA9vzdVxPZDgRA+Y5dmH82PO
	W4lh2160Udh7dPx2eQS65bEq0UiE9W0MsFvEnmPamVe/p/wG6Km4J5/wg8fl/p2zYML6BmcZHii
	YdIpdsBuOEZp37s7IPm4sovuJJAc/Hu6JhF7HK7NlqWTfr0fBUlOWncZnmTydw3eH+QX16KKJLJ
	7O934cWxMIE7sXaJQPrtj80roc7w87PAfthiwk1lamDdfXk2vsn5PAn/GlpKrduiKQMkc8Kx1rX
	/JJPWqJAs090xGwPI
X-Received: by 2002:a17:906:a49d:b0:c27:420b:7c79 with SMTP id a640c23a62f3a-c59ea957a55mr1676531266b.48.1798721189980;
        Thu, 31 Dec 2026 04:46:29 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:29 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 7/8] alpha: clear the trailing bytes in __clear_user()
Date: Thu, 31 Dec 2026 13:45:29 +0100
Message-ID: <20261231124614.1639465-8-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231124614.1639465-1-linmag7@gmail.com>
References: <20261231124614.1639465-1-linmag7@gmail.com>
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

The non-EV6 version of __clear_user() clears $0 before using it
as the byte count for mskqh. With a count of zero, mskqh leaves
the loaded quadword unchanged. Even a one-byte read from /dev/zero
into an aligned buffer can report success without clearing the byte.
inotify terminates names with clear_user(), so a reader whose buffer
is only 4-byte aligned can get a name without its NUL. GENERIC
kernels use this version on every CPU.

Move the clr past the final store. This gives mskqh the remaining
byte count and preserves it for the exception handler if the store
faults. The separate EV6 implementation is unaffected.

An AlphaServer 4000 (EV56) reproduced the failure with /dev/zero.
A user-space test of the assembly found 63,448 mismatches in 72,768
calls before the change and none afterwards.

OpenAI Codex found the problem and assisted with testing.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 arch/alpha/lib/clear_user.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/alpha/lib/clear_user.S b/arch/alpha/lib/clear_user.S
index 848eb60a0010..c0edd86de244 100644
--- a/arch/alpha/lib/clear_user.S
+++ b/arch/alpha/lib/clear_user.S
@@ -60,10 +60,10 @@ $tail:
 	ret	$31, ($26), 1	# .. e1 :
 
 1:	EX( ldq_u $5, 0($16) )	# e0    :
-	clr	$0		# .. e1 :
 	nop			# e1    :
 	mskqh	$5, $0, $5	# e0    :
 	EX( stq_u $5, 0($16) )	# e0    :
+	clr	$0		# .. e1 :
 	ret	$31, ($26), 1	# .. e1 :
 
 __clear_user:
