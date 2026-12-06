Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796554209;
	b=LOXvyWIhvFezN/BtZHOFpQjLwgbSYWQ23I1ifm1zB4iPBgu9P5XJuyGyYjuZcS/w8QJi
	 CicFF4q5rkqsJOxvaHOsA2NXHusfuW1+zH/QHWzyzQzfV7nFfBEOz2ZooQWUqTkSqWKL8
	 HdN9dloHDAl9hRP9GKk0Ui48jn8lnEd9Dz5hC1c/dOkocWaqtp0IBc8re7pnI/F+8mgPe
	 R4eJNau6PrVL5x1iG0OdT4jb/o2jsBpsaCQDLu5LjPaPWO5zkvN1Ne83+V4q3DXXKZBdd
	 TtJY5jcQPQUvOy2VbqhJ5FG65UJMTMEuN1EO9jLT2RGbPpJimVtkEY2NqUmhr6O9fOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qRnFAIULOpbJGk0BAdTEwKouyMnGdQxPxf7znW/45oI=;
	b=kht5fy+Ig2ZBiec+zktpN3+Oq5mjL+3aXYtkYZyzIa0Mhg/9m6LwmAM01vkHOmMKzm6a
	 b2KCnqsM/WN6FwhlMTzzossRLF+Syq/oqHCeRBxWKttF7Eb1RkosoTeJ/iYCd3ct2BUPG
	 Cz735MrAzWK/931PHe7K9UkeaQnleUvq3wxXo1wYVwBEW9EmOhNBW8paEmdxWIBW98Xkf
	 2s4lLVkintNrtSlpWb4yrQpqzv4Fd23pVgo7Wd1wyY0x+KmsR+GeALb8dJMwYRlJdBQog
	 05FIMq4AmRn9xSzRkbJeKAk3UCijsRULcXSoBcNS/N8RVSW4NaDJ3P7g9M5bPm0oV/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWPX3ion;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F8D606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F8D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWPX3ion
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso2419558e87.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:50:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796554202; cv=none;
        d=google.com; s=arc-20260327;
        b=CcPBoAPgqxgbHx6rOyOGlEtSCH823oIL3/7+NOj00m0bjCTjINOJObtxtceos1LsSC
         SmN+dKYBo4YaKAoeU8b+KFtXoTgfKeQRclXO8XCBZusxKu2GbA3tqiOWK58ejgZhBd+S
         F1J5ny8Alp4lvkUHqFux2oCsHyLzwyynNrl7uMGm2ID1G3JLz3yNgUb6hNYzIDKZb4++
         ly3Udn5XRbHd3Ng8vLMsQuyCLCeilPJluT7W5nMF2ML376diNOx8aLfYPIX50MaLqOfk
         CVwLvLEoAJ1BW3rf8s1+rBWwut5eRB1oXCqDyxfnyQp9CWdVm8Gmd1p4BtGLG59Zixfb
         PYaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=qRnFAIULOpbJGk0BAdTEwKouyMnGdQxPxf7znW/45oI=;
        fh=ucw3+rHe4BP0NgIHPAPR8GgjrKM/6qVttxPLLPc8mgg=;
        b=SsknPxNZQRzknp4ca/3xNMPU3FsCqNDWBcPLhGJ9bXQV8dKCOAVMleZtdEgxkhNFNo
         Y04K69lToHAv9ZR/PEm7TgwfPRpg2B/qqWdIpbXx67MLFtydBo1LNCovqwtXkvd6pu2a
         QTkZ6PvBGO80PKabj8Pu2odpBbn2UoL5la/X2m+vYwmGToOcsFa9hzQaSpD63b7X8efk
         LxLp+kWwMmYsDrB5TruEgPLjIJ8RIMwG2YyXBKK2kXPRLbdxR2OXE519KDJutV4Nb9Za
         GYE5yFkN+5j9CSfaoPFT9j/sSOXnbhq/hAO0YmEJQ4M5gbDfw1dWGbHkzA58ANcSG1gT
         cXPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796554202; x=1797159002; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qRnFAIULOpbJGk0BAdTEwKouyMnGdQxPxf7znW/45oI=;
        b=sWPX3ionwngPQGe9Oz8gYID/Fue2M1c7TDuXrqIRTOB36oIhcL/MRHXL75aXnBcHUi
         fsXLb57nz8Xlpl6TLQ6E8ZhfycW0hd/Ifc9CHTs7bPYb8rEJfDlFgmQk0gabINCDMChO
         8RqPIrABtzNryHvQ34abpxnyouN+nInQ8vhknVZKKYFy61yWA/o/5ICQzjUDr4yvnDY9
         CAPk4ZxoXa1pT9119a3bu7EpBCObTqohe7dt5GlWDsS7WLxaJyFCBFmxI6qBwX6K0frh
         DOfO1JoZTl0zsSiJLHnih1qxQbsxf1snNKPb6Y+gaYcRKt1iWZNtaEhPW1olYYi6OsWd
         pUBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796554202; x=1797159002;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qRnFAIULOpbJGk0BAdTEwKouyMnGdQxPxf7znW/45oI=;
        b=XEUbBMqqtm96oMpGpkzeV7c9PdO2ZSN5K71pWubVc436OTDLt6HRq9rQchDTwEq2LQ
         OezdC+HYNMWUYYk5R/Xe7OKNAK4oU2e41clNlPhk19YqQ4b/o4WaLAv9gZrq6H91escI
         cJefufk9MosmfbUZUzf62BYE8b7ErMqLKaYg9LyLW4Zsvg96si1/er20e1Duhp8ESfYv
         SUm3JVsNSVQ9rZQMx4UXjeVqUgbOcLZdB/7NUzptz0riAFryQ3F3nSurjaBweul07EmV
         nfHj4Ym6q4XdW5/aa3fJkcplplpMvj/liIB/xnegxxBCtBrN9ZD+seINLNuKTDGiPgrv
         Fcig==
