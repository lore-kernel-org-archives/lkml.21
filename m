Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660077;
	b=exwtDK1oQs61HSs1daUWDC1isn6nT6QqoxXO3OmtxbaSXNHwIktJnv/p7fje9QB2k8m+
	 vvJYigaZ3vKQai/5+CTN4fzld0hLNMQY4zyCI3x8eJoR7d7dEvncN1NX7432j1M+1UwBV
	 Guy0+qpAenAbWFULYySAqK66PDMd4nkfEWxPI14WPSvX1k1kizTSPieEf7/Qad5xVs+3I
	 DJatPjw2kXzfD/+MatKWvlnOrWeJHuMNxf+ESb52l9mNCmm+V4vZsZ/BCzGJar69xheup
	 twfA98+2P3N5H0csJNd3wBJYIPhCiuVvtKAgWrXZ0AiYS2n2FLln1xKs1ai1iLeQFrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bSkzA6j9TW3+o/XBeHfg2Z7ohPoQAvkYlyFd5G7j8nQ=;
	b=ShtWuQNonoy/A1FhHllp9+MhvlGUA13g7jjqHnoOSNKnTzUgRUMZ7Orzkt0rnxJaYt9x
	 ENH0xgYkvzrWSOMzlL1ouAB5Da8P5mBZug+BFA4UlmAaC47vPQMA1+oJQybBXLnHZF1dI
	 3oVu6HU7XMdY2FrXOwwnofhS8zpuQf+DvqqUIB5IGprSI8dDqn06AsinobkiDUcUMTm5F
	 EL1GRcP+ABLXgFx61zcGJO9CvqU2QxB7/YM9fWpEMQe8JMEPrDz5AnTVZKKdWIwQfwUlv
	 px1payG/xscivn2p7dZdfjTDGfQ/9LQCf8esR9a3A0QLfLVCHWmoDcXtdT2XEEVVfbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xd0p1ILz;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF16C606A685
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF16C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xd0p1ILz
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so3469353f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:47:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660075; x=1799264875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSkzA6j9TW3+o/XBeHfg2Z7ohPoQAvkYlyFd5G7j8nQ=;
        b=xd0p1ILzQniqsfmjJmQI2Wb2SRzayIXedzrUkPajsUHjqIdZDpqoM/vfYOM9As8zcW
         r8qcQvSB1I7NjBF1wM9Hr9z00scLF7hFgAaLJsJqOe/c+8JgonuGtIUK+Buxr4aYqaY8
         UMrk4OCQus9x6pRuFCRx0HgAuAOtngKmXTMua4YSU5plns2Ei1r6dkcWBCH/om+DhhiJ
         cjYKzUWR9rCsXYGUay2wonEEkQlW2eXVhhLb8gEyO4GSAR4ssPEnputx+wA277SBIWvc
         WCwVV9/DOi+GrwsH28pYdZz++7dQS50wzzuOeHfmUoKOQl5XhnPEsIlUlKMBtC+CG1gV
         xFBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660075; x=1799264875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bSkzA6j9TW3+o/XBeHfg2Z7ohPoQAvkYlyFd5G7j8nQ=;
        b=a9NKhicoWp8DiKVHfK+DDk51igQ1kkcquZY8Ccvfph76taI3ugkU+KTNS8hMlfoDwy
         lwsK1Q8Bh6+yFBZ1cFayRXi++Lum5qK5omb1KwBCH8XmBK2PHkIDI49VHzYM4ZmyQMt4
         4gOop7f/iSuMWoOra5aykF4jSAzK4RLp/sk1ikuAHlnCva7/phRIMYmB6Y83nVOjtWiF
         R+PdDtXRIHtlAzacp0svV8QIHQGxV8BeyVo+wNiMKGeX7sVzJ4fifmmzpL5EhOEqODrg
         Z4m6t8+yJQ2lvJYIAXUFbRnFyoY1eILg6x5CulZ7laPTLGQe+vbaLV+oK29+XVN+d2If
         98Ag==
