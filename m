Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1795949997;
	b=pgxnZbR8w6SX/FhzE1F2WAm0xorWaYc7H2rnqdQ2HC34+9+S+XkAIkA5mcjygE5Symgj
	 Vm1MMq4sd44LLUmN4NlQd40lbRW1R56Bevpx09ViGTJIrSsO4WKC+aI5+6OOU9xNAOT09
	 FkzbnA1ybk51uNr9dJeVA3x4isrYhdWWbIR2zJW4xjOIgs32gjEhQ2RTlAZhM2O9YOWaN
	 +VDInJEG3PkzUMJyKqtTxZQ6saZZTcadxqMJCj0uSU2dTI/KiA6YWp0NtZajkvNGIrOs8
	 V7JTOqgwPLeQ0MT83FYPIhzbdQwC0JVGN14tKZBsqfEKivX0+5mCpHBX97wpUYXKX3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795949997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=7DaiQJ8pXs3nuNyyOrva82NfWbLNrtYqJDZF0h2sn7c=;
	b=PKxYwhF3pa1BPqQfB6WxUHk2LZBXHqre1Zu3XsfYYrDWN/GnGHyQHxEXZ6Ken9HuDEC8
	 h0EK/MPsXCF8eULjjEZICNCKkifxtSu7FF9WGzmKMPrs9w8bPQjkeXsQ0KKEdz8plbKxi
	 8iV1jL0Rcyn1QXdlsk4za4pVcWjM9vKVuvv4b3N5B7A2dnwUcNyQ/7BVhUW/ErIBmgbwK
	 YlqYkyXnbJd1/NOrIEUS6TqKIB8vCWqgmnjB1e+PyG8GbxKH1TwfH2B3rmOQdCUx6p4VA
	 01nlBaGogFIL64klG2h/liVBdU9kgQaqqrmVJlQ3U8TGQrUmcIbrm5t/iyN4Bv48hSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ME73REH+;
	arc=fail smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29304606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29304606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ME73REH+
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3369bdbd4so1244552e87.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 02:59:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795949995; cv=none;
        d=google.com; s=arc-20260327;
        b=RqQDLK3qojERs7cV79NDMYA6o/mSULo12J4sIJJGmQbvqocwVRhyuSbAqUYBEYTL/8
         TEUg4Ta1Wj5iP9hap8sg53YuQz2ZIZmz1+ZS8ooccc+GvgJfK3Ye+exJydwOD3lsV1Kg
         urJlHD8K7X0CgJOQQvz2cicEaAPlbhpmzvhvlXGwaUN5hU+V5dvSuk7r/MGOXnhKA/Y+
         eak76A4jB8c8FwUBw4IppxHILSOw8dTXteG52KqvggoD1gQ7uxgsi+R5qornQeLvLfhB
         q6R14nmjh6Zvgxc+U4CRpfHuBaW761cQbaiViWaXT67mrc5gXuRfQhpIBAiAiZggYIvf
         gJxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=7DaiQJ8pXs3nuNyyOrva82NfWbLNrtYqJDZF0h2sn7c=;
        fh=ZbCMTWpAxzfyCB+Eu+LSupHKlnU6z8PWYUjtB8M0Z6w=;
        b=NW+ppwLhjCsjh5b7PlvZnzEuUkVD8KsNa8I7ojhgkKD/fF7R+zSc70RyiWEh6Qbyl3
         kp7BhtASwD2zpL18wEc6a78OP3Q2uItYGVGMCtSgGuSOQUtN6fw7G9jh2o656WQmZQEK
         SeYpZLZVH+4pMjnZdZ82CyiZLlTsjb4/v2Bftgy/69z6NEaBgd2KvpH9uXibMeX5NeDF
         i/UrnMx0J4CpOo9sHbdnxEGY6uaMHl5pAZVU2DdyAqz0Br/rvaUeO8Ky/HG/2NIv2I+Z
         6v90OidHz6eRsuDQUGEnezKmswEHG3Jqejqpccs92SeA/hmMhXu3oAV4p3Tibs0D/fKY
         f+pw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795949995; x=1796554795; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:references:in-reply-to:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7DaiQJ8pXs3nuNyyOrva82NfWbLNrtYqJDZF0h2sn7c=;
        b=ME73REH+EF/cKzC3uvMRRnJfPvRRl79Qxslq/A9dLgMBNr/ZaSTgnndy9ScE2kdbSX
         oY+QQM4bi/SQMbhc/+8TdlBQ/3etP9A0kh8WXD3PiS5wWAl8HKrP1P3mMMX2gDmNsM6g
         NttjhLVJJL8lKF1mkvpOalsrZHPzudmDSVxBBHOZ2M1rwBK1kTryGjLM3jpn6cecbysH
         zdn8qnYy0RqYsgl1Oele2uyBAH6yDFSJVD2Fq7wzqD+M096bu9Dbiio1mZFv9CpwCGr3
         cv4yViN1o9RZRx4ofwRMHDHfNoI/D+PvLnnDlB506Fi/O32nBnqpV09l6I9kqgk7wVU0
         SkJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795949995; x=1796554795;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:references:in-reply-to:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7DaiQJ8pXs3nuNyyOrva82NfWbLNrtYqJDZF0h2sn7c=;
        b=XyWj2dOLoZQpOLE69D0mUczpA4KWzecOWv9v8vkDVNKkl2iEudWvSIlaLe4wSzym5p
         V26lDYWQTbpsZRN8yavG9Cb5mQuX/QYHzXQ1L2f4+xx0YaiTivLYnGdM5yBbzjNtXyuw
         rzI4xSjIz4h1yzPTbRrKPvaNqqmSKV6TnTrSbiQ0JvyNlGHp/gZp69uA8w6N4spU0pLh
         x0GgKtnjv/blGQq6Hi8VGm1YHFAn370196OwZuXVLHZ3+OxJw6OLnC5mBNa/bFL4+/ip
         hfBvAuXexcN5Z5Zk5Fp+MpDx5VQZUUdwCdyWTJflna4miH+ao+Gh34DhCb9njAdoNAQ2
         Q3+Q==