X-Forwarded-Encrypted: i=1; AL+hErERk7LsDkiX6GknW8KGmkBmLZGoX0bhqnFOCQceA9X4BC8mDQAcHKIQbdVJ7FWtkWEZdlZAyJ+LyBAggok=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPnG+rV0QlWxhXFNv0HyzCCNbnFX++Ww8NAurCgelWDNH4NmX9
	D7BY9SdsX189o2s6QOwIBRYa6B+W1pRFmcT8xwRJY6rbrO9Ito+2HtEJlkfLgNoYRn1mzpWrTbX
	EPRu4HlfcJelPCOEZxo5P4XMXLmxt7PWIeRC1ru0=
X-Gm-Gg: AZFdTZeQJgFU/S9toIEcZ0aqnIhJl7qpu3OmejpIRceFrabxWY/DQ59nY+wCokcairY
	SB2RTbXpP+jyDtYTCaRf5Ak2icucnd3W0x0xSB18ikC4i8Dh0734j14iKXJSJLnfamxwkmMccvT
	joIIlULoxu+PMGwYOHESMDx0ZqunQNJyqT5hsOMJggP0v7U88E2j30xPM3qmEWbI4jOfJ62fAxd
	1YVucLK/BgR4G4VXUBZzZbNrKthV1PMtaUB7qgrZin20pAp6p5bRrF4YHFyQp7A/v7CxHzn0Zgq
	BG1pPYEAH9v1m0msACgxcbF1hX8x1HUy2uPXAR4rBmze7e8tBhQv+NGC88BeGtuj/2wzWHSkaUM
	+usYbAUjaX6UXTiOHb4jabYKyApR0W/5V92gmzLoLaL/SgMWkRZ0FY2CAsWT5/CBK33bITd9FZ2
	wzc0k3Ov/r2oapoMofklhzPmxW47ukoYiXBml9pgobQJD/Md8SS4ryf3+H7Pocs1aH9pQNf9AQ+
	K/0Iv7wFhMdWnWqaoa1vg==
X-Received: by 2002:a05:6512:619:b0:5c3:98ac:32a9 with SMTP id
 2adb3069b0e04-5c398ac33bbmr270860e87.0.1796554201752; Sun, 06 Dec 2026
 02:50:01 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:50:00 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:33:35 -0500
In-Reply-To: <179645308074.3146.1852550158044237615@kernel.org>
References: <20261204060651.488-3-luob87709@gmail.com> <179645308074.3146.1852550158044237615@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Sun, 6 Dec 2026 05:50:00 -0500
X-Gm-Features: Aa3M54qz8TYwtYCNRmdNmhI6hTDCFnb2GjGGNiqf8XAhgqEN_gLSHH3Jc3ueSK8
Message-ID: <CALa7h7G2=CmS=KnQGfN6cp3N7GcstpLx4s9L5LvdUvppikiAcg@mail.gmail.com>
Subject: Re: [PATCH net v2 2/2] nfc: rawsock: move nfc_deactivate_target() to rawsock_release()
To: netdev-bot+sashiko@kernel.org, luob87709@gmail.com
Cc: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, oe-linux-nfc@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thank you for the thorough review.

All of the reported issues are legitimate and I will address them in v3:

1. In Patch 2/2 (Critical): moving nfc_deactivate_target() into
   rawsock_release() without waiting for an already-submitted in-flight
   nfc_data_exchange() opens a race with driver completion paths such as
   pn533_data_exchange_complete() on dev->resp_q. In v3, I will ensure
   deactivation only runs after any in-flight data exchange completes
   (and never synchronously from ndev->rx_wq).

2. In Patch 1/2 (Medium): setting sk->sk_err after
   __rawsock_write_queue_purge() can wake writers via sock_wfree() before
   sk_err is visible. I will set WRITE_ONCE(sk->sk_err, -err) before
   acquiring sk_write_queue.lock and keep sk_error_report() after
   unlocking.

3. I will also remove the inaccurate rawsock_release() mention from the
   race 2 description, update the second Fixes tag to 23b7869c0fd0, and
   fix the From:/Signed-off-by: author metadata in v3.

4. Regarding the pre-existing lockless dev/state race in rawsock_sendmsg(),
   I will address it in a separate follow-up patch so this series stays
   focused on the teardown fixes.

pw-bot: cr
