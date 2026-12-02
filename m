Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201493;
	b=0CbWYu6S0mCcl/uIcGpMm5eHqBKnBStybTCSN5exg7e6dnYnp2bawuIYpP3pywf4XAOW
	 KyqsfzK2/qbvD0i5szypsyBVirYX5S9RRUidk4H/LR+phMNx8iDhpu5RM/vv7WHLcowfG
	 yHycXlMhck4wfK59jaFrbJ35qDlZSTplogU6fBIQcqb84LJMGM3Ida8ApCegnknElcoQS
	 R4Mgy7jFlQVgWE+Kr99lKBs+oQeBraSkyh5VVWVcOgF7cupvwiVsaHA9iw0oAXLMXnr2Y
	 hkIvdoQBhMcIVua2tYcxR8dxrj2dOaglEz80YKUlLQtZmGKO6GuDYp2wojQO8B/43sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JEZBk+zd/kRzMF7w7SlfRCruJnHGwtiFZu+mSc1N8k8=;
	b=191+vIyLb3DpHUidRZUc/XxxLYmf0UCXHESOwWe4joiB39HfUQAVLyAaWoNUzlKvBV61
	 XlP5xFcf2mRILPA4pNJItPnb1IUOepKE2sl6UUM2Gv8IkHKgb54ZfUJfxkg7kMV0HmK1Y
	 FNLV2s6nI6ZO8PLuFMy/KoqPkRveqZjCPyZxvi1jn1k3OXrQTf682Ky9fJLfVWcFhsBQS
	 BHLAJb42UHs4uCPl9uxEFFW4sK5KOSb6a+5ATsufZc1MKKfkJttjTnctEq6mY+2hlAJ9V
	 bLFMPItQ1HOVQtmb/4cpHbmjQPY9gcEnbdF1nStbNh4HGCU2gCY5WSpTtsJgHIoqPsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Vvr/SjvZ";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678C2606A68D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678C2606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vvr/SjvZ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so6941801f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796201492; x=1796806292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JEZBk+zd/kRzMF7w7SlfRCruJnHGwtiFZu+mSc1N8k8=;
        b=Vvr/SjvZE35wOYRxCwhUA0Uxpg/Dv/BboIboQD4+Bkm6VPBMLqK83mIlpjx4abh/pS
         AtVOFhqgv2GYyOKG5F63FnHZwY6D8R2zG8i9nqMQEx8+RpzbAv3bsGWiPx5hjSZACcz0
         UKmk4oUeZZvm/4HY1QBR8CBEuJ0tdzqUQxKNLKNNXGb843FDJJqtKBLYgDlD4QLr6ncX
         g+LzqpkPhpcj3LdmKbWi5/dpAhtBXx6/D335UYQbL71zA3eGuhxgK57zYx+ZQlhi+n46
         cCmA2vl/8U5wwUghyNBtKBy+nUgi0ouxwSp+dFBtwqjh2hJdSvRv8L4R74Jfwa4KFlEI
         Gp/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201492; x=1796806292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JEZBk+zd/kRzMF7w7SlfRCruJnHGwtiFZu+mSc1N8k8=;
        b=Rl8VONXRhzwAt32h8za5B6HlHArESKaKw593tScIf0MgG6C7ADAtLAn0VS2P1VtxTL
         MIqtrvBgfthQiAj1ZiBXurVmAN9JpTFg3Zng/u1TuOicBUlal4ByDbXE35L8/MMp6SOy
         i6x1UC7qPzYZpXDZFCRNr4Sy/iTphF/49EzxCotf7+RPlUjWxD1AD8e1EG0NGBogPg9j
         7nkhWw455JvdOP3JYL9zrDb1OYXj5tMUhTgi7GgNUk8/gG6ZCCRsCwi27B6zpKtbow5/
         A8k65IsxiNupdYrBWNfA5ohVdLUNS2S7cv4PdVPIBuvi3p2u46nzg+1hTcCB4IGDgdE7
         WhIA==
