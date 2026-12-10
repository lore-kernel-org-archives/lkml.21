Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894138;
	b=shsYn8PH6t0RSe87nKXzfRsL7DBbh0O/z0Al7UeP9etOmnnHj7H7XQjRZKXeWn+2q+i5
	 zwtDxTxdwjZbEtCl6Y0js47xWqde0Qgy/r+YLfZOM+Avz8OYSeOSHWtL3Ph7VIlbw36eF
	 PtYOgTxX+kzdNme1qF5O3Dx0oiNq1+9Lh4QKVWqglnkTCP0GO6oHq5jsLzPNa3mJW4FmE
	 Oki2hcL1zpGp+Wiq91jVYe+6Zo1/Izo+FXUnPH77gPv8TkPCLGMgv9lIa7Of7FInmNNAF
	 Kf35HONvgL5ysh/h5h3xHx3+0t4HDwoxYx8AZAw1QanjdXc2lPutSfPG9jJYfyM7aSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rJSoljhCw39mXkhPYzlRbrKrtZXEde/T1ilEoeQ0j5s=;
	b=PR16McbZzh1lMbBExWyc5RLZntDCT6g6ElsOY8Pia8kmE1PfHkJc2QUdJSIzOzgoEk/C
	 Ku6U61+Clf8aKtVRzi8ob9IZYvm8uCUokgMIaLVGgaN0Bo8MM/PiOqnsI394CyUANuQF6
	 +7gwhxLFa40czH1Gjl53ZqxSc6RDplPGjSUjj0QK2CALfZM4ssfqxgQRV3Z4TlI/gmjQi
	 qMme1Zj4XvHeQUbGY4Qjm4NrzBY8BBhQQc/PzEOUO5PPWjRh+hDmoicjipzTPxJmxRk5C
	 3SFiMr67a7VnB1Er3GXznUQ1onTpAQcNgDTG/fq2oBlAD3wxnDjcavuBJ5/cS3VmZHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=fdNf63Md;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA23606A685
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CA23606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=fdNf63Md
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-170135e43c7so625975c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796894137; x=1797498937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJSoljhCw39mXkhPYzlRbrKrtZXEde/T1ilEoeQ0j5s=;
        b=fdNf63Mdz0983wLEAU8iaU+bbsiCipxQ0OHQ2xp86w3LQLaO3cNyRQ4C9kU11EQ+HR
         wY2r36ICSFn23Ngyt25JHLqLHtfVFdy/yx7+hZMoGq1HEfAZ5XvLUnxC14i6qzBZPNzh
         vzDB6Wv7NZG6cPYTF32E4DOAy57kviGX6X+y+YuTUpypeCF31QnJ1yW4bRaSfFfiuXdS
         Y+469rV/JGTwjNqoR3oTALXIgOUiL8gM0oSlzW4vHtKip9M0De9TeKzzpaTL4ViA6Pul
         W4lMbKTuwiosEkuv/qW3FnlEFW2Sfc0NBOQ2NCoUQB/bGAwg6y6uZSBGY8Bruf90scDf
         iAXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894137; x=1797498937;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJSoljhCw39mXkhPYzlRbrKrtZXEde/T1ilEoeQ0j5s=;
        b=oA4Wl+PFRWsN+wpJkCE6AVfupwymu0NHQSF+yHWzvBU8FgxkJDtWvay2dDDMhSGd5T
         haYK+CJ3dEOXCz3jestjTGD+/Ptpncx2k3BibKVQCPmc5A0djVRAH4cv2zpi1/Pp7Bb6
         dr35NiAGH3i4uiDrpBK0FJEGlIM4O9x6nSJf5dtpWzmHqBCs4sePNs3ZjsLXgC7LTs9N
         PcCpSGxecHi693GsTRwbgJSaafU+3fR4N/YuWOVKoIj4pJHXpcz6K8FVwe80e7p+3a1h
         8Y+3thN+M+s310Izkzvsb7Y2QY32+007QZsjHL1s+wgo4YhGltc6Hvt7Jwoho3Nck3+5
         S3XQ==
