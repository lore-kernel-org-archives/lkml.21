Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892839;
	b=d8DXyJL+doo/fr/G5pG7VVz31X4C7QXXQ9qidEOeP+5McvrX7EORh8o6Ag0S3AMbdZ79
	 HPUHzxMfV4BI1xUH04zqByszXpHkXsiar32WHKfFLwVFATFF2I16sKTXAmnPWzY74dK1X
	 20E6vl8qiAv2TjkqQMaBYH+2s9QQm/ymmiPDHAvGoTMrsXd1GKwqgKEv9cJjSlUrlJXAP
	 P/lV3QyyF4zw7vNkqX8zHUc20FTCOrCOD9ElMjCwnn7aNFdV5Z2xOY4ySvfHlmMGSrgBS
	 K66gohhnPi8MrWc4wlGEfIMP2J1RdrG0+G8Da9ukUZbgpeq3qA22Ltuvm296cHRXBZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YNmpgJK+KvbKDgLuw6qHmNqhVQzhqa5F/PVVmk216Dk=;
	b=kUWOlClTYWKrN3/9Bzqmrlk5MknX7jvj8i9Rcjota5Z40Mn/b44gulFvnzD4k9UL6Ap+
	 kmwWUPh18j570Au01KNPj5BixxO6hzNZwhetxFUAyrtFSYTcl9iEdHnl8YU0RoiUEpWaG
	 peg26UsUu5JZ7KEYM1veV1hUcS5OsDxwvyWTlIkoS7fjlBP39LrF7qu8Et4g+Qb3l8VPX
	 MmV9Iog9jBC+5HC+IYt5o1KTGCFFcioQ8YlbVflpyx6sDTftOUp1u+ofjEJai+Sfdzk72
	 4w/nS+MhAbuh6R2vKTc3g5qVaWDDmExoS0mYfzbtHAPaHw1tH4bBUNHkIOoXY21zi9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=UADvs00h;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F50606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 12:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98F50606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=UADvs00h
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f2a3f8942aso2612617b3a.1
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 04:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798892838; x=1799497638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YNmpgJK+KvbKDgLuw6qHmNqhVQzhqa5F/PVVmk216Dk=;
        b=UADvs00hxAogI++Yxih/IvaPtemz/6oWOw4bgMH2BO7jkXiQ/txifu1SGTQOs9AlKS
         NgyBAW1MnAEalshuwv1R29+dAt1HKoF1QfrcKWohSy5sHZ82QamE9o1yChA8SbFTJX/7
         GefqEeA+BD3gZp+LUU3vVgEN23FirCvPrJBe503bnGCECRkglyrHN9EXgm9cWXMon+mf
         b87nL/6LyFBvYH1KBZM/j7AeVVKgrYbnhMqHwhpTRzqcis41W36YZnpoEfpzTotIDBqR
         X+tqRJjnwg74b6utuEJXYU9ebLhvRFogA2oJC7tmniBHocA22LlmC3smh8CaA9W/MiRe
         41bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892838; x=1799497638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YNmpgJK+KvbKDgLuw6qHmNqhVQzhqa5F/PVVmk216Dk=;
        b=OFUcVEUCpfUKg+O6UsmHbBs6KQ3Y/3bzqkc6H0Ogz3T/kPfrV7zf75d7bEAZasOSOi
         LxKMsI6aVZKvuW0gaBMYsJSU/RfyZBl83Hcm57teMk5+Gfs6njBjcqTmGTsIRS4U5aGo
         L/FhN923jbCeAMmXDMfs+OW+HEL54V/gLB4n7pfGWFoDIF9jGeXyfBbpTf2po8mQtiJ5
         NK65W+71q1yyNhic/yzA7Nzqqu0iS+DwZAk+Lb5S9vGEK7Jvsv5P3f6hIxrOQ5iodavi
         +Rdfd84q/JR7LrqxbSt9HBpe06lH1045MsG+LYY2jnFUIJpYQn8ZPFi6FD/FNMPvMohz
         gkPA==
X-Forwarded-Encrypted: i=1; AL+hErEpPz78H8L0MRWgIPSlj5Vb4dTpxaB1jF5nToGFwLCXilNUZ1/hl/CKGOeVFlmPtyyxmuwlRLWI0c7QNXs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtvE45Aw5McC98yCKQIe0bfJk6MyXzoeYOSyAKjzZns8WURrDv
	vBgGWfufloO6wO0CYrP2HQMxDdrEqeg1+PhTb4eIg9jXiq5NDiq3ydt82cO+CZY3P1rkp9ujGsp
	qs2BytgqxJw==
