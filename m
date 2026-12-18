Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599441;
	b=vDUp7Ni1clQcN2HKXOoyn/aoPMDdIEHsc1XhT9EllINww2GnVdNJza2z/NGWNG0VupEV
	 n73+N5PR2ifqkS0lgbh86X4Ux4BvC00citoDXLKvC9P4ksrKB1ovgIfVoMS4A8tTceXzK
	 ZUlenpf4RXj/7eEb9q1/e/hPGmvs0ysLKS7lQaN9KHTEfKQSUQxNJlEkSWK5AKTykWw5i
	 yHykXozv/xH5d4/kGEhdNHK++iQ9Xm3lV/DfscetXHAEWKLilNEJQy1xrnncaCK/qKKV7
	 UmluccQv7GBEHlvrnWnOcWTZssF6xmVV9St8ruPdi0E+GgMf/8jqDDy2Pm6wiuxKy4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=14M6+eErNrD8z+f51dXWFHv+7O5WqTpUOJBL6XY8Blw=;
	b=kkafXM75wefzhhRKM/3XJhWoymxa3pdTAR6pWjG2YNjBwGpIe177RK+0de/hc3/iup6F
	 ybCgKp0xhHwI+IGdaNxDxJ2mBL3Tfu0v6wN+Setuy3BudWOa8epl03F52l2WbOr17Rlya
	 9+Z2embw6hIrT0XNLm6o+0/Woc3guvpHLbf0RKUJebFTdBM9LNxKPfGf7PUzDsFUYOBcq
	 m8O9spPVk+67vCnD8jYCETcU6r0nw7UQ+NaW5b4Wozv1HMGVDgohYelULvtrs194Gpf2u
	 04KRjg8ZVA/Odh+oM1ASwoMBI5azqOr+WCCBQ4OsRtqGrfq/39bc1EyS0Hxxkql9nKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OF7EH8Jn;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE321606A693
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE321606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OF7EH8Jn
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1579421f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797599439; x=1798204239; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=14M6+eErNrD8z+f51dXWFHv+7O5WqTpUOJBL6XY8Blw=;
        b=OF7EH8JnUAc4g+GSkZ3YJHgszrRM7N0LyxxTBGYZjZ6jcd0GmbANESjC+eb19wqCJR
         8mNhlnFPqNbktkFjGhOwRsAWzyo2GtY/xFTEowX0O6blfvDtXAH9zvo8kUqbriZy2AjG
         61qpwgpKuS8cRMs2SP8lr4kQObrD1GPJYvPPk6U2ZVbWjpyemKTrDD+P73PV/5nLAQgS
         gnG/QQwQViOwlAKjktfNVa8ZoD74ygxuNagWgBD9FLYIpVmNlYNxLjAvPkTFyE+W4QjO
         K+gWkxhrHvIUTG4Hp1dyIcQGHkRCahcfZyjkXkaIxT8qrNWtE6ihNuFGUTMCMH67Vai3
         tPhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599439; x=1798204239;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=14M6+eErNrD8z+f51dXWFHv+7O5WqTpUOJBL6XY8Blw=;
        b=2ZIJ4qDJrMAmL2vtf0LUOuK/WRgVqI9hoePC/W5Pi+rWxWIhZCbPknn3vyI9nFk6cO
         hKtTuXCnK7PfRTnmkapDQ4KCQRrNsCNWMr0kpZSb7VLnuYYGv8GOiAAsY/Gx84U8zP67
         mzlfo9LmCn3rHsUXqWXY5tcx1OrID5oHoJXBlebcq5pkWbgf72IpPo2wLRfE7/3Wv9w9
         Nc9XFL7KTFRz6kROrXKSp0Asp+tAkC7db6CaW/gs6iq6TBUlWWl7aIrVvAq/f4dPdSBv
         CpFwSOaE/b7ewG5wPAhevzmwo8vU5LgPqRQRrvL1INm5rnFREkP0tPElVR2u1XUNe7oR
         plhw==
