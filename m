Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053617;
	b=ZyA+aBIpJEdsHD2yUgw29Z6eB4xmolcwI8HV0GsbBEb51lo2YgfYIvzo3KzJB83VkdnZ
	 KSw1bmwqdDsjtXpPVcXaw5zd9jUZaIiJ+/je77Up/mNdHnsy2XTh8ZGNZL0fglFR57TYz
	 Nn+IRSMRtbZWuHA9jPk0fMYAzafPvatRZWjlKCSxjfq9mpuc7qca6VzoIa0JLcVrhLty3
	 0yoOClBvA4PSiEC8jTwCqaSvya915hAgN2CKMpk0v38iVAvKojsF4nCZqPuf5jxMiRtxz
	 0KOeYJlXTGdrf7SzAMd1xatX0TMG28dNiw6z+eMLIfp6L/GHUAZo8dLPpMQGvy83Enw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xxwxPDK74uvBFbYPu+MwOp1dzj7heG/8bVYJhzliQQo=;
	b=KEhT6+xoffGoUwpn0E4yEcktWilFCowFn/i5voBDY8jYZ4DUdryDT6pd1dVopgylEKKz
	 fp6lRTqHUzA13rUV53/vYERcf4FJAlYVb2vvJGsk2lT9Eb7GJpRHP8FmYd5uQ1MuvoJyB
	 0KJ5WLb846YCyYRaEy7S//M8Eu6fpaPKqS+lDO/jqNxXAWjesAZtK9MlvcROEY2nxO71j
	 awRSv97mgSRvDx/KU+uoxRnScie9uwjTqTXeMc3GILJ+xiY90eaTqN6cPXyxgu6jhKfrS
	 4JEB04MGMkeW+uRhF9FIMlKzELt0v4q9qrGXh3yMTmVdUhII031Z644JE15qj7kTZhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5y2y1MZ;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2639C606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2639C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5y2y1MZ
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so1700823a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796053616; x=1796658416; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xxwxPDK74uvBFbYPu+MwOp1dzj7heG/8bVYJhzliQQo=;
        b=S5y2y1MZC+98ccNPgYo51o4GK2NSEOrN/tOFTe3ZTo97fgfaA10m4hqTec6OzlgMeW
         hCEI9R7wqXQ6qmDuyXlTms8PHC6ExCmvwbngljaUwsD7TtUQfXYxTcKkG952eNR7671K
         zwSi8oYIiRPinNRXoXUj3+7GduWgoI5fBHI54NnmpH4XFJgJgSH75Ah0002VDAsrHROk
         NXPVKNLnDOg678VP6QVHFNBn32YrQ6aYsGb820Tn5NP9thZZNDQTPyz+kj8J9tT/D69x
         s3uC9727pLAWvezLsFgiNvgnNHTKkQQOJKych2ibCA0joaMsfdPTGwYWJTWigSbPTKXQ
         D5vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053616; x=1796658416;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xxwxPDK74uvBFbYPu+MwOp1dzj7heG/8bVYJhzliQQo=;
        b=bP8eN1lx8oCl11dPAkTAnghsFemvWigNrHTfT/xHLu+BCeeDJ3XdcXJV84jasi9vPc
         7/BydLZfZBa2oPpnF7R7WLnrysyU2jyzgzXuQS196c6Y2NhRVRQoTf42zGvGI8rMAkIp
         WE/mwFBY7F7HsRW7Czf6vV1LGWivqFCvSDjhZ0LezGFKOIvN7yifaP2tPIjMao5TvdRf
         a+9dyYBOeXLUf66loe6r/ScdAN+I5qIES/zQk8QUwupjW9nA/RESHAYxupazJm7uObVW
         DtYzkdcM5Wn81wqeWrSz6h10j0T8pLOTzIwH55c+b3PUYAmWE2NzL/ABIxqqFyGUtkor
         ADtg==
X-Forwarded-Encrypted: i=1; AL+hErEpHKW+zTT5UcRfr1YnATfM5lbIIcgxmdMHPGWiH5EwqxLl9HyeEkmJFCaCJCEyNpy/zE/lFSWZ2wkCN7s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tEvQKqQObjdbGqs4iySjglxE0xG5ZZOM9Un2sO1ss7Ezc4KDK
	EchiDD61FRfqdWpp1WgRO8pNokoYDFmCVSlMotdoX3mS0yHpMVtyJa9+
