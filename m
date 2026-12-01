Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148620;
	b=qYfWyLcu1xxwQzcrBC5GXeBC0osqQfUu04naWievLOyu8Sz57B97BU5kcw5zaaohD/Zq
	 fJcT9M744OU9SqNZyMOYk92MnsshjTAPQEZhZ4yWr5a50BmZx/EdxED7GOYx82cWLJQl9
	 JcTNyV9/vfG0I+hH8unjFtxMxO9TH8deQ9w+rHtZ84E4sm23syZuUm9M5Cp1g/on1fkxv
	 72ooXWl1AkCJkF4VRKWDir7OzQTZeZKsDhQfMmVdAxonPKoHv505GKXpxc7dS6+TEn9rV
	 YEw5L0mZjZJ6bLLYdWZWbVnH2fpDdz88AzUy7XAoWCtSyWaKmlKbnRAGfahCbemxrTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yHqpoFfGb59bVyFdLdP7Tup1/fkYpyl1bqfKQya23xY=;
	b=0TMHrbHzMglwrE2X/odb4O0oI300GMk9aWl3jbgk6fgGfYUdt7ptekMx/u53S3EFFikx
	 cf/c+EkEHN10rMlQ/ie+c5qYjAR4hei5HnBR2S46kRkKPjQ0+ZRrcPge9TQ1Pvss5f2A5
	 PhvNKPEUWCNOTFSZI5CRwhittqSra0ufSg3+rPIlyFf2alRA7awVF3JbEz/u/S13sHtJ0
	 ZQyjxKSKVzYb2KJMkFZyxXPx4GN3/X+QWs/PwvcF2vtXmJwtQqlMZ5fEFFKtNFHzDzg8V
	 61kQlDcc6uh7D2qoujVE+YU34tz6BMbZjNZ9Zq+SXShGCFRVeF2+fYhQkh0Yit3PeWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aw0jQ7PY;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22911606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22911606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aw0jQ7PY
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so109024735e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796148618; x=1796753418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yHqpoFfGb59bVyFdLdP7Tup1/fkYpyl1bqfKQya23xY=;
        b=aw0jQ7PY89nyEvOi36n9tzmH4Pxlrx2l3gMD0QB6IHKIT7LJo8b6GEGmnfRrY8o8Sb
         gsqeSy817fKMDufp94os5lXkq/iqXoNEVMdMVY0SuLGewiD8ysn3vG+X8WErBlJqJuAr
         nIp3NVWEtIDevXSGHfbKDcd7BTFJClp9FOHm+Q1nUNdRZCuiwL5a9ggAuORHXiDzEENR
         RgNy3XKVgVwQj7qs1xN2UWBvd/Vwe1bDNj0gyIINKvRUADZtlL9Ia3WZ62LOCx8KIN+o
         p3D64M3sT/1hWScciNaYxsH/881J4SoZMRMCK20LW3kDoQ1b2flRcXuLW2vD2ws+VGqi
         UJCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796148618; x=1796753418;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yHqpoFfGb59bVyFdLdP7Tup1/fkYpyl1bqfKQya23xY=;
        b=XYCBphrRcoxBq7nQcwOYIEWyQpOlkXbOy+0TsTyGjH54pQEtAmMt9QzGz3ISjiZbfv
         mO7LARFcy8nY7rWC7vq8ndVHj+LB8kRAhj223DiXID0Olq9FvJnfQyZXNU1FEipDQRs6
         6IVroiwp3757DfFHC07OHCODrGYhpBwBBqTFpQpnQRbte0w968VgzUKst0GBoeIGxayI
         +eDPdjNa5zp16aWbZTHCf80niARUKX8+cLRTjxs9pvFXthsXuoVowXE628ubaNkaoxgr
         FDQyz1rj2Jlq/XOuQ2DaNs7BdcPaLkiRH23onZVWeo/l1YPRm1ItEIH/91zJ568yOJwY
         GhZA==
X-Forwarded-Encrypted: i=1; AL+hErEu/gmyV+eSK556+xYLT3MP+mBvhADnRpoHX62aNuJ2zEUFj8W9xzy23Q4FokqvrUUWbYhe0wWN4PPCyvA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+D888JkNOMI83iozfGCRAQD4MNQV9soklpvJuFfjvjBv4FfuUY
	+j+qRCaguMpTQXBh8s+uN36wLQwwLIKK/qJPvuickiv2FoR/UBA0LIuL
X-Gm-Gg: AZFdTZfMuNGI/RsLcHxExwxbEZDkr4JBcWDG2qrQzpirAb1yu3mfbGT8oM99TLyYwD9
	JbNkOhki+DeL8ebeQAIQ7mXFvQKW7ut7zx/guuwUB+46efM5qO+fsQV7DswfNyxc6gL5HeJc6UO
	cSP+reZVc+pkad6AK10nCgofaaoqhORiAnTIBqQxfZH9CbxGOM2DLPEtFFrsFn5SIMxYPGnAR41
	C8TiQRCQxMpLj6WfKrY8d9mvdy4Lxk0dDxJlJlO88mgf+6Ue3JkrLzt2Xte+HBcFMbryadW6iN0
	hfgpIjVUbDlNpeJnO9q2x8R6sLLcZhiy/WPYNjNKZmfPxhEPzzLlOKnxK0xMpdkdigXY1hHyPb2
	7k/LAdfrv4Zy9tvjMnKE+4gR+Hm1oUMVlV80/IHPBFsu02EBigrmheBHy6YPi9w9w1pE/4tFwfN
	0FvHsvFo+RBdFVLylU841MlPk+gwWNO3iFIVCNPchz1iRnkPmCXr+O1nTqc8qlb+AhDraxHW43g
	4txcEkOW4nsBSEruhOflMElJTgGwHuOP4D9X/ZCjik77M9RgDA0q/6xwLfL1d1tThwP01mR8a6Q
	ef2KRxwEkv14FYZxS9SHYXk+a6j7mXIULMC4
X-Received: by 2002:a05:600c:37c9:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bb888251b4mr656266715e9.32.1796148618327;
        Tue, 01 Dec 2026 10:10:18 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm947552765e9.1.2026.12.01.10.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:10:17 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v16 2/3] wifi: rtw88: support channel switch in AP mode
Date: Tue,  1 Dec 2026 19:10:16 +0100
Message-ID: <20261201181016.2425910-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <179614397914.541347.2058941307456321622@linux.dev>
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

Hi Luka,

> As far as I can see, a count of 0 or 1 still skips IQK.

v17 will run the switch calibration on a channel change while an AP is
up, not only during a countdown.

> I think RTL8812AU still misses its channel specific setup.

I have no RTL8812AU to test with, and RTL8821A, RTL8814A and the
2.4 GHz only chips get no calibration after a switch either. v17 will
set WIPHY_FLAG_HAS_CHANNEL_SWITCH only on the chips that calibrate
after a switch: RTL8822B, RTL8821C and RTL8822C. The others keep the
current behaviour.

Ping-Ke, is that fine with you?

Mehmet
