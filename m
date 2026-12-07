Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796647891;
	b=h8Txlw9zlLDNnJc+qQi9BG5YkvskgnrYpOFudwG7XbhodIjgCTmfu9WqnShgsDyiQEo/
	 UiPORf5iubC//AG5h2jEk/4Rtnzb3QXz8DHCm29TQHNAyXdVDBoMWdNiZmIlCbRLAtGVB
	 GXGU0stdfX0f2VHtUnDjASNK/419R3Ibc0xOpv1EC2xRFWUl+CarxDDDF0FiqPq+vdCf2
	 Xbwi3B7aIBaW1mxSVnLg7G8R2HZpWPjvur/pKwJ5P1qMPlCSFyDBC5xv7ZI/KvWX/Dv+O
	 LChj5cq9GfE29lHZ+g/hePEtz0Oe/Ytk71m0cznRnHNdtaLFNAMWV1jL7OTAn4Ojx8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=PceviACDzoPSry0bnzLWb+SN9f35H68EvrOX7j59KjU=;
	b=41zwRtO01/PR3OLFfw6CM7b7dkeQVGeo0uZAdYamW5ph06jHAj1ktquJfCYyhpgkISA+
	 j+vye2aaHTWxlZaGECPfsDmUhg36MpRD0yaoDud7+PIDoatSJN3hcYf/47lin9s49Ht+J
	 L0I6RVI++oG+Lpfoh8reHxRRLFdHnCdpqzSNwVSNEj//VOmHmX+7lS9+rUp4FRPKWm5yb
	 O2E38AFLbLb7F9MTdZUgIfayu6m3RTi+zWhBNfzo5pK51/Y9sHsUSf6sAFr6tBZjSZUad
	 m86s2wTDYBmFVJ8c7oookgBWo1VVamQPaAnamHbhFZIYKRZftBpAJb1FisoyUfuq9qA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BwST/2X3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43045606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43045606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwST/2X3
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55d2b4a99d4so32620691cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:51:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796647890; cv=none;
        d=google.com; s=arc-20260327;
        b=cGFepydeqsjVRRB0sx8HzHbTROD6wisyvQUUezB+sYatPrAYGNvH4Ew3MBGchI/u2X
         J/pk4aIBvCJceNTZ33JPi8ffh/PtbAeGtFVN6QyP1ZwAJUCRndMnp1kL2WddBjXFu0Ox
         SDBN3/v8ne0u2bbGLRZz//WP4aELRKYNk/J3Y7zut7awq5o1xKveY5UydLAVBBndR7Z/
         2trixL0tlCM6MPYuWNpfFEJtwLwa/Rxt1jjcwHH6Fdb2CygzQV4InF9Ox0qw9S0RsHD0
         Da5Yuw1s0zzyjIJuSH4eisIoAAyyvLNjJN7AiRCb7+4AUZJrsuIoFPcrOW5OZYgQEtY6
         xgdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=PceviACDzoPSry0bnzLWb+SN9f35H68EvrOX7j59KjU=;
        fh=3zNI/bqg92/kWlJd/MffhHCaepulLDjhMMeJevsFd94=;
        b=ZHT7RFSJDhM3hE7g0PtwYPRmQGLSuSxU1WGY+UfPg/C/mzY3W8taxLRSV80Y9JGbch
         VYRTgjg+yO3MKSvC+tjf4u7tJ6Q+ZNC+wnV76RpWY8blbhzcmEU2UiebY0fdCCLzBDtV
         vdobn7YrIoHLHpYByyKZ/lQLcwRjwsAp8hxxUxTkQxJfbkc5GvYWrRhs2HKzNqIxVMHH
         94whBUAzlt3qS8nwJ9k0Y93g3+SwzD1eF9v3PQ+zj8tHOb7frdYNCAS8qdAYr3b8F2CD
         /xHJlMKpm4Daem+5IcLu6qy6+u0dl5Iuyy+lJADBCtGQFygIHbvhQVr9jfmaG8joCbSL
         DY5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647890; x=1797252690; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PceviACDzoPSry0bnzLWb+SN9f35H68EvrOX7j59KjU=;
        b=BwST/2X3M+Ymp4SBYVDy1MJ9iDACBUiGmxqA2tgZ7wtOEuEi73meP6+Bc1xCqhQVmQ
         myVprYdpiM3TY3xEPn77xdvi3fYXo/KSbWjxnLX0e7jCfTJEUuwAUX9WlwUPnjwN3Z7Y
         aliJQra6erR0TFhqu1Z9sNIIU7W98iUIyuY4AOrbG5uBCxDC4zLwhowxj7Nw8K+RvcFy
         FNXG7pT5g2hWeWdJsUVujuno/rA/tqi2emLXSA8fChgG9ahyblluQSljfAE2iA+XKiuN
         OdXhRxFOTZDFYoed2Itohfo8pvjbEA3Gx5ndRYNbLnl1iGYtrrSDSN3amWU9z61Hkoj4
         gaHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647890; x=1797252690;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PceviACDzoPSry0bnzLWb+SN9f35H68EvrOX7j59KjU=;
        b=sF4Hr2LX7uPYiVb62YQPwq8dxoyaYtnGMSlNgybgi64S5ZvszYBbHaimdgkE0lv2bW
         gfu/rVxcv0qXZyVK1Nlu5RFM4gqQ1InPhRDlXvAI9HKIXEDV+eXM9JaOJs7+rvS4gT0F
         Jw5hX7WOWL/arDeWOE5iL0VvVuke3w+X8h5U8NSx14daD9rsx3H6wvseDNNJMwda0M0s
         din9NfJNZL8KRQOzk96Rsu2+4EzlGnJpdWPJRQnET4a/hS/wB8A9bqFInIsopfT9eU2I
         1TMz6lwsbXzlc9OSfhHAyM4lRWI/kFYBMfwrarJg/NotBDeOvf3av6KievH/IsXn7ylW
         J29w==
