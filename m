Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797964478;
	b=LR8SR1n2NnIxPhYmY6Hk3LvN33Fdpb9c30v39B/1fq2cFA4K2H1XzbA7/KgHmdrOn5N0
	 XGkroH9+hOaFHFMO+WM544OHKG0iugJNoBluf4Gg+wDQRIK3eeBhvhCP8zFewXL0o3/na
	 m6KtZzzcn8H6WpDApPhw5tIgTTL1qMfPpdUnQT8g11NU15DPSgr5rAzapXJfjzsrin5y8
	 u1fbQI1tFW6//PbryAznNwg+s2jZ8GltWXBhRcAY4a04TJfF4/MUFQLH77vTlxrUTnDs4
	 YfKtiQaogAnO7pHekBRgomb0/6fNqoTuBY+oPdZA8tGrkacHRsFoBunSg5owLEzERjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797964478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GKjAyMT21OKMH01mXA1jy/qRCGN6F2xeZckpz8SIxjM=;
	b=BrQMMaPgDKHyckxnZc7r+C9rEgO5kyudoJk7Ns1ZV2F5opP1/RZ67BNnggR6vJzeVV4I
	 Jb5ouvd4oMQQhaD1k4XsQWYhVGJQZ9psNeDtqU6YqzA/qsDzPjjw0M/10In5wX7rLTZd1
	 CBbSM0CCuflVmsex+eyhzB63nZXtFYl07eGwdZK4hCsGgMo1C3DjHIFllMoeZQQ9aonPb
	 BzYNvg5JU/crhWOIpCM8DgCJW3oRIDltLiVXaazhIR+u5tGoNc4X45KRQT9A0IQRgdofe
	 YfYQs7ze5izeHd4Cat6HVnCk3oAfUTPcBB0p2wmlw1VGfXdSLo2HzWecooWYPfpiP5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDNz+9N4;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D231D606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D231D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDNz+9N4
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso8700995e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797964476; x=1798569276; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GKjAyMT21OKMH01mXA1jy/qRCGN6F2xeZckpz8SIxjM=;
        b=kDNz+9N43fQ0N58VVLNSDCNbIwDEg7C8isa0arqOPjavR52E9XrnXmx+zmrkqyFCSM
         RbygnItW8+xN6jPX6tslfgVQfzM96JFHXIHV2i2hz5WN+Z2hd68CqfVdbelqWU0n8scp
         rSWWr4MyZ9M9i/DS52jAuMgvsI5p2IYyzZClxM8y+ahWjAG0cPcr6U+CEXsUJJXhTdOb
         EQB0fKukLtJd+ren6uHWYSH1L0Cq9HPpM1cltFGKCjgK+/+Ao3PZiryJe9ozAlnS7Eod
         v5GetBR5TqcWCrUZ6Hzsr6TS1/3CMVlQj/jAn8Zw4+ccaCxuS7qED5ByvmQBbfjOrnlx
         DNQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797964476; x=1798569276;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GKjAyMT21OKMH01mXA1jy/qRCGN6F2xeZckpz8SIxjM=;
        b=XEsNug8NVcuaFCN/mF9vcimSYg912PVy8YsWbIchl6iRscW+anII8fjmttcKr8ld2I
         Oz4l5EoXKJgabNhQqZRJtOSsFYiRRFGS9P5/dt7BlKEPWRihSUcpJLyTpdMRYGzwjWzV
         WHe+6Jg17Jw+d/H1vCQuSW2orVgA7H3Suijy3G15Axl7tV3Gkg8PjZxpus5tsUHpwcMs
         LxPdyIkfENrIqkqXyQVP6CkQHlafmve82RPVmZdDjXLFQiiX8I9YSm2f84rpVMp28B/1
         CeUn7G04AbHvfnZ5gMLPdhMdlWXIQimeDPSvWVu0NRI2Pb0KzKFK4SATTv+Uru4g8S6w
         HwTQ==
