Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798184374;
	b=nIyrgEIiwQqvuqjAue47XIaVdN9L6oUHf8wchl4oCsSKhazxX8PPVAr8nMFD3nMGiyqh
	 DWkoXziEWawmgy6ITDJL2e0d/L+sjPNHJidZP+yqaKhLFP2l9wkWB30c83fPoARlJaKfa
	 7tZCxl5It7RGGBAx4ESqvb4/DXX80SmAGF/CjSAMvOHqkSW8IR+XvpuxORUaIIwKrbumV
	 WyB2jsmD5laT769Bb9PeITPqKgHjnRp/2TU6z0QYE0aHXeFgxgUYxm8fFbZHWuu7mK8lv
	 M02IHZXWXwBHU9KstHU3ZHQLx9CLxRTxmD8iiTSHUjLQL/dh+oV0On9gst7k7UUtoMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Z/f5vwa5oTbfqLPKFkt6aqNsbUSKHGiE4loQmE+7xLU=;
	b=duXGT24aIH52LmHwILAgXe+CaIm7JunYOxzO/yaGQo/+wyhv7ac8bhzRGdO967piZhMK
	 u7VMIbBM6RXuBRTXKe+dtZ1JNdUproxd1nrf7qQzw0jwDvdLIM1Rgx/KIbNz9p8IgEMJe
	 GeqPBjKTm0NQOyfFQxVeIakaKuF4pQK3V7iuc5ptpeU0DrW9BkfFWTMeLt/dHMsommzAI
	 fYEF3o3EEB7EIuTQIZkTzJsMDtFi7D/kS0zNK4sJOhrrbY6tv0h2I8wam/z87Xl9I+L3Z
	 0z+axPsoYmZiReVpsUZL4zEUNR1220zR4CFln/LO6+NaOgUsVY1EeDKxIu7e+/1Qhow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTCVhrUJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB4C606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EB4C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTCVhrUJ
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-38753d0732aso1297967eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:39:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798184373; cv=none;
        d=google.com; s=arc-20260327;
        b=LaFgGT42XAsOCJOqjDHzAT2zZFCH73S/ycG0KrV3ulXiK+gccwYjuERuk325k5jGG+
         ThHcT9cjlPj0lQYYpCHtPXmyINQP/yMOYvk25U+lRukNlaRKGluvkzSIZuJeooEiIlmM
         WrOtiop0yfV75A5Sx92qQQPmD3aRt0uqc1JJwe3fUX7KqMQwGDGJWSAK4VTlQcrrSuZ+
         WpwubysROZUBShXZi/6TDPWfOhZ7JS/NhrbmW6X/J+Gd0GBNPJuVBiQ0aH/A9j6JWwUj
         stZx1LwOxcw2/bKy6gIkARHm8OYI4nMg24OHrZxMaK03RuU1G91h7GZ1CagG/q6gJ5iW
         92ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Z/f5vwa5oTbfqLPKFkt6aqNsbUSKHGiE4loQmE+7xLU=;
        fh=yHx+XZdmY4OKwrxWh7V8lPJgzEmv0RKlR7lsOYria5w=;
        b=KUpU7ARsek3DxvM2msibF85rApqTPCqhnqAD4V+UcO1vaafjnQDrlM+ehDf8+4u4nP
         jdWV0U3HjbHJDb5xQ4NRCMmO0+BVyCLSoDQu/uy8Ecvs6J7M13xeicWBPeVnFhMl/X2y
         7tbl9eK2p7u4/0yG7AcPEuRgSe8ArKt7+q91FQsMDOfk0hQyRiMGVKO0NLmqLtdz+4uY
         bZmYp70pw76+ABWA+dwJKZyvWzNralHMHsi77BTsI3HKnDSIdzAAp1bo1SNXjYjhwN2M
         N/w6tRiciTmF+W4jrGs3x67CDGx9ZfKOuDrlWuyoD4J4xr5CuHWMdJRFrtHXRHVy4Q4S
         vI2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184373; x=1798789173; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z/f5vwa5oTbfqLPKFkt6aqNsbUSKHGiE4loQmE+7xLU=;
        b=bTCVhrUJFe9KtuUPF/91HDhhrYDJuK+HGUqksS9KWWrJx94enY2X6PWWqCi+hs1yyK
         GZVbYt6+kFW/NP8EObAbaddcZkQSkAVrbxQvyraymfmXnB4C0NrkHo8U1u50BZcv0Hef
         0dTUGpCUg3szIxISYd3Uwn41Wjyw2o9R1z+b/bGoaqOeeHNZpZVV0PYx+uDMb5CUMSJB
         xPO1NM8ifCKVwtNJGJJMFI8zIqK6pM7r1aKkpg4u5BoYkJHoYORsqiScVXd33hUDWB5C
         5SWhEeusCe5Mk2/+AS5FfBjspxjiWH0fFE7yIqy4nC0sUVVcx0Su6cAldvAhIM3oLelm
         GGZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184373; x=1798789173;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z/f5vwa5oTbfqLPKFkt6aqNsbUSKHGiE4loQmE+7xLU=;
        b=xlaQ7LBUTsNlaWN7AERyihvFud3k1aLA1RydhSCQBhaonfDI/ieTxlKkR4RdQ9sIR5
         9pvfuvDPVFl9Ywr+uD4F6mYYU2Gl+9nUcxnLn5zQtPyWT4zwtiCZoleYNJxJ92GiSnD9
         auUUEgYTdre8xDLIO4SRO14SNZrSHeMDukC8MkRBioFeIn+FWkk8sZaIb7DuBd9mOo/l
         4IN3wZhirTfcJjIAYcoPdgNWmveyd7j6pbR8V5kC7Xn6XFkVXg6WxkJoQoCFjlJPMeVz
         Odd15tvvhMiof0k+m03yqB9BSTPKFHFQM2Tcv6UihPWMiMKhLF3oY5tT6NYAeRyhNn2q
         w5ig==