X-Gm-Gg: AZFdTZdjESZNjCtvfecjZmfVBGeOokwPaEwS+Qz8LhPhkR1XL41wwW8ufJ5d0AUjFwc
	4rDBYJy3Kd7E2sfnmlhLglTgKwDZ02RLge+kkhXxzfyC3zoZJRWwQ6kVYfpPyMcESYdxKYoFMvw
	AqIt0+GHiFOZl7J/mFMSREKUEA+mc35a9SlnXqV+QxLKsE4TNZ9lLbqUYanJH5zp0szH5z4nZme
	HPV9JxZ3OL83p3jACGz6KfljdkNsH9bNgqyGhF2iA8S74Eki8Jmq4sbyLom50Tus/cZyzxWy82I
	zFkm7VbRuGBKKVeqNSGt6bd5r3vuUL0OUBRY+cVjZOxmjzOunnEVV+UyQmO0fKnRsJu/D7YzFH3
	MYzGOPdgBK93IzG5mhlKDG2o1A4UVWYxV/SeTwIO6C6lZxSkkDrPvmX1o+WNKzYHaHi7kvQAvuw
	r8IP33CfTjEvsVN/6fXj8zO9kT96RbQQ5+IHdSZnatvD6oxgbnLysedvZq0C3PKHZCwUOVqOW9Z
	91+MpMBGBO0m4U2XVS4aC/fs9IjgTY7IUQIqRcSZXVIPTOP2HdGbwq6Y9z2gEuJKfzx7sUWSA3h
	Q88+kuGxIkw14NVCAX6L9gTGPGSVZLkNPZf4Kf42XLWuphgIVDPPFJA=
X-Received: by 2002:a17:90b:2c86:b0:3ac:9c37:9430 with SMTP id 98e67ed59e1d1-3b41c9b2bbfmr34661368a91.21.1796053616186;
        Mon, 30 Nov 2026 07:46:56 -0800 (PST)
Received: from ThinkPad ([240e:46e:8500:fc13:f9c0:2bbd:1dc2:e1f])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb2076sm53892309a91.2.2026.11.30.07.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:46:55 -0800 (PST)
Date: Mon, 30 Nov 2026 23:46:27 +0800
From: Qiling Zhu <kmatzkaczor244@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, 
	"Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, Hans de Goede <hansg@kernel.org>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, Henrique de Moraes Holschuh <hmh@hmh.eng.br>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	ibm-acpi-devel@lists.sourceforge.net, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, linux-leds@vger.kernel.org, vishnuocv@gmail.com, 
	vsankar@lenovo.com, Andrea Rabbaglietti <rabbagliettiandrea@gmail.com>
Subject: Re: [PATCH v5 0/6] platform/x86: thinkpad_acpi: Add a keyboard
 backlight auto-mode trigger
Message-ID: <aw2XQemQqNQBPjFw@ThinkPad>
References: <20261130131252.80436-1-kmatzkaczor244@gmail.com>
 <20261130150444.GD90630@joneslee-mac.roam.internal>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130150444.GD90630@joneslee-mac.roam.internal>

Hi Lee,

On Mon, Nov 30, 2026 at 03:04:44PM +0000, Lee Jones wrote: 
> How did you create this cover-letter?
> 
> Where is the diff-stat?

Sorry about that, and thank you for pointing it out.  I wrote the cover
letter by hand and sent it together with the patches from git
format-patch, instead of starting from the cover letter that
git format-patch --cover-letter generates, so the shortlog and the
diffstat were left out.

For the record:

Qiling Zhu (6):
  platform/x86: thinkpad_acpi: Report auto keyboard backlight mode as
    off
  platform/x86: thinkpad_acpi: Extract kbdlight notify helpers
  platform/x86: thinkpad_acpi: Don't poke keyboard backlight's LED core
    brightness
  platform/x86: thinkpad_acpi: Restore keyboard backlight level
    ourselves
  platform/x86: thinkpad_acpi: Detect auto-mode capability via MLCG
  platform/x86: thinkpad_acpi: Add a keyboard backlight auto-mode
    trigger

 drivers/platform/x86/lenovo/Kconfig         |   1 +
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 183 +++++++++++++++-----
 2 files changed, 142 insertions(+), 42 deletions(-)

I will start from the generated cover letter from now on.  If you would
prefer a resend or anything else, I am glad to do that.  I am still
learning the upstream conventions, so thank you again for the
correction.

Regards,
Qiling Zhu
