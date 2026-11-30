Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010486;
	b=4kkfacw9ZEScR0/4nRCP4TZT0zsawffrjS647YkWbt2MxHMCRse/qoF3/x1FhYDzOzhz
	 jcwu2DHtRziGf0bjG6xxvR6j6IjTQeNn+JxYHPd0ysH1I5fz3mVMPZktt7kFf8Jr2GL8e
	 pWbHuoQp4+eqgmIMpWPYxRq9rHLUkNw73dp0NoEXDTxLnkXIbGS3lZDCN3JziqfFxt69m
	 i/PZpfknpBOKSXvd0UKgSX5fZQfwkEku3wsqJdPBe0zL7SPJvBqinsl68v1N08I5KHvuW
	 hNK6ao0rLNovQXttrkOG8ZGjNkHEx0UqNSy202VIHlFKMmsMtPXQqDYp6YxQcYwDxIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9IGUg9/TnoctKKVg5frZLFCDN82c4OPhZdLH1rgz8G8=;
	b=baQrp3AIbio/uwPKhVGQU9zUKod4GzbydiOamoRbaNB50ot5gJPxoD9Pddm9dVhyeXKv
	 PCte85dJ3P75jv1NS81QF5pWkwyIFSIVb1vdXr+vlLK9fREqcL2+Yeh4oPJOTk66zAK4j
	 Wz4hEa8uFdugLNRWBxgnZVZMZnuCHAu5WjuzkHlOqZ00Kt0I1A4VkgJkG8Y/g04n3Wjnp
	 3qBOBZzy168GjVpgrELcCCiAj6pjX/Fjuk0Nbea+4dOJYQ/KyvEkrowg905mocGHMhbGT
	 45IIORoi44HLRkmnCXzn3xhmIqD3xk4h3vnNAREe4hI7KyjlKd2PFRCzOFSNqpNmJNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHBx5uNg;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D562606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D562606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHBx5uNg
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b32bc605d9so4705959b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:48:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796010485; x=1796615285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9IGUg9/TnoctKKVg5frZLFCDN82c4OPhZdLH1rgz8G8=;
        b=OHBx5uNgiXg5tJigVpYfI1BggwEpZ0tBpzXLi/bkG356VoW4oj0fmP2LsP7Hzl0Og1
         2i3up53tp6+PwJgi3fTOxELo/6vBJIh+2Ji9okpHlzgm1SqyNlN8iug6VTKWx7Wmr/Un
         4grVzzjw8gTaRFTT6k0tVS1AGe7ay0SPhDhtIbTz85x6/RPsg2HPVhbXIN74XZ1cUbrw
         wPRQY+oezFksy7zWEorGF4pjW0cP4X9Qfnz/5blCjrCQFhpYxPDo2nJp8HOzgLMMc0jB
         xZvjEkMPPv4elpB26vH3UgNtNgtN7SEMXLXrKKlnz2z4b+b+J87oSwEPSBK7n/Imck8J
         641Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010485; x=1796615285;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9IGUg9/TnoctKKVg5frZLFCDN82c4OPhZdLH1rgz8G8=;
        b=ABEh1D7ZoO1JidnBVA2DdOW7hbZkDO+gpQLZ8le9b2kjDd4PGtunC4BuoGW6ldgqTP
         TDrXXjV2Ec3P0yWQnXwikgWoZ5SbyKjqXB6CQNAKWSx132jQna8sk4iD3xGp5eeWxIzL
         07YU82bQigo8BSXen4S1iknYqmYFa8yzfKy3M4kE6qJp6to529F4dP2aiv0xACF5eUCe
         u3o8g5ndFJJh/T7xzEVRzeuvsy0a2UFha5zUGvuNcAX+L3Nxwz+CGChnDATVODwlDg8s
         9OugbfF4IkHmY+8jeoFrmEb7nt3n/gWgRdDegSxHXUWVeTXOgzdL2mAGFpqnhpmaKaLm
         PmjQ==
