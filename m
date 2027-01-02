Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798867594;
	b=YzQgRSPa84bA4XcB83j7CckIrbarm8VziUmTQp3O01jpuliYnxQ25DLfvoEJB9iMwLiB
	 xYHsTtHi7UjH9ohkFtvIkccA8/jV06jXz/HKqCISlMsnHckLBBUYmeWphMh27iP0tb/38
	 Qpu1ekInJ20TO89TnD17LV/TsNrJrn+stIiIk6SDRBS6OBJFjuglWe9YeSay6r1IKsrfx
	 inJgdNGZwllt8rM84mmMy5cYrd2UZkOsVHZKwaZJC8QhNO5ZJXE3CMZ4I0Ale5Yy10NwC
	 itBguJYR8NmLlr9xSHYsIl9fFEouZDZs48lremwDI5L/+/f4Ctdx+blsZL7F6D9/4+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798867594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SMbaZKlwiMeQWmUVDKMVkeMNX8fbtqRo++nkYXVwqb0=;
	b=IsRzLEvHQafT1Ebg31WL4v0MRAGOaR8gLbdaxQjq2CTPcm7ao8K3RL/tTEkNo70dcs3e
	 T3bG5EvtbKGgy+M9Wct/YCMBWyHUUHayRSeng8OWD3eJIkLUJKpMwiuDGfjJgwKYDRWt3
	 eOax55xHVIh5fuoSE39gK/PCiaop5Zx04/XPEO4bhbGIsbRLZ/BHYSEC1xR2qWeNJEa53
	 AUK+4AygyyEba4LgOzH8h4GVNL3yNYgEmcOso43AtX7gg/g9tLXAqsq7sneULwBab2Otv
	 gfmjx+XH4/jtPCwM6RP+oNMK9qMyR1YGbCX9OIk5ri3j1elmSdSklPu9qOkpzVl+P5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kenhou.net;
	spf=none smtp.mailfrom=kenhou.net;
	dkim=pass header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TmVPMKAL;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDC7606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 05:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EDC7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kenhou.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=kenhou.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TmVPMKAL
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ada185210so947495eec.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 21:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kenhou-net.20260707.gappssmtp.com; s=20260707; t=1798867594; x=1799472394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SMbaZKlwiMeQWmUVDKMVkeMNX8fbtqRo++nkYXVwqb0=;
        b=TmVPMKAL/R8f4GrBXheBMS+2B054eywfdWe4cPgx8bS3Oa0IXnqORWjvjfM5JPn785
         FZ5Hiu8PYKpE1eJUPuvRHDZyC1Z2zMIMhftZ7s0blmrbEt236M8pIcAy4PaGvNeTJY22
         6Dv/V2A6fW/IT7oK6IEaCLSGtbEW7phPRvUOhTUgyAMx97nPjodmSorTLdSswSKSFzOw
         hl8aW3wMJwTpo3Xyy5lkMqcU7hHeI2NC8+84nP7uQsTT5+iCSf99KKTGwB9kFbhKobrK
         epbegyBOiFUoqUE2DklJlejXmbLOoimABwcL0axFYEOyNg+TuMYECt5rXgAbRGwC764q
         Vdsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798867594; x=1799472394;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SMbaZKlwiMeQWmUVDKMVkeMNX8fbtqRo++nkYXVwqb0=;
        b=OXb8222XT2IPcCIMpEpbPXZfiOI38EX2JV7jXGZNvKZ5FovQcZ4CgBtU6U/tItMJo0
         Acjd5Ss7Q8V3TECDg6g9ezP+/drjcVrLle49EViv6zlb6KBc/lXZr94LsKKvamWLTOju
         JishYN3Vac3PL43Yae2S0wF1qHGJPfRMk6YjLNFd8MuQZM7WZlsnFP7sEwJFkdB8Rjr3
         PLWkmJupU7/5CZ3uP6T965KgpPl7cDB3KEZUtaVX+KOpQnaVFzVqZhS5SUX5g8WkpQH7
         ZNXQLyUmN9cjROXF+eB2amOtGYqT+hoYzRDuJRGxVxxKEL0VJvBja9tOslD98V0rF12o
         an9Q==
X-Forwarded-Encrypted: i=1; AL+hErHUCAOdNcjtL8zhbh6R4gHQUgpfv8PKK+byfTEPSojt8e9PhptbmWSHKrz+LCJpxpwgkcvVA0a9aivHDrE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkKy2y92kkKNdt/6MSGwdhpwEH34RUZ0TSAzYReKEQt9GqUgre
	Ck+pzOV4OJbJF8Z5HtFppUkzSWn2zAUZ6S+UCgTfZD8rGovDxfoDmkHg2VrRyq7XDmk=