X-Gm-Message-State: AB4q+uGTqh/Cp8QpAv4mq55glqYwBv4AQ8C2/fQjCMZ/qyjvWsHjaMAA
	w9fdbujy1mDbOZK8XZuxNc1E4X+Fc5P4Reqxe0mwvE+zsC1snHKtwY3AeMH9T119PQrby9z1W1V
	dvwQ0dom+9P+53K72yL/jZi3MNlwTBX0=
X-Gm-Gg: AZFdTZc7y/vP0h1AceXjPGLGXebRTpVsZd70ewMlvrnHnzp4gsiJeYceyFULIERzPsM
	9CH0AeiMbabMuxlozKxyAHrs0HnwWtapP8Sih7xCpwpSWwOBl1zW3J9q9kgoZrWKtpWfpnhpnrp
	Iie0o5WaGLPx+k4TmFe3S8B0D/52ETIDKeBghDh5nPoVtxpPbacb8/9//MBAD1tsDqw9rWTw5bC
	JDenYSMPQF8Y1sYf09uyh4ml/fLy1j5ZlLYibQYLgelprWfftX6qv663Y57xcJEaiRrl031hv+e
	ihL8VryR8t89pYRGaL0llxI4I7B5ciMjMkRscUyQniRysFeaDBdUvsl7IMSHivEabKh20WIOBXC
	M7L65QZ94YOiRviJ0SkTZwozQruYG0FT16xn9Sh3JFgN8nGICT3op662ZBIwtZzXRxbq9x4Ydjp
	lFifAmVYCNcjSSuiOXM6u+Teftuha3LDcfL76VmhoMN7SF8g==
X-Received: by 2002:a05:7022:29c:20b0:1b2:366a:e7d1 with SMTP id
 a92af1059eb24-1c9b837494bmr10390377c88.32.1798184372557; Thu, 24 Dec 2026
 23:39:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225023530.75263-1-cnfourt@gmail.com>
In-Reply-To: <20261225023530.75263-1-cnfourt@gmail.com>
From: Mark Anthony Agarro <markanthonyagarro@gmail.com>
Date: Fri, 25 Dec 2026 02:39:20 -0500
X-Gm-Features: Aa3M54qeEsxyTp9ai9d5qGRywpQcIMKjv8br2s0bh0OsoGcDzQrzVDndZ_F-8Ik
Message-ID: <CAD-8RTCb2hCYLNaPGnAedwuFqfE2YFjHEwpEKvVkAaxTXxZBCA@mail.gmail.com>
Subject: Re: [PATCH] wifi: mt76: mt7921: fix use-after-free in CSA worker
To: linux-wireless@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

I exercised this on MT7921-family hardware (MT7922 / mt7921e) via the
morrownr/mt76 out-of-tree build (same driver code), kernel 7.4.0-rc4.

With the patch applied I triggered an in-place channel switch from the AP.
The station followed it with no deauth and the same BSSID (i.e. a real
channel switch, not a reconnect):

before:
# iw dev wlp7s0 info | grep channel
channel 85 (6375 MHz), width: 160 MHz, center1: 6345 MHz
# iw dev wlp7s0 link
Connected to aa:f8:ff:96:5d:e1 (on wlp7s0)
SSID: UniFi_UCG_UX7
freq: 6375.0
signal: -34 dBm
tx bitrate: 2401.9 MBit/s 160MHz HE-MCS 11 HE-NSS 2

after:
# iw dev wlp7s0 info | grep channel
channel 169 (6795 MHz), width: 160 MHz, center1: 6825 MHz
# iw dev wlp7s0 link
Connected to aa:f8:ff:96:5d:e1 (on wlp7s0)
SSID: UniFi_UCG_UX7
freq: 6795.0
signal: -40 dBm
tx bitrate: 2401.9 MBit/s 160MHz HE-MCS 11 HE-NSS 2

dmesg was cleared before the switch; across the switch the driver logged
nothing and there was no splat:

# dmesg -C ; <AP channel change> ; dmesg | \
grep -ciE 'WARNING|KASAN|BUG:|call trace|use-after|refcount'
0

