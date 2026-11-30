Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070466;
	b=VybCkLyHHES0EmrJmhCak1doJ7kBOfIF7JRMXIDaV0PqMCSTuOpUb6ihzBEMAXdJ+Kbg
	 DgrN6yTwUax/e8+f8gRdsXV8k1zVTuwcWGkzS9ThVDmDv3Jo8cPoS6mXIQqgzNBDwLWQD
	 vhqG4ko5Tx5fpAKor52yZ7KgbVPcwTdo7Tel/jF5zaQvaaL8oIj1ICJtd7pSXalJxcdxf
	 Wgleud4l6DIdoN9D8wZpgS/LMZR6ur3aIzfJt9lNUCQxBSUky7OsPhSBUgVqSXLObO5q4
	 luFZ2ntofmDfAhTWmP7f1MIIxx6n3u5MP/2KWd598EUQHs01swHa6Xu0h/eurO0ecLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=75wSoUcIYSEmzo/1DBfGomVacxDOxGtYgs0Y8aOMnN4=;
	b=XcslArpIRNpcFCOpI8hzdUm+LBGsWjhJv6pmEQRmGZvUyxaDyLr3UG0EW05CPl/b6KZM
	 PRw4GsfMRG2aSXIyonSBOUvNUyegahREyHTqSVD5SnnZK4LXzZ7He4eGrSRlcvoaOeumw
	 BCVM3thzXX5SEiIeC+TsiuNWt3zrE8lM8uuPuRgco9Sn+/uCbFJhOrEX3qWXX8adGUq6l
	 XI3M4sRPX97zBXtxoqHj9p/YEN2R2GOhj9YoQUPOiexTHA6Es/eg+2EmOq13a9mTdMUe6
	 0PiZkWOmrIe5pU9Y0+nAUueJp3bmLANpsO60VsKUYg/nifWKHKMLhC8rEU2IsX5B1iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJcpTOIF;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79CD1606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79CD1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJcpTOIF
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38699cf08dfso14957469eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796070466; x=1796675266; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=75wSoUcIYSEmzo/1DBfGomVacxDOxGtYgs0Y8aOMnN4=;
        b=RJcpTOIFaJvwqJFJ36W7umuD6dQIQGZm1bmZyXqxuag3RBBXWeSb0rv2DXtdeAqcKr
         JZhLfRh2jua5i+eLU3XhvraYgJ3UCLeQ4H1eLY1j/QrFbjZhQ2NDBMB2wGegYBUYHmde
         HAI18yICaNzpe7qjDKHy5saxuC79fpGXJgDjlp6o5AI0NdOWthimq7jWuWQGN2TI0HkW
         tebvXFLdOVaDCGVC9EzAxLTUpo7AmDOJ8pzsHb/d8ucpCCKC27UXrQuVQyc8IgVjm1e7
         qiOg6Zcmincn0CuNlt1kf2QuAEzNQB5isBTPKCHgLRKUZxB2UTzSlmwWva8i351ju3cS
         y1Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796070466; x=1796675266;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=75wSoUcIYSEmzo/1DBfGomVacxDOxGtYgs0Y8aOMnN4=;
        b=EM+0vD0nwq9vdnUaQcgmzSwGWW7jm2DddwPx1MgLtiIxuq5DInAcTLYx5FjOxoS2Uu
         L7WgJPJD9bzRPtyiNh/RBmMSH+TFG33/8mVtvtD0uLN/ZwgTGgYEOG4XZJaQWvY5liRc
         z76SibQ6eSXc347GfgELM4f9zNsNqiMYw0CNYybcDWzOsiqm053j0HpjZ8D26PcMzjcO
         EkDYhVqaKID3I73BQ9XA5WI7iLZj+cO1qDzVthY3yuUJDV3Vs12/JbDfjlKIJIctV0A9
         FKSzFpY3BU78x8by9XZ2+f4zXogmRoqPzVehYJ8RQuKItQdKSXT9ckU+CEsWxBMiOGN0
         g9iQ==
X-Forwarded-Encrypted: i=1; AL+hErEcgKYckllJ0u9zUVDCC9i+Dip9K4Ron9wdTz/Vimvc5Fi1aVpAcvJpjMsejNt0ZI3Lwqo9dCKhivc0LZc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mzBQ/dyfYyOc/g9oUQ0J1FTXxPhCORXHE1CerBGf0N/B9EZ7i
	p0DTE8mgkNifnz4wNh7/kWqC8KgyboAWsyOnwt15AJJJtZ5YzlkAL3Ra
