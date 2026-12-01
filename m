Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159248;
	b=Of8yBWmYbWJedhi4aWNxVqq0Expx0ujGF23DxYkTQEM29Dj8MHHUyy4bIHRDMJWsYyjZ
	 d5KX+Twqrn4SH1qD44fJVldjXp0yB29zpmJ9T+eOcC9fXx0LVxzsgtFWwe/moJRAJvsoC
	 akAAGJyns+7cpAEAV9BxYX0A5WqLvjt0vlvUzcqO9ddiMz2Li2Rx9XuUlXGyirhivKk/1
	 6lWs/3Y59DdpCAeS3bKPmmbPP4fDktGMB7eH8+UaCP4w26bsgFp7nh/fhuNHKSTCu7Yb7
	 wDtzGHdgOTcMPi2Mn8zQiVgW/EN5kicsh8X0jN/uXL1x2cSys/249oX6LQI9y/x/DPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=J6d8U6qeOJlifOXm7m32Cg23OJqhFpKzhBq6FBfDKyo=;
	b=IC9NcnanHBS5zDjyhbVlpyuSdJSnI5Flom0PjwyotCJn+YwDkA7ihk5N8SmT9ArbPeJZ
	 5DRvkF7iZch0Wa0BLl3rMTVOSqN4k5Y3dnaNLsytplZ1Xfd3gHo79qOtNUZJsYR1plFhm
	 LGmEu6wT+mtE8l0Dj7KeR6+IlgtyT3LUp5D7h5z5pNodbkWZtlxF6sUvNDP0ZuNjT1ON2
	 UF9F4WTvZ6itoftQitwKaNtv/hvQz4E/YEpXJWZy6tHocf3V3txx78tvFgnPnuXNVdxp0
	 QT5pb4XJNdBPkhXoXJuoIh3BNHBHdr6dRRzl1ndYZnQQpEH7yAjDRWe7fiBKmucLEGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EV/XgN+6";
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF65606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FF65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EV/XgN+6
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso16577373a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796159247; x=1796764047; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J6d8U6qeOJlifOXm7m32Cg23OJqhFpKzhBq6FBfDKyo=;
        b=EV/XgN+6T3hCnar3SGNJqvYWihJNMF1BHIgfFujG0GfpY4xkEk5zhsEcSJv2hCB/rY
         MlhbVJxMAsaCKTDTOcnxNT0oWdI92jhFmywpkBhkAcehhjl613DBVBLA2Z8SW96NZS9b
         wO1lg6YlR4Snnk+shSy/okbgcu7jxY6xo7niXhJucne5KgqB9Ssvm950OO4OK5oO64iV
         C1HjGOIFUdMJjn2UAreAiINB3hN4Gl2NwKTPCskFJabGbXOX57rzbyo9dmRXB+6DCCh6
         5hYFvhzgqCs2Kh+DJ89Fq5aVjjDR9pTFNyD3uZqWzJ2KgKJPX7/DVjz4TImGlm9dmFN6
         kUbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796159247; x=1796764047;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J6d8U6qeOJlifOXm7m32Cg23OJqhFpKzhBq6FBfDKyo=;
        b=mj8bfP5naZ6iQ0XC4l20qZ9+ah2Rtg6OLssdqAUBNFJVex/M32hlQeWgOC5QkYWMDE
         /hrhmwXp2RY05N2Oc6YoS2hOsyCMYt5MdtfMPUMfc/3hHc12nc8TVh1ZJxFVepJlBBsV
         n+4/mx+opFv4u4eAvHQZKLQMt+GJTxawBENNzCi3F5J2D0zD9/Hk4PUOmz7du2GtRPJR
         Aerlxc3y47zuUHffKLwAUO0q+mP4Y737KFny7uwBhJ6bVrq/HFCtQUCnmoKCDmZRR1LL
         B96brD0fTvWIIVQqrdInBo9Zs/iAtLBDWjs+f5e3MJ+Dgdl9/JHpnkX6BUWF6A0EniAZ
         Wxdg==
X-Forwarded-Encrypted: i=1; AL+hErGuQVoLJyt0nYCRXkMbLXF4PRaBVtQdJ2pqDBgNgvw9SGz5mT9k7/zcoH4XLHZau6E0JpkTabDvX4a2aew=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xGEX9eOld0Wd+yafNen1v5caaF0DL2XF2v2eeawdX/msuPh/M
	zImxTaHJFFhc2xSOHsmm5gxvbYEG8YAbcXiYR9mqnGTUzHscGeHYmM7n
