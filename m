Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951577;
	b=P4+bwTkQ+dXjzdrX2SLSDWrjXa7NQPykpo7wcu3d/DmgNUlRsNUd94XVRn3QKxTfJaeA
	 4z/Q5Zk7I9TTl8qPi8n940NfAfHrl6jOd3ViwdLYML0Grsx9mdLdy8SclRymsPdCaJNqj
	 1kpLG7NidfEBCQZ4qPrym89pruxByUQ0Z8ARYZSWrOPGPnCuhkkI4bbIVYuzU/sY0sxlq
	 s4BHre1suSpRCMo63F6w/dTdU+c+PXTaw+m6pijDHCo8sDI3dxd51GYWtm4wc9sWZb1oJ
	 qQ+JLnzzZHnYi+mND0vqypsSPVkMej/EGSODTj+OqZj7Icxfourwwo49C4NYHA0vrEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qTkS1aT+M3ucI8L3Om1eobT+3XLsKupvr6EJS++MZDk=;
	b=oo3JgXriOMQSKiVRRRyH/IctRMFtWlKsuCtxJoBPBwVyf21anBluzojkdLCQ2OpGr4l8
	 YTGBG2gUI2oKqdQNkiIltpv9PVPGU93DQApwrsRerBSKvRJ8FmE9/DFrCJGuOLRl9fE/9
	 /aj6GkWP3L5pVuRZ1hKXJb/K2uBiVVGAZ3mpwno1O/VhMkV8hli0cHgyWIJI1UqOqBOOx
	 hy9jv+fz9b8hS4/P3mvdUlh7CS0hz6OTLlx+laXs2JewYV2SY05keDBY+6YHkMJdqvCbI
	 jzlXA7R8NIjJhVBVtHTrR69MhJ2YNG4Fa9joU/QcEV3qiiYK2LT0678WGa6oB+LggdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prg6ENrG;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 223B4606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 223B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prg6ENrG
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso441301a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951576; x=1798556376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qTkS1aT+M3ucI8L3Om1eobT+3XLsKupvr6EJS++MZDk=;
        b=prg6ENrGAp+6sWsp9+ziGGMfTr61szhtj9U0FNUdgPeW14oRAmN7Re6+h1fC27DF6I
         dxHUkzeejsRBvsjw+kp03lHU40JRaa1WYq/RsgyYOvFEOK/B1GqU5pwi+W+xyWmDeylM
         Xyy4PETVQ2XVjwgAthxUX2mqVAzKDCUDiDq8UmVwM8Z3UHmjf7mBq5g691X2e6gZef0z
         g/xKqOFp1um6zKuK7gJeX2s7V6zOlo/wz72s4LtDyQkW2/mig/uLvtFld/cbSw29czFn
         YNOj1nqaE90K2VUcmAMbLULSIA+8aS2Lew57LETHPGLVyYnOGhsb/TgoMEkti3I6P9Ic
         +Wdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951576; x=1798556376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qTkS1aT+M3ucI8L3Om1eobT+3XLsKupvr6EJS++MZDk=;
        b=ywFp+eqTNvuvN9xqsQ/6YfMFKCOkvYwsznlkBxWQ4SgDPifDMT7lzSwGCLMY1tdHjO
         arc9BvTh8vjiTSnf2mYYN90eI88lDGjYNZpzrnN9AEpEodshsEuiGWQntMUTCJosDAhe
         2Pks3iv4uY8QkTtqIXYsEss7nfBYGhMEHu8eDRE2fC5lZwt4zKqfj7d0oyuPfQN5zP1P
         zaJ47Q9ayHPgPhLNZQ1kPCxlst8SzWtcYCqfDj8qtxS3xH7Z4OokPnQpatFmzlTFrMXh
         lUzVUtGG5yvKG9pYW7d1KQk5CgrdknjTCBgBKXUxwAVdV0Kvtk9mKaNadZl5SJ2MwC5C
         0hpQ==
X-Forwarded-Encrypted: i=1; AL+hErGSieEjnw9LRvWHCUSfoa8dikX/fosH7Yi08gs5mRrn/NZlI0GFFgjbzFk8S+U5zWqIXxCoevsx6vL4O9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSX5dfheiATqkGOBAl1gir+HaCqvL3Zq4GrlJCfuL4pU8a1dun
	NYy68ppt+3AAdheTdCAI7swVVyQmlqOMlC6z9vFD3n3AehFc68ZZ3vUS
X-Gm-Gg: AZFdTZcHLq9NT+A63rDrhbUSyIytiWGi0IeTXzJk29sNE/RJW+ximKCcGhphpqzsLRQ
	t+kogryB1sddh7kHL/mdVxlyS8HRKoKJE19yXDAkZdWf207GJir48MaTv9FJRa7lCdgSWN0ETnA
	Tso/NZFpniAzav0+ikKwGswmAunqsSNw7nnBq9u5d3wuUofnUqnPDOcwml7LE/KWTBGxLJnQ3GC
	hVDV+vXF0+DmM5LLFH3Yie+ELlVnVgQlpGxhT6b2oOldIGLM24MDaRmesEVaNAMvlS8WejA87Ae
	9xJpSJYYVCY14vmNgCr54d0qe9diUWy9cpDazVw22a5s5G7oFjkoIYHFIeU+IrIxiugBg10Ilv1
	TGX499O1JqyA/+KiTVEC8nkhiHn5ubx/vh4lR9Cfiy1A1DAq81pb0WS8EfmcbQ1iW7IALBsa/79
	EdGRTtLllifNDj6R5DMvfBO10oYcznaS9feuhdvbzGaT6uO4pZJOJpFlKRLJLXgnBlbkwQLKUq7
	NJNDx0L860x638HLkbPU2+s1RfYTNBN2Z0GjK6Sr6NDFVX4MZm32cBylmB1j2V8byptB9fg0mCp
	gv76G3EPGTJ1R5LvgeSqbI19szlh7Yb+RjnDMTWfid7NnAcZp4KHf8s+W07PwCm018waodhj2CQ
	kRbg+NtCqXDrdaA==
X-Received: by 2002:a05:6a21:2c03:b0:3e0:dc12:8908 with SMTP id adf61e73a8af0-430de2ed222mr2044116637.81.1797951576378;
        Tue, 22 Dec 2026 06:59:36 -0800 (PST)
Received: from penguine-hp-laptop15 ([157.15.89.51])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d129e96sm9019721a12.6.2026.12.22.06.59.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:59:36 -0800 (PST)
From: Swapnil Shinde <shindeswapnil028@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Johan Hedberg <johan.hedberg@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Swapnil Shinde <shindeswapnil028@gmail.com>
Subject: Re: [PATCH bluetooth-next v6] Bluetooth: btusb: Fix RTL8723DE warm reboot
Date: Tue, 22 Dec 2026 20:29:31 +0530
Message-ID: <20261222145931.9386-1-shindeswapnil028@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213210926.10751-1-shindeswapnil028@gmail.com>
References: <20261213210926.10751-1-shindeswapnil028@gmail.com>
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

Hi Luiz,

Gentle ping on v6 of this patch, which addresses the Sashiko review points
(scoping the shutdown quirk to 0x0bda:0xb009, keeping runtime autosuspend
disabled across probe, serializing hdev->shutdown() under hci_req_sync_lock(),
and canceling pending work/urbs).

It has been hardware-verified on RTL8723DE across Linux 6.12 LTS and 7.3
kernels (tested on Arch/Omarchy, Debian 13, Fedora 45, Linux Mint 22.3,
and Zorin OS 18.2). Please let me know if any further changes are needed.

Best regards,
Swapnil