X-Gm-Gg: AZFdTZcrod/Gcu0tqRhzjPXq68LNyUwJilVezqNgTErZ8KfDFQJFDG2tWpd2otj3D26
	nUvk9mNPFzpJA2MZ2NRu+KbDgex3y2mcNVoMoMdvNPuw6X5skz20aXFxtG25LqZh2akJ+1umIab
	WGNU1E6EkM39y5hIVRQm/yY3B6CYbec9zlLPEmM3mnk+hljww8K6w1wIEa0pU5UaT5CNqwe25Sw
	H63G23ceRtbw+hO2tKtF6ESD6w5zJJ/mGtLHJBfv9M19XVfFA0Q7/8xNXj7freuPI0icbG6AqxN
	wPG5ECaaP8PpQSlFo6os4tI/Vd803VGM1rsqIl6lGfUop1bIDhL4Ug1bQ4JgKK8HJCnlnQwhFhz
	rbjVWmfzlpqaaKoWsEavMcmtF7uGDNWzjTrF6SGub8djW/22TBScnpwLf/O3U3qsvKtagRC+Fd/
	Kt8L6KIo0eVBjGAy3e8K05SpHMKSWC1GCXoTQ9SVA9bxZYK2tOKuL4uSNuyHslDwdufOjk52UG+
	dTud3ZAHctDPcOdP8uO0tlQPP9jVo+0LEs9MVLanUewBqX6nTKOpSYqBMWpyNytijbprV5sAI1X
	b4TXpaeRUrfZEWASmcrpaJi9BYBUCqWOPXC6b3dSHu482EQ1XdkOt0NQBpCQ3UkVRBkVhuAYf8x
	VUXuQcZd2pBOvjTK6fLLPui3wNui/9evGhXWkwr2YY929JRj3WC/arrVcAtJqd/g8BtbFC6P8OJ
	J+kw/lc6tuRX5BiTE=
X-Received: by 2002:a17:90b:1a8b:b0:3b9:bf5e:470 with SMTP id 98e67ed59e1d1-3bbbb48d10fmr25651731a91.27.1798892837770;
        Sat, 02 Jan 2027 04:27:17 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-8cc0-4416-d79e-6cd1.sta.dodo.net.au. [2403:4800:34cf:9200:8cc0:4416:d79e:6cd1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb719a2b06sm38457580a91.2.2027.01.02.04.27.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 04:27:17 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org,
	Alex Deucher <alexander.deucher@amd.com>,
	dri-devel@lists.freedesktop.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: Re: [PATCH v2] drm/amdgpu: don't unload MP1 at shutdown on PowerNV before SMU 13
Date: Sat,  2 Jan 2027 23:27:09 +1100
Message-ID: <20270102122709.36296-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217052602.85177-1-8@tle.id.au>
References: <20261217052602.85177-1-8@tle.id.au>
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

Hi Christian,

To close this thread: the problem is in the firmware of the machine, and
a firmware update makes it go away. Nothing needs to change in the
driver, and the prototype I posted on 17 December should be forgotten
along with the patch.

The machine is a Raptor Blackbird (POWER9, OPAL). It was on Raptor's
firmware release 2.00. With that release a restart does not reset the
PCIe slot: after a reboot with amdgpu bound, the card still has the
command register and the BARs that the previous kernel gave it, and the
MODE1 reset on init fails as in the logs earlier in this thread.

I went back to 2.00 and then to Raptor's 2.10 to check, with the same
card (RX 6600 XT), amdgpu bound at shutdown each time and no workaround
in user space:

- 2.00, with the prototype loaded: the card arrives as the previous
  kernel left it ("enabling device (0544 -> 0546)"), and the prototype
  then resets it through the bridge. I did not run the unmodified
  driver on 2.00 again; its failure there is what I reported in
  December.

- 2.10, with the unmodified driver: the card arrives reset ("enabling
  device (0140 -> 0142)"), the driver does no reset on init, and the
  card is posted as after a power-on. Two restarts of two.

- A firmware built from newer components than 2.10, with the unmodified
  driver: the same, three of three.

I have not found out which change between the two releases it is.

So this was never the driver's to fix, and I am sorry for the noise. For
anyone who finds this thread with the same symptom on an OpenPOWER
machine: update the firmware first.

Thanks for the review, which is what made me look further.

Trung
