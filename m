Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795956621;
	b=PeUI5wwMwfQLgozMusWBy/D1MI3hJM8dtA3jK0+bfIqpYosQDb6IM9Hvv1m0hWNzGMnT
	 ZEC16zszbQLJntLcqh2rLG8gr6tpJ4/vx8PtEtFti3XiiG6cuU26uhr4Wx4enLcL1udoR
	 NX7LlHombORmzUbhcz3Ekez3nCTA6tmsDNDB0EZSBL/OPG0REZp7PoGhLq7CsT7yxT7ws
	 zjHq/9QANbG8BdV+kM8Y4RswQ8BDJsP+pNj2CtyDjgp5KSYplWp2PqcvR3x2GOO+o09Eh
	 bu6nO/3FpkMgL44pKdj/fl/Fu+8nltjmrirk8YGxVYKh2SJyy1rYKQZyEFP3Uo4aCsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795956621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mu7TbOTvalcRlWzjLlVCnxi4bTObH9GMAYbM+uO1kYQ=;
	b=TOz+40z6ZxE/zPwUiyrssTXK7fVHjoloSzlRcMFURZeMCBQ13tKoH44qejpBOzIXcqlE
	 HqP7QhEBdzBu9rlDCc6PBKrgZw9RP2Ov8WYV5Mma1SpGOvAbQ8B9KD66SBSVP4CvYoVlH
	 yBha/fac7ONdkVHcV5dDrMd1YLaDuoDfyExmWmBEteumfoAyU1p+m52iRrw3J+jFVlL0u
	 iLLQuKpJ5Beg5LwpCB+z5uZi9lMekZDLecV0yJ1zEcXXNO4PlvvU5z6byiEgU6FG78IFF
	 m+7pZtI5cd88e9WHkr4OxmJFHyAe0rJD6FbS13eRtN5TX2IeIamCiIwIwjW4amF6Evw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jHvPYB8Z;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D4AF606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 12:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D4AF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jHvPYB8Z
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cdece95eca4so855899a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795956620; x=1796561420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mu7TbOTvalcRlWzjLlVCnxi4bTObH9GMAYbM+uO1kYQ=;
        b=jHvPYB8ZRQkE8aO+Ila8OaZJsvmuOHzftdznOzrxSIL5EeqFgBUtQ0Gm6Jytd+XYbT
         09n/9ps47ZOxUAF8RCpv5/Vv0gx7BP9UQJ/6vrOgpf2XEe2fZwqyXJPuFONPUtsPwPQo
         U+2XoCJ0tHThjGjTQfgGSCeMhl2iBT7QWt81m5SPBoa40TMCl3bFRJykLSyCNf187rGh
         TX9/DhmzDyM4ksht3tLTNpnPEtdt2CCOXMJK9wboHEtd6JVURkSURTc3DRMRVf+L3xX9
         LKIs6nLvhJWyBX1XOjqfoaRuF5qn8Hqh/1j+vSQ8pP3GDVFC5yYdsrecOtrDRGoiQnJ+
         E6SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956620; x=1796561420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mu7TbOTvalcRlWzjLlVCnxi4bTObH9GMAYbM+uO1kYQ=;
        b=iJWfMfeNj+Nsf7/aDyM6qr/quTHvc7MzM0pOdiH1WmUdKKEC7+F9MVJ0009F8Ri/em
         WPR4uHqFPXz2mbOsp2xv580PsFEPvBMTQgURSpNlpFRBK2LhG/3lPAlNM3t7dsxP6VsZ
         5NL2syAWQQyKaZ/EHIZF9+Y1Upv/+AmUJINIHsMJY/CELxm5EcH7fpB9e+/tfyg1p2yM
         y2Vc/jYOSnowF+LCahjzf4HZuZh6N8Gl/hB8d0Sf6HgcwpVN5RIRQIl6yjeGzYS66eS1
         wZStiQdL8cHXCd6mFAnex2ao9VOrmuZpo3xDdaW7NTK5HYLlCYJxMVJTw9fBGNPRrQkY
         dvsA==