X-Forwarded-Encrypted: i=1; AL+hErHb9LXQzdgvVIkVFJE8cxrL9vi8WhmzkTVBKeWqSJONBQuJ8Xe8Wgrg4wSZnyT9Z5eZB30lPK7Pw+IdqC4=@vger.kernel.org
X-Gm-Message-State: APuU4Z92bH7qZt4B7PWTh4dGZoEwgPhlAjVGmB3V9ISH8BxMz1W7aAKJ
	56kE7tpsTbFMzHlngPXBENhb5eYuA79pTT7lAu77NV6oOf+28n72PBOP12jFNwtRHFc=
X-Gm-Gg: AZFdTZd5dpnKcaYD8BM0n0ZQ0sbnQEPXDDeVHpgJ22NWlXYY8ghIsYHduhPmXmQOg7I
	EcwbRwfBC486I6bfdbsNjn0WVbyGyCbUq+/Eh5ZeQ7cDzqIwDvCEjFVGgGcpJXvTKxvlhOHhLjM
	4BGa5BGq9Z4I3Bi34skoCI5QrAI+wbTyfRvXw0EKWoZrHQpm0E4qN3z2d0r5cmExi7XGUi+etDg
	iHIHSD8C8wAb0nYwA1g9Viwku76vU5Q8PuM3jus2IaoqdNbaae7O1IJNL9fS2frPdfqRyjIdRZ8
	4BG29jDztgYtULsJWAyfgCkOgXqzf9eYf9ERmEhusygiLMpzHvtpp5KWaXl0drfrIIU4xvJpeu6
	SFHrB3XvEvBuVed1awLpiVxcRppggpM8UC+Vch0R4VGK9T6/gxvxCI1bsIWk1tzD4fQ3auffGEY
	rZxCqRt+AVTgAVdwFjLudIyRkhp3ssubDeTI9XWj5W1OMDR+2MJKM06w5ZN/azQVtiGREbPub5b
	sj8lZJJ7dMHuGQnh/grPTVYT0twdTOF1bHVmYGGudWl0MYXh4qXU9Jjm7gtPBvqc6eCoUV7TZ0w
	HTIZCRMSzZC5Yy899fKpIS81FZxGm0BpOvrfU9tJfCwPLX9qECt1dE/gHObpBKQARv0jK4EQy/I
	WxrFiXejFHpKM4Z3wdbJy5A0/mns=
X-Received: by 2002:a05:7022:1507:b0:1b2:60ab:1e9d with SMTP id a92af1059eb24-1b5fe89297bmr5445669c88.37.1796894137125;
        Thu, 10 Dec 2026 01:15:37 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ad149sm15383135c88.14.2026.12.10.01.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:15:36 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: netdev-bot+sashiko@kernel.org
Cc: ap420073@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	horms@kernel.org,
	willemb@google.com
Subject: Re: [PATCH net-next v5 3/3] amt: make the per-tunnel group and source limits configurable
Date: Thu, 10 Dec 2026 09:15:33 +0000
Message-ID: <20261210091535.4035881-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179611882597.3146.3123004918131302457@kernel.org>
References: <20261130095059.1301582-4-omar@blockcast.net> <179611882597.3146.3123004918131302457@kernel.org>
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

On Tue, 01 Dec 2026 09:53:45 +0000, netdev-bot+sashiko@kernel.org wrote:

Agreed on the Medium. recs used the raw device MTU while srcs used the
Ethernet-floored one, so with the default limits the budget fell from 120320
to 60160 for a relay MTU below 264, and to 61952..119296 up to 527. 60160 is
exactly one full refresh of 32 groups with 128 sources, and the commit
message says a lowered relay MTU must not truncate a refresh. Taking recs
from the floored MTU keeps 120320 at every MTU at the defaults and leaves
the bound at the ceilings unchanged (440448 at MTU 1500). Fix in v6.
