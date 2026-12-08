Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724477;
	b=oIHbUcoslP/F+G2wjmlln58El8vKx2s7khY5ZOf5VFkWjMoeBQQnz/8+Lu5EqM17BFHR
	 AyrJXg2GrmrcXRJl5Jj1XAeCVXVXQELIc9HUEbg1OwML07LjAYVhJx9Y+i8WULs0D+4/Y
	 6mZwSdWXQoRs4SSVGCi70iLB73GHLtoWGzNfuSZU1vBHF0yjmGKSn/MTDZ1h6pyAZl6iF
	 fvFxzu6T9RO42XF2NXpXLB21sMT03SK87eJerLog/Ollt1HXTKuRmvJtM88MBqHAQ/fXd
	 lxTBnDFBglamwcE2O8ulJTRKcOHQB4l+qnV8YHTVYb9ZYyZlUtJMP91+00S8lxeTbIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QBRU3sOugkyfv9YDqBITX6VzKm2Tug0xq9EpE1RqJTE=;
	b=DNuOsVX6N85EuwpRVa5DZ5VmBp1T92wzhYZElAIujXvjEmC9k6MDuD8us3TlEUJoXaCG
	 psgSTbJz+Tz2VwIdVPCm7vVslcS0xRdzk9myZdpxypAiWcLsr1Qy+4bA2jH8H3VgN2cOB
	 vSG7aTYeXdRpYZ+eKLKaV5w9qhOuCcR1THnc1662whfPFGxXX5GWHfSum6sQL9Un8E5Ae
	 X/PybDEQCMmzgA2ki6JWI2oOiK1OCQCxf38wlaLrcAJTjZbUmsOunT8G5iQ8S3HaLQrMr
	 2fh0d5NtIxMqzmcYwPMrZh+TzE7/wBuYCGAxDKJlPt77WY3sepM+QZztCAa0Dxx2w7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TxoCOy3s;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 036B9606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 036B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TxoCOy3s
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c527383d51eso114615866b.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796724475; x=1797329275; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QBRU3sOugkyfv9YDqBITX6VzKm2Tug0xq9EpE1RqJTE=;
        b=TxoCOy3sgimw2ymg4IURPP3gZ4Avuj/1Yzo7IWutpGY5fIFTUkczj38A1CPeioyRwn
         Nj5C1S6ctd9B1x9fESw6/Vfj1oGKon8MhhzDK09yOObjbnIHzyPucT1YCmqhgUlPbjCA
         ReNC66TQg5a7yjn2KgVcvf8zzv92qlI7yBPMfhx/v6VQ3Y8VQNw4A/F00EWKPtQcJyRl
         JiuuHNxQzhLI6IlaHLcaJseRLYX40CDSIdJewvVZMEStvLxXQEdkrJCzVbBVgj6MxEWU
         6TapRl5qZzCpiA9WYFhz4XYM2KqKR2JbxEbp9serL/Kl+/HDo0QNdofP0OuJwvRYZnEA
         OELA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724475; x=1797329275;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QBRU3sOugkyfv9YDqBITX6VzKm2Tug0xq9EpE1RqJTE=;
        b=jY8gRtrrIOmyw4p1wg+PZ+YO4uQ1NHyV2cLu/pSALrCRFo+US6nmJXkyiISvHBAGyJ
         3urzQsQi/5hQmrQm91owAeJX6krhMXxV84afj298gcTGM0bPyfMwAEtfEFiIqgqZ7KH7
         5ilsUZju461ZCQ4jIjtv5WPu3X4J1PGPdngjULtaLolWMLtqrl6yUGPUeMJIpUUAa5wk
         HPXp+r3S6kAOFf08reKsIyuze/jdEzEoK+54YLalH9FxYcX9Jfr8v0I99lrTZ0TgGHtF
         +tuVwrZPo/kEYWRTXd8c9QgsIAyMYiVdRdV6bKDRONlAOQ2COu2zEdTGamOW3kEAXij9
         L+Cw==