X-Forwarded-Encrypted: i=1; AL+hErELq4qwoo5kxoTlRyu/ncfwMtncf1Yu6BWH0z9S8HeROYD0G3lv+EeauCHiIFPf5Qq99YDDMKX7Ig6NjDk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UAGG2v8xl5edspSts1tmEFnY7UdFFNvVe1y/51nngUy78hcfN
	a8v+GYW0g/YXZtDSA26QfyJgaFry5QxOstjec5Hq2QX3cP7n+JEr92yvCMRKI5TdB/4t5l+Q+SO
	yu9WbgwKwj3MJxtNSzRtjdiRENgI/1sW1m4RO
X-Gm-Gg: AZFdTZeRpIaHKRSULNonPrZQfd+QDApT9X1X37Isz7OwmVH9UsDXoONuNL7RGKZ59Se
	2ENPWCQyOkR9SO6roDbqscEZ4in5lYIXIZlvShNFNVJRDBeZpsA+mrjTfRwJJgn/runU5ouCjCg
	N5MpRx5EH6SRkEJ6csj+hNYZ3682n+MBBXXFjU/qMuLOIwfEfm2uTnV6XmPd5ZYPLzUyOx9qRUu
	kdLKt4c142WvpYdkWIacu9uyGl1WdlA/685s9uOU0AyDzOeZnQZ90fIOwIkHpsC/pAKjDh2sCZR
	QFofIiBqlOFWQeRkuzJG6vZwCKqJFlzTWit/zvh27CvEUJWaT2Mb+r6IHKxoJ1JyCpt75U3gkgR
	Zx9I5D/enwG5BPPYK78zgDeFu5swGhQo05DxpvOT31LLnhHAvOTTgd5iiac81WR8c49vc
X-Received: by 2002:a05:622a:14cb:b0:55c:6974:3ff8 with SMTP id
 d75a77b69052e-55e389782f2mr149056891cf.36.1796647890118; Mon, 07 Dec 2026
 04:51:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Alex Guo <alexguo1023@gmail.com>
Date: Mon, 7 Dec 2026 20:51:17 +0800
X-Gm-Features: Aa3M54pVZ3FY7NfoZW3A_7Tk2zC46T6J7YaUHRvivIEOOkGMSOd5-IS4-KexF2s
Message-ID: <CAAi4Z-fnUn4d-XgiRNw7r1V-pz9k6t6n4_LwhH2CewLaPUHf4A@mail.gmail.com>
Subject: [PATCH] wifi: rtw89: coex: map DB_MCC to 25G_MCC when bound to 2.4GHz
To: pkshih@realtek.com, ku920601@realtek.com
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

_run_coex() translates the Wi-Fi link mode (btc_wl_link_mode_v1) into
the old v0 link mode that selects the coex action. When the BT RF band
binding is 2.4GHz only, the switch handles STA, AP, GO, GC, SCC and
SB_MCC, but not BTC_WLINK_DB_MCC, which falls through to
BTC_WLINK_V0_OTHER.

The binding can be 2.4GHz only while Wi-Fi does dual-band MCC, e.g. STA
on 5GHz plus P2P on 2.4GHz with BT active on 2.4GHz. In that case
_action_wl_other() is run instead of _action_wl_25g_mcc(), so the wrong
antenna phase and TDMA policy are used for the dual-band MCC link.

Map BTC_WLINK_DB_MCC to BTC_WLINK_V0_25G_MCC, as the no-binding branch
of the same function and _sync_wl_link_mode_v0() already do.

Fixes: af7f59e8e876 ("wifi: rtw89: coex: Add Wi-Fi role info version 10")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Similar fixes:
- 2a6d8f2de222 ("ice: fix 200G PHY types to link speed mapping"):
same shape, a translation of an extended constant family missed the
new members and they fell into the "unknown" fallback.
- In-driver reference: 4d9f08115092 ("wifi: rtw89: coex: Change Wi-Fi
link_mode_v0 translating timing") added the no-binding branch that maps
DB_MCC to V0_25G_MCC.

drivers/net/wireless/realtek/rtw89/coex.c | 3 +++
1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/coex.c
b/drivers/net/wireless/realtek/rtw89/coex.c
index 61e8b601ca34..f41476686199 100644
--- a/drivers/net/wireless/realtek/rtw89/coex.c
+++ b/drivers/net/wireless/realtek/rtw89/coex.c
@@ -9277,6 +9277,9 @@ void _run_coex(struct rtw89_dev *rtwdev, enum
btc_reason_and_action reason)
case BTC_WLINK_SB_MCC:
mode_v0 = BTC_WLINK_V0_2G_MCC;
break;
+ case BTC_WLINK_DB_MCC:
+ mode_v0 = BTC_WLINK_V0_25G_MCC;
+ break;
default:
mode_v0 = BTC_WLINK_V0_OTHER;
break;
-- 
2.43.0