X-Forwarded-Encrypted: i=1; AL+hErF282TlB7An/NKzefvuuogktJtj3sFKFcG29A99yVtiK2aTiDw/s/nq2NPgpI9leOJ501w/W6qtfH5Dr8c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PnbEi35cUlrAei/slqX0R36/MEmn8LsV1v9DKIHxM8S9hezsm
	1fKhdpsn/a9Pl+bUquH7HycAFKoS5/1eBYPhPlWKZC19yNwHpHzIdzjj
X-Gm-Gg: AZFdTZfOuidQP8SjqRYLrYBd0wi8QT+dWdMaeX3J43BdueQCTpGTt7D163BWo9CRi8d
	iNa5ZQPfJOUI+E5eL1j2Rhw28Lo6dOaKa7tl+hc/BUU/hZ4duIR+h60e+iUqiR66RsU8vdtOm7x
	Ze4x+u06RveyyaguazIY4+yC8LFXCrDbRL/gB+1gLLMMiP2k/oFPY+A2Gkz/hEY5O9FRxRn0Ko8
	dCk8xAa5fbaoCh+ggJUKE1jQCbQnleyha7BB4GUrhzYCS28ne5g7ngk1KPB+fvT6tq1VMZKe7gc
	HM7DiAW5Qp1WvonVG77AziOkttiNTD4SBvPkD3ZLuqwrcsc8fzm0ls3wXe094PgaVPo0ZKu22Cw
	lbB8uKhMW+nXqPxu5SDJBooFRxh71IB7ACfG6gf349EHzmPJYxche8PTfQZAvxtnbBpPJLW8gCH
	Va7+i/xHjubpSzSDNuLBjV2Q7Mf+OAU31RqLaEoGwvg4Yk9Zl46RN1g/gBaB1z5AMlBY/rYQoO5
	o06eSveoFu4UQMS2/5H0cQK6vWgVKQtKoxvTFU9UgdMOsnHcxDsd0wKTUveLTTN1n65zidEJ10/
	/t0iExr3taU49wQ13Hex/ZaPqlsGcIh5Mg3zDv3IbxOTOPh5ba2wFYt9
X-Received: by 2002:a05:6000:461a:b0:491:1e3f:a427 with SMTP id ffacd0b85a97d-4abb4b84d2cmr70974297f8f.42.1796201491654;
        Wed, 02 Dec 2026 00:51:31 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110ba3sm63125595f8f.35.2026.12.02.00.51.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:51:30 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Luka Gejak <luka.gejak@linux.dev>,
	Ping-Ke Shih <pkshih@realtek.com>
Cc: Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v16 2/3] wifi: rtw88: support channel switch in AP mode
Date: Wed,  2 Dec 2026 09:51:30 +0100
Message-ID: <20261202085130.2525598-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <74ecd13d80ab471c9ed3089560a7b7a2@realtek.com>
References: 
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

Hi Ping-Ke,

> I think you can just call chip_ops::phy_calibration(), no need new
> chip_ops::switch_calibration().
[...]
> Or an alternative way is to not declare WIPHY_FLAG_HAS_CHANNEL_SWITCH
> for RTL8812AU. Both ways are fine to me.

Here is my plan for v17 then: call phy_calibration() after a switch,
and keep WIPHY_FLAG_HAS_CHANNEL_SWITCH set for all chips.

The result:

- RTL8822B and RTL8821C: no change, phy_calibration() runs only the
  IQK, about 25 ms.
- RTL8822C: phy_calibration() also runs the GAPK and the DPK. A switch
  takes about 0.2 s on an RTL8822CE and up to 1.7 s on an RTL8822CU.
  The station gets no ping reply for up to 1.9 s. But it stayed
  connected, at least in my test.
- RTL8703B, RTL8723B, RTL8723D, RTL8812AU, RTL8814A and RTL8821A: I
  cannot test them.

Do you think this sounds reasonable?

Mehmet