X-Forwarded-Encrypted: i=1; AL+hErHSA6QXnSCmWO3dgMeqM11vlUzu39pJ0nQ/dKtCsfLwz3G6PsCO+LnzOseo4eLLmNiBahQas11U2r6I/Vs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVDYfqXduUgKj9h+rtYPZbj7xYQOM/MvCxENxkqLzW2noRxtwg
	ngFb+k7xGXunMz9HCTMmC1MZzwExAPySaZqcudVoQV+ktwllWebsCIQv
X-Gm-Gg: AZFdTZf9T3UvHZLjxeePqH4S5GqvdRRGG/efOBtOWe0nVOylkdqkn4rzYpFaDwEKabh
	zTZrCbL+QkUBeS3LGdS07F/ZzA3YznW1wkzS0tXEj1tHT3QrPI6chOSG6oN2TGEQ9BDM1Qv85qT
	HBrDtDFQAwPveFzsKAR0UUL4OonpgeBo8O4I8ywXJC+FiLHmAmllwDevnyM1CHZgEueJafchyiK
	gdIW0qhIMf0pq8dbDKNwFb2PEySan/pS9iHSnhmOSYKqX3I9UehHOsa1+IdcJlXr4bVBYwBb8+1
	DrvDuo6brX+t+Rlp5cP6BzL4i7YexaURXus2GDw2EWCsinHPbgaXBTTC852J/x1TbiqmAWoP899
	MEzREOMGl1/2OPYTzXYf+EgTlCpa4H4rfRBygeuyRBoPd+Cvl70FVkXR7IIgguNNNJTwS8aYsES
	mh3NhEl/v0qEdbq6slLIpyDGR02CD04XeApRWlJC6dRdFoDodhmwuSaXoxHGloqahCxLVyzP3D3
	ih6hu3Eo7RykdVA4v3nswOnWY9N5EanyBG09G/27V3MYK71mv7olqyLgX8ChXJ6PQNVzc3vAeYR
	AHUnB8Yj9qQo0B5Onj2xzRYhfDq0/WTRx07eUmdq8Aed8NI8yd9916iFm23x/8MckHdDmACgOQR
	V0tkJoSxB4SCtGLRB3ws3tCsgCqYOyzkG
X-Received: by 2002:a05:6000:3111:b0:4ab:f5b0:a7fa with SMTP id ffacd0b85a97d-4ed71576fbbmr3269052f8f.33.1797599438637;
        Fri, 18 Dec 2026 05:10:38 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm20875049f8f.53.2026.12.18.05.10.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:10:38 -0800 (PST)
Date: Fri, 18 Dec 2026 13:10:37 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Matteo Croce <technoboy85@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jan Kara <jack@suse.cz>,
 linux-fsdevel@vger.kernel.org, Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Ding Feng <dingf3ng@gmail.com>,
 Paul Eggert <eggert@cs.ucla.edu>, Benjamin LaHaise <bcrl@kvack.org>,
 linux-aio@kvack.org, io-uring@vger.kernel.org, LKML
 <linux-kernel@vger.kernel.org>, Mateusz Guzik <mjguzik@gmail.com>
Subject: Re: [PATCH v3] fs: shorten I/O that would extend past the maximum
 file offset
Message-ID: <20261218131037.241c32b9@pumpkin>
In-Reply-To: <CAFnufp1NeUHZ9sV=3a-mmU_NZowr6ecDpKUQdc_vkEf5nx2fkQ@mail.gmail.com>
References: <20261216165236.49641-1-technoboy85@gmail.com>
	<gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
	<07da5c7d-c883-4fc5-aa93-1c40842b3b2c@kernel.dk>
	<CAFnufp2KAY00pL0p8p=rj2tgQHxB6TATonKoOtpCjmMWkLAw7w@mail.gmail.com>
	<883e11a2-6634-4d0e-ba7e-e6e21cecc235@kernel.dk>
	<CAFnufp1NeUHZ9sV=3a-mmU_NZowr6ecDpKUQdc_vkEf5nx2fkQ@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 20:23:40 +0100
Matteo Croce <technoboy85@gmail.com> wrote:

> Indeed it doesn't, aio and io_uring hit it the same limit, just I
> don't have a real program doing that.

If aio and io_uring don't enforce MAX_RW_COUNT there are a
lot of other lurking bugs.

You don't have to look far to find driver loops that use 'int'
for partial transfer length when breaking up a long transfer.

David