X-Gm-Gg: AZFdTZe+AZDKya2Tuq39mpa8/gO53AYy6EAtJM7VtVrIuBNPfK06q9Inm7/DVnWghoj
	g9XC/1Kw+vlFrAldjq9C+lgwxrj87u7pz8WukAd9BgyVZeNHOKE+IUSarKYS7OHM/i7NdD+Rxv1
	tRoHE/2+bcxobuOsY8uVlLvJpkLO+19THQjKggZHIyL+FVSpE7YoG0/cuNyv0R1kynJNwz3DPlt
	fNEfE3JAUeOFD8TmxQTyRSPX1Hk4UwB5p9JjLNEAei9X+1DCWgLUNpMJTEz62Bv9LaAMpPC5TPt
	kp2dmMO/1fTgpcR/Akw331f9kYGziu9tEdHrpCv0u5zy4W9ghXxipPqT9KAb+mvRkq3yzBo558P
	QQLyssfNDouNjR7kIzjQryGizq79lQypxqn5DRarRKS800FgkFaMuKgjqQ0zxMKb/lysmiwaJWy
	H786mRTfukU6arSK1pB4qKuj2tygn/M9Fi2hblJvOWphLg0ZhlRUDnuCzByzFfRuOuj2kN+cM81
	RlZVNGVtXgMW5kIraLZ+3KUs4QeTNKgR+YiUVGP+nUq1v4lA1lmq73Nvl8YqIA0Ok9muZKSDJaU
	VP9/mP5yBcBim45XCV/DgCg+3jNn20by/lvRRLmXKgV8i4KrFkmylc/jbAot1QkQR0hexwn0kFe
	wFj2hgR8vBistpysEHw0=
X-Received: by 2002:aa7:df05:0:b0:6b6:eefc:ae7a with SMTP id 4fb4d7f45d1cf-6ba37c7b05emr20237966a12.4.1796159246655;
        Tue, 01 Dec 2026 13:07:26 -0800 (PST)
Received: from fedora.localnet (81-224-151-184-no600.tbcn.telia.com. [81.224.151.184])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc65ddf159sm11582a12.10.2026.12.01.13.07.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:07:25 -0800 (PST)
From: Erik =?UTF-8?B?SMOla2Fuc3Nvbg==?= <erikhakan@gmail.com>
To: Filipe =?UTF-8?B?TGHDrW5z?= <lains@riseup.net>,
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Bastien Nocera <hadess@hadess.net>, Rafael Passos <rafael@rcpassos.me>
Cc: Rafael Passos <rafael@rcpassos.me>,
 =?UTF-8?B?R3LDqWdvaXJl?= Stein <greyxor@protonmail.com>,
 Alexey Zagorodnikov <xglooom@gmail.com>,
 Oleksandr Natalenko <oleksandr@natalenko.name>,
 Roman Stingler <roman.stingler@gmail.com>,
 Lovekesh Solanki <lovekeshsolanki00@gmail.com>,
 =?UTF-8?B?S2F0ZcWZaW5hIE1lZHbEm2RvdsOh?= <k8ie@mcld.eu>,
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH RFC 0/4] HID: logitech: add Bolt support with HID++ input handling
Date: Tue, 01 Dec 2026 22:07:23 +0100
Message-ID: <bLKv16L5TVCa2dJDszsN-Q@gmail.com>
In-Reply-To: <DN8TCBLIWD2B.1P74O5469HOL5@rcpassos.me>
References:
 <20261002-bolt-input-rfc-v1-0-333e1f350586@gmail.com>
 <DN8TCBLIWD2B.1P74O5469HOL5@rcpassos.me>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

Hi!

On Monday, 30 November 2026 21:04:11 Central European Standard Time Rafael 
Passos wrote:
> Hi !
> 
> I'm happy to say this patchset it working great with my MX Master 3S.
> On Bolt, and on Bluethooth.
> I run it "raw", without extra software (like OpenLogi or Solaar).

Great to hear!
It runs great with my MX Keys for Business as well, but I still have no Bolt 
mouse to test with :).

> 
> Sorry it took so long for me to test it again.
> I was so busy with new work and life, that I lost your RFC email.
> I'll keep an eye for future revisions and keep re-testing it.
> 

No  worries, life is life :)

I'll come with a new revision of the RFC in a while. I received a test report 
mailed to me privately where using a Logitech POP Keys keyboard with this 
patch caused scrambled input (but mouse worked correctly!) 
Logs revealed that that keyboard uses a different report format than others, 
similar to what caused that initial mouse sensitivity issue.
However, I solved that issue by imitating the behaviour in the driver for the 
other Logitech receivers, and simply hardcoding the descriptor and format of 
the virtual HID device.
But apparently for Bolt, different devices may use different formats, at least 
keyboards, but theoretically mice too I guess, although there's no known 
example of that yet.
Hence, I need to do some work to actually read the real descriptor and 
dynamically select report format rather than just assume all Bolt devices will 
use the same.

I'm waiting for some more logs from the POP Keys, and also I need to find the 
time to work on this, but hopefully we'll have something soon-ish! 7.4 is 
already in RC, so 7.5 earliest.

Cheers!
Erik


