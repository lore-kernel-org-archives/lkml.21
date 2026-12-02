Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194814;
	b=MV6TcC63FladKUDZ0m9sCKRcGxV25jq/5OQkjXHz/7AooPOjYPD36qTdKRlsuxF+AltK
	 RX0q2rfAiUnEpAgWsqBxFRBrE6xnTJFIJIlr4A51VBQGppSXv4fRFRmpuf/eWY51yw4Pj
	 kAohz+ESxLRlmY6hTLBDFJfJR+ny0Ye8bxzT09NBP+cVfvyHmBfzrsQfDZ2MXzwhswEfs
	 BEvnu7xF25e7Vo02dLEoguGbYKfCWgxRy5VlptAC4Ywzvqk/q5jTPyWPMt/U2ZLcorwhz
	 K11v3QvoQ+EkNmOGBwmTTIPmEpl4i9lVScstsky1TPgG/75M6Gh/uLs3mQIFGwB7KNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+sB9HKyjDlAUS/fGs9ycoWfzbYrCY3Jrgtrcwd6Dk6c=;
	b=5egPwLfBqx46XBFTYEahkrY82bHE+tdVVldPxhULoeGEyy+Fw4qEuQDkgVM6d2BUo3Ab
	 EYsWYy1M9VRzY3Gzh3mv/sxyKEJ2AevbhMafjqX6p10kma7xjjsynfK5AYJM6l3x+8zOC
	 7Tnf3aFVckANN1mVaT0+cPz03J3rfSxVxDJM1BrSqqEiLoLdLOdCfTRA8WlsE112eTDWm
	 v635nW4MgCBgKq3GTJHkXZ12m4HyrytxjAbFBTioZAf5ZrTiUgOvH5q2AiHMQktUYq2L2
	 lpQrVpU7mUffG7XWcao5bRgknkz5uGQ8SN6M1hEPKOTS83aq2ejh+m8dTacN04wsYyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hP7yLQDj;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83615606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83615606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hP7yLQDj
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386c337edfeso1563218eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796194813; x=1796799613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+sB9HKyjDlAUS/fGs9ycoWfzbYrCY3Jrgtrcwd6Dk6c=;
        b=hP7yLQDjPiRlslOvVBaA6w8sDDOYLopmHi+6oadlgboSByDMvPRISs2BCRDJPXeh3Q
         2PaMDlnqt4mSFfK/4DNDgtKlU+wjrGrc0zmg4O00jXU6j5DC0vlYKtYZD59PC/zKs24v
         wkzE3utUY8HV4zW9k6XYKk7nKMBAT1/w3AaWT5tqrgUAhaeoa/AqM1hwwGh2GDTDGioV
         JdqPAf81Mv8TIQTOvXMGsWQqMLHRxyBWdaeWLQRPo/5j1tTW9JrTnay7Zai9mhlX/AtK
         5UplO1flDBmke5QPvNKFn/t58O1gvVouhliPdJrr8VXyiLkI8tgtvg53+NmqYFiLVngt
         KbqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194813; x=1796799613;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+sB9HKyjDlAUS/fGs9ycoWfzbYrCY3Jrgtrcwd6Dk6c=;
        b=z6EelU4I/6RuMuUKugjtgTk+0AfxnCiDw+a3C/p7LzzufgS0KpmMqekP6cLj2fHZSL
         H7/1UBZgQGax475/uF6UzTAW/Myys8ga74coUEc944PoZuoqETg5SRvP0EzZeE7rn8xS
         xMfcHt6MM6bu19VWR/zsDJGDC7NIIctYH8hoAD9SRFX2OzBsSf/S0MLua1I6CbXpQDb1
         72SFBk1pdFb67WSBhnSIav7J/BD0lc2Tx02FOdGA8d0WYAnLjZuEEUdfRnlqcFHwJFf1
         VvNbamKdubNS2lyAAj3nxWdnclMPS5j+mEmHKlxlgT8jkVgGHh5d1HMuOeVY/JdAWKxg
         v2iQ==