X-Forwarded-Encrypted: i=1; AL+hErGM3RHdEZPue4dbY1DUdNLc4S/q+del5F8N8gxa8SIHhBb8HfkD1j6jh/ng1d1t9T+UX934tWryNQjrFaU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cmGZLQSl6is9+29LEjeDaOqSSIAKpTlSzua9NrNas/qdhUQUR
	ogK2dGjYSTTub1YzfNP7RAD5Hm507WpbpoZjNBb8SpAop4MUZmAJ5iu4
X-Gm-Gg: AZFdTZdYd9dpaStKQ68cnrfMBe0dI7wTPJXF6WZhpDxwgoYUYEtxuporYBcsCQhFN8S
	Ja/eNfZNGsU84ENP+wHk7LB3BOhihOrNAGcFhSJ4gsFBj8IGYU7VjkiMN48FXx4NfAq24PddI2+
	MVFQDgryYW20HE6CFvD2BfKrP+YMnOB/tjQjqgm61pdPBR1Iu83zLI7tUgxpDUC0B/McpJEqzHC
	9YJ52j4K/buNYc6G7Ra+7ITuV7zFMO/cq7T8U9Uoj+oAYqk/+qvnVFX+XmTY7WOro8cgzzLpjVO
	oZF5xeqWiKgq6el1AuXxMqQN9RDyppjXcJyQ0lbNhivmg7c7WoicF7R6V8JuOoqZGUESxhDB7f+
	Ht4W4vx5hiZ56vigMXjk4T/QaypGBObloSBUWSGLEr2X+13o+0b9niINir2y8s80Yw/z9trBaHz
	YNOAMUbQT3+ZnjpZZM3z9YpjakW0+HJEthRJ8PFft2fWwwB4LpiUCPOKjgcTEnOpLWwg/5w8Stl
	LcrBAfJnwVqeol7UIQX/OGmJUMiZZm3c+UpDEHWaSi5xgN92V+vE1Ud33z9v9eem97BIqyr9QXu
	R8/w2iiS0VAzFZJ9VrutKJ5fGGjrTws1Luc74JlfHhoQywnRnivAVthFrnlkzgMu9WZrVTW4R2P
	xEdkN++kiOU3ZBz7nxeSXJMpTbJ/9//2IJo/25ecdtjV8B6kmiUJe5VcyJVdIup9LhptY/yrfA3
	Z8tl49GTy8UZ7vW7FfLhJQSvSYRlusDA8uhrPDh4IyL6P4QJtqQBHH2JvRMmO6Fw==
X-Received: by 2002:a17:907:96a4:b0:c2e:4397:7c82 with SMTP id a640c23a62f3a-c5576788aebmr166880366b.6.1796724475101;
        Tue, 08 Dec 2026 02:07:55 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b4013a8sm506420666b.56.2026.12.08.02.07.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 02:07:54 -0800 (PST)
Message-ID: <e90212c3-4c52-4c78-a91f-d9c2bc4db0aa@gmail.com>
Date: Tue, 8 Dec 2026 11:07:53 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [syzbot] [batman?] INFO: rcu detected stall in rtnl_newlink (5)
To: syzbot <syzbot+2e90866706ad999df132@syzkaller.appspotmail.com>,
 a@unstable.cc, antonio@mandelbit.com, b.a.t.m.a.n@lists.open-mesh.org,
 davem@davemloft.net, edumazet@google.com, horms@kernel.org, kuba@kernel.org,
 linux-kernel@vger.kernel.org, marek.lindner@mailbox.org,
 mareklindner@neomailbox.ch, netdev@vger.kernel.org, pabeni@redhat.com,
 sven@narfation.org, sw@simonwunderlich.de, syzkaller-bugs@googlegroups.com
References: <67fc8e73.050a0220.2970f9.03bf.GAE@google.com>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <67fc8e73.050a0220.2970f9.03bf.GAE@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

#syz fix: net/sched: taprio: do not replay missed entries in advance_sched()

It is a duplicate of already fixed issue.
-- 
Krystian Kaniewski