X-Forwarded-Encrypted: i=1; AL+hErHWx0fEvmW6QTkPg22t/hTVMl0vSi8E2vvr/5Ke+xYKoK/vGaxsiXSUy1YdFihwX+JcojAH1bkP9MQ96+4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/p+tPOfQ86VoH8GIuwh0/Cu0T/TwiFB//eLm1QNC/SBG2n6oZI
	bESErmSGKv1xmpltyZKI4fQKmhqma/5dhZiYYROHgEFLvvNCTbcd0jEyL6kVNIqa
X-Gm-Gg: AZFdTZdT1MraF+j2LxuCEbXLGF+TDFpZVUhSY5ptKbA+GXuiBZ7LwPBcDaCtWqXD6na
	UoB3L9Koi6MRpIlMYApp6VePOABHTwi7bpenvspbREeAfNYkLauePyJn6n3lD62iO6LW04cVtz9
	USEZiOaDVvBiXuBKyqCnnhHDZFNTlAYlphivP/oHtITLYWZ+oYKRQBg+VRn/Z26tYboRKFhhYZt
	1N5G0wNGY3rozsY5/mLTGOqCSRNKHqQ3Xn2pkwA8E2nRnG+ScwfpE10XotM+RGpyfBXik52RX6a
	TnPTMmYcrBjn7VpjT7OeaKENl+gL30MPkujA3GHdDbaF+rC7q26sVEVcRBGf5nbjrHHOHzRtDfA
	twRTJvqGz6O7tbO94oflsJp8LokO1qG+ljdq1vZ0LxFtq42JuuikISJTudfBQWCerovV8Mgy4cE
	abf89PA04Vpbh2MjhnPZnxh0K24csDhCbrG6JfvuP6+zogy9e+3G5OhfWL0Wyl8maVJFIUSv6Su
	l7HUT5tKVtOU1dYzUWyKRz7zfbs6yQgthOvhxuRNX26dbfEtOQ9Cpg8XWUov5U24EkZjHbRC/dE
	P/clXCOJV6Hiu+DmvzLG5u5T8Q9jdoKzVv4pR30Kb1Ag7CKPahdJ159BwOwwZ7PVwFnSBTm/WCy
	4zdB7aiqs5zVDJAyTjPG/t8W6Mg12
X-Received: by 2002:a05:6a00:2341:b0:88b:9eca:951a with SMTP id d2e1a72fcca58-8c8792bf466mr30627537b3a.1.1796010485322;
        Sun, 29 Nov 2026 19:48:05 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ca64ec4b9esm14602129b3a.24.2026.11.29.19.48.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:48:04 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] ASoC: hdmi-codec: ELD fixes for unplug and hotplug races
Date: Mon, 30 Nov 2026 11:47:58 +0800
Message-ID: <20261130034800.824934-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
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

Two fixes for how hdmi-codec handles the ELD across hotplug.

Patch 1 is v2 of "ASoC: hdmi-codec: Clear the parsed ELD on unplug".
Patch 2 was sent separately as "ASoC: hdmi-codec: Hold the lock while
the ELD is updated or read" and depends on patch 1, so they are now
sent together.

Changes in v2:
- Patch 1: clear the ELD before reporting the unplug, as Mark
  suggested, so userspace can't read the old ELD after the event.
- Patch 2: rebased on the new patch 1. The unplug path now clears the
  ELD under the lock and reports the jack after dropping it.
- Use my full name in Signed-off-by.

v1 of patch 1:
https://lore.kernel.org/all/20261126103757.655758-1-rongh7426@gmail.com/
v1 of patch 2:
https://lore.kernel.org/all/20261129083329.786322-1-rongh7426@gmail.com/

Lin Tzu Yang (2):
  ASoC: hdmi-codec: Clear the parsed ELD on unplug
  ASoC: hdmi-codec: Hold the lock while the ELD is updated or read

 sound/soc/codecs/hdmi-codec.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

-- 
2.51.1.windows.1