X-Gm-Gg: AZFdTZePGHdx/zdeixsPahDkl0+qZb2xDNAWrXSC9eNYya70HHsLMgz3k5lMA2FQici
	VkhONxPR3UWPwOEIccELIpqO2K3METYURwC6BPEVamdKyOR4qovezM2AtIC1zw/3TSAoZRC0sWJ
	zX8MNJPb8rg4KzPn3P8gveMJr+DoLi2A/K5MqnwbV/hmE63qXhgNcnkCzhMJkO/PqazFYtVglb3
	gjRua4O/7wRKP5G67tPY0Ha9hGpt0wMSkVSyCbSJ+S0IP8eXN3BvTZJXgDr9tq4lPh50oS/7tRK
	FoeG1DF3tF6CFW/B50fpKrg/G+fa6zBSymMt84xGETR8wtBaD9ml1WwZJQGTfZjhqU3xKBs1eTg
	N4b+/bB6n9HXB0mDz2hgtUL2HUB3jYT7bPecMksoYziSVg3jxGfGDHxxf9wJ4oj4+58ASWFFe4q
	q5lgTl1sjIvJEYpyCyWy7I57sF2BQFk3Q7W0Brm+YFvgWlIfVtlDah8WLCSLN/NnL4NWoL89JAV
	PM8EAg88ZVG24T7E4Kxhn8dboODQaCXMlbE2xb+6ngqeYE+QZsddHAjyV2siGgLFzFmrv1RJNko
	UIHplfefcmjUyQHmfp80XSHP7OWd1THipJgV7CGe5YyBWfOysKR0dO7pAhziIdNWc3ozguRIyb6
	0S0GqWwOcApS1l9x+BQeYozNqQ6ltCc48PHjVRdore7VX4X1zGp60UR7MJw==
X-Received: by 2002:a05:7301:428c:b0:38a:b758:a26f with SMTP id 5a478bee46e88-38b27838a6cmr44469312eec.2.1798867593554;
        Fri, 01 Jan 2027 21:26:33 -0800 (PST)
Received: from kenhou-claw.tailf09bb7.ts.net ([2400:4051:e0c3:e700:32c5:79bd:d4c4:da52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm76590709eec.9.2027.01.01.21.26.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 21:26:33 -0800 (PST)
From: Kenhou Iijima <kenhou@kenhou.net>
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: Kenhou Iijima <kenhou@kenhou.net>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Denis Benato <denis.benato@linux.dev>,
	Zhouwang Huang <honjow311@gmail.com>,
	Ana Veto <green.koala2979@fastmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7] HID: hid-msi: Guard against delayed 0x06 MCU ACKs
Date: Sat,  2 Jan 2027 14:26:30 +0900
Message-ID: <20270102052630.195573-1-kenhou@kenhou.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAFqHKTmvfbbz_Jhv6+TV2=E3oRbsO+zs5kNzuxwOu4OxTCzkHg@mail.gmail.com>
References: <20261219155933.21417-1-kenhou@kenhou.net> <CAFqHKTmvfbbz_Jhv6+TV2=E3oRbsO+zs5kNzuxwOu4OxTCzkHg@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Derek,

Thanks for posting v6 and flagging the stable dependency. I have rebased
the ACK guard onto your v6 series and sent it as a 2-patch v8 series [1],
with Ana Cc'd:

- Patch 1/2 ("HID: hid-msi: Guard against delayed 0x06 MCU ACKs") carries
  the drivers/hid/hid-msi.c changes only, with Cc: stable@vger.kernel.org.
  Aside from a one-line context refresh in claw_rgb_queue_fn(), the C diff
  is unchanged from v7, and I verified that it applies cleanly on top of
  your v6 1/9-8/9 without patch 9/9 as well as on top of 9/9.
- Patch 2/2 ("Docs/ABI: hid-msi: Document -EBUSY from delayed-ACK waits")
  splits out the Documentation/ABI/testing/sysfs-driver-hid-msi update on
  top of your v6 9/9 without Cc: stable, with a small wording tweak so
  the -EBUSY description explicitly points to earlier commands (such as
  repeated gamepad_mode writes) keeping delayed ACKs pending past the
  wait bound.

I re-tested the v6 + v8 module on my MSI Claw 8 AI+ A2VM (0db0:1901,
fw 2.30, Linux 7.4.0): flash commit ACK hold-off (~558-564 ms commit ACK
plus 35 ms quiet window), concurrent gamepad_mode reads during an open
commit window, post-commit queued SWITCH_MODE ACK burst drain, -EBUSY on
profile writes and 500 ms RGB worker deferral/recovery under a sustained
SWITCH_MODE stream, immediate -ENODEV abort on unbind, and s2idle /
pm_test=devices suspend-resume all behaved as expected.

As a separate note (nothing v8 needs to wait on): on firmware 2.30, a
READ_PROFILE issued within ~15 ms after SWITCH_MODE lands between its two
0x06 ACKs and gets no 0x05 reply from the MCU (-ETIMEDOUT now that 0x06
no longer completes reads early). Letting READ_PROFILE wait out the
quiet window fixes that cleanly on hardware (60/60 reads across 0-25 ms);
I plan to send that small follow-up once this series and Ana's v8 settle.

Ana, v8 does not touch claw_switch_mode(), so on top of Derek's v6 and
this v8 series [1] your only rebase conflict is the resync-recheck
ordering in claw_switch_mode() that Derek noted on your thread.

[1] https://lore.kernel.org/r/20270102052129.195389-1-kenhou@kenhou.net

Thanks,
Kenhou