X-Gm-Gg: AZFdTZdrDuprLkxH+BqzF9RLvcxWVst0xRo4HSkZ6MkKYgbZFtAUbyp6Pq55DvyeUlP
	+cUm+Ow1+deUxXNhAvpjmQBtDOBw0Ng/VAKfLqQnl8vBGw7CGPDKV8KGAfbk9NLuriIZP6UaQ6F
	+lUFPwfBmP9+zYtUe2zzI3COoXPHxH3akxGemcKj17cMWBSRWV12LrZA5bYDn9TEN+LQ/Y0R/r2
	SVU1DI1pIABkzvVS1PbCu3S6Nb51PtztJYp2hHKTbdXMNENtctYtfHJyJp9ltAY6N9c8qbnVsvj
	JrrRPA0MKcNDVE5qnAeL5tsxLwUj8b3fR2NsXjkTcFYZefBs41QPo9mZ2/dcyJhOvYOIkEynqDD
	isImDPD2XvWACrpAyQDF7mCWIxY9rv/ExvWyPgiPWpCmDvFW9anO/PWIkQROEmgf+Ge3UEeQ1SZ
	MbyfGpe5RfJWagBN+ZMrcXNYJIqyN+iwAW8HSOns1+KLGeI2Ia/lbTPhYv5ijQ+v8Ygt1XCketu
	+XvIw2sgzrTCwZFkfgOsZhz5MuZxknH8dDAlNRt1QChy0B/gTBgI0J12OV0KOVESnLZZpoi9jwA
	PjuaP2u/h1HKqKaLlvxmn4WgABem6gYkFaO2qi4+ckHBX/7vedokt4vh5CNo5CfnOfv+1g==
X-Received: by 2002:a05:7300:c001:20b0:386:d2a2:135b with SMTP id 5a478bee46e88-386d2a213e1mr16411114eec.39.1796070465577;
        Mon, 30 Nov 2026 12:27:45 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm107611648eec.6.2026.11.30.12.27.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:27:44 -0800 (PST)
Date: Mon, 30 Nov 2026 12:27:41 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>, 
	Gideon Heinz <gideonheinz02@gmail.com>, Filipe =?utf-8?B?TGHDrW5z?= <lains@riseup.net>, 
	Bastien Nocera <hadess@hadess.net>, Hans de Goede <hansg@kernel.org>, 
	Edwin Velds <e.velds@gmail.com>, Stuart Hayhurst <stuart.a.hayhurst@gmail.com>, 
	Andrey Smirnov <andrew.smirnov@gmail.com>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v3 04/14] HID: logitech-hidpp: disable works before
 stopping transport
Message-ID: <aw3cIKbh1kWJeXAp@google.com>
References: <20261120-hid-logitech-hidpp-v3-0-cfe2caa1d0eb@gmail.com>
 <20261120-hid-logitech-hidpp-v3-4-cfe2caa1d0eb@gmail.com>
 <r078ror3-9q6q-s581-35r4-63pnp1p93s85@xreary.bet>
 <awCMOvYf64DZfuWF@google.com>
 <73r1s387-pn80-s74n-o50s-056r1pn8512n@xreary.bet>
 <2F4EEC0F-5662-4FE4-B9A3-9FCB83B587B1@gmail.com>
 <op182q3s-q21q-2r18-9p5n-60p7003o64o1@xreary.bet>
 <awDGXhaRpNcNirgq@google.com>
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
In-Reply-To: <awDGXhaRpNcNirgq@google.com>

On Fri, Nov 20, 2026 at 02:16:21PM -0800, Dmitry Torokhov wrote:
> On Fri, Nov 20, 2026 at 10:45:21PM +0100, Jiri Kosina wrote:
> > On Fri, 20 Nov 2026, Dmitry Torokhov wrote:
> > 
> > > >> Ah, yes, I un-exported it in my hidraw cleanup patch series that you
> > > >> just applied.
> > > >
> > > >Hmm, but that cleanup is sitting in hid.git#for-7.5/hidraw, while this 
> > > >build breakage occured in for-7.4/upstream-fixes, which is based on Linus' 
> > > >tree and doesn't include that hidraw cleanup ...
> > > 
> > > Doesn't next mix it all together? 
> > 
> > Right, the build fails on for-next, which is a super-merge of all the 
> > topic branches. Sorry for the noise,
> 
> So how do you want to handle this? Keep this series as is, and apply,
> and drop either entire hidraw rework or just the offending patch and I
> will resubmit it once Logitech rework settles in?

Jiri, please let me know your preference.

Thanks.

-- 
Dmitry
