Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739714;
	b=0SI+7aBvduDuLFL0uxXjSbh3qX7bdLu8tLVHj5iUZ0pX56cUQ3oI2nqJkiqzlml2FbNl
	 6NcWZ6o1rJmtOMdgBNE9aiM37+yJ+6IivR1GC0qQK8QXybcIJuaXCtzQ8Nj+qH/gmbiKz
	 jMjIOoBxlxezWbFLoMYxRfJk2c+25tan9oDGWYtDanTsiLscB+o3ARCj4vLleK4fnZa/E
	 WK6MQBxgpsHn3eDyaj7cCDJPrCsUb0Q1p0qvmnrvYuPlPniBJZ/6CUC3bn45KC/C3vw1D
	 IC3g2XJwIElod03xYPm3iimrSTS8Qa1PkKeO2muGYfJjOKOC0KBrBPX3wSNvtb3tMpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zNI2l664f930zDpxElv7TwGRMw4mtNAoh6C5O/07SmY=;
	b=u6a3I+0zWkRz3x1qW0TcVqyNoYtm0X0vlMD8ZxfCG2gasrrAN0xG9RgbIhxHqOtBOlWJ
	 X63fiKyAmch+ymDFgICZrsRphayvUG++mA09tsF+crFo+k31ZGyWOjhPL+3ouHeCOgqFa
	 N4j2WGSNyfO6L7CBqHDmyBp2Cx7rK/8JXaiJoq2bFiuWH8a5P0F9gik6phFAo5Fz0YoOE
	 H6VJxbG3atBj2EC0vFlOxtco4vvhb4++gYy8THUgAe1XpDR26PUqDOcdk7VANR6DmmXma
	 UZRhhunGlqmlyBYuEgKmEIwSRoa+Un5eVu0cF4npffoyBmPq8JvJUHeuaMKtxXV9sGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFwp61JH;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10980606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 17:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10980606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFwp61JH
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso4463511f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739712; x=1799344512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zNI2l664f930zDpxElv7TwGRMw4mtNAoh6C5O/07SmY=;
        b=oFwp61JHUZCuEhAyUD5Ac3BnguHI7t6gWVJGmbhegy9GIYHx3zd2KNmdA68XwWYenS
         vGEfQQK2x9GYKkYWDIkW4GC0qZ+oQEVOhKx6yT7wuZ21gM3jtP3V4ZjweE3XTLocIyjr
         K16GpTNkqItNegimpi2llYc/9Vg2eH8RtuzxCWyyq+f3eithFVrz5aiaWbA2q+1qF663
         daZaJDdTQnu9U+4JL2XJGATu7Q/rPmo0GMOqdYkz3zwa+ZcfpEBHWxJ1uzK16vF2zsPZ
         NCksbSlwbwbu15Ww1WiNxJ/Eo+/I/qWIEqK58hQlspNEQVcdPSmNeVMdmHyU40TVQrzT
         dxmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739712; x=1799344512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zNI2l664f930zDpxElv7TwGRMw4mtNAoh6C5O/07SmY=;
        b=haOAul0td1ExpnTm7Igi0MklLP+njVxUfWigwlETwN9/o8Ya5WFf23lVgtdOTINMqT
         xCh3NttbpGiCJeOEaINQAixNY6bxFXAlZr7hiuq9ePGrC9XU65NfWauYho8N1pAeP0m/
         vpt+BcmBQS7aN3wKG/HBUMEB3jqvk7L61mMksniSOVHW4BuszyJnNOJeQvpvBqnLa6K9
         UtoCRWBp3GH8xHG6Fe5TPYMZZ3hitcn66oJUdSo2nPfJtVUaEtRQn1AGyizAXGJ8hPet
         wvJHn42hZGciDDP8SpNRdKnV1bzz5iRyj9A2+DwVlBeTdQIwYuKn08G5vj2Qx5qiNI5R
         I++A==
X-Forwarded-Encrypted: i=1; AL+hErFWnqx0qswp1/rxY+OEDfqESiVwYCW3dYIq94ZrywKyuSsoRS2XlfXwsrQimJW1Z1fox+gYFroJvYl4lbk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkQTe6CevVQIeiJtSqka0rjZsGfiS6sZ4PndPI24ntsKH64zpO
	t4Vm0vj9JPBJ8PStgVbhxyJesjG6l33h7SzptoPGau9uREucR+rPswFz
X-Gm-Gg: AZFdTZdB7FxjamG01aWxP4zx/W+oBr02wfPEOmgXDMmWIGNyCRva+eNXmx8jt5W2rrB
	RLWAG1FS3OqpU8TBOPVQ5p/RQxHTZlhRFQo8lvp8nBhD6ob+LhRTjFOqTUrFHVLcpKtpDB2e1zm
	Xwv5uqebf5F84A1eetjIUseZh5rjmZiXsg13HTOUFSE9nUqz2BEknYUpTB01y4im9cj7+S+JeoC
	BgeYqOuGizuWx8gtSDhj9c233mqfWhvOQ+KWzHQNyLUVMP2A3/lLLdHlmENOsgP9yW5ZaBiZJae
	x5+jRMD1gVh/MaNhXhtP2tE2kfIhC6Eysf7IbtAsEKYC/NfVba9tOxQVQ6oslIOwaBIEOFY3M1c
	JBJBUyv8eV/96PvYtJFc+7u7paRxyTEkw1s2d5/XU4fkPNqr/wG8P8n+K29rBESPJmFY3dzT5eT
	FXpIAH1O5pTuQFZmIDJyAzTrFvC5+AUMhTERPvT+UOKtdmIqqnr3WuVw3loWiH6sE9EH99i3z2p
	H4jEbrjsP8eknV+qPYYfxKYXR6KPJaxHvHRjD4XA8PxLcz7HlB4kZfS/BhJa4zy+ptVHB3EfJyj
	nFtshXyIa62HUhr3j1bM3nFXm7J73m/8qnq8kvStlliejyWpGzl8n+7X
X-Received: by 2002:a05:6000:41c2:b0:4f1:4e68:a372 with SMTP id ffacd0b85a97d-4f14e68a5b1mr37389759f8f.13.1798739712408;
        Thu, 31 Dec 2026 09:55:12 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1863ca23asm2958868f8f.34.2026.12.31.09.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:55:10 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v3 2/2] wifi: rtw88: keep the TIM download clear of the TBTT
Date: Thu, 31 Dec 2026 18:55:10 +0100
Message-ID: <20261231175510.4090431-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231142308.94115-2-luka.gejak@linux.dev>
References: <20261230144342.3746453-1-mehmet.fide@gmail.com> <20261230144342.3746453-3-mehmet.fide@gmail.com> <20261231142308.94115-2-luka.gejak@linux.dev>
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

Hi Luka,

> could we save it there and use it here and in
> rtw_core_set_tbtt_hold()?

Yes, v4 will keep the interval in rtwdev and use it in both places.

Thanks,
Mehmet