X-Forwarded-Encrypted: i=1; AL+hErFnLeQloS2sv/Ec1KSvds5/VvYc7BGAeUvbehCGB+Kyo2qPnMQlqwgZa0q/3oo698hTbM30pjl3DkuO9aQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8scFtxAC/il1XFKuIpbJ+0ZMhu/RYRhxxTU9plUex+jwvrQcbw
	lpJo9Qwg6jyNfC5IB3I6fa2YFH/U4ES9QYx4EbQJklRMTT1PlAR6XQxl
X-Gm-Gg: AZFdTZc9URQZnpQsS8CnF0tLssfRodCMmxc4Oqfom3Cd8qIBSliw9ObHiDkS6MuSJ0U
	wxc6oCI1oC3EbFJnlhl+Rv9u8keCoh0WT9vq3I/R5Z5jE48QECfJ3or1l7AWlaRsQ9W4Wkt0svC
	0KDAWJI+/surcF+wW/UujPxUg/lxTeGScYvGGXj4+87Zj9X6SX2ecz8MdHhY2pN95kwD+dgs0KJ
	g1nzR8wQZATRTYWrrHWOxUJH7MAgzBnR8Fg8G9e7yU6f336wI0NEekxW7O/F2La9rexRw9jLm9t
	9PWqAozPYs8iFzd6+DRqo7BXKYjNn4M7JHNFJe26VT1iZNKWzEOkDrNUcCwh1g6oTB3s0H1dFmK
	DPVQVJvSDVlyWpKqNLEUWKUXWQFMF/y8Uaq/c/ZFIieqHvdE+pT85DuJLOrh+0du1m07Lv9wDBz
	7Omug7ajojyjqtFyJVkUovha+UAbQS1ZpiuULsc8WRm1ZaU5XIeVpWB4MkETnmaHk1YVGgIDVto
	Mrg2yMqWd9WSyLr/Vi3LJ9TqsltaYdqoyf6+bUcxODIuTH9zVohbfGfM5B540qmuiONjGYuTtuL
	dP1J5mt3VhTva+j1+mWcYPuQ7lnF9MOU2TUaTovF8BtbGm4pUHh95op1wgG4+k+Go81f0K/K9w0
	YJOvhNW2eZ+C6VXAKbebww5FHV4YL/rjHiEPVUYqmsmMs2g3T7GR0KmMeRhaDvsyoUbM2B/3NTG
	gw0qJ3DdcLbQJXG1u9/Qn5H53Po2KWLHo6h0L7b1snbWrqehADI5A2Q8I8C9ukoUW2NHQVXhZXS
	Q==
X-Received: by 2002:a05:701b:2919:b0:1b3:a881:a67b with SMTP id a92af1059eb24-1b5568a8a08mr53238350c88.1.1796194813464;
        Tue, 01 Dec 2026 23:00:13 -0800 (PST)
Received: from cachyos-aura ([106.222.179.191])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm88070090c88.3.2026.12.01.23.00.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:00:12 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Bjorn Helgaas <helgaas@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lukas Wunner <lukas@wunner.de>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Mario Limonciello <Mario.Limonciello@amd.com>,
	=?UTF-8?q?Francisco=20Beltr=C3=A1n=20Millal=C3=A9n?= <fbeltranmillalen@gmail.com>,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] PCI/PM: Skip the suspend_noirq config save if runtime-suspended
Date: Wed,  2 Dec 2026 12:30:03 +0530
Message-ID: <20261202070003.1435104-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261016214123.GA1884818@bhelgaas>
References: <20261016214123.GA1884818@bhelgaas>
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

On Fri, Oct 16, 2026 at 04:41:23PM -0500, Bjorn Helgaas wrote:
> Seems ok to me, but would be good to get Rafael's ack.

Hi Rafael,

Could you take a look when you have a moment? It still applies to
v7.4-rc5 and pci/next.

Thanks,
Navon