X-Gm-Message-State: AB4q+uGGs3ujPxFpOk0tWh5qhStJ2Obd+NScBVB1epdVvgdRy2qgz3B1
	GMoantZlJ8bF8ijXZ1MV8YDEiOghzb4GyEAV/FBOztzPQopiCiPPp2P9
X-Gm-Gg: AZFdTZd0c/CEU4IahxIs39hXVtzuJzb67KTCE3XIPSz5FzDG9rVLMWFcaDvb1Gg+odF
	vOPGTcKd3JubOP3pIp5uyh8p0So1doPsMggH4IbhHSF0QE7XYiT1iUgWoCEFSlq/npNDFcdyQKB
	aRodFH1czegRCm4PCpJiZbaD5ihEBbRF8Iv03RMoRQtpAdBSMU3vs7cbp7lFy63QK45aVVX+law
	yWjFUVgamjd77UxQzMoAXrtD16RydO9jXvWFmjTjLRzXGwQ2InQrLm2GUEeEe1dIKNkPjCsZtTI
	B7mUbsb++a9yZCGgxuCo3SrKUjS+CMYkpllxDh2635buQUaVIjWdf9qKjgSnl9ZXiYS/nVLhoRR
	J9wlMifulum8sMwUmPx4EWO6yl8iMYY3rFqzwbdewLgGEDDoRQ7OsO6hYSn+Rkx3nS3p32n6Glr
	BkGt9uTIs31abkWSVCpoe2dcSG4eXzelReA3nPzqkXVQ7s5rPNcT8ISVzMXRhGlt+tNVMHvnLRs
	EdOmgzHWxodQDutXnilucKbkLXGYpUszfkVobpuUaQkGjkAoTDSk3XXjFrWhm08w1y8VxdC9wm7
	/TlzZmwGN11PZ33FBBSgaPKdkeLTZqWQzyEQ42La/9yJRwNFwhBQvLt9B/UNSSb7kX2Cqulue0B
	sxnEAddC7qAmsEHDsJivtCm8/gA9IpwuKR19gsRQAe07Q//wn+a7/5cj+pkro6QV54w==
X-Received: by 2002:a5d:5345:0:b0:4ef:8e1d:4cda with SMTP id ffacd0b85a97d-4f00e1e65efmr29643139f8f.51.1798660075027;
        Wed, 30 Dec 2026 11:47:55 -0800 (PST)
Received: from nixos ([2a0d:e487:6ef:7157:76c6:b8a2:cffe:8619])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm59248468f8f.26.2026.12.30.11.47.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:47:54 -0800 (PST)
From: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
To: netdev@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	keyrings@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-kernel@vger.kernel.org,
	Wang Lei <wang840925@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Steve French <stfrench@microsoft.com>,
	Thorsten Blum <blum@kernel.org>,
	BINAND Nicolas <nibi8z@proton.me>,
	Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
Subject: [PATCH v3 0/2] keys: reject userspace-created dns_resolver and id_resolver keys
Date: Wed, 30 Dec 2026 20:47:41 +0100
Message-ID: <20261230194743.427843-1-titouan.ameline@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261229001646.338502-1-titouan.ameline@gmail.com>
References: <20261229001646.338502-1-titouan.ameline@gmail.com>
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

These two key types run /sbin/request-key for a description chosen by the caller that have no ->vet_description() to restrict who may create the key.

For dns_resolver this lets an unprivileged task in an empty network namespace have a name resolved in init_net and read it back with keyctl().
There was the same fix pattern in 3da1fdf4efbc.

changes in v3:
- shortened commit messages
- publish cache credentials before registering the key type so the new vet_description cant observe a NULL cache during module load

Titouan Ameline de Cadeville (2):
  keys, dns: reject dns_resolver keys not requested by the kernel
  NFSv4: reject id_resolver keys not requested by the idmapper

 fs/nfs/nfs4idmap.c         | 18 ++++++++++++++----
 net/dns_resolver/dns_key.c | 18 ++++++++++++++----
 2 files changed, 28 insertions(+), 8 deletions(-)

-- 
2.51.2