X-Forwarded-Encrypted: i=1; AL+hErEYN56jRF6GDN74tN5XfsHcTxEniHabGLogNFpapUNMJZrY+wF/YTlLGrvtsaIo+m4ezmPRB7xd+nqp9AY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DgsP/hVuj8La7AnayW3iNWN5HnjmF/TAOpwKfse+B2BxvLm9l
	pJJVIH3mhF52Qv5Mo8NDlMw1TIIUaYAi+vwajqjBUd4eipEOG6c71File+uIgVwuQvsknnuUTxY
	uWN0RJjsL862ffLVqn+nHtXmt0mgu92Y=
X-Gm-Gg: AZFdTZc5OyP3M1YdFs/CqbcIu4XC4Ib8THgBKBQKY8pFFQ5fqu+zO03YvDVgRRxx2ys
	w+PdQ1k637VBBJTIPu8Cx5dFMX6Ezh07BgHzUjJAgi5xb2O2xMhy3H4pmPrcuTTyCbLyEwenv6U
	fpzHImSQ0KiDxLcJQ17UArTJMPXdc1+fHa8YC4QmNRC0HlJypsiDS1GOByORf6WRmqGNl+NR4sm
	TgpChl2B2xQ8Rl5Y1kYRh4UeQlZcrvkTb7EupZSRUSkr4dmAiMJoUH5piC8LPMF/K9Yk3oVMzbC
	QyBS5F+H7+3hawCx0D9nPwrZaSdMW4AkbzUS3NkevlkZ2OgRcLRne1H2mrsdPg76dA2J02JafSt
	arKVveZEKPwJt2WD5yH2uXe6Wggoke5mwlyU=
X-Received: by 2002:a05:6512:31c3:b0:5c1:465b:ebe3 with SMTP id
 2adb3069b0e04-5c1bc7be4b6mr9631224e87.13.1795949995044; Sun, 29 Nov 2026
 02:59:55 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 29 Nov 2026 10:59:54 +0000
In-Reply-To: <179591300298.3135.15100657932490371907@kernel.org>
References: <20261125-qcom-ipa-sc8180x-v1-2-48a889acbe6b@gmail.com> <179591300298.3135.15100657932490371907@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Sun, 29 Nov 2026 10:59:54 +0000
X-Gm-Features: Aa3M54oG2RKMvsnxEIuRNIWKlz17bZ5cGKx8ClcvlIF9t_Z9wy2WwQJAi41dG_Q
Message-ID: <CAPcTEm9e9fB+zR7YLMRk9JuAJU5aSzgq36Mpycu0D=Jx_TVBhw@mail.gmail.com>
Subject: Re: [PATCH net-next 2/3] net: ipa: add IPA v4.1 register definitions
To: netdev-bot+sashiko@kernel.org, robertijtsma@gmail.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, elder@kernel.org, linux-arm-msm@vger.kernel.org, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 12:43:22AM +0000, netdev-bot+sashiko@kernel.org wro=
te:
> - [Medium] The new IPA v4.1 table in drivers/net/ipa/reg/ipa_reg-v4.1.c
>   (line 182) puts IDLE_INDICATION_CFG at 0x00000220.
> - [Low] In drivers/net/ipa/reg/ipa_reg-v4.1.c, reg_ipa_tx_cfg_fmask
>   (lines 156-157) defines SSPND_PA_NO_START_STATE =3D BIT(18) and=E2=80=
=A6

Note that this review ran against v1, which was already superseded by v2:
https://lore.kernel.org/r/20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail=
.com

1. IDLE_INDICATION_CFG at 0x00000220 is intentional and matches the IPA v4.=
1
   hardware. In Qualcomm's downstream ipahal_reg.c, [IPA_HW_v3_5] defines
   IPA_IDLE_INDICATION_CFG at 0x00000220, which IPA_HW_v4_0 and IPA_HW_v4_1
   inherit unchanged; the register only moved to 0x00000240 starting in
   [IPA_HW_v4_2] (matching the historical version >=3D IPA_VERSION_4_2 chec=
k in
   upstream ipa_reg.h before the per-version register table split).

2. The remaining points from the v1 review on patches 2/3 and 3/3 (dropping
   the v4.2+ SSPND_PA_NO_* fields in reg_ipa_tx_cfg_fmask, matching
   AP_COMMAND_TX tre_count =3D 256 to event_count, dropping unused modem-ow=
ned
   endpoints, using symbolic resource enums and BIT(BCR_*) flags, and
   cleaning up the header/comments) are already addressed in v2.

Best regards,
Robert
