Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129318;
	b=S74JjFOh0Ge2WKgeieAe0YzlwX8ztwr/7lv7LKvx6V2yAbVW2M0fFMMn6AErGQFJ7WdA
	 1DsVLGgsW0ioakkMTbUz9j0E+uZLShZ5n8QufMcwMoRMYVUZPPKu/8DSc/6x+U8uVQkbp
	 on5pBH7WoSLWL6F9rOArspnoiiIAzSzUoSlufGuHv43uvFxbGQZsrRGAPkKHld/U+INDl
	 7Adz53+r8OJBOV+KCAYYM/KcO3ARDnku9DfiyaQ+qFE6R8MEwe6xFd6KwkIt7w3KRYdIK
	 Jjc/IYoNG6pQdSghjSjKeWn8Pk+PYavRObe8SMOqp7HgwFX6w+rQOWDJQ6L2y5630Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=V9O5TZvuoI6igN8umiIeA5UfB/3M1teFzXn7DLIaTccNlbu+FKYFBmtbvhaqmmo55T2B
	 wuZR3OzUnEZkPRNvBz/Oe/HDf+A99XI1pWs9kwbO9UEkns74BV26/130NlIYpt+Iy1wPb
	 GJ6DCJ901Cxs408WYbukRvPbWKLg5GLR4PJZBt2RTs1SI0zLcgC3jqRvU+j4xSpZDtfJV
	 1GIuE3sYwqensEa6z+yTC+GDXLELOfL4h89dj6r8KhKE1wtXRhkPDRn5MQf+IlD2HF94k
	 02hGRY3jGUq3IhXrohh/o5IgELh2gqoR5/vvkJEYtS9f7bw6MgTGEed9LJGm5LOmJTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKlVFk8+;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BC7606CBA4
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67BC7606CBA4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKlVFk8+
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a2af4c8d00so77310c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:48:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796129317; x=1796734117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=LKlVFk8+OdxgjY5C/ZIRRm7SyjzNo6UJlad+IkztEdipRPxqxqO0r7ArpfFdhD2pRY
         7LIxW0u2p4XMOqVhZHIP6jL0gmsQKm5g9ZDdxIrjlZJU9/xJ1BhyPwaaiVG/h2JvsdrG
         s5DBngVpTJN/Z41ln+BcU1BDDXGQNBsQNVsvDYRYFXgQeTTpIp1i1S0ssI4yXj/A7obA
         cP7wCc2gXqbmesfxiwfYXG+AADEgi/Dd5vRjrKlArLdI2gS6BWDbvG/2/hZVR5sdJ27B
         kTe43VEfRMeslRixQ6RWsa6BTQ/4+l4WdwUgqHrEI2IVWi1UaO7rv7ifgFKRwS5+tJey
         VLgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129317; x=1796734117;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=PrYnahIQ+4tmjSkRuVMz9NZS9QKWZyNMLP4fOtBsXofCQVCuw+g3kPR4Rs66urVUgt
         MsWOIP2AzhGUv/zufTePDP5Z/TlJdCJ6zsEYWMuF0ixM6p0h0xW/MFmcBxMRsJ1IYELx
         njb2TR7pqkMbOlnHle9EWjpZ3P/AS5EVIv/RjeKqkN8oJvagU7GZHqLrFNj7Z1tEMdND
         gf5sWfbfziJPLiySoQ3uwFi5+6ijCRfh4qVbFPkvQiwnz9pnIl9B+DNWn5AV04jbxmEw
         F/DeKxdg4jIIKANDiwfc+C9m/0RSq68UwTH9GwOUNyuEW55bEdpSUKjqYe/QYVeUsjT3
         F7zg==
X-Forwarded-Encrypted: i=1; AL+hErEfy2KHAfhhh1sACHuI4D2qc7QjvsXwEh4MC16WKrwt8+B2zK4QPfhnCX5Ls0AUdrsmc+K1Nob53dBkZmI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+Kl7TEs3dFsnIIxlJNejS8qf+gVY77h5Z+zmsrD0ob6Z9oAsS
	P7W/it4ZxZbxIeacYn9S2OuZL76DX85U7+28yDXleSokE3SJwSGXiEhY
X-Gm-Gg: AZFdTZcM5nd1Bft3CV2GvTMtFYxW6Tkb2AXr4XD7uMCZJY7YTYmeFSqdl/3tKu0yiwn
	GJQ4xa0rO9Xf6vTsqqymyYMojm0Jv4dVSu+Fxye83eh1NaFRqsIFOHhWZ2GePX5BWKL0lvQqLNF
	Peh7k9j4ToBwaoIhhTwH8mIMNw7BoV5U3GFcKqT59Jiv0RX/fDzIglOrrZ5EXp/tnrfRT5nxw/o
	92dkeHsexmbzlPEL/BrdweyVxHHzAmLYnOQa0zHbOIz1ynVPkbrombtTEkgMQ14ySn/yVC4rY1R
	MT2K38p7UwKQI1rc+0s3mUMvHX6nq12TaAQYfV2rHkBUp99LqD4qZgKtZvdaijYTxkWIZx5CkMr
	0vHcWkrgO7L78ZjxX271jsObFmw+ENlUjr3/ZPhDGakW01F3WJjiimmW92hMD4Fzwjfbjv8JdOR
	vYXY7RiPjFviz6KDfGn5lHvcKAQ/fl/mkcEi/mIH7gyWks9mVlDGMM/uPUcxDpPARqyVI5YBrxD
	7vk+po0ruB75SqRTmlZqODiExjLAYzqgcWe6ru52kEFhSbJ0Zjd1ycL/lxCYekxkqSUXR86Ncq4
	uaUr09aKZuc+EMWCUBgbOtk6K/dePmcbixzo25G7swU3thghd9/9
X-Received: by 2002:a05:7022:38b:b0:1b5:2dce:1b6d with SMTP id a92af1059eb24-1b55689ab30mr45271573c88.17.1796129317551;
        Tue, 01 Dec 2026 04:48:37 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm95159076c88.13.2026.12.01.04.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:37 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: johannes@sipsolutions.net,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH v2] ALSA: aoa: Fix GPIO notification IRQ cleanup
Date: Tue,  1 Dec 2026 12:48:15 +0000
Message-ID: <20261201124815.3066-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87fqwh1lxz.wl-tiwai@suse.de>
References: <87fqwh1lxz.wl-tiwai@suse.de>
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

Hi,

Thanks for applying the patch!

Best regards,
Sreeraj