X-Forwarded-Encrypted: i=1; AL+hErFUMo3/3uEIwcq8hGSCP+U5Y6UZde5xAqWQN89tZxEa997fyPlyY2qDr7xO2UJOYsumckqEXvxm2I2guBc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/P6l5Wjc+ntOrCinTHpCBd3yLKhDV54sk1xhh0e1ijR7K6urqu
	PDTpOzWx8gxoNRjhDyDK07AfKobLnESQr191TU30EJ51vwpXH1cvunEg
X-Gm-Gg: AZFdTZdwmmIqikwPWJKpy3KIW3RXfh/HSpB7F5opsYcyWsq26Hc+ePCcpgmQ8P3/eCe
	611hyHDgP5B2VcdE1jrd7TmS1EZ2rrjORVZ+AnY6olLKCzDYW3XUIbvQd6veAHO8VfXFIF/kapl
	8oVs0iR9YV3k+I5AEFXUNYaSVvYCmoRiJ1gUufKu3ZGtSyIw7caUStVYP4g4cA91Aw7pVAYkS9S
	w4/cyiEfrtfx5V+tq87jSLon/b90eCBAQdM5VVjWXsRZuLZCZJ0JPFs+qVmwSm9vtCUyAxB1Eoo
	usu1s+sRXlodqhqv+1oEgnkmkMV2zg/a+lyiTDZhgDzQbdLZeqQSMgNm73QZOlOUQYZXhHNYE4p
	yQyzOHUnSEgd4S/VF4QVgBxTET5JhzkTq/kz7AwwpG3EV6VUrhJvaf0X0R2U1TIBBJDVKZmUt9+
	L44R4iQBWcTlvdkw67gHA1JY0bSKSB1elVia+MnCmUQAii/yatlHw1BmSziv5RmyqSp3vwGx7gU
	08YXfHXRdbsb22z9jTsBImTRwUbmknVB6R0mXjNxdspTQTUQCsGtXmnuGA+/6V0CGhPZmAFSMRO
	ZXvMCDQy8Mz/XQ6LVYBWu9vTyGiSSuPR8+W5DYgx6sMT
X-Received: by 2002:a17:90b:3810:b0:3b4:ac3:8af2 with SMTP id 98e67ed59e1d1-3b41c9cf6famr28284358a91.27.1795956620590;
        Sun, 29 Nov 2026 04:50:20 -0800 (PST)
Received: from localhost.localdomain ([61.255.248.240])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm50677365a91.10.2026.11.29.04.50.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:50:18 -0800 (PST)
From: Song jeonghak <thdwjdgkr123@gmail.com>
To: Richard Weinberger <richard@nod.at>,
	David Woodhouse <dwmw2@infradead.org>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Shuai Liu <847807867@qq.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	syzbot+250fde257a3eebba4426@syzkaller.appspotmail.com
Subject: Re: [PATCH] jffs2: keep alloc_sem held when a write retry cannot reserve space
Date: Sun, 29 Nov 2026 21:48:04 +0900
Message-ID: <20261129124804.93427-1-thdwjdgkr123@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261102173342.314251-1-thdwjdgkr123@gmail.com>
References: <20261102173342.314251-1-thdwjdgkr123@gmail.com>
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

Hi Richard, David,

Gentle ping on this patch. It fixes the double unlock of c->alloc_sem
reported by syzbot when the write retry in jffs2_write_dnode() or
jffs2_write_dirent() cannot reserve space.

Shuai Liu has independently reproduced the bug and tested the fix on
v7.4-rc3 and replied with a Tested-by. The patch still applies to
next-20261126.

Zhihao, I have added you to Cc since you have been reviewing recent
jffs2 patches. Any comments would be welcome.

Is there anything else needed from my side?

Thanks,
Song jeonghak