AP side (hostapd on the station's VAP) issued the switch:

wifi2ap13: IEEE 802.11 driver had channel switch:
iface->freq=6375, freq=6795, ht=1, ... cf1=6745
wifi2ap13: CTRL-EVENT-CHANNEL-SWITCH freq=6795 ht_enabled=1
ch_offset=1 ch_width=320 MHz cf1=6745 cf2=0 is_dfs0=0 dfs=0

and its station table kept the same entry (association time continuous,
not reset), confirming the client rode the switch rather than
reassociating:

# wlanconfig wifi2ap13 list sta
ADDR AID CHAN ... ASSOCTIME ...
ac:f2:3c:7e:09:bd 1 169 ... 00:06:28 ...

So the added mt7921_add_chanctx()/mt7921_remove_chanctx() mutex did not
deadlock on the connect or channel-switch paths, and mt7921_csa_work()
completed cleanly.

Caveat: this is a single switch on a non-KASAN kernel, so I did not force
the concurrent-teardown window the patch addresses -- it confirms the CSA
path runs cleanly with the fix rather than reproducing the race itself.

Tested-by: Mark Anthony Agarro <markanthonyagarro@gmail.com>

On Thu, Dec 24, 2026 09:35 PM, Gris Ge <cnfourt@gmail.com> wrote:
>
> `mt7921_csa_work()` reads `dev->new_ctx` under `dev->mt76.mutex`, but
> `mt7921_add_chanctx()` and `mt7921_remove_chanctx()` update the pointer
> without holding that mutex. The worker therefore races with a concurrent
> teardown: mac80211 frees the reserved channel context (calling
> `drv_remove_chanctx()`) before `drv_abort_channel_switch()` cancels the
> worker, so it can use a context that was just cleared and freed.
>
> `mt7921_channel_switch_rx_beacon()` is serialized with the writers by the
> wiphy mutex; the worker is not.
>
> Protect `dev->new_ctx` with `dev->mt76.mutex` in add_chanctx() and
> remove_chanctx(), and validate it under the lock in `mt7921_csa_work()`.
> Keep a local pointer so the context can neither become NULL nor be freed
> while it is being used.
>
> `mt76_connac_mcu_uni_set_chctx()` tolerates a NULL context by falling
> back to the current phy chandef, so this race does not always crash, but
> it can still dereference a freed context and silently program the wrong
> channel.
>
> Fixes: 8aa2f59260eb ("wifi: mt76: mt7921: introduce CSA support")
> Cc: stable@vger.kernel.org # 6.14+
> Signed-off-by: Gris Ge <cnfourt@gmail.com>
> ---
> Compile-tested only; I do not have MT7921 hardware to exercise the CSA path.
> Reference: https://lore.kernel.org/linux-wireless/20261025140123.12056-1-cnfourt@gmail.com/
>
>  drivers/net/wireless/mediatek/mt76/mt7921/main.c | 14 +++++++++++++-
>  1 file changed, 13 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/main.c b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
> index 9b13e9c25cf3..6a575a2763f0 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7921/main.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
> @@ -1394,7 +1394,10 @@ mt7921_add_chanctx(struct ieee80211_hw *hw,
>  {
>         struct mt792x_dev *dev = mt792x_hw_dev(hw);
>
> +       mutex_lock(&dev->mt76.mutex);
>         dev->new_ctx = ctx;
> +       mutex_unlock(&dev->mt76.mutex);
> +
>         return 0;
>  }
>
> @@ -1404,8 +1407,10 @@ mt7921_remove_chanctx(struct ieee80211_hw *hw,
>  {
>         struct mt792x_dev *dev = mt792x_hw_dev(hw);
>
> +       mutex_lock(&dev->mt76.mutex);
>         if (dev->new_ctx == ctx)
>                 dev->new_ctx = NULL;
> +       mutex_unlock(&dev->mt76.mutex);
>  }
>
>  static void
> @@ -1501,6 +1506,7 @@ static int mt7921_switch_vif_chanctx(struct ieee80211_hw *hw,
>
>  void mt7921_csa_work(struct work_struct *work)
>  {
> +       struct ieee80211_chanctx_conf *ctx;
>         struct mt792x_vif *mvif;
>         struct mt792x_dev *dev;
>         struct ieee80211_vif *vif;
> @@ -1512,8 +1518,14 @@ void mt7921_csa_work(struct work_struct *work)
>         vif = container_of((void *)mvif, struct ieee80211_vif, drv_priv);
>
>         mt792x_mutex_acquire(dev);
> +       ctx = dev->new_ctx;
> +       if (!ctx) {
> +               mt792x_mutex_release(dev);
> +               return;
> +       }
> +
>         ret = mt76_connac_mcu_uni_set_chctx(mvif->phy->mt76, &mvif->bss_conf.mt76,
> -                                           dev->new_ctx);
> +                                           ctx);
>         mt792x_mutex_release(dev);
>
>         ieee80211_chswitch_done(vif, !ret, 0);
> --
> 2.98.0
>
