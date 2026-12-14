Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268794;
	b=ay7EigUHlAAmPiB6EPRzO3Or86lPzEcKdVY1rFFdgj3U+D2U78u9oY8jy8LgJAELp8UH
	 M5Zl/CtPN0FXHr2uk8SpJZFqC85ROcLGNWUEVzF6rpK+RIe7KvJcQeuWBf9wPklz0Bq7N
	 xKyzF8hyZ9rpxcx+X7Ss1rMd2hijW9PDEwBBOdEyCeNoXepvz1g3yQri3VLn+RWJuZiCI
	 +4v1NeTByjT3QyCKu3Cq3tYCJqiFT/9oYUY61041FEddZVtgdFwtoZztPIAzTudRm9LPx
	 XrfkhofYMyT4O6mN+XpxZQN9Q1QohYcJ6Yn78098/Sj4UWpeO+kPW33RiLcUgwrX0tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268794;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HfBTC7JrX0EBehEh0vmO9aHRH6M7pgBHATua6EhZMaI=;
	b=i+qj2sBEQ63VvwjnaDDoOq4ZwLjoPg4EvNfcgw0ri6npM08JamXB3q/amR1E2zuR3WBT
	 odiE1ZfDgDFN/6Sj2MDwWRzcyBqNpg7o/Q0bvFj8vq4+YCYm1+LD2jIxBKx9nAAQB+UOL
	 qyjOnyY3pBfsmPIfQD+DbSvJzhkbN18sIXerEMinrJ80ajdPJfhTnpNg2On4GK2E7minA
	 quwtsmitee3Ld/00UZDmOM7jZU8xG0AlgkdtnXQp15llXhNCfgVOc6rxpJq3r5nXgTgjG
	 ZxKMkrHpPrxqRDR6hT+HC4/jj/1OSMimQPY0u5j4R6PTsI7GJJ/LRbEixlOMj2mvVXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4466E606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4466E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94c96db5e9aso119545485a.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:19:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268793; x=1797873593;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HfBTC7JrX0EBehEh0vmO9aHRH6M7pgBHATua6EhZMaI=;
        b=f4jjJdDi0z9ZxoNwCekBgin+8D/lPaOdsHxIbLXTRQLkZ+9HPKjtQ1y+//VhztjTXn
         ekYFBrROJcubVLR39bQNgVcE9LrsWjgHJ9jZF+WjPjEB7sgIU/2oc43+6jR/hXvEP1JG
         iqRROY8/qAabGpHz2NFqr+4x4Q12C0BxVRfom0kHYtT5j4b/bxCkJat7mkcMT5FkN5iA
         ouvUXU9G34NjOXxfonqRxRdGqkD/LZkG1KW6WEOMoe2FulLLMfjSI8vUHeHBGzwBUZqt
         JvNcmwnFM84Crw2etZyeYu5nLdeT9WkBhXXvQlDOmlOApZl5Cu3z7n8r5se2ETPgsqq0
         MrWQ==
X-Forwarded-Encrypted: i=1; AL+hErE7WH1Ajp/g5FKBFCMHSP8bMqA8a9/0Px5d6XiH1dOg+/6KAW9zS16IkwD778BG3K0x+naxTUpEdp/GHhk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9knjTcEjwE+2/Bl5lhoMcR3GvktHcitNp3uTi6WphWphZKPPLs
	zGt6ni7zkGVyJviVFW/tnIpRkuC2c+GziLtvo2pHK+zmUoTd55pjD7wZzGO1j0ki
X-Gm-Gg: AZFdTZcWsAXvlJ8PoM2pnY85f6T6im6QSax7q122Dlu7EOGb1/O/i7Za3fuGd5stdkF
	/fZZHelvW8OJucgbqSNyK2f1kD/6kedXsGoP3pU7vVHtB89BEbdIHbHZNAR41Xj/Dat6kHZraWI
	JS+sE8OVBN+TryieB7JLJeKuVpeerOVdfOvpl2gVZbvlZqZQb/plcm76TXsj+9NihqGQvsFTrDN
	bPXSsLSucppQVpRysISz9gzOyouzr8IWgROJ7THIW+ZJPFBpEy2bhWqBSY30Fyr8j2h4eB6b0pc
	Sxj5QiYAgOI2JVdAF6hPs7Hb73VsOa6pOkAf/Paz7gujWR0wIqUBm1fwK4JUa/uckOjCruvOl7b
	wbMZnDPUCAWkol74GmgYV3cxvELutGdfB5WfAyvOkdh7JZZTog6kNWJ9rHtgM9MgF1EnwnVKx6P
	tTRqZenmsts46xeYSOhB3ogoGhy6iZoN5zjn1ROK/Yv0+P5gFsNxIBhNO82fklI9+nC7dLDIWKQ
	DOLfGQn1q9TsmIcJ4DnsFhNTdQr3WgxdK7LmQbgXXYhcBRctZZ9fZPG0gtA/I1IuKtM4WpWSOU4
	XZaP2GJP/+78HeepGgfkcv/f9P+J+FSizvxBzouP4wM9cmf+rH4jzT/2GbTFKhAaeDIt46WGO7K
	QHDLfYLd0I7curJi9XEx3jb+fMxIiwvFKFUJIg+4uM1GoHaWWDuWu
X-Received: by 2002:a05:620a:414d:b0:949:5c1d:c9ea with SMTP id af79cd13be357-94afdeded8emr1389941985a.71.1797268792994;
        Mon, 14 Dec 2026 09:19:52 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27327115sm447731885a.24.2026.12.14.09.19.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 09:19:52 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH] serial: 8250: Check THRE in the LSR on polled ports
Date: Mon, 14 Dec 2026 12:19:51 -0500
Message-ID: <20261214171951.84166-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <2026121420-ice-parcel-6020@gregkh>
References: <20261211-serial-8250-polled-thre-v1-1-4ec23e18149f@telaak.dev> <ax0FbCZrYomZaZlt@ashevche-desk.local> <20261213212818.21672-1-joseph@telaak.dev> <ax-ygBnSd5hm7Uy9@ashevche-desk.local> <20261214093152.59086-1-joseph@telaak.dev> <2026121420-ice-parcel-6020@gregkh>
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

On Mon, Dec 14, 2026 at 05:53:37PM +0100, Greg Kroah-Hartman wrote:
> You can't hang platform devices off of a pci device, sorry.  Please fix
> the firmware to be sane.

Got it. This is a weird embedded box and the vendor firmware doesn't
describe anything hanging off the UARTs, so I put them in DT and that's
why they're polled. I'll go about it a different way. Please drop this
patch.

--
Joseph