X-Forwarded-Encrypted: i=1; AL+hErFXJSSNznBZv8HpRK0A86z44McPHqlMxDMZvp1/o/8n8pw70q6fgQU4z275ko9vDu8HUziD1K/DG7bhm2c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKWf5k2nA9kxxXTtaPJdhyhmUTR9UR/HkfhfFow70EyvwBRAki
	w0LD5aN25c2S9iK0vmy3do8p8io+YdLvRtpLSM/oigRdNI2/6DaXG06Q
X-Gm-Gg: AZFdTZf/IyD8m1sHm49BfZ5Sn0hfI82jX/yhcN5Cs+2gngBuXycO0d67VNZjRlZkeGM
	AwNZ4JnY9npgfFbTH4SnWWEKqvuCqoA73KcDdWV4XjO3QREVjiQ7j1Q4f6oTNlr+QJ3fcMejJAQ
	BygFbyaMLzv4ndPnmAWBOzOCwy+pCN0qQPIJ/F9rUu4SibFY1jk10bcsBD11nVw6JYAF5r54u6q
	phYS3hjeffhG0mcxH179ct/+0u4x0bg41lFjTp2rfQDH5IA1yTCsJPI8QwILZf30iNgQu5JAvJZ
	MewM159vTmPb3RQwzEbl5EgG6HJrPSVvwzmULau5J3kU7SHCzn8qNmJV5xRlkE7V9yc/h/kc3VT
	v0NlOxy4vSm5/lfQLpu/AYllS5Du2eUNF2RJ06Gn5vmvT+HY4OmPbMoDRsiRo3cx+kmGNRZJQeE
	hF3GN0xqV+H40bJtL63kvNaXZJw6Vm/k9BHxIWAnPzUScJENZhV0unO77DUZ8QL1QW4mKeGQsqY
	aJ+Y/Y+A9VWSHLEg4b6lBnkq6cnXi3WHn2ro2BESezm9xxsg8oYWHxl4nYewo+uyUffG7mQTlCO
	f7SE8wXl8v+4qmQRrWbr/9c5qRbhoRSDseh1PaBGDN1c8Ild/tkPuvAKsXSjx+Hpp8eBWaycw2e
	P8RYBKwGI/ed7iM2Ekt1yAsdEVQ==
X-Received: by 2002:a05:600c:4e89:b0:4bd:b7cf:b1cb with SMTP id 5b1f17b1804b1-4bdcf8cc990mr57546655e9.20.1797964476123;
        Tue, 22 Dec 2026 10:34:36 -0800 (PST)
Received: from pumpkin (host-92-21-235-9.as13285.net. [92.21.235.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm253586565e9.15.2026.12.22.10.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:34:35 -0800 (PST)
Date: Tue, 22 Dec 2026 18:34:34 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Max Kellermann <max.kellermann@ionos.com>
Cc: idryomov@gmail.com, amarkuze@redhat.com, xiubo.li@clyso.com,
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] ceph: clamp the MDS reply result in the async
 callbacks
Message-ID: <20261222183434.26197968@pumpkin>
In-Reply-To: <20261221134958.810317-1-max.kellermann@ionos.com>
References: <20261221134958.810317-1-max.kellermann@ionos.com>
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

On Mon, 21 Dec 2026 14:49:55 +0100
Max Kellermann <max.kellermann@ionos.com> wrote:

> The async unlink and create callbacks pass the server-controlled reply
> result to mapping_set_error() unchecked, so a bogus value from the MDS
> triggers the WARN in errseq_set().

If the value is likely to be bogus isn't it also likely to be something
other than a linux errno value?
IIRC they aren't even the same across all architectures.

David

> The first patch moves the errno
> range check of ceph_mdsc_wait_request() to a helper, the other two use
> it in the callbacks.
> 
> Max Kellermann (3):
>   ceph: move the MDS reply result clamp to a helper
>   ceph: clamp the MDS result in ceph_async_unlink_cb()
>   ceph: clamp the MDS result in ceph_async_create_cb()
> 
>  fs/ceph/dir.c        |  3 +--
>  fs/ceph/file.c       |  3 +--
>  fs/ceph/mds_client.c | 10 +---------
>  fs/ceph/mds_client.h | 14 ++++++++++++++
>  4 files changed, 17 insertions(+), 13 deletions(-)
> 

