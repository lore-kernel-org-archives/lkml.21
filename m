Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229349;
	b=0qsWsN+hVairNgdm954e8f/M/a2OYdVqtZ4XpwMK3TJBG7kp7IZb7Z++W4icQu5Kn8zS
	 t6HuLm9SCKKTFX/3j2hODcNYXg/uRYkDF3qSrJwEF0/xLEu5jJDIHpIR56MVOvthZNJgq
	 WPPPvdPsChBv+FDvbxI4DL5NOQP4NSWiqtJT06jLbqQmVQPRkC7/umwCh+mBk4Tq5Ngki
	 E1bO/Wv/PReZRlQ9/hIayirmJE1/DTzxFpMNorPr/4guHd4CxKzj8qUsvF9KDuxsNtUVS
	 umHqHJKlKYgtzgRoUBTTsHC+UuIdwXEdw2HKYMxhRwSpww+GPYwCw0NWMjXliXa9tgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L4bkTcP+py0CVeLVYis8v3rlgolqfuTD9dq3uagN4TY=;
	b=BTHPENrPTk0OpYjCRK3MwXfGwHvX+zMuMBNjUhDYSwWo9w3hTp2f10TdntKid2vVcwN1
	 NDo4BLwQy2xw9AML2MzomaMEGuEBHaFSLy3/WxWqAZZQ1LNlTsZPukw/rIpplbm0KmqQ+
	 stsvaVelbU5oOnQwVlOF0BJbyVuZUa67Lv5lanDipjw5OQQxqiGh/TvH9iRJ27vt6kXkj
	 ZRn9QBuFjkWwrQLCdrZNSMuxkV9SUj8sesY1lhpAZQWEoDAfqfHoBzDoOUaCH53B4XeB9
	 HSLetwEckI/SrQdz0R7L0AzWZ6xDqB6Mx9An31sO8tvhvXZD/c8LCNC8mKTDk/0iQfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wop2NZyB;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D442D606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D442D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wop2NZyB
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386a2dc17adso1374922eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229348; x=1796834148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L4bkTcP+py0CVeLVYis8v3rlgolqfuTD9dq3uagN4TY=;
        b=Wop2NZyBdXVIrrKqjBmMs9tpniS00ZAWOPPOf7UF9n2pqUu2NbxKLwjpYcQjpW3VCj
         bLbwAl9Rh2rCCer5GhqCPMDWpn6j9/ddx4w7HkTeuldzQcEUiaGWFiVfTVnW08FZcQLi
         iRsCfu+XEWIksk40Id2HAOK//pQJR2HSsXBicZGdDY+4Gm61HqMWOhtlv+WD1SjMAPiA
         C4kkZ79mwI5HyqObQdV1UZPdh8GSrU9pwhHRubn3B+CPFHi09qqvHEKHuym7M0QgtKIl
         r3KTJTQX7pPd4mWujmhs0hkx0oI1WO1k4mpma+31NjLHLLeAjXOW/fQK+BKwW2nKuztC
         JSFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229348; x=1796834148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L4bkTcP+py0CVeLVYis8v3rlgolqfuTD9dq3uagN4TY=;
        b=EjLHBG38wXbAtZfG4OwUWdeipHBSbVYF1H6KX7ytMvKi3XzbpXNjqx7qduEp9E0yji
         sHGwjxL/jgIcRWzBjSHMVghsxZIJ87KJ2xhFFt9Jtaiva5jg29tJNMb06F9FrFg/U+Ri
         LrLhU8mi73wWQIvA6ZC7u7E7dlaxRyY9bQdaLvD8UTvD82MGq/0O/f9yKh+ZL6AORlMz
         Zm36dW1WsNy4m951Lb8U1AdowOZo9mVyP6LF3IBSdsHDsPTexMDTwbgGSkOf7ke1Eba/
         E5KuNtPaa7+FioiWzm+ZqYZl25p4SoGgNhxBbVfk8YBCVM3uv33/0QQHqUegXi23SOeL
         mc5w==
X-Forwarded-Encrypted: i=1; AL+hErG5ff+5R9DUHoczdvHaslwyK4yvFv0bI3TluteN8OZnZNdrHrfTpOvV+wQEuiOToBm0/dCsW0QSe7KgznQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z91s9L2NjKUNMjNq4HZUZRlwqGRvonspE3jtGPeJdUVUsgJouoZ
	VsijYRSYzShslaSidkLHebMmT73W89E0Eic71tSmpmIgfqJs613d0Sp5
X-Gm-Gg: AZFdTZflB8OCO9Xv/3iUrFNmbVOqwNAc5JGJgeLieYg1NiSXmoZp9V2/BeKQbOM6/Pu
	X4rnkZMXJVK5DFSXkU3whn6oOsgcvyHE8Vduz7yRQ3gS5rYcKuQdzNpASA4JRHodvmI4OAd5PBB
	2vAacXwVCnKvrTM0cdoi+GMlDGtZyrRT31f9riAiYVbjf4nY60IwiDrb1NuJpMXiJUftITXWqPL
	4kX/uH+MSXq5s1QoP7EXa2Ju5CYnxkiWO3nyT9G5t4Qsd4ZAZmOcS6ewyalOD0aX8oJrtrgOiW2
	addgVGZb+lGlbhCGEdYhNs7jspXSKFKjULT63cub6Vlbqw9Bw6FTj6WDdQmfCgp4MFmAa2tFHc2
	2l9a3mR1vv2/Pd423s8DIsXaqmzJB63AsQNPYhBSUNq83YdEJL//+LQpn3nvQtg1jdviPtwFDJG
	2dfy+cdEmcizFiHUlfPe59bxSkhl3YE9/WVYHZkgcD36Hdrn0odUT0OOhmBxuuWUYoHPNRYQZxB
	GhVA/06046kEppkmiwPq7qZ/hIxb+Kvob9VJacPC4DESsmGne2PLho8weeQ9P8Kv/RJwyc7cVMQ
	i1yFHhLuv+Aq20Xs7iqfAOy1UzMZuhu8/nveQqNppJQ1IGpH7aZmfOysF0rZcqiA5xUyz72xrAq
	qcBoe4TurPRZbp9YSY4Hd/XAcu44HY9MJhAsnG9awJ2OIxTUjEzWKU9PrKX6r/uM+M3Gu0p59V2
	HexvO0FQijyccvi4ytV35NMEZERRTMakIS+tHA2wCr9B25YjPKiOame/hwG4c6qrn41OMMkDe6G
	w==
X-Received: by 2002:a05:7300:1c24:b0:384:a0cb:a6d0 with SMTP id 5a478bee46e88-3856de58f7fmr66022324eec.1.1796229347599;
        Wed, 02 Dec 2026 08:35:47 -0800 (PST)
Received: from cachyos-aura ([2409:40f3:1401:f75f:3f:38d6:378a:6978])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm43206725eec.12.2026.12.02.08.35.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:35:47 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: Noemi Calonego <noemicalonego@live.com>
Cc: Nika Krasnova <nika@nikableh.moe>,
	Bjorn Helgaas <helgaas@kernel.org>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] x86/PCI: Disable D3cold on Intel BE200 Wi-Fi on Lenovo IdeaPad Pro 5 14IAH10
Date: Wed,  2 Dec 2026 22:05:38 +0530
Message-ID: <20261202163538.56084-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <DB9P251MB0572F7DD585DF4DF3D842F53C14C2@DB9P251MB0572.EURP251.PROD.OUTLOOK.COM>
References: <20260722021321.68902-1-nika@nikableh.moe> <20261025145044.22228-1-navonjohnlukose@gmail.com> <DB9P251MB0572E2870CA997B8016F0E8DC14D2@DB9P251MB0572.EURP251.PROD.OUTLOOK.COM> <20261202060745.1395600-1-navonjohnlukose@gmail.com>  <DB9P251MB0572902832C0C070892362D3C14C2@DB9P251MB0572.EURP251.PROD.OUTLOOK.COM> <20261202145602.33664-1-navonjohnlukose@gmail.com> <DB9P251MB0572F7DD585DF4DF3D842F53C14C2@DB9P251MB0572.EURP251.PROD.OUTLOOK.COM>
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

On Wed, 2 Dec 2026 15:00:14 +0000, Noemi Calonego wrote:
> Would you be willing to review my SSDT diff to check whether the
> implementation is correct and whether you see any potential issues?

Sure, send it over and I'll take a look later.

Navon
